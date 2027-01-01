-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x4b9c0] = function(S)
        -- 0x0004b9c0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c4 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c8 ADDI
        S.R6 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b9cc ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d0 ADDI
        S.R29 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d8 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004b9dc ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b9e0 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b9e4 ADDI
        S.R14 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b9e8 ADDI
        S.R17 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0004b9ec ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b9f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9c0] = 12

EsoDoom.AotBlocks[0x4b9f0] = function(S)
        -- 0x0004b9f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9f0] = 1

EsoDoom.AotBlocks[0x4b9f4] = function(S)
        -- 0x0004b9f4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b9f8 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b9fc ADDI
        S.R6 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ba00 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ba04 ADDI
        S.R29 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba08 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba0c ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ba10 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ba14 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ba18 ADDI
        S.R14 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ba1c ADDI
        S.R17 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x0004ba20 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4ba24
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9f4] = 12

EsoDoom.AotBlocks[0x4ba24] = function(S)
        -- 0x0004ba24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba24] = 1

EsoDoom.AotBlocks[0x4ba28] = function(S)
        -- 0x0004ba28 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba2c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba30 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ba34 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba38 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba3c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ba40 ADDI
        S.R17 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x0004ba44 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4ba48
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba28] = 8

EsoDoom.AotBlocks[0x4ba48] = function(S)
        -- 0x0004ba48 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba48] = 2

EsoDoom.AotBlocks[0x4ba50] = function(S)
        -- 0x0004ba50 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba54 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ba58 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ba5c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ba60 JAL
        S.pc = 0x54cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba50] = 5

EsoDoom.AotBlocks[0x4ba64] = function(S)
        -- 0x0004ba64 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004ba68 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ba6c JAL
        S.pc = 0x4e4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba64] = 3

EsoDoom.AotBlocks[0x4ba70] = function(S)
        -- 0x0004ba70 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba74 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004ba78 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba7c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba80 JAL
        S.pc = 0x4ba84
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba70] = 5

EsoDoom.AotBlocks[0x4ba84] = function(S)
        -- 0x0004ba84 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004ba88 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004ba8c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004ba90 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004ba94 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba98 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba9c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0004baa0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4bb68 else S.pc = 0x4baa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba84] = 8

EsoDoom.AotBlocks[0x4baa4] = function(S)
        -- 0x0004baa4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4bbe8 else S.pc = 0x4baa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4baa4] = 1

EsoDoom.AotBlocks[0x4baa8] = function(S)
        -- 0x0004baa8 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004baac SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bab0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bab4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bab8 JAL
        S.R1 = 0x4babc
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4baa8] = 5

EsoDoom.AotBlocks[0x4babc] = function(S)
        -- 0x0004babc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bac0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bac4 JAL
        S.R1 = 0x4bac8
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4babc] = 3

EsoDoom.AotBlocks[0x4bac8] = function(S)
        -- 0x0004bac8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bacc BEQ
        if S.R10 == S.R0 then S.pc = 0x4bbd0 else S.pc = 0x4bad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bac8] = 2

EsoDoom.AotBlocks[0x4bad0] = function(S)
        -- 0x0004bad0 LW
        S.R12 = S.mem[(S.R10 + (-4))] or 0
        -- 0x0004bad4 ADDI
        S.R13 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004bad8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004badc ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0004bae0 BLTU
        if S.R13 < S.R12 then S.pc = 0x4bb30 else S.pc = 0x4bae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bad0] = 5

EsoDoom.AotBlocks[0x4bae4] = function(S)
        -- 0x0004bae4 ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004bae8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004baec BGEU
        if S.R11 >= S.R12 then S.pc = 0x4bb10 else S.pc = 0x4baf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bae4] = 3

EsoDoom.AotBlocks[0x4baf0] = function(S)
        -- 0x0004baf0 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x0004baf4 SW
        S.mem[(S.R10 + (4))] = S.R0
        -- 0x0004baf8 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004bafc BGEU
        if S.R14 >= S.R12 then S.pc = 0x4bb54 else S.pc = 0x4bb00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4baf0] = 4

EsoDoom.AotBlocks[0x4bb00] = function(S)
        -- 0x0004bb00 SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x0004bb04 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0004bb08 ADDI
        S.R14 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004bb0c BEQ
        if S.R12 == S.R13 then S.pc = 0x4bbf4 else S.pc = 0x4bb10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb00] = 4

EsoDoom.AotBlocks[0x4bb10] = function(S)
        -- 0x0004bb10 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004bb14 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004bb18 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004bb1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bb20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bb24 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bb2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb10] = 8

EsoDoom.AotBlocks[0x4bb1c] = function(S)
        -- 0x0004bb1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bb20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bb24 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bb2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb1c] = 5

EsoDoom.AotBlocks[0x4bb30] = function(S)
        -- 0x0004bb30 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb34 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004bb38 JAL
        S.R1 = 0x4bb3c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb30] = 3

EsoDoom.AotBlocks[0x4bb3c] = function(S)
        -- 0x0004bb3c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004bb40 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bb44 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bb48 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb4c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bb50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb3c] = 6

EsoDoom.AotBlocks[0x4bb54] = function(S)
        -- 0x0004bb54 ADDI
        S.R14 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x0004bb58 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004bb5c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004bb60 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004bb64 JAL
        S.pc = 0x4bb1c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb54] = 5

EsoDoom.AotBlocks[0x4bb68] = function(S)
        -- 0x0004bb68 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4bc04 else S.pc = 0x4bb6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb68] = 1

EsoDoom.AotBlocks[0x4bb6c] = function(S)
        -- 0x0004bb6c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bb70 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bb74 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bb78 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bb7c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bb80 SH
        do local a = S.R2 + (12)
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
        -- 0x0004bb84 SH
        do local a = S.R2 + (14)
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
        -- 0x0004bb88 JAL
        S.R1 = 0x4bb8c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb6c] = 8

EsoDoom.AotBlocks[0x4bb70] = function(S)
        -- 0x0004bb70 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bb74 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bb78 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bb7c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bb80 SH
        do local a = S.R2 + (12)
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
        -- 0x0004bb84 SH
        do local a = S.R2 + (14)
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
        -- 0x0004bb88 JAL
        S.R1 = 0x4bb8c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb70] = 7

EsoDoom.AotBlocks[0x4bb8c] = function(S)
        -- 0x0004bb8c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004bb90 LHU
        do local a = S.R2 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0004bb94 LHU
        do local a = S.R2 + (14); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0004bb98 JAL
        S.R1 = 0x4bb9c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb8c] = 4

EsoDoom.AotBlocks[0x4bb9c] = function(S)
        -- 0x0004bb9c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004bba0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004bba4 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004bba8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bbac BNE
        if S.R14 ~= S.R0 then S.pc = 0x4bc04 else S.pc = 0x4bbb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb9c] = 5

EsoDoom.AotBlocks[0x4bbb0] = function(S)
        -- 0x0004bbb0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bbb4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004bbb8 SLLI
        S.R11 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0004bbbc OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004bbc0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bbc4 JAL
        S.R1 = 0x4bbc8
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbb0] = 6

EsoDoom.AotBlocks[0x4bbc8] = function(S)
        -- 0x0004bbc8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bbcc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4bad0 else S.pc = 0x4bbd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbc8] = 2

EsoDoom.AotBlocks[0x4bbd0] = function(S)
        -- 0x0004bbd0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bbd4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbd8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbdc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbe0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bbe4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbd0] = 6

EsoDoom.AotBlocks[0x4bbd4] = function(S)
        -- 0x0004bbd4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbd8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbdc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbe0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bbe4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbd4] = 5

EsoDoom.AotBlocks[0x4bbe8] = function(S)
        -- 0x0004bbe8 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bbec ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bbf0 JAL
        S.pc = 0x4bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbe8] = 3

EsoDoom.AotBlocks[0x4bbf4] = function(S)
        -- 0x0004bbf4 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x0004bbf8 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x0004bbfc ADDI
        S.R14 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004bc00 JAL
        S.pc = 0x4bb10
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbf4] = 4

EsoDoom.AotBlocks[0x4bc04] = function(S)
        -- 0x0004bc04 JAL
        S.R1 = 0x4bc08
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc04] = 1

EsoDoom.AotBlocks[0x4bc08] = function(S)
        -- 0x0004bc08 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004bc0c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004bc10 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bc14 JAL
        S.pc = 0x4bbd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc08] = 4

EsoDoom.AotBlocks[0x4bc18] = function(S)
        -- 0x0004bc18 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bc1c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bc20 JAL
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc18] = 3

EsoDoom.AotBlocks[0x4bc24] = function(S)
        -- 0x0004bc24 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bc28 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bc2c JAL
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc24] = 3

EsoDoom.AotBlocks[0x4bc30] = function(S)
        -- 0x0004bc30 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0004bc34 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0004bc38 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0004bc3c ADDI
        S.R15 = BitAnd((S.R11 + (11)), 0xFFFFFFFF)
        -- 0x0004bc40 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004bc44 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bc48 BLTU
        if S.R14 < S.R15 then S.pc = 0x4bce4 else S.pc = 0x4bc4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc30] = 7

EsoDoom.AotBlocks[0x4bc4c] = function(S)
        -- 0x0004bc4c ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004bc50 BLTU
        if S.R13 < S.R11 then S.pc = 0x4bcc8 else S.pc = 0x4bc54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc4c] = 2

EsoDoom.AotBlocks[0x4bc54] = function(S)
        -- 0x0004bc54 JAL
        S.R1 = 0x4bc58
        S.pc = 0x4c4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc54] = 1

EsoDoom.AotBlocks[0x4bc58] = function(S)
        -- 0x0004bc58 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004bc5c ADDI
        S.R14 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0004bc60 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004bc64 AUIPC
        S.R16 = 0x490c64
        -- 0x0004bc68 ADDI
        S.R16 = BitAnd((S.R16 + (360)), 0xFFFFFFFF)
        -- 0x0004bc6c ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004bc70 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bc74 ADDI
        S.R12 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x0004bc78 BEQ
        if S.R15 == S.R12 then S.pc = 0x4c0d8 else S.pc = 0x4bc7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc58] = 9

EsoDoom.AotBlocks[0x4bc64] = function(S)
        -- 0x0004bc64 AUIPC
        S.R16 = 0x490c64
        -- 0x0004bc68 ADDI
        S.R16 = BitAnd((S.R16 + (360)), 0xFFFFFFFF)
        -- 0x0004bc6c ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004bc70 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bc74 ADDI
        S.R12 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x0004bc78 BEQ
        if S.R15 == S.R12 then S.pc = 0x4c0d8 else S.pc = 0x4bc7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc64] = 6

EsoDoom.AotBlocks[0x4bc7c] = function(S)
        -- 0x0004bc7c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bc80 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004bc84 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004bc88 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bc8c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004bc90 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bc94 SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x0004bc98 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004bc9c SW
        S.mem[(S.R12 + (8))] = S.R11
        -- 0x0004bca0 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004bca4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bca8 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004bcac JAL
        S.R1 = 0x4bcb0
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc7c] = 13

EsoDoom.AotBlocks[0x4bcb0] = function(S)
        -- 0x0004bcb0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bcb4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bcb8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bcbc ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004bcc0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bcc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcb0] = 6

EsoDoom.AotBlocks[0x4bcc8] = function(S)
        -- 0x0004bcc8 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004bccc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004bcd0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bcd4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bcd8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bcdc ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bce0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcc8] = 7

EsoDoom.AotBlocks[0x4bcd0] = function(S)
        -- 0x0004bcd0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bcd4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bcd8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bcdc ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bce0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcd0] = 5

EsoDoom.AotBlocks[0x4bcd4] = function(S)
        -- 0x0004bcd4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bcd8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bcdc ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bce0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcd4] = 4

EsoDoom.AotBlocks[0x4bce4] = function(S)
        -- 0x0004bce4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0004bce8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4bcc8 else S.pc = 0x4bcec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bce4] = 2

EsoDoom.AotBlocks[0x4bcec] = function(S)
        -- 0x0004bcec BLTU
        if S.R13 < S.R11 then S.pc = 0x4bcc8 else S.pc = 0x4bcf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcec] = 1

EsoDoom.AotBlocks[0x4bcf0] = function(S)
        -- 0x0004bcf0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004bcf4 JAL
        S.R1 = 0x4bcf8
        S.pc = 0x4c4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcf0] = 2

EsoDoom.AotBlocks[0x4bcf8] = function(S)
        -- 0x0004bcf8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bcfc ADDI
        S.R15 = BitAnd((S.R0 + (503)), 0xFFFFFFFF)
        -- 0x0004bd00 BGEU
        if S.R15 >= S.R13 then S.pc = 0x4c1d4 else S.pc = 0x4bd04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcf8] = 3

EsoDoom.AotBlocks[0x4bd04] = function(S)
        -- 0x0004bd04 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 9), 0xFFFFFFFF)
        -- 0x0004bd08 BEQ
        if S.R15 == S.R0 then S.pc = 0x4be84 else S.pc = 0x4bd0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd04] = 2

EsoDoom.AotBlocks[0x4bd0c] = function(S)
        -- 0x0004bd0c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004bd10 BLTU
        if S.R14 < S.R15 then S.pc = 0x4c148 else S.pc = 0x4bd14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd0c] = 2

EsoDoom.AotBlocks[0x4bd14] = function(S)
        -- 0x0004bd14 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 6), 0xFFFFFFFF)
        -- 0x0004bd18 ADDI
        S.R17 = BitAnd((S.R15 + (57)), 0xFFFFFFFF)
        -- 0x0004bd1c ADDI
        S.R28 = BitAnd((S.R15 + (56)), 0xFFFFFFFF)
        -- 0x0004bd20 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bd24 AUIPC
        S.R16 = 0x490d24
        -- 0x0004bd28 ADDI
        S.R16 = BitAnd((S.R16 + (168)), 0xFFFFFFFF)
        -- 0x0004bd2c ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004bd30 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004bd34 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004bd38 BEQ
        if S.R10 == S.R15 then S.pc = 0x4bd68 else S.pc = 0x4bd3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd14] = 10

EsoDoom.AotBlocks[0x4bd24] = function(S)
        -- 0x0004bd24 AUIPC
        S.R16 = 0x490d24
        -- 0x0004bd28 ADDI
        S.R16 = BitAnd((S.R16 + (168)), 0xFFFFFFFF)
        -- 0x0004bd2c ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004bd30 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004bd34 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004bd38 BEQ
        if S.R10 == S.R15 then S.pc = 0x4bd68 else S.pc = 0x4bd3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd24] = 6

EsoDoom.AotBlocks[0x4bd3c] = function(S)
        -- 0x0004bd3c ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004bd40 JAL
        S.pc = 0x4bd54
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd3c] = 2

EsoDoom.AotBlocks[0x4bd44] = function(S)
        -- 0x0004bd44 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004bd48 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c098 else S.pc = 0x4bd4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd44] = 2

EsoDoom.AotBlocks[0x4bd4c] = function(S)
        -- 0x0004bd4c BEQ
        if S.R10 == S.R11 then S.pc = 0x4bd68 else S.pc = 0x4bd50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd4c] = 1

EsoDoom.AotBlocks[0x4bd50] = function(S)
        -- 0x0004bd50 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bd54 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bd58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bd5c SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004bd60 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4bd44 else S.pc = 0x4bd64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd50] = 5

EsoDoom.AotBlocks[0x4bd54] = function(S)
        -- 0x0004bd54 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bd58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bd5c SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004bd60 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4bd44 else S.pc = 0x4bd64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd54] = 4

EsoDoom.AotBlocks[0x4bd64] = function(S)
        -- 0x0004bd64 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004bd68 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0004bd6c AUIPC
        S.R29 = 0x490d6c
        -- 0x0004bd70 ADDI
        S.R29 = BitAnd((S.R29 + (104)), 0xFFFFFFFF)
        -- 0x0004bd74 BEQ
        if S.R15 == S.R29 then S.pc = 0x4c054 else S.pc = 0x4bd78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd64] = 5

EsoDoom.AotBlocks[0x4bd68] = function(S)
        -- 0x0004bd68 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0004bd6c AUIPC
        S.R29 = 0x490d6c
        -- 0x0004bd70 ADDI
        S.R29 = BitAnd((S.R29 + (104)), 0xFFFFFFFF)
        -- 0x0004bd74 BEQ
        if S.R15 == S.R29 then S.pc = 0x4c054 else S.pc = 0x4bd78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd68] = 4

EsoDoom.AotBlocks[0x4bd78] = function(S)
        -- 0x0004bd78 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bd7c ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004bd80 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bd84 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004bd88 BLT
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c208 else S.pc = 0x4bd8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd78] = 5

EsoDoom.AotBlocks[0x4bd8c] = function(S)
        -- 0x0004bd8c SW
        S.mem[(S.R16 + (20))] = S.R29
        -- 0x0004bd90 SW
        S.mem[(S.R16 + (16))] = S.R29
        -- 0x0004bd94 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c1e0 else S.pc = 0x4bd98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd8c] = 3

EsoDoom.AotBlocks[0x4bd98] = function(S)
        -- 0x0004bd98 ADDI
        S.R12 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x0004bd9c LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004bda0 BLTU
        if S.R12 < S.R14 then S.pc = 0x4c0e8 else S.pc = 0x4bda4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd98] = 3

EsoDoom.AotBlocks[0x4bda4] = function(S)
        -- 0x0004bda4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0xfffffff8)
        -- 0x0004bda8 ADDI
        S.R12 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x0004bdac ADD
        S.R12 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x0004bdb0 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004bdb4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0004bdb8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004bdbc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0004bdc0 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0004bdc4 ADDI
        S.R14 = BitAnd((S.R12 + (-8)), 0xFFFFFFFF)
        -- 0x0004bdc8 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x0004bdcc SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004bdd0 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004bdd4 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0004bdd8 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0004bddc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0004bde0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004bde4 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004bde8 BLTU
        if S.R6 < S.R10 then S.pc = 0x4be94 else S.pc = 0x4bdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bda4] = 18

EsoDoom.AotBlocks[0x4bddc] = function(S)
        -- 0x0004bddc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0004bde0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004bde4 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004bde8 BLTU
        if S.R6 < S.R10 then S.pc = 0x4be94 else S.pc = 0x4bdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bddc] = 4

EsoDoom.AotBlocks[0x4bdec] = function(S)
        -- 0x0004bdec AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004bdf0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4be18 else S.pc = 0x4bdf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdec] = 2

EsoDoom.AotBlocks[0x4bdf4] = function(S)
        -- 0x0004bdf4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004bdf8 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0xfffffffc)
        -- 0x0004bdfc AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004be00 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x0004be04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4be18 else S.pc = 0x4be08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdf4] = 5

EsoDoom.AotBlocks[0x4be08] = function(S)
        -- 0x0004be08 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004be0c AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004be10 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x0004be14 BEQ
        if S.R15 == S.R0 then S.pc = 0x4be08 else S.pc = 0x4be18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be08] = 4

EsoDoom.AotBlocks[0x4be18] = function(S)
        -- 0x0004be18 ADDI
        S.R28 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004be1c SLLI
        S.R30 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004be20 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0004be24 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004be28 LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004be2c ADDI
        S.R31 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004be30 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c16c else S.pc = 0x4be34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be18] = 7

EsoDoom.AotBlocks[0x4be1c] = function(S)
        -- 0x0004be1c SLLI
        S.R30 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004be20 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0004be24 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004be28 LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004be2c ADDI
        S.R31 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004be30 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c16c else S.pc = 0x4be34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be1c] = 6

EsoDoom.AotBlocks[0x4be30] = function(S)
        -- 0x0004be30 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c16c else S.pc = 0x4be34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be30] = 1

EsoDoom.AotBlocks[0x4be34] = function(S)
        -- 0x0004be34 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004be38 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004be3c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004be40 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004be44 SUB
        S.R11 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0004be48 BLT
        do local a = S.R28; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c184 else S.pc = 0x4be4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be34] = 6

EsoDoom.AotBlocks[0x4be4c] = function(S)
        -- 0x0004be4c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4be30 else S.pc = 0x4be50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be4c] = 1

EsoDoom.AotBlocks[0x4be50] = function(S)
        -- 0x0004be50 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004be54 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004be58 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004be5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004be60 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004be64 SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x0004be68 SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0004be6c SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x0004be70 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004be74 JAL
        S.R1 = 0x4be78
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4be50] = 10

EsoDoom.AotBlocks[0x4be78] = function(S)
        -- 0x0004be78 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004be7c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004be80 JAL
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4be78] = 3

EsoDoom.AotBlocks[0x4be84] = function(S)
        -- 0x0004be84 ADDI
        S.R10 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0004be88 ADDI
        S.R17 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004be8c ADDI
        S.R28 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0004be90 JAL
        S.pc = 0x4bd24
        return
end
EsoDoom.AotBlockInsnCounts[0x4be84] = 4

EsoDoom.AotBlocks[0x4be94] = function(S)
        -- 0x0004be94 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004be98 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be9c ANDI
        S.R6 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bea0 SUB
        S.R12 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x0004bea4 BLTU
        if S.R6 < S.R13 then S.pc = 0x4beb0 else S.pc = 0x4bea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be94] = 5

EsoDoom.AotBlocks[0x4bea8] = function(S)
        -- 0x0004bea8 SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (16)) and 1 or 0 end
        -- 0x0004beac BEQ
        if S.R14 == S.R0 then S.pc = 0x4c05c else S.pc = 0x4beb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bea8] = 2

EsoDoom.AotBlocks[0x4beb0] = function(S)
        -- 0x0004beb0 LW
        S.R11 = S.mem[(S.R3 + (784))] or 0
        -- 0x0004beb4 LW
        S.R12 = S.mem[(S.R3 + (-1340))] or 0
        -- 0x0004beb8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bebc ADD
        S.R11 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004bec0 BEQ
        if S.R12 == S.R14 then S.pc = 0x4c2f0 else S.pc = 0x4bec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4beb0] = 5

EsoDoom.AotBlocks[0x4bec4] = function(S)
        -- 0x0004bec4 LUI
        S.R14 = 0x1000
        -- 0x0004bec8 ADDI
        S.R14 = BitAnd((S.R14 + (15)), 0xFFFFFFFF)
        -- 0x0004becc ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0004bed0 LUI
        S.R14 = 0xfffff000
        -- 0x0004bed4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x0004bed8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bedc SW
        S.mem[(S.R2 + (28))] = S.R16
        -- 0x0004bee0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004bee4 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0004bee8 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0004beec SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bef0 JAL
        S.R1 = 0x4bef4
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bec4] = 12

EsoDoom.AotBlocks[0x4bed8] = function(S)
        -- 0x0004bed8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bedc SW
        S.mem[(S.R2 + (28))] = S.R16
        -- 0x0004bee0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004bee4 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0004bee8 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0004beec SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bef0 JAL
        S.R1 = 0x4bef4
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bed8] = 7

EsoDoom.AotBlocks[0x4bef4] = function(S)
        -- 0x0004bef4 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bef8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004befc LW
        S.R6 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004bf00 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004bf04 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bf08 LW
        S.R16 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bf0c ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bf10 ADDI
        S.R30 = BitAnd((S.R3 + (-1340)), 0xFFFFFFFF)
        -- 0x0004bf14 BEQ
        if S.R10 == S.R14 then S.pc = 0x4c264 else S.pc = 0x4bf18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bef4] = 9

EsoDoom.AotBlocks[0x4bf18] = function(S)
        -- 0x0004bf18 ADD
        S.R14 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004bf1c BLTU
        if S.R10 < S.R14 then S.pc = 0x4c260 else S.pc = 0x4bf20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf18] = 2

EsoDoom.AotBlocks[0x4bf20] = function(S)
        -- 0x0004bf20 AUIPC
        S.R29 = 0x4cbf20
        -- 0x0004bf24 ADDI
        S.R29 = BitAnd((S.R29 + (-172)), 0xFFFFFFFF)
        -- 0x0004bf28 LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004bf2c ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004bf30 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004bf34 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c3cc else S.pc = 0x4bf38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf20] = 6

EsoDoom.AotBlocks[0x4bf38] = function(S)
        -- 0x0004bf38 LW
        S.R17 = S.mem[(S.R30 + (0))] or 0
        -- 0x0004bf3c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bf40 BEQ
        if S.R17 == S.R10 then S.pc = 0x4c3e8 else S.pc = 0x4bf44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf38] = 3

EsoDoom.AotBlocks[0x4bf44] = function(S)
        -- 0x0004bf44 SUB
        S.R14 = BitAnd((S.R28 - S.R14), 0xFFFFFFFF)
        -- 0x0004bf48 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004bf4c SW
        S.mem[(S.R29 + (0))] = S.R14
        -- 0x0004bf50 ANDI
        S.R30 = EsoDoom.BitAnd(S.R28, 0x7)
        -- 0x0004bf54 BEQ
        if S.R30 == S.R0 then S.pc = 0x4c310 else S.pc = 0x4bf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf44] = 5

EsoDoom.AotBlocks[0x4bf50] = function(S)
        -- 0x0004bf50 ANDI
        S.R30 = EsoDoom.BitAnd(S.R28, 0x7)
        -- 0x0004bf54 BEQ
        if S.R30 == S.R0 then S.pc = 0x4c310 else S.pc = 0x4bf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf50] = 2

EsoDoom.AotBlocks[0x4bf58] = function(S)
        -- 0x0004bf58 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffff8)
        -- 0x0004bf5c LUI
        S.R17 = 0x1000
        -- 0x0004bf60 ADDI
        S.R28 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004bf64 ADDI
        S.R17 = BitAnd((S.R17 + (8)), 0xFFFFFFFF)
        -- 0x0004bf68 ADD
        S.R12 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x0004bf6c SUB
        S.R11 = BitAnd((S.R17 - S.R30), 0xFFFFFFFF)
        -- 0x0004bf70 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0004bf74 SLLI
        S.R11 = BitAnd((S.R11 * 1048576), 0xFFFFFFFF)
        -- 0x0004bf78 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 20), 0xFFFFFFFF)
        -- 0x0004bf7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bf80 SW
        S.mem[(S.R2 + (44))] = S.R29
        -- 0x0004bf84 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x0004bf88 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0004bf8c SW
        S.mem[(S.R2 + (32))] = S.R13
        -- 0x0004bf90 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004bf94 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x0004bf98 SW
        S.mem[(S.R2 + (20))] = S.R30
        -- 0x0004bf9c SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x0004bfa0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bfa4 JAL
        S.R1 = 0x4bfa8
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf58] = 20

EsoDoom.AotBlocks[0x4bfa8] = function(S)
        -- 0x0004bfa8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bfac ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bfb0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bfb4 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004bfb8 LW
        S.R30 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004bfbc LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bfc0 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bfc4 LW
        S.R13 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004bfc8 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004bfcc LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004bfd0 LW
        S.R29 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004bfd4 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c434 else S.pc = 0x4bfd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfa8] = 12

EsoDoom.AotBlocks[0x4bfd8] = function(S)
        -- 0x0004bfd8 LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004bfdc SUB
        S.R14 = BitAnd((S.R14 - S.R28), 0xFFFFFFFF)
        -- 0x0004bfe0 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004bfe4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004bfe8 SW
        S.mem[(S.R16 + (8))] = S.R28
        -- 0x0004bfec ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004bff0 SW
        S.mem[(S.R28 + (4))] = S.R14
        -- 0x0004bff4 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004bff8 BEQ
        if S.R15 == S.R16 then S.pc = 0x4c034 else S.pc = 0x4bffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfd8] = 9

EsoDoom.AotBlocks[0x4bffc] = function(S)
        -- 0x0004bffc ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c000 BGEU
        if S.R10 >= S.R6 then S.pc = 0x4c3f0 else S.pc = 0x4c004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bffc] = 2

EsoDoom.AotBlocks[0x4c000] = function(S)
        -- 0x0004c000 BGEU
        if S.R10 >= S.R6 then S.pc = 0x4c3f0 else S.pc = 0x4c004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c000] = 1

EsoDoom.AotBlocks[0x4c004] = function(S)
        -- 0x0004c004 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004c008 ADDI
        S.R14 = BitAnd((S.R6 + (-12)), 0xFFFFFFFF)
        -- 0x0004c00c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffff8)
        -- 0x0004c010 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x0004c014 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004c018 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0004c01c ADDI
        S.R17 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004c020 ADD
        S.R11 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c024 SW
        S.mem[(S.R11 + (4))] = S.R17
        -- 0x0004c028 SW
        S.mem[(S.R11 + (8))] = S.R17
        -- 0x0004c02c BLTU
        if S.R10 < S.R14 then S.pc = 0x4c444 else S.pc = 0x4c030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c004] = 11

EsoDoom.AotBlocks[0x4c030] = function(S)
        -- 0x0004c030 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c034 LW
        S.R15 = S.mem[(S.R3 + (780))] or 0
        -- 0x0004c038 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c040 else S.pc = 0x4c03c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c030] = 3

EsoDoom.AotBlocks[0x4c034] = function(S)
        -- 0x0004c034 LW
        S.R15 = S.mem[(S.R3 + (780))] or 0
        -- 0x0004c038 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c040 else S.pc = 0x4c03c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c034] = 2

EsoDoom.AotBlocks[0x4c03c] = function(S)
        -- 0x0004c03c SW
        S.mem[(S.R3 + (780))] = S.R12
        -- 0x0004c040 LW
        S.R15 = S.mem[(S.R3 + (776))] or 0
        -- 0x0004c044 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c04c else S.pc = 0x4c048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c03c] = 3

EsoDoom.AotBlocks[0x4c040] = function(S)
        -- 0x0004c040 LW
        S.R15 = S.mem[(S.R3 + (776))] or 0
        -- 0x0004c044 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c04c else S.pc = 0x4c048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c040] = 2

EsoDoom.AotBlocks[0x4c048] = function(S)
        -- 0x0004c048 SW
        S.mem[(S.R3 + (776))] = S.R12
        -- 0x0004c04c ADDI
        S.R15 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c050 JAL
        S.pc = 0x4c26c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c048] = 3

EsoDoom.AotBlocks[0x4c04c] = function(S)
        -- 0x0004c04c ADDI
        S.R15 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c050 JAL
        S.pc = 0x4c26c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c04c] = 2

EsoDoom.AotBlocks[0x4c054] = function(S)
        -- 0x0004c054 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c058 JAL
        S.pc = 0x4bddc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c054] = 2

EsoDoom.AotBlocks[0x4c05c] = function(S)
        -- 0x0004c05c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c060 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0004c064 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c068 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x1), 0xFFFFFFFF)
        -- 0x0004c06c SW
        S.mem[(S.R16 + (8))] = S.R13
        -- 0x0004c070 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c074 SW
        S.mem[(S.R13 + (4))] = S.R12
        -- 0x0004c078 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c07c JAL
        S.R1 = 0x4c080
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c05c] = 9

EsoDoom.AotBlocks[0x4c080] = function(S)
        -- 0x0004c080 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c084 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004c088 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004c08c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c090 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004c094 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c080] = 6

EsoDoom.AotBlocks[0x4c098] = function(S)
        -- 0x0004c098 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004c09c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c0a0 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c0a4 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0004c0a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c0ac ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c0b0 SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x0004c0b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c0b8 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c0bc JAL
        S.R1 = 0x4c0c0
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c098] = 10

EsoDoom.AotBlocks[0x4c0c0] = function(S)
        -- 0x0004c0c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c0c4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004c0c8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004c0cc ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c0d0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004c0d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0c0] = 6

EsoDoom.AotBlocks[0x4c0d8] = function(S)
        -- 0x0004c0d8 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004c0dc ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0004c0e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x4bd68 else S.pc = 0x4c0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0d8] = 3

EsoDoom.AotBlocks[0x4c0e4] = function(S)
        -- 0x0004c0e4 JAL
        S.pc = 0x4bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0e4] = 1

EsoDoom.AotBlocks[0x4c0e8] = function(S)
        -- 0x0004c0e8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 9), 0xFFFFFFFF)
        -- 0x0004c0ec ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004c0f0 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c24c else S.pc = 0x4c0f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0e8] = 3

EsoDoom.AotBlocks[0x4c0f4] = function(S)
        -- 0x0004c0f4 ADDI
        S.R11 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0004c0f8 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c37c else S.pc = 0x4c0fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0f4] = 2

EsoDoom.AotBlocks[0x4c0fc] = function(S)
        -- 0x0004c0fc ADDI
        S.R10 = BitAnd((S.R12 + (92)), 0xFFFFFFFF)
        -- 0x0004c100 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c104 ADDI
        S.R11 = BitAnd((S.R12 + (91)), 0xFFFFFFFF)
        -- 0x0004c108 ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004c10c LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004c110 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c114 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4c124 else S.pc = 0x4c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0fc] = 7

EsoDoom.AotBlocks[0x4c108] = function(S)
        -- 0x0004c108 ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004c10c LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004c110 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c114 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4c124 else S.pc = 0x4c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c108] = 4

EsoDoom.AotBlocks[0x4c118] = function(S)
        -- 0x0004c118 JAL
        S.pc = 0x4c2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c118] = 1

EsoDoom.AotBlocks[0x4c11c] = function(S)
        -- 0x0004c11c LW
        S.R12 = S.mem[(S.R12 + (8))] or 0
        -- 0x0004c120 BEQ
        if S.R10 == S.R12 then S.pc = 0x4c130 else S.pc = 0x4c124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c11c] = 2

EsoDoom.AotBlocks[0x4c124] = function(S)
        -- 0x0004c124 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c128 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffc)
        -- 0x0004c12c BLTU
        if S.R14 < S.R11 then S.pc = 0x4c11c else S.pc = 0x4c130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c124] = 3

EsoDoom.AotBlocks[0x4c130] = function(S)
        -- 0x0004c130 LW
        S.R10 = S.mem[(S.R12 + (12))] or 0
        -- 0x0004c134 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0004c138 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0004c13c SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0004c140 SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x0004c144 JAL
        S.pc = 0x4bddc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c130] = 6

EsoDoom.AotBlocks[0x4c134] = function(S)
        -- 0x0004c134 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0004c138 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0004c13c SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0004c140 SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x0004c144 JAL
        S.pc = 0x4bddc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c134] = 5

EsoDoom.AotBlocks[0x4c148] = function(S)
        -- 0x0004c148 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0004c14c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4c28c else S.pc = 0x4c150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c148] = 2

EsoDoom.AotBlocks[0x4c150] = function(S)
        -- 0x0004c150 ADDI
        S.R14 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0004c154 BLTU
        if S.R14 < S.R15 then S.pc = 0x4c398 else S.pc = 0x4c158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c150] = 2

EsoDoom.AotBlocks[0x4c158] = function(S)
        -- 0x0004c158 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0004c15c ADDI
        S.R17 = BitAnd((S.R15 + (111)), 0xFFFFFFFF)
        -- 0x0004c160 ADDI
        S.R28 = BitAnd((S.R15 + (110)), 0xFFFFFFFF)
        -- 0x0004c164 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c168 JAL
        S.pc = 0x4bd24
        return
end
EsoDoom.AotBlockInsnCounts[0x4c158] = 5

EsoDoom.AotBlocks[0x4c16c] = function(S)
        -- 0x0004c16c ADDI
        S.R31 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004c170 ANDI
        S.R15 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004c174 ADDI
        S.R6 = BitAnd((S.R6 + (8)), 0xFFFFFFFF)
        -- 0x0004c178 BEQ
        if S.R15 == S.R0 then S.pc = 0x4c2a8 else S.pc = 0x4c17c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c16c] = 4

EsoDoom.AotBlocks[0x4c17c] = function(S)
        -- 0x0004c17c LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c180 JAL
        S.pc = 0x4be30
        return
end
EsoDoom.AotBlockInsnCounts[0x4c17c] = 2

EsoDoom.AotBlocks[0x4c184] = function(S)
        -- 0x0004c184 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004c188 ORI
        S.R17 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c18c SW
        S.mem[(S.R15 + (4))] = S.R17
        -- 0x0004c190 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0004c194 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0004c198 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c19c SW
        S.mem[(S.R16 + (20))] = S.R13
        -- 0x0004c1a0 SW
        S.mem[(S.R16 + (16))] = S.R13
        -- 0x0004c1a4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x0004c1a8 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004c1ac SW
        S.mem[(S.R13 + (12))] = S.R29
        -- 0x0004c1b0 SW
        S.mem[(S.R13 + (8))] = S.R29
        -- 0x0004c1b4 SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x0004c1b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c1bc SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0004c1c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c1c4 JAL
        S.R1 = 0x4c1c8
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c184] = 17

EsoDoom.AotBlocks[0x4c1c8] = function(S)
        -- 0x0004c1c8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c1cc ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c1d0 JAL
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1c8] = 3

EsoDoom.AotBlocks[0x4c1d4] = function(S)
        -- 0x0004c1d4 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x0004c1d8 ADDI
        S.R14 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0004c1dc JAL
        S.pc = 0x4bc64
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1d4] = 3

EsoDoom.AotBlocks[0x4c1e0] = function(S)
        -- 0x0004c1e0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c1e4 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c1e8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c1ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c1f0 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c1f4 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c1f8 JAL
        S.R1 = 0x4c1fc
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1e0] = 7

EsoDoom.AotBlocks[0x4c1fc] = function(S)
        -- 0x0004c1fc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c200 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c204 JAL
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1fc] = 3

EsoDoom.AotBlocks[0x4c208] = function(S)
        -- 0x0004c208 ORI
        S.R11 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c20c SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0004c210 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c214 SW
        S.mem[(S.R16 + (20))] = S.R13
        -- 0x0004c218 SW
        S.mem[(S.R16 + (16))] = S.R13
        -- 0x0004c21c ORI
        S.R11 = BitAnd(EsoDoom.BitOr(S.R12, 0x1), 0xFFFFFFFF)
        -- 0x0004c220 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c224 SW
        S.mem[(S.R13 + (12))] = S.R29
        -- 0x0004c228 SW
        S.mem[(S.R13 + (8))] = S.R29
        -- 0x0004c22c SW
        S.mem[(S.R13 + (4))] = S.R11
        -- 0x0004c230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c234 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c238 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c23c JAL
        S.R1 = 0x4c240
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c208] = 14

EsoDoom.AotBlocks[0x4c240] = function(S)
        -- 0x0004c240 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c244 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c248 JAL
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c240] = 3

EsoDoom.AotBlocks[0x4c24c] = function(S)
        -- 0x0004c24c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0004c250 ADDI
        S.R10 = BitAnd((S.R12 + (57)), 0xFFFFFFFF)
        -- 0x0004c254 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c258 ADDI
        S.R11 = BitAnd((S.R12 + (56)), 0xFFFFFFFF)
        -- 0x0004c25c JAL
        S.pc = 0x4c108
        return
end
EsoDoom.AotBlockInsnCounts[0x4c24c] = 5

EsoDoom.AotBlocks[0x4c260] = function(S)
        -- 0x0004c260 BEQ
        if S.R15 == S.R16 then S.pc = 0x4c3b4 else S.pc = 0x4c264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c260] = 1

EsoDoom.AotBlocks[0x4c264] = function(S)
        -- 0x0004c264 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c268 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004c26c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004c270 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004c274 BLTU
        if S.R14 < S.R13 then S.pc = 0x4c280 else S.pc = 0x4c278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c264] = 5

EsoDoom.AotBlocks[0x4c26c] = function(S)
        -- 0x0004c26c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004c270 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004c274 BLTU
        if S.R14 < S.R13 then S.pc = 0x4c280 else S.pc = 0x4c278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c26c] = 3

EsoDoom.AotBlocks[0x4c278] = function(S)
        -- 0x0004c278 SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (16)) and 1 or 0 end
        -- 0x0004c27c BEQ
        if S.R14 == S.R0 then S.pc = 0x4c05c else S.pc = 0x4c280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c278] = 2

EsoDoom.AotBlocks[0x4c280] = function(S)
        -- 0x0004c280 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c284 JAL
        S.R1 = 0x4c288
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c280] = 2

EsoDoom.AotBlocks[0x4c288] = function(S)
        -- 0x0004c288 JAL
        S.pc = 0x4bcd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c288] = 1

EsoDoom.AotBlocks[0x4c28c] = function(S)
        -- 0x0004c28c ADDI
        S.R17 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0004c290 ADDI
        S.R28 = BitAnd((S.R15 + (91)), 0xFFFFFFFF)
        -- 0x0004c294 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c298 JAL
        S.pc = 0x4bd24
        return
end
EsoDoom.AotBlockInsnCounts[0x4c28c] = 4

EsoDoom.AotBlocks[0x4c29c] = function(S)
        -- 0x0004c29c LW
        S.R15 = S.mem[(S.R30 + (8))] or 0
        -- 0x0004c2a0 ADDI
        S.R17 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0004c2a4 BNE
        if S.R15 ~= S.R30 then S.pc = 0x4c4b0 else S.pc = 0x4c2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c29c] = 3

EsoDoom.AotBlocks[0x4c2a8] = function(S)
        -- 0x0004c2a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0x3)
        -- 0x0004c2ac ADDI
        S.R30 = BitAnd((S.R30 + (-8)), 0xFFFFFFFF)
        -- 0x0004c2b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4c29c else S.pc = 0x4c2b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2a8] = 3

EsoDoom.AotBlocks[0x4c2b4] = function(S)
        -- 0x0004c2b4 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c2b8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004c2bc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004c2c0 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x0004c2c4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c2c8 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004c2cc BGEU
        if S.R14 >= S.R15 then S.pc = 0x4be94 else S.pc = 0x4c2d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2b4] = 7

EsoDoom.AotBlocks[0x4c2c4] = function(S)
        -- 0x0004c2c4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c2c8 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004c2cc BGEU
        if S.R14 >= S.R15 then S.pc = 0x4be94 else S.pc = 0x4c2d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2c4] = 3

EsoDoom.AotBlocks[0x4c2d0] = function(S)
        -- 0x0004c2d0 AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0004c2d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4c2e8 else S.pc = 0x4c2d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2d0] = 2

EsoDoom.AotBlocks[0x4c2d8] = function(S)
        -- 0x0004c2d8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c2dc AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0004c2e0 ADDI
        S.R31 = BitAnd((S.R31 + (4)), 0xFFFFFFFF)
        -- 0x0004c2e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4c2d8 else S.pc = 0x4c2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2d8] = 4

EsoDoom.AotBlocks[0x4c2e8] = function(S)
        -- 0x0004c2e8 ADDI
        S.R17 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004c2ec JAL
        S.pc = 0x4be1c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2e8] = 2

EsoDoom.AotBlocks[0x4c2f0] = function(S)
        -- 0x0004c2f0 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0004c2f4 JAL
        S.pc = 0x4bed8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2f0] = 2

EsoDoom.AotBlocks[0x4c2f8] = function(S)
        -- 0x0004c2f8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004c2fc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004c300 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004c304 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0004c308 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004c30c JAL
        S.pc = 0x4c134
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2f8] = 6

EsoDoom.AotBlocks[0x4c310] = function(S)
        -- 0x0004c310 ADD
        S.R12 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x0004c314 SUB
        S.R11 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0004c318 SLLI
        S.R11 = BitAnd((S.R11 * 1048576), 0xFFFFFFFF)
        -- 0x0004c31c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 20), 0xFFFFFFFF)
        -- 0x0004c320 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c324 SW
        S.mem[(S.R2 + (40))] = S.R29
        -- 0x0004c328 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x0004c32c SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004c330 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0004c334 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0004c338 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0004c33c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004c340 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x0004c344 JAL
        S.R1 = 0x4c348
        S.pc = 0x544b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c310] = 14

EsoDoom.AotBlocks[0x4c348] = function(S)
        -- 0x0004c348 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c34c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004c350 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c354 LW
        S.R28 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c358 LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c35c LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c360 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004c364 LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004c368 LW
        S.R29 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004c36c BNE
        if S.R14 ~= S.R10 then S.pc = 0x4bfd8 else S.pc = 0x4c370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c348] = 10

EsoDoom.AotBlocks[0x4c370] = function(S)
        -- 0x0004c370 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c374 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c378 JAL
        S.pc = 0x4bfd8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c370] = 3

EsoDoom.AotBlocks[0x4c37c] = function(S)
        -- 0x0004c37c ADDI
        S.R11 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0004c380 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c3fc else S.pc = 0x4c384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c37c] = 2

EsoDoom.AotBlocks[0x4c384] = function(S)
        -- 0x0004c384 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x0004c388 ADDI
        S.R10 = BitAnd((S.R12 + (111)), 0xFFFFFFFF)
        -- 0x0004c38c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c390 ADDI
        S.R11 = BitAnd((S.R12 + (110)), 0xFFFFFFFF)
        -- 0x0004c394 JAL
        S.pc = 0x4c108
        return
end
EsoDoom.AotBlockInsnCounts[0x4c384] = 5

EsoDoom.AotBlocks[0x4c398] = function(S)
        -- 0x0004c398 ADDI
        S.R14 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x0004c39c BLTU
        if S.R14 < S.R15 then S.pc = 0x4c418 else S.pc = 0x4c3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c398] = 2

EsoDoom.AotBlocks[0x4c3a0] = function(S)
        -- 0x0004c3a0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 15), 0xFFFFFFFF)
        -- 0x0004c3a4 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0004c3a8 ADDI
        S.R28 = BitAnd((S.R15 + (119)), 0xFFFFFFFF)
        -- 0x0004c3ac SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c3b0 JAL
        S.pc = 0x4bd24
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3a0] = 5

EsoDoom.AotBlocks[0x4c3b4] = function(S)
        -- 0x0004c3b4 AUIPC
        S.R29 = 0x4cc3b4
        -- 0x0004c3b8 ADDI
        S.R29 = BitAnd((S.R29 + (-1344)), 0xFFFFFFFF)
        -- 0x0004c3bc LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c3c0 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004c3c4 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c3c8 JAL
        S.pc = 0x4bf38
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3b4] = 6

EsoDoom.AotBlocks[0x4c3cc] = function(S)
        -- 0x0004c3cc SLLI
        S.R10 = BitAnd((S.R10 * 1048576), 0xFFFFFFFF)
        -- 0x0004c3d0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4bf38 else S.pc = 0x4c3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3cc] = 2

EsoDoom.AotBlocks[0x4c3d4] = function(S)
        -- 0x0004c3d4 LW
        S.R28 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c3d8 ADD
        S.R11 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0004c3dc ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x0004c3e0 SW
        S.mem[(S.R28 + (4))] = S.R14
        -- 0x0004c3e4 JAL
        S.pc = 0x4c034
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3d4] = 5

EsoDoom.AotBlocks[0x4c3e8] = function(S)
        -- 0x0004c3e8 SW
        S.mem[(S.R30 + (0))] = S.R28
        -- 0x0004c3ec JAL
        S.pc = 0x4bf50
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3e8] = 2

EsoDoom.AotBlocks[0x4c3f0] = function(S)
        -- 0x0004c3f0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004c3f4 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c3f8 JAL
        S.pc = 0x4c280
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3f0] = 3

EsoDoom.AotBlocks[0x4c3fc] = function(S)
        -- 0x0004c3fc ADDI
        S.R11 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x0004c400 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c478 else S.pc = 0x4c404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3fc] = 2

EsoDoom.AotBlocks[0x4c404] = function(S)
        -- 0x0004c404 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 15), 0xFFFFFFFF)
        -- 0x0004c408 ADDI
        S.R10 = BitAnd((S.R12 + (120)), 0xFFFFFFFF)
        -- 0x0004c40c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c410 ADDI
        S.R11 = BitAnd((S.R12 + (119)), 0xFFFFFFFF)
        -- 0x0004c414 JAL
        S.pc = 0x4c108
        return
end
EsoDoom.AotBlockInsnCounts[0x4c404] = 5

EsoDoom.AotBlocks[0x4c418] = function(S)
        -- 0x0004c418 ADDI
        S.R14 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0004c41c BLTU
        if S.R14 < S.R15 then S.pc = 0x4c494 else S.pc = 0x4c420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c418] = 2

EsoDoom.AotBlocks[0x4c420] = function(S)
        -- 0x0004c420 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 18), 0xFFFFFFFF)
        -- 0x0004c424 ADDI
        S.R17 = BitAnd((S.R15 + (125)), 0xFFFFFFFF)
        -- 0x0004c428 ADDI
        S.R28 = BitAnd((S.R15 + (124)), 0xFFFFFFFF)
        -- 0x0004c42c SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c430 JAL
        S.pc = 0x4bd24
        return
end
EsoDoom.AotBlockInsnCounts[0x4c420] = 5

EsoDoom.AotBlocks[0x4c434] = function(S)
        -- 0x0004c434 ADDI
        S.R30 = BitAnd((S.R30 + (-8)), 0xFFFFFFFF)
        -- 0x0004c438 ADD
        S.R14 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0004c43c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c440 JAL
        S.pc = 0x4bfd8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c434] = 4

EsoDoom.AotBlocks[0x4c444] = function(S)
        -- 0x0004c444 ADDI
        S.R11 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c448 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c44c SW
        S.mem[(S.R2 + (20))] = S.R29
        -- 0x0004c450 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0004c454 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004c458 JAL
        S.R1 = 0x4c45c
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c444] = 6

EsoDoom.AotBlocks[0x4c45c] = function(S)
        -- 0x0004c45c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c460 LW
        S.R29 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c464 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c468 LW
        S.R28 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c46c LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c470 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c474 JAL
        S.pc = 0x4c034
        return
end
EsoDoom.AotBlockInsnCounts[0x4c45c] = 7

EsoDoom.AotBlocks[0x4c478] = function(S)
        -- 0x0004c478 ADDI
        S.R11 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0004c47c BLTU
        if S.R11 < S.R12 then S.pc = 0x4c4a4 else S.pc = 0x4c480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c478] = 2

EsoDoom.AotBlocks[0x4c480] = function(S)
        -- 0x0004c480 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 18), 0xFFFFFFFF)
        -- 0x0004c484 ADDI
        S.R10 = BitAnd((S.R12 + (125)), 0xFFFFFFFF)
        -- 0x0004c488 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c48c ADDI
        S.R11 = BitAnd((S.R12 + (124)), 0xFFFFFFFF)
        -- 0x0004c490 JAL
        S.pc = 0x4c108
        return
end
EsoDoom.AotBlockInsnCounts[0x4c480] = 5

EsoDoom.AotBlocks[0x4c494] = function(S)
        -- 0x0004c494 ADDI
        S.R10 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x0004c498 ADDI
        S.R17 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0004c49c ADDI
        S.R28 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0004c4a0 JAL
        S.pc = 0x4bd24
        return
end
EsoDoom.AotBlockInsnCounts[0x4c494] = 4

EsoDoom.AotBlocks[0x4c4a4] = function(S)
        -- 0x0004c4a4 ADDI
        S.R10 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x0004c4a8 ADDI
        S.R11 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0004c4ac JAL
        S.pc = 0x4c108
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4a4] = 3

EsoDoom.AotBlocks[0x4c4b0] = function(S)
        -- 0x0004c4b0 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c4b4 JAL
        S.pc = 0x4c2c4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4b0] = 2

EsoDoom.AotBlocks[0x4c4b8] = function(S)
        -- 0x0004c4b8 ADDI
        S.R10 = BitAnd((S.R3 + (796)), 0xFFFFFFFF)
        -- 0x0004c4bc JAL
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4b8] = 2

EsoDoom.AotBlocks[0x4c4c0] = function(S)
        -- 0x0004c4c0 ADDI
        S.R10 = BitAnd((S.R3 + (796)), 0xFFFFFFFF)
        -- 0x0004c4c4 JAL
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4c0] = 2

EsoDoom.AotBlocks[0x4c4c8] = function(S)
        -- 0x0004c4c8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c4cc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004c4d0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c4d4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c4d8 JAL
        S.pc = 0x4c4dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4c8] = 5

EsoDoom.AotBlocks[0x4c4cc] = function(S)
        -- 0x0004c4cc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004c4d0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c4d4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c4d8 JAL
        S.pc = 0x4c4dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4cc] = 4

EsoDoom.AotBlocks[0x4c4dc] = function(S)
        -- 0x0004c4dc BEQ
        if S.R11 == S.R0 then S.pc = 0x4c6c8 else S.pc = 0x4c4e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4dc] = 1

EsoDoom.AotBlocks[0x4c4e0] = function(S)
        -- 0x0004c4e0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004c4e4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004c4e8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004c4ec ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c4f0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004c4f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c4f8 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x0004c4fc JAL
        S.R1 = 0x4c500
        S.pc = 0x4c4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4e0] = 8

EsoDoom.AotBlocks[0x4c500] = function(S)
        -- 0x0004c500 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c504 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004c508 ADDI
        S.R15 = BitAnd((S.R11 + (11)), 0xFFFFFFFF)
        -- 0x0004c50c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4c638 else S.pc = 0x4c510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c500] = 4

EsoDoom.AotBlocks[0x4c510] = function(S)
        -- 0x0004c510 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0004c514 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c518 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004c51c BLTU
        if S.R15 < S.R11 then S.pc = 0x4c700 else S.pc = 0x4c520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c510] = 4

EsoDoom.AotBlocks[0x4c51c] = function(S)
        -- 0x0004c51c BLTU
        if S.R15 < S.R11 then S.pc = 0x4c700 else S.pc = 0x4c520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c51c] = 1

EsoDoom.AotBlocks[0x4c520] = function(S)
        -- 0x0004c520 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4c700 else S.pc = 0x4c524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c520] = 1

EsoDoom.AotBlocks[0x4c524] = function(S)
        -- 0x0004c524 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c528 ADDI
        S.R16 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0004c52c ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c530 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c65c else S.pc = 0x4c534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c524] = 4

EsoDoom.AotBlocks[0x4c534] = function(S)
        -- 0x0004c534 AUIPC
        S.R17 = 0x491534
        -- 0x0004c538 LW
        S.R17 = S.mem[(S.R17 + (-1888))] or 0
        -- 0x0004c53c ADD
        S.R6 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c540 LW
        S.R10 = S.mem[(S.R6 + (4))] or 0
        -- 0x0004c544 BEQ
        if S.R17 == S.R6 then S.pc = 0x4c724 else S.pc = 0x4c548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c534] = 5

EsoDoom.AotBlocks[0x4c548] = function(S)
        -- 0x0004c548 ANDI
        S.R17 = EsoDoom.BitAnd(S.R10, 0xfffffffe)
        -- 0x0004c54c ADD
        S.R17 = BitAnd((S.R6 + S.R17), 0xFFFFFFFF)
        -- 0x0004c550 LW
        S.R17 = S.mem[(S.R17 + (4))] or 0
        -- 0x0004c554 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x1)
        -- 0x0004c558 BNE
        if S.R17 ~= S.R0 then S.pc = 0x4c6ac else S.pc = 0x4c55c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c548] = 5

EsoDoom.AotBlocks[0x4c55c] = function(S)
        -- 0x0004c55c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x0004c560 ADD
        S.R17 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004c564 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c648 else S.pc = 0x4c568 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c55c] = 3

EsoDoom.AotBlocks[0x4c568] = function(S)
        -- 0x0004c568 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c56c BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c594 else S.pc = 0x4c570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c568] = 2

EsoDoom.AotBlocks[0x4c570] = function(S)
        -- 0x0004c570 LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c574 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c578 LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c57c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c580 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004c584 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c588 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c8b4 else S.pc = 0x4c58c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c570] = 7

EsoDoom.AotBlocks[0x4c58c] = function(S)
        -- 0x0004c58c ADD
        S.R17 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004c590 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c82c else S.pc = 0x4c594 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c58c] = 2

EsoDoom.AotBlocks[0x4c594] = function(S)
        -- 0x0004c594 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c598 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004c59c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0004c5a0 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004c5a4 JAL
        S.R1 = 0x4c5a8
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4c594] = 5

EsoDoom.AotBlocks[0x4c5a8] = function(S)
        -- 0x0004c5a8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c5ac LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004c5b0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004c5b4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c5b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x4ca10 else S.pc = 0x4c5bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5a8] = 5

EsoDoom.AotBlocks[0x4c5bc] = function(S)
        -- 0x0004c5bc LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c5c0 ADDI
        S.R11 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c5c4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffe)
        -- 0x0004c5c8 ADD
        S.R12 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x0004c5cc BEQ
        if S.R12 == S.R11 then S.pc = 0x4c7f8 else S.pc = 0x4c5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5bc] = 5

EsoDoom.AotBlocks[0x4c5d0] = function(S)
        -- 0x0004c5d0 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c5d4 ADDI
        S.R15 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c5d8 BLTU
        if S.R15 < S.R12 then S.pc = 0x4c8a0 else S.pc = 0x4c5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5d0] = 3

EsoDoom.AotBlocks[0x4c5dc] = function(S)
        -- 0x0004c5dc ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c5e0 BLTU
        if S.R14 < S.R12 then S.pc = 0x4c808 else S.pc = 0x4c5e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5dc] = 2

EsoDoom.AotBlocks[0x4c5e4] = function(S)
        -- 0x0004c5e4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c5e8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c5ec LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004c5f0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0004c5f4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c5f8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0004c5fc LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004c600 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0004c604 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c608 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c60c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c610 JAL
        S.R1 = 0x4c614
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5e4] = 12

EsoDoom.AotBlocks[0x4c5ec] = function(S)
        -- 0x0004c5ec LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004c5f0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0004c5f4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c5f8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0004c5fc LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004c600 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0004c604 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c608 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c60c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c610 JAL
        S.R1 = 0x4c614
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5ec] = 10

EsoDoom.AotBlocks[0x4c604] = function(S)
        -- 0x0004c604 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c608 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c60c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c610 JAL
        S.R1 = 0x4c614
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c604] = 4

EsoDoom.AotBlocks[0x4c614] = function(S)
        -- 0x0004c614 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c618 JAL
        S.R1 = 0x4c61c
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c614] = 2

EsoDoom.AotBlocks[0x4c61c] = function(S)
        -- 0x0004c61c LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c620 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c624 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c628 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c62c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c630 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c634 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c61c] = 7

EsoDoom.AotBlocks[0x4c638] = function(S)
        -- 0x0004c638 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004c63c ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c640 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c644 JAL
        S.pc = 0x4c51c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c638] = 4

EsoDoom.AotBlocks[0x4c648] = function(S)
        -- 0x0004c648 LW
        S.R13 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c64c LW
        S.R12 = S.mem[(S.R6 + (8))] or 0
        -- 0x0004c650 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c654 SW
        S.mem[(S.R12 + (12))] = S.R13
        -- 0x0004c658 SW
        S.mem[(S.R13 + (8))] = S.R12
        -- 0x0004c65c LW
        S.R13 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c660 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004c664 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c668 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0004c66c ADD
        S.R12 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c670 BLTU
        if S.R11 < S.R10 then S.pc = 0x4c6d0 else S.pc = 0x4c674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c648] = 11

EsoDoom.AotBlocks[0x4c65c] = function(S)
        -- 0x0004c65c LW
        S.R13 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c660 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004c664 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c668 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0004c66c ADD
        S.R12 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c670 BLTU
        if S.R11 < S.R10 then S.pc = 0x4c6d0 else S.pc = 0x4c674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c65c] = 6

EsoDoom.AotBlocks[0x4c674] = function(S)
        -- 0x0004c674 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004c678 SW
        S.mem[(S.R16 + (4))] = S.R13
        -- 0x0004c67c LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c680 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0004c684 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0004c688 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c68c JAL
        S.R1 = 0x4c690
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c674] = 7

EsoDoom.AotBlocks[0x4c688] = function(S)
        -- 0x0004c688 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c68c JAL
        S.R1 = 0x4c690
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c688] = 2

EsoDoom.AotBlocks[0x4c690] = function(S)
        -- 0x0004c690 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c694 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c698 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c69c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c6a0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c6a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c6a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c690] = 7

EsoDoom.AotBlocks[0x4c694] = function(S)
        -- 0x0004c694 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c698 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c69c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c6a0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c6a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c6a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c694] = 6

EsoDoom.AotBlocks[0x4c6ac] = function(S)
        -- 0x0004c6ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c6b0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c594 else S.pc = 0x4c6b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6ac] = 2

EsoDoom.AotBlocks[0x4c6b4] = function(S)
        -- 0x0004c6b4 LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c6b8 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c6bc LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c6c0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c6c4 JAL
        S.pc = 0x4c58c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6b4] = 5

EsoDoom.AotBlocks[0x4c6c8] = function(S)
        -- 0x0004c6c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004c6cc JAL
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6c8] = 2

EsoDoom.AotBlocks[0x4c6d0] = function(S)
        -- 0x0004c6d0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004c6d4 SW
        S.mem[(S.R16 + (4))] = S.R13
        -- 0x0004c6d8 ADD
        S.R11 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0004c6dc ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x0004c6e0 SW
        S.mem[(S.R11 + (4))] = S.R10
        -- 0x0004c6e4 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c6e8 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004c6ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6f0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0004c6f4 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0004c6f8 JAL
        S.R1 = 0x4c6fc
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6d0] = 11

EsoDoom.AotBlocks[0x4c6fc] = function(S)
        -- 0x0004c6fc JAL
        S.pc = 0x4c688
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6fc] = 1

EsoDoom.AotBlocks[0x4c700] = function(S)
        -- 0x0004c700 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004c704 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0004c708 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c70c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c710 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c714 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c718 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c71c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c720 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c700] = 9

EsoDoom.AotBlocks[0x4c70c] = function(S)
        -- 0x0004c70c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c710 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c714 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c718 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c71c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c720 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c70c] = 6

EsoDoom.AotBlocks[0x4c724] = function(S)
        -- 0x0004c724 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x0004c728 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c72c ADDI
        S.R6 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x0004c730 BGE
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c988 else S.pc = 0x4c734 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c724] = 4

EsoDoom.AotBlocks[0x4c734] = function(S)
        -- 0x0004c734 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c738 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c594 else S.pc = 0x4c73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c734] = 2

EsoDoom.AotBlocks[0x4c73c] = function(S)
        -- 0x0004c73c LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c740 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c744 LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c748 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c74c ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004c750 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c754 BLT
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c58c else S.pc = 0x4c758 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c73c] = 7

EsoDoom.AotBlocks[0x4c758] = function(S)
        -- 0x0004c758 LW
        S.R13 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c75c LW
        S.R11 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c760 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c764 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c768 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c76c SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c770 ADDI
        S.R13 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c774 BLTU
        if S.R14 < S.R12 then S.pc = 0x4ca60 else S.pc = 0x4c778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c758] = 8

EsoDoom.AotBlocks[0x4c778] = function(S)
        -- 0x0004c778 ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c77c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c780 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c7a4 else S.pc = 0x4c784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c778] = 3

EsoDoom.AotBlocks[0x4c784] = function(S)
        -- 0x0004c784 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c788 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c78c SW
        S.mem[(S.R28 + (8))] = S.R11
        -- 0x0004c790 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c794 SW
        S.mem[(S.R28 + (12))] = S.R11
        -- 0x0004c798 BLTU
        if S.R14 < S.R12 then S.pc = 0x4caac else S.pc = 0x4c79c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c784] = 6

EsoDoom.AotBlocks[0x4c79c] = function(S)
        -- 0x0004c79c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c7a0 ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c7a4 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c7a8 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c7ac LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c7b0 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c7b4 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c7b8 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c7bc ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c7c0 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c7c4 AUIPC
        S.R11 = 0x4907c4
        -- 0x0004c7c8 SW
        S.mem[(S.R11 + (1552))] = S.R12
        -- 0x0004c7cc ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c7d0 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c7d4 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c7d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c7dc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c7e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c7e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c7e8 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c7ec JAL
        S.R1 = 0x4c7f0
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c79c] = 21

EsoDoom.AotBlocks[0x4c7a4] = function(S)
        -- 0x0004c7a4 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c7a8 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c7ac LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c7b0 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c7b4 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c7b8 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c7bc ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c7c0 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c7c4 AUIPC
        S.R11 = 0x4907c4
        -- 0x0004c7c8 SW
        S.mem[(S.R11 + (1552))] = S.R12
        -- 0x0004c7cc ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c7d0 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c7d4 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c7d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c7dc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c7e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c7e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c7e8 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c7ec JAL
        S.R1 = 0x4c7f0
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7a4] = 19

EsoDoom.AotBlocks[0x4c7bc] = function(S)
        -- 0x0004c7bc ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c7c0 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c7c4 AUIPC
        S.R11 = 0x4907c4
        -- 0x0004c7c8 SW
        S.mem[(S.R11 + (1552))] = S.R12
        -- 0x0004c7cc ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c7d0 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c7d4 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c7d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c7dc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c7e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c7e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c7e8 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c7ec JAL
        S.R1 = 0x4c7f0
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7bc] = 13

EsoDoom.AotBlocks[0x4c7f0] = function(S)
        -- 0x0004c7f0 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c7f4 JAL
        S.pc = 0x4c694
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7f0] = 2

EsoDoom.AotBlocks[0x4c7f8] = function(S)
        -- 0x0004c7f8 LW
        S.R13 = S.mem[(S.R10 + (-4))] or 0
        -- 0x0004c7fc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0004c800 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004c804 JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7f8] = 4

EsoDoom.AotBlocks[0x4c808] = function(S)
        -- 0x0004c808 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c80c ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c810 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0004c814 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c818 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x0004c81c BLTU
        if S.R14 < S.R12 then S.pc = 0x4c938 else S.pc = 0x4c820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c808] = 6

EsoDoom.AotBlocks[0x4c820] = function(S)
        -- 0x0004c820 ADDI
        S.R14 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c824 ADDI
        S.R15 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x0004c828 JAL
        S.pc = 0x4c5ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4c820] = 3

EsoDoom.AotBlocks[0x4c82c] = function(S)
        -- 0x0004c82c LW
        S.R13 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c830 LW
        S.R11 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c834 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c838 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c83c SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c840 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c844 ADDI
        S.R13 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c848 BLTU
        if S.R10 < S.R12 then S.pc = 0x4c958 else S.pc = 0x4c84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c82c] = 8

EsoDoom.AotBlocks[0x4c84c] = function(S)
        -- 0x0004c84c ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c850 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c854 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c878 else S.pc = 0x4c858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c84c] = 3

EsoDoom.AotBlocks[0x4c858] = function(S)
        -- 0x0004c858 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c85c ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c860 SW
        S.mem[(S.R28 + (8))] = S.R11
        -- 0x0004c864 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c868 SW
        S.mem[(S.R28 + (12))] = S.R11
        -- 0x0004c86c BLTU
        if S.R14 < S.R12 then S.pc = 0x4c9f0 else S.pc = 0x4c870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c858] = 6

EsoDoom.AotBlocks[0x4c870] = function(S)
        -- 0x0004c870 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c874 ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c878 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c87c SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c880 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c884 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c888 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c88c SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c890 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c894 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c898 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c89c JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c870] = 12

EsoDoom.AotBlocks[0x4c878] = function(S)
        -- 0x0004c878 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c87c SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c880 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c884 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c888 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c88c SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c890 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c894 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c898 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c89c JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c878] = 10

EsoDoom.AotBlocks[0x4c890] = function(S)
        -- 0x0004c890 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c894 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c898 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c89c JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c890] = 4

EsoDoom.AotBlocks[0x4c8a0] = function(S)
        -- 0x0004c8a0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c8a4 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0004c8a8 JAL
        S.R1 = 0x4c8ac
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8a0] = 3

EsoDoom.AotBlocks[0x4c8ac] = function(S)
        -- 0x0004c8ac LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c8b0 JAL
        S.pc = 0x4c604
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8ac] = 2

EsoDoom.AotBlocks[0x4c8b4] = function(S)
        -- 0x0004c8b4 LW
        S.R13 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c8b8 LW
        S.R11 = S.mem[(S.R6 + (8))] or 0
        -- 0x0004c8bc ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c8c0 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c8c4 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c8c8 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c8cc LW
        S.R14 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c8d0 LW
        S.R13 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c8d4 ADDI
        S.R16 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c8d8 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0004c8dc SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c8e0 BLTU
        if S.R10 < S.R12 then S.pc = 0x4c9c0 else S.pc = 0x4c8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8b4] = 12

EsoDoom.AotBlocks[0x4c8e4] = function(S)
        -- 0x0004c8e4 ADDI
        S.R13 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c8e8 ADDI
        S.R14 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c8ec BGEU
        if S.R13 >= S.R12 then S.pc = 0x4c910 else S.pc = 0x4c8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8e4] = 3

EsoDoom.AotBlocks[0x4c8f0] = function(S)
        -- 0x0004c8f0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c8f4 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c8f8 SW
        S.mem[(S.R28 + (8))] = S.R13
        -- 0x0004c8fc LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c900 SW
        S.mem[(S.R28 + (12))] = S.R13
        -- 0x0004c904 BLTU
        if S.R14 < S.R12 then S.pc = 0x4ca3c else S.pc = 0x4c908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8f0] = 6

EsoDoom.AotBlocks[0x4c908] = function(S)
        -- 0x0004c908 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c90c ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c910 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c914 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004c918 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c91c SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c920 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c924 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c928 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c92c ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c930 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c934 JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c908] = 12

EsoDoom.AotBlocks[0x4c910] = function(S)
        -- 0x0004c910 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c914 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004c918 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c91c SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c920 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c924 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c928 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c92c ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c930 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c934 JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c910] = 10

EsoDoom.AotBlocks[0x4c928] = function(S)
        -- 0x0004c928 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c92c ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c930 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c934 JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c928] = 4

EsoDoom.AotBlocks[0x4c938] = function(S)
        -- 0x0004c938 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c93c SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0004c940 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004c944 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0004c948 BEQ
        if S.R12 == S.R15 then S.pc = 0x4ca20 else S.pc = 0x4c94c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c938] = 5

EsoDoom.AotBlocks[0x4c94c] = function(S)
        -- 0x0004c94c ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004c950 ADDI
        S.R15 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004c954 JAL
        S.pc = 0x4c5ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4c94c] = 3

EsoDoom.AotBlocks[0x4c958] = function(S)
        -- 0x0004c958 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c95c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c960 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004c964 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004c968 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004c96c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c970 JAL
        S.R1 = 0x4c974
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c958] = 7

EsoDoom.AotBlocks[0x4c974] = function(S)
        -- 0x0004c974 LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c978 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004c97c LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004c980 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c984 JAL
        S.pc = 0x4c890
        return
end
EsoDoom.AotBlockInsnCounts[0x4c974] = 5

EsoDoom.AotBlocks[0x4c988] = function(S)
        -- 0x0004c988 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0004c98c SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c990 AUIPC
        S.R13 = 0x490990
        -- 0x0004c994 SW
        S.mem[(S.R13 + (1092))] = S.R16
        -- 0x0004c998 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c99c SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x0004c9a0 LW
        S.R14 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c9a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c9a8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c9ac OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c9b0 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0004c9b4 JAL
        S.R1 = 0x4c9b8
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c988] = 12

EsoDoom.AotBlocks[0x4c9b8] = function(S)
        -- 0x0004c9b8 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c9bc JAL
        S.pc = 0x4c694
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9b8] = 2

EsoDoom.AotBlocks[0x4c9c0] = function(S)
        -- 0x0004c9c0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9c4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c9c8 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004c9cc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004c9d0 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004c9d4 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0004c9d8 JAL
        S.R1 = 0x4c9dc
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9c0] = 7

EsoDoom.AotBlocks[0x4c9dc] = function(S)
        -- 0x0004c9dc LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c9e0 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004c9e4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004c9e8 LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c9ec JAL
        S.pc = 0x4c928
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9dc] = 5

EsoDoom.AotBlocks[0x4c9f0] = function(S)
        -- 0x0004c9f0 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c9f4 SW
        S.mem[(S.R28 + (16))] = S.R14
        -- 0x0004c9f8 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004c9fc SW
        S.mem[(S.R28 + (20))] = S.R14
        -- 0x0004ca00 BEQ
        if S.R12 == S.R10 then S.pc = 0x4ca90 else S.pc = 0x4ca04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9f0] = 5

EsoDoom.AotBlocks[0x4ca04] = function(S)
        -- 0x0004ca04 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004ca08 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004ca0c JAL
        S.pc = 0x4c878
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca04] = 3

EsoDoom.AotBlocks[0x4ca10] = function(S)
        -- 0x0004ca10 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ca14 JAL
        S.R1 = 0x4ca18
        S.pc = 0x4c4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca10] = 2

EsoDoom.AotBlocks[0x4ca18] = function(S)
        -- 0x0004ca18 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ca1c JAL
        S.pc = 0x4c70c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca18] = 2

EsoDoom.AotBlocks[0x4ca20] = function(S)
        -- 0x0004ca20 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004ca24 ADDI
        S.R14 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004ca28 ADDI
        S.R15 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004ca2c SW
        S.mem[(S.R10 + (16))] = S.R12
        -- 0x0004ca30 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004ca34 SW
        S.mem[(S.R10 + (20))] = S.R12
        -- 0x0004ca38 JAL
        S.pc = 0x4c5ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca20] = 7

EsoDoom.AotBlocks[0x4ca3c] = function(S)
        -- 0x0004ca3c LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004ca40 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004ca44 SW
        S.mem[(S.R28 + (16))] = S.R13
        -- 0x0004ca48 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004ca4c SW
        S.mem[(S.R28 + (20))] = S.R13
        -- 0x0004ca50 BEQ
        if S.R12 == S.R14 then S.pc = 0x4cad0 else S.pc = 0x4ca54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca3c] = 6

EsoDoom.AotBlocks[0x4ca54] = function(S)
        -- 0x0004ca54 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004ca58 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004ca5c JAL
        S.pc = 0x4c910
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca54] = 3

EsoDoom.AotBlocks[0x4ca60] = function(S)
        -- 0x0004ca60 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ca64 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca68 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004ca6c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004ca70 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004ca74 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004ca78 JAL
        S.R1 = 0x4ca7c
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca60] = 7

EsoDoom.AotBlocks[0x4ca7c] = function(S)
        -- 0x0004ca7c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ca80 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ca84 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ca88 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ca8c JAL
        S.pc = 0x4c7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca7c] = 5

EsoDoom.AotBlocks[0x4ca90] = function(S)
        -- 0x0004ca90 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004ca94 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004ca98 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004ca9c SW
        S.mem[(S.R28 + (24))] = S.R12
        -- 0x0004caa0 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004caa4 SW
        S.mem[(S.R28 + (28))] = S.R12
        -- 0x0004caa8 JAL
        S.pc = 0x4c878
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca90] = 7

EsoDoom.AotBlocks[0x4caac] = function(S)
        -- 0x0004caac LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004cab0 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004cab4 SW
        S.mem[(S.R28 + (16))] = S.R11
        -- 0x0004cab8 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004cabc SW
        S.mem[(S.R28 + (20))] = S.R11
        -- 0x0004cac0 BEQ
        if S.R12 == S.R14 then S.pc = 0x4caec else S.pc = 0x4cac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4caac] = 6

EsoDoom.AotBlocks[0x4cac4] = function(S)
        -- 0x0004cac4 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cac8 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cacc JAL
        S.pc = 0x4c7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4cac4] = 3

EsoDoom.AotBlocks[0x4cad0] = function(S)
        -- 0x0004cad0 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cad4 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cad8 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cadc SW
        S.mem[(S.R28 + (24))] = S.R13
        -- 0x0004cae0 LW
        S.R13 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cae4 SW
        S.mem[(S.R28 + (28))] = S.R13
        -- 0x0004cae8 JAL
        S.pc = 0x4c910
        return
end
EsoDoom.AotBlockInsnCounts[0x4cad0] = 7

EsoDoom.AotBlocks[0x4caec] = function(S)
        -- 0x0004caec LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004caf0 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004caf4 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004caf8 SW
        S.mem[(S.R28 + (24))] = S.R12
        -- 0x0004cafc LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cb00 SW
        S.mem[(S.R28 + (28))] = S.R12
        -- 0x0004cb04 JAL
        S.pc = 0x4c7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4caec] = 7

EsoDoom.AotBlocks[0x4cb08] = function(S)
        -- 0x0004cb08 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004cb0c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004cb10 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004cb14 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x0004cb18 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004cb1c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004cb20 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004cb24 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004cb28 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cb2c JAL
        S.R1 = 0x4cb30
        S.pc = 0x58384
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb08] = 10

EsoDoom.AotBlocks[0x4cb30] = function(S)
        -- 0x0004cb30 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004cb34 BEQ
        if S.R12 == S.R0 then S.pc = 0x4cb6c else S.pc = 0x4cb38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb30] = 2

EsoDoom.AotBlocks[0x4cb38] = function(S)
        -- 0x0004cb38 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R9, 20), 0xFFFFFFFF)
        -- 0x0004cb3c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0004cb40 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004cb44 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004cb48 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cb6c else S.pc = 0x4cb4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb38] = 5

EsoDoom.AotBlocks[0x4cb4c] = function(S)
        -- 0x0004cb4c SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x0004cb50 LUI
        S.R14 = 0x3ff00000
        -- 0x0004cb54 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cb58 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004cb5c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004cb60 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004cb64 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x0004cb68 OP_FP
        S.fpu.op_fp(10, 7, 10, 15, 9)
        -- 0x0004cb6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cb70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cb74 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004cb78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004cb7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb4c] = 13

EsoDoom.AotBlocks[0x4cb6c] = function(S)
        -- 0x0004cb6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cb70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cb74 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004cb78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004cb7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb6c] = 5

EsoDoom.AotBlocks[0x4cb80] = function(S)
        -- 0x0004cb80 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0004cb84 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0004cb88 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0004cb8c SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0004cb90 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cb94 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cb98 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x0004cb9c SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0004cba0 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x0004cba4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cba8 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cbac SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x0004cbb0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cbb4 ADDI
        S.R11 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004cbb8 SW
        S.mem[(S.R2 + (76))] = S.R14
        -- 0x0004cbbc LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cbc0 ADDI
        S.R17 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004cbc4 BLTU
        if S.R11 < S.R15 then S.pc = 0x4cbe4 else S.pc = 0x4cbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb80] = 18

EsoDoom.AotBlocks[0x4cbc8] = function(S)
        -- 0x0004cbc8 AUIPC
        S.R10 = 0x47cbc8
        -- 0x0004cbcc ADDI
        S.R10 = BitAnd((S.R10 + (-1896)), 0xFFFFFFFF)
        -- 0x0004cbd0 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004cbd4 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0004cbd8 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004cbdc ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0004cbe0 JALR
        do local t = S.R12 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbc8] = 7

EsoDoom.AotBlocks[0x4cbe4] = function(S)
        -- 0x0004cbe4 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0004cbe8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cbec ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004cbf0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cbf4 BEQ
        if S.R15 == S.R14 then S.pc = 0x4ce64 else S.pc = 0x4cbf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbe4] = 5

EsoDoom.AotBlocks[0x4cbf8] = function(S)
        -- 0x0004cbf8 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0004cbfc ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cc00 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cc04 BLTU
        if S.R29 < S.R13 then S.pc = 0x4d878 else S.pc = 0x4cc08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbf8] = 4

EsoDoom.AotBlocks[0x4cbfc] = function(S)
        -- 0x0004cbfc ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cc00 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cc04 BLTU
        if S.R29 < S.R13 then S.pc = 0x4d878 else S.pc = 0x4cc08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbfc] = 3

EsoDoom.AotBlocks[0x4cc08] = function(S)
        -- 0x0004cc08 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004cc0c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc10 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc14 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc18 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004cc1c BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ce28 else S.pc = 0x4cc20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc08] = 6

EsoDoom.AotBlocks[0x4cc1c] = function(S)
        -- 0x0004cc1c BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ce28 else S.pc = 0x4cc20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc1c] = 1

EsoDoom.AotBlocks[0x4cc20] = function(S)
        -- 0x0004cc20 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004cc24 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004cc28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004cc2c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004cc30 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cc34 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004cc38 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cc3c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004cc40 ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cc44 BGEU
        if S.R29 >= S.R13 then S.pc = 0x4cc1c else S.pc = 0x4cc48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc20] = 10

EsoDoom.AotBlocks[0x4cc30] = function(S)
        -- 0x0004cc30 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cc34 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004cc38 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cc3c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004cc40 ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cc44 BGEU
        if S.R29 >= S.R13 then S.pc = 0x4cc1c else S.pc = 0x4cc48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc30] = 6

EsoDoom.AotBlocks[0x4cc48] = function(S)
        -- 0x0004cc48 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cc4c AUIPC
        S.R11 = 0x67c4c
        -- 0x0004cc50 ADDI
        S.R11 = BitAnd((S.R11 + (-872)), 0xFFFFFFFF)
        -- 0x0004cc54 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0004cc58 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x0004cc5c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004cc60 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0004cc64 SW
        S.mem[(S.R2 + (0))] = S.R6
        -- 0x0004cc68 SW
        S.mem[(S.R2 + (48))] = S.R15
        -- 0x0004cc6c JAL
        S.R1 = 0x4cc70
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc48] = 10

EsoDoom.AotBlocks[0x4cc70] = function(S)
        -- 0x0004cc70 LW
        S.R6 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cc74 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cc78 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cc7c LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004cc80 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cc84 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cc88 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cc8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4ce3c else S.pc = 0x4cc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc70] = 8

EsoDoom.AotBlocks[0x4cc90] = function(S)
        -- 0x0004cc90 LW
        S.R13 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004cc94 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cc98 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004cc9c SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004cca0 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cca4 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cca8 BGEU
        if S.R29 >= S.R11 then S.pc = 0x4d384 else S.pc = 0x4ccac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc90] = 7

EsoDoom.AotBlocks[0x4ccac] = function(S)
        -- 0x0004ccac ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004ccb0 ADDI
        S.R13 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004ccb4 BEQ
        if S.R15 == S.R13 then S.pc = 0x4cdd4 else S.pc = 0x4ccb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccac] = 3

EsoDoom.AotBlocks[0x4ccb8] = function(S)
        -- 0x0004ccb8 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004ccbc ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ccc0 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ccc4 SUB
        S.R25 = BitAnd((S.R30 - S.R29), 0xFFFFFFFF)
        -- 0x0004ccc8 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cccc BEQ
        if S.R16 == S.R0 then S.pc = 0x4ccd4 else S.pc = 0x4ccd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccb8] = 6

EsoDoom.AotBlocks[0x4ccc4] = function(S)
        -- 0x0004ccc4 SUB
        S.R25 = BitAnd((S.R30 - S.R29), 0xFFFFFFFF)
        -- 0x0004ccc8 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cccc BEQ
        if S.R16 == S.R0 then S.pc = 0x4ccd4 else S.pc = 0x4ccd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccc4] = 3

EsoDoom.AotBlocks[0x4ccd0] = function(S)
        -- 0x0004ccd0 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ccd4 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004ccd8 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ccdc BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cce4 else S.pc = 0x4cce0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccd0] = 4

EsoDoom.AotBlocks[0x4ccd4] = function(S)
        -- 0x0004ccd4 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004ccd8 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ccdc BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cce4 else S.pc = 0x4cce0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccd4] = 3

EsoDoom.AotBlocks[0x4cce0] = function(S)
        -- 0x0004cce0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cce4 OP_FP
        S.fpu.op_fp(15, 0, 14, 1, 105)
        -- 0x0004cce8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004ccec FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ccf0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ccf4 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ccf8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cd34 else S.pc = 0x4ccfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cce0] = 7

EsoDoom.AotBlocks[0x4cce4] = function(S)
        -- 0x0004cce4 OP_FP
        S.fpu.op_fp(15, 0, 14, 1, 105)
        -- 0x0004cce8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004ccec FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ccf0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ccf4 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ccf8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cd34 else S.pc = 0x4ccfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cce4] = 6

EsoDoom.AotBlocks[0x4ccfc] = function(S)
        -- 0x0004ccfc ADDI
        S.R10 = BitAnd((S.R15 + (-9)), 0xFFFFFFFF)
        -- 0x0004cd00 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cd04 AUIPC
        S.R11 = 0x47cd04
        -- 0x0004cd08 ADDI
        S.R11 = BitAnd((S.R11 + (-956)), 0xFFFFFFFF)
        -- 0x0004cd0c ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0004cd10 FLD
        S.fpu.fld(14, S.R11 + (0))
        -- 0x0004cd14 OP_FP
        S.fpu.op_fp(15, 0, 6, 1, 105)
        -- 0x0004cd18 OP_FP
        S.fpu.op_fp(13, 0, 14, 1, 105)
        -- 0x0004cd1c ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004cd20 FMADD
        S.fpu.fmadd(15, 7, 13, 14, 1, 15)
        -- 0x0004cd24 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cd28 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cd2c LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cd30 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ce9c else S.pc = 0x4cd34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccfc] = 14

EsoDoom.AotBlocks[0x4cd2c] = function(S)
        -- 0x0004cd2c LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cd30 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ce9c else S.pc = 0x4cd34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd2c] = 2

EsoDoom.AotBlocks[0x4cd34] = function(S)
        -- 0x0004cd34 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cd38 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cd3c BEQ
        if S.R25 == S.R0 then S.pc = 0x4d4d8 else S.pc = 0x4cd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd34] = 3

EsoDoom.AotBlocks[0x4cd40] = function(S)
        -- 0x0004cd40 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d4a4 else S.pc = 0x4cd44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd40] = 1

EsoDoom.AotBlocks[0x4cd44] = function(S)
        -- 0x0004cd44 ADDI
        S.R11 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004cd48 BGE
        do local a = S.R11; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4db28 else S.pc = 0x4cd4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd44] = 2

EsoDoom.AotBlocks[0x4cd4c] = function(S)
        -- 0x0004cd4c ADDI
        S.R11 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0004cd50 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0004cd54 BLT
        do local a = S.R11; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ce9c else S.pc = 0x4cd58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd4c] = 3

EsoDoom.AotBlocks[0x4cd58] = function(S)
        -- 0x0004cd58 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004cd5c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0004cd60 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004cd64 AUIPC
        S.R14 = 0x47cd64
        -- 0x0004cd68 ADDI
        S.R14 = BitAnd((S.R14 + (-1052)), 0xFFFFFFFF)
        -- 0x0004cd6c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004cd70 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cd74 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cd78 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cd7c FLD
        S.fpu.fld(15, S.R13 + (0))
        -- 0x0004cd80 SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x0004cd84 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004cd88 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cd8c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004cd90 FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x0004cd94 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004cd98 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004cd9c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cda0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cda4 BEQ
        if S.R9 == S.R0 then S.pc = 0x4cdb0 else S.pc = 0x4cda8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd58] = 20

EsoDoom.AotBlocks[0x4cda4] = function(S)
        -- 0x0004cda4 BEQ
        if S.R9 == S.R0 then S.pc = 0x4cdb0 else S.pc = 0x4cda8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cda4] = 1

EsoDoom.AotBlocks[0x4cda8] = function(S)
        -- 0x0004cda8 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004cdac SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0004cdb0 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4cdb8 else S.pc = 0x4cdb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cda8] = 3

EsoDoom.AotBlocks[0x4cdb0] = function(S)
        -- 0x0004cdb0 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4cdb8 else S.pc = 0x4cdb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdb0] = 1

EsoDoom.AotBlocks[0x4cdb4] = function(S)
        -- 0x0004cdb4 JAL
        S.pc = 0x4de28
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdb4] = 1

EsoDoom.AotBlocks[0x4cdb8] = function(S)
        -- 0x0004cdb8 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004cdbc LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004cdc0 OP_FP
        S.fpu.op_fp(15, 1, 15, 15, 17)
        -- 0x0004cdc4 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cdc8 JAL
        S.pc = 0x4ce04
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdb8] = 5

EsoDoom.AotBlocks[0x4cdd4] = function(S)
        -- 0x0004cdd4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cdd8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cddc ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cde0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004cde4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004cde8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4db14 else S.pc = 0x4cdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdd4] = 6

EsoDoom.AotBlocks[0x4cddc] = function(S)
        -- 0x0004cddc ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cde0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004cde4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004cde8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4db14 else S.pc = 0x4cdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cddc] = 4

EsoDoom.AotBlocks[0x4cde0] = function(S)
        -- 0x0004cde0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004cde4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004cde8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4db14 else S.pc = 0x4cdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cde0] = 3

EsoDoom.AotBlocks[0x4cde4] = function(S)
        -- 0x0004cde4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004cde8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4db14 else S.pc = 0x4cdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cde4] = 2

EsoDoom.AotBlocks[0x4cdec] = function(S)
        -- 0x0004cdec LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004cdf0 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004cdf4 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004cdf8 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004cdfc BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce04 else S.pc = 0x4ce00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdec] = 5

EsoDoom.AotBlocks[0x4cdfc] = function(S)
        -- 0x0004cdfc BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce04 else S.pc = 0x4ce00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdfc] = 1

EsoDoom.AotBlocks[0x4ce00] = function(S)
        -- 0x0004ce00 SW
        S.mem[(S.R9 + (0))] = S.R28
        -- 0x0004ce04 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0004ce08 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0004ce0c FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004ce10 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0004ce14 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0004ce18 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0004ce1c LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0004ce20 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004ce24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce00] = 10

EsoDoom.AotBlocks[0x4ce04] = function(S)
        -- 0x0004ce04 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0004ce08 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0004ce0c FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004ce10 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0004ce14 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0004ce18 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0004ce1c LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0004ce20 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004ce24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce04] = 9

EsoDoom.AotBlocks[0x4ce28] = function(S)
        -- 0x0004ce28 SLLI
        S.R15 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004ce2c ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004ce30 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004ce34 ADD
        S.R6 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004ce38 JAL
        S.pc = 0x4cc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce28] = 5

EsoDoom.AotBlocks[0x4ce30] = function(S)
        -- 0x0004ce30 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004ce34 ADD
        S.R6 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004ce38 JAL
        S.pc = 0x4cc30
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce30] = 3

EsoDoom.AotBlocks[0x4ce3c] = function(S)
        -- 0x0004ce3c LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004ce40 ADDI
        S.R13 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004ce44 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004ce48 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d29c else S.pc = 0x4ce4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce3c] = 4

EsoDoom.AotBlocks[0x4ce4c] = function(S)
        -- 0x0004ce4c SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004ce50 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ce54 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ce58 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ce5c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ce60 JAL
        S.pc = 0x4ccd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce4c] = 6

EsoDoom.AotBlocks[0x4ce64] = function(S)
        -- 0x0004ce64 LBU
        do local a = S.R17 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ce68 ADDI
        S.R11 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004ce6c ADDI
        S.R6 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0004ce70 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xdf)
        -- 0x0004ce74 BEQ
        if S.R15 == S.R11 then S.pc = 0x4d950 else S.pc = 0x4ce78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce64] = 5

EsoDoom.AotBlocks[0x4ce78] = function(S)
        -- 0x0004ce78 SW
        S.mem[(S.R2 + (76))] = S.R6
        -- 0x0004ce7c LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ce80 ADDI
        S.R17 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ce84 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0004ce88 BEQ
        if S.R15 == S.R14 then S.pc = 0x4ce78 else S.pc = 0x4ce8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce78] = 5

EsoDoom.AotBlocks[0x4ce8c] = function(S)
        -- 0x0004ce8c BEQ
        if S.R15 == S.R0 then S.pc = 0x4d7e4 else S.pc = 0x4ce90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce8c] = 1

EsoDoom.AotBlocks[0x4ce90] = function(S)
        -- 0x0004ce90 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0004ce94 ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ce98 JAL
        S.pc = 0x4cbfc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce90] = 3

EsoDoom.AotBlocks[0x4ce9c] = function(S)
        -- 0x0004ce9c SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004cea0 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004cea4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d420 else S.pc = 0x4cea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce9c] = 3

EsoDoom.AotBlocks[0x4cea8] = function(S)
        -- 0x0004cea8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004ceac ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff0)
        -- 0x0004ceb0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4da84 else S.pc = 0x4ceb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cea8] = 3

EsoDoom.AotBlocks[0x4ceb4] = function(S)
        -- 0x0004ceb4 ADDI
        S.R11 = BitAnd((S.R0 + (308)), 0xFFFFFFFF)
        -- 0x0004ceb8 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4db5c else S.pc = 0x4cebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceb4] = 2

EsoDoom.AotBlocks[0x4cebc] = function(S)
        -- 0x0004cebc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004cec0 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cec4 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cecc else S.pc = 0x4cec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cebc] = 3

EsoDoom.AotBlocks[0x4cec8] = function(S)
        -- 0x0004cec8 JAL
        S.pc = 0x4def8
        return
end
EsoDoom.AotBlockInsnCounts[0x4cec8] = 1

EsoDoom.AotBlocks[0x4cecc] = function(S)
        -- 0x0004cecc AUIPC
        S.R28 = 0x47cecc
        -- 0x0004ced0 ADDI
        S.R28 = BitAnd((S.R28 + (-1452)), 0xFFFFFFFF)
        -- 0x0004ced4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ced8 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cedc ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004cee0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cee4 ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004cee8 BEQ
        if S.R16 == S.R0 then S.pc = 0x4cefc else S.pc = 0x4ceec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cecc] = 8

EsoDoom.AotBlocks[0x4cee4] = function(S)
        -- 0x0004cee4 ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004cee8 BEQ
        if S.R16 == S.R0 then S.pc = 0x4cefc else S.pc = 0x4ceec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cee4] = 2

EsoDoom.AotBlocks[0x4ceec] = function(S)
        -- 0x0004ceec FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cef0 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004cef4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004cef8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cefc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004cf00 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cf04 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004cf08 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cee4 else S.pc = 0x4cf0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceec] = 8

EsoDoom.AotBlocks[0x4cefc] = function(S)
        -- 0x0004cefc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004cf00 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cf04 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004cf08 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cee4 else S.pc = 0x4cf0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cefc] = 4

EsoDoom.AotBlocks[0x4cf0c] = function(S)
        -- 0x0004cf0c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cf10 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cf14 LUI
        S.R15 = 0xfcb00000
        -- 0x0004cf18 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cf1c ADD
        S.R19 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0004cf20 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cf24 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cf28 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cf2c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cf30 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004cf34 LUI
        S.R15 = 0x7ff00000
        -- 0x0004cf38 LUI
        S.R16 = 0x7ca00000
        -- 0x0004cf3c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cf40 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cf44 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cf48 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cf4c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004cf50 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cf54 BLTU
        if S.R16 < S.R15 then S.pc = 0x4db5c else S.pc = 0x4cf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf0c] = 19

EsoDoom.AotBlocks[0x4cf14] = function(S)
        -- 0x0004cf14 LUI
        S.R15 = 0xfcb00000
        -- 0x0004cf18 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cf1c ADD
        S.R19 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0004cf20 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cf24 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cf28 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cf2c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cf30 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004cf34 LUI
        S.R15 = 0x7ff00000
        -- 0x0004cf38 LUI
        S.R16 = 0x7ca00000
        -- 0x0004cf3c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cf40 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cf44 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cf48 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cf4c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004cf50 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cf54 BLTU
        if S.R16 < S.R15 then S.pc = 0x4db5c else S.pc = 0x4cf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf14] = 17

EsoDoom.AotBlocks[0x4cf20] = function(S)
        -- 0x0004cf20 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cf24 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cf28 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cf2c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cf30 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004cf34 LUI
        S.R15 = 0x7ff00000
        -- 0x0004cf38 LUI
        S.R16 = 0x7ca00000
        -- 0x0004cf3c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004cf40 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cf44 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cf48 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cf4c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004cf50 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cf54 BLTU
        if S.R16 < S.R15 then S.pc = 0x4db5c else S.pc = 0x4cf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf20] = 14

EsoDoom.AotBlocks[0x4cf58] = function(S)
        -- 0x0004cf58 LUI
        S.R16 = 0x7c900000
        -- 0x0004cf5c BGEU
        if S.R16 >= S.R15 then S.pc = 0x4dde0 else S.pc = 0x4cf60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf58] = 2

EsoDoom.AotBlocks[0x4cf60] = function(S)
        -- 0x0004cf60 LUI
        S.R19 = 0x7ff00000
        -- 0x0004cf64 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0004cf68 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004cf6c SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004cf70 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004cf74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cf78 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004cf7c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004cf80 JAL
        S.R1 = 0x4cf84
        S.pc = 0x57778
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf60] = 9

EsoDoom.AotBlocks[0x4cf6c] = function(S)
        -- 0x0004cf6c SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004cf70 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004cf74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cf78 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004cf7c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004cf80 JAL
        S.R1 = 0x4cf84
        S.pc = 0x57778
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf6c] = 6

EsoDoom.AotBlocks[0x4cf70] = function(S)
        -- 0x0004cf70 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004cf74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cf78 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004cf7c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004cf80 JAL
        S.R1 = 0x4cf84
        S.pc = 0x57778
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf70] = 5

EsoDoom.AotBlocks[0x4cf84] = function(S)
        -- 0x0004cf84 SW
        S.mem[(S.R2 + (48))] = S.R10
        -- 0x0004cf88 BEQ
        if S.R10 == S.R0 then S.pc = 0x4db5c else S.pc = 0x4cf8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf84] = 2

EsoDoom.AotBlocks[0x4cf8c] = function(S)
        -- 0x0004cf8c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R25, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004cf90 LW
        S.R29 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cf94 LW
        S.R30 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cf98 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004cf9c AND
        S.R15 = EsoDoom.BitAnd(S.R25, S.R15)
        -- 0x0004cfa0 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0004cfa4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cfa8 SUB
        S.R12 = BitAnd((S.R29 - S.R30), 0xFFFFFFFF)
        -- 0x0004cfac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004cfb0 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x0004cfb4 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004cfb8 SLTU
        S.R14 = (S.R0 < S.R15) and 1 or 0
        -- 0x0004cfbc SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0004cfc0 SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x0004cfc4 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004cfc8 SW
        S.mem[(S.R2 + (112))] = S.R26
        -- 0x0004cfcc SW
        S.mem[(S.R2 + (108))] = S.R27
        -- 0x0004cfd0 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0004cfd4 SW
        S.mem[(S.R2 + (60))] = S.R15
        -- 0x0004cfd8 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cfdc ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cfe0 LW
        S.R20 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004cfe4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cfe8 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x0004cfec JAL
        S.R1 = 0x4cff0
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf8c] = 25

EsoDoom.AotBlocks[0x4cfe0] = function(S)
        -- 0x0004cfe0 LW
        S.R20 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004cfe4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cfe8 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x0004cfec JAL
        S.R1 = 0x4cff0
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfe0] = 4

EsoDoom.AotBlocks[0x4cff0] = function(S)
        -- 0x0004cff0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cff4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6b8 else S.pc = 0x4cff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cff0] = 2

EsoDoom.AotBlocks[0x4cff8] = function(S)
        -- 0x0004cff8 LW
        S.R12 = S.mem[(S.R20 + (16))] or 0
        -- 0x0004cffc ADDI
        S.R11 = BitAnd((S.R20 + (12)), 0xFFFFFFFF)
        -- 0x0004d000 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x0004d004 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004d008 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004d00c JAL
        S.R1 = 0x4d010
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4cff8] = 6

EsoDoom.AotBlocks[0x4d010] = function(S)
        -- 0x0004d010 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d014 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d018 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d01c ADDI
        S.R12 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004d020 ADDI
        S.R11 = BitAnd((S.R2 + (84)), 0xFFFFFFFF)
        -- 0x0004d024 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d028 JAL
        S.R1 = 0x4d02c
        S.pc = 0x58538
        return
end
EsoDoom.AotBlockInsnCounts[0x4d010] = 7

EsoDoom.AotBlocks[0x4d02c] = function(S)
        -- 0x0004d02c SW
        S.mem[(S.R2 + (80))] = S.R10
        -- 0x0004d030 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d62c else S.pc = 0x4d034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d02c] = 2

EsoDoom.AotBlocks[0x4d034] = function(S)
        -- 0x0004d034 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d038 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d03c JAL
        S.R1 = 0x4d040
        S.pc = 0x57a54
        return
end
EsoDoom.AotBlockInsnCounts[0x4d034] = 3

EsoDoom.AotBlocks[0x4d040] = function(S)
        -- 0x0004d040 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d044 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6b8 else S.pc = 0x4d048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d040] = 2

EsoDoom.AotBlocks[0x4d048] = function(S)
        -- 0x0004d048 LW
        S.R15 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004d04c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d738 else S.pc = 0x4d050 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d048] = 2

EsoDoom.AotBlocks[0x4d050] = function(S)
        -- 0x0004d050 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d054 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d058 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d05c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d060 LW
        S.R11 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004d064 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d068 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d06c ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0004d070 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d074 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d078 ADDI
        S.R11 = BitAnd((S.R0 + (-1022)), 0xFFFFFFFF)
        -- 0x0004d07c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d708 else S.pc = 0x4d080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d050] = 12

EsoDoom.AotBlocks[0x4d05c] = function(S)
        -- 0x0004d05c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d060 LW
        S.R11 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004d064 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d068 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d06c ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0004d070 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d074 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d078 ADDI
        S.R11 = BitAnd((S.R0 + (-1022)), 0xFFFFFFFF)
        -- 0x0004d07c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d708 else S.pc = 0x4d080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d05c] = 9

EsoDoom.AotBlocks[0x4d080] = function(S)
        -- 0x0004d080 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0004d084 ADDI
        S.R10 = BitAnd((S.R0 + (-1053)), 0xFFFFFFFF)
        -- 0x0004d088 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d08c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d748 else S.pc = 0x4d090 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d080] = 4

EsoDoom.AotBlocks[0x4d090] = function(S)
        -- 0x0004d090 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d094 SLL
        S.R26 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004d098 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d09c ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004d0a0 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d0a4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d0a8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004d0ac ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d0b0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0b8 else S.pc = 0x4d0b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d090] = 9

EsoDoom.AotBlocks[0x4d09c] = function(S)
        -- 0x0004d09c ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004d0a0 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d0a4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d0a8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004d0ac ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d0b0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0b8 else S.pc = 0x4d0b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d09c] = 6

EsoDoom.AotBlocks[0x4d0b4] = function(S)
        -- 0x0004d0b4 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d0b8 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0c0 else S.pc = 0x4d0bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0b4] = 2

EsoDoom.AotBlocks[0x4d0b8] = function(S)
        -- 0x0004d0b8 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0c0 else S.pc = 0x4d0bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0b8] = 1

EsoDoom.AotBlocks[0x4d0bc] = function(S)
        -- 0x0004d0bc ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d0c0 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0d0 else S.pc = 0x4d0c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0bc] = 2

EsoDoom.AotBlocks[0x4d0c0] = function(S)
        -- 0x0004d0c0 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0d0 else S.pc = 0x4d0c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0c0] = 1

EsoDoom.AotBlocks[0x4d0c4] = function(S)
        -- 0x0004d0c4 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004d0c8 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0004d0cc SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0004d0d0 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d0d4 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d598 else S.pc = 0x4d0d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0c4] = 5

EsoDoom.AotBlocks[0x4d0d0] = function(S)
        -- 0x0004d0d0 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d0d4 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d598 else S.pc = 0x4d0d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0d0] = 2

EsoDoom.AotBlocks[0x4d0d8] = function(S)
        -- 0x0004d0d8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d604 else S.pc = 0x4d0dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0d8] = 1

EsoDoom.AotBlocks[0x4d0dc] = function(S)
        -- 0x0004d0dc BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d6c0 else S.pc = 0x4d0e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0dc] = 1

EsoDoom.AotBlocks[0x4d0e0] = function(S)
        -- 0x0004d0e0 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d698 else S.pc = 0x4d0e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0e0] = 1

EsoDoom.AotBlocks[0x4d0e4] = function(S)
        -- 0x0004d0e4 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d100 else S.pc = 0x4d0e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0e4] = 1

EsoDoom.AotBlocks[0x4d0e8] = function(S)
        -- 0x0004d0e8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d0ec ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d0f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d0f4 JAL
        S.R1 = 0x4d0f8
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0e8] = 4

EsoDoom.AotBlocks[0x4d0f8] = function(S)
        -- 0x0004d0f8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d0fc BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6b8 else S.pc = 0x4d100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0f8] = 2

EsoDoom.AotBlocks[0x4d100] = function(S)
        -- 0x0004d100 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d104 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d108 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d10c JAL
        S.R1 = 0x4d110
        S.pc = 0x5814c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d100] = 4

EsoDoom.AotBlocks[0x4d110] = function(S)
        -- 0x0004d110 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d114 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6b8 else S.pc = 0x4d118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d110] = 2

EsoDoom.AotBlocks[0x4d118] = function(S)
        -- 0x0004d118 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x0004d11c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d120 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0004d124 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d128 JAL
        S.R1 = 0x4d12c
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d118] = 5

EsoDoom.AotBlocks[0x4d12c] = function(S)
        -- 0x0004d12c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4de30 else S.pc = 0x4d130 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d12c] = 1

EsoDoom.AotBlocks[0x4d130] = function(S)
        -- 0x0004d130 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004d134 BEQ
        if S.R10 == S.R0 then S.pc = 0x4dd68 else S.pc = 0x4d138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d130] = 2

EsoDoom.AotBlocks[0x4d138] = function(S)
        -- 0x0004d138 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d13c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d140 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x0004d144 JAL
        S.R1 = 0x4d148
        S.pc = 0x58688
        return
end
EsoDoom.AotBlockInsnCounts[0x4d138] = 4

EsoDoom.AotBlocks[0x4d148] = function(S)
        -- 0x0004d148 AUIPC
        S.R15 = 0x491148
        -- 0x0004d14c ADDI
        S.R15 = BitAnd((S.R15 + (888)), 0xFFFFFFFF)
        -- 0x0004d150 FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d154 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d158 OP_FP
        S.fpu.op_fp(14, 0, 10, 15, 81)
        -- 0x0004d15c BEQ
        if S.R14 == S.R0 then S.pc = 0x4d714 else S.pc = 0x4d160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d148] = 6

EsoDoom.AotBlocks[0x4d160] = function(S)
        -- 0x0004d160 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d760 else S.pc = 0x4d164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d160] = 1

EsoDoom.AotBlocks[0x4d164] = function(S)
        -- 0x0004d164 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4da1c else S.pc = 0x4d168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d164] = 1

EsoDoom.AotBlocks[0x4d168] = function(S)
        -- 0x0004d168 SLLI
        S.R14 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x0004d16c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4d930 else S.pc = 0x4d170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d168] = 2

EsoDoom.AotBlocks[0x4d170] = function(S)
        -- 0x0004d170 AUIPC
        S.R14 = 0x491170
        -- 0x0004d174 FLD
        S.fpu.fld(15, S.R14 + (832))
        -- 0x0004d178 OP_FP
        S.fpu.op_fp(14, 1, 10, 15, 81)
        -- 0x0004d17c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dcbc else S.pc = 0x4d180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d170] = 4

EsoDoom.AotBlocks[0x4d180] = function(S)
        -- 0x0004d180 AUIPC
        S.R14 = 0x491180
        -- 0x0004d184 FLD
        S.fpu.fld(15, S.R14 + (808))
        -- 0x0004d188 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x0004d18c OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d190 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d194 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d198 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d19c LUI
        S.R13 = 0x7ff00000
        -- 0x0004d1a0 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0004d1a4 LUI
        S.R12 = 0x7fe00000
        -- 0x0004d1a8 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d1ac ADDI
        S.R27 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d1b0 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d7f0 else S.pc = 0x4d1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d180] = 13

EsoDoom.AotBlocks[0x4d194] = function(S)
        -- 0x0004d194 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d198 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d19c LUI
        S.R13 = 0x7ff00000
        -- 0x0004d1a0 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0004d1a4 LUI
        S.R12 = 0x7fe00000
        -- 0x0004d1a8 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d1ac ADDI
        S.R27 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d1b0 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d7f0 else S.pc = 0x4d1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d194] = 8

EsoDoom.AotBlocks[0x4d1b4] = function(S)
        -- 0x0004d1b4 LUI
        S.R15 = 0x6a00000
        -- 0x0004d1b8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004d1bc BGEU
        if S.R14 >= S.R15 then S.pc = 0x4d218 else S.pc = 0x4d1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1b4] = 3

EsoDoom.AotBlocks[0x4d1c0] = function(S)
        -- 0x0004d1c0 LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004d1c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d218 else S.pc = 0x4d1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1c0] = 2

EsoDoom.AotBlocks[0x4d1c8] = function(S)
        -- 0x0004d1c8 AUIPC
        S.R15 = 0x4911c8
        -- 0x0004d1cc ADDI
        S.R15 = BitAnd((S.R15 + (768)), 0xFFFFFFFF)
        -- 0x0004d1d0 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0004d1d4 OP_FP
        S.fpu.op_fp(15, 0, 15, 14, 81)
        -- 0x0004d1d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d20c else S.pc = 0x4d1dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1c8] = 5

EsoDoom.AotBlocks[0x4d1dc] = function(S)
        -- 0x0004d1dc OP_FP
        S.fpu.op_fp(15, 1, 15, 1, 97)
        -- 0x0004d1e0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d1e8 else S.pc = 0x4d1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1dc] = 2

EsoDoom.AotBlocks[0x4d1e4] = function(S)
        -- 0x0004d1e4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d1e8 OP_FP
        S.fpu.op_fp(15, 0, 15, 1, 105)
        -- 0x0004d1ec FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d1f0 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d1fc else S.pc = 0x4d1f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1e4] = 4

EsoDoom.AotBlocks[0x4d1e8] = function(S)
        -- 0x0004d1e8 OP_FP
        S.fpu.op_fp(15, 0, 15, 1, 105)
        -- 0x0004d1ec FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d1f0 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d1fc else S.pc = 0x4d1f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1e8] = 3

EsoDoom.AotBlocks[0x4d1f4] = function(S)
        -- 0x0004d1f4 OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d1f8 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d1fc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d200 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d204 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d208 ADDI
        S.R27 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d20c LUI
        S.R15 = 0x6b00000
        -- 0x0004d210 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d214 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d218 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d21c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d220 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d224 JAL
        S.R1 = 0x4d228
        S.pc = 0x58384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1f4] = 13

EsoDoom.AotBlocks[0x4d1fc] = function(S)
        -- 0x0004d1fc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d200 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d204 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d208 ADDI
        S.R27 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d20c LUI
        S.R15 = 0x6b00000
        -- 0x0004d210 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d214 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d218 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d21c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d220 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d224 JAL
        S.R1 = 0x4d228
        S.pc = 0x58384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1fc] = 11

EsoDoom.AotBlocks[0x4d20c] = function(S)
        -- 0x0004d20c LUI
        S.R15 = 0x6b00000
        -- 0x0004d210 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d214 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d218 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d21c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d220 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d224 JAL
        S.R1 = 0x4d228
        S.pc = 0x58384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d20c] = 7

EsoDoom.AotBlocks[0x4d218] = function(S)
        -- 0x0004d218 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d21c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d220 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d224 JAL
        S.R1 = 0x4d228
        S.pc = 0x58384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d218] = 4

EsoDoom.AotBlocks[0x4d228] = function(S)
        -- 0x0004d228 SW
        S.mem[(S.R2 + (40))] = S.R26
        -- 0x0004d22c SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0004d230 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d234 FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x0004d238 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d23c FMADD
        S.fpu.fmadd(15, 7, 10, 15, 1, 14)
        -- 0x0004d240 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d244 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d248 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d24c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d250 FLD
        S.fpu.fld(15, S.R2 + (16))
        -- 0x0004d254 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d258 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0004d25c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d268 else S.pc = 0x4d260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d228] = 14

EsoDoom.AotBlocks[0x4d254] = function(S)
        -- 0x0004d254 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d258 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0004d25c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d268 else S.pc = 0x4d260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d254] = 3

EsoDoom.AotBlocks[0x4d260] = function(S)
        -- 0x0004d260 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004d264 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d9a4 else S.pc = 0x4d268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d260] = 2

EsoDoom.AotBlocks[0x4d268] = function(S)
        -- 0x0004d268 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d26c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d270 JAL
        S.R1 = 0x4d274
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d268] = 3

EsoDoom.AotBlocks[0x4d274] = function(S)
        -- 0x0004d274 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d278 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d27c JAL
        S.R1 = 0x4d280
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d274] = 3

EsoDoom.AotBlocks[0x4d280] = function(S)
        -- 0x0004d280 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d284 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d288 JAL
        S.R1 = 0x4d28c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d280] = 3

EsoDoom.AotBlocks[0x4d28c] = function(S)
        -- 0x0004d28c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d290 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d294 JAL
        S.R1 = 0x4d298
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d28c] = 3

EsoDoom.AotBlocks[0x4d298] = function(S)
        -- 0x0004d298 JAL
        S.pc = 0x4cfe0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d298] = 1

EsoDoom.AotBlocks[0x4d29c] = function(S)
        -- 0x0004d29c SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004d2a0 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d2a4 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d2a8 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d2ac ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d2b0 LW
        S.R28 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d2b4 ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004d2b8 ADDI
        S.R15 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004d2bc SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d2c0 LBU
        do local a = S.R28 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d2c4 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d948 else S.pc = 0x4d2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d29c] = 11

EsoDoom.AotBlocks[0x4d2b0] = function(S)
        -- 0x0004d2b0 LW
        S.R28 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d2b4 ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004d2b8 ADDI
        S.R15 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004d2bc SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d2c0 LBU
        do local a = S.R28 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d2c4 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d948 else S.pc = 0x4d2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2b0] = 6

EsoDoom.AotBlocks[0x4d2c8] = function(S)
        -- 0x0004d2c8 ADDI
        S.R13 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004d2cc ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d2d0 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d40c else S.pc = 0x4d2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2c8] = 3

EsoDoom.AotBlocks[0x4d2d4] = function(S)
        -- 0x0004d2d4 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d2d8 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d2dc BLTU
        if S.R13 < S.R11 then S.pc = 0x4d3fc else S.pc = 0x4d2e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2d4] = 3

EsoDoom.AotBlocks[0x4d2e0] = function(S)
        -- 0x0004d2e0 ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004d2e4 LW
        S.R13 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d2e8 BNE
        if S.R15 ~= S.R10 then S.pc = 0x4d50c else S.pc = 0x4d2ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2e0] = 3

EsoDoom.AotBlocks[0x4d2ec] = function(S)
        -- 0x0004d2ec ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d2f0 SW
        S.mem[(S.R2 + (76))] = S.R11
        -- 0x0004d2f4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d2f8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d2fc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d300 BEQ
        if S.R15 == S.R10 then S.pc = 0x4d2f0 else S.pc = 0x4d304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2ec] = 6

EsoDoom.AotBlocks[0x4d2f0] = function(S)
        -- 0x0004d2f0 SW
        S.mem[(S.R2 + (76))] = S.R11
        -- 0x0004d2f4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d2f8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d2fc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d300 BEQ
        if S.R15 == S.R10 then S.pc = 0x4d2f0 else S.pc = 0x4d304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2f0] = 5

EsoDoom.AotBlocks[0x4d304] = function(S)
        -- 0x0004d304 ADDI
        S.R11 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x0004d308 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d30c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d310 BGEU
        if S.R10 >= S.R11 then S.pc = 0x4d508 else S.pc = 0x4d314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d304] = 4

EsoDoom.AotBlocks[0x4d314] = function(S)
        -- 0x0004d314 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d318 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4d928 else S.pc = 0x4d31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d314] = 2

EsoDoom.AotBlocks[0x4d318] = function(S)
        -- 0x0004d318 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4d928 else S.pc = 0x4d31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d318] = 1

EsoDoom.AotBlocks[0x4d31c] = function(S)
        -- 0x0004d31c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R20, S.R31), 0xFFFFFFFF)
        -- 0x0004d320 BNE
        if S.R31 ~= S.R0 then S.pc = 0x4d7d4 else S.pc = 0x4d324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d31c] = 2

EsoDoom.AotBlocks[0x4d324] = function(S)
        -- 0x0004d324 BNE
        if S.R21 ~= S.R0 then S.pc = 0x4d584 else S.pc = 0x4d328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d324] = 1

EsoDoom.AotBlocks[0x4d328] = function(S)
        -- 0x0004d328 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0004d32c BEQ
        if S.R15 == S.R14 then S.pc = 0x4dabc else S.pc = 0x4d330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d328] = 2

EsoDoom.AotBlocks[0x4d330] = function(S)
        -- 0x0004d330 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d57c else S.pc = 0x4d334 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d330] = 1

EsoDoom.AotBlocks[0x4d334] = function(S)
        -- 0x0004d334 ADDI
        S.R14 = BitAnd((S.R0 + (73)), 0xFFFFFFFF)
        -- 0x0004d338 BEQ
        if S.R15 == S.R14 then S.pc = 0x4dabc else S.pc = 0x4d33c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d334] = 2

EsoDoom.AotBlocks[0x4d33c] = function(S)
        -- 0x0004d33c ADDI
        S.R14 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0004d340 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d584 else S.pc = 0x4d344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d33c] = 2

EsoDoom.AotBlocks[0x4d344] = function(S)
        -- 0x0004d344 ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004d348 AUIPC
        S.R11 = 0x6a348
        -- 0x0004d34c ADDI
        S.R11 = BitAnd((S.R11 + (1016)), 0xFFFFFFFF)
        -- 0x0004d350 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004d354 JAL
        S.R1 = 0x4d358
        S.pc = 0x5723c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d344] = 5

EsoDoom.AotBlocks[0x4d358] = function(S)
        -- 0x0004d358 BEQ
        if S.R10 == S.R0 then S.pc = 0x4da5c else S.pc = 0x4d35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d358] = 1

EsoDoom.AotBlocks[0x4d35c] = function(S)
        -- 0x0004d35c LW
        S.R14 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d360 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0004d364 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d368 BEQ
        if S.R14 == S.R15 then S.pc = 0x4ddec else S.pc = 0x4d36c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d35c] = 4

EsoDoom.AotBlocks[0x4d36c] = function(S)
        -- 0x0004d36c AUIPC
        S.R10 = 0x6536c
        -- 0x0004d370 ADDI
        S.R10 = BitAnd((S.R10 + (1760)), 0xFFFFFFFF)
        -- 0x0004d374 JAL
        S.R1 = 0x4d378
        S.pc = 0x54c04
        return
end
EsoDoom.AotBlockInsnCounts[0x4d36c] = 3

EsoDoom.AotBlocks[0x4d378] = function(S)
        -- 0x0004d378 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x0004d37c LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d380 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d378] = 3

EsoDoom.AotBlocks[0x4d384] = function(S)
        -- 0x0004d384 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d388 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d38c ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d390 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d394 ADDI
        S.R13 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d398 BEQ
        if S.R11 == S.R0 then S.pc = 0x4e028 else S.pc = 0x4d39c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d384] = 6

EsoDoom.AotBlocks[0x4d38c] = function(S)
        -- 0x0004d38c ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d390 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d394 ADDI
        S.R13 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d398 BEQ
        if S.R11 == S.R0 then S.pc = 0x4e028 else S.pc = 0x4d39c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d38c] = 4

EsoDoom.AotBlocks[0x4d39c] = function(S)
        -- 0x0004d39c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d3a0 ADD
        S.R30 = BitAnd((S.R30 + S.R13), 0xFFFFFFFF)
        -- 0x0004d3a4 BEQ
        if S.R13 == S.R12 then S.pc = 0x4e0e4 else S.pc = 0x4d3a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d39c] = 3

EsoDoom.AotBlocks[0x4d3a8] = function(S)
        -- 0x0004d3a8 ADD
        S.R31 = BitAnd((S.R16 + S.R31), 0xFFFFFFFF)
        -- 0x0004d3ac ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d3b0 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004d3b4 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d3b8 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004d3bc BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e030 else S.pc = 0x4d3c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3a8] = 6

EsoDoom.AotBlocks[0x4d3b4] = function(S)
        -- 0x0004d3b4 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d3b8 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004d3bc BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e030 else S.pc = 0x4d3c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3b4] = 3

EsoDoom.AotBlocks[0x4d3c0] = function(S)
        -- 0x0004d3c0 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004d3c4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d3c8 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004d3cc BNE
        if S.R31 ~= S.R16 then S.pc = 0x4d3b4 else S.pc = 0x4d3d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3c0] = 4

EsoDoom.AotBlocks[0x4d3cc] = function(S)
        -- 0x0004d3cc BNE
        if S.R31 ~= S.R16 then S.pc = 0x4d3b4 else S.pc = 0x4d3d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3cc] = 1

EsoDoom.AotBlocks[0x4d3d0] = function(S)
        -- 0x0004d3d0 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d3d4 ADDI
        S.R16 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d3d8 BGE
        do local a = S.R13; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e0ec else S.pc = 0x4d3dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3d0] = 3

EsoDoom.AotBlocks[0x4d3dc] = function(S)
        -- 0x0004d3dc ADDI
        S.R15 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004d3e0 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d3e4 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d8ec else S.pc = 0x4d3e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3dc] = 3

EsoDoom.AotBlocks[0x4d3e8] = function(S)
        -- 0x0004d3e8 SLLI
        S.R15 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004d3ec ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004d3f0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004d3f4 ADD
        S.R6 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d3f8 JAL
        S.pc = 0x4d8ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3e8] = 5

EsoDoom.AotBlocks[0x4d3fc] = function(S)
        -- 0x0004d3fc LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d400 SW
        S.mem[(S.R2 + (76))] = S.R28
        -- 0x0004d404 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d408 JAL
        S.pc = 0x4d318
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3fc] = 4

EsoDoom.AotBlocks[0x4d40c] = function(S)
        -- 0x0004d40c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d410 ADDI
        S.R15 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004d414 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d418 LBU
        do local a = S.R28 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d41c JAL
        S.pc = 0x4d2d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d40c] = 5

EsoDoom.AotBlocks[0x4d410] = function(S)
        -- 0x0004d410 ADDI
        S.R15 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004d414 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d418 LBU
        do local a = S.R28 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d41c JAL
        S.pc = 0x4d2d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d410] = 4

EsoDoom.AotBlocks[0x4d420] = function(S)
        -- 0x0004d420 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cf6c else S.pc = 0x4d424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d420] = 1

EsoDoom.AotBlocks[0x4d424] = function(S)
        -- 0x0004d424 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0004d428 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004d42c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004d430 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4dc84 else S.pc = 0x4d434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d424] = 4

EsoDoom.AotBlocks[0x4d434] = function(S)
        -- 0x0004d434 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0004d438 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4dd4c else S.pc = 0x4d43c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d434] = 2

EsoDoom.AotBlocks[0x4d43c] = function(S)
        -- 0x0004d43c ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x0004d440 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004d444 BEQ
        if S.R11 == S.R0 then S.pc = 0x4d450 else S.pc = 0x4d448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d43c] = 3

EsoDoom.AotBlocks[0x4d448] = function(S)
        -- 0x0004d448 ADDI
        S.R11 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004d44c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004d450 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d454 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d458 AUIPC
        S.R11 = 0x47c458
        -- 0x0004d45c ADDI
        S.R11 = BitAnd((S.R11 + (256)), 0xFFFFFFFF)
        -- 0x0004d460 JAL
        S.pc = 0x4d46c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d448] = 7

EsoDoom.AotBlocks[0x4d450] = function(S)
        -- 0x0004d450 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d454 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d458 AUIPC
        S.R11 = 0x47c458
        -- 0x0004d45c ADDI
        S.R11 = BitAnd((S.R11 + (256)), 0xFFFFFFFF)
        -- 0x0004d460 JAL
        S.pc = 0x4d46c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d450] = 5

EsoDoom.AotBlocks[0x4d464] = function(S)
        -- 0x0004d464 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d468 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d46c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d470 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d484 else S.pc = 0x4d474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d464] = 4

EsoDoom.AotBlocks[0x4d46c] = function(S)
        -- 0x0004d46c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d470 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d484 else S.pc = 0x4d474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d46c] = 2

EsoDoom.AotBlocks[0x4d474] = function(S)
        -- 0x0004d474 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d478 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d47c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d480 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d464 else S.pc = 0x4d484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d474] = 4

EsoDoom.AotBlocks[0x4d47c] = function(S)
        -- 0x0004d47c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d480 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d464 else S.pc = 0x4d484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d47c] = 2

EsoDoom.AotBlocks[0x4d484] = function(S)
        -- 0x0004d484 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d488 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004d48c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d490 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004d494 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d498 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dcd4 else S.pc = 0x4d49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d484] = 6

EsoDoom.AotBlocks[0x4d49c] = function(S)
        -- 0x0004d49c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d4a0 JAL
        S.pc = 0x4d47c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d49c] = 2

EsoDoom.AotBlocks[0x4d4a4] = function(S)
        -- 0x0004d4a4 ADDI
        S.R11 = BitAnd((S.R0 + (-22)), 0xFFFFFFFF)
        -- 0x0004d4a8 BLT
        do local a = S.R25; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ce9c else S.pc = 0x4d4ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4a4] = 2

EsoDoom.AotBlocks[0x4d4ac] = function(S)
        -- 0x0004d4ac SUB
        S.R14 = BitAnd((S.R29 - S.R30), 0xFFFFFFFF)
        -- 0x0004d4b0 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0004d4b4 AUIPC
        S.R15 = 0x47c4b4
        -- 0x0004d4b8 ADDI
        S.R15 = BitAnd((S.R15 + (1172)), 0xFFFFFFFF)
        -- 0x0004d4bc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d4c0 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d4c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d4c8 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d4cc FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d4d0 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004d4d4 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d4d8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d4dc LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d4e0 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4ac] = 14

EsoDoom.AotBlocks[0x4d4d8] = function(S)
        -- 0x0004d4d8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d4dc LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d4e0 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4d8] = 3

EsoDoom.AotBlocks[0x4d508] = function(S)
        -- 0x0004d508 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d50c ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d510 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d514 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d518 ADDI
        S.R5 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d51c ADDI
        S.R30 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d520 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d524 BLTU
        if S.R30 < S.R11 then S.pc = 0x4d6f0 else S.pc = 0x4d528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d508] = 8

EsoDoom.AotBlocks[0x4d50c] = function(S)
        -- 0x0004d50c ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d510 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d514 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d518 ADDI
        S.R5 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d51c ADDI
        S.R30 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d520 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d524 BLTU
        if S.R30 < S.R11 then S.pc = 0x4d6f0 else S.pc = 0x4d528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d50c] = 7

EsoDoom.AotBlocks[0x4d528] = function(S)
        -- 0x0004d528 ADDI
        S.R10 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0004d52c SLLI
        S.R11 = BitAnd((S.R5 * 4), 0xFFFFFFFF)
        -- 0x0004d530 ADD
        S.R11 = BitAnd((S.R11 + S.R5), 0xFFFFFFFF)
        -- 0x0004d534 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004d538 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004d53c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004d540 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d544 ADDI
        S.R5 = BitAnd((S.R11 + (-48)), 0xFFFFFFFF)
        -- 0x0004d548 ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d54c ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d550 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004d554 BGEU
        if S.R30 >= S.R11 then S.pc = 0x4d52c else S.pc = 0x4d558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d528] = 12

EsoDoom.AotBlocks[0x4d52c] = function(S)
        -- 0x0004d52c SLLI
        S.R11 = BitAnd((S.R5 * 4), 0xFFFFFFFF)
        -- 0x0004d530 ADD
        S.R11 = BitAnd((S.R11 + S.R5), 0xFFFFFFFF)
        -- 0x0004d534 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004d538 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004d53c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004d540 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d544 ADDI
        S.R5 = BitAnd((S.R11 + (-48)), 0xFFFFFFFF)
        -- 0x0004d548 ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d54c ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d550 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004d554 BGEU
        if S.R30 >= S.R11 then S.pc = 0x4d52c else S.pc = 0x4d558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d52c] = 11

EsoDoom.AotBlocks[0x4d558] = function(S)
        -- 0x0004d558 LUI
        S.R30 = 0x5000
        -- 0x0004d55c SUB
        S.R13 = BitAnd((S.R7 - S.R13), 0xFFFFFFFF)
        -- 0x0004d560 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d564 ADDI
        S.R30 = BitAnd((S.R30 + (-481)), 0xFFFFFFFF)
        -- 0x0004d568 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d6f0 else S.pc = 0x4d56c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d558] = 5

EsoDoom.AotBlocks[0x4d560] = function(S)
        -- 0x0004d560 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d564 ADDI
        S.R30 = BitAnd((S.R30 + (-481)), 0xFFFFFFFF)
        -- 0x0004d568 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d6f0 else S.pc = 0x4d56c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d560] = 3

EsoDoom.AotBlocks[0x4d56c] = function(S)
        -- 0x0004d56c BEQ
        if S.R23 == S.R0 then S.pc = 0x4d314 else S.pc = 0x4d570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d56c] = 1

EsoDoom.AotBlocks[0x4d570] = function(S)
        -- 0x0004d570 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d574 SUB
        S.R30 = BitAnd((S.R0 - S.R30), 0xFFFFFFFF)
        -- 0x0004d578 JAL
        S.pc = 0x4d318
        return
end
EsoDoom.AotBlockInsnCounts[0x4d570] = 3

EsoDoom.AotBlocks[0x4d57c] = function(S)
        -- 0x0004d57c ADDI
        S.R14 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x0004d580 BEQ
        if S.R15 == S.R14 then S.pc = 0x4d344 else S.pc = 0x4d584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d57c] = 2

EsoDoom.AotBlocks[0x4d584] = function(S)
        -- 0x0004d584 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004d588 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d58c SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d590 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d594 JAL
        S.pc = 0x4cdfc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d584] = 5

EsoDoom.AotBlocks[0x4d598] = function(S)
        -- 0x0004d598 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d59c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d5a0 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004d5a4 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x0004d5a8 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d5ac JAL
        S.R1 = 0x4d5b0
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x4d598] = 6

EsoDoom.AotBlocks[0x4d5b0] = function(S)
        -- 0x0004d5b0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5b4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5b8 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d5bc BEQ
        if S.R15 == S.R0 then S.pc = 0x4d62c else S.pc = 0x4d5c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5b0] = 4

EsoDoom.AotBlocks[0x4d5c0] = function(S)
        -- 0x0004d5c0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5c4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d5c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d5cc JAL
        S.R1 = 0x4d5d0
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5c0] = 4

EsoDoom.AotBlocks[0x4d5d0] = function(S)
        -- 0x0004d5d0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5d4 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d5d8 BEQ
        if S.R12 == S.R0 then S.pc = 0x4d62c else S.pc = 0x4d5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5d0] = 3

EsoDoom.AotBlocks[0x4d5dc] = function(S)
        -- 0x0004d5dc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d5e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d5e4 SW
        S.mem[(S.R2 + (52))] = S.R12
        -- 0x0004d5e8 JAL
        S.R1 = 0x4d5ec
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5dc] = 4

EsoDoom.AotBlocks[0x4d5ec] = function(S)
        -- 0x0004d5ec LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004d5f0 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d5f4 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004d5f8 SW
        S.mem[(S.R2 + (80))] = S.R12
        -- 0x0004d5fc LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d600 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0dc else S.pc = 0x4d604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5ec] = 6

EsoDoom.AotBlocks[0x4d604] = function(S)
        -- 0x0004d604 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d608 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d60c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d610 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d614 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d618 JAL
        S.R1 = 0x4d61c
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d604] = 6

EsoDoom.AotBlocks[0x4d61c] = function(S)
        -- 0x0004d61c SW
        S.mem[(S.R2 + (80))] = S.R10
        -- 0x0004d620 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d624 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d628 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d0dc else S.pc = 0x4d62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d61c] = 4

EsoDoom.AotBlocks[0x4d62c] = function(S)
        -- 0x0004d62c AUIPC
        S.R14 = 0x49162c
        -- 0x0004d630 FLD
        S.fpu.fld(15, S.R14 + (-404))
        -- 0x0004d634 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004d638 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004d63c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d640 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d644 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d648 JAL
        S.R1 = 0x4d64c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d62c] = 8

EsoDoom.AotBlocks[0x4d640] = function(S)
        -- 0x0004d640 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d644 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d648 JAL
        S.R1 = 0x4d64c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d640] = 3

EsoDoom.AotBlocks[0x4d64c] = function(S)
        -- 0x0004d64c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d650 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d654 JAL
        S.R1 = 0x4d658
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d64c] = 3

EsoDoom.AotBlocks[0x4d658] = function(S)
        -- 0x0004d658 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d65c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d660 JAL
        S.R1 = 0x4d664
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d658] = 3

EsoDoom.AotBlocks[0x4d664] = function(S)
        -- 0x0004d664 LW
        S.R11 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d668 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d66c JAL
        S.R1 = 0x4d670
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d664] = 3

EsoDoom.AotBlocks[0x4d670] = function(S)
        -- 0x0004d670 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d674 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d678 JAL
        S.R1 = 0x4d67c
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4d670] = 3

EsoDoom.AotBlocks[0x4d67c] = function(S)
        -- 0x0004d67c LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d680 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d684 LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x0004d688 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d68c LW
        S.R26 = S.mem[(S.R2 + (112))] or 0
        -- 0x0004d690 LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0004d694 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d67c] = 7

EsoDoom.AotBlocks[0x4d698] = function(S)
        -- 0x0004d698 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d69c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d6a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6a4 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d6a8 JAL
        S.R1 = 0x4d6ac
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d698] = 5

EsoDoom.AotBlocks[0x4d6ac] = function(S)
        -- 0x0004d6ac LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d6b0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d6b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d0e4 else S.pc = 0x4d6b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6ac] = 3

EsoDoom.AotBlocks[0x4d6b8] = function(S)
        -- 0x0004d6b8 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d6bc JAL
        S.pc = 0x4d62c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6b8] = 2

EsoDoom.AotBlocks[0x4d6c0] = function(S)
        -- 0x0004d6c0 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d6c4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d6c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6cc SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d6d0 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d6d4 JAL
        S.R1 = 0x4d6d8
        S.pc = 0x57e00
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6c0] = 6

EsoDoom.AotBlocks[0x4d6d8] = function(S)
        -- 0x0004d6d8 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d6dc LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d6e0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d6e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6b8 else S.pc = 0x4d6e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6d8] = 4

EsoDoom.AotBlocks[0x4d6e8] = function(S)
        -- 0x0004d6e8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d0e4 else S.pc = 0x4d6ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6e8] = 1

EsoDoom.AotBlocks[0x4d6ec] = function(S)
        -- 0x0004d6ec JAL
        S.pc = 0x4d698
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6ec] = 1

EsoDoom.AotBlocks[0x4d6f0] = function(S)
        -- 0x0004d6f0 LUI
        S.R13 = 0x5000
        -- 0x0004d6f4 ADDI
        S.R13 = BitAnd((S.R13 + (-481)), 0xFFFFFFFF)
        -- 0x0004d6f8 ADDI
        S.R30 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004d6fc BGE
        do local a = S.R13; local b = S.R5
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d56c else S.pc = 0x4d700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6f0] = 4

EsoDoom.AotBlocks[0x4d700] = function(S)
        -- 0x0004d700 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d704 JAL
        S.pc = 0x4d56c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d700] = 2

EsoDoom.AotBlocks[0x4d708] = function(S)
        -- 0x0004d708 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d70c ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d710 JAL
        S.pc = 0x4d09c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d708] = 3

EsoDoom.AotBlocks[0x4d714] = function(S)
        -- 0x0004d714 AUIPC
        S.R14 = 0x491714
        -- 0x0004d718 ADDI
        S.R14 = BitAnd((S.R14 + (-620)), 0xFFFFFFFF)
        -- 0x0004d71c FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0004d720 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x0004d724 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d728 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d194 else S.pc = 0x4d72c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d714] = 6

EsoDoom.AotBlocks[0x4d72c] = function(S)
        -- 0x0004d72c OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d730 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d734 JAL
        S.pc = 0x4d194
        return
end
EsoDoom.AotBlockInsnCounts[0x4d72c] = 3

EsoDoom.AotBlocks[0x4d738] = function(S)
        -- 0x0004d738 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d73c LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d740 SUB
        S.R12 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004d744 JAL
        S.pc = 0x4d05c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d738] = 4

EsoDoom.AotBlocks[0x4d748] = function(S)
        -- 0x0004d748 ADDI
        S.R11 = BitAnd((S.R0 + (-1054)), 0xFFFFFFFF)
        -- 0x0004d74c SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0004d750 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d754 SLL
        S.R27 = BitAnd((S.R11 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004d758 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d75c JAL
        S.pc = 0x4d09c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d748] = 6

EsoDoom.AotBlocks[0x4d760] = function(S)
        -- 0x0004d760 AUIPC
        S.R14 = 0x491760
        -- 0x0004d764 ADDI
        S.R14 = BitAnd((S.R14 + (-688)), 0xFFFFFFFF)
        -- 0x0004d768 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0004d76c FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d770 JAL
        S.pc = 0x4d194
        return
end
EsoDoom.AotBlockInsnCounts[0x4d760] = 5

EsoDoom.AotBlocks[0x4d774] = function(S)
        -- 0x0004d774 LW
        S.R11 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d778 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004d77c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d780 ADDI
        S.R15 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d784 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d788 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d78c ADDI
        S.R15 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0004d790 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d794 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4d7b4 else S.pc = 0x4d798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d774] = 9

EsoDoom.AotBlocks[0x4d798] = function(S)
        -- 0x0004d798 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d79c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d7a0 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d7a4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004d7a8 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d798 else S.pc = 0x4d7ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d798] = 5

EsoDoom.AotBlocks[0x4d7ac] = function(S)
        -- 0x0004d7ac SUB
        S.R13 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0004d7b0 ADDI
        S.R31 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004d7b4 ADDI
        S.R15 = BitAnd((S.R14 + (-49)), 0xFFFFFFFF)
        -- 0x0004d7b8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d7bc BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d8c0 else S.pc = 0x4d7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7ac] = 5

EsoDoom.AotBlocks[0x4d7b4] = function(S)
        -- 0x0004d7b4 ADDI
        S.R15 = BitAnd((S.R14 + (-49)), 0xFFFFFFFF)
        -- 0x0004d7b8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d7bc BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d8c0 else S.pc = 0x4d7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7b4] = 3

EsoDoom.AotBlocks[0x4d7b8] = function(S)
        -- 0x0004d7b8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d7bc BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d8c0 else S.pc = 0x4d7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7b8] = 2

EsoDoom.AotBlocks[0x4d7c0] = function(S)
        -- 0x0004d7c0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x0004d7c4 ADDI
        S.R15 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d7c8 BEQ
        if S.R14 == S.R15 then S.pc = 0x4da40 else S.pc = 0x4d7cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7c0] = 3

EsoDoom.AotBlocks[0x4d7cc] = function(S)
        -- 0x0004d7cc OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R20), 0xFFFFFFFF)
        -- 0x0004d7d0 BEQ
        if S.R31 == S.R0 then S.pc = 0x4cdec else S.pc = 0x4d7d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7cc] = 2

EsoDoom.AotBlocks[0x4d7d4] = function(S)
        -- 0x0004d7d4 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d7d8 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d7dc SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d7e0 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7d4] = 4

EsoDoom.AotBlocks[0x4d7e4] = function(S)
        -- 0x0004d7e4 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d7e8 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d7ec JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7e4] = 3

EsoDoom.AotBlocks[0x4d7f0] = function(S)
        -- 0x0004d7f0 LUI
        S.R12 = 0xfcb00000
        -- 0x0004d7f4 ADD
        S.R19 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004d7f8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004d7fc SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x0004d800 FLD
        S.fpu.fld(10, S.R2 + (32))
        -- 0x0004d804 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0004d808 FSD
        S.fpu.fsd(15, S.R2 + (40))
        -- 0x0004d80c JAL
        S.R1 = 0x4d810
        S.pc = 0x58384
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7f0] = 8

EsoDoom.AotBlocks[0x4d810] = function(S)
        -- 0x0004d810 FLD
        S.fpu.fld(15, S.R2 + (16))
        -- 0x0004d814 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004d818 SW
        S.mem[(S.R2 + (20))] = S.R19
        -- 0x0004d81c FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x0004d820 LUI
        S.R13 = 0x7ff00000
        -- 0x0004d824 LUI
        S.R15 = 0x7ca00000
        -- 0x0004d828 FMADD
        S.fpu.fmadd(15, 7, 10, 15, 1, 14)
        -- 0x0004d82c LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004d830 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d834 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d838 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d83c FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x0004d840 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R11)
        -- 0x0004d844 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d848 BLTU
        if S.R13 < S.R15 then S.pc = 0x4da74 else S.pc = 0x4d84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d810] = 15

EsoDoom.AotBlocks[0x4d84c] = function(S)
        -- 0x0004d84c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d850 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d854 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d858 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d868 else S.pc = 0x4d85c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d84c] = 4

EsoDoom.AotBlocks[0x4d85c] = function(S)
        -- 0x0004d85c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d860 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d864 BEQ
        if S.R15 == S.R14 then S.pc = 0x4d6b8 else S.pc = 0x4d868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d85c] = 3

EsoDoom.AotBlocks[0x4d868] = function(S)
        -- 0x0004d868 LUI
        S.R19 = 0x7ff00000
        -- 0x0004d86c ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0004d870 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d874 JAL
        S.pc = 0x4d268
        return
end
EsoDoom.AotBlockInsnCounts[0x4d868] = 4

EsoDoom.AotBlocks[0x4d878] = function(S)
        -- 0x0004d878 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d87c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d880 AUIPC
        S.R11 = 0x67880
        -- 0x0004d884 ADDI
        S.R11 = BitAnd((S.R11 + (100)), 0xFFFFFFFF)
        -- 0x0004d888 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004d88c SW
        S.mem[(S.R2 + (0))] = S.R17
        -- 0x0004d890 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004d894 JAL
        S.R1 = 0x4d898
        S.pc = 0x5414c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d878] = 8

EsoDoom.AotBlocks[0x4d898] = function(S)
        -- 0x0004d898 LW
        S.R17 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d89c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d8a0 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d8a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d774 else S.pc = 0x4d8a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d898] = 4

EsoDoom.AotBlocks[0x4d8a8] = function(S)
        -- 0x0004d8a8 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d8ac ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d8b0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004d8b4 BEQ
        if S.R13 == S.R14 then S.pc = 0x4dc64 else S.pc = 0x4d8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8a8] = 4

EsoDoom.AotBlocks[0x4d8b8] = function(S)
        -- 0x0004d8b8 BEQ
        if S.R20 == S.R0 then S.pc = 0x4d328 else S.pc = 0x4d8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8b8] = 1

EsoDoom.AotBlocks[0x4d8bc] = function(S)
        -- 0x0004d8bc JAL
        S.pc = 0x4d7d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8bc] = 1

EsoDoom.AotBlocks[0x4d8c0] = function(S)
        -- 0x0004d8c0 LW
        S.R17 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d8c4 ADDI
        S.R15 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004d8c8 ADDI
        S.R30 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d8cc ADDI
        S.R29 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d8d0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d8d4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d8d8 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d8dc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d8e0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d8e4 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d8e8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d8ec ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d8f0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d8f4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d8f8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d8fc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d900 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d38c else S.pc = 0x4d904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8c0] = 17

EsoDoom.AotBlocks[0x4d8dc] = function(S)
        -- 0x0004d8dc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d8e0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d8e4 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d8e8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d8ec ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d8f0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d8f4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d8f8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d8fc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d900 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d38c else S.pc = 0x4d904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8dc] = 10

EsoDoom.AotBlocks[0x4d8ec] = function(S)
        -- 0x0004d8ec ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d8f0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d8f4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d8f8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d8fc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d900 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d38c else S.pc = 0x4d904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8ec] = 6

EsoDoom.AotBlocks[0x4d904] = function(S)
        -- 0x0004d904 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004d908 ADDI
        S.R12 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d90c BEQ
        if S.R13 == S.R12 then S.pc = 0x4cddc else S.pc = 0x4d910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d904] = 3

EsoDoom.AotBlocks[0x4d910] = function(S)
        -- 0x0004d910 ADDI
        S.R29 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004d914 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d918 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d91c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d920 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d924 JAL
        S.pc = 0x4d318
        return
end
EsoDoom.AotBlockInsnCounts[0x4d910] = 6

EsoDoom.AotBlocks[0x4d928] = function(S)
        -- 0x0004d928 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004d92c JAL
        S.pc = 0x4ccc4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d928] = 2

EsoDoom.AotBlocks[0x4d930] = function(S)
        -- 0x0004d930 AUIPC
        S.R14 = 0x491930
        -- 0x0004d934 FLD
        S.fpu.fld(15, S.R14 + (-1144))
        -- 0x0004d938 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d93c AUIPC
        S.R14 = 0x49193c
        -- 0x0004d940 FLD
        S.fpu.fld(15, S.R14 + (-1164))
        -- 0x0004d944 JAL
        S.pc = 0x4d194
        return
end
EsoDoom.AotBlockInsnCounts[0x4d930] = 6

EsoDoom.AotBlocks[0x4d948] = function(S)
        -- 0x0004d948 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d94c JAL
        S.pc = 0x4d410
        return
end
EsoDoom.AotBlockInsnCounts[0x4d948] = 2

EsoDoom.AotBlocks[0x4d950] = function(S)
        -- 0x0004d950 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d954 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004d958 ADDI
        S.R14 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004d95c ADDI
        S.R13 = BitAnd((S.R2 + (84)), 0xFFFFFFFF)
        -- 0x0004d960 AUIPC
        S.R12 = 0x47c960
        -- 0x0004d964 ADDI
        S.R12 = BitAnd((S.R12 + (-1052)), 0xFFFFFFFF)
        -- 0x0004d968 ADDI
        S.R11 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004d96c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d970 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0004d974 JAL
        S.R1 = 0x4d978
        S.pc = 0x56974
        return
end
EsoDoom.AotBlockInsnCounts[0x4d950] = 10

EsoDoom.AotBlocks[0x4d978] = function(S)
        -- 0x0004d978 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0xf)
        -- 0x0004d97c SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d980 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d984 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d988 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cda4 else S.pc = 0x4d98c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d978] = 5

EsoDoom.AotBlocks[0x4d98c] = function(S)
        -- 0x0004d98c ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004d990 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4db7c else S.pc = 0x4d994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d98c] = 2

EsoDoom.AotBlocks[0x4d994] = function(S)
        -- 0x0004d994 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d998 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d99c SW
        S.mem[(S.R2 + (76))] = S.R6
        -- 0x0004d9a0 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d994] = 4

EsoDoom.AotBlocks[0x4d9a4] = function(S)
        -- 0x0004d9a4 OP_FP
        S.fpu.op_fp(10, 0, 15, 15, 17)
        -- 0x0004d9a8 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d9ac FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d9b0 JAL
        S.R1 = 0x4d9b4
        S.pc = 0x612d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9a4] = 4

EsoDoom.AotBlocks[0x4d9b4] = function(S)
        -- 0x0004d9b4 JAL
        S.R1 = 0x4d9b8
        S.pc = 0x61338
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9b4] = 1

EsoDoom.AotBlocks[0x4d9b8] = function(S)
        -- 0x0004d9b8 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d9bc FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004d9c0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0004d9c4 SLLI
        S.R15 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x0004d9c8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x0004d9cc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004d9d0 OP_FP
        S.fpu.op_fp(15, 7, 15, 10, 5)
        -- 0x0004d9d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d9f8 else S.pc = 0x4d9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9b8] = 8

EsoDoom.AotBlocks[0x4d9d8] = function(S)
        -- 0x0004d9d8 AUIPC
        S.R15 = 0x4919d8
        -- 0x0004d9dc FLD
        S.fpu.fld(14, S.R15 + (-1272))
        -- 0x0004d9e0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x0004d9e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d268 else S.pc = 0x4d9e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9d8] = 4

EsoDoom.AotBlocks[0x4d9e8] = function(S)
        -- 0x0004d9e8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d9ec SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d9f0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d9f4 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9e8] = 4

EsoDoom.AotBlocks[0x4d9f0] = function(S)
        -- 0x0004d9f0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d9f4 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9f0] = 2

EsoDoom.AotBlocks[0x4d9f8] = function(S)
        -- 0x0004d9f8 AUIPC
        S.R15 = 0x4919f8
        -- 0x0004d9fc FLD
        S.fpu.fld(14, S.R15 + (-1320))
        -- 0x0004da00 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x0004da04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d9e8 else S.pc = 0x4da08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9f8] = 4

EsoDoom.AotBlocks[0x4da08] = function(S)
        -- 0x0004da08 AUIPC
        S.R15 = 0x491a08
        -- 0x0004da0c FLD
        S.fpu.fld(14, S.R15 + (-1328))
        -- 0x0004da10 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x0004da14 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d268 else S.pc = 0x4da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da08] = 4

EsoDoom.AotBlocks[0x4da18] = function(S)
        -- 0x0004da18 JAL
        S.pc = 0x4d9e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4da18] = 1

EsoDoom.AotBlocks[0x4da1c] = function(S)
        -- 0x0004da1c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004da20 BNE
        if S.R18 ~= S.R13 then S.pc = 0x4d930 else S.pc = 0x4da24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da1c] = 2

EsoDoom.AotBlocks[0x4da24] = function(S)
        -- 0x0004da24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d930 else S.pc = 0x4da28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da24] = 1

EsoDoom.AotBlocks[0x4da28] = function(S)
        -- 0x0004da28 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004da2c LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004da30 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004da34 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004da38 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004da3c JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4da28] = 6

EsoDoom.AotBlocks[0x4da40] = function(S)
        -- 0x0004da40 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004da44 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da48 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da4c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da50 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da54 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004da58 JAL
        S.pc = 0x4cde4
        return
end
EsoDoom.AotBlockInsnCounts[0x4da40] = 7

EsoDoom.AotBlocks[0x4da5c] = function(S)
        -- 0x0004da5c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004da60 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004da64 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004da68 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004da6c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004da70 JAL
        S.pc = 0x4cdfc
        return
end
EsoDoom.AotBlockInsnCounts[0x4da5c] = 6

EsoDoom.AotBlocks[0x4da74] = function(S)
        -- 0x0004da74 LUI
        S.R13 = 0x3500000
        -- 0x0004da78 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004da7c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004da80 JAL
        S.pc = 0x4d254
        return
end
EsoDoom.AotBlockInsnCounts[0x4da74] = 4

EsoDoom.AotBlocks[0x4da84] = function(S)
        -- 0x0004da84 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004da88 AUIPC
        S.R10 = 0x47ca88
        -- 0x0004da8c ADDI
        S.R10 = BitAnd((S.R10 + (-320)), 0xFFFFFFFF)
        -- 0x0004da90 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004da94 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004da98 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004da9c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004daa0 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004daa4 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004daa8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004daac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dab0 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dab4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cf6c else S.pc = 0x4dab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da84] = 13

EsoDoom.AotBlocks[0x4dab8] = function(S)
        -- 0x0004dab8 JAL
        S.pc = 0x4ceb4
        return
end
EsoDoom.AotBlockInsnCounts[0x4dab8] = 1

EsoDoom.AotBlocks[0x4dabc] = function(S)
        -- 0x0004dabc ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004dac0 AUIPC
        S.R11 = 0x6aac0
        -- 0x0004dac4 ADDI
        S.R11 = BitAnd((S.R11 + (-908)), 0xFFFFFFFF)
        -- 0x0004dac8 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004dacc JAL
        S.R1 = 0x4dad0
        S.pc = 0x5723c
        return
end
EsoDoom.AotBlockInsnCounts[0x4dabc] = 5

EsoDoom.AotBlocks[0x4dad0] = function(S)
        -- 0x0004dad0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4da5c else S.pc = 0x4dad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dad0] = 1

EsoDoom.AotBlocks[0x4dad4] = function(S)
        -- 0x0004dad4 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004dad8 ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004dadc AUIPC
        S.R11 = 0x6aadc
        -- 0x0004dae0 ADDI
        S.R11 = BitAnd((S.R11 + (-932)), 0xFFFFFFFF)
        -- 0x0004dae4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004dae8 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004daec JAL
        S.R1 = 0x4daf0
        S.pc = 0x5723c
        return
end
EsoDoom.AotBlockInsnCounts[0x4dad4] = 7

EsoDoom.AotBlocks[0x4daf0] = function(S)
        -- 0x0004daf0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4db00 else S.pc = 0x4daf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4daf0] = 1

EsoDoom.AotBlocks[0x4daf4] = function(S)
        -- 0x0004daf4 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004daf8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004dafc SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004db00 AUIPC
        S.R15 = 0x491b00
        -- 0x0004db04 FLD
        S.fpu.fld(15, S.R15 + (-1640))
        -- 0x0004db08 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004db0c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004db10 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4daf4] = 8

EsoDoom.AotBlocks[0x4db00] = function(S)
        -- 0x0004db00 AUIPC
        S.R15 = 0x491b00
        -- 0x0004db04 FLD
        S.fpu.fld(15, S.R15 + (-1640))
        -- 0x0004db08 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004db0c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004db10 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4db00] = 5

EsoDoom.AotBlocks[0x4db14] = function(S)
        -- 0x0004db14 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004db18 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004db1c ADDI
        S.R29 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004db20 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004db24 JAL
        S.pc = 0x4d2b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4db14] = 5

EsoDoom.AotBlocks[0x4db28] = function(S)
        -- 0x0004db28 SLLI
        S.R14 = BitAnd((S.R25 * 8), 0xFFFFFFFF)
        -- 0x0004db2c AUIPC
        S.R15 = 0x47cb2c
        -- 0x0004db30 ADDI
        S.R15 = BitAnd((S.R15 + (-484)), 0xFFFFFFFF)
        -- 0x0004db34 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004db38 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004db3c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004db40 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004db44 FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004db48 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004db4c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004db50 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004db54 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004db58 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4db28] = 13

EsoDoom.AotBlocks[0x4db5c] = function(S)
        -- 0x0004db5c AUIPC
        S.R14 = 0x491b5c
        -- 0x0004db60 FLD
        S.fpu.fld(15, S.R14 + (-1732))
        -- 0x0004db64 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004db68 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004db6c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004db70 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004db74 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004db78 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4db5c] = 8

EsoDoom.AotBlocks[0x4db7c] = function(S)
        -- 0x0004db7c LW
        S.R12 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004db80 BEQ
        if S.R12 == S.R0 then S.pc = 0x4dbac else S.pc = 0x4db84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4db7c] = 2

EsoDoom.AotBlocks[0x4db84] = function(S)
        -- 0x0004db84 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004db88 ADDI
        S.R11 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x0004db8c ADDI
        S.R10 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004db90 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004db94 JAL
        S.R1 = 0x4db98
        S.pc = 0x58748
        return
end
EsoDoom.AotBlockInsnCounts[0x4db84] = 5

EsoDoom.AotBlocks[0x4db98] = function(S)
        -- 0x0004db98 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004db9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004dba0 JAL
        S.R1 = 0x4dba4
        S.pc = 0x575ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4db98] = 3

EsoDoom.AotBlocks[0x4dba4] = function(S)
        -- 0x0004dba4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dba8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dbac ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004dbb0 BLTU
        if S.R13 < S.R15 then S.pc = 0x4e044 else S.pc = 0x4dbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dba4] = 4

EsoDoom.AotBlocks[0x4dbac] = function(S)
        -- 0x0004dbac ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004dbb0 BLTU
        if S.R13 < S.R15 then S.pc = 0x4e044 else S.pc = 0x4dbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbac] = 2

EsoDoom.AotBlocks[0x4dbb4] = function(S)
        -- 0x0004dbb4 AUIPC
        S.R13 = 0x47cbb4
        -- 0x0004dbb8 ADDI
        S.R13 = BitAnd((S.R13 + (-1692)), 0xFFFFFFFF)
        -- 0x0004dbbc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004dbc0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dbc4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004dbc8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dbcc JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbb4] = 7

EsoDoom.AotBlocks[0x4dc20] = function(S)
        -- 0x0004dc20 JAL
        S.R1 = 0x4dc24
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc20] = 1

EsoDoom.AotBlocks[0x4dc24] = function(S)
        -- 0x0004dc24 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dc28 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004dc2c JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc24] = 3

EsoDoom.AotBlocks[0x4dc64] = function(S)
        -- 0x0004dc64 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc68 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc6c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc70 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc74 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc78 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc7c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dc80 JAL
        S.pc = 0x4cde0
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc64] = 8

EsoDoom.AotBlocks[0x4dc84] = function(S)
        -- 0x0004dc84 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004dc88 AUIPC
        S.R10 = 0x47cc88
        -- 0x0004dc8c ADDI
        S.R10 = BitAnd((S.R10 + (-832)), 0xFFFFFFFF)
        -- 0x0004dc90 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dc94 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dc98 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004dc9c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dca0 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004dca4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004dca8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dcac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dcb0 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dcb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cf6c else S.pc = 0x4dcb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc84] = 13

EsoDoom.AotBlocks[0x4dc94] = function(S)
        -- 0x0004dc94 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dc98 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004dc9c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dca0 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004dca4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004dca8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dcac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dcb0 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dcb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cf6c else S.pc = 0x4dcb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc94] = 9

EsoDoom.AotBlocks[0x4dcb8] = function(S)
        -- 0x0004dcb8 JAL
        S.pc = 0x4d434
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcb8] = 1

EsoDoom.AotBlocks[0x4dcbc] = function(S)
        -- 0x0004dcbc AUIPC
        S.R14 = 0x490cbc
        -- 0x0004dcc0 FLD
        S.fpu.fld(15, S.R14 + (2020))
        -- 0x0004dcc4 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004dcc8 AUIPC
        S.R14 = 0x490cc8
        -- 0x0004dccc FLD
        S.fpu.fld(15, S.R14 + (2016))
        -- 0x0004dcd0 JAL
        S.pc = 0x4d194
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcbc] = 6

EsoDoom.AotBlocks[0x4dcd4] = function(S)
        -- 0x0004dcd4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dcd8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dcdc LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dce0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dd3c else S.pc = 0x4dce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcd4] = 4

EsoDoom.AotBlocks[0x4dce4] = function(S)
        -- 0x0004dce4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dce8 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dcec SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x0004dcf0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x7ff)
        -- 0x0004dcf4 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004dcf8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004dcfc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dd3c else S.pc = 0x4dd00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dce4] = 7

EsoDoom.AotBlocks[0x4dd00] = function(S)
        -- 0x0004dd00 ADDI
        S.R16 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0004dd04 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dd24 else S.pc = 0x4dd08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd00] = 2

EsoDoom.AotBlocks[0x4dd08] = function(S)
        -- 0x0004dd08 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0004dd0c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd10 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dfbc else S.pc = 0x4dd14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd08] = 3

EsoDoom.AotBlocks[0x4dd14] = function(S)
        -- 0x0004dd14 ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004dd18 LUI
        S.R19 = 0x3700000
        -- 0x0004dd1c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004dd20 JAL
        S.pc = 0x4cf70
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd14] = 4

EsoDoom.AotBlocks[0x4dd24] = function(S)
        -- 0x0004dd24 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004dd28 SLL
        S.R15 = BitAnd((S.R11 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004dd2c LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dd30 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dd34 AND
        S.R18 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004dd38 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dd3c OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004dd40 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dd44 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004dd48 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cf70 else S.pc = 0x4dd4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd24] = 10

EsoDoom.AotBlocks[0x4dd3c] = function(S)
        -- 0x0004dd3c OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004dd40 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dd44 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004dd48 BEQ
        if S.R15 == S.R0 then S.pc = 0x4cf70 else S.pc = 0x4dd4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd3c] = 4

EsoDoom.AotBlocks[0x4dd4c] = function(S)
        -- 0x0004dd4c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dd50 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dd54 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004dd58 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004dd5c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004dd60 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004dd64 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd4c] = 7

EsoDoom.AotBlocks[0x4dd68] = function(S)
        -- 0x0004dd68 LUI
        S.R10 = 0x100000
        -- 0x0004dd6c ADDI
        S.R13 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004dd70 AND
        S.R14 = EsoDoom.BitAnd(S.R13, S.R19)
        -- 0x0004dd74 BEQ
        if S.R20 == S.R0 then S.pc = 0x4dec4 else S.pc = 0x4dd78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd68] = 4

EsoDoom.AotBlocks[0x4dd78] = function(S)
        -- 0x0004dd78 BEQ
        if S.R14 == S.R13 then S.pc = 0x4df5c else S.pc = 0x4dd7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd78] = 1

EsoDoom.AotBlocks[0x4dd7c] = function(S)
        -- 0x0004dd7c BEQ
        if S.R27 == S.R0 then S.pc = 0x4df50 else S.pc = 0x4dd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd7c] = 1

EsoDoom.AotBlocks[0x4dd80] = function(S)
        -- 0x0004dd80 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R19)
        -- 0x0004dd84 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4dd88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd80] = 2

EsoDoom.AotBlocks[0x4dd88] = function(S)
        -- 0x0004dd88 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dd8c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004dd90 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004dd94 JAL
        S.R1 = 0x4dd98
        S.pc = 0x4cb08
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd88] = 4

EsoDoom.AotBlocks[0x4dd98] = function(S)
        -- 0x0004dd98 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004dd9c OP_FP
        S.fpu.op_fp(15, 7, 15, 10, 1)
        -- 0x0004dda0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dda4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dda8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d9f0 else S.pc = 0x4ddac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd98] = 5

EsoDoom.AotBlocks[0x4dda4] = function(S)
        -- 0x0004dda4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dda8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d9f0 else S.pc = 0x4ddac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dda4] = 2

EsoDoom.AotBlocks[0x4ddac] = function(S)
        -- 0x0004ddac AUIPC
        S.R15 = 0x490dac
        -- 0x0004ddb0 FLD
        S.fpu.fld(15, S.R15 + (1852))
        -- 0x0004ddb4 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004ddb8 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004ddbc OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004ddc0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ddc4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ddc8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 20), 0xFFFFFFFF)
        -- 0x0004ddcc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7ff)
        -- 0x0004ddd0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d640 else S.pc = 0x4ddd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddac] = 10

EsoDoom.AotBlocks[0x4ddd4] = function(S)
        -- 0x0004ddd4 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004ddd8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004dddc JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddd4] = 3

EsoDoom.AotBlocks[0x4dde0] = function(S)
        -- 0x0004dde0 LUI
        S.R15 = 0x3500000
        -- 0x0004dde4 ADD
        S.R19 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004dde8 JAL
        S.pc = 0x4cf6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4dde0] = 3

EsoDoom.AotBlocks[0x4ddec] = function(S)
        -- 0x0004ddec ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004ddf0 ADDI
        S.R12 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004ddf4 AUIPC
        S.R11 = 0x47bdf4
        -- 0x0004ddf8 ADDI
        S.R11 = BitAnd((S.R11 + (1852)), 0xFFFFFFFF)
        -- 0x0004ddfc JAL
        S.R1 = 0x4de00
        S.pc = 0x57284
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddec] = 5

EsoDoom.AotBlocks[0x4de00] = function(S)
        -- 0x0004de00 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004de04 BNE
        if S.R10 ~= S.R15 then S.pc = 0x4d36c else S.pc = 0x4de08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de00] = 2

EsoDoom.AotBlocks[0x4de08] = function(S)
        -- 0x0004de08 LW
        S.R14 = S.mem[(S.R2 + (92))] or 0
        -- 0x0004de0c LW
        S.R18 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004de10 LUI
        S.R15 = 0x7ff00000
        -- 0x0004de14 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004de18 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004de1c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004de20 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004de24 JAL
        S.pc = 0x4cda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4de08] = 8

EsoDoom.AotBlocks[0x4de28] = function(S)
        -- 0x0004de28 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004de2c JAL
        S.pc = 0x4ce04
        return
end
EsoDoom.AotBlockInsnCounts[0x4de28] = 2

EsoDoom.AotBlocks[0x4de30] = function(S)
        -- 0x0004de30 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0004de34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dda4 else S.pc = 0x4de38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de30] = 2

EsoDoom.AotBlocks[0x4de38] = function(S)
        -- 0x0004de38 SLLI
        S.R14 = BitAnd((S.R19 * 4096), 0xFFFFFFFF)
        -- 0x0004de3c ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004de40 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dda4 else S.pc = 0x4de44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de38] = 3

EsoDoom.AotBlocks[0x4de44] = function(S)
        -- 0x0004de44 LUI
        S.R14 = 0x7ff00000
        -- 0x0004de48 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R19)
        -- 0x0004de4c LUI
        S.R13 = 0x6b00000
        -- 0x0004de50 BGEU
        if S.R13 >= S.R14 then S.pc = 0x4dda4 else S.pc = 0x4de54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de44] = 4

EsoDoom.AotBlocks[0x4de54] = function(S)
        -- 0x0004de54 LW
        S.R13 = S.mem[(S.R24 + (20))] or 0
        -- 0x0004de58 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4de68 else S.pc = 0x4de5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de54] = 2

EsoDoom.AotBlocks[0x4de5c] = function(S)
        -- 0x0004de5c LW
        S.R12 = S.mem[(S.R24 + (16))] or 0
        -- 0x0004de60 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004de64 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dda4 else S.pc = 0x4de68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de5c] = 3

EsoDoom.AotBlocks[0x4de68] = function(S)
        -- 0x0004de68 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004de6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004de70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004de74 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004de78 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004de7c JAL
        S.R1 = 0x4de80
        S.pc = 0x57f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4de68] = 6

EsoDoom.AotBlocks[0x4de80] = function(S)
        -- 0x0004de80 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004de84 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004de88 JAL
        S.R1 = 0x4de8c
        S.pc = 0x580f4
        return
end
EsoDoom.AotBlockInsnCounts[0x4de80] = 3

EsoDoom.AotBlocks[0x4de8c] = function(S)
        -- 0x0004de8c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dda4 else S.pc = 0x4de90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de8c] = 1

EsoDoom.AotBlocks[0x4de90] = function(S)
        -- 0x0004de90 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de94 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004de98 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004de9c BEQ
        if S.R13 == S.R0 then S.pc = 0x4dfdc else S.pc = 0x4dea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de90] = 4

EsoDoom.AotBlocks[0x4dea0] = function(S)
        -- 0x0004dea0 LUI
        S.R13 = 0xfff00000
        -- 0x0004dea4 LUI
        S.R15 = 0x100000
        -- 0x0004dea8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004deac ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004deb0 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004deb4 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004deb8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004debc SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dec0 JAL
        S.pc = 0x4ddac
        return
end
EsoDoom.AotBlockInsnCounts[0x4dea0] = 9

EsoDoom.AotBlocks[0x4dec4] = function(S)
        -- 0x0004dec4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4df08 else S.pc = 0x4dec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dec4] = 1

EsoDoom.AotBlocks[0x4dec8] = function(S)
        -- 0x0004dec8 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4dfac else S.pc = 0x4decc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dec8] = 1

EsoDoom.AotBlocks[0x4decc] = function(S)
        -- 0x0004decc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ded0 BEQ
        if S.R14 == S.R0 then S.pc = 0x4dfdc else S.pc = 0x4ded4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4decc] = 2

EsoDoom.AotBlocks[0x4ded4] = function(S)
        -- 0x0004ded4 LUI
        S.R14 = 0x7ff00000
        -- 0x0004ded8 AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R14)
        -- 0x0004dedc LUI
        S.R15 = 0x6b00000
        -- 0x0004dee0 BLTU
        if S.R15 < S.R14 then S.pc = 0x4dea0 else S.pc = 0x4dee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ded4] = 4

EsoDoom.AotBlocks[0x4dee4] = function(S)
        -- 0x0004dee4 LUI
        S.R15 = 0x3700000
        -- 0x0004dee8 BLTU
        if S.R15 < S.R14 then S.pc = 0x4ddac else S.pc = 0x4deec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dee4] = 2

EsoDoom.AotBlocks[0x4deec] = function(S)
        -- 0x0004deec JAL
        S.pc = 0x4da28
        return
end
EsoDoom.AotBlockInsnCounts[0x4deec] = 1

EsoDoom.AotBlocks[0x4def8] = function(S)
        -- 0x0004def8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004defc AUIPC
        S.R28 = 0x47cefc
        -- 0x0004df00 ADDI
        S.R28 = BitAnd((S.R28 + (-1500)), 0xFFFFFFFF)
        -- 0x0004df04 JAL
        S.pc = 0x4cf14
        return
end
EsoDoom.AotBlockInsnCounts[0x4def8] = 4

EsoDoom.AotBlocks[0x4df08] = function(S)
        -- 0x0004df08 BNE
        if S.R27 ~= S.R0 then S.pc = 0x4dfa0 else S.pc = 0x4df0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df08] = 1

EsoDoom.AotBlocks[0x4df0c] = function(S)
        -- 0x0004df0c AND
        S.R15 = EsoDoom.BitAnd(S.R26, S.R18)
        -- 0x0004df10 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4df14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df0c] = 2

EsoDoom.AotBlocks[0x4df14] = function(S)
        -- 0x0004df14 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004df18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004df1c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004df20 JAL
        S.R1 = 0x4df24
        S.pc = 0x4cb08
        return
end
EsoDoom.AotBlockInsnCounts[0x4df14] = 4

EsoDoom.AotBlocks[0x4df24] = function(S)
        -- 0x0004df24 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004df28 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004df2c OP_FP
        S.fpu.op_fp(14, 7, 14, 10, 5)
        -- 0x0004df30 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004df34 FSD
        S.fpu.fsd(14, S.R2 + (0))
        -- 0x0004df38 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4df3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df24] = 6

EsoDoom.AotBlocks[0x4df3c] = function(S)
        -- 0x0004df3c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004df40 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004df44 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004df48 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004df4c JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4df3c] = 5

EsoDoom.AotBlocks[0x4df50] = function(S)
        -- 0x0004df50 AND
        S.R15 = EsoDoom.BitAnd(S.R26, S.R18)
        -- 0x0004df54 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4df58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df50] = 2

EsoDoom.AotBlocks[0x4df58] = function(S)
        -- 0x0004df58 JAL
        S.pc = 0x4dd88
        return
end
EsoDoom.AotBlockInsnCounts[0x4df58] = 1

EsoDoom.AotBlocks[0x4df5c] = function(S)
        -- 0x0004df5c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004df60 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004df64 BEQ
        if S.R13 == S.R0 then S.pc = 0x4e00c else S.pc = 0x4df68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df5c] = 3

EsoDoom.AotBlocks[0x4df68] = function(S)
        -- 0x0004df68 LUI
        S.R13 = 0x7ff00000
        -- 0x0004df6c AND
        S.R13 = EsoDoom.BitAnd(S.R19, S.R13)
        -- 0x0004df70 LUI
        S.R12 = 0x6a00000
        -- 0x0004df74 BLTU
        if S.R12 < S.R13 then S.pc = 0x4e078 else S.pc = 0x4df78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df68] = 4

EsoDoom.AotBlocks[0x4df78] = function(S)
        -- 0x0004df78 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x0004df7c ADDI
        S.R11 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004df80 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0004df84 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004df88 SLL
        S.R12 = BitAnd((S.R12 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004df8c BEQ
        if S.R18 == S.R12 then S.pc = 0x4e064 else S.pc = 0x4df90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df78] = 6

EsoDoom.AotBlocks[0x4df90] = function(S)
        -- 0x0004df90 BEQ
        if S.R27 == S.R0 then S.pc = 0x4e0ac else S.pc = 0x4df94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df90] = 1

EsoDoom.AotBlocks[0x4df94] = function(S)
        -- 0x0004df94 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R15)
        -- 0x0004df98 BEQ
        if S.R15 == S.R0 then S.pc = 0x4ddac else S.pc = 0x4df9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df94] = 2

EsoDoom.AotBlocks[0x4df9c] = function(S)
        -- 0x0004df9c JAL
        S.pc = 0x4dd88
        return
end
EsoDoom.AotBlockInsnCounts[0x4df9c] = 1

EsoDoom.AotBlocks[0x4dfa0] = function(S)
        -- 0x0004dfa0 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R15)
        -- 0x0004dfa4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4dfa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfa0] = 2

EsoDoom.AotBlocks[0x4dfa8] = function(S)
        -- 0x0004dfa8 JAL
        S.pc = 0x4df14
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfa8] = 1

EsoDoom.AotBlocks[0x4dfac] = function(S)
        -- 0x0004dfac BNE
        if S.R27 ~= S.R0 then S.pc = 0x4dfa0 else S.pc = 0x4dfb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfac] = 1

EsoDoom.AotBlocks[0x4dfb0] = function(S)
        -- 0x0004dfb0 AND
        S.R14 = EsoDoom.BitAnd(S.R18, S.R26)
        -- 0x0004dfb4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4dfb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfb0] = 2

EsoDoom.AotBlocks[0x4dfb8] = function(S)
        -- 0x0004dfb8 JAL
        S.pc = 0x4df14
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfb8] = 1

EsoDoom.AotBlocks[0x4dfbc] = function(S)
        -- 0x0004dfbc ADDI
        S.R15 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0004dfc0 SUB
        S.R11 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004dfc4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004dfc8 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004dfcc AND
        S.R19 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0004dfd0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dfd4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dfd8 JAL
        S.pc = 0x4dd3c
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfbc] = 8

EsoDoom.AotBlocks[0x4dfdc] = function(S)
        -- 0x0004dfdc LUI
        S.R14 = 0x7ff00000
        -- 0x0004dfe0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004dfe4 LUI
        S.R13 = 0xfff00000
        -- 0x0004dfe8 LUI
        S.R14 = 0x100000
        -- 0x0004dfec ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dff0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0004dff4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004dff8 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004dffc LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e000 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e004 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e008 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfdc] = 12

EsoDoom.AotBlocks[0x4e000] = function(S)
        -- 0x0004e000 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e004 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e008 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4e000] = 3

EsoDoom.AotBlocks[0x4e00c] = function(S)
        -- 0x0004e00c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e010 BEQ
        if S.R18 == S.R13 then S.pc = 0x4e080 else S.pc = 0x4e014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e00c] = 2

EsoDoom.AotBlocks[0x4e014] = function(S)
        -- 0x0004e014 BEQ
        if S.R27 == S.R0 then S.pc = 0x4e0d4 else S.pc = 0x4e018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e014] = 1

EsoDoom.AotBlocks[0x4e018] = function(S)
        -- 0x0004e018 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R19)
        -- 0x0004e01c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dd88 else S.pc = 0x4e020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e018] = 2

EsoDoom.AotBlocks[0x4e020] = function(S)
        -- 0x0004e020 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e024 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4e020] = 2

EsoDoom.AotBlocks[0x4e028] = function(S)
        -- 0x0004e028 ADDI
        S.R31 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e02c JAL
        S.pc = 0x4d8ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4e028] = 2

EsoDoom.AotBlocks[0x4e030] = function(S)
        -- 0x0004e030 BLT
        do local a = S.R5; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d3cc else S.pc = 0x4e034 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e030] = 1

EsoDoom.AotBlocks[0x4e034] = function(S)
        -- 0x0004e034 SLLI
        S.R13 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004e038 ADD
        S.R13 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0004e03c SLLI
        S.R6 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004e040 JAL
        S.pc = 0x4d3cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e034] = 4

EsoDoom.AotBlocks[0x4e044] = function(S)
        -- 0x0004e044 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x100)
        -- 0x0004e048 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004e04c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004e050 BEQ
        if S.R14 == S.R0 then S.pc = 0x4dc20 else S.pc = 0x4e054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e044] = 4

EsoDoom.AotBlocks[0x4e054] = function(S)
        -- 0x0004e054 LUI
        S.R19 = 0x80000000
        -- 0x0004e058 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e05c SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e060 JAL
        S.pc = 0x4dc20
        return
end
EsoDoom.AotBlockInsnCounts[0x4e054] = 4

EsoDoom.AotBlocks[0x4e064] = function(S)
        -- 0x0004e064 ADD
        S.R19 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004e068 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e06c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e070 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e074 JAL
        S.pc = 0x4ddac
        return
end
EsoDoom.AotBlockInsnCounts[0x4e064] = 5

EsoDoom.AotBlocks[0x4e078] = function(S)
        -- 0x0004e078 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e07c BNE
        if S.R18 ~= S.R13 then S.pc = 0x4df90 else S.pc = 0x4e080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e078] = 2

EsoDoom.AotBlocks[0x4e080] = function(S)
        -- 0x0004e080 LUI
        S.R13 = 0x7ff00000
        -- 0x0004e084 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e088 LUI
        S.R14 = 0x7ff00000
        -- 0x0004e08c BEQ
        if S.R15 == S.R13 then S.pc = 0x4e0b8 else S.pc = 0x4e090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e080] = 4

EsoDoom.AotBlocks[0x4e090] = function(S)
        -- 0x0004e090 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004e094 LUI
        S.R14 = 0x100000
        -- 0x0004e098 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004e09c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e0a0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e0a4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e0a8 JAL
        S.pc = 0x4dda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e090] = 7

EsoDoom.AotBlocks[0x4e0ac] = function(S)
        -- 0x0004e0ac AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R26)
        -- 0x0004e0b0 BEQ
        if S.R14 == S.R0 then S.pc = 0x4ddac else S.pc = 0x4e0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0ac] = 2

EsoDoom.AotBlocks[0x4e0b4] = function(S)
        -- 0x0004e0b4 JAL
        S.pc = 0x4dd88
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0b4] = 1

EsoDoom.AotBlocks[0x4e0b8] = function(S)
        -- 0x0004e0b8 AUIPC
        S.R14 = 0x4910b8
        -- 0x0004e0bc FLD
        S.fpu.fld(15, S.R14 + (992))
        -- 0x0004e0c0 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e0c4 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e0c8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004e0cc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004e0d0 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0b8] = 7

EsoDoom.AotBlocks[0x4e0d4] = function(S)
        -- 0x0004e0d4 AND
        S.R14 = EsoDoom.BitAnd(S.R18, S.R26)
        -- 0x0004e0d8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dd88 else S.pc = 0x4e0dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0d4] = 2

EsoDoom.AotBlocks[0x4e0dc] = function(S)
        -- 0x0004e0dc LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e0e0 JAL
        S.pc = 0x4d640
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0dc] = 2

EsoDoom.AotBlocks[0x4e0e4] = function(S)
        -- 0x0004e0e4 ADDI
        S.R31 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004e0e8 JAL
        S.pc = 0x4d3d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0e4] = 2

EsoDoom.AotBlocks[0x4e0ec] = function(S)
        -- 0x0004e0ec SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004e0f0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e0f4 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004e0f8 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004e0fc ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e100 JAL
        S.pc = 0x4d8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0ec] = 6

EsoDoom.AotBlocks[0x4e104] = function(S)
        -- 0x0004e104 AUIPC
        S.R13 = 0x491104
        -- 0x0004e108 ADDI
        S.R13 = BitAnd((S.R13 + (220)), 0xFFFFFFFF)
        -- 0x0004e10c JAL
        S.pc = 0x4cb80
        return
end
EsoDoom.AotBlockInsnCounts[0x4e104] = 3

EsoDoom.AotBlocks[0x4e110] = function(S)
        -- 0x0004e110 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0004e114 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0004e118 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0004e11c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0004e120 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0004e124 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0004e128 ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e12c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0004e130 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0004e134 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0004e138 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0004e13c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0004e140 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0004e144 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0004e148 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0004e14c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e150 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004e154 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e158 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e15c AUIPC
        S.R13 = 0x47c15c
        -- 0x0004e160 ADDI
        S.R13 = BitAnd((S.R13 + (1061)), 0xFFFFFFFF)
        -- 0x0004e164 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004e168 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e16c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e170 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e174 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e178 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e17c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e164 else S.pc = 0x4e180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e110] = 28

EsoDoom.AotBlocks[0x4e164] = function(S)
        -- 0x0004e164 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004e168 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e16c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e170 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e174 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e178 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e17c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e164 else S.pc = 0x4e180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e164] = 7

EsoDoom.AotBlocks[0x4e180] = function(S)
        -- 0x0004e180 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004e184 ANDI
        S.R18 = EsoDoom.BitAnd(S.R22, 0xffffffef)
        -- 0x0004e188 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e2f8 else S.pc = 0x4e18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e180] = 3

EsoDoom.AotBlocks[0x4e18c] = function(S)
        -- 0x0004e18c ADDI
        S.R15 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004e190 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e1c8 else S.pc = 0x4e194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e18c] = 2

EsoDoom.AotBlocks[0x4e194] = function(S)
        -- 0x0004e194 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e1d4 else S.pc = 0x4e198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e194] = 1

EsoDoom.AotBlocks[0x4e198] = function(S)
        -- 0x0004e198 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e19c BEQ
        if S.R14 == S.R15 then S.pc = 0x4e3e0 else S.pc = 0x4e1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e198] = 2

EsoDoom.AotBlocks[0x4e1a0] = function(S)
        -- 0x0004e1a0 BEQ
        if S.R22 == S.R0 then S.pc = 0x4e3c8 else S.pc = 0x4e1a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1a0] = 1

EsoDoom.AotBlocks[0x4e1a4] = function(S)
        -- 0x0004e1a4 LUI
        S.R23 = 0x8000000
        -- 0x0004e1a8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e1ac ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0004e1b0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e1b4 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004e1b8 LUI
        S.R15 = 0x80000000
        -- 0x0004e1bc ADDI
        S.R27 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004e1c0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e1c4 JAL
        S.pc = 0x4e20c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1a4] = 9

EsoDoom.AotBlocks[0x4e1b8] = function(S)
        -- 0x0004e1b8 LUI
        S.R15 = 0x80000000
        -- 0x0004e1bc ADDI
        S.R27 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004e1c0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e1c4 JAL
        S.pc = 0x4e20c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1b8] = 4

EsoDoom.AotBlocks[0x4e1c8] = function(S)
        -- 0x0004e1c8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e1cc ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e1d0 BEQ
        if S.R18 == S.R0 then S.pc = 0x4e370 else S.pc = 0x4e1d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1c8] = 3

EsoDoom.AotBlocks[0x4e1d4] = function(S)
        -- 0x0004e1d4 LUI
        S.R9 = 0x80000000
        -- 0x0004e1d8 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e1dc ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e1e0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e1e4 JAL
        S.R1 = 0x4e1e8
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1d4] = 5

EsoDoom.AotBlocks[0x4e1e8] = function(S)
        -- 0x0004e1e8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e1ec ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e1f0 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e1f4 JAL
        S.R1 = 0x4e1f8
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1e8] = 4

EsoDoom.AotBlocks[0x4e1f8] = function(S)
        -- 0x0004e1f8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e1fc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e200 ADDI
        S.R27 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e204 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e208 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e20c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e210 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e214 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004e218 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0004e21c ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e220 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e23c else S.pc = 0x4e224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1f8] = 11

EsoDoom.AotBlocks[0x4e20c] = function(S)
        -- 0x0004e20c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e210 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e214 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004e218 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0004e21c ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e220 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e23c else S.pc = 0x4e224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e20c] = 6

EsoDoom.AotBlocks[0x4e21c] = function(S)
        -- 0x0004e21c ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e220 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e23c else S.pc = 0x4e224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e21c] = 2

EsoDoom.AotBlocks[0x4e224] = function(S)
        -- 0x0004e224 ADDI
        S.R13 = BitAnd((S.R14 + (-65)), 0xFFFFFFFF)
        -- 0x0004e228 ADDI
        S.R9 = BitAnd((S.R14 + (-55)), 0xFFFFFFFF)
        -- 0x0004e22c BGEU
        if S.R25 >= S.R13 then S.pc = 0x4e23c else S.pc = 0x4e230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e224] = 3

EsoDoom.AotBlocks[0x4e230] = function(S)
        -- 0x0004e230 ADDI
        S.R13 = BitAnd((S.R14 + (-97)), 0xFFFFFFFF)
        -- 0x0004e234 BLTU
        if S.R25 < S.R13 then S.pc = 0x4e280 else S.pc = 0x4e238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e230] = 2

EsoDoom.AotBlocks[0x4e238] = function(S)
        -- 0x0004e238 ADDI
        S.R9 = BitAnd((S.R14 + (-87)), 0xFFFFFFFF)
        -- 0x0004e23c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e280 else S.pc = 0x4e240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e238] = 2

EsoDoom.AotBlocks[0x4e23c] = function(S)
        -- 0x0004e23c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e280 else S.pc = 0x4e240 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e23c] = 1

EsoDoom.AotBlocks[0x4e240] = function(S)
        -- 0x0004e240 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004e244 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e264 else S.pc = 0x4e248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e240] = 2

EsoDoom.AotBlocks[0x4e248] = function(S)
        -- 0x0004e248 BLTU
        if S.R23 < S.R10 then S.pc = 0x4e264 else S.pc = 0x4e24c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e248] = 1

EsoDoom.AotBlocks[0x4e24c] = function(S)
        -- 0x0004e24c BNE
        if S.R10 ~= S.R23 then S.pc = 0x4e26c else S.pc = 0x4e250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e24c] = 1

EsoDoom.AotBlocks[0x4e250] = function(S)
        -- 0x0004e250 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e254 BGE
        do local a = S.R18; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e26c else S.pc = 0x4e258 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e250] = 2

EsoDoom.AotBlocks[0x4e258] = function(S)
        -- 0x0004e258 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e25c LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e260 JAL
        S.pc = 0x4e21c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e258] = 3

EsoDoom.AotBlocks[0x4e264] = function(S)
        -- 0x0004e264 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e268 JAL
        S.pc = 0x4e258
        return
end
EsoDoom.AotBlockInsnCounts[0x4e264] = 2

EsoDoom.AotBlocks[0x4e26c] = function(S)
        -- 0x0004e26c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e270 JAL
        S.R1 = 0x4e274
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e26c] = 2

EsoDoom.AotBlocks[0x4e274] = function(S)
        -- 0x0004e274 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0004e278 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e27c JAL
        S.pc = 0x4e258
        return
end
EsoDoom.AotBlockInsnCounts[0x4e274] = 3

EsoDoom.AotBlocks[0x4e280] = function(S)
        -- 0x0004e280 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e284 BEQ
        if S.R15 == S.R14 then S.pc = 0x4e2d8 else S.pc = 0x4e288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e280] = 2

EsoDoom.AotBlocks[0x4e288] = function(S)
        -- 0x0004e288 BEQ
        if S.R26 == S.R0 then S.pc = 0x4e290 else S.pc = 0x4e28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e288] = 1

EsoDoom.AotBlocks[0x4e28c] = function(S)
        -- 0x0004e28c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0004e290 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e29c else S.pc = 0x4e294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e28c] = 2

EsoDoom.AotBlocks[0x4e290] = function(S)
        -- 0x0004e290 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e29c else S.pc = 0x4e294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e290] = 1

EsoDoom.AotBlocks[0x4e294] = function(S)
        -- 0x0004e294 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e368 else S.pc = 0x4e298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e294] = 1

EsoDoom.AotBlocks[0x4e298] = function(S)
        -- 0x0004e298 SW
        S.mem[(S.R21 + (0))] = S.R19
        -- 0x0004e29c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004e2a0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004e2a4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004e2a8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004e2ac LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004e2b0 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004e2b4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004e2b8 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004e2bc LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004e2c0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004e2c4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004e2c8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004e2cc LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004e2d0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004e2d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e298] = 16

EsoDoom.AotBlocks[0x4e29c] = function(S)
        -- 0x0004e29c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004e2a0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004e2a4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004e2a8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004e2ac LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004e2b0 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004e2b4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004e2b8 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004e2bc LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004e2c0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004e2c4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004e2c8 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004e2cc LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004e2d0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004e2d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e29c] = 15

EsoDoom.AotBlocks[0x4e2d8] = function(S)
        -- 0x0004e2d8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004e2dc ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e2e0 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e2e4 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0004e2e8 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e29c else S.pc = 0x4e2ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2d8] = 5

EsoDoom.AotBlocks[0x4e2ec] = function(S)
        -- 0x0004e2ec ADDI
        S.R19 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0004e2f0 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e2f4 JAL
        S.pc = 0x4e298
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2ec] = 3

EsoDoom.AotBlocks[0x4e2f8] = function(S)
        -- 0x0004e2f8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e2fc ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e300 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e330 else S.pc = 0x4e304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2f8] = 3

EsoDoom.AotBlocks[0x4e304] = function(S)
        -- 0x0004e304 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e308 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e414 else S.pc = 0x4e30c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e304] = 2

EsoDoom.AotBlocks[0x4e30c] = function(S)
        -- 0x0004e30c BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e43c else S.pc = 0x4e310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e30c] = 1

EsoDoom.AotBlocks[0x4e310] = function(S)
        -- 0x0004e310 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e314 LUI
        S.R23 = 0xcccd000
        -- 0x0004e318 ADDI
        S.R23 = BitAnd((S.R23 + (-820)), 0xFFFFFFFF)
        -- 0x0004e31c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e320 ADDI
        S.R18 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e324 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e328 LUI
        S.R27 = 0x80000000
        -- 0x0004e32c JAL
        S.pc = 0x4e20c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e310] = 8

EsoDoom.AotBlocks[0x4e330] = function(S)
        -- 0x0004e330 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e334 LUI
        S.R10 = 0x80000000
        -- 0x0004e338 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e33c JAL
        S.R1 = 0x4e340
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e330] = 4

EsoDoom.AotBlocks[0x4e340] = function(S)
        -- 0x0004e340 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e344 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e348 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e34c LUI
        S.R10 = 0x80000000
        -- 0x0004e350 JAL
        S.R1 = 0x4e354
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e340] = 5

EsoDoom.AotBlocks[0x4e34c] = function(S)
        -- 0x0004e34c LUI
        S.R10 = 0x80000000
        -- 0x0004e350 JAL
        S.R1 = 0x4e354
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e34c] = 2

EsoDoom.AotBlocks[0x4e354] = function(S)
        -- 0x0004e354 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e358 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e35c ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e360 LUI
        S.R27 = 0x80000000
        -- 0x0004e364 JAL
        S.pc = 0x4e20c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e354] = 5

EsoDoom.AotBlocks[0x4e368] = function(S)
        -- 0x0004e368 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e36c JAL
        S.pc = 0x4e2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4e368] = 2

EsoDoom.AotBlocks[0x4e370] = function(S)
        -- 0x0004e370 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e374 BNE
        if S.R14 ~= S.R15 then S.pc = 0x4e1a0 else S.pc = 0x4e378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e370] = 2

EsoDoom.AotBlocks[0x4e378] = function(S)
        -- 0x0004e378 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e37c ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e380 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e384 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4e404 else S.pc = 0x4e388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e378] = 4

EsoDoom.AotBlocks[0x4e388] = function(S)
        -- 0x0004e388 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e38c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e390 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e394 ADDI
        S.R8 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004e398 LUI
        S.R9 = 0x80000000
        -- 0x0004e39c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e3a0 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e3a4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e3a8 JAL
        S.R1 = 0x4e3ac
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e388] = 9

EsoDoom.AotBlocks[0x4e398] = function(S)
        -- 0x0004e398 LUI
        S.R9 = 0x80000000
        -- 0x0004e39c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e3a0 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e3a4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e3a8 JAL
        S.R1 = 0x4e3ac
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e398] = 5

EsoDoom.AotBlocks[0x4e3ac] = function(S)
        -- 0x0004e3ac ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e3b0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e3b4 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e3b8 JAL
        S.R1 = 0x4e3bc
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3ac] = 4

EsoDoom.AotBlocks[0x4e3bc] = function(S)
        -- 0x0004e3bc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e3c0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e3c4 JAL
        S.pc = 0x4e1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3bc] = 3

EsoDoom.AotBlocks[0x4e3c8] = function(S)
        -- 0x0004e3c8 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e3cc LUI
        S.R23 = 0xcccd000
        -- 0x0004e3d0 ADDI
        S.R23 = BitAnd((S.R23 + (-820)), 0xFFFFFFFF)
        -- 0x0004e3d4 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3d8 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e3dc JAL
        S.pc = 0x4e1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3c8] = 6

EsoDoom.AotBlocks[0x4e3e0] = function(S)
        -- 0x0004e3e0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e3e4 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e3e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e3ec BNE
        if S.R15 ~= S.R13 then S.pc = 0x4e404 else S.pc = 0x4e3f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3e0] = 4

EsoDoom.AotBlocks[0x4e3f0] = function(S)
        -- 0x0004e3f0 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e3f4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e3f8 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3fc ADDI
        S.R8 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x0004e400 JAL
        S.pc = 0x4e398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3f0] = 5

EsoDoom.AotBlocks[0x4e404] = function(S)
        -- 0x0004e404 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e468 else S.pc = 0x4e408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e404] = 1

EsoDoom.AotBlocks[0x4e408] = function(S)
        -- 0x0004e408 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e40c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e410 JAL
        S.pc = 0x4e398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e408] = 3

EsoDoom.AotBlocks[0x4e414] = function(S)
        -- 0x0004e414 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e418 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e41c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e420 BEQ
        if S.R15 == S.R13 then S.pc = 0x4e454 else S.pc = 0x4e424 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e414] = 4

EsoDoom.AotBlocks[0x4e424] = function(S)
        -- 0x0004e424 BEQ
        if S.R22 == S.R0 then S.pc = 0x4e474 else S.pc = 0x4e428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e424] = 1

EsoDoom.AotBlocks[0x4e428] = function(S)
        -- 0x0004e428 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e42c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e430 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e434 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e438 JAL
        S.pc = 0x4e34c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e428] = 5

EsoDoom.AotBlocks[0x4e430] = function(S)
        -- 0x0004e430 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e434 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e438 JAL
        S.pc = 0x4e34c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e430] = 3

EsoDoom.AotBlocks[0x4e43c] = function(S)
        -- 0x0004e43c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e440 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e444 LUI
        S.R23 = 0x8000000
        -- 0x0004e448 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e44c LUI
        S.R27 = 0x80000000
        -- 0x0004e450 JAL
        S.pc = 0x4e20c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e43c] = 6

EsoDoom.AotBlocks[0x4e454] = function(S)
        -- 0x0004e454 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e458 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e45c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e460 ADDI
        S.R8 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004e464 JAL
        S.pc = 0x4e430
        return
end
EsoDoom.AotBlockInsnCounts[0x4e454] = 5

EsoDoom.AotBlocks[0x4e468] = function(S)
        -- 0x0004e468 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e46c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e470 JAL
        S.pc = 0x4e398
        return
end
EsoDoom.AotBlockInsnCounts[0x4e468] = 3

EsoDoom.AotBlocks[0x4e474] = function(S)
        -- 0x0004e474 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e478 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e47c JAL
        S.pc = 0x4e430
        return
end
EsoDoom.AotBlockInsnCounts[0x4e474] = 3

EsoDoom.AotBlocks[0x4e480] = function(S)
        -- 0x0004e480 SLTIU
        S.R14 = (S.R13 < 0x25) and 1 or 0
        -- 0x0004e484 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e494 else S.pc = 0x4e488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e480] = 2

EsoDoom.AotBlocks[0x4e488] = function(S)
        -- 0x0004e488 ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e48c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e494 else S.pc = 0x4e490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e488] = 2

EsoDoom.AotBlocks[0x4e490] = function(S)
        -- 0x0004e490 JAL
        S.pc = 0x4e110
        return
end
EsoDoom.AotBlockInsnCounts[0x4e490] = 1

EsoDoom.AotBlocks[0x4e494] = function(S)
        -- 0x0004e494 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e498 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e49c JAL
        S.R1 = 0x4e4a0
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e494] = 3

EsoDoom.AotBlocks[0x4e4a0] = function(S)
        -- 0x0004e4a0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e4a4 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004e4a8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e4ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e4b0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e4b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4a0] = 6

EsoDoom.AotBlocks[0x4e4b8] = function(S)
        -- 0x0004e4b8 SLTIU
        S.R15 = (S.R12 < 0x25) and 1 or 0
        -- 0x0004e4bc BEQ
        if S.R15 == S.R0 then S.pc = 0x4e4e0 else S.pc = 0x4e4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4b8] = 2

EsoDoom.AotBlocks[0x4e4c0] = function(S)
        -- 0x0004e4c0 ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0004e4c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e4e0 else S.pc = 0x4e4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4c0] = 2

EsoDoom.AotBlocks[0x4e4c8] = function(S)
        -- 0x0004e4c8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e4cc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004e4d0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e4d4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e4d8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004e4dc JAL
        S.pc = 0x4e110
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4c8] = 6

EsoDoom.AotBlocks[0x4e4e0] = function(S)
        -- 0x0004e4e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e4e4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e4e8 JAL
        S.R1 = 0x4e4ec
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4e0] = 3

EsoDoom.AotBlocks[0x4e4ec] = function(S)
        -- 0x0004e4ec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e4f0 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004e4f4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e4f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e4fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4ec] = 6

EsoDoom.AotBlocks[0x4e504] = function(S)
        -- 0x0004e504 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4e50c else S.pc = 0x4e508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e504] = 1

EsoDoom.AotBlocks[0x4e508] = function(S)
        -- 0x0004e508 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e508] = 1

EsoDoom.AotBlocks[0x4e50c] = function(S)
        -- 0x0004e50c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e510 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e514 JAL
        S.R1 = 0x4e518
        S.pc = 0x545b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e50c] = 3

EsoDoom.AotBlocks[0x4e518] = function(S)
        -- 0x0004e518 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e51c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e520 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e524 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e528 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e52c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e518] = 6

EsoDoom.AotBlocks[0x4e530] = function(S)
        -- 0x0004e530 ADDI
        S.R2 = BitAnd((S.R2 + (-416)), 0xFFFFFFFF)
        -- 0x0004e534 SW
        S.mem[(S.R2 + (412))] = S.R1
        -- 0x0004e538 SW
        S.mem[(S.R2 + (400))] = S.R18
        -- 0x0004e53c SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x0004e540 SW
        S.mem[(S.R2 + (364))] = S.R27
        -- 0x0004e544 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e548 ADDI
        S.R27 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e54c SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x0004e550 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e554 JAL
        S.R1 = 0x4e558
        S.pc = 0x542a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e530] = 10

EsoDoom.AotBlocks[0x4e558] = function(S)
        -- 0x0004e558 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004e55c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004e560 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0004e564 JAL
        S.R1 = 0x4e568
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e558] = 4

EsoDoom.AotBlocks[0x4e568] = function(S)
        -- 0x0004e568 SW
        S.mem[(S.R2 + (48))] = S.R10
        -- 0x0004e56c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e570 ADDI
        S.R10 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004e574 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e578 JAL
        S.R1 = 0x4e57c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e568] = 5

EsoDoom.AotBlocks[0x4e57c] = function(S)
        -- 0x0004e57c BEQ
        if S.R18 == S.R0 then S.pc = 0x4e58c else S.pc = 0x4e580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e57c] = 1

EsoDoom.AotBlocks[0x4e580] = function(S)
        -- 0x0004e580 LW
        S.R15 = S.mem[(S.R18 + (52))] or 0
        -- 0x0004e584 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e58c else S.pc = 0x4e588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e580] = 2

EsoDoom.AotBlocks[0x4e588] = function(S)
        -- 0x0004e588 JAL
        S.pc = 0x503b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e588] = 1

EsoDoom.AotBlocks[0x4e58c] = function(S)
        -- 0x0004e58c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004e590 LH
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
        -- 0x0004e594 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004e598 BEQ
        if S.R13 == S.R0 then S.pc = 0x4e96c else S.pc = 0x4e59c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e58c] = 4

EsoDoom.AotBlocks[0x4e59c] = function(S)
        -- 0x0004e59c SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004e5a0 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e5a8 else S.pc = 0x4e5a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e59c] = 2

EsoDoom.AotBlocks[0x4e5a4] = function(S)
        -- 0x0004e5a4 JAL
        S.pc = 0x4fba8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5a4] = 1

EsoDoom.AotBlocks[0x4e5a8] = function(S)
        -- 0x0004e5a8 LUI
        S.R13 = 0xffffe000
        -- 0x0004e5ac ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e5b0 LUI
        S.R12 = 0x2000
        -- 0x0004e5b4 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0004e5b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0004e5bc SW
        S.mem[(S.R22 + (100))] = S.R14
        -- 0x0004e5c0 SH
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
        -- 0x0004e5c4 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e5c8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e5d0 else S.pc = 0x4e5cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5a8] = 9

EsoDoom.AotBlocks[0x4e5c4] = function(S)
        -- 0x0004e5c4 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e5c8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e5d0 else S.pc = 0x4e5cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5c4] = 2

EsoDoom.AotBlocks[0x4e5cc] = function(S)
        -- 0x0004e5cc JAL
        S.pc = 0x51690
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5cc] = 1

EsoDoom.AotBlocks[0x4e5d0] = function(S)
        -- 0x0004e5d0 LH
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
        -- 0x0004e5d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e5d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e854 else S.pc = 0x4e5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5d0] = 3

EsoDoom.AotBlocks[0x4e5d4] = function(S)
        -- 0x0004e5d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e5d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e854 else S.pc = 0x4e5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5d4] = 2

EsoDoom.AotBlocks[0x4e5dc] = function(S)
        -- 0x0004e5dc LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x0004e5e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e854 else S.pc = 0x4e5e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5dc] = 2

EsoDoom.AotBlocks[0x4e5e4] = function(S)
        -- 0x0004e5e4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0004e5e8 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e5ec BEQ
        if S.R14 == S.R13 then S.pc = 0x4e878 else S.pc = 0x4e5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5e4] = 3

EsoDoom.AotBlocks[0x4e5f0] = function(S)
        -- 0x0004e5f0 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x0004e5f4 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x0004e5f8 SW
        S.mem[(S.R2 + (408))] = S.R8
        -- 0x0004e5fc SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x0004e600 SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0004e604 SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x0004e608 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x0004e60c SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0004e610 SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x0004e614 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x0004e618 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x0004e61c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e620 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x0004e624 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x0004e628 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x0004e62c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004e630 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x0004e634 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x0004e638 SW
        S.mem[(S.R2 + (56))] = S.R0
        -- 0x0004e63c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x0004e640 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x0004e644 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004e648 AUIPC
        S.R19 = 0x491648
        -- 0x0004e64c ADDI
        S.R19 = BitAnd((S.R19 + (-1128)), 0xFFFFFFFF)
        -- 0x0004e650 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0004e654 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e658 SW
        S.mem[(S.R2 + (8))] = S.R22
        -- 0x0004e65c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e660 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x0004e664 JAL
        S.R1 = 0x4e668
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5f0] = 30

EsoDoom.AotBlocks[0x4e65c] = function(S)
        -- 0x0004e65c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e660 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x0004e664 JAL
        S.R1 = 0x4e668
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x4e65c] = 3

EsoDoom.AotBlocks[0x4e668] = function(S)
        -- 0x0004e668 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e66c ADDI
        S.R14 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004e670 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004e674 ADDI
        S.R11 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x0004e678 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e67c JALR
        do local t = S.R9 + (0); S.R1 = 0x4e680; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e668] = 6

EsoDoom.AotBlocks[0x4e74c] = function(S)
        -- 0x0004e74c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004e750 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004e754 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e758 BEQ
        if S.R22 == S.R0 then S.pc = 0x4ed98 else S.pc = 0x4e75c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e74c] = 4

EsoDoom.AotBlocks[0x4e75c] = function(S)
        -- 0x0004e75c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e760 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e7cc else S.pc = 0x4e764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e75c] = 2

EsoDoom.AotBlocks[0x4e764] = function(S)
        -- 0x0004e764 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e768 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e76c ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x0004e770 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004e774 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e778 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e77c SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0004e780 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004e784 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e788 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e78c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e790 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e794 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ea2c else S.pc = 0x4e798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e764] = 13

EsoDoom.AotBlocks[0x4e76c] = function(S)
        -- 0x0004e76c ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x0004e770 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004e774 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e778 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e77c SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0004e780 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004e784 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e788 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e78c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e790 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e794 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ea2c else S.pc = 0x4e798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e76c] = 11

EsoDoom.AotBlocks[0x4e798] = function(S)
        -- 0x0004e798 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e7cc else S.pc = 0x4e79c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e798] = 1

EsoDoom.AotBlocks[0x4e79c] = function(S)
        -- 0x0004e79c LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e7a0 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0004e7a4 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004e7a8 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e7ac ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004e7b0 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e7b4 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004e7b8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e7bc SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e7c0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e7c4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e7c8 BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f764 else S.pc = 0x4e7cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e79c] = 12

EsoDoom.AotBlocks[0x4e7a0] = function(S)
        -- 0x0004e7a0 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0004e7a4 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004e7a8 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e7ac ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004e7b0 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e7b4 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004e7b8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e7bc SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e7c0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e7c4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e7c8 BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f764 else S.pc = 0x4e7cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7a0] = 11

EsoDoom.AotBlocks[0x4e7cc] = function(S)
        -- 0x0004e7cc ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0004e7d0 BEQ
        if S.R22 == S.R14 then S.pc = 0x4f478 else S.pc = 0x4e7d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7cc] = 2

EsoDoom.AotBlocks[0x4e7d4] = function(S)
        -- 0x0004e7d4 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x0004e7d8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4edb0 else S.pc = 0x4e7dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7d4] = 2

EsoDoom.AotBlocks[0x4e7dc] = function(S)
        -- 0x0004e7dc ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x100)
        -- 0x0004e7e0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4eed0 else S.pc = 0x4e7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7dc] = 2

EsoDoom.AotBlocks[0x4e7e4] = function(S)
        -- 0x0004e7e4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e7e8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004e7ec SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e7f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004e7f4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004e7f8 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x0004e7fc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e800 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004e804 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eb2c else S.pc = 0x4e808 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7e4] = 9

EsoDoom.AotBlocks[0x4e808] = function(S)
        -- 0x0004e808 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e80c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0004e810 BEQ
        if S.R6 == S.R0 then S.pc = 0x4e81c else S.pc = 0x4e814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e808] = 3

EsoDoom.AotBlocks[0x4e80c] = function(S)
        -- 0x0004e80c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0004e810 BEQ
        if S.R6 == S.R0 then S.pc = 0x4e81c else S.pc = 0x4e814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e80c] = 2

EsoDoom.AotBlocks[0x4e814] = function(S)
        -- 0x0004e814 SUB
        S.R9 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004e818 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eb64 else S.pc = 0x4e81c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e814] = 2

EsoDoom.AotBlocks[0x4e81c] = function(S)
        -- 0x0004e81c BGE
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e824 else S.pc = 0x4e820 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e81c] = 1

EsoDoom.AotBlocks[0x4e820] = function(S)
        -- 0x0004e820 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004e824 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e828 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0004e82c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004e830 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4f5ac else S.pc = 0x4e834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e820] = 5

EsoDoom.AotBlocks[0x4e824] = function(S)
        -- 0x0004e824 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e828 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0004e82c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004e830 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4f5ac else S.pc = 0x4e834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e824] = 4

EsoDoom.AotBlocks[0x4e834] = function(S)
        -- 0x0004e834 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004e838 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e83c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e84c else S.pc = 0x4e840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e834] = 3

EsoDoom.AotBlocks[0x4e840] = function(S)
        -- 0x0004e840 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004e844 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e848 JAL
        S.R1 = 0x4e84c
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e840] = 3

EsoDoom.AotBlocks[0x4e84c] = function(S)
        -- 0x0004e84c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004e850 JAL
        S.pc = 0x4e65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e84c] = 2

EsoDoom.AotBlocks[0x4e854] = function(S)
        -- 0x0004e854 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e858 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e85c JAL
        S.R1 = 0x4e860
        S.pc = 0x53654
        return
end
EsoDoom.AotBlockInsnCounts[0x4e854] = 3

EsoDoom.AotBlocks[0x4e860] = function(S)
        -- 0x0004e860 BEQ
        if S.R10 == S.R0 then S.pc = 0x4e868 else S.pc = 0x4e864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e860] = 1

EsoDoom.AotBlocks[0x4e864] = function(S)
        -- 0x0004e864 JAL
        S.pc = 0x516c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e864] = 1

EsoDoom.AotBlocks[0x4e868] = function(S)
        -- 0x0004e868 LH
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
        -- 0x0004e86c ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e870 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0004e874 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4e5f0 else S.pc = 0x4e878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e868] = 4

EsoDoom.AotBlocks[0x4e878] = function(S)
        -- 0x0004e878 LH
        do local a = S.R22 + (14); local m = a % 4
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
        -- 0x0004e87c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e5f0 else S.pc = 0x4e880 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e878] = 2

EsoDoom.AotBlocks[0x4e880] = function(S)
        -- 0x0004e880 LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004e884 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004e888 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4e898 else S.pc = 0x4e88c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e880] = 3

EsoDoom.AotBlocks[0x4e88c] = function(S)
        -- 0x0004e88c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004e890 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e898 else S.pc = 0x4e894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e88c] = 2

EsoDoom.AotBlocks[0x4e894] = function(S)
        -- 0x0004e894 JAL
        S.pc = 0x50994
        return
end
EsoDoom.AotBlockInsnCounts[0x4e894] = 1

EsoDoom.AotBlocks[0x4e898] = function(S)
        -- 0x0004e898 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004e89c ADDI
        S.R12 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e8a0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e8a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e8a8 JAL
        S.R1 = 0x4e8ac
        S.pc = 0x517cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e898] = 5

EsoDoom.AotBlocks[0x4e8ac] = function(S)
        -- 0x0004e8ac LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004e8b0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004e8b4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e8b8 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004e8bc LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004e8c0 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004e8c4 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004e8c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8ac] = 8

EsoDoom.AotBlocks[0x4e96c] = function(S)
        -- 0x0004e96c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004e970 BEQ
        if S.R13 == S.R0 then S.pc = 0x4ec40 else S.pc = 0x4e974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e96c] = 2

EsoDoom.AotBlocks[0x4e974] = function(S)
        -- 0x0004e974 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004e978 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e5a8 else S.pc = 0x4e97c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e974] = 2

EsoDoom.AotBlocks[0x4e97c] = function(S)
        -- 0x0004e97c SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e980 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e5d4 else S.pc = 0x4e984 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e97c] = 2

EsoDoom.AotBlocks[0x4e984] = function(S)
        -- 0x0004e984 LHU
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
        -- 0x0004e988 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004e98c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e994 else S.pc = 0x4e990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e984] = 3

EsoDoom.AotBlocks[0x4e990] = function(S)
        -- 0x0004e990 JAL
        S.pc = 0x51378
        return
end
EsoDoom.AotBlockInsnCounts[0x4e990] = 1

EsoDoom.AotBlocks[0x4e994] = function(S)
        -- 0x0004e994 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x0004e998 JAL
        S.R1 = 0x4e99c
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e994] = 2

EsoDoom.AotBlocks[0x4e99c] = function(S)
        -- 0x0004e99c JAL
        S.pc = 0x51378
        return
end
EsoDoom.AotBlockInsnCounts[0x4e99c] = 1

EsoDoom.AotBlocks[0x4ea2c] = function(S)
        -- 0x0004ea2c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ea30 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ea34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ea38 SW
        S.mem[(S.R2 + (92))] = S.R13
        -- 0x0004ea3c SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x0004ea40 SW
        S.mem[(S.R2 + (84))] = S.R16
        -- 0x0004ea44 SW
        S.mem[(S.R2 + (72))] = S.R6
        -- 0x0004ea48 SW
        S.mem[(S.R2 + (68))] = S.R14
        -- 0x0004ea4c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004ea50 JAL
        S.R1 = 0x4ea54
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea2c] = 10

EsoDoom.AotBlocks[0x4ea54] = function(S)
        -- 0x0004ea54 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4ea58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea54] = 1

EsoDoom.AotBlocks[0x4ea58] = function(S)
        -- 0x0004ea58 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ea5c LW
        S.R13 = S.mem[(S.R2 + (92))] or 0
        -- 0x0004ea60 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004ea64 LW
        S.R16 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004ea68 LW
        S.R6 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004ea6c LW
        S.R14 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004ea70 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ea74 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ea78 JAL
        S.pc = 0x4e798
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea58] = 9

EsoDoom.AotBlocks[0x4ea7c] = function(S)
        -- 0x0004ea7c LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004ea80 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fa1c else S.pc = 0x4ea84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea7c] = 2

EsoDoom.AotBlocks[0x4ea84] = function(S)
        -- 0x0004ea84 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ea88 AUIPC
        S.R13 = 0x67a88
        -- 0x0004ea8c ADDI
        S.R13 = BitAnd((S.R13 + (1984)), 0xFFFFFFFF)
        -- 0x0004ea90 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004ea94 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004ea98 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ea9c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004eaa0 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x0004eaa4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eaa8 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004eaac ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eab0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004eab4 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eabc else S.pc = 0x4eab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea84] = 13

EsoDoom.AotBlocks[0x4eab8] = function(S)
        -- 0x0004eab8 JAL
        S.pc = 0x50fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x4eab8] = 1

EsoDoom.AotBlocks[0x4eabc] = function(S)
        -- 0x0004eabc LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004eac0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004eac4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4eacc else S.pc = 0x4eac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eabc] = 3

EsoDoom.AotBlocks[0x4eac8] = function(S)
        -- 0x0004eac8 JAL
        S.pc = 0x507d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4eac8] = 1

EsoDoom.AotBlocks[0x4eacc] = function(S)
        -- 0x0004eacc LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ead0 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004ead4 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004ead8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004eadc ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004eae0 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004eae4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004eae8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eaec SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004eaf0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eaf4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004eaf8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eb00 else S.pc = 0x4eafc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eacc] = 12

EsoDoom.AotBlocks[0x4eafc] = function(S)
        -- 0x0004eafc JAL
        S.pc = 0x50810
        return
end
EsoDoom.AotBlockInsnCounts[0x4eafc] = 1

EsoDoom.AotBlocks[0x4eb00] = function(S)
        -- 0x0004eb00 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eb08 else S.pc = 0x4eb04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb00] = 1

EsoDoom.AotBlocks[0x4eb04] = function(S)
        -- 0x0004eb04 JAL
        S.pc = 0x5123c
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb04] = 1

EsoDoom.AotBlocks[0x4eb08] = function(S)
        -- 0x0004eb08 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004eb0c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004eb10 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004eb14 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004eb18 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004eb1c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eb20 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004eb24 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eb28 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e808 else S.pc = 0x4eb2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb08] = 9

EsoDoom.AotBlocks[0x4eb2c] = function(S)
        -- 0x0004eb2c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004eb30 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004eb34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004eb38 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004eb3c SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004eb40 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004eb44 JAL
        S.R1 = 0x4eb48
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb2c] = 7

EsoDoom.AotBlocks[0x4eb48] = function(S)
        -- 0x0004eb48 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4eb4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb48] = 1

EsoDoom.AotBlocks[0x4eb4c] = function(S)
        -- 0x0004eb4c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004eb50 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004eb54 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004eb58 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004eb5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004eb60 JAL
        S.pc = 0x4e80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb4c] = 6

EsoDoom.AotBlocks[0x4eb64] = function(S)
        -- 0x0004eb64 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004eb68 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eb6c AUIPC
        S.R30 = 0x47cb6c
        -- 0x0004eb70 ADDI
        S.R30 = BitAnd((S.R30 + (-876)), 0xFFFFFFFF)
        -- 0x0004eb74 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ebf4 else S.pc = 0x4eb78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb64] = 5

EsoDoom.AotBlocks[0x4eb78] = function(S)
        -- 0x0004eb78 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004eb7c ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eb80 ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004eb84 ADDI
        S.R8 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004eb88 AUIPC
        S.R22 = 0x47cb88
        -- 0x0004eb8c ADDI
        S.R22 = BitAnd((S.R22 + (-904)), 0xFFFFFFFF)
        -- 0x0004eb90 JAL
        S.pc = 0x4eb9c
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb78] = 7

EsoDoom.AotBlocks[0x4eb94] = function(S)
        -- 0x0004eb94 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x0004eb98 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ebe4 else S.pc = 0x4eb9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb94] = 2

EsoDoom.AotBlocks[0x4eb9c] = function(S)
        -- 0x0004eb9c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004eba0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004eba4 SW
        S.mem[(S.R14 + (0))] = S.R22
        -- 0x0004eba8 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004ebac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ebb0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ebb4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004ebb8 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eb94 else S.pc = 0x4ebbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb9c] = 8

EsoDoom.AotBlocks[0x4ebbc] = function(S)
        -- 0x0004ebbc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ebc0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ebc4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ebc8 JAL
        S.R1 = 0x4ebcc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebbc] = 4

EsoDoom.AotBlocks[0x4ebcc] = function(S)
        -- 0x0004ebcc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4ebd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebcc] = 1

EsoDoom.AotBlocks[0x4ebd0] = function(S)
        -- 0x0004ebd0 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x0004ebd4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ebd8 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ebdc ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ebe0 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eb9c else S.pc = 0x4ebe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebd0] = 5

EsoDoom.AotBlocks[0x4ebe4] = function(S)
        -- 0x0004ebe4 ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ebe8 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ebec ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ebf0 ADDI
        S.R30 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004ebf4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ebf8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ebfc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ec00 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ec04 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004ec08 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ec0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ec10 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e81c else S.pc = 0x4ec14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebe4] = 12

EsoDoom.AotBlocks[0x4ebf4] = function(S)
        -- 0x0004ebf4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ebf8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ebfc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ec00 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ec04 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004ec08 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ec0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ec10 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e81c else S.pc = 0x4ec14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebf4] = 8

EsoDoom.AotBlocks[0x4ec14] = function(S)
        -- 0x0004ec14 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ec18 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ec1c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ec20 SW
        S.mem[(S.R2 + (36))] = S.R28
        -- 0x0004ec24 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ec28 JAL
        S.R1 = 0x4ec2c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec14] = 6

EsoDoom.AotBlocks[0x4ec2c] = function(S)
        -- 0x0004ec2c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4ec30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec2c] = 1

EsoDoom.AotBlocks[0x4ec30] = function(S)
        -- 0x0004ec30 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ec34 LW
        S.R28 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004ec38 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ec3c JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec30] = 4

EsoDoom.AotBlocks[0x4ec40] = function(S)
        -- 0x0004ec40 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x0004ec44 JAL
        S.R1 = 0x4ec48
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec40] = 2

EsoDoom.AotBlocks[0x4ec48] = function(S)
        -- 0x0004ec48 LH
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
        -- 0x0004ec4c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004ec50 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004ec54 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e5c4 else S.pc = 0x4ec58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec48] = 4

EsoDoom.AotBlocks[0x4ec58] = function(S)
        -- 0x0004ec58 JAL
        S.pc = 0x4e5a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec58] = 1

EsoDoom.AotBlocks[0x4ecf4] = function(S)
        -- 0x0004ecf4 BNE
        if S.R16 ~= S.R0 then S.pc = 0x4ecfc else S.pc = 0x4ecf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecf4] = 1

EsoDoom.AotBlocks[0x4ecf8] = function(S)
        -- 0x0004ecf8 JAL
        S.pc = 0x51798
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecf8] = 1

EsoDoom.AotBlocks[0x4ecfc] = function(S)
        -- 0x0004ecfc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ed00 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ed04 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004ed08 ADDI
        S.R28 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004ed0c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ed10 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ed14 BEQ
        if S.R22 == S.R0 then S.pc = 0x4f63c else S.pc = 0x4ed18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecfc] = 7

EsoDoom.AotBlocks[0x4ed18] = function(S)
        -- 0x0004ed18 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004ed1c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004ed20 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ed24 BEQ
        if S.R30 == S.R0 then S.pc = 0x4e7a0 else S.pc = 0x4ed28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed18] = 4

EsoDoom.AotBlocks[0x4ed28] = function(S)
        -- 0x0004ed28 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004ed2c JAL
        S.pc = 0x4e76c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed28] = 2

EsoDoom.AotBlocks[0x4ed64] = function(S)
        -- 0x0004ed64 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004ed68 SB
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
        -- 0x0004ed6c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0004ed70 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004ed74 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ed78 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004ed7c SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004ed80 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004ed84 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004ed88 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ed8c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ed90 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ed94 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e75c else S.pc = 0x4ed98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed64] = 13

EsoDoom.AotBlocks[0x4ed98] = function(S)
        -- 0x0004ed98 SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004ed9c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f92c else S.pc = 0x4eda0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed98] = 2

EsoDoom.AotBlocks[0x4eda0] = function(S)
        -- 0x0004eda0 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004eda4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4e764 else S.pc = 0x4eda8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eda0] = 2

EsoDoom.AotBlocks[0x4eda8] = function(S)
        -- 0x0004eda8 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x0004edac BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e7dc else S.pc = 0x4edb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eda8] = 2

EsoDoom.AotBlocks[0x4edb0] = function(S)
        -- 0x0004edb0 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004edb4 AUIPC
        S.R22 = 0x47cdb4
        -- 0x0004edb8 ADDI
        S.R22 = BitAnd((S.R22 + (-1476)), 0xFFFFFFFF)
        -- 0x0004edbc BGE
        do local a = S.R20; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ee60 else S.pc = 0x4edc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edb0] = 4

EsoDoom.AotBlocks[0x4edc0] = function(S)
        -- 0x0004edc0 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004edc4 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004edc8 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004edcc SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004edd0 ADDI
        S.R25 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004edd4 SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x0004edd8 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x0004eddc AUIPC
        S.R9 = 0x47cddc
        -- 0x0004ede0 ADDI
        S.R9 = BitAnd((S.R9 + (-1516)), 0xFFFFFFFF)
        -- 0x0004ede4 ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ede8 JAL
        S.pc = 0x4edf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4edc0] = 11

EsoDoom.AotBlocks[0x4edec] = function(S)
        -- 0x0004edec ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004edf0 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ee40 else S.pc = 0x4edf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edec] = 2

EsoDoom.AotBlocks[0x4edf4] = function(S)
        -- 0x0004edf4 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004edf8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004edfc SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004ee00 SW
        S.mem[(S.R15 + (4))] = S.R20
        -- 0x0004ee04 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ee08 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ee0c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004ee10 BGE
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4edec else S.pc = 0x4ee14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edf4] = 8

EsoDoom.AotBlocks[0x4ee14] = function(S)
        -- 0x0004ee14 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ee18 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ee1c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ee20 JAL
        S.R1 = 0x4ee24
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee14] = 4

EsoDoom.AotBlocks[0x4ee24] = function(S)
        -- 0x0004ee24 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4ee28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee24] = 1

EsoDoom.AotBlocks[0x4ee28] = function(S)
        -- 0x0004ee28 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004ee2c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ee30 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ee34 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ee38 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ee3c BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4edf4 else S.pc = 0x4ee40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee28] = 6

EsoDoom.AotBlocks[0x4ee40] = function(S)
        -- 0x0004ee40 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ee44 LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004ee48 LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004ee4c ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004ee50 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ee54 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ee58 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ee5c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ee60 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ee64 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004ee68 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004ee6c SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ee70 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ee74 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ee78 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ee7c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ee80 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e7dc else S.pc = 0x4ee84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee40] = 17

EsoDoom.AotBlocks[0x4ee60] = function(S)
        -- 0x0004ee60 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ee64 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004ee68 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004ee6c SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ee70 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ee74 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ee78 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ee7c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ee80 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e7dc else S.pc = 0x4ee84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee60] = 9

EsoDoom.AotBlocks[0x4ee84] = function(S)
        -- 0x0004ee84 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ee88 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ee8c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ee90 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004ee94 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004ee98 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004ee9c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004eea0 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004eea4 JAL
        S.R1 = 0x4eea8
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee84] = 9

EsoDoom.AotBlocks[0x4eea8] = function(S)
        -- 0x0004eea8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4eeac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eea8] = 1

EsoDoom.AotBlocks[0x4eeac] = function(S)
        -- 0x0004eeac LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004eeb0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004eeb4 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004eeb8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x100)
        -- 0x0004eebc LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004eec0 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004eec4 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004eec8 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004eecc BEQ
        if S.R14 == S.R0 then S.pc = 0x4e7e4 else S.pc = 0x4eed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eeac] = 9

EsoDoom.AotBlocks[0x4eed0] = function(S)
        -- 0x0004eed0 ADDI
        S.R14 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004eed4 BGE
        do local a = S.R14; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f65c else S.pc = 0x4eed8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eed0] = 2

EsoDoom.AotBlocks[0x4eed8] = function(S)
        -- 0x0004eed8 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004eedc FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0004eee0 OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x0004eee4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4ea7c else S.pc = 0x4eee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eed8] = 4

EsoDoom.AotBlocks[0x4eee8] = function(S)
        -- 0x0004eee8 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eeec AUIPC
        S.R14 = 0x67eec
        -- 0x0004eef0 ADDI
        S.R14 = BitAnd((S.R14 + (860)), 0xFFFFFFFF)
        -- 0x0004eef4 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004eef8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004eefc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ef00 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ef04 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004ef08 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ef0c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ef10 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef14 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ef18 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ef20 else S.pc = 0x4ef1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eee8] = 13

EsoDoom.AotBlocks[0x4ef1c] = function(S)
        -- 0x0004ef1c JAL
        S.pc = 0x503cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef1c] = 1

EsoDoom.AotBlocks[0x4ef20] = function(S)
        -- 0x0004ef20 LW
        S.R15 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004ef24 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004ef28 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbb8 else S.pc = 0x4ef2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef20] = 3

EsoDoom.AotBlocks[0x4ef2c] = function(S)
        -- 0x0004ef2c LW
        S.R14 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004ef30 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ef34 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004ef38 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004ef3c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ef40 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004ef44 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004ef48 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ef4c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ef50 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef54 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ef58 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ef60 else S.pc = 0x4ef5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef2c] = 12

EsoDoom.AotBlocks[0x4ef5c] = function(S)
        -- 0x0004ef5c JAL
        S.pc = 0x50074
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef5c] = 1

EsoDoom.AotBlocks[0x4ef60] = function(S)
        -- 0x0004ef60 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004ef64 ADDI
        S.R9 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004ef68 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e80c else S.pc = 0x4ef6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef60] = 3

EsoDoom.AotBlocks[0x4ef6c] = function(S)
        -- 0x0004ef6c ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004ef70 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ef74 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ef7c else S.pc = 0x4ef78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef6c] = 3

EsoDoom.AotBlocks[0x4ef78] = function(S)
        -- 0x0004ef78 JAL
        S.pc = 0x515c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef78] = 1

EsoDoom.AotBlocks[0x4ef7c] = function(S)
        -- 0x0004ef7c ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ef80 ADDI
        S.R25 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ef84 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef88 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ef8c ADDI
        S.R9 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ef90 AUIPC
        S.R8 = 0x47cf90
        -- 0x0004ef94 ADDI
        S.R8 = BitAnd((S.R8 + (-1952)), 0xFFFFFFFF)
        -- 0x0004ef98 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ef9c JAL
        S.pc = 0x4efac
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef7c] = 9

EsoDoom.AotBlocks[0x4efa0] = function(S)
        -- 0x0004efa0 ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004efa4 BLT
        do local a = S.R24; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4efac else S.pc = 0x4efa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efa0] = 2

EsoDoom.AotBlocks[0x4efa8] = function(S)
        -- 0x0004efa8 JAL
        S.pc = 0x50554
        return
end
EsoDoom.AotBlockInsnCounts[0x4efa8] = 1

EsoDoom.AotBlocks[0x4efac] = function(S)
        -- 0x0004efac ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004efb0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004efb4 SW
        S.mem[(S.R14 + (0))] = S.R8
        -- 0x0004efb8 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004efbc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004efc0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004efc4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004efc8 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4efa0 else S.pc = 0x4efcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efac] = 8

EsoDoom.AotBlocks[0x4efcc] = function(S)
        -- 0x0004efcc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004efd0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004efd4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004efd8 JAL
        S.R1 = 0x4efdc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4efcc] = 4

EsoDoom.AotBlocks[0x4efdc] = function(S)
        -- 0x0004efdc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4efe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efdc] = 1

EsoDoom.AotBlocks[0x4efe0] = function(S)
        -- 0x0004efe0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004efe4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004efe8 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004efec JAL
        S.pc = 0x4efa0
        return
end
EsoDoom.AotBlockInsnCounts[0x4efe0] = 4

EsoDoom.AotBlocks[0x4f100] = function(S)
        -- 0x0004f100 JAL
        S.pc = 0x500f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f100] = 1

EsoDoom.AotBlocks[0x4f124] = function(S)
        -- 0x0004f124 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f128 BEQ
        if S.R30 == S.R0 then S.pc = 0x4ecf4 else S.pc = 0x4f12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f124] = 2

EsoDoom.AotBlocks[0x4f128] = function(S)
        -- 0x0004f128 BEQ
        if S.R30 == S.R0 then S.pc = 0x4ecf4 else S.pc = 0x4f12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f128] = 1

EsoDoom.AotBlocks[0x4f12c] = function(S)
        -- 0x0004f12c ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004f130 JAL
        S.pc = 0x4ecf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f12c] = 2

EsoDoom.AotBlocks[0x4f448] = function(S)
        -- 0x0004f448 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f44c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f450 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f454 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f458 ADDI
        S.R26 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004f45c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f460 JAL
        S.pc = 0x4f128
        return
end
EsoDoom.AotBlockInsnCounts[0x4f448] = 7

EsoDoom.AotBlocks[0x4f478] = function(S)
        -- 0x0004f478 SUB
        S.R29 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004f47c BGE
        do local a = S.R0; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e7d4 else S.pc = 0x4f480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f478] = 2

EsoDoom.AotBlocks[0x4f480] = function(S)
        -- 0x0004f480 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f484 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f488 AUIPC
        S.R22 = 0x47c488
        -- 0x0004f48c ADDI
        S.R22 = BitAnd((S.R22 + (872)), 0xFFFFFFFF)
        -- 0x0004f490 BGE
        do local a = S.R30; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f540 else S.pc = 0x4f494 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f480] = 5

EsoDoom.AotBlocks[0x4f494] = function(S)
        -- 0x0004f494 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f498 SW
        S.mem[(S.R2 + (72))] = S.R9
        -- 0x0004f49c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f4a0 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f4a4 ADDI
        S.R8 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004f4a8 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f4ac ADDI
        S.R25 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004f4b0 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f4b4 AUIPC
        S.R9 = 0x47c4b4
        -- 0x0004f4b8 ADDI
        S.R9 = BitAnd((S.R9 + (828)), 0xFFFFFFFF)
        -- 0x0004f4bc ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004f4c0 JAL
        S.pc = 0x4f4cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4f494] = 12

EsoDoom.AotBlocks[0x4f4c4] = function(S)
        -- 0x0004f4c4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f4c8 BGE
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f51c else S.pc = 0x4f4cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f4c4] = 2

EsoDoom.AotBlocks[0x4f4cc] = function(S)
        -- 0x0004f4cc ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004f4d0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f4d4 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004f4d8 SW
        S.mem[(S.R15 + (4))] = S.R30
        -- 0x0004f4dc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f4e0 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f4e4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004f4e8 BGE
        do local a = S.R5; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f4c4 else S.pc = 0x4f4ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f4cc] = 8

EsoDoom.AotBlocks[0x4f4ec] = function(S)
        -- 0x0004f4ec LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f4f0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f4f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f4f8 JAL
        S.R1 = 0x4f4fc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f4ec] = 4

EsoDoom.AotBlocks[0x4f4fc] = function(S)
        -- 0x0004f4fc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4f500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f4fc] = 1

EsoDoom.AotBlocks[0x4f500] = function(S)
        -- 0x0004f500 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f504 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f508 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f50c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f510 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f514 ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f518 BLT
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f4cc else S.pc = 0x4f51c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f500] = 7

EsoDoom.AotBlocks[0x4f51c] = function(S)
        -- 0x0004f51c ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004f520 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f524 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f528 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f52c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f530 LW
        S.R9 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f534 ADDI
        S.R29 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f538 ADDI
        S.R16 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004f53c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004f540 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x0004f544 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f548 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004f54c SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x0004f550 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f554 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f558 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f55c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f560 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e7d4 else S.pc = 0x4f564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f51c] = 18

EsoDoom.AotBlocks[0x4f540] = function(S)
        -- 0x0004f540 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x0004f544 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f548 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004f54c SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x0004f550 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f554 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f558 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f55c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f560 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e7d4 else S.pc = 0x4f564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f540] = 9

EsoDoom.AotBlocks[0x4f564] = function(S)
        -- 0x0004f564 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f568 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f56c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f570 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f574 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f578 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f57c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f580 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f584 JAL
        S.R1 = 0x4f588
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f564] = 9

EsoDoom.AotBlocks[0x4f588] = function(S)
        -- 0x0004f588 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4f58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f588] = 1

EsoDoom.AotBlocks[0x4f58c] = function(S)
        -- 0x0004f58c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f590 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f594 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f598 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f59c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f5a0 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f5a4 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f5a8 JAL
        S.pc = 0x4e7d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f58c] = 8

EsoDoom.AotBlocks[0x4f5ac] = function(S)
        -- 0x0004f5ac LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f5b0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f5b4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f5b8 JAL
        S.R1 = 0x4f5bc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5ac] = 4

EsoDoom.AotBlocks[0x4f5bc] = function(S)
        -- 0x0004f5bc BEQ
        if S.R10 == S.R0 then S.pc = 0x4e834 else S.pc = 0x4f5c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5bc] = 1

EsoDoom.AotBlocks[0x4f5c0] = function(S)
        -- 0x0004f5c0 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f5c4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f5c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f5d8 else S.pc = 0x4f5cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5c0] = 3

EsoDoom.AotBlocks[0x4f5c4] = function(S)
        -- 0x0004f5c4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f5c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f5d8 else S.pc = 0x4f5cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5c4] = 2

EsoDoom.AotBlocks[0x4f5cc] = function(S)
        -- 0x0004f5cc LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f5d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f5d4 JAL
        S.R1 = 0x4f5d8
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5cc] = 3

EsoDoom.AotBlocks[0x4f5d8] = function(S)
        -- 0x0004f5d8 LH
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
        -- 0x0004f5dc LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004f5e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004f5e4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4f5f0 else S.pc = 0x4f5e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5d8] = 4

EsoDoom.AotBlocks[0x4f5e8] = function(S)
        -- 0x0004f5e8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004f5ec BEQ
        if S.R14 == S.R0 then S.pc = 0x50320 else S.pc = 0x4f5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5e8] = 2

EsoDoom.AotBlocks[0x4f5f0] = function(S)
        -- 0x0004f5f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0004f5f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f5fc else S.pc = 0x4f5f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5f0] = 2

EsoDoom.AotBlocks[0x4f5f8] = function(S)
        -- 0x0004f5f8 JAL
        S.pc = 0x51354
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5f8] = 1

EsoDoom.AotBlocks[0x4f5fc] = function(S)
        -- 0x0004f5fc LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x0004f600 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x0004f604 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x0004f608 LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x0004f60c LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x0004f610 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x0004f614 LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x0004f618 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x0004f61c LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x0004f620 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004f624 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004f628 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004f62c LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004f630 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004f634 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004f638 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5fc] = 16

EsoDoom.AotBlocks[0x4f620] = function(S)
        -- 0x0004f620 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004f624 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004f628 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004f62c LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004f630 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004f634 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004f638 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f620] = 7

EsoDoom.AotBlocks[0x4f63c] = function(S)
        -- 0x0004f63c SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004f640 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f644 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f648 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f64c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f830 else S.pc = 0x4f650 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f63c] = 5

EsoDoom.AotBlocks[0x4f650] = function(S)
        -- 0x0004f650 BEQ
        if S.R30 == S.R0 then S.pc = 0x4e7a0 else S.pc = 0x4f654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f650] = 1

EsoDoom.AotBlocks[0x4f654] = function(S)
        -- 0x0004f654 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004f658 JAL
        S.pc = 0x4e76c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f654] = 2

EsoDoom.AotBlocks[0x4f65c] = function(S)
        -- 0x0004f65c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f660 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f664 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f668 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004f66c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004f670 ADDI
        S.R11 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f674 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f934 else S.pc = 0x4f678 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f65c] = 7

EsoDoom.AotBlocks[0x4f678] = function(S)
        -- 0x0004f678 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f67c SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f680 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004f684 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f688 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f68c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f690 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50258 else S.pc = 0x4f694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f678] = 7

EsoDoom.AotBlocks[0x4f694] = function(S)
        -- 0x0004f694 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004f698 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004f69c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f6a0 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004f6a4 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x0004f6a8 SW
        S.mem[(S.R11 + (4))] = S.R15
        -- 0x0004f6ac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f6b0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f6b4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f6b8 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f6bc BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50294 else S.pc = 0x4f6c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f694] = 11

EsoDoom.AotBlocks[0x4f6c0] = function(S)
        -- 0x0004f6c0 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004f6c4 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0004f6c8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f6cc OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x0004f6d0 ADDI
        S.R8 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004f6d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4f990 else S.pc = 0x4f6d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6c0] = 6

EsoDoom.AotBlocks[0x4f6d8] = function(S)
        -- 0x0004f6d8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f6dc ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0004f6e0 ADDI
        S.R15 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0004f6e4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f6e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f6ec SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f6f0 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0004f6f4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f6f8 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ffb0 else S.pc = 0x4f6fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6d8] = 9

EsoDoom.AotBlocks[0x4f6fc] = function(S)
        -- 0x0004f6fc ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f700 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004f704 ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0004f708 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f70c ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004f710 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f714 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f718 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f71c SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x0004f720 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f724 ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f728 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e80c else S.pc = 0x4f72c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6fc] = 12

EsoDoom.AotBlocks[0x4f700] = function(S)
        -- 0x0004f700 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004f704 ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0004f708 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f70c ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004f710 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f714 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f718 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f71c SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x0004f720 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f724 ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f728 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e80c else S.pc = 0x4f72c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f700] = 11

EsoDoom.AotBlocks[0x4f72c] = function(S)
        -- 0x0004f72c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f730 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f734 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f738 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004f73c SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004f740 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004f744 JAL
        S.R1 = 0x4f748
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f72c] = 7

EsoDoom.AotBlocks[0x4f748] = function(S)
        -- 0x0004f748 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4f74c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f748] = 1

EsoDoom.AotBlocks[0x4f74c] = function(S)
        -- 0x0004f74c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f750 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f754 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004f758 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004f75c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f760 JAL
        S.pc = 0x4e80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f74c] = 6

EsoDoom.AotBlocks[0x4f764] = function(S)
        -- 0x0004f764 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f768 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f76c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f770 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f774 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f778 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f77c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f780 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f784 JAL
        S.R1 = 0x4f788
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f764] = 9

EsoDoom.AotBlocks[0x4f788] = function(S)
        -- 0x0004f788 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4f78c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f788] = 1

EsoDoom.AotBlocks[0x4f78c] = function(S)
        -- 0x0004f78c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f790 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f794 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f798 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f79c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f7a0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f7a4 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f7a8 JAL
        S.pc = 0x4e7cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4f78c] = 8

EsoDoom.AotBlocks[0x4f830] = function(S)
        -- 0x0004f830 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004f834 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f838 AUIPC
        S.R30 = 0x47c838
        -- 0x0004f83c ADDI
        S.R30 = BitAnd((S.R30 + (-56)), 0xFFFFFFFF)
        -- 0x0004f840 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f8f0 else S.pc = 0x4f844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f830] = 5

EsoDoom.AotBlocks[0x4f834] = function(S)
        -- 0x0004f834 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f838 AUIPC
        S.R30 = 0x47c838
        -- 0x0004f83c ADDI
        S.R30 = BitAnd((S.R30 + (-56)), 0xFFFFFFFF)
        -- 0x0004f840 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f8f0 else S.pc = 0x4f844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f834] = 4

EsoDoom.AotBlocks[0x4f844] = function(S)
        -- 0x0004f844 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f848 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0004f84c ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f850 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f854 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004f858 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f85c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f860 ADDI
        S.R25 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004f864 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f868 AUIPC
        S.R9 = 0x47c868
        -- 0x0004f86c ADDI
        S.R9 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x0004f870 JAL
        S.pc = 0x4f87c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f844] = 12

EsoDoom.AotBlocks[0x4f874] = function(S)
        -- 0x0004f874 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f878 BGE
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f8cc else S.pc = 0x4f87c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f874] = 2

EsoDoom.AotBlocks[0x4f87c] = function(S)
        -- 0x0004f87c ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004f880 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f884 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004f888 SW
        S.mem[(S.R15 + (4))] = S.R29
        -- 0x0004f88c SW
        S.mem[(S.R2 + (184))] = S.R10
        -- 0x0004f890 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f894 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004f898 BGE
        do local a = S.R7; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f874 else S.pc = 0x4f89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f87c] = 8

EsoDoom.AotBlocks[0x4f89c] = function(S)
        -- 0x0004f89c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f8a0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f8a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f8a8 JAL
        S.R1 = 0x4f8ac
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f89c] = 4

EsoDoom.AotBlocks[0x4f8ac] = function(S)
        -- 0x0004f8ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4f8b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8ac] = 1

EsoDoom.AotBlocks[0x4f8b0] = function(S)
        -- 0x0004f8b0 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f8b4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f8b8 LW
        S.R10 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f8bc LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f8c0 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f8c4 ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f8c8 BLT
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f87c else S.pc = 0x4f8cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8b0] = 7

EsoDoom.AotBlocks[0x4f8cc] = function(S)
        -- 0x0004f8cc ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f8d0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f8d4 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f8d8 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f8dc LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f8e0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f8e4 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f8e8 ADDI
        S.R28 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004f8ec ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004f8f0 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004f8f4 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f8f8 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f8fc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f900 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004f904 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004f908 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f90c BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50330 else S.pc = 0x4f910 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8cc] = 17

EsoDoom.AotBlocks[0x4f8f0] = function(S)
        -- 0x0004f8f0 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004f8f4 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f8f8 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f8fc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f900 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004f904 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004f908 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f90c BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50330 else S.pc = 0x4f910 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f8f0] = 8

EsoDoom.AotBlocks[0x4f910] = function(S)
        -- 0x0004f910 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f914 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f918 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4fbd8 else S.pc = 0x4f91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f910] = 3

EsoDoom.AotBlocks[0x4f91c] = function(S)
        -- 0x0004f91c BNE
        if S.R22 ~= S.R0 then S.pc = 0x4f924 else S.pc = 0x4f920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f91c] = 1

EsoDoom.AotBlocks[0x4f920] = function(S)
        -- 0x0004f920 JAL
        S.pc = 0x4e7d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f920] = 1

EsoDoom.AotBlocks[0x4f924] = function(S)
        -- 0x0004f924 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f928 JAL
        S.pc = 0x4e7a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f924] = 2

EsoDoom.AotBlocks[0x4f92c] = function(S)
        -- 0x0004f92c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f930 JAL
        S.pc = 0x4f834
        return
end
EsoDoom.AotBlockInsnCounts[0x4f92c] = 2

EsoDoom.AotBlocks[0x4f934] = function(S)
        -- 0x0004f934 AND
        S.R10 = EsoDoom.BitAnd(S.R6, S.R14)
        -- 0x0004f938 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f678 else S.pc = 0x4f93c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f934] = 2

EsoDoom.AotBlocks[0x4f93c] = function(S)
        -- 0x0004f93c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004f940 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f944 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f948 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f94c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f950 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f700 else S.pc = 0x4f954 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f93c] = 6

EsoDoom.AotBlocks[0x4f954] = function(S)
        -- 0x0004f954 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f958 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f95c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f960 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004f964 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004f968 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004f96c JAL
        S.R1 = 0x4f970
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f954] = 7

EsoDoom.AotBlocks[0x4f970] = function(S)
        -- 0x0004f970 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4f974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f970] = 1

EsoDoom.AotBlocks[0x4f974] = function(S)
        -- 0x0004f974 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f978 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f97c LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f980 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004f984 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004f988 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f98c JAL
        S.pc = 0x4f700
        return
end
EsoDoom.AotBlockInsnCounts[0x4f974] = 7

EsoDoom.AotBlocks[0x4f990] = function(S)
        -- 0x0004f990 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f994 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f998 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f700 else S.pc = 0x4f99c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f990] = 3

EsoDoom.AotBlocks[0x4f99c] = function(S)
        -- 0x0004f99c ADDI
        S.R15 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x0004f9a0 AUIPC
        S.R22 = 0x47c9a0
        -- 0x0004f9a4 ADDI
        S.R22 = BitAnd((S.R22 + (-432)), 0xFFFFFFFF)
        -- 0x0004f9a8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ff90 else S.pc = 0x4f9ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f99c] = 4

EsoDoom.AotBlocks[0x4f9ac] = function(S)
        -- 0x0004f9ac ADDI
        S.R25 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f9b0 ADDI
        S.R9 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f9b4 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f9b8 ADDI
        S.R26 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004f9bc SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004f9c0 AUIPC
        S.R8 = 0x47c9c0
        -- 0x0004f9c4 ADDI
        S.R8 = BitAnd((S.R8 + (-464)), 0xFFFFFFFF)
        -- 0x0004f9c8 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004f9cc JAL
        S.pc = 0x4f9d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9ac] = 9

EsoDoom.AotBlocks[0x4f9d0] = function(S)
        -- 0x0004f9d0 ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004f9d4 BGE
        do local a = S.R9; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ff7c else S.pc = 0x4f9d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9d0] = 2

EsoDoom.AotBlocks[0x4f9d8] = function(S)
        -- 0x0004f9d8 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004f9dc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f9e0 SW
        S.mem[(S.R11 + (0))] = S.R8
        -- 0x0004f9e4 SW
        S.mem[(S.R11 + (4))] = S.R9
        -- 0x0004f9e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f9ec SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f9f0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f9f4 BGE
        do local a = S.R24; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f9d0 else S.pc = 0x4f9f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9d8] = 8

EsoDoom.AotBlocks[0x4f9f8] = function(S)
        -- 0x0004f9f8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f9fc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fa00 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fa04 JAL
        S.R1 = 0x4fa08
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9f8] = 4

EsoDoom.AotBlocks[0x4fa08] = function(S)
        -- 0x0004fa08 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4fa0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa08] = 1

EsoDoom.AotBlocks[0x4fa0c] = function(S)
        -- 0x0004fa0c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fa10 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fa14 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fa18 JAL
        S.pc = 0x4f9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa0c] = 4

EsoDoom.AotBlocks[0x4fa1c] = function(S)
        -- 0x0004fa1c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fa20 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004fa24 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa2c else S.pc = 0x4fa28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa1c] = 3

EsoDoom.AotBlocks[0x4fa28] = function(S)
        -- 0x0004fa28 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004fa2c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa5c else S.pc = 0x4fa30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa28] = 2

EsoDoom.AotBlocks[0x4fa2c] = function(S)
        -- 0x0004fa2c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa5c else S.pc = 0x4fa30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa2c] = 1

EsoDoom.AotBlocks[0x4fa30] = function(S)
        -- 0x0004fa30 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fa34 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004fa38 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004fa3c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004fa40 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004fa44 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fa48 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004fa4c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fa50 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fa54 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa5c else S.pc = 0x4fa58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa30] = 10

EsoDoom.AotBlocks[0x4fa58] = function(S)
        -- 0x0004fa58 JAL
        S.pc = 0x5104c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa58] = 1

EsoDoom.AotBlocks[0x4fa5c] = function(S)
        -- 0x0004fa5c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R9, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004fa60 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004fa64 AND
        S.R9 = EsoDoom.BitAnd(S.R9, S.R14)
        -- 0x0004fa68 SUB
        S.R9 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x0004fa6c BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x505c0 else S.pc = 0x4fa70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa5c] = 5

EsoDoom.AotBlocks[0x4fa70] = function(S)
        -- 0x0004fa70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x0004fa74 ADD
        S.R22 = BitAnd((S.R26 + S.R16), 0xFFFFFFFF)
        -- 0x0004fa78 BEQ
        if S.R14 == S.R0 then S.pc = 0x4fa80 else S.pc = 0x4fa7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa70] = 3

EsoDoom.AotBlocks[0x4fa7c] = function(S)
        -- 0x0004fa7c JAL
        S.pc = 0x50d30
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa7c] = 1

EsoDoom.AotBlocks[0x4fa80] = function(S)
        -- 0x0004fa80 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004fa84 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fa88 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fa94 else S.pc = 0x4fa8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa80] = 3

EsoDoom.AotBlocks[0x4fa8c] = function(S)
        -- 0x0004fa8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0004fa90 BEQ
        if S.R14 == S.R0 then S.pc = 0x50854 else S.pc = 0x4fa94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa8c] = 2

EsoDoom.AotBlocks[0x4fa94] = function(S)
        -- 0x0004fa94 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fa98 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004fa9c LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004faa0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004faa4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004faa8 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004faac SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004fab0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fab4 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004fab8 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fabc ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fac0 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fac8 else S.pc = 0x4fac4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa94] = 12

EsoDoom.AotBlocks[0x4fac4] = function(S)
        -- 0x0004fac4 JAL
        S.pc = 0x51098
        return
end
EsoDoom.AotBlockInsnCounts[0x4fac4] = 1

EsoDoom.AotBlocks[0x4fac8] = function(S)
        -- 0x0004fac8 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004facc ADD
        S.R15 = BitAnd((S.R26 + S.R14), 0xFFFFFFFF)
        -- 0x0004fad0 SUB
        S.R24 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x0004fad4 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x0004fad8 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fae0 else S.pc = 0x4fadc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fac8] = 5

EsoDoom.AotBlocks[0x4fadc] = function(S)
        -- 0x0004fadc ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004fae0 BGE
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb10 else S.pc = 0x4fae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fadc] = 2

EsoDoom.AotBlocks[0x4fae0] = function(S)
        -- 0x0004fae0 BGE
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb10 else S.pc = 0x4fae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fae0] = 1

EsoDoom.AotBlocks[0x4fae4] = function(S)
        -- 0x0004fae4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fae8 ADD
        S.R12 = BitAnd((S.R12 + S.R24), 0xFFFFFFFF)
        -- 0x0004faec SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004faf0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004faf4 SW
        S.mem[(S.R8 + (4))] = S.R24
        -- 0x0004faf8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fafc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004fb00 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fb04 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fb08 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb10 else S.pc = 0x4fb0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fae4] = 10

EsoDoom.AotBlocks[0x4fb0c] = function(S)
        -- 0x0004fb0c JAL
        S.pc = 0x51190
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb0c] = 1

EsoDoom.AotBlocks[0x4fb10] = function(S)
        -- 0x0004fb10 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R24, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004fb14 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004fb18 AND
        S.R24 = EsoDoom.BitAnd(S.R24, S.R15)
        -- 0x0004fb1c SUB
        S.R9 = BitAnd((S.R9 - S.R24), 0xFFFFFFFF)
        -- 0x0004fb20 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fb28 else S.pc = 0x4fb24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb10] = 5

EsoDoom.AotBlocks[0x4fb24] = function(S)
        -- 0x0004fb24 JAL
        S.pc = 0x4e80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb24] = 1

EsoDoom.AotBlocks[0x4fb28] = function(S)
        -- 0x0004fb28 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004fb2c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fb30 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fb38 else S.pc = 0x4fb34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb28] = 3

EsoDoom.AotBlocks[0x4fb34] = function(S)
        -- 0x0004fb34 JAL
        S.pc = 0x515c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb34] = 1

EsoDoom.AotBlocks[0x4fb38] = function(S)
        -- 0x0004fb38 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004fb3c ADDI
        S.R25 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004fb40 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fb44 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004fb48 ADDI
        S.R9 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004fb4c AUIPC
        S.R8 = 0x47cb4c
        -- 0x0004fb50 ADDI
        S.R8 = BitAnd((S.R8 + (-860)), 0xFFFFFFFF)
        -- 0x0004fb54 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004fb58 JAL
        S.pc = 0x4fb64
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb38] = 9

EsoDoom.AotBlocks[0x4fb5c] = function(S)
        -- 0x0004fb5c ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004fb60 BGE
        do local a = S.R24; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50554 else S.pc = 0x4fb64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb5c] = 2

EsoDoom.AotBlocks[0x4fb64] = function(S)
        -- 0x0004fb64 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004fb68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004fb6c SW
        S.mem[(S.R14 + (0))] = S.R8
        -- 0x0004fb70 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004fb74 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fb78 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004fb7c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004fb80 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb5c else S.pc = 0x4fb84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb64] = 8

EsoDoom.AotBlocks[0x4fb84] = function(S)
        -- 0x0004fb84 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004fb88 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fb8c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fb90 JAL
        S.R1 = 0x4fb94
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb84] = 4

EsoDoom.AotBlocks[0x4fb94] = function(S)
        -- 0x0004fb94 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4fb98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb94] = 1

EsoDoom.AotBlocks[0x4fb98] = function(S)
        -- 0x0004fb98 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fb9c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fba0 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fba4 JAL
        S.pc = 0x4fb5c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb98] = 4

EsoDoom.AotBlocks[0x4fba8] = function(S)
        -- 0x0004fba8 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004fbac BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fbb4 else S.pc = 0x4fbb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fba8] = 2

EsoDoom.AotBlocks[0x4fbb0] = function(S)
        -- 0x0004fbb0 JAL
        S.pc = 0x4e5d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbb0] = 1

EsoDoom.AotBlocks[0x4fbb4] = function(S)
        -- 0x0004fbb4 JAL
        S.pc = 0x51378
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbb4] = 1

EsoDoom.AotBlocks[0x4fbb8] = function(S)
        -- 0x0004fbb8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0004fbbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x4fbc4 else S.pc = 0x4fbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbb8] = 2

EsoDoom.AotBlocks[0x4fbc0] = function(S)
        -- 0x0004fbc0 JAL
        S.pc = 0x4e80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbc0] = 1

EsoDoom.AotBlocks[0x4fbc4] = function(S)
        -- 0x0004fbc4 JAL
        S.pc = 0x4ef2c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbc4] = 1

EsoDoom.AotBlocks[0x4fbd8] = function(S)
        -- 0x0004fbd8 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004fbdc ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004fbe0 JAL
        S.pc = 0x4e76c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbd8] = 3

EsoDoom.AotBlocks[0x4fe4c] = function(S)
        -- 0x0004fe4c ADDI
        S.R13 = BitAnd((S.R25 + (48)), 0xFFFFFFFF)
        -- 0x0004fe50 SB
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
        -- 0x0004fe54 ADDI
        S.R13 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004fe58 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004fe5c ADDI
        S.R14 = BitAnd((S.R14 + (209)), 0xFFFFFFFF)
        -- 0x0004fe60 SW
        S.mem[(S.R2 + (60))] = S.R14
        -- 0x0004fe64 JAL
        S.pc = 0x50c4c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fe4c] = 7

EsoDoom.AotBlocks[0x4ff30] = function(S)
        -- 0x0004ff30 ADDI
        S.R26 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004ff34 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x0004ff38 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004ff3c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ff40 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0004ff44 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0004ff48 SB
        do local a = S.R26 + (0)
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
        -- 0x0004ff4c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x0004ff50 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004ff54 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x0004ff58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0004ff5c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ff34 else S.pc = 0x4ff60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ff30] = 12

EsoDoom.AotBlocks[0x4ff34] = function(S)
        -- 0x0004ff34 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x0004ff38 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004ff3c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ff40 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0004ff44 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0004ff48 SB
        do local a = S.R26 + (0)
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
        -- 0x0004ff4c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x0004ff50 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004ff54 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x0004ff58 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0004ff5c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ff34 else S.pc = 0x4ff60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ff34] = 11

EsoDoom.AotBlocks[0x4ff60] = function(S)
        -- 0x0004ff60 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004ff64 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0004ff68 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ff6c BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f124 else S.pc = 0x4ff70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ff60] = 4

EsoDoom.AotBlocks[0x4ff70] = function(S)
        -- 0x0004ff70 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ff74 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004ff78 JAL
        S.pc = 0x4f128
        return
end
EsoDoom.AotBlockInsnCounts[0x4ff70] = 3

EsoDoom.AotBlocks[0x4ff7c] = function(S)
        -- 0x0004ff7c LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ff80 ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004ff84 ADDI
        S.R17 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0004ff88 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ff8c ADDI
        S.R8 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ff90 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0004ff94 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004ff98 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ff9c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004ffa0 SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x0004ffa4 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0004ffa8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ffac BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f6fc else S.pc = 0x4ffb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ff7c] = 13

EsoDoom.AotBlocks[0x4ff90] = function(S)
        -- 0x0004ff90 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0004ff94 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004ff98 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ff9c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004ffa0 SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x0004ffa4 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0004ffa8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ffac BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f6fc else S.pc = 0x4ffb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ff90] = 8

EsoDoom.AotBlocks[0x4ffb0] = function(S)
        -- 0x0004ffb0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ffb4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ffb8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ffbc SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004ffc0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004ffc4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ffc8 JAL
        S.R1 = 0x4ffcc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ffb0] = 7

EsoDoom.AotBlocks[0x4ffcc] = function(S)
        -- 0x0004ffcc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x4ffd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ffcc] = 1

EsoDoom.AotBlocks[0x4ffd0] = function(S)
        -- 0x0004ffd0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ffd4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ffd8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ffdc LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004ffe0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ffe4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ffe8 JAL
        S.pc = 0x4f700
        return
end
EsoDoom.AotBlockInsnCounts[0x4ffd0] = 7

EsoDoom.AotBlocks[0x50000] = function(S)
        -- 0x00050000 ADDI
        S.R11 = BitAnd((S.R11 + (1900)), 0xFFFFFFFF)
        -- 0x00050004 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x00050008 BEQ
        if S.R15 == S.R0 then S.pc = 0x5022c else S.pc = 0x5000c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50000] = 3

EsoDoom.AotBlocks[0x50004] = function(S)
        -- 0x00050004 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x00050008 BEQ
        if S.R15 == S.R0 then S.pc = 0x5022c else S.pc = 0x5000c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50004] = 2

EsoDoom.AotBlocks[0x50008] = function(S)
        -- 0x00050008 BEQ
        if S.R15 == S.R0 then S.pc = 0x5022c else S.pc = 0x5000c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50008] = 1

EsoDoom.AotBlocks[0x5000c] = function(S)
        -- 0x0005000c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00050010 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00050014 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x00050018 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005001c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00050020 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00050024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050028 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5000c] = 9

EsoDoom.AotBlocks[0x50010] = function(S)
        -- 0x00050010 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00050014 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x00050018 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005001c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00050020 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00050024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050028 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50010] = 8

EsoDoom.AotBlocks[0x50014] = function(S)
        -- 0x00050014 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x00050018 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005001c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00050020 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00050024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050028 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50014] = 7

EsoDoom.AotBlocks[0x5001c] = function(S)
        -- 0x0005001c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00050020 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00050024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050028 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5001c] = 5

EsoDoom.AotBlocks[0x50020] = function(S)
        -- 0x00050020 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00050024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050028 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50020] = 4

EsoDoom.AotBlocks[0x50024] = function(S)
        -- 0x00050024 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050028 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50024] = 3

EsoDoom.AotBlocks[0x5002c] = function(S)
        -- 0x0005002c BEQ
        if S.R15 == S.R0 then S.pc = 0x50034 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5002c] = 1

EsoDoom.AotBlocks[0x50030] = function(S)
        -- 0x00050030 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5038c else S.pc = 0x50034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50030] = 1

EsoDoom.AotBlocks[0x50034] = function(S)
        -- 0x00050034 SB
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
        -- 0x00050038 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x502e0 else S.pc = 0x5003c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50034] = 2

EsoDoom.AotBlocks[0x5003c] = function(S)
        -- 0x0005003c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00050040 BNE
        if S.R9 ~= S.R0 then S.pc = 0x503c4 else S.pc = 0x50044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5003c] = 2

EsoDoom.AotBlocks[0x50044] = function(S)
        -- 0x00050044 BNE
        if S.R13 ~= S.R0 then S.pc = 0x503c4 else S.pc = 0x50048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50044] = 1

EsoDoom.AotBlocks[0x50048] = function(S)
        -- 0x00050048 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0005004c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050050 JAL
        S.pc = 0x4f448
        return
end
EsoDoom.AotBlockInsnCounts[0x50048] = 3

EsoDoom.AotBlocks[0x50074] = function(S)
        -- 0x00050074 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050078 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005007c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050080 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050084 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050088 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0005008c JAL
        S.R1 = 0x50090
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50074] = 7

EsoDoom.AotBlocks[0x50090] = function(S)
        -- 0x00050090 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x50094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50090] = 1

EsoDoom.AotBlocks[0x50094] = function(S)
        -- 0x00050094 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050098 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005009c LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000500a0 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000500a4 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000500a8 JAL
        S.pc = 0x4ef60
        return
end
EsoDoom.AotBlockInsnCounts[0x50094] = 6

EsoDoom.AotBlocks[0x500a8] = function(S)
        -- 0x000500a8 JAL
        S.pc = 0x4ef60
        return
end
EsoDoom.AotBlockInsnCounts[0x500a8] = 1

EsoDoom.AotBlocks[0x500b4] = function(S)
        -- 0x000500b4 ADDI
        S.R11 = BitAnd((S.R11 + (1700)), 0xFFFFFFFF)
        -- 0x000500b8 JAL
        S.pc = 0x50004
        return
end
EsoDoom.AotBlockInsnCounts[0x500b4] = 2

EsoDoom.AotBlocks[0x500f0] = function(S)
        -- 0x000500f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x000500f4 SW
        S.mem[(S.R2 + (36))] = S.R8
        -- 0x000500f8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x000500fc SW
        S.mem[(S.R2 + (72))] = S.R18
        -- 0x00050100 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00050104 ADDI
        S.R25 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050108 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005010c SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x00050110 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050114 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050118 ADDI
        S.R18 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005011c JAL
        S.pc = 0x50150
        return
end
EsoDoom.AotBlockInsnCounts[0x500f0] = 12

EsoDoom.AotBlocks[0x500f8] = function(S)
        -- 0x000500f8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x000500fc SW
        S.mem[(S.R2 + (72))] = S.R18
        -- 0x00050100 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00050104 ADDI
        S.R25 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050108 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005010c SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x00050110 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050114 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050118 ADDI
        S.R18 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005011c JAL
        S.pc = 0x50150
        return
end
EsoDoom.AotBlockInsnCounts[0x500f8] = 10

EsoDoom.AotBlocks[0x50114] = function(S)
        -- 0x00050114 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050118 ADDI
        S.R18 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005011c JAL
        S.pc = 0x50150
        return
end
EsoDoom.AotBlockInsnCounts[0x50114] = 3

EsoDoom.AotBlocks[0x50120] = function(S)
        -- 0x00050120 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050124 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050128 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005012c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050130 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x00050134 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050138 JAL
        S.R1 = 0x5013c
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x50120] = 7

EsoDoom.AotBlocks[0x50134] = function(S)
        -- 0x00050134 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050138 JAL
        S.R1 = 0x5013c
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x50134] = 2

EsoDoom.AotBlocks[0x5013c] = function(S)
        -- 0x0005013c ADDI
        S.R25 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00050140 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050144 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050148 BNE
        if S.R22 ~= S.R0 then S.pc = 0x50150 else S.pc = 0x5014c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5013c] = 4

EsoDoom.AotBlocks[0x5014c] = function(S)
        -- 0x0005014c JAL
        S.pc = 0x5116c
        return
end
EsoDoom.AotBlockInsnCounts[0x5014c] = 1

EsoDoom.AotBlocks[0x50150] = function(S)
        -- 0x00050150 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050154 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050158 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005015c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050160 JAL
        S.R1 = 0x50164
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x50150] = 5

EsoDoom.AotBlocks[0x50164] = function(S)
        -- 0x00050164 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050168 SB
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
        -- 0x0005016c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00050170 ADDI
        S.R26 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00050174 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00050178 BEQ
        if S.R15 == S.R0 then S.pc = 0x50120 else S.pc = 0x5017c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50164] = 6

EsoDoom.AotBlocks[0x5017c] = function(S)
        -- 0x0005017c LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050180 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050184 ADDI
        S.R14 = BitAnd((S.R15 + (-255)), 0xFFFFFFFF)
        -- 0x00050188 BEQ
        if S.R14 == S.R0 then S.pc = 0x50120 else S.pc = 0x5018c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5017c] = 4

EsoDoom.AotBlocks[0x5018c] = function(S)
        -- 0x0005018c BNE
        if S.R15 ~= S.R8 then S.pc = 0x50120 else S.pc = 0x50190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5018c] = 1

EsoDoom.AotBlocks[0x50190] = function(S)
        -- 0x00050190 BNE
        if S.R18 ~= S.R0 then S.pc = 0x50930 else S.pc = 0x50194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50190] = 1

EsoDoom.AotBlocks[0x50194] = function(S)
        -- 0x00050194 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00050198 BLTU
        if S.R15 < S.R9 then S.pc = 0x50930 else S.pc = 0x5019c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50194] = 2

EsoDoom.AotBlocks[0x5019c] = function(S)
        -- 0x0005019c LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000501a0 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x000501a4 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x000501a8 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x000501ac SW
        S.mem[(S.R2 + (32))] = S.R8
        -- 0x000501b0 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x000501b4 LW
        S.R8 = S.mem[(S.R2 + (36))] or 0
        -- 0x000501b8 LW
        S.R18 = S.mem[(S.R2 + (72))] or 0
        -- 0x000501bc ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000501c0 BLT
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x507bc else S.pc = 0x501c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5019c] = 10

EsoDoom.AotBlocks[0x501c4] = function(S)
        -- 0x000501c4 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000501c8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000501cc SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000501d0 JAL
        S.pc = 0x4f128
        return
end
EsoDoom.AotBlockInsnCounts[0x501c4] = 4

EsoDoom.AotBlocks[0x501fc] = function(S)
        -- 0x000501fc ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00050200 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050204 JAL
        S.R1 = 0x50208
        S.pc = 0x58844
        return
end
EsoDoom.AotBlockInsnCounts[0x501fc] = 3

EsoDoom.AotBlocks[0x50208] = function(S)
        -- 0x00050208 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005020c LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x00050210 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050214 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050218 BEQ
        if S.R10 == S.R15 then S.pc = 0x502f4 else S.pc = 0x5021c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50208] = 5

EsoDoom.AotBlocks[0x5021c] = function(S)
        -- 0x0005021c XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050220 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050224 AND
        S.R28 = EsoDoom.BitAnd(S.R10, S.R28)
        -- 0x00050228 JAL
        S.pc = 0x4ed64
        return
end
EsoDoom.AotBlockInsnCounts[0x5021c] = 4

EsoDoom.AotBlocks[0x5022c] = function(S)
        -- 0x0005022c LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00050230 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x10)
        -- 0x00050234 ADDI
        S.R10 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00050238 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005023c BNE
        if S.R15 ~= S.R0 then S.pc = 0x502d8 else S.pc = 0x50240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5022c] = 5

EsoDoom.AotBlocks[0x50240] = function(S)
        -- 0x00050240 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x40)
        -- 0x00050244 BEQ
        if S.R15 == S.R0 then S.pc = 0x502d0 else S.pc = 0x50248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50240] = 2

EsoDoom.AotBlocks[0x50248] = function(S)
        -- 0x00050248 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0005024c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00050250 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050254 JAL
        S.pc = 0x50024
        return
end
EsoDoom.AotBlockInsnCounts[0x50248] = 4

EsoDoom.AotBlocks[0x50258] = function(S)
        -- 0x00050258 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005025c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050260 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050264 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050268 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0005026c SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050270 JAL
        S.R1 = 0x50274
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50258] = 7

EsoDoom.AotBlocks[0x50274] = function(S)
        -- 0x00050274 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x50278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50274] = 1

EsoDoom.AotBlocks[0x50278] = function(S)
        -- 0x00050278 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005027c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050280 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050284 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050288 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005028c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050290 JAL
        S.pc = 0x4f694
        return
end
EsoDoom.AotBlockInsnCounts[0x50278] = 7

EsoDoom.AotBlocks[0x50294] = function(S)
        -- 0x00050294 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050298 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005029c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000502a0 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000502a4 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000502a8 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000502ac JAL
        S.R1 = 0x502b0
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50294] = 7

EsoDoom.AotBlocks[0x502b0] = function(S)
        -- 0x000502b0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x502b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x502b0] = 1

EsoDoom.AotBlocks[0x502b4] = function(S)
        -- 0x000502b4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000502b8 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000502bc LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000502c0 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000502c4 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000502c8 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000502cc JAL
        S.pc = 0x4f6c0
        return
end
EsoDoom.AotBlockInsnCounts[0x502b4] = 7

EsoDoom.AotBlocks[0x502d0] = function(S)
        -- 0x000502d0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x200)
        -- 0x000502d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x508b4 else S.pc = 0x502d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x502d0] = 2

EsoDoom.AotBlocks[0x502d8] = function(S)
        -- 0x000502d8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000502dc JAL
        S.pc = 0x50024
        return
end
EsoDoom.AotBlockInsnCounts[0x502d8] = 2

EsoDoom.AotBlocks[0x502e0] = function(S)
        -- 0x000502e0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x000502e4 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000502e8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000502ec ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000502f0 JAL
        S.pc = 0x4ff30
        return
end
EsoDoom.AotBlockInsnCounts[0x502e0] = 5

EsoDoom.AotBlocks[0x502f4] = function(S)
        -- 0x000502f4 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x000502f8 LH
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
        -- 0x000502fc LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x00050300 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00050304 SH
        do local a = S.R22 + (12)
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
        -- 0x00050308 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005030c BEQ
        if S.R14 == S.R0 then S.pc = 0x50314 else S.pc = 0x50310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x502f4] = 7

EsoDoom.AotBlocks[0x50310] = function(S)
        -- 0x00050310 JAL
        S.pc = 0x51354
        return
end
EsoDoom.AotBlockInsnCounts[0x50310] = 1

EsoDoom.AotBlocks[0x50314] = function(S)
        -- 0x00050314 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00050318 BEQ
        if S.R15 == S.R0 then S.pc = 0x50320 else S.pc = 0x5031c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50314] = 2

EsoDoom.AotBlocks[0x5031c] = function(S)
        -- 0x0005031c JAL
        S.pc = 0x51354
        return
end
EsoDoom.AotBlockInsnCounts[0x5031c] = 1

EsoDoom.AotBlocks[0x50320] = function(S)
        -- 0x00050320 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x00050324 JAL
        S.R1 = 0x50328
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x50320] = 2

EsoDoom.AotBlocks[0x50328] = function(S)
        -- 0x00050328 LH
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
        -- 0x0005032c JAL
        S.pc = 0x4f5f0
        return
end
EsoDoom.AotBlockInsnCounts[0x50328] = 2

EsoDoom.AotBlocks[0x50330] = function(S)
        -- 0x00050330 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050334 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050338 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005033c SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00050340 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050344 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x00050348 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0005034c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050350 JAL
        S.R1 = 0x50354
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50330] = 9

EsoDoom.AotBlocks[0x50344] = function(S)
        -- 0x00050344 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x00050348 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0005034c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050350 JAL
        S.R1 = 0x50354
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50344] = 4

EsoDoom.AotBlocks[0x50354] = function(S)
        -- 0x00050354 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x50358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50354] = 1

EsoDoom.AotBlocks[0x50358] = function(S)
        -- 0x00050358 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005035c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050360 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050364 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050368 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005036c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050370 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00050374 BEQ
        if S.R14 == S.R0 then S.pc = 0x50654 else S.pc = 0x50378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50358] = 8

EsoDoom.AotBlocks[0x50378] = function(S)
        -- 0x00050378 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005037c LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050380 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050384 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050388 JAL
        S.pc = 0x4e76c
        return
end
EsoDoom.AotBlockInsnCounts[0x50378] = 5

EsoDoom.AotBlocks[0x5038c] = function(S)
        -- 0x0005038c ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00050390 SB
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
        -- 0x00050394 SB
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
        -- 0x00050398 SB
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
        -- 0x0005039c BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50d18 else S.pc = 0x503a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5038c] = 5

EsoDoom.AotBlocks[0x503a0] = function(S)
        -- 0x000503a0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x000503a4 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x000503a8 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000503ac LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000503b0 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000503b4 JAL
        S.pc = 0x4ff30
        return
end
EsoDoom.AotBlockInsnCounts[0x503a0] = 6

EsoDoom.AotBlocks[0x503ac] = function(S)
        -- 0x000503ac LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000503b0 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000503b4 JAL
        S.pc = 0x4ff30
        return
end
EsoDoom.AotBlockInsnCounts[0x503ac] = 3

EsoDoom.AotBlocks[0x503b8] = function(S)
        -- 0x000503b8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000503bc JAL
        S.R1 = 0x503c0
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x503b8] = 2

EsoDoom.AotBlocks[0x503c0] = function(S)
        -- 0x000503c0 JAL
        S.pc = 0x4e58c
        return
end
EsoDoom.AotBlockInsnCounts[0x503c0] = 1

EsoDoom.AotBlocks[0x503c4] = function(S)
        -- 0x000503c4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000503c8 JAL
        S.pc = 0x503ac
        return
end
EsoDoom.AotBlockInsnCounts[0x503c4] = 2

EsoDoom.AotBlocks[0x503cc] = function(S)
        -- 0x000503cc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000503d0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000503d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000503d8 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000503dc SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000503e0 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000503e4 JAL
        S.R1 = 0x503e8
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x503cc] = 7

EsoDoom.AotBlocks[0x503e8] = function(S)
        -- 0x000503e8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f5c0 else S.pc = 0x503ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x503e8] = 1

EsoDoom.AotBlocks[0x503ec] = function(S)
        -- 0x000503ec LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000503f0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000503f4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000503f8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000503fc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050400 JAL
        S.pc = 0x4ef20
        return
end
EsoDoom.AotBlockInsnCounts[0x503ec] = 6

EsoDoom.AotBlocks[0x5046c] = function(S)
        -- 0x0005046c JAL
        S.pc = 0x514b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5046c] = 1

EsoDoom.AotBlocks[0x50498] = function(S)
        -- 0x00050498 BEQ
        if S.R13 == S.R0 then S.pc = 0x50fe4 else S.pc = 0x5049c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50498] = 1

EsoDoom.AotBlocks[0x5049c] = function(S)
        -- 0x0005049c ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000504a0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51230 else S.pc = 0x504a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5049c] = 2

EsoDoom.AotBlocks[0x504a4] = function(S)
        -- 0x000504a4 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000504a8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000504ac SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x000504b0 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000504b4 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x000504b8 JAL
        S.R1 = 0x504bc
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x504a4] = 6

EsoDoom.AotBlocks[0x504bc] = function(S)
        -- 0x000504bc LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x000504c0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000504c4 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x000504c8 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000504cc BEQ
        if S.R10 == S.R0 then S.pc = 0x513a8 else S.pc = 0x504d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x504bc] = 5

EsoDoom.AotBlocks[0x504d0] = function(S)
        -- 0x000504d0 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x000504d4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000504d8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000504dc ADDI
        S.R10 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000504e0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000504e4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000504e8 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x000504ec JAL
        S.R1 = 0x504f0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x504d0] = 8

EsoDoom.AotBlocks[0x504d4] = function(S)
        -- 0x000504d4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000504d8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000504dc ADDI
        S.R10 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000504e0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000504e4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000504e8 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x000504ec JAL
        S.R1 = 0x504f0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x504d4] = 7

EsoDoom.AotBlocks[0x504f0] = function(S)
        -- 0x000504f0 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x000504f4 ADDI
        S.R14 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000504f8 ADDI
        S.R12 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x000504fc ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00050500 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050504 JAL
        S.R1 = 0x50508
        S.pc = 0x588d8
        return
end
EsoDoom.AotBlockInsnCounts[0x504f0] = 6

EsoDoom.AotBlocks[0x50500] = function(S)
        -- 0x00050500 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050504 JAL
        S.R1 = 0x50508
        S.pc = 0x588d8
        return
end
EsoDoom.AotBlockInsnCounts[0x50500] = 2

EsoDoom.AotBlocks[0x50508] = function(S)
        -- 0x00050508 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005050c LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050510 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050514 BEQ
        if S.R13 == S.R10 then S.pc = 0x5051c else S.pc = 0x50518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50508] = 4

EsoDoom.AotBlocks[0x50518] = function(S)
        -- 0x00050518 JAL
        S.pc = 0x51768
        return
end
EsoDoom.AotBlockInsnCounts[0x50518] = 1

EsoDoom.AotBlocks[0x5051c] = function(S)
        -- 0x0005051c ADD
        S.R14 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00050520 SB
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
        -- 0x00050524 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050528 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005052c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050530 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050534 BEQ
        if S.R14 == S.R0 then S.pc = 0x5053c else S.pc = 0x50538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5051c] = 7

EsoDoom.AotBlocks[0x50538] = function(S)
        -- 0x00050538 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005053c SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x00050540 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050544 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00050548 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0005054c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050550 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x50538] = 7

EsoDoom.AotBlocks[0x5053c] = function(S)
        -- 0x0005053c SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x00050540 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050544 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00050548 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0005054c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050550 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x5053c] = 6

EsoDoom.AotBlocks[0x50554] = function(S)
        -- 0x00050554 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050558 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005055c ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050560 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050564 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050568 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005056c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050570 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050574 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050578 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005057c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050580 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050584 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050588 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50590 else S.pc = 0x5058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50554] = 14

EsoDoom.AotBlocks[0x5056c] = function(S)
        -- 0x0005056c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050570 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050574 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050578 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005057c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050580 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050584 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050588 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50590 else S.pc = 0x5058c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5056c] = 8

EsoDoom.AotBlocks[0x5058c] = function(S)
        -- 0x0005058c JAL
        S.pc = 0x4e808
        return
end
EsoDoom.AotBlockInsnCounts[0x5058c] = 1

EsoDoom.AotBlocks[0x50590] = function(S)
        -- 0x00050590 JAL
        S.pc = 0x4eb2c
        return
end
EsoDoom.AotBlockInsnCounts[0x50590] = 1

EsoDoom.AotBlocks[0x505c0] = function(S)
        -- 0x000505c0 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000505c4 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x000505c8 AUIPC
        S.R22 = 0x47c5c8
        -- 0x000505cc ADDI
        S.R22 = BitAnd((S.R22 + (552)), 0xFFFFFFFF)
        -- 0x000505d0 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50754 else S.pc = 0x505d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x505c0] = 5

EsoDoom.AotBlocks[0x505d4] = function(S)
        -- 0x000505d4 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000505d8 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x000505dc ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000505e0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000505e4 ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000505e8 SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x000505ec SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x000505f0 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x000505f4 AUIPC
        S.R9 = 0x47c5f4
        -- 0x000505f8 ADDI
        S.R9 = BitAnd((S.R9 + (508)), 0xFFFFFFFF)
        -- 0x000505fc JAL
        S.pc = 0x50608
        return
end
EsoDoom.AotBlockInsnCounts[0x505d4] = 11

EsoDoom.AotBlocks[0x50600] = function(S)
        -- 0x00050600 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00050604 BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50738 else S.pc = 0x50608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50600] = 2

EsoDoom.AotBlocks[0x50608] = function(S)
        -- 0x00050608 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005060c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00050610 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00050614 SW
        S.mem[(S.R15 + (4))] = S.R24
        -- 0x00050618 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005061c SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x00050620 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00050624 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50600 else S.pc = 0x50628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50608] = 8

EsoDoom.AotBlocks[0x50628] = function(S)
        -- 0x00050628 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005062c ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00050630 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050634 JAL
        S.R1 = 0x50638
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50628] = 4

EsoDoom.AotBlocks[0x50638] = function(S)
        -- 0x00050638 BEQ
        if S.R10 == S.R0 then S.pc = 0x50640 else S.pc = 0x5063c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50638] = 1

EsoDoom.AotBlocks[0x5063c] = function(S)
        -- 0x0005063c JAL
        S.pc = 0x4f5c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5063c] = 1

EsoDoom.AotBlocks[0x50640] = function(S)
        -- 0x00050640 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050644 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050648 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005064c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050650 JAL
        S.pc = 0x50600
        return
end
EsoDoom.AotBlockInsnCounts[0x50640] = 5

