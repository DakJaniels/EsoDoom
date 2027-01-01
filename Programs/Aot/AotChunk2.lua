-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x16e60] = function(S)
        -- 0x00016e60 LW
        S.R28 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00016e64 ANDI
        S.R13 = EsoDoom.BitAnd(S.R28, 0xfffffffb)
        -- 0x00016e68 BEQ
        if S.R13 == S.R0 then S.pc = 0x16ffc else S.pc = 0x16e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e60] = 3

EsoDoom.AotBlocks[0x16e68] = function(S)
        -- 0x00016e68 BEQ
        if S.R13 == S.R0 then S.pc = 0x16ffc else S.pc = 0x16e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e68] = 1

EsoDoom.AotBlocks[0x16e6c] = function(S)
        -- 0x00016e6c ADD
        S.R30 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016e70 SLLI
        S.R5 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00016e74 LUI
        S.R10 = 0x6b000
        -- 0x00016e78 LUI
        S.R28 = 0x38e39000
        -- 0x00016e7c ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00016e80 SLLI
        S.R30 = BitAnd((S.R30 * 8), 0xFFFFFFFF)
        -- 0x00016e84 ADDI
        S.R10 = BitAnd((S.R10 + (-704)), 0xFFFFFFFF)
        -- 0x00016e88 ADDI
        S.R28 = BitAnd((S.R28 + (-455)), 0xFFFFFFFF)
        -- 0x00016e8c ADDI
        S.R31 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00016e90 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016e94 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016e98 ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00016e9c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00016ea0 BEQ
        if S.R13 == S.R31 then S.pc = 0x16fa8 else S.pc = 0x16ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e6c] = 14

EsoDoom.AotBlocks[0x16e94] = function(S)
        -- 0x00016e94 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016e98 ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00016e9c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00016ea0 BEQ
        if S.R13 == S.R31 then S.pc = 0x16fa8 else S.pc = 0x16ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e94] = 4

EsoDoom.AotBlocks[0x16ea4] = function(S)
        -- 0x00016ea4 ADDI
        S.R8 = BitAnd((S.R13 + (-5)), 0xFFFFFFFF)
        -- 0x00016ea8 BGEU
        if S.R7 >= S.R8 then S.pc = 0x16f00 else S.pc = 0x16eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ea4] = 2

EsoDoom.AotBlocks[0x16eac] = function(S)
        -- 0x00016eac ADD
        S.R8 = BitAnd((S.R30 + S.R13), 0xFFFFFFFF)
        -- 0x00016eb0 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x00016eb4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00016eb8 ADD
        S.R8 = BitAnd((S.R17 + S.R8), 0xFFFFFFFF)
        -- 0x00016ebc LW
        S.R8 = S.mem[(S.R8 + (0))] or 0
        -- 0x00016ec0 BEQ
        if S.R8 == S.R0 then S.pc = 0x16f1c else S.pc = 0x16ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16eac] = 6

EsoDoom.AotBlocks[0x16ec4] = function(S)
        -- 0x00016ec4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x16ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ec4] = 1

EsoDoom.AotBlocks[0x16ec8] = function(S)
        -- 0x00016ec8 LW
        S.R13 = S.mem[(S.R5 + (156))] or 0
        -- 0x00016ecc BEQ
        if S.R13 == S.R0 then S.pc = 0x16ed8 else S.pc = 0x16ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ec8] = 2

EsoDoom.AotBlocks[0x16ed0] = function(S)
        -- 0x00016ed0 LW
        S.R13 = S.mem[(S.R5 + (56))] or 0
        -- 0x00016ed4 BEQ
        if S.R13 == S.R0 then S.pc = 0x16f1c else S.pc = 0x16ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ed0] = 2

EsoDoom.AotBlocks[0x16ed8] = function(S)
        -- 0x00016ed8 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00016edc LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00016ee0 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016ee4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016ee8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00016eec ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00016ef0 SB
        do local a = S.R9 + (5)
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
        -- 0x00016ef4 JAL
        S.pc = 0x16a80
        return
end
EsoDoom.AotBlockInsnCounts[0x16ed8] = 8

EsoDoom.AotBlocks[0x16ef8] = function(S)
        -- 0x00016ef8 LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00016efc JAL
        S.pc = 0x16df8
        return
end
EsoDoom.AotBlockInsnCounts[0x16ef8] = 2

EsoDoom.AotBlocks[0x16f00] = function(S)
        -- 0x00016f00 ADD
        S.R8 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016f04 SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00016f08 ADD
        S.R13 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x00016f0c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00016f10 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016f14 LW
        S.R13 = S.mem[(S.R13 + (128))] or 0
        -- 0x00016f18 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x16f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f00] = 7

EsoDoom.AotBlocks[0x16f08] = function(S)
        -- 0x00016f08 ADD
        S.R13 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x00016f0c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00016f10 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016f14 LW
        S.R13 = S.mem[(S.R13 + (128))] or 0
        -- 0x00016f18 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x16f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f08] = 5

EsoDoom.AotBlocks[0x16f1c] = function(S)
        -- 0x00016f1c ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00016f20 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00016f24 MULHU
        S.R13 = math.floor((S.R15 * S.R28) / 0x100000000)
        -- 0x00016f28 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00016f2c SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016f30 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00016f34 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00016f38 BNE
        if S.R16 ~= S.R15 then S.pc = 0x16e94 else S.pc = 0x16f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f1c] = 8

EsoDoom.AotBlocks[0x16f3c] = function(S)
        -- 0x00016f3c SLLI
        S.R12 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x00016f40 JAL
        S.pc = 0x16ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x16f3c] = 2

EsoDoom.AotBlocks[0x16f44] = function(S)
        -- 0x00016f44 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016f48 SW
        S.mem[(S.R3 + (-884))] = S.R0
        -- 0x00016f4c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00016f50 SB
        do local a = S.R9 + (5)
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
        -- 0x00016f54 JAL
        S.pc = 0x16b68
        return
end
EsoDoom.AotBlockInsnCounts[0x16f44] = 5

EsoDoom.AotBlocks[0x16f58] = function(S)
        -- 0x00016f58 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016f5c SW
        S.mem[(S.R3 + (-872))] = S.R0
        -- 0x00016f60 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00016f64 SB
        do local a = S.R9 + (5)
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
        -- 0x00016f68 JAL
        S.pc = 0x16b08
        return
end
EsoDoom.AotBlockInsnCounts[0x16f58] = 5

EsoDoom.AotBlocks[0x16f6c] = function(S)
        -- 0x00016f6c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016f70 ADD
        S.R15 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00016f74 LUI
        S.R13 = 0x38e39000
        -- 0x00016f78 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00016f7c ADDI
        S.R13 = BitAnd((S.R13 + (-455)), 0xFFFFFFFF)
        -- 0x00016f80 MULHU
        S.R13 = math.floor((S.R15 * S.R13) / 0x100000000)
        -- 0x00016f84 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00016f88 SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016f8c ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00016f90 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00016f94 BNE
        if S.R15 ~= S.R16 then S.pc = 0x16e60 else S.pc = 0x16f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f6c] = 11

EsoDoom.AotBlocks[0x16f70] = function(S)
        -- 0x00016f70 ADD
        S.R15 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00016f74 LUI
        S.R13 = 0x38e39000
        -- 0x00016f78 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00016f7c ADDI
        S.R13 = BitAnd((S.R13 + (-455)), 0xFFFFFFFF)
        -- 0x00016f80 MULHU
        S.R13 = math.floor((S.R15 * S.R13) / 0x100000000)
        -- 0x00016f84 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00016f88 SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016f8c ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00016f90 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00016f94 BNE
        if S.R15 ~= S.R16 then S.pc = 0x16e60 else S.pc = 0x16f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f70] = 10

EsoDoom.AotBlocks[0x16f98] = function(S)
        -- 0x00016f98 LUI
        S.R10 = 0x6b000
        -- 0x00016f9c SLLI
        S.R12 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x00016fa0 ADDI
        S.R10 = BitAnd((S.R10 + (-704)), 0xFFFFFFFF)
        -- 0x00016fa4 JAL
        S.pc = 0x16ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x16f98] = 4

EsoDoom.AotBlocks[0x16fa8] = function(S)
        -- 0x00016fa8 ADD
        S.R13 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016fac SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00016fb0 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016fb4 LW
        S.R13 = S.mem[(S.R13 + (160))] or 0
        -- 0x00016fb8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x16fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16fa8] = 5

EsoDoom.AotBlocks[0x16fbc] = function(S)
        -- 0x00016fbc JAL
        S.pc = 0x16f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fbc] = 1

EsoDoom.AotBlocks[0x16fc0] = function(S)
        -- 0x00016fc0 LW
        S.R15 = S.mem[(S.R3 + (-884))] or 0
        -- 0x00016fc4 SW
        S.mem[(S.R3 + (-880))] = S.R0
        -- 0x00016fc8 JAL
        S.pc = 0x16b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fc0] = 3

EsoDoom.AotBlocks[0x16fcc] = function(S)
        -- 0x00016fcc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016fd0 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fcc] = 2

EsoDoom.AotBlocks[0x16fd4] = function(S)
        -- 0x00016fd4 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016fd8 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fd4] = 2

EsoDoom.AotBlocks[0x16fdc] = function(S)
        -- 0x00016fdc ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00016fe0 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fdc] = 2

EsoDoom.AotBlocks[0x16fe4] = function(S)
        -- 0x00016fe4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00016fe8 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fe4] = 2

EsoDoom.AotBlocks[0x16fec] = function(S)
        -- 0x00016fec ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00016ff0 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16fec] = 2

EsoDoom.AotBlocks[0x16ff4] = function(S)
        -- 0x00016ff4 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00016ff8 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16ff4] = 2

EsoDoom.AotBlocks[0x16ff8] = function(S)
        -- 0x00016ff8 JAL
        S.pc = 0x16d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x16ff8] = 1

EsoDoom.AotBlocks[0x16ffc] = function(S)
        -- 0x00016ffc ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00017000 SLLI
        S.R5 = BitAnd((S.R6 * 32), 0xFFFFFFFF)
        -- 0x00017004 LUI
        S.R10 = 0x6b000
        -- 0x00017008 LUI
        S.R29 = 0x38e39000
        -- 0x0001700c LW
        S.R7 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00017010 ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00017014 SLLI
        S.R6 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00017018 ADDI
        S.R10 = BitAnd((S.R10 + (-704)), 0xFFFFFFFF)
        -- 0x0001701c ADDI
        S.R29 = BitAnd((S.R29 + (-455)), 0xFFFFFFFF)
        -- 0x00017020 ADDI
        S.R30 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00017024 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017028 JAL
        S.pc = 0x17078
        return
end
EsoDoom.AotBlockInsnCounts[0x16ffc] = 12

EsoDoom.AotBlocks[0x1702c] = function(S)
        -- 0x0001702c ADD
        S.R8 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x00017030 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x00017034 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00017038 ADD
        S.R8 = BitAnd((S.R17 + S.R8), 0xFFFFFFFF)
        -- 0x0001703c LW
        S.R8 = S.mem[(S.R8 + (0))] or 0
        -- 0x00017040 BEQ
        if S.R8 == S.R0 then S.pc = 0x17058 else S.pc = 0x17044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1702c] = 6

EsoDoom.AotBlocks[0x17044] = function(S)
        -- 0x00017044 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x17048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17044] = 1

EsoDoom.AotBlocks[0x17048] = function(S)
        -- 0x00017048 LW
        S.R13 = S.mem[(S.R5 + (156))] or 0
        -- 0x0001704c BEQ
        if S.R13 == S.R0 then S.pc = 0x16ed8 else S.pc = 0x17050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17048] = 2

EsoDoom.AotBlocks[0x17050] = function(S)
        -- 0x00017050 LW
        S.R13 = S.mem[(S.R5 + (56))] or 0
        -- 0x00017054 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x17058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17050] = 2

EsoDoom.AotBlocks[0x17058] = function(S)
        -- 0x00017058 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0001705c ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00017060 MULHU
        S.R13 = math.floor((S.R15 * S.R29) / 0x100000000)
        -- 0x00017064 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00017068 SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001706c ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00017070 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00017074 BEQ
        if S.R15 == S.R16 then S.pc = 0x170b0 else S.pc = 0x17078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17058] = 8

EsoDoom.AotBlocks[0x17078] = function(S)
        -- 0x00017078 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0001707c ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00017080 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017084 BEQ
        if S.R13 == S.R30 then S.pc = 0x17058 else S.pc = 0x17088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17078] = 4

EsoDoom.AotBlocks[0x17088] = function(S)
        -- 0x00017088 ADDI
        S.R8 = BitAnd((S.R13 + (-5)), 0xFFFFFFFF)
        -- 0x0001708c BLTU
        if S.R31 < S.R8 then S.pc = 0x1702c else S.pc = 0x17090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17088] = 2

EsoDoom.AotBlocks[0x17090] = function(S)
        -- 0x00017090 BNE
        if S.R28 ~= S.R0 then S.pc = 0x17098 else S.pc = 0x17094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17090] = 1

EsoDoom.AotBlocks[0x17094] = function(S)
        -- 0x00017094 BEQ
        if S.R7 == S.R0 then S.pc = 0x17058 else S.pc = 0x17098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17094] = 1

EsoDoom.AotBlocks[0x17098] = function(S)
        -- 0x00017098 ADD
        S.R13 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x0001709c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000170a0 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x000170a4 LW
        S.R13 = S.mem[(S.R13 + (128))] or 0
        -- 0x000170a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16ed8 else S.pc = 0x170ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x17098] = 5

EsoDoom.AotBlocks[0x170ac] = function(S)
        -- 0x000170ac JAL
        S.pc = 0x17058
        return
end
EsoDoom.AotBlockInsnCounts[0x170ac] = 1

EsoDoom.AotBlocks[0x170b0] = function(S)
        -- 0x000170b0 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000170b4 JAL
        S.pc = 0x16ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x170b0] = 2

EsoDoom.AotBlocks[0x170b8] = function(S)
        -- 0x000170b8 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000170bc JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170b8] = 2

EsoDoom.AotBlocks[0x170c0] = function(S)
        -- 0x000170c0 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000170c4 JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170c0] = 2

EsoDoom.AotBlocks[0x170c8] = function(S)
        -- 0x000170c8 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000170cc JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170c8] = 2

EsoDoom.AotBlocks[0x170d0] = function(S)
        -- 0x000170d0 ADDI
        S.R16 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000170d4 JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170d0] = 2

EsoDoom.AotBlocks[0x170d8] = function(S)
        -- 0x000170d8 ADDI
        S.R16 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000170dc JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170d8] = 2

EsoDoom.AotBlocks[0x170e0] = function(S)
        -- 0x000170e0 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000170e4 JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170e0] = 2

EsoDoom.AotBlocks[0x170e8] = function(S)
        -- 0x000170e8 ADDI
        S.R16 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000170ec JAL
        S.pc = 0x16f70
        return
end
EsoDoom.AotBlockInsnCounts[0x170e8] = 2

EsoDoom.AotBlocks[0x170f0] = function(S)
        -- 0x000170f0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000170f4 JAL
        S.pc = 0x167bc
        return
end
EsoDoom.AotBlockInsnCounts[0x170f0] = 2

EsoDoom.AotBlocks[0x170f8] = function(S)
        -- 0x000170f8 LUI
        S.R10 = 0x67000
        -- 0x000170fc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00017100 ADDI
        S.R10 = BitAnd((S.R10 + (-1896)), 0xFFFFFFFF)
        -- 0x00017104 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00017108 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001710c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00017110 JAL
        S.R1 = 0x17114
        S.pc = 0x3acb0
        return
end
EsoDoom.AotBlockInsnCounts[0x170f8] = 7

EsoDoom.AotBlocks[0x17114] = function(S)
        -- 0x00017114 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00017118 SW
        S.mem[(S.R3 + (400))] = S.R10
        -- 0x0001711c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017120 BEQ
        if S.R14 == S.R15 then S.pc = 0x17274 else S.pc = 0x17124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17114] = 4

EsoDoom.AotBlocks[0x17124] = function(S)
        -- 0x00017124 LW
        S.R12 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00017128 LW
        S.R14 = S.mem[(S.R3 + (-1764))] or 0
        -- 0x0001712c SW
        S.mem[(S.R3 + (-784))] = S.R12
        -- 0x00017130 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1713c else S.pc = 0x17134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17124] = 4

EsoDoom.AotBlocks[0x17134] = function(S)
        -- 0x00017134 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017138 SW
        S.mem[(S.R3 + (-1764))] = S.R14
        -- 0x0001713c LUI
        S.R14 = 0x498000
        -- 0x00017140 LUI
        S.R8 = 0x498000
        -- 0x00017144 ADDI
        S.R14 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x00017148 ADDI
        S.R8 = BitAnd((S.R8 + (-172)), 0xFFFFFFFF)
        -- 0x0001714c LUI
        S.R13 = 0x498000
        -- 0x00017150 SW
        S.mem[(S.R3 + (-712))] = S.R0
        -- 0x00017154 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00017158 ADDI
        S.R15 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x0001715c ADDI
        S.R13 = BitAnd((S.R13 + (980)), 0xFFFFFFFF)
        -- 0x00017160 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017164 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017168 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0001716c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00017170 BEQ
        if S.R12 == S.R0 then S.pc = 0x17184 else S.pc = 0x17174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17134] = 16

EsoDoom.AotBlocks[0x1713c] = function(S)
        -- 0x0001713c LUI
        S.R14 = 0x498000
        -- 0x00017140 LUI
        S.R8 = 0x498000
        -- 0x00017144 ADDI
        S.R14 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x00017148 ADDI
        S.R8 = BitAnd((S.R8 + (-172)), 0xFFFFFFFF)
        -- 0x0001714c LUI
        S.R13 = 0x498000
        -- 0x00017150 SW
        S.mem[(S.R3 + (-712))] = S.R0
        -- 0x00017154 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00017158 ADDI
        S.R15 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x0001715c ADDI
        S.R13 = BitAnd((S.R13 + (980)), 0xFFFFFFFF)
        -- 0x00017160 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017164 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017168 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0001716c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00017170 BEQ
        if S.R12 == S.R0 then S.pc = 0x17184 else S.pc = 0x17174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1713c] = 14

EsoDoom.AotBlocks[0x17164] = function(S)
        -- 0x00017164 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017168 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0001716c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00017170 BEQ
        if S.R12 == S.R0 then S.pc = 0x17184 else S.pc = 0x17174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17164] = 4

EsoDoom.AotBlocks[0x17174] = function(S)
        -- 0x00017174 LW
        S.R12 = S.mem[(S.R15 + (-100))] or 0
        -- 0x00017178 BNE
        if S.R12 ~= S.R10 then S.pc = 0x17184 else S.pc = 0x1717c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17174] = 2

EsoDoom.AotBlocks[0x1717c] = function(S)
        -- 0x0001717c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017180 SW
        S.mem[(S.R15 + (-100))] = S.R12
        -- 0x00017184 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00017188 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0001718c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00017190 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00017194 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00017198 ADDI
        S.R15 = BitAnd((S.R15 + (288)), 0xFFFFFFFF)
        -- 0x0001719c BNE
        if S.R14 ~= S.R11 then S.pc = 0x17164 else S.pc = 0x171a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1717c] = 9

EsoDoom.AotBlocks[0x17184] = function(S)
        -- 0x00017184 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00017188 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0001718c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00017190 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00017194 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00017198 ADDI
        S.R15 = BitAnd((S.R15 + (288)), 0xFFFFFFFF)
        -- 0x0001719c BNE
        if S.R14 ~= S.R11 then S.pc = 0x17164 else S.pc = 0x171a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17184] = 7

EsoDoom.AotBlocks[0x171a0] = function(S)
        -- 0x000171a0 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000171a4 LW
        S.R11 = S.mem[(S.R3 + (-728))] or 0
        -- 0x000171a8 LW
        S.R10 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000171ac ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000171b0 JAL
        S.R1 = 0x171b4
        S.pc = 0x34a68
        return
end
EsoDoom.AotBlockInsnCounts[0x171a0] = 5

EsoDoom.AotBlocks[0x171b4] = function(S)
        -- 0x000171b4 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000171b8 SW
        S.mem[(S.R3 + (-780))] = S.R14
        -- 0x000171bc SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000171c0 JAL
        S.R1 = 0x171c4
        S.pc = 0x4b160
        return
end
EsoDoom.AotBlockInsnCounts[0x171b4] = 4

EsoDoom.AotBlocks[0x171c4] = function(S)
        -- 0x000171c4 LUI
        S.R10 = 0x498000
        -- 0x000171c8 ADDI
        S.R12 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000171cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000171d0 ADDI
        S.R10 = BitAnd((S.R10 + (-1924)), 0xFFFFFFFF)
        -- 0x000171d4 JAL
        S.R1 = 0x171d8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x171c4] = 5

EsoDoom.AotBlocks[0x171c8] = function(S)
        -- 0x000171c8 ADDI
        S.R12 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000171cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000171d0 ADDI
        S.R10 = BitAnd((S.R10 + (-1924)), 0xFFFFFFFF)
        -- 0x000171d4 JAL
        S.R1 = 0x171d8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x171c8] = 4

EsoDoom.AotBlocks[0x171d8] = function(S)
        -- 0x000171d8 LUI
        S.R15 = 0x498000
        -- 0x000171dc LUI
        S.R10 = 0x498000
        -- 0x000171e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x000171e4 ADDI
        S.R10 = BitAnd((S.R10 + (-2044)), 0xFFFFFFFF)
        -- 0x000171e8 ADDI
        S.R12 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x000171ec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000171f0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000171f4 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000171f8 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000171fc SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00017200 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00017204 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00017208 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x0001720c SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00017210 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00017214 SW
        S.mem[(S.R3 + (-896))] = S.R0
        -- 0x00017218 SW
        S.mem[(S.R3 + (-892))] = S.R0
        -- 0x0001721c SW
        S.mem[(S.R3 + (-888))] = S.R0
        -- 0x00017220 SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00017224 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x00017228 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x0001722c SW
        S.mem[(S.R3 + (-744))] = S.R0
        -- 0x00017230 SW
        S.mem[(S.R3 + (-740))] = S.R0
        -- 0x00017234 JAL
        S.R1 = 0x17238
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x171d8] = 24

EsoDoom.AotBlocks[0x17238] = function(S)
        -- 0x00017238 LW
        S.R15 = S.mem[(S.R3 + (-840))] or 0
        -- 0x0001723c BEQ
        if S.R15 == S.R0 then S.pc = 0x17260 else S.pc = 0x17240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17238] = 2

EsoDoom.AotBlocks[0x17240] = function(S)
        -- 0x00017240 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00017244 LUI
        S.R14 = 0x67000
        -- 0x00017248 ADDI
        S.R14 = BitAnd((S.R14 + (-1888)), 0xFFFFFFFF)
        -- 0x0001724c SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00017250 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017254 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00017258 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001725c SW
        S.mem[(S.R8 + (224))] = S.R14
        -- 0x00017260 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017264 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017268 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001726c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00017270 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17240] = 13

EsoDoom.AotBlocks[0x17260] = function(S)
        -- 0x00017260 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017264 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017268 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001726c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00017270 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17260] = 5

EsoDoom.AotBlocks[0x17274] = function(S)
        -- 0x00017274 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00017278 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001727c ADDI
        S.R15 = BitAnd((S.R15 + (-8)), 0xFFFFFFFF)
        -- 0x00017280 BLTU
        if S.R14 < S.R15 then S.pc = 0x17124 else S.pc = 0x17284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17274] = 4

EsoDoom.AotBlocks[0x17284] = function(S)
        -- 0x00017284 LW
        S.R15 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00017288 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0001728c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x172a4 else S.pc = 0x17290 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17284] = 3

EsoDoom.AotBlocks[0x17290] = function(S)
        -- 0x00017290 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017294 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x172b8 else S.pc = 0x17298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17290] = 2

EsoDoom.AotBlocks[0x17298] = function(S)
        -- 0x00017298 LUI
        S.R10 = 0x67000
        -- 0x0001729c ADDI
        S.R10 = BitAnd((S.R10 + (-1912)), 0xFFFFFFFF)
        -- 0x000172a0 JAL
        S.pc = 0x172ac
        return
end
EsoDoom.AotBlockInsnCounts[0x17298] = 3

EsoDoom.AotBlocks[0x172a4] = function(S)
        -- 0x000172a4 LUI
        S.R10 = 0x67000
        -- 0x000172a8 ADDI
        S.R10 = BitAnd((S.R10 + (-1920)), 0xFFFFFFFF)
        -- 0x000172ac JAL
        S.R1 = 0x172b0
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x172a4] = 3

EsoDoom.AotBlocks[0x172ac] = function(S)
        -- 0x000172ac JAL
        S.R1 = 0x172b0
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x172ac] = 1

EsoDoom.AotBlocks[0x172b0] = function(S)
        -- 0x000172b0 SW
        S.mem[(S.R3 + (396))] = S.R10
        -- 0x000172b4 JAL
        S.pc = 0x17124
        return
end
EsoDoom.AotBlockInsnCounts[0x172b0] = 2

EsoDoom.AotBlocks[0x172b8] = function(S)
        -- 0x000172b8 LUI
        S.R10 = 0x67000
        -- 0x000172bc ADDI
        S.R10 = BitAnd((S.R10 + (-1904)), 0xFFFFFFFF)
        -- 0x000172c0 JAL
        S.pc = 0x172ac
        return
end
EsoDoom.AotBlockInsnCounts[0x172b8] = 3

EsoDoom.AotBlocks[0x172c4] = function(S)
        -- 0x000172c4 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000172c8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000172cc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000172d0 LW
        S.R15 = S.mem[(S.R3 + (-836))] or 0
        -- 0x000172d4 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000172d8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x17318 else S.pc = 0x172dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x172c4] = 6

EsoDoom.AotBlocks[0x172dc] = function(S)
        -- 0x000172dc LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000172e0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x173d4 else S.pc = 0x172e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x172dc] = 2

EsoDoom.AotBlocks[0x172e4] = function(S)
        -- 0x000172e4 LW
        S.R14 = S.mem[(S.R3 + (-1500))] or 0
        -- 0x000172e8 LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x000172ec BEQ
        if S.R12 == S.R14 then S.pc = 0x17404 else S.pc = 0x172f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x172e4] = 3

EsoDoom.AotBlocks[0x172f0] = function(S)
        -- 0x000172f0 LW
        S.R14 = S.mem[(S.R3 + (-708))] or 0
        -- 0x000172f4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000172f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17418 else S.pc = 0x172fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x172f0] = 3

EsoDoom.AotBlocks[0x172fc] = function(S)
        -- 0x000172fc LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00017300 BEQ
        if S.R15 == S.R0 then S.pc = 0x17418 else S.pc = 0x17304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x172fc] = 2

EsoDoom.AotBlocks[0x17304] = function(S)
        -- 0x00017304 JAL
        S.R1 = 0x17308
        S.pc = 0x1ebf8
        return
end
EsoDoom.AotBlockInsnCounts[0x17304] = 1

EsoDoom.AotBlocks[0x17308] = function(S)
        -- 0x00017308 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001730c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017310 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17308] = 4

EsoDoom.AotBlocks[0x17318] = function(S)
        -- 0x00017318 LW
        S.R13 = S.mem[(S.R3 + (-708))] or 0
        -- 0x0001731c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00017320 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17334 else S.pc = 0x17324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17318] = 3

EsoDoom.AotBlocks[0x17324] = function(S)
        -- 0x00017324 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00017328 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17658 else S.pc = 0x1732c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17324] = 2

EsoDoom.AotBlocks[0x1732c] = function(S)
        -- 0x0001732c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017330 BEQ
        if S.R14 == S.R15 then S.pc = 0x17658 else S.pc = 0x17334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1732c] = 2

EsoDoom.AotBlocks[0x17334] = function(S)
        -- 0x00017334 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017338 BEQ
        if S.R14 == S.R15 then S.pc = 0x17464 else S.pc = 0x1733c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17334] = 2

EsoDoom.AotBlocks[0x1733c] = function(S)
        -- 0x0001733c LW
        S.R14 = S.mem[(S.R3 + (-840))] or 0
        -- 0x00017340 LW
        S.R15 = S.mem[(S.R16 + (0))] or 0
        -- 0x00017344 BEQ
        if S.R14 == S.R0 then S.pc = 0x17390 else S.pc = 0x17348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1733c] = 3

EsoDoom.AotBlocks[0x17348] = function(S)
        -- 0x00017348 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001734c BEQ
        if S.R15 == S.R14 then S.pc = 0x17488 else S.pc = 0x17350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17348] = 2

EsoDoom.AotBlocks[0x17350] = function(S)
        -- 0x00017350 BEQ
        if S.R15 == S.R0 then S.pc = 0x17394 else S.pc = 0x17354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17350] = 1

EsoDoom.AotBlocks[0x17354] = function(S)
        -- 0x00017354 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017358 BEQ
        if S.R15 == S.R14 then S.pc = 0x17664 else S.pc = 0x1735c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17354] = 2

EsoDoom.AotBlocks[0x1735c] = function(S)
        -- 0x0001735c BLTU
        if S.R14 < S.R15 then S.pc = 0x17380 else S.pc = 0x17360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1735c] = 1

EsoDoom.AotBlocks[0x17360] = function(S)
        -- 0x00017360 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017364 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00017368 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17380 else S.pc = 0x1736c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17360] = 3

EsoDoom.AotBlocks[0x1736c] = function(S)
        -- 0x0001736c LUI
        S.R14 = 0x498000
        -- 0x00017370 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017374 ADDI
        S.R14 = BitAnd((S.R14 + (-1924)), 0xFFFFFFFF)
        -- 0x00017378 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001737c SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00017380 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017384 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017388 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001738c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1736c] = 9

EsoDoom.AotBlocks[0x17380] = function(S)
        -- 0x00017380 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017384 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017388 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001738c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17380] = 4

EsoDoom.AotBlocks[0x17384] = function(S)
        -- 0x00017384 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017388 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001738c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17384] = 3

EsoDoom.AotBlocks[0x17390] = function(S)
        -- 0x00017390 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1744c else S.pc = 0x17394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17390] = 1

EsoDoom.AotBlocks[0x17394] = function(S)
        -- 0x00017394 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017398 LW
        S.R14 = S.mem[(S.R3 + (-588))] or 0
        -- 0x0001739c BEQ
        if S.R15 == S.R14 then S.pc = 0x1747c else S.pc = 0x173a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17394] = 3

EsoDoom.AotBlocks[0x173a0] = function(S)
        -- 0x000173a0 LW
        S.R14 = S.mem[(S.R3 + (-592))] or 0
        -- 0x000173a4 BEQ
        if S.R15 == S.R14 then S.pc = 0x1764c else S.pc = 0x173a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173a0] = 2

EsoDoom.AotBlocks[0x173a8] = function(S)
        -- 0x000173a8 LW
        S.R14 = S.mem[(S.R3 + (-1492))] or 0
        -- 0x000173ac BEQ
        if S.R15 == S.R14 then S.pc = 0x17760 else S.pc = 0x173b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173a8] = 2

EsoDoom.AotBlocks[0x173b0] = function(S)
        -- 0x000173b0 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000173b4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17308 else S.pc = 0x173b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x173b0] = 2

EsoDoom.AotBlocks[0x173b8] = function(S)
        -- 0x000173b8 LUI
        S.R14 = 0x498000
        -- 0x000173bc ADDI
        S.R14 = BitAnd((S.R14 + (-1924)), 0xFFFFFFFF)
        -- 0x000173c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000173c4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000173c8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000173cc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x000173d0 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x173b8] = 7

EsoDoom.AotBlocks[0x173d4] = function(S)
        -- 0x000173d4 LW
        S.R12 = S.mem[(S.R3 + (-708))] or 0
        -- 0x000173d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x000173dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x17418 else S.pc = 0x173e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173d4] = 3

EsoDoom.AotBlocks[0x173e0] = function(S)
        -- 0x000173e0 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000173e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x17418 else S.pc = 0x173e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173e0] = 2

EsoDoom.AotBlocks[0x173e8] = function(S)
        -- 0x000173e8 ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x000173ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000173f0 BLTU
        if S.R15 < S.R14 then S.pc = 0x17380 else S.pc = 0x173f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173e8] = 3

EsoDoom.AotBlocks[0x173f4] = function(S)
        -- 0x000173f4 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x000173f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17304 else S.pc = 0x173fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x173f4] = 2

EsoDoom.AotBlocks[0x173fc] = function(S)
        -- 0x000173fc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017400 JAL
        S.pc = 0x17384
        return
end
EsoDoom.AotBlockInsnCounts[0x173fc] = 2

EsoDoom.AotBlocks[0x17404] = function(S)
        -- 0x00017404 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17708 else S.pc = 0x17408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17404] = 1

EsoDoom.AotBlocks[0x17408] = function(S)
        -- 0x00017408 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0001740c BEQ
        if S.R15 == S.R0 then S.pc = 0x17708 else S.pc = 0x17410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17408] = 2

EsoDoom.AotBlocks[0x17410] = function(S)
        -- 0x00017410 LW
        S.R15 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00017414 BEQ
        if S.R15 == S.R0 then S.pc = 0x172fc else S.pc = 0x17418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17410] = 2

EsoDoom.AotBlocks[0x17418] = function(S)
        -- 0x00017418 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001741c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00017420 JAL
        S.R1 = 0x17424
        S.pc = 0x1b174
        return
end
EsoDoom.AotBlockInsnCounts[0x17418] = 3

EsoDoom.AotBlocks[0x17424] = function(S)
        -- 0x00017424 BNE
        if S.R10 ~= S.R0 then S.pc = 0x17308 else S.pc = 0x17428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17424] = 1

EsoDoom.AotBlocks[0x17428] = function(S)
        -- 0x00017428 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001742c JAL
        S.R1 = 0x17430
        S.pc = 0x42364
        return
end
EsoDoom.AotBlockInsnCounts[0x17428] = 2

EsoDoom.AotBlocks[0x17430] = function(S)
        -- 0x00017430 BNE
        if S.R10 ~= S.R0 then S.pc = 0x17308 else S.pc = 0x17434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17430] = 1

EsoDoom.AotBlocks[0x17434] = function(S)
        -- 0x00017434 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017438 JAL
        S.R1 = 0x1743c
        S.pc = 0x10b40
        return
end
EsoDoom.AotBlockInsnCounts[0x17434] = 2

EsoDoom.AotBlocks[0x1743c] = function(S)
        -- 0x0001743c BNE
        if S.R10 ~= S.R0 then S.pc = 0x17308 else S.pc = 0x17440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1743c] = 1

EsoDoom.AotBlocks[0x17440] = function(S)
        -- 0x00017440 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00017444 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017448 JAL
        S.pc = 0x17334
        return
end
EsoDoom.AotBlockInsnCounts[0x17440] = 3

EsoDoom.AotBlocks[0x1744c] = function(S)
        -- 0x0001744c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017450 BEQ
        if S.R15 == S.R14 then S.pc = 0x17664 else S.pc = 0x17454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1744c] = 2

EsoDoom.AotBlocks[0x17454] = function(S)
        -- 0x00017454 BLTU
        if S.R14 < S.R15 then S.pc = 0x17380 else S.pc = 0x17458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17454] = 1

EsoDoom.AotBlocks[0x17458] = function(S)
        -- 0x00017458 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001745c BNE
        if S.R15 ~= S.R14 then S.pc = 0x17498 else S.pc = 0x17460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17458] = 2

EsoDoom.AotBlocks[0x17460] = function(S)
        -- 0x00017460 JAL
        S.pc = 0x17360
        return
end
EsoDoom.AotBlockInsnCounts[0x17460] = 1

EsoDoom.AotBlocks[0x17464] = function(S)
        -- 0x00017464 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00017468 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0001746c JAL
        S.R1 = 0x17470
        S.pc = 0x152ec
        return
end
EsoDoom.AotBlockInsnCounts[0x17464] = 3

EsoDoom.AotBlocks[0x17470] = function(S)
        -- 0x00017470 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017474 BEQ
        if S.R10 == S.R0 then S.pc = 0x1733c else S.pc = 0x17478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17470] = 2

EsoDoom.AotBlocks[0x17478] = function(S)
        -- 0x00017478 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x17478] = 1

EsoDoom.AotBlocks[0x1747c] = function(S)
        -- 0x0001747c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017480 SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x00017484 JAL
        S.pc = 0x173a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1747c] = 3

EsoDoom.AotBlocks[0x17488] = function(S)
        -- 0x00017488 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0001748c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17494 else S.pc = 0x17490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17488] = 2

EsoDoom.AotBlocks[0x17490] = function(S)
        -- 0x00017490 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00017494 SW
        S.mem[(S.R3 + (-844))] = S.R15
        -- 0x00017498 LUI
        S.R15 = 0x498000
        -- 0x0001749c ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x000174a0 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x000174a4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000174a8 LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x000174ac LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x000174b0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000174b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x174cc else S.pc = 0x174b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17490] = 10

EsoDoom.AotBlocks[0x17494] = function(S)
        -- 0x00017494 SW
        S.mem[(S.R3 + (-844))] = S.R15
        -- 0x00017498 LUI
        S.R15 = 0x498000
        -- 0x0001749c ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x000174a0 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x000174a4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000174a8 LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x000174ac LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x000174b0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000174b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x174cc else S.pc = 0x174b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17494] = 9

EsoDoom.AotBlocks[0x17498] = function(S)
        -- 0x00017498 LUI
        S.R15 = 0x498000
        -- 0x0001749c ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x000174a0 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x000174a4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000174a8 LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x000174ac LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x000174b0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000174b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x174cc else S.pc = 0x174b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17498] = 8

EsoDoom.AotBlocks[0x174a4] = function(S)
        -- 0x000174a4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000174a8 LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x000174ac LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x000174b0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000174b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x174cc else S.pc = 0x174b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174a4] = 5

EsoDoom.AotBlocks[0x174b8] = function(S)
        -- 0x000174b8 BEQ
        if S.R12 == S.R0 then S.pc = 0x174cc else S.pc = 0x174bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x174b8] = 1

EsoDoom.AotBlocks[0x174bc] = function(S)
        -- 0x000174bc BEQ
        if S.R13 == S.R0 then S.pc = 0x17778 else S.pc = 0x174c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174bc] = 1

EsoDoom.AotBlocks[0x174c0] = function(S)
        -- 0x000174c0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x174cc else S.pc = 0x174c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174c0] = 1

EsoDoom.AotBlocks[0x174c4] = function(S)
        -- 0x000174c4 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000174c8 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000174cc LW
        S.R17 = S.mem[(S.R15 + (8))] or 0
        -- 0x000174d0 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000174d4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000174d8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000174dc BNE
        if S.R17 ~= S.R0 then S.pc = 0x174f4 else S.pc = 0x174e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174c4] = 7

EsoDoom.AotBlocks[0x174cc] = function(S)
        -- 0x000174cc LW
        S.R17 = S.mem[(S.R15 + (8))] or 0
        -- 0x000174d0 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000174d4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000174d8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000174dc BNE
        if S.R17 ~= S.R0 then S.pc = 0x174f4 else S.pc = 0x174e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174cc] = 5

EsoDoom.AotBlocks[0x174d4] = function(S)
        -- 0x000174d4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000174d8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000174dc BNE
        if S.R17 ~= S.R0 then S.pc = 0x174f4 else S.pc = 0x174e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174d4] = 3

EsoDoom.AotBlocks[0x174e0] = function(S)
        -- 0x000174e0 BEQ
        if S.R12 == S.R0 then S.pc = 0x174f4 else S.pc = 0x174e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174e0] = 1

EsoDoom.AotBlocks[0x174e4] = function(S)
        -- 0x000174e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000174e8 BEQ
        if S.R13 == S.R12 then S.pc = 0x1779c else S.pc = 0x174ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x174e4] = 2

EsoDoom.AotBlocks[0x174ec] = function(S)
        -- 0x000174ec BNE
        if S.R11 ~= S.R12 then S.pc = 0x174f4 else S.pc = 0x174f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174ec] = 1

EsoDoom.AotBlocks[0x174f0] = function(S)
        -- 0x000174f0 SW
        S.mem[(S.R3 + (-848))] = S.R11
        -- 0x000174f4 LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x000174f8 SW
        S.mem[(S.R15 + (8))] = S.R10
        -- 0x000174fc ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00017500 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x00017504 BNE
        if S.R17 ~= S.R0 then S.pc = 0x17520 else S.pc = 0x17508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174f0] = 6

EsoDoom.AotBlocks[0x174f4] = function(S)
        -- 0x000174f4 LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x000174f8 SW
        S.mem[(S.R15 + (8))] = S.R10
        -- 0x000174fc ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00017500 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x00017504 BNE
        if S.R17 ~= S.R0 then S.pc = 0x17520 else S.pc = 0x17508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174f4] = 5

EsoDoom.AotBlocks[0x17508] = function(S)
        -- 0x00017508 BEQ
        if S.R12 == S.R0 then S.pc = 0x17520 else S.pc = 0x1750c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17508] = 1

EsoDoom.AotBlocks[0x1750c] = function(S)
        -- 0x0001750c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017510 BEQ
        if S.R13 == S.R12 then S.pc = 0x17790 else S.pc = 0x17514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1750c] = 2

EsoDoom.AotBlocks[0x17514] = function(S)
        -- 0x00017514 BNE
        if S.R11 ~= S.R12 then S.pc = 0x17520 else S.pc = 0x17518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17514] = 1

EsoDoom.AotBlocks[0x17518] = function(S)
        -- 0x00017518 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001751c SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017520 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00017524 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x00017528 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0001752c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 3), 0xFFFFFFFF)
        -- 0x00017530 BNE
        if S.R17 ~= S.R0 then S.pc = 0x1754c else S.pc = 0x17534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17518] = 7

EsoDoom.AotBlocks[0x17520] = function(S)
        -- 0x00017520 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00017524 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x00017528 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0001752c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 3), 0xFFFFFFFF)
        -- 0x00017530 BNE
        if S.R17 ~= S.R0 then S.pc = 0x1754c else S.pc = 0x17534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17520] = 5

EsoDoom.AotBlocks[0x17534] = function(S)
        -- 0x00017534 BEQ
        if S.R12 == S.R0 then S.pc = 0x1754c else S.pc = 0x17538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17534] = 1

EsoDoom.AotBlocks[0x17538] = function(S)
        -- 0x00017538 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001753c BEQ
        if S.R13 == S.R12 then S.pc = 0x177b4 else S.pc = 0x17540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17538] = 2

EsoDoom.AotBlocks[0x17540] = function(S)
        -- 0x00017540 BNE
        if S.R11 ~= S.R12 then S.pc = 0x1754c else S.pc = 0x17544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17540] = 1

EsoDoom.AotBlocks[0x17544] = function(S)
        -- 0x00017544 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017548 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x0001754c LW
        S.R17 = S.mem[(S.R15 + (20))] or 0
        -- 0x00017550 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x00017554 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x00017558 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x0001755c BNE
        if S.R17 ~= S.R0 then S.pc = 0x17578 else S.pc = 0x17560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17544] = 7

EsoDoom.AotBlocks[0x1754c] = function(S)
        -- 0x0001754c LW
        S.R17 = S.mem[(S.R15 + (20))] or 0
        -- 0x00017550 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x00017554 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x00017558 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x0001755c BNE
        if S.R17 ~= S.R0 then S.pc = 0x17578 else S.pc = 0x17560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1754c] = 5

EsoDoom.AotBlocks[0x17560] = function(S)
        -- 0x00017560 BEQ
        if S.R12 == S.R0 then S.pc = 0x17578 else S.pc = 0x17564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17560] = 1

EsoDoom.AotBlocks[0x17564] = function(S)
        -- 0x00017564 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00017568 BEQ
        if S.R13 == S.R12 then S.pc = 0x177cc else S.pc = 0x1756c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17564] = 2

EsoDoom.AotBlocks[0x1756c] = function(S)
        -- 0x0001756c BNE
        if S.R11 ~= S.R12 then S.pc = 0x17578 else S.pc = 0x17570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1756c] = 1

EsoDoom.AotBlocks[0x17570] = function(S)
        -- 0x00017570 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017574 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017578 LW
        S.R17 = S.mem[(S.R15 + (24))] or 0
        -- 0x0001757c SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00017580 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x00017584 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00017588 BNE
        if S.R17 ~= S.R0 then S.pc = 0x175a4 else S.pc = 0x1758c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17570] = 7

EsoDoom.AotBlocks[0x17578] = function(S)
        -- 0x00017578 LW
        S.R17 = S.mem[(S.R15 + (24))] or 0
        -- 0x0001757c SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00017580 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x00017584 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00017588 BNE
        if S.R17 ~= S.R0 then S.pc = 0x175a4 else S.pc = 0x1758c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17578] = 5

EsoDoom.AotBlocks[0x1758c] = function(S)
        -- 0x0001758c BEQ
        if S.R12 == S.R0 then S.pc = 0x175a4 else S.pc = 0x17590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1758c] = 1

EsoDoom.AotBlocks[0x17590] = function(S)
        -- 0x00017590 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00017594 BEQ
        if S.R13 == S.R12 then S.pc = 0x17784 else S.pc = 0x17598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17590] = 2

EsoDoom.AotBlocks[0x17598] = function(S)
        -- 0x00017598 BNE
        if S.R11 ~= S.R12 then S.pc = 0x175a4 else S.pc = 0x1759c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17598] = 1

EsoDoom.AotBlocks[0x1759c] = function(S)
        -- 0x0001759c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000175a0 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000175a4 LW
        S.R17 = S.mem[(S.R15 + (28))] or 0
        -- 0x000175a8 SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x000175ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x40)
        -- 0x000175b0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 6), 0xFFFFFFFF)
        -- 0x000175b4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x175d0 else S.pc = 0x175b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1759c] = 7

EsoDoom.AotBlocks[0x175a4] = function(S)
        -- 0x000175a4 LW
        S.R17 = S.mem[(S.R15 + (28))] or 0
        -- 0x000175a8 SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x000175ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x40)
        -- 0x000175b0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 6), 0xFFFFFFFF)
        -- 0x000175b4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x175d0 else S.pc = 0x175b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175a4] = 5

EsoDoom.AotBlocks[0x175b8] = function(S)
        -- 0x000175b8 BEQ
        if S.R12 == S.R0 then S.pc = 0x175d0 else S.pc = 0x175bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x175b8] = 1

EsoDoom.AotBlocks[0x175bc] = function(S)
        -- 0x000175bc ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000175c0 BEQ
        if S.R13 == S.R12 then S.pc = 0x177c0 else S.pc = 0x175c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175bc] = 2

EsoDoom.AotBlocks[0x175c4] = function(S)
        -- 0x000175c4 BNE
        if S.R11 ~= S.R12 then S.pc = 0x175d0 else S.pc = 0x175c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175c4] = 1

EsoDoom.AotBlocks[0x175c8] = function(S)
        -- 0x000175c8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000175cc SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000175d0 SW
        S.mem[(S.R15 + (28))] = S.R10
        -- 0x000175d4 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x000175d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000175dc SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 7), 0xFFFFFFFF)
        -- 0x000175e0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x175fc else S.pc = 0x175e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175c8] = 7

EsoDoom.AotBlocks[0x175d0] = function(S)
        -- 0x000175d0 SW
        S.mem[(S.R15 + (28))] = S.R10
        -- 0x000175d4 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x000175d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000175dc SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 7), 0xFFFFFFFF)
        -- 0x000175e0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x175fc else S.pc = 0x175e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175d0] = 5

EsoDoom.AotBlocks[0x175e4] = function(S)
        -- 0x000175e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x175fc else S.pc = 0x175e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175e4] = 1

EsoDoom.AotBlocks[0x175e8] = function(S)
        -- 0x000175e8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000175ec BEQ
        if S.R13 == S.R14 then S.pc = 0x177a8 else S.pc = 0x175f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175e8] = 2

EsoDoom.AotBlocks[0x175f0] = function(S)
        -- 0x000175f0 BNE
        if S.R11 ~= S.R14 then S.pc = 0x175fc else S.pc = 0x175f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175f0] = 1

EsoDoom.AotBlocks[0x175f4] = function(S)
        -- 0x000175f4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000175f8 SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x000175fc SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x00017600 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x00017604 LW
        S.R11 = S.mem[(S.R16 + (12))] or 0
        -- 0x00017608 LW
        S.R14 = S.mem[(S.R16 + (8))] or 0
        -- 0x0001760c ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00017610 LUI
        S.R13 = 0x66666000
        -- 0x00017614 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017618 ADDI
        S.R13 = BitAnd((S.R13 + (1639)), 0xFFFFFFFF)
        -- 0x0001761c MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017620 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00017624 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00017628 MULH
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0001762c MULH
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00017630 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00017634 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x00017638 SW
        S.mem[(S.R3 + (-856))] = S.R14
        -- 0x0001763c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00017640 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00017644 SW
        S.mem[(S.R3 + (-860))] = S.R15
        -- 0x00017648 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x175f4] = 22

EsoDoom.AotBlocks[0x175fc] = function(S)
        -- 0x000175fc SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x00017600 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x00017604 LW
        S.R11 = S.mem[(S.R16 + (12))] or 0
        -- 0x00017608 LW
        S.R14 = S.mem[(S.R16 + (8))] or 0
        -- 0x0001760c ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00017610 LUI
        S.R13 = 0x66666000
        -- 0x00017614 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017618 ADDI
        S.R13 = BitAnd((S.R13 + (1639)), 0xFFFFFFFF)
        -- 0x0001761c MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017620 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00017624 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00017628 MULH
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0001762c MULH
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00017630 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00017634 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x00017638 SW
        S.mem[(S.R3 + (-856))] = S.R14
        -- 0x0001763c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00017640 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00017644 SW
        S.mem[(S.R3 + (-860))] = S.R15
        -- 0x00017648 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x175fc] = 20

EsoDoom.AotBlocks[0x1764c] = function(S)
        -- 0x0001764c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017650 SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x00017654 JAL
        S.pc = 0x173a8
        return
end
EsoDoom.AotBlockInsnCounts[0x1764c] = 3

EsoDoom.AotBlocks[0x17658] = function(S)
        -- 0x00017658 LW
        S.R14 = S.mem[(S.R16 + (0))] or 0
        -- 0x0001765c BNE
        if S.R14 ~= S.R0 then S.pc = 0x173e8 else S.pc = 0x17660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17658] = 2

EsoDoom.AotBlocks[0x17660] = function(S)
        -- 0x00017660 JAL
        S.pc = 0x17304
        return
end
EsoDoom.AotBlockInsnCounts[0x17660] = 1

EsoDoom.AotBlocks[0x17664] = function(S)
        -- 0x00017664 LUI
        S.R13 = 0x498000
        -- 0x00017668 LW
        S.R28 = S.mem[(S.R3 + (-1696))] or 0
        -- 0x0001766c LW
        S.R30 = S.mem[(S.R3 + (-1700))] or 0
        -- 0x00017670 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017674 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00017678 ADDI
        S.R13 = BitAnd((S.R13 + (-2040)), 0xFFFFFFFF)
        -- 0x0001767c ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017680 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017684 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017688 ADDI
        S.R10 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0001768c JAL
        S.pc = 0x176ac
        return
end
EsoDoom.AotBlockInsnCounts[0x17664] = 11

EsoDoom.AotBlocks[0x17690] = function(S)
        -- 0x00017690 BNE
        if S.R30 ~= S.R14 then S.pc = 0x1769c else S.pc = 0x17694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17690] = 1

EsoDoom.AotBlocks[0x17694] = function(S)
        -- 0x00017694 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017698 ADDI
        S.R8 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0001769c SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x000176a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000176a4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000176a8 BEQ
        if S.R14 == S.R10 then S.pc = 0x176e0 else S.pc = 0x176ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x17694] = 6

EsoDoom.AotBlocks[0x1769c] = function(S)
        -- 0x0001769c SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x000176a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000176a4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000176a8 BEQ
        if S.R14 == S.R10 then S.pc = 0x176e0 else S.pc = 0x176ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1769c] = 4

EsoDoom.AotBlocks[0x176ac] = function(S)
        -- 0x000176ac LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x000176b0 SLL
        S.R15 = BitAnd((S.R17 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000176b4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x000176b8 SLTU
        S.R12 = (S.R0 < S.R15) and 1 or 0
        -- 0x000176bc BNE
        if S.R11 ~= S.R0 then S.pc = 0x1769c else S.pc = 0x176c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176ac] = 5

EsoDoom.AotBlocks[0x176b0] = function(S)
        -- 0x000176b0 SLL
        S.R15 = BitAnd((S.R17 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000176b4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x000176b8 SLTU
        S.R12 = (S.R0 < S.R15) and 1 or 0
        -- 0x000176bc BNE
        if S.R11 ~= S.R0 then S.pc = 0x1769c else S.pc = 0x176c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176b0] = 4

EsoDoom.AotBlocks[0x176c0] = function(S)
        -- 0x000176c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x1769c else S.pc = 0x176c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176c0] = 1

EsoDoom.AotBlocks[0x176c4] = function(S)
        -- 0x000176c4 BNE
        if S.R28 ~= S.R14 then S.pc = 0x17690 else S.pc = 0x176c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176c4] = 1

EsoDoom.AotBlocks[0x176c8] = function(S)
        -- 0x000176c8 SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x000176cc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000176d0 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000176d4 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000176d8 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000176dc BNE
        if S.R14 ~= S.R10 then S.pc = 0x176ac else S.pc = 0x176e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176c8] = 6

EsoDoom.AotBlocks[0x176e0] = function(S)
        -- 0x000176e0 BEQ
        if S.R29 == S.R0 then S.pc = 0x176e8 else S.pc = 0x176e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176e0] = 1

EsoDoom.AotBlocks[0x176e4] = function(S)
        -- 0x000176e4 SW
        S.mem[(S.R3 + (-848))] = S.R8
        -- 0x000176e8 LW
        S.R10 = S.mem[(S.R16 + (8))] or 0
        -- 0x000176ec LW
        S.R12 = S.mem[(S.R16 + (12))] or 0
        -- 0x000176f0 LW
        S.R14 = S.mem[(S.R16 + (16))] or 0
        -- 0x000176f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000176f8 SW
        S.mem[(S.R3 + (-888))] = S.R10
        -- 0x000176fc SW
        S.mem[(S.R3 + (-892))] = S.R12
        -- 0x00017700 SW
        S.mem[(S.R3 + (-896))] = S.R14
        -- 0x00017704 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x176e4] = 9

EsoDoom.AotBlocks[0x176e8] = function(S)
        -- 0x000176e8 LW
        S.R10 = S.mem[(S.R16 + (8))] or 0
        -- 0x000176ec LW
        S.R12 = S.mem[(S.R16 + (12))] or 0
        -- 0x000176f0 LW
        S.R14 = S.mem[(S.R16 + (16))] or 0
        -- 0x000176f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000176f8 SW
        S.mem[(S.R3 + (-888))] = S.R10
        -- 0x000176fc SW
        S.mem[(S.R3 + (-892))] = S.R12
        -- 0x00017700 SW
        S.mem[(S.R3 + (-896))] = S.R14
        -- 0x00017704 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x176e8] = 8

EsoDoom.AotBlocks[0x17708] = function(S)
        -- 0x00017708 LW
        S.R15 = S.mem[(S.R3 + (-780))] or 0
        -- 0x0001770c LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00017710 LUI
        S.R13 = 0x498000
        -- 0x00017714 ADDI
        S.R13 = BitAnd((S.R13 + (980)), 0xFFFFFFFF)
        -- 0x00017718 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001771c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017720 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00017724 BNE
        if S.R15 ~= S.R11 then S.pc = 0x17744 else S.pc = 0x17728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17708] = 8

EsoDoom.AotBlocks[0x17720] = function(S)
        -- 0x00017720 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00017724 BNE
        if S.R15 ~= S.R11 then S.pc = 0x17744 else S.pc = 0x17728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17720] = 2

EsoDoom.AotBlocks[0x17728] = function(S)
        -- 0x00017728 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001772c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017730 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1776c else S.pc = 0x17734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17728] = 3

EsoDoom.AotBlocks[0x17734] = function(S)
        -- 0x00017734 BEQ
        if S.R12 == S.R0 then S.pc = 0x17758 else S.pc = 0x17738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17734] = 1

EsoDoom.AotBlocks[0x17738] = function(S)
        -- 0x00017738 LW
        S.R14 = S.mem[(S.R13 + (4))] or 0
        -- 0x0001773c BNE
        if S.R14 ~= S.R0 then S.pc = 0x177d8 else S.pc = 0x17740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17738] = 2

EsoDoom.AotBlocks[0x17740] = function(S)
        -- 0x00017740 BEQ
        if S.R12 == S.R10 then S.pc = 0x17758 else S.pc = 0x17744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17740] = 1

EsoDoom.AotBlocks[0x17744] = function(S)
        -- 0x00017744 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017748 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0001774c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017750 BNE
        if S.R14 ~= S.R0 then S.pc = 0x17770 else S.pc = 0x17754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17744] = 4

EsoDoom.AotBlocks[0x17754] = function(S)
        -- 0x00017754 BNE
        if S.R12 ~= S.R15 then S.pc = 0x17720 else S.pc = 0x17758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17754] = 1

EsoDoom.AotBlocks[0x17758] = function(S)
        -- 0x00017758 SW
        S.mem[(S.R3 + (-780))] = S.R12
        -- 0x0001775c JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x17758] = 2

EsoDoom.AotBlocks[0x17760] = function(S)
        -- 0x00017760 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017764 SW
        S.mem[(S.R3 + (-740))] = S.R14
        -- 0x00017768 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x17760] = 3

EsoDoom.AotBlocks[0x1776c] = function(S)
        -- 0x0001776c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017770 SW
        S.mem[(S.R3 + (-780))] = S.R15
        -- 0x00017774 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x1776c] = 3

EsoDoom.AotBlocks[0x17770] = function(S)
        -- 0x00017770 SW
        S.mem[(S.R3 + (-780))] = S.R15
        -- 0x00017774 JAL
        S.pc = 0x17308
        return
end
EsoDoom.AotBlockInsnCounts[0x17770] = 2

EsoDoom.AotBlocks[0x17778] = function(S)
        -- 0x00017778 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001777c SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017780 JAL
        S.pc = 0x174cc
        return
end
EsoDoom.AotBlockInsnCounts[0x17778] = 3

EsoDoom.AotBlocks[0x17784] = function(S)
        -- 0x00017784 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017788 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x0001778c JAL
        S.pc = 0x175a4
        return
end
EsoDoom.AotBlockInsnCounts[0x17784] = 3

EsoDoom.AotBlocks[0x17790] = function(S)
        -- 0x00017790 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017794 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017798 JAL
        S.pc = 0x17520
        return
end
EsoDoom.AotBlockInsnCounts[0x17790] = 3

EsoDoom.AotBlocks[0x1779c] = function(S)
        -- 0x0001779c ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000177a0 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000177a4 JAL
        S.pc = 0x174f4
        return
end
EsoDoom.AotBlockInsnCounts[0x1779c] = 3

EsoDoom.AotBlocks[0x177a8] = function(S)
        -- 0x000177a8 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000177ac SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x000177b0 JAL
        S.pc = 0x175fc
        return
end
EsoDoom.AotBlockInsnCounts[0x177a8] = 3

EsoDoom.AotBlocks[0x177b4] = function(S)
        -- 0x000177b4 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000177b8 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000177bc JAL
        S.pc = 0x1754c
        return
end
EsoDoom.AotBlockInsnCounts[0x177b4] = 3

EsoDoom.AotBlocks[0x177c0] = function(S)
        -- 0x000177c0 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000177c4 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000177c8 JAL
        S.pc = 0x175d0
        return
end
EsoDoom.AotBlockInsnCounts[0x177c0] = 3

EsoDoom.AotBlocks[0x177cc] = function(S)
        -- 0x000177cc ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000177d0 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000177d4 JAL
        S.pc = 0x17578
        return
end
EsoDoom.AotBlockInsnCounts[0x177cc] = 3

EsoDoom.AotBlocks[0x177d8] = function(S)
        -- 0x000177d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000177dc JAL
        S.pc = 0x17770
        return
end
EsoDoom.AotBlockInsnCounts[0x177d8] = 2

EsoDoom.AotBlocks[0x177e0] = function(S)
        -- 0x000177e0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000177e4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000177e8 SLLI
        S.R8 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000177ec ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x000177f0 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000177f4 SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000177f8 LUI
        S.R19 = 0x498000
        -- 0x000177fc SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00017800 ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x00017804 ADDI
        S.R20 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x00017808 ADD
        S.R11 = BitAnd((S.R20 + S.R19), 0xFFFFFFFF)
        -- 0x0001780c ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00017810 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00017814 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00017818 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001781c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00017820 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00017824 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00017828 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001782c ADD
        S.R9 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00017830 JAL
        S.R1 = 0x17834
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x177e0] = 21

EsoDoom.AotBlocks[0x17834] = function(S)
        -- 0x00017834 ADD
        S.R18 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00017838 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001783c ADDI
        S.R12 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00017840 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017844 LW
        S.R23 = S.mem[(S.R18 + (212))] or 0
        -- 0x00017848 LW
        S.R22 = S.mem[(S.R18 + (216))] or 0
        -- 0x0001784c LW
        S.R21 = S.mem[(S.R18 + (220))] or 0
        -- 0x00017850 JAL
        S.R1 = 0x17854
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x17834] = 8

EsoDoom.AotBlocks[0x17854] = function(S)
        -- 0x00017854 ADDI
        S.R11 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00017858 ADD
        S.R10 = BitAnd((S.R20 + S.R19), 0xFFFFFFFF)
        -- 0x0001785c ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00017860 JAL
        S.R1 = 0x17864
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x17854] = 4

EsoDoom.AotBlocks[0x17864] = function(S)
        -- 0x00017864 LUI
        S.R14 = 0x490000
        -- 0x00017868 SW
        S.mem[(S.R18 + (212))] = S.R23
        -- 0x0001786c SW
        S.mem[(S.R18 + (216))] = S.R22
        -- 0x00017870 SW
        S.mem[(S.R18 + (220))] = S.R21
        -- 0x00017874 ADDI
        S.R15 = BitAnd((S.R14 + (-572)), 0xFFFFFFFF)
        -- 0x00017878 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001787c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00017880 LW
        S.R11 = S.mem[(S.R14 + (-572))] or 0
        -- 0x00017884 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00017888 ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0001788c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017890 ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00017894 ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00017898 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0001789c SW
        S.mem[(S.R9 + (40))] = S.R16
        -- 0x000178a0 SW
        S.mem[(S.R9 + (164))] = S.R10
        -- 0x000178a4 SW
        S.mem[(S.R9 + (196))] = S.R15
        -- 0x000178a8 SW
        S.mem[(S.R9 + (200))] = S.R15
        -- 0x000178ac SW
        S.mem[(S.R9 + (124))] = S.R15
        -- 0x000178b0 SW
        S.mem[(S.R9 + (120))] = S.R15
        -- 0x000178b4 SW
        S.mem[(S.R9 + (128))] = S.R15
        -- 0x000178b8 SW
        S.mem[(S.R9 + (132))] = S.R15
        -- 0x000178bc LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000178c0 SW
        S.mem[(S.R8 + (180))] = S.R11
        -- 0x000178c4 SW
        S.mem[(S.R8 + (184))] = S.R12
        -- 0x000178c8 SW
        S.mem[(S.R8 + (188))] = S.R13
        -- 0x000178cc SW
        S.mem[(S.R8 + (192))] = S.R14
        -- 0x000178d0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000178d4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000178d8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000178dc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000178e0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000178e4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000178e8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000178ec LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000178f0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000178f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17864] = 37

EsoDoom.AotBlocks[0x178f8] = function(S)
        -- 0x000178f8 SLLI
        S.R13 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000178fc ADD
        S.R14 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00017900 LUI
        S.R15 = 0x498000
        -- 0x00017904 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00017908 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001790c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017910 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017914 BEQ
        if S.R14 == S.R0 then S.pc = 0x17adc else S.pc = 0x17918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x178f8] = 8

EsoDoom.AotBlocks[0x17918] = function(S)
        -- 0x00017918 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001791c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00017920 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00017924 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00017928 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001792c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00017930 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00017934 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017938 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001793c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00017940 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017944 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017948 SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x0001794c SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x00017950 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R11), 0xFFFFFFFF)
        -- 0x00017954 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R12), 0xFFFFFFFF)
        -- 0x00017958 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0001795c SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00017960 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017964 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017968 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0001796c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017970 JAL
        S.R1 = 0x17974
        S.pc = 0x279d0
        return
end
EsoDoom.AotBlockInsnCounts[0x17918] = 23

EsoDoom.AotBlocks[0x17974] = function(S)
        -- 0x00017974 BEQ
        if S.R10 == S.R0 then S.pc = 0x17b44 else S.pc = 0x17978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17974] = 1

EsoDoom.AotBlocks[0x17978] = function(S)
        -- 0x00017978 LW
        S.R12 = S.mem[(S.R3 + (-904))] or 0
        -- 0x0001797c LUI
        S.R15 = 0x498000
        -- 0x00017980 ADDI
        S.R14 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00017984 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017988 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001798c BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17c38 else S.pc = 0x17990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17978] = 6

EsoDoom.AotBlocks[0x17990] = function(S)
        -- 0x00017990 LUI
        S.R11 = 0x497000
        -- 0x00017994 ADDI
        S.R11 = BitAnd((S.R11 + (1892)), 0xFFFFFFFF)
        -- 0x00017998 LUI
        S.R14 = 0x80000000
        -- 0x0001799c ADDI
        S.R14 = BitAnd((S.R14 + (31)), 0xFFFFFFFF)
        -- 0x000179a0 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x000179a4 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x179b4 else S.pc = 0x179a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17990] = 6

EsoDoom.AotBlocks[0x17998] = function(S)
        -- 0x00017998 LUI
        S.R14 = 0x80000000
        -- 0x0001799c ADDI
        S.R14 = BitAnd((S.R14 + (31)), 0xFFFFFFFF)
        -- 0x000179a0 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x000179a4 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x179b4 else S.pc = 0x179a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17998] = 4

EsoDoom.AotBlocks[0x179a8] = function(S)
        -- 0x000179a8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000179ac ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0xffffffe0), 0xFFFFFFFF)
        -- 0x000179b0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000179b4 ADD
        S.R13 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x000179b8 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000179bc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000179c0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000179c4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000179c8 ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000179cc ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000179d0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000179d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000179d8 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x000179dc SW
        S.mem[(S.R3 + (-904))] = S.R12
        -- 0x000179e0 JAL
        S.R1 = 0x179e4
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x179a8] = 15

EsoDoom.AotBlocks[0x179b4] = function(S)
        -- 0x000179b4 ADD
        S.R13 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x000179b8 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000179bc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000179c0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000179c4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000179c8 ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000179cc ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000179d0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000179d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000179d8 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x000179dc SW
        S.mem[(S.R3 + (-904))] = S.R12
        -- 0x000179e0 JAL
        S.R1 = 0x179e4
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x179b4] = 12

EsoDoom.AotBlocks[0x179e4] = function(S)
        -- 0x000179e4 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000179e8 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000179ec ADDI
        S.R13 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000179f0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000179f4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000179f8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000179fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00017a00 ADDI
        S.R14 = BitAnd((S.R15 + (-225)), 0xFFFFFFFF)
        -- 0x00017a04 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017a08 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017a0c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017a10 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17c74 else S.pc = 0x17a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x179e4] = 12

EsoDoom.AotBlocks[0x17a14] = function(S)
        -- 0x00017a14 LUI
        S.R11 = 0xb60b6000
        -- 0x00017a18 ADDI
        S.R11 = BitAnd((S.R11 + (183)), 0xFFFFFFFF)
        -- 0x00017a1c MULH
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R11 = math.floor(p / 0x100000000) end
        -- 0x00017a20 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00017a24 LUI
        S.R14 = 0x1000
        -- 0x00017a28 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00017a2c LUI
        S.R16 = 0x1000
        -- 0x00017a30 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00017a34 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00017a38 SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00017a3c SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00017a40 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00017a44 SLLI
        S.R11 = BitAnd((S.R11 * 1024), 0xFFFFFFFF)
        -- 0x00017a48 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17b64 else S.pc = 0x17a4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a14] = 14

EsoDoom.AotBlocks[0x17a48] = function(S)
        -- 0x00017a48 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17b64 else S.pc = 0x17a4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a48] = 1

EsoDoom.AotBlocks[0x17a4c] = function(S)
        -- 0x00017a4c ADDI
        S.R14 = BitAnd((S.R15 + (-270)), 0xFFFFFFFF)
        -- 0x00017a50 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017a54 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017a58 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17cd8 else S.pc = 0x17a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a4c] = 4

EsoDoom.AotBlocks[0x17a5c] = function(S)
        -- 0x00017a5c ADDI
        S.R15 = BitAnd((S.R15 + (-315)), 0xFFFFFFFF)
        -- 0x00017a60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017a64 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00017a68 BLTU
        if S.R13 < S.R15 then S.pc = 0x17b98 else S.pc = 0x17a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a5c] = 4

EsoDoom.AotBlocks[0x17a6c] = function(S)
        -- 0x00017a6c LUI
        S.R15 = 0x6e000
        -- 0x00017a70 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00017a74 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00017a78 LUI
        S.R14 = 0x7b000
        -- 0x00017a7c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017a80 LW
        S.R13 = S.mem[(S.R14 + (-1292))] or 0
        -- 0x00017a84 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00017a88 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00017a8c ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00017a90 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017a94 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017a98 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017a9c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00017aa0 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00017aa4 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00017aa8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017aac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017ab0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017ab4 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00017ab8 JAL
        S.R1 = 0x17abc
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x17a6c] = 20

EsoDoom.AotBlocks[0x17a84] = function(S)
        -- 0x00017a84 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00017a88 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00017a8c ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00017a90 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017a94 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017a98 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017a9c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00017aa0 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00017aa4 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00017aa8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017aac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017ab0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017ab4 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00017ab8 JAL
        S.R1 = 0x17abc
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x17a84] = 14

EsoDoom.AotBlocks[0x17aa4] = function(S)
        -- 0x00017aa4 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00017aa8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017aac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017ab0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017ab4 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00017ab8 JAL
        S.R1 = 0x17abc
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x17aa4] = 6

EsoDoom.AotBlocks[0x17abc] = function(S)
        -- 0x00017abc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00017ac0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00017ac4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00017ac8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00017acc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017ad0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017ad4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00017ad8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17abc] = 8

EsoDoom.AotBlocks[0x17adc] = function(S)
        -- 0x00017adc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17b3c else S.pc = 0x17ae0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17adc] = 1

EsoDoom.AotBlocks[0x17ae0] = function(S)
        -- 0x00017ae0 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017ae4 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017ae8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017aec SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00017af0 LW
        S.R13 = S.mem[(S.R12 + (12))] or 0
        -- 0x00017af4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00017af8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017afc BEQ
        if S.R14 == S.R13 then S.pc = 0x17bb0 else S.pc = 0x17b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ae0] = 8

EsoDoom.AotBlocks[0x17b00] = function(S)
        -- 0x00017b00 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017b04 BEQ
        if S.R10 == S.R13 then S.pc = 0x17b3c else S.pc = 0x17b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b00] = 2

EsoDoom.AotBlocks[0x17b08] = function(S)
        -- 0x00017b08 LW
        S.R12 = S.mem[(S.R15 + (288))] or 0
        -- 0x00017b0c LW
        S.R13 = S.mem[(S.R12 + (12))] or 0
        -- 0x00017b10 BEQ
        if S.R14 == S.R13 then S.pc = 0x17bd4 else S.pc = 0x17b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b08] = 3

EsoDoom.AotBlocks[0x17b14] = function(S)
        -- 0x00017b14 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017b18 BEQ
        if S.R10 == S.R13 then S.pc = 0x17b3c else S.pc = 0x17b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b14] = 2

EsoDoom.AotBlocks[0x17b1c] = function(S)
        -- 0x00017b1c LW
        S.R12 = S.mem[(S.R15 + (576))] or 0
        -- 0x00017b20 LW
        S.R13 = S.mem[(S.R12 + (12))] or 0
        -- 0x00017b24 BEQ
        if S.R14 == S.R13 then S.pc = 0x17bf4 else S.pc = 0x17b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b1c] = 3

EsoDoom.AotBlocks[0x17b28] = function(S)
        -- 0x00017b28 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017b2c BEQ
        if S.R10 == S.R13 then S.pc = 0x17b3c else S.pc = 0x17b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b28] = 2

EsoDoom.AotBlocks[0x17b30] = function(S)
        -- 0x00017b30 LW
        S.R13 = S.mem[(S.R15 + (864))] or 0
        -- 0x00017b34 LW
        S.R15 = S.mem[(S.R13 + (12))] or 0
        -- 0x00017b38 BEQ
        if S.R15 == S.R14 then S.pc = 0x17c14 else S.pc = 0x17b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b30] = 3

EsoDoom.AotBlocks[0x17b3c] = function(S)
        -- 0x00017b3c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017b40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b3c] = 2

EsoDoom.AotBlocks[0x17b44] = function(S)
        -- 0x00017b44 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00017b48 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00017b4c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00017b50 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00017b54 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017b58 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017b5c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00017b60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b44] = 8

EsoDoom.AotBlocks[0x17b64] = function(S)
        -- 0x00017b64 ADDI
        S.R14 = BitAnd((S.R15 + (-180)), 0xFFFFFFFF)
        -- 0x00017b68 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017b6c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017b70 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17cc4 else S.pc = 0x17b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b64] = 4

EsoDoom.AotBlocks[0x17b74] = function(S)
        -- 0x00017b74 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17b98 else S.pc = 0x17b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b74] = 1

EsoDoom.AotBlocks[0x17b78] = function(S)
        -- 0x00017b78 ADDI
        S.R14 = BitAnd((S.R15 + (-90)), 0xFFFFFFFF)
        -- 0x00017b7c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017b80 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017b84 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17ca8 else S.pc = 0x17b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b78] = 4

EsoDoom.AotBlocks[0x17b88] = function(S)
        -- 0x00017b88 ADDI
        S.R16 = BitAnd((S.R16 + (-2048)), 0xFFFFFFFF)
        -- 0x00017b8c BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17c98 else S.pc = 0x17b90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b88] = 2

EsoDoom.AotBlocks[0x17b90] = function(S)
        -- 0x00017b90 ANDI
        S.R15 = EsoDoom.BitAnd(S.R11, 0xfffffbff)
        -- 0x00017b94 BEQ
        if S.R15 == S.R0 then S.pc = 0x17ca8 else S.pc = 0x17b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b90] = 2

EsoDoom.AotBlocks[0x17b98] = function(S)
        -- 0x00017b98 LUI
        S.R10 = 0x67000
        -- 0x00017b9c ADDI
        S.R10 = BitAnd((S.R10 + (-1864)), 0xFFFFFFFF)
        -- 0x00017ba0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00017ba4 JAL
        S.R1 = 0x17ba8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x17b98] = 4

EsoDoom.AotBlocks[0x17ba4] = function(S)
        -- 0x00017ba4 JAL
        S.R1 = 0x17ba8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x17ba4] = 1

EsoDoom.AotBlocks[0x17ba8] = function(S)
        -- 0x00017ba8 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017bac JAL
        S.pc = 0x17aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x17ba8] = 2

EsoDoom.AotBlocks[0x17bb0] = function(S)
        -- 0x00017bb0 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bb4 LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bb8 LW
        S.R12 = S.mem[(S.R12 + (16))] or 0
        -- 0x00017bbc SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00017bc0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00017bc4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00017bc8 BNE
        if S.R13 ~= S.R12 then S.pc = 0x17b00 else S.pc = 0x17bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bb0] = 7

EsoDoom.AotBlocks[0x17bcc] = function(S)
        -- 0x00017bcc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017bd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bcc] = 2

EsoDoom.AotBlocks[0x17bd4] = function(S)
        -- 0x00017bd4 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bd8 LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bdc LW
        S.R12 = S.mem[(S.R12 + (16))] or 0
        -- 0x00017be0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00017be4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00017be8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00017bec BNE
        if S.R13 ~= S.R12 then S.pc = 0x17b14 else S.pc = 0x17bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bd4] = 7

EsoDoom.AotBlocks[0x17bf0] = function(S)
        -- 0x00017bf0 JAL
        S.pc = 0x17bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x17bf0] = 1

EsoDoom.AotBlocks[0x17bf4] = function(S)
        -- 0x00017bf4 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bf8 LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bfc LW
        S.R12 = S.mem[(S.R12 + (16))] or 0
        -- 0x00017c00 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00017c04 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00017c08 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00017c0c BNE
        if S.R13 ~= S.R12 then S.pc = 0x17b28 else S.pc = 0x17c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bf4] = 7

EsoDoom.AotBlocks[0x17c10] = function(S)
        -- 0x00017c10 JAL
        S.pc = 0x17bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x17c10] = 1

EsoDoom.AotBlocks[0x17c14] = function(S)
        -- 0x00017c14 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017c18 LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017c1c LW
        S.R14 = S.mem[(S.R13 + (16))] or 0
        -- 0x00017c20 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00017c24 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00017c28 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017c2c BEQ
        if S.R14 == S.R15 then S.pc = 0x17bcc else S.pc = 0x17c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c14] = 7

EsoDoom.AotBlocks[0x17c30] = function(S)
        -- 0x00017c30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017c34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c30] = 2

EsoDoom.AotBlocks[0x17c38] = function(S)
        -- 0x00017c38 ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x00017c3c LUI
        S.R11 = 0x497000
        -- 0x00017c40 ADDI
        S.R11 = BitAnd((S.R11 + (1892)), 0xFFFFFFFF)
        -- 0x00017c44 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017c48 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00017c4c LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017c50 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00017c54 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00017c58 JAL
        S.R1 = 0x17c5c
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x17c38] = 9

EsoDoom.AotBlocks[0x17c48] = function(S)
        -- 0x00017c48 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00017c4c LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017c50 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00017c54 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00017c58 JAL
        S.R1 = 0x17c5c
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x17c48] = 5

EsoDoom.AotBlocks[0x17c5c] = function(S)
        -- 0x00017c5c LUI
        S.R15 = 0x498000
        -- 0x00017c60 LW
        S.R12 = S.mem[(S.R3 + (-904))] or 0
        -- 0x00017c64 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017c68 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017c6c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00017c70 JAL
        S.pc = 0x17998
        return
end
EsoDoom.AotBlockInsnCounts[0x17c5c] = 6

EsoDoom.AotBlocks[0x17c74] = function(S)
        -- 0x00017c74 LUI
        S.R15 = 0x78000
        -- 0x00017c78 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00017c7c LUI
        S.R14 = 0x3000
        -- 0x00017c80 LUI
        S.R13 = 0x1000
        -- 0x00017c84 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017c88 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017c8c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017c90 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017c94 JAL
        S.pc = 0x17a84
        return
end
EsoDoom.AotBlockInsnCounts[0x17c74] = 9

EsoDoom.AotBlocks[0x17c8c] = function(S)
        -- 0x00017c8c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017c90 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017c94 JAL
        S.pc = 0x17a84
        return
end
EsoDoom.AotBlockInsnCounts[0x17c8c] = 3

EsoDoom.AotBlocks[0x17c98] = function(S)
        -- 0x00017c98 ADDI
        S.R15 = BitAnd((S.R15 + (-135)), 0xFFFFFFFF)
        -- 0x00017c9c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017ca0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00017ca4 BLTU
        if S.R13 < S.R15 then S.pc = 0x17b98 else S.pc = 0x17ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c98] = 4

EsoDoom.AotBlocks[0x17ca8] = function(S)
        -- 0x00017ca8 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00017cac LUI
        S.R15 = 0x6e000
        -- 0x00017cb0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00017cb4 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00017cb8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00017cbc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00017cc0 JAL
        S.pc = 0x17c8c
        return
end
EsoDoom.AotBlockInsnCounts[0x17ca8] = 7

EsoDoom.AotBlocks[0x17cc4] = function(S)
        -- 0x00017cc4 LUI
        S.R15 = 0x78000
        -- 0x00017cc8 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00017ccc LUI
        S.R14 = 0x2000
        -- 0x00017cd0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017cd4 JAL
        S.pc = 0x17c8c
        return
end
EsoDoom.AotBlockInsnCounts[0x17cc4] = 5

EsoDoom.AotBlocks[0x17cd8] = function(S)
        -- 0x00017cd8 LUI
        S.R14 = 0x6e000
        -- 0x00017cdc LUI
        S.R15 = 0x7a000
        -- 0x00017ce0 LW
        S.R11 = S.mem[(S.R14 + (-1292))] or 0
        -- 0x00017ce4 LW
        S.R13 = S.mem[(S.R15 + (-1292))] or 0
        -- 0x00017ce8 JAL
        S.pc = 0x17a84
        return
end
EsoDoom.AotBlockInsnCounts[0x17cd8] = 5

EsoDoom.AotBlocks[0x17cec] = function(S)
        -- 0x00017cec ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00017cf0 LW
        S.R15 = S.mem[(S.R3 + (-264))] or 0
        -- 0x00017cf4 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00017cf8 LUI
        S.R19 = 0x49a000
        -- 0x00017cfc ADDI
        S.R19 = BitAnd((S.R19 + (-204)), 0xFFFFFFFF)
        -- 0x00017d00 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x00017d04 LUI
        S.R14 = 0xccccd000
        -- 0x00017d08 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00017d0c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00017d10 ADDI
        S.R14 = BitAnd((S.R14 + (-819)), 0xFFFFFFFF)
        -- 0x00017d14 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00017d18 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00017d1c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00017d20 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00017d24 ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00017d28 MUL
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R20 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017d2c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017d30 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17da0 else S.pc = 0x17d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17cec] = 18

EsoDoom.AotBlocks[0x17d34] = function(S)
        -- 0x00017d34 ADDI
        S.R9 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017d38 JAL
        S.pc = 0x17d40
        return
end
EsoDoom.AotBlockInsnCounts[0x17d34] = 2

EsoDoom.AotBlocks[0x17d3c] = function(S)
        -- 0x00017d3c BEQ
        if S.R9 == S.R0 then S.pc = 0x17db4 else S.pc = 0x17d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17d3c] = 1

EsoDoom.AotBlocks[0x17d40] = function(S)
        -- 0x00017d40 JAL
        S.R1 = 0x17d44
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x17d40] = 1

EsoDoom.AotBlocks[0x17d44] = function(S)
        -- 0x00017d44 REM
        do local a = S.R10; local b = S.R20; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R15 = r end
        -- 0x00017d48 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017d4c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00017d50 SLLI
        S.R8 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017d54 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00017d58 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x00017d5c ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x00017d60 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017d64 JAL
        S.R1 = 0x17d68
        S.pc = 0x178f8
        return
end
EsoDoom.AotBlockInsnCounts[0x17d44] = 9

EsoDoom.AotBlocks[0x17d68] = function(S)
        -- 0x00017d68 BEQ
        if S.R10 == S.R0 then S.pc = 0x17d3c else S.pc = 0x17d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17d68] = 1

EsoDoom.AotBlocks[0x17d6c] = function(S)
        -- 0x00017d6c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00017d70 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 8), 0xFFFFFFFF)
        -- 0x00017d74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017d78 SB
        do local a = S.R8 + (6)
          local v = S.R18; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00017d7c SB
        do local a = S.R8 + (7)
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
        -- 0x00017d80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017d84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017d88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017d8c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017d90 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017d94 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017d98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017d9c JAL
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x17d6c] = 13

EsoDoom.AotBlocks[0x17d80] = function(S)
        -- 0x00017d80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017d84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017d88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017d8c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017d90 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017d94 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017d98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017d9c JAL
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x17d80] = 8

EsoDoom.AotBlocks[0x17da0] = function(S)
        -- 0x00017da0 LUI
        S.R10 = 0x67000
        -- 0x00017da4 ADDI
        S.R10 = BitAnd((S.R10 + (-1828)), 0xFFFFFFFF)
        -- 0x00017da8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00017dac JAL
        S.R1 = 0x17db0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x17da0] = 4

EsoDoom.AotBlocks[0x17db0] = function(S)
        -- 0x00017db0 JAL
        S.pc = 0x17d34
        return
end
EsoDoom.AotBlockInsnCounts[0x17db0] = 1

EsoDoom.AotBlocks[0x17db4] = function(S)
        -- 0x00017db4 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00017db8 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00017dbc LUI
        S.R10 = 0x49a000
        -- 0x00017dc0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00017dc4 ADDI
        S.R10 = BitAnd((S.R10 + (-244)), 0xFFFFFFFF)
        -- 0x00017dc8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00017dcc JAL
        S.pc = 0x17d80
        return
end
EsoDoom.AotBlockInsnCounts[0x17db4] = 7

EsoDoom.AotBlocks[0x17dd0] = function(S)
        -- 0x00017dd0 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00017dd4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17de4 else S.pc = 0x17dd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17dd0] = 2

EsoDoom.AotBlocks[0x17dd8] = function(S)
        -- 0x00017dd8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017ddc SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00017de0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17dd8] = 3

EsoDoom.AotBlocks[0x17de4] = function(S)
        -- 0x00017de4 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00017de8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00017dec LUI
        S.R15 = 0x498000
        -- 0x00017df0 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00017df4 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00017df8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017dfc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00017e00 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017e04 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00017e08 LW
        S.R8 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00017e0c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00017e10 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00017e14 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00017e18 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00017e1c SW
        S.mem[(S.R15 + (132))] = S.R0
        -- 0x00017e20 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017e24 BNE
        if S.R8 ~= S.R0 then S.pc = 0x17e9c else S.pc = 0x17e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17de4] = 17

EsoDoom.AotBlocks[0x17e28] = function(S)
        -- 0x00017e28 SLLI
        S.R20 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00017e2c ADD
        S.R11 = BitAnd((S.R20 + S.R10), 0xFFFFFFFF)
        -- 0x00017e30 LUI
        S.R19 = 0x49a000
        -- 0x00017e34 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00017e38 ADDI
        S.R19 = BitAnd((S.R19 + (-244)), 0xFFFFFFFF)
        -- 0x00017e3c ADD
        S.R11 = BitAnd((S.R19 + S.R11), 0xFFFFFFFF)
        -- 0x00017e40 JAL
        S.R1 = 0x17e44
        S.pc = 0x178f8
        return
end
EsoDoom.AotBlockInsnCounts[0x17e28] = 7

EsoDoom.AotBlocks[0x17e44] = function(S)
        -- 0x00017e44 BNE
        if S.R10 ~= S.R0 then S.pc = 0x17e74 else S.pc = 0x17e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17e44] = 1

EsoDoom.AotBlocks[0x17e48] = function(S)
        -- 0x00017e48 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00017e4c ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00017e50 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017e54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017e58 JAL
        S.R1 = 0x17e5c
        S.pc = 0x178f8
        return
end
EsoDoom.AotBlockInsnCounts[0x17e48] = 5

EsoDoom.AotBlocks[0x17e50] = function(S)
        -- 0x00017e50 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017e54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017e58 JAL
        S.R1 = 0x17e5c
        S.pc = 0x178f8
        return
end
EsoDoom.AotBlockInsnCounts[0x17e50] = 3

EsoDoom.AotBlocks[0x17e5c] = function(S)
        -- 0x00017e5c BNE
        if S.R10 ~= S.R0 then S.pc = 0x17f40 else S.pc = 0x17e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17e5c] = 1

EsoDoom.AotBlocks[0x17e60] = function(S)
        -- 0x00017e60 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00017e64 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00017e68 ADDI
        S.R18 = BitAnd((S.R18 + (10)), 0xFFFFFFFF)
        -- 0x00017e6c BNE
        if S.R8 ~= S.R15 then S.pc = 0x17e50 else S.pc = 0x17e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17e60] = 4

EsoDoom.AotBlocks[0x17e70] = function(S)
        -- 0x00017e70 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017e74 ADD
        S.R10 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00017e78 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00017e7c ADD
        S.R10 = BitAnd((S.R19 + S.R10), 0xFFFFFFFF)
        -- 0x00017e80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017e84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017e88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017e8c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017e90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017e94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017e98 JAL
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x17e70] = 11

EsoDoom.AotBlocks[0x17e74] = function(S)
        -- 0x00017e74 ADD
        S.R10 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00017e78 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00017e7c ADD
        S.R10 = BitAnd((S.R19 + S.R10), 0xFFFFFFFF)
        -- 0x00017e80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017e84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017e88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017e8c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017e90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017e94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017e98 JAL
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x17e74] = 10

EsoDoom.AotBlocks[0x17e80] = function(S)
        -- 0x00017e80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017e84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017e88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017e8c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017e90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017e94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017e98 JAL
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x17e80] = 7

EsoDoom.AotBlocks[0x17e9c] = function(S)
        -- 0x00017e9c LW
        S.R15 = S.mem[(S.R3 + (-264))] or 0
        -- 0x00017ea0 LUI
        S.R19 = 0x49a000
        -- 0x00017ea4 ADDI
        S.R19 = BitAnd((S.R19 + (-204)), 0xFFFFFFFF)
        -- 0x00017ea8 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x00017eac LUI
        S.R14 = 0xccccd000
        -- 0x00017eb0 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00017eb4 ADDI
        S.R14 = BitAnd((S.R14 + (-819)), 0xFFFFFFFF)
        -- 0x00017eb8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00017ebc ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00017ec0 MUL
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R20 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017ec4 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17f1c else S.pc = 0x17ec8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17e9c] = 11

EsoDoom.AotBlocks[0x17ec8] = function(S)
        -- 0x00017ec8 ADDI
        S.R18 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017ecc JAL
        S.pc = 0x17ed4
        return
end
EsoDoom.AotBlockInsnCounts[0x17ec8] = 2

EsoDoom.AotBlocks[0x17ed0] = function(S)
        -- 0x00017ed0 BEQ
        if S.R18 == S.R0 then S.pc = 0x17f30 else S.pc = 0x17ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ed0] = 1

EsoDoom.AotBlocks[0x17ed4] = function(S)
        -- 0x00017ed4 JAL
        S.R1 = 0x17ed8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x17ed4] = 1

EsoDoom.AotBlocks[0x17ed8] = function(S)
        -- 0x00017ed8 REM
        do local a = S.R10; local b = S.R20; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R15 = r end
        -- 0x00017edc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017ee0 ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00017ee4 SLLI
        S.R8 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017ee8 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00017eec SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x00017ef0 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x00017ef4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017ef8 JAL
        S.R1 = 0x17efc
        S.pc = 0x178f8
        return
end
EsoDoom.AotBlockInsnCounts[0x17ed8] = 9

EsoDoom.AotBlocks[0x17efc] = function(S)
        -- 0x00017efc BEQ
        if S.R10 == S.R0 then S.pc = 0x17ed0 else S.pc = 0x17f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17efc] = 1

EsoDoom.AotBlocks[0x17f00] = function(S)
        -- 0x00017f00 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00017f04 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x00017f08 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017f0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017f10 SB
        do local a = S.R8 + (6)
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
        -- 0x00017f14 SB
        do local a = S.R8 + (7)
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
        -- 0x00017f18 JAL
        S.pc = 0x17e80
        return
end
EsoDoom.AotBlockInsnCounts[0x17f00] = 7

EsoDoom.AotBlocks[0x17f1c] = function(S)
        -- 0x00017f1c LUI
        S.R10 = 0x67000
        -- 0x00017f20 ADDI
        S.R10 = BitAnd((S.R10 + (-1828)), 0xFFFFFFFF)
        -- 0x00017f24 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00017f28 JAL
        S.R1 = 0x17f2c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x17f1c] = 4

EsoDoom.AotBlocks[0x17f2c] = function(S)
        -- 0x00017f2c JAL
        S.pc = 0x17ec8
        return
end
EsoDoom.AotBlockInsnCounts[0x17f2c] = 1

EsoDoom.AotBlocks[0x17f30] = function(S)
        -- 0x00017f30 LUI
        S.R19 = 0x49a000
        -- 0x00017f34 ADDI
        S.R19 = BitAnd((S.R19 + (-244)), 0xFFFFFFFF)
        -- 0x00017f38 SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00017f3c JAL
        S.pc = 0x17e70
        return
end
EsoDoom.AotBlockInsnCounts[0x17f30] = 4

EsoDoom.AotBlocks[0x17f40] = function(S)
        -- 0x00017f40 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00017f44 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00017f48 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00017f4c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00017f50 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00017f54 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017f58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x00017f5c SB
        do local a = S.R19 + (6)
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
        -- 0x00017f60 SB
        do local a = S.R19 + (7)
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
        -- 0x00017f64 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00017f68 JAL
        S.R1 = 0x17f6c
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x17f40] = 11

EsoDoom.AotBlocks[0x17f6c] = function(S)
        -- 0x00017f6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017f70 SB
        do local a = S.R19 + (6)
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
        -- 0x00017f74 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x00017f78 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017f7c SB
        do local a = S.R19 + (7)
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
        -- 0x00017f80 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017f84 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017f88 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017f8c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017f90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017f94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17f6c] = 11

EsoDoom.AotBlocks[0x17f98] = function(S)
        -- 0x00017f98 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00017f9c SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00017fa0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17f98] = 3

EsoDoom.AotBlocks[0x17fa4] = function(S)
        -- 0x00017fa4 SW
        S.mem[(S.R3 + (-908))] = S.R0
        -- 0x00017fa8 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00017fac SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00017fb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17fa4] = 4

EsoDoom.AotBlocks[0x17fb4] = function(S)
        -- 0x00017fb4 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00017fb8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017fbc BEQ
        if S.R14 == S.R15 then S.pc = 0x17fd4 else S.pc = 0x17fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17fb4] = 3

EsoDoom.AotBlocks[0x17fc0] = function(S)
        -- 0x00017fc0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017fc4 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00017fc8 SW
        S.mem[(S.R3 + (-908))] = S.R10
        -- 0x00017fcc SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00017fd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17fc0] = 5

EsoDoom.AotBlocks[0x17fd4] = function(S)
        -- 0x00017fd4 LUI
        S.R10 = 0x67000
        -- 0x00017fd8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00017fdc ADDI
        S.R10 = BitAnd((S.R10 + (-1788)), 0xFFFFFFFF)
        -- 0x00017fe0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00017fe4 JAL
        S.R1 = 0x17fe8
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x17fd4] = 5

EsoDoom.AotBlocks[0x17fe8] = function(S)
        -- 0x00017fe8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017fec XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x00017ff0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00017ff4 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00017ff8 SW
        S.mem[(S.R3 + (-908))] = S.R10
        -- 0x00017ffc SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00018000 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018004 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17fe8] = 8

EsoDoom.AotBlocks[0x18000] = function(S)
        -- 0x00018000 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018004 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18000] = 2

EsoDoom.AotBlocks[0x18008] = function(S)
        -- 0x00018008 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001800c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00018010 LUI
        S.R18 = 0x498000
        -- 0x00018014 ADDI
        S.R18 = BitAnd((S.R18 + (980)), 0xFFFFFFFF)
        -- 0x00018018 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0001801c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018020 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018024 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00018028 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001802c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00018030 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00018034 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18508 else S.pc = 0x18038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18008] = 12

EsoDoom.AotBlocks[0x18038] = function(S)
        -- 0x00018038 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x0001803c BNE
        if S.R15 ~= S.R0 then S.pc = 0x18494 else S.pc = 0x18040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18038] = 2

EsoDoom.AotBlocks[0x18040] = function(S)
        -- 0x00018040 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00018044 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18420 else S.pc = 0x18048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18040] = 2

EsoDoom.AotBlocks[0x18048] = function(S)
        -- 0x00018048 LW
        S.R15 = S.mem[(S.R18 + (12))] or 0
        -- 0x0001804c BNE
        if S.R15 ~= S.R0 then S.pc = 0x183ac else S.pc = 0x18050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18048] = 2

EsoDoom.AotBlocks[0x18050] = function(S)
        -- 0x00018050 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00018054 BNE
        if S.R15 ~= S.R0 then S.pc = 0x183a4 else S.pc = 0x18058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18050] = 2

EsoDoom.AotBlocks[0x18054] = function(S)
        -- 0x00018054 BNE
        if S.R15 ~= S.R0 then S.pc = 0x183a4 else S.pc = 0x18058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18054] = 1

EsoDoom.AotBlocks[0x18058] = function(S)
        -- 0x00018058 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001805c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018060 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018064 BEQ
        if S.R13 == S.R15 then S.pc = 0x182fc else S.pc = 0x18068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18058] = 4

EsoDoom.AotBlocks[0x18068] = function(S)
        -- 0x00018068 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001806c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018070 BEQ
        if S.R13 == S.R15 then S.pc = 0x181c0 else S.pc = 0x18074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18068] = 3

EsoDoom.AotBlocks[0x18074] = function(S)
        -- 0x00018074 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00018078 BEQ
        if S.R14 == S.R13 then S.pc = 0x182d4 else S.pc = 0x1807c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18074] = 2

EsoDoom.AotBlocks[0x1807c] = function(S)
        -- 0x0001807c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00018080 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00018084 BEQ
        if S.R14 == S.R15 then S.pc = 0x18590 else S.pc = 0x18088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1807c] = 3

EsoDoom.AotBlocks[0x18088] = function(S)
        -- 0x00018088 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001808c LUI
        S.R9 = 0x498000
        -- 0x00018090 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018094 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00018098 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001809c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000180a0 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000180a4 LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000180a8 LW
        S.R12 = S.mem[(S.R15 + (284))] or 0
        -- 0x000180ac LUI
        S.R19 = 0x498000
        -- 0x000180b0 LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x000180b4 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x000180b8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000180bc ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000180c0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000180c4 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000180c8 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x000180cc LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x000180d0 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x000180d4 LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x000180d8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x18290 else S.pc = 0x180dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x18088] = 21

EsoDoom.AotBlocks[0x180dc] = function(S)
        -- 0x000180dc ADDI
        S.R17 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000180e0 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000180e4 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x000180e8 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000180ec SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000180f0 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000180f4 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000180f8 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1826c else S.pc = 0x180fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x180dc] = 8

EsoDoom.AotBlocks[0x180fc] = function(S)
        -- 0x000180fc LUI
        S.R12 = 0x484000
        -- 0x00018100 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018104 ADDI
        S.R14 = BitAnd((S.R12 + (1404)), 0xFFFFFFFF)
        -- 0x00018108 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0001810c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018110 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00018114 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018118 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001811c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00018120 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00018124 SW
        S.mem[(S.R15 + (36))] = S.R13
        -- 0x00018128 ADDI
        S.R9 = BitAnd((S.R9 + (104)), 0xFFFFFFFF)
        -- 0x0001812c ADDI
        S.R8 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x00018130 ADDI
        S.R22 = BitAnd((S.R15 + (220)), 0xFFFFFFFF)
        -- 0x00018134 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x00018138 LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x0001813c LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018140 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018144 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018148 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001814c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018150 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018154 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x00018158 SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x0001815c SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018160 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018164 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00018168 ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x0001816c JAL
        S.R1 = 0x18170
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x180fc] = 29

EsoDoom.AotBlocks[0x1810c] = function(S)
        -- 0x0001810c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018110 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00018114 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018118 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001811c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00018120 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00018124 SW
        S.mem[(S.R15 + (36))] = S.R13
        -- 0x00018128 ADDI
        S.R9 = BitAnd((S.R9 + (104)), 0xFFFFFFFF)
        -- 0x0001812c ADDI
        S.R8 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x00018130 ADDI
        S.R22 = BitAnd((S.R15 + (220)), 0xFFFFFFFF)
        -- 0x00018134 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x00018138 LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x0001813c LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018140 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018144 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018148 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001814c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018150 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018154 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x00018158 SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x0001815c SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018160 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018164 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00018168 ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x0001816c JAL
        S.R1 = 0x18170
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x1810c] = 25

EsoDoom.AotBlocks[0x18120] = function(S)
        -- 0x00018120 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00018124 SW
        S.mem[(S.R15 + (36))] = S.R13
        -- 0x00018128 ADDI
        S.R9 = BitAnd((S.R9 + (104)), 0xFFFFFFFF)
        -- 0x0001812c ADDI
        S.R8 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x00018130 ADDI
        S.R22 = BitAnd((S.R15 + (220)), 0xFFFFFFFF)
        -- 0x00018134 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x00018138 LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x0001813c LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018140 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018144 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018148 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001814c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018150 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018154 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x00018158 SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x0001815c SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018160 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018164 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00018168 ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x0001816c JAL
        S.R1 = 0x18170
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x18120] = 20

EsoDoom.AotBlocks[0x18134] = function(S)
        -- 0x00018134 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x00018138 LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x0001813c LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018140 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018144 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018148 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001814c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018150 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018154 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x00018158 SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x0001815c SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018160 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018164 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00018168 ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x0001816c JAL
        S.R1 = 0x18170
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x18134] = 15

EsoDoom.AotBlocks[0x1814c] = function(S)
        -- 0x0001814c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018150 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018154 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x00018158 SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x0001815c SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018160 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018164 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00018168 ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x0001816c JAL
        S.R1 = 0x18170
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x1814c] = 9

EsoDoom.AotBlocks[0x18170] = function(S)
        -- 0x00018170 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00018174 ADDI
        S.R9 = BitAnd((S.R9 + (288)), 0xFFFFFFFF)
        -- 0x00018178 BNE
        if S.R22 ~= S.R8 then S.pc = 0x18134 else S.pc = 0x1817c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18170] = 3

EsoDoom.AotBlocks[0x1817c] = function(S)
        -- 0x0001817c ADDI
        S.R10 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x00018180 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018184 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018188 SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x0001818c SW
        S.mem[(S.R3 + (-764))] = S.R0
        -- 0x00018190 JAL
        S.R1 = 0x18194
        S.pc = 0x4199c
        return
end
EsoDoom.AotBlockInsnCounts[0x1817c] = 6

EsoDoom.AotBlocks[0x18180] = function(S)
        -- 0x00018180 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018184 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018188 SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x0001818c SW
        S.mem[(S.R3 + (-764))] = S.R0
        -- 0x00018190 JAL
        S.R1 = 0x18194
        S.pc = 0x4199c
        return
end
EsoDoom.AotBlockInsnCounts[0x18180] = 5

EsoDoom.AotBlocks[0x18194] = function(S)
        -- 0x00018194 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018198 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001819c LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x000181a0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000181a4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000181a8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000181ac LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000181b0 ADDI
        S.R10 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x000181b4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000181b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000181bc JAL
        S.pc = 0x49ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x18194] = 11

EsoDoom.AotBlocks[0x181c0] = function(S)
        -- 0x000181c0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000181c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x182d4 else S.pc = 0x181c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x181c0] = 2

EsoDoom.AotBlocks[0x181c8] = function(S)
        -- 0x000181c8 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000181cc BEQ
        if S.R14 == S.R15 then S.pc = 0x182d4 else S.pc = 0x181d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x181c8] = 2

EsoDoom.AotBlocks[0x181d0] = function(S)
        -- 0x000181d0 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000181d4 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x000181d8 BEQ
        if S.R14 == S.R13 then S.pc = 0x18590 else S.pc = 0x181dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x181d0] = 3

EsoDoom.AotBlocks[0x181dc] = function(S)
        -- 0x000181dc LUI
        S.R9 = 0x498000
        -- 0x000181e0 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x000181e4 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000181e8 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000181ec LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000181f0 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000181f4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000181f8 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000181fc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00018200 LW
        S.R10 = S.mem[(S.R15 + (284))] or 0
        -- 0x00018204 LUI
        S.R19 = 0x498000
        -- 0x00018208 LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x0001820c ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x00018210 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x00018214 ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00018218 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x0001821c SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00018220 LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x00018224 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x00018228 LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x0001822c BNE
        if S.R17 ~= S.R0 then S.pc = 0x18290 else S.pc = 0x18230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x181dc] = 21

EsoDoom.AotBlocks[0x181e8] = function(S)
        -- 0x000181e8 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000181ec LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000181f0 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000181f4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000181f8 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000181fc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00018200 LW
        S.R10 = S.mem[(S.R15 + (284))] or 0
        -- 0x00018204 LUI
        S.R19 = 0x498000
        -- 0x00018208 LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x0001820c ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x00018210 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x00018214 ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00018218 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x0001821c SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00018220 LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x00018224 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x00018228 LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x0001822c BNE
        if S.R17 ~= S.R0 then S.pc = 0x18290 else S.pc = 0x18230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x181e8] = 18

EsoDoom.AotBlocks[0x18230] = function(S)
        -- 0x00018230 ADDI
        S.R17 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018234 BNE
        if S.R14 ~= S.R17 then S.pc = 0x180dc else S.pc = 0x18238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18230] = 2

EsoDoom.AotBlocks[0x18238] = function(S)
        -- 0x00018238 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001823c BEQ
        if S.R11 == S.R17 then S.pc = 0x18600 else S.pc = 0x18240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18238] = 2

EsoDoom.AotBlocks[0x18240] = function(S)
        -- 0x00018240 BLT
        do local a = S.R17; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x185b8 else S.pc = 0x18244 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18240] = 1

EsoDoom.AotBlocks[0x18244] = function(S)
        -- 0x00018244 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018248 BEQ
        if S.R11 == S.R6 then S.pc = 0x185e8 else S.pc = 0x1824c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18244] = 2

EsoDoom.AotBlocks[0x1824c] = function(S)
        -- 0x0001824c ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018250 BNE
        if S.R11 ~= S.R17 then S.pc = 0x18608 else S.pc = 0x18254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1824c] = 2

EsoDoom.AotBlocks[0x18254] = function(S)
        -- 0x00018254 ADDI
        S.R17 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00018258 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x0001825c SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018260 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018264 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018268 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x0001826c SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018270 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018274 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00018278 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001827c LUI
        S.R12 = 0x484000
        -- 0x00018280 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018284 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x00018288 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001828c JAL
        S.pc = 0x1810c
        return
end
EsoDoom.AotBlockInsnCounts[0x18254] = 15

EsoDoom.AotBlocks[0x18258] = function(S)
        -- 0x00018258 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x0001825c SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018260 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018264 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018268 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x0001826c SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018270 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018274 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00018278 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001827c LUI
        S.R12 = 0x484000
        -- 0x00018280 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018284 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x00018288 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001828c JAL
        S.pc = 0x1810c
        return
end
EsoDoom.AotBlockInsnCounts[0x18258] = 14

EsoDoom.AotBlocks[0x1826c] = function(S)
        -- 0x0001826c SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018270 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018274 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00018278 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001827c LUI
        S.R12 = 0x484000
        -- 0x00018280 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018284 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x00018288 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0001828c JAL
        S.pc = 0x1810c
        return
end
EsoDoom.AotBlockInsnCounts[0x1826c] = 9

EsoDoom.AotBlocks[0x18290] = function(S)
        -- 0x00018290 ADDI
        S.R17 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00018294 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018298 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x0001829c SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000182a0 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000182a4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000182a8 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000182ac BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x180fc else S.pc = 0x182b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18290] = 8

EsoDoom.AotBlocks[0x182b0] = function(S)
        -- 0x000182b0 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000182b4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000182b8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000182bc ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000182c0 LUI
        S.R12 = 0x484000
        -- 0x000182c4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000182c8 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x000182cc ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000182d0 JAL
        S.pc = 0x1810c
        return
end
EsoDoom.AotBlockInsnCounts[0x182b0] = 9

EsoDoom.AotBlocks[0x182d4] = function(S)
        -- 0x000182d4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000182d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000182dc SW
        S.mem[(S.R3 + (-708))] = S.R15
        -- 0x000182e0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000182e4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000182e8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000182ec LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000182f0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000182f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000182f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x182d4] = 10

EsoDoom.AotBlocks[0x182fc] = function(S)
        -- 0x000182fc LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018300 LUI
        S.R9 = 0x498000
        -- 0x00018304 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00018308 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001830c LW
        S.R12 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018310 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018314 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00018318 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001831c LW
        S.R10 = S.mem[(S.R15 + (284))] or 0
        -- 0x00018320 LUI
        S.R19 = 0x498000
        -- 0x00018324 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00018328 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x0001832c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00018330 LW
        S.R11 = S.mem[(S.R3 + (-908))] or 0
        -- 0x00018334 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x00018338 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0001833c ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00018340 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00018344 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x00018348 LW
        S.R17 = S.mem[(S.R3 + (-788))] or 0
        -- 0x0001834c LW
        S.R16 = S.mem[(S.R3 + (-792))] or 0
        -- 0x00018350 LW
        S.R10 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00018354 BEQ
        if S.R11 == S.R0 then S.pc = 0x1857c else S.pc = 0x18358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x182fc] = 23

EsoDoom.AotBlocks[0x1834c] = function(S)
        -- 0x0001834c LW
        S.R16 = S.mem[(S.R3 + (-792))] or 0
        -- 0x00018350 LW
        S.R10 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00018354 BEQ
        if S.R11 == S.R0 then S.pc = 0x1857c else S.pc = 0x18358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1834c] = 3

EsoDoom.AotBlocks[0x18358] = function(S)
        -- 0x00018358 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0001835c BEQ
        if S.R14 == S.R11 then S.pc = 0x185dc else S.pc = 0x18360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18358] = 2

EsoDoom.AotBlocks[0x18360] = function(S)
        -- 0x00018360 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00018364 BNE
        if S.R14 ~= S.R11 then S.pc = 0x1836c else S.pc = 0x18368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18360] = 2

EsoDoom.AotBlocks[0x18368] = function(S)
        -- 0x00018368 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0001836c LUI
        S.R14 = 0x484000
        -- 0x00018370 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00018374 ADDI
        S.R14 = BitAnd((S.R14 + (1404)), 0xFFFFFFFF)
        -- 0x00018378 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0001837c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018380 SW
        S.mem[(S.R15 + (16))] = S.R17
        -- 0x00018384 SW
        S.mem[(S.R15 + (20))] = S.R16
        -- 0x00018388 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0001838c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018390 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018394 SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x00018398 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x0001839c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x000183a0 JAL
        S.pc = 0x18120
        return
end
EsoDoom.AotBlockInsnCounts[0x18368] = 15

EsoDoom.AotBlocks[0x1836c] = function(S)
        -- 0x0001836c LUI
        S.R14 = 0x484000
        -- 0x00018370 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00018374 ADDI
        S.R14 = BitAnd((S.R14 + (1404)), 0xFFFFFFFF)
        -- 0x00018378 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0001837c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018380 SW
        S.mem[(S.R15 + (16))] = S.R17
        -- 0x00018384 SW
        S.mem[(S.R15 + (20))] = S.R16
        -- 0x00018388 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0001838c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018390 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018394 SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x00018398 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x0001839c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x000183a0 JAL
        S.pc = 0x18120
        return
end
EsoDoom.AotBlockInsnCounts[0x1836c] = 14

EsoDoom.AotBlocks[0x183a4] = function(S)
        -- 0x000183a4 JAL
        S.R1 = 0x183a8
        S.pc = 0x109b4
        return
end
EsoDoom.AotBlockInsnCounts[0x183a4] = 1

EsoDoom.AotBlocks[0x183a8] = function(S)
        -- 0x000183a8 JAL
        S.pc = 0x18058
        return
end
EsoDoom.AotBlockInsnCounts[0x183a8] = 1

EsoDoom.AotBlocks[0x183ac] = function(S)
        -- 0x000183ac LUI
        S.R9 = 0x498000
        -- 0x000183b0 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x000183b4 LUI
        S.R14 = 0x498000
        -- 0x000183b8 ADDI
        S.R14 = BitAnd((S.R14 + (744)), 0xFFFFFFFF)
        -- 0x000183bc LW
        S.R13 = S.mem[(S.R9 + (864))] or 0
        -- 0x000183c0 LUI
        S.R15 = 0x498000
        -- 0x000183c4 SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x000183c8 ADDI
        S.R15 = BitAnd((S.R15 + (768)), 0xFFFFFFFF)
        -- 0x000183cc SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x000183d0 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x000183d4 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x000183d8 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x000183dc SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x000183e0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000183e4 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000183e8 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000183ec SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x000183f0 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x000183f4 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x000183f8 LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x000183fc LUI
        S.R14 = 0xfffc0000
        -- 0x00018400 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00018404 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00018408 SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x0001840c SW
        S.mem[(S.R9 + (1104))] = S.R0
        -- 0x00018410 SW
        S.mem[(S.R9 + (1108))] = S.R0
        -- 0x00018414 SW
        S.mem[(S.R9 + (1092))] = S.R0
        -- 0x00018418 SW
        S.mem[(S.R9 + (1096))] = S.R0
        -- 0x0001841c JAL
        S.pc = 0x18050
        return
end
EsoDoom.AotBlockInsnCounts[0x183ac] = 29

EsoDoom.AotBlocks[0x18420] = function(S)
        -- 0x00018420 LUI
        S.R9 = 0x498000
        -- 0x00018424 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018428 LUI
        S.R14 = 0x498000
        -- 0x0001842c ADDI
        S.R14 = BitAnd((S.R14 + (456)), 0xFFFFFFFF)
        -- 0x00018430 LW
        S.R13 = S.mem[(S.R9 + (576))] or 0
        -- 0x00018434 LUI
        S.R15 = 0x498000
        -- 0x00018438 SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x0001843c ADDI
        S.R15 = BitAnd((S.R15 + (480)), 0xFFFFFFFF)
        -- 0x00018440 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x00018444 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00018448 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0001844c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00018450 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00018454 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00018458 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0001845c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00018460 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00018464 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00018468 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x0001846c LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x00018470 LUI
        S.R14 = 0xfffc0000
        -- 0x00018474 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00018478 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0001847c SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x00018480 SW
        S.mem[(S.R9 + (816))] = S.R0
        -- 0x00018484 SW
        S.mem[(S.R9 + (820))] = S.R0
        -- 0x00018488 SW
        S.mem[(S.R9 + (804))] = S.R0
        -- 0x0001848c SW
        S.mem[(S.R9 + (808))] = S.R0
        -- 0x00018490 JAL
        S.pc = 0x18048
        return
end
EsoDoom.AotBlockInsnCounts[0x18420] = 29

EsoDoom.AotBlocks[0x18494] = function(S)
        -- 0x00018494 LUI
        S.R9 = 0x498000
        -- 0x00018498 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x0001849c LUI
        S.R14 = 0x498000
        -- 0x000184a0 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x000184a4 LW
        S.R13 = S.mem[(S.R9 + (288))] or 0
        -- 0x000184a8 LUI
        S.R15 = 0x498000
        -- 0x000184ac SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x000184b0 ADDI
        S.R15 = BitAnd((S.R15 + (192)), 0xFFFFFFFF)
        -- 0x000184b4 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x000184b8 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x000184bc SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x000184c0 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x000184c4 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x000184c8 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000184cc SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000184d0 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000184d4 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x000184d8 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x000184dc SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x000184e0 LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x000184e4 LUI
        S.R14 = 0xfffc0000
        -- 0x000184e8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000184ec AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000184f0 SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x000184f4 SW
        S.mem[(S.R9 + (528))] = S.R0
        -- 0x000184f8 SW
        S.mem[(S.R9 + (532))] = S.R0
        -- 0x000184fc SW
        S.mem[(S.R9 + (516))] = S.R0
        -- 0x00018500 SW
        S.mem[(S.R9 + (520))] = S.R0
        -- 0x00018504 JAL
        S.pc = 0x18040
        return
end
EsoDoom.AotBlockInsnCounts[0x18494] = 29

EsoDoom.AotBlocks[0x18508] = function(S)
        -- 0x00018508 LUI
        S.R9 = 0x498000
        -- 0x0001850c ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018510 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x00018514 LUI
        S.R14 = 0x498000
        -- 0x00018518 ADDI
        S.R14 = BitAnd((S.R14 + (-96)), 0xFFFFFFFF)
        -- 0x0001851c SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00018520 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00018524 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x00018528 SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x0001852c LW
        S.R13 = S.mem[(S.R12 + (104))] or 0
        -- 0x00018530 LUI
        S.R15 = 0xfffc0000
        -- 0x00018534 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00018538 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0001853c LUI
        S.R15 = 0x498000
        -- 0x00018540 ADDI
        S.R15 = BitAnd((S.R15 + (-120)), 0xFFFFFFFF)
        -- 0x00018544 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00018548 SW
        S.mem[(S.R12 + (104))] = S.R13
        -- 0x0001854c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00018550 SW
        S.mem[(S.R9 + (240))] = S.R0
        -- 0x00018554 SW
        S.mem[(S.R9 + (244))] = S.R0
        -- 0x00018558 SW
        S.mem[(S.R9 + (228))] = S.R0
        -- 0x0001855c SW
        S.mem[(S.R9 + (232))] = S.R0
        -- 0x00018560 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00018564 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00018568 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0001856c SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00018570 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00018574 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00018578 JAL
        S.pc = 0x18038
        return
end
EsoDoom.AotBlockInsnCounts[0x18508] = 29

EsoDoom.AotBlocks[0x1857c] = function(S)
        -- 0x0001857c ADDI
        S.R11 = BitAnd((S.R14 + (-31)), 0xFFFFFFFF)
        -- 0x00018580 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018584 BLTU
        if S.R6 < S.R11 then S.pc = 0x18368 else S.pc = 0x18588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1857c] = 3

EsoDoom.AotBlocks[0x18588] = function(S)
        -- 0x00018588 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0001858c JAL
        S.pc = 0x18368
        return
end
EsoDoom.AotBlockInsnCounts[0x18588] = 2

EsoDoom.AotBlocks[0x18590] = function(S)
        -- 0x00018590 LUI
        S.R9 = 0x498000
        -- 0x00018594 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018598 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001859c SW
        S.mem[(S.R9 + (284))] = S.R15
        -- 0x000185a0 SW
        S.mem[(S.R9 + (572))] = S.R15
        -- 0x000185a4 SW
        S.mem[(S.R9 + (860))] = S.R15
        -- 0x000185a8 SW
        S.mem[(S.R9 + (1148))] = S.R15
        -- 0x000185ac ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000185b0 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000185b4 JAL
        S.pc = 0x181e8
        return
end
EsoDoom.AotBlockInsnCounts[0x18590] = 10

EsoDoom.AotBlocks[0x185b8] = function(S)
        -- 0x000185b8 ADDI
        S.R17 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000185bc BNE
        if S.R11 ~= S.R17 then S.pc = 0x1861c else S.pc = 0x185c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x185b8] = 2

EsoDoom.AotBlocks[0x185c0] = function(S)
        -- 0x000185c0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000185c4 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000185c8 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000185cc SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000185d0 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000185d4 SW
        S.mem[(S.R15 + (12))] = S.R11
        -- 0x000185d8 JAL
        S.pc = 0x180fc
        return
end
EsoDoom.AotBlockInsnCounts[0x185c0] = 7

EsoDoom.AotBlocks[0x185dc] = function(S)
        -- 0x000185dc ADDI
        S.R14 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x000185e0 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x000185e4 JAL
        S.pc = 0x1836c
        return
end
EsoDoom.AotBlockInsnCounts[0x185dc] = 3

EsoDoom.AotBlocks[0x185e4] = function(S)
        -- 0x000185e4 JAL
        S.pc = 0x1836c
        return
end
EsoDoom.AotBlockInsnCounts[0x185e4] = 1

EsoDoom.AotBlocks[0x185e8] = function(S)
        -- 0x000185e8 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x000185ec SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000185f0 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000185f4 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000185f8 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000185fc JAL
        S.pc = 0x1826c
        return
end
EsoDoom.AotBlockInsnCounts[0x185e8] = 6

EsoDoom.AotBlocks[0x18600] = function(S)
        -- 0x00018600 ADDI
        S.R17 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00018604 JAL
        S.pc = 0x18258
        return
end
EsoDoom.AotBlockInsnCounts[0x18600] = 2

EsoDoom.AotBlocks[0x18608] = function(S)
        -- 0x00018608 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x0001860c SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018610 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018614 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018618 JAL
        S.pc = 0x1826c
        return
end
EsoDoom.AotBlockInsnCounts[0x18608] = 5

EsoDoom.AotBlocks[0x1861c] = function(S)
        -- 0x0001861c SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x00018620 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018624 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018628 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x0001862c JAL
        S.pc = 0x180fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1861c] = 5

EsoDoom.AotBlocks[0x18630] = function(S)
        -- 0x00018630 LW
        S.R13 = S.mem[(S.R3 + (-908))] or 0
        -- 0x00018634 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00018638 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x0001863c BEQ
        if S.R13 == S.R0 then S.pc = 0x18664 else S.pc = 0x18640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18630] = 4

EsoDoom.AotBlocks[0x18640] = function(S)
        -- 0x00018640 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018644 LUI
        S.R15 = 0x498000
        -- 0x00018648 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0001864c SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00018650 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018654 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00018658 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001865c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018660 SW
        S.mem[(S.R15 + (284))] = S.R14
        -- 0x00018664 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018668 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001866c BEQ
        if S.R14 == S.R15 then S.pc = 0x18674 else S.pc = 0x18670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18640] = 12

EsoDoom.AotBlocks[0x18664] = function(S)
        -- 0x00018664 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018668 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001866c BEQ
        if S.R14 == S.R15 then S.pc = 0x18674 else S.pc = 0x18670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18664] = 3

EsoDoom.AotBlocks[0x18670] = function(S)
        -- 0x00018670 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18670] = 1

EsoDoom.AotBlocks[0x18674] = function(S)
        -- 0x00018674 LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018678 ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0001867c BLTU
        if S.R15 < S.R12 then S.pc = 0x18670 else S.pc = 0x18680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18674] = 3

EsoDoom.AotBlocks[0x18680] = function(S)
        -- 0x00018680 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018684 LUI
        S.R15 = 0x40101000
        -- 0x00018688 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x0001868c ADDI
        S.R15 = BitAnd((S.R15 + (-1984)), 0xFFFFFFFF)
        -- 0x00018690 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00018694 BNE
        if S.R15 ~= S.R0 then S.pc = 0x186a8 else S.pc = 0x18698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18680] = 6

EsoDoom.AotBlocks[0x18698] = function(S)
        -- 0x00018698 LUI
        S.R15 = 0x80008000
        -- 0x0001869c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x000186a0 BEQ
        if S.R14 == S.R0 then S.pc = 0x18670 else S.pc = 0x186a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18698] = 3

EsoDoom.AotBlocks[0x186a4] = function(S)
        -- 0x000186a4 BEQ
        if S.R13 == S.R0 then S.pc = 0x18670 else S.pc = 0x186a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x186a4] = 1

EsoDoom.AotBlocks[0x186a8] = function(S)
        -- 0x000186a8 JAL
        S.pc = 0x15094
        return
end
EsoDoom.AotBlockInsnCounts[0x186a8] = 1

EsoDoom.AotBlocks[0x186ac] = function(S)
        -- 0x000186ac ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000186b0 LUI
        S.R10 = 0x497000
        -- 0x000186b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000186b8 ADDI
        S.R10 = BitAnd((S.R10 + (1636)), 0xFFFFFFFF)
        -- 0x000186bc ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x000186c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000186c4 JAL
        S.R1 = 0x186c8
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x186ac] = 7

EsoDoom.AotBlocks[0x186c8] = function(S)
        -- 0x000186c8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000186cc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000186d0 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000186d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000186d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x186c8] = 5

EsoDoom.AotBlocks[0x186dc] = function(S)
        -- 0x000186dc LUI
        S.R13 = 0x497000
        -- 0x000186e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000186e4 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000186e8 SW
        S.mem[(S.R3 + (-900))] = S.R10
        -- 0x000186ec ADDI
        S.R10 = BitAnd((S.R13 + (2020)), 0xFFFFFFFF)
        -- 0x000186f0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000186f4 JAL
        S.R1 = 0x186f8
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x186dc] = 7

EsoDoom.AotBlocks[0x186f8] = function(S)
        -- 0x000186f8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000186fc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018700 SW
        S.mem[(S.R3 + (-744))] = S.R14
        -- 0x00018704 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018708 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x186f8] = 5

EsoDoom.AotBlocks[0x18704] = function(S)
        -- 0x00018704 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018708 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18704] = 2

EsoDoom.AotBlocks[0x1870c] = function(S)
        -- 0x0001870c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00018710 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018714 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018718 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001871c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00018720 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00018724 JAL
        S.R1 = 0x18728
        S.pc = 0x2da70
        return
end
EsoDoom.AotBlockInsnCounts[0x1870c] = 7

EsoDoom.AotBlocks[0x18728] = function(S)
        -- 0x00018728 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001872c LW
        S.R10 = S.mem[(S.R3 + (-900))] or 0
        -- 0x00018730 LUI
        S.R19 = 0x67000
        -- 0x00018734 JAL
        S.R1 = 0x18738
        S.pc = 0x2daa8
        return
end
EsoDoom.AotBlockInsnCounts[0x18728] = 4

EsoDoom.AotBlocks[0x18738] = function(S)
        -- 0x00018738 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001873c ADDI
        S.R11 = BitAnd((S.R19 + (-1780)), 0xFFFFFFFF)
        -- 0x00018740 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018744 JAL
        S.R1 = 0x18748
        S.pc = 0x523c8
        return
end
EsoDoom.AotBlockInsnCounts[0x18738] = 4

EsoDoom.AotBlocks[0x18748] = function(S)
        -- 0x00018748 SW
        S.mem[(S.R3 + (-272))] = S.R10
        -- 0x0001874c BEQ
        if S.R10 == S.R0 then S.pc = 0x18814 else S.pc = 0x18750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18748] = 2

EsoDoom.AotBlocks[0x18750] = function(S)
        -- 0x00018750 LUI
        S.R19 = 0x497000
        -- 0x00018754 ADDI
        S.R10 = BitAnd((S.R19 + (2020)), 0xFFFFFFFF)
        -- 0x00018758 SW
        S.mem[(S.R3 + (-276))] = S.R0
        -- 0x0001875c JAL
        S.R1 = 0x18760
        S.pc = 0x2db38
        return
end
EsoDoom.AotBlockInsnCounts[0x18750] = 4

EsoDoom.AotBlocks[0x18760] = function(S)
        -- 0x00018760 JAL
        S.R1 = 0x18764
        S.pc = 0x2e418
        return
end
EsoDoom.AotBlockInsnCounts[0x18760] = 1

EsoDoom.AotBlocks[0x18764] = function(S)
        -- 0x00018764 JAL
        S.R1 = 0x18768
        S.pc = 0x2ff98
        return
end
EsoDoom.AotBlockInsnCounts[0x18764] = 1

EsoDoom.AotBlocks[0x18768] = function(S)
        -- 0x00018768 JAL
        S.R1 = 0x1876c
        S.pc = 0x31314
        return
end
EsoDoom.AotBlockInsnCounts[0x18768] = 1

EsoDoom.AotBlocks[0x1876c] = function(S)
        -- 0x0001876c JAL
        S.R1 = 0x18770
        S.pc = 0x3214c
        return
end
EsoDoom.AotBlockInsnCounts[0x1876c] = 1

EsoDoom.AotBlocks[0x18770] = function(S)
        -- 0x00018770 JAL
        S.R1 = 0x18774
        S.pc = 0x2e3ac
        return
end
EsoDoom.AotBlockInsnCounts[0x18770] = 1

EsoDoom.AotBlocks[0x18774] = function(S)
        -- 0x00018774 LW
        S.R15 = S.mem[(S.R3 + (-1752))] or 0
        -- 0x00018778 BNE
        if S.R15 ~= S.R0 then S.pc = 0x187f4 else S.pc = 0x1877c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18774] = 2

EsoDoom.AotBlocks[0x1877c] = function(S)
        -- 0x0001877c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018780 JAL
        S.R1 = 0x18784
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x1877c] = 2

EsoDoom.AotBlocks[0x18784] = function(S)
        -- 0x00018784 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00018788 JAL
        S.R1 = 0x1878c
        S.pc = 0x532b8
        return
end
EsoDoom.AotBlockInsnCounts[0x18784] = 2

EsoDoom.AotBlocks[0x1878c] = function(S)
        -- 0x0001878c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00018790 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018794 JAL
        S.R1 = 0x18798
        S.pc = 0x532e4
        return
end
EsoDoom.AotBlockInsnCounts[0x1878c] = 3

EsoDoom.AotBlocks[0x18798] = function(S)
        -- 0x00018798 LUI
        S.R11 = 0x66000
        -- 0x0001879c ADDI
        S.R10 = BitAnd((S.R19 + (2020)), 0xFFFFFFFF)
        -- 0x000187a0 ADDI
        S.R11 = BitAnd((S.R11 + (-1460)), 0xFFFFFFFF)
        -- 0x000187a4 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000187a8 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000187ac JAL
        S.R1 = 0x187b0
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x18798] = 6

EsoDoom.AotBlocks[0x187b0] = function(S)
        -- 0x000187b0 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000187b4 LUI
        S.R15 = 0x498000
        -- 0x000187b8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000187bc SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000187c0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000187c4 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000187c8 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x000187cc LUI
        S.R13 = 0x67000
        -- 0x000187d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000187d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000187d8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000187dc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000187e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000187e4 ADDI
        S.R14 = BitAnd((S.R13 + (-1580)), 0xFFFFFFFF)
        -- 0x000187e8 SW
        S.mem[(S.R15 + (224))] = S.R14
        -- 0x000187ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000187f0 JAL
        S.pc = 0x3b914
        return
end
EsoDoom.AotBlockInsnCounts[0x187b0] = 17

EsoDoom.AotBlocks[0x187f4] = function(S)
        -- 0x000187f4 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000187f8 JAL
        S.R1 = 0x187fc
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x187f4] = 2

EsoDoom.AotBlocks[0x187fc] = function(S)
        -- 0x000187fc LUI
        S.R15 = 0x2c000
        -- 0x00018800 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1877c else S.pc = 0x18804 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x187fc] = 2

EsoDoom.AotBlocks[0x18804] = function(S)
        -- 0x00018804 LUI
        S.R10 = 0x67000
        -- 0x00018808 ADDI
        S.R10 = BitAnd((S.R10 + (-1704)), 0xFFFFFFFF)
        -- 0x0001880c JAL
        S.R1 = 0x18810
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x18804] = 3

EsoDoom.AotBlocks[0x18810] = function(S)
        -- 0x00018810 JAL
        S.pc = 0x1877c
        return
end
EsoDoom.AotBlockInsnCounts[0x18810] = 1

EsoDoom.AotBlocks[0x18814] = function(S)
        -- 0x00018814 LUI
        S.R10 = 0x67000
        -- 0x00018818 ADDI
        S.R10 = BitAnd((S.R10 + (-1776)), 0xFFFFFFFF)
        -- 0x0001881c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00018820 JAL
        S.R1 = 0x18824
        S.pc = 0x1f438
        return
end
EsoDoom.AotBlockInsnCounts[0x18814] = 4

EsoDoom.AotBlocks[0x18824] = function(S)
        -- 0x00018824 ADDI
        S.R11 = BitAnd((S.R19 + (-1780)), 0xFFFFFFFF)
        -- 0x00018828 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001882c JAL
        S.R1 = 0x18830
        S.pc = 0x523c8
        return
end
EsoDoom.AotBlockInsnCounts[0x18824] = 3

EsoDoom.AotBlocks[0x18830] = function(S)
        -- 0x00018830 SW
        S.mem[(S.R3 + (-272))] = S.R10
        -- 0x00018834 BEQ
        if S.R10 == S.R0 then S.pc = 0x1888c else S.pc = 0x18838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18830] = 2

EsoDoom.AotBlocks[0x18838] = function(S)
        -- 0x00018838 LUI
        S.R19 = 0x497000
        -- 0x0001883c ADDI
        S.R10 = BitAnd((S.R19 + (2020)), 0xFFFFFFFF)
        -- 0x00018840 SW
        S.mem[(S.R3 + (-276))] = S.R0
        -- 0x00018844 JAL
        S.R1 = 0x18848
        S.pc = 0x2db38
        return
end
EsoDoom.AotBlockInsnCounts[0x18838] = 4

EsoDoom.AotBlocks[0x18848] = function(S)
        -- 0x00018848 JAL
        S.R1 = 0x1884c
        S.pc = 0x2e418
        return
end
EsoDoom.AotBlockInsnCounts[0x18848] = 1

EsoDoom.AotBlocks[0x1884c] = function(S)
        -- 0x0001884c JAL
        S.R1 = 0x18850
        S.pc = 0x2ff98
        return
end
EsoDoom.AotBlockInsnCounts[0x1884c] = 1

EsoDoom.AotBlocks[0x18850] = function(S)
        -- 0x00018850 JAL
        S.R1 = 0x18854
        S.pc = 0x31314
        return
end
EsoDoom.AotBlockInsnCounts[0x18850] = 1

EsoDoom.AotBlocks[0x18854] = function(S)
        -- 0x00018854 JAL
        S.R1 = 0x18858
        S.pc = 0x3214c
        return
end
EsoDoom.AotBlockInsnCounts[0x18854] = 1

EsoDoom.AotBlocks[0x18858] = function(S)
        -- 0x00018858 JAL
        S.R1 = 0x1885c
        S.pc = 0x2e3ac
        return
end
EsoDoom.AotBlockInsnCounts[0x18858] = 1

EsoDoom.AotBlocks[0x1885c] = function(S)
        -- 0x0001885c LW
        S.R15 = S.mem[(S.R3 + (-1752))] or 0
        -- 0x00018860 BNE
        if S.R15 ~= S.R0 then S.pc = 0x188ac else S.pc = 0x18864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1885c] = 2

EsoDoom.AotBlocks[0x18864] = function(S)
        -- 0x00018864 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018868 JAL
        S.R1 = 0x1886c
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x18864] = 2

EsoDoom.AotBlocks[0x1886c] = function(S)
        -- 0x0001886c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00018870 BEQ
        if S.R20 == S.R0 then S.pc = 0x188a4 else S.pc = 0x18874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1886c] = 2

EsoDoom.AotBlocks[0x18874] = function(S)
        -- 0x00018874 LUI
        S.R10 = 0x67000
        -- 0x00018878 ADDI
        S.R10 = BitAnd((S.R10 + (-1680)), 0xFFFFFFFF)
        -- 0x0001887c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018880 JAL
        S.R1 = 0x18884
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x18874] = 4

EsoDoom.AotBlocks[0x18884] = function(S)
        -- 0x00018884 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00018888 JAL
        S.pc = 0x18784
        return
end
EsoDoom.AotBlockInsnCounts[0x18884] = 2

EsoDoom.AotBlocks[0x1888c] = function(S)
        -- 0x0001888c LUI
        S.R10 = 0x67000
        -- 0x00018890 ADDI
        S.R10 = BitAnd((S.R10 + (-1760)), 0xFFFFFFFF)
        -- 0x00018894 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00018898 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001889c JAL
        S.R1 = 0x188a0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x1888c] = 5

EsoDoom.AotBlocks[0x188a0] = function(S)
        -- 0x000188a0 JAL
        S.pc = 0x18838
        return
end
EsoDoom.AotBlockInsnCounts[0x188a0] = 1

EsoDoom.AotBlocks[0x188a4] = function(S)
        -- 0x000188a4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000188a8 JAL
        S.pc = 0x18784
        return
end
EsoDoom.AotBlockInsnCounts[0x188a4] = 2

EsoDoom.AotBlocks[0x188ac] = function(S)
        -- 0x000188ac LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000188b0 JAL
        S.R1 = 0x188b4
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x188ac] = 2

EsoDoom.AotBlocks[0x188b4] = function(S)
        -- 0x000188b4 LUI
        S.R15 = 0x2c000
        -- 0x000188b8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18864 else S.pc = 0x188bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x188b4] = 2

EsoDoom.AotBlocks[0x188bc] = function(S)
        -- 0x000188bc LUI
        S.R10 = 0x67000
        -- 0x000188c0 ADDI
        S.R10 = BitAnd((S.R10 + (-1704)), 0xFFFFFFFF)
        -- 0x000188c4 JAL
        S.R1 = 0x188c8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x188bc] = 3

EsoDoom.AotBlocks[0x188c8] = function(S)
        -- 0x000188c8 JAL
        S.pc = 0x18864
        return
end
EsoDoom.AotBlockInsnCounts[0x188c8] = 1

EsoDoom.AotBlocks[0x188cc] = function(S)
        -- 0x000188cc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000188d0 SW
        S.mem[(S.R3 + (-912))] = S.R10
        -- 0x000188d4 SW
        S.mem[(S.R3 + (-916))] = S.R11
        -- 0x000188d8 SW
        S.mem[(S.R3 + (-920))] = S.R12
        -- 0x000188dc SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000188e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x188cc] = 6

EsoDoom.AotBlocks[0x188e4] = function(S)
        -- 0x000188e4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000188e8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000188ec LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x000188f0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000188f4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000188f8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000188fc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00018900 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00018904 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00018908 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001890c BEQ
        if S.R15 == S.R0 then S.pc = 0x18914 else S.pc = 0x18910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x188e4] = 11

EsoDoom.AotBlocks[0x18910] = function(S)
        -- 0x00018910 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00018914 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018918 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001891c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18924 else S.pc = 0x18920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18910] = 4

EsoDoom.AotBlocks[0x18914] = function(S)
        -- 0x00018914 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018918 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001891c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18924 else S.pc = 0x18920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18914] = 3

EsoDoom.AotBlocks[0x18920] = function(S)
        -- 0x00018920 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00018924 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018928 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001892c BGEU
        if S.R15 >= S.R14 then S.pc = 0x18ae0 else S.pc = 0x18930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18920] = 4

EsoDoom.AotBlocks[0x18924] = function(S)
        -- 0x00018924 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018928 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001892c BGEU
        if S.R15 >= S.R14 then S.pc = 0x18ae0 else S.pc = 0x18930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18924] = 3

EsoDoom.AotBlocks[0x18930] = function(S)
        -- 0x00018930 BEQ
        if S.R8 == S.R0 then S.pc = 0x18af4 else S.pc = 0x18934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18930] = 1

EsoDoom.AotBlocks[0x18934] = function(S)
        -- 0x00018934 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018938 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18b00 else S.pc = 0x1893c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18934] = 2

EsoDoom.AotBlocks[0x1893c] = function(S)
        -- 0x0001893c LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018940 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18948 else S.pc = 0x18944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1893c] = 2

EsoDoom.AotBlocks[0x18944] = function(S)
        -- 0x00018944 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018948 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18b04 else S.pc = 0x1894c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18944] = 2

EsoDoom.AotBlocks[0x18948] = function(S)
        -- 0x00018948 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18b04 else S.pc = 0x1894c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18948] = 1

EsoDoom.AotBlocks[0x1894c] = function(S)
        -- 0x0001894c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018950 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18964 else S.pc = 0x18954 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1894c] = 2

EsoDoom.AotBlocks[0x18954] = function(S)
        -- 0x00018954 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018958 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001895c BEQ
        if S.R13 == S.R14 then S.pc = 0x18964 else S.pc = 0x18960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18954] = 3

EsoDoom.AotBlocks[0x18960] = function(S)
        -- 0x00018960 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00018964 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00018968 JAL
        S.R1 = 0x1896c
        S.pc = 0x1f56c
        return
end
EsoDoom.AotBlockInsnCounts[0x18960] = 3

EsoDoom.AotBlocks[0x18964] = function(S)
        -- 0x00018964 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00018968 JAL
        S.R1 = 0x1896c
        S.pc = 0x1f56c
        return
end
EsoDoom.AotBlockInsnCounts[0x18964] = 2

EsoDoom.AotBlocks[0x1896c] = function(S)
        -- 0x0001896c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018970 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018974 LW
        S.R14 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018978 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x18c08 else S.pc = 0x1897c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1896c] = 4

EsoDoom.AotBlocks[0x1897c] = function(S)
        -- 0x0001897c LW
        S.R15 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018980 BEQ
        if S.R15 == S.R0 then S.pc = 0x18b0c else S.pc = 0x18984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1897c] = 2

EsoDoom.AotBlocks[0x18984] = function(S)
        -- 0x00018984 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018988 SW
        S.mem[(S.R3 + (-720))] = S.R13
        -- 0x0001898c BEQ
        if S.R14 == S.R0 then S.pc = 0x18b14 else S.pc = 0x18990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18984] = 3

EsoDoom.AotBlocks[0x18990] = function(S)
        -- 0x00018990 LUI
        S.R15 = 0x48b000
        -- 0x00018994 ADDI
        S.R15 = BitAnd((S.R15 + (-1456)), 0xFFFFFFFF)
        -- 0x00018998 LW
        S.R14 = S.mem[(S.R15 + (1076))] or 0
        -- 0x0001899c LW
        S.R11 = S.mem[(S.R15 + (1104))] or 0
        -- 0x000189a0 LW
        S.R6 = S.mem[(S.R15 + (1132))] or 0
        -- 0x000189a4 LW
        S.R17 = S.mem[(S.R15 + (1160))] or 0
        -- 0x000189a8 LW
        S.R16 = S.mem[(S.R15 + (1188))] or 0
        -- 0x000189ac LW
        S.R10 = S.mem[(S.R15 + (1216))] or 0
        -- 0x000189b0 LW
        S.R13 = S.mem[(S.R15 + (1244))] or 0
        -- 0x000189b4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000189b8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000189bc SW
        S.mem[(S.R15 + (1076))] = S.R14
        -- 0x000189c0 LW
        S.R14 = S.mem[(S.R15 + (1272))] or 0
        -- 0x000189c4 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 1), 0xFFFFFFFF)
        -- 0x000189c8 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x000189cc SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x000189d0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x000189d4 SW
        S.mem[(S.R15 + (1104))] = S.R11
        -- 0x000189d8 LW
        S.R11 = S.mem[(S.R15 + (1300))] or 0
        -- 0x000189dc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000189e0 SW
        S.mem[(S.R15 + (1132))] = S.R6
        -- 0x000189e4 SW
        S.mem[(S.R15 + (1160))] = S.R17
        -- 0x000189e8 LW
        S.R6 = S.mem[(S.R15 + (1328))] or 0
        -- 0x000189ec LW
        S.R17 = S.mem[(S.R15 + (1356))] or 0
        -- 0x000189f0 SW
        S.mem[(S.R15 + (1188))] = S.R16
        -- 0x000189f4 SW
        S.mem[(S.R15 + (1216))] = S.R10
        -- 0x000189f8 LW
        S.R16 = S.mem[(S.R15 + (1384))] or 0
        -- 0x000189fc LW
        S.R10 = S.mem[(S.R15 + (1412))] or 0
        -- 0x00018a00 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00018a04 SW
        S.mem[(S.R15 + (1244))] = S.R13
        -- 0x00018a08 LUI
        S.R13 = 0x485000
        -- 0x00018a0c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00018a10 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00018a14 SW
        S.mem[(S.R15 + (1272))] = S.R14
        -- 0x00018a18 LUI
        S.R14 = 0x1000
        -- 0x00018a1c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00018a20 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 1), 0xFFFFFFFF)
        -- 0x00018a24 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x00018a28 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00018a2c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00018a30 SW
        S.mem[(S.R15 + (1300))] = S.R11
        -- 0x00018a34 LUI
        S.R11 = 0x140000
        -- 0x00018a38 SW
        S.mem[(S.R15 + (1328))] = S.R6
        -- 0x00018a3c SW
        S.mem[(S.R15 + (1356))] = S.R17
        -- 0x00018a40 SW
        S.mem[(S.R15 + (1384))] = S.R16
        -- 0x00018a44 SW
        S.mem[(S.R15 + (1412))] = S.R10
        -- 0x00018a48 SW
        S.mem[(S.R13 + (1532))] = S.R11
        -- 0x00018a4c SW
        S.mem[(S.R14 + (-1092))] = S.R11
        -- 0x00018a50 SW
        S.mem[(S.R14 + (-1184))] = S.R11
        -- 0x00018a54 LUI
        S.R15 = 0x498000
        -- 0x00018a58 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018a5c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00018a60 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018a64 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018a68 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00018a6c SW
        S.mem[(S.R3 + (-716))] = S.R20
        -- 0x00018a70 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00018a74 SW
        S.mem[(S.R15 + (292))] = S.R14
        -- 0x00018a78 SW
        S.mem[(S.R15 + (580))] = S.R14
        -- 0x00018a7c SW
        S.mem[(S.R15 + (868))] = S.R14
        -- 0x00018a80 SW
        S.mem[(S.R3 + (-748))] = S.R13
        -- 0x00018a84 SW
        S.mem[(S.R3 + (-764))] = S.R13
        -- 0x00018a88 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00018a8c SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018a90 SW
        S.mem[(S.R3 + (-724))] = S.R8
        -- 0x00018a94 SW
        S.mem[(S.R3 + (-728))] = S.R9
        -- 0x00018a98 BEQ
        if S.R11 == S.R14 then S.pc = 0x18bec else S.pc = 0x18a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18990] = 67

EsoDoom.AotBlocks[0x189d4] = function(S)
        -- 0x000189d4 SW
        S.mem[(S.R15 + (1104))] = S.R11
        -- 0x000189d8 LW
        S.R11 = S.mem[(S.R15 + (1300))] or 0
        -- 0x000189dc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x000189e0 SW
        S.mem[(S.R15 + (1132))] = S.R6
        -- 0x000189e4 SW
        S.mem[(S.R15 + (1160))] = S.R17
        -- 0x000189e8 LW
        S.R6 = S.mem[(S.R15 + (1328))] or 0
        -- 0x000189ec LW
        S.R17 = S.mem[(S.R15 + (1356))] or 0
        -- 0x000189f0 SW
        S.mem[(S.R15 + (1188))] = S.R16
        -- 0x000189f4 SW
        S.mem[(S.R15 + (1216))] = S.R10
        -- 0x000189f8 LW
        S.R16 = S.mem[(S.R15 + (1384))] or 0
        -- 0x000189fc LW
        S.R10 = S.mem[(S.R15 + (1412))] or 0
        -- 0x00018a00 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00018a04 SW
        S.mem[(S.R15 + (1244))] = S.R13
        -- 0x00018a08 LUI
        S.R13 = 0x485000
        -- 0x00018a0c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00018a10 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00018a14 SW
        S.mem[(S.R15 + (1272))] = S.R14
        -- 0x00018a18 LUI
        S.R14 = 0x1000
        -- 0x00018a1c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00018a20 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 1), 0xFFFFFFFF)
        -- 0x00018a24 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x00018a28 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00018a2c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00018a30 SW
        S.mem[(S.R15 + (1300))] = S.R11
        -- 0x00018a34 LUI
        S.R11 = 0x140000
        -- 0x00018a38 SW
        S.mem[(S.R15 + (1328))] = S.R6
        -- 0x00018a3c SW
        S.mem[(S.R15 + (1356))] = S.R17
        -- 0x00018a40 SW
        S.mem[(S.R15 + (1384))] = S.R16
        -- 0x00018a44 SW
        S.mem[(S.R15 + (1412))] = S.R10
        -- 0x00018a48 SW
        S.mem[(S.R13 + (1532))] = S.R11
        -- 0x00018a4c SW
        S.mem[(S.R14 + (-1092))] = S.R11
        -- 0x00018a50 SW
        S.mem[(S.R14 + (-1184))] = S.R11
        -- 0x00018a54 LUI
        S.R15 = 0x498000
        -- 0x00018a58 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018a5c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00018a60 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018a64 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018a68 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00018a6c SW
        S.mem[(S.R3 + (-716))] = S.R20
        -- 0x00018a70 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00018a74 SW
        S.mem[(S.R15 + (292))] = S.R14
        -- 0x00018a78 SW
        S.mem[(S.R15 + (580))] = S.R14
        -- 0x00018a7c SW
        S.mem[(S.R15 + (868))] = S.R14
        -- 0x00018a80 SW
        S.mem[(S.R3 + (-748))] = S.R13
        -- 0x00018a84 SW
        S.mem[(S.R3 + (-764))] = S.R13
        -- 0x00018a88 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00018a8c SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018a90 SW
        S.mem[(S.R3 + (-724))] = S.R8
        -- 0x00018a94 SW
        S.mem[(S.R3 + (-728))] = S.R9
        -- 0x00018a98 BEQ
        if S.R11 == S.R14 then S.pc = 0x18bec else S.pc = 0x18a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x189d4] = 50

EsoDoom.AotBlocks[0x18a54] = function(S)
        -- 0x00018a54 LUI
        S.R15 = 0x498000
        -- 0x00018a58 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018a5c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00018a60 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018a64 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018a68 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00018a6c SW
        S.mem[(S.R3 + (-716))] = S.R20
        -- 0x00018a70 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00018a74 SW
        S.mem[(S.R15 + (292))] = S.R14
        -- 0x00018a78 SW
        S.mem[(S.R15 + (580))] = S.R14
        -- 0x00018a7c SW
        S.mem[(S.R15 + (868))] = S.R14
        -- 0x00018a80 SW
        S.mem[(S.R3 + (-748))] = S.R13
        -- 0x00018a84 SW
        S.mem[(S.R3 + (-764))] = S.R13
        -- 0x00018a88 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00018a8c SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018a90 SW
        S.mem[(S.R3 + (-724))] = S.R8
        -- 0x00018a94 SW
        S.mem[(S.R3 + (-728))] = S.R9
        -- 0x00018a98 BEQ
        if S.R11 == S.R14 then S.pc = 0x18bec else S.pc = 0x18a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a54] = 18

EsoDoom.AotBlocks[0x18a9c] = function(S)
        -- 0x00018a9c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018aa0 BEQ
        if S.R8 == S.R15 then S.pc = 0x18c24 else S.pc = 0x18aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a9c] = 2

EsoDoom.AotBlocks[0x18aa4] = function(S)
        -- 0x00018aa4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018aa8 BEQ
        if S.R8 == S.R15 then S.pc = 0x18c30 else S.pc = 0x18aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x18aa4] = 2

EsoDoom.AotBlocks[0x18aac] = function(S)
        -- 0x00018aac BEQ
        if S.R8 == S.R14 then S.pc = 0x18bfc else S.pc = 0x18ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18aac] = 1

EsoDoom.AotBlocks[0x18ab0] = function(S)
        -- 0x00018ab0 LUI
        S.R10 = 0x67000
        -- 0x00018ab4 ADDI
        S.R10 = BitAnd((S.R10 + (-1920)), 0xFFFFFFFF)
        -- 0x00018ab8 JAL
        S.R1 = 0x18abc
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x18ab0] = 3

EsoDoom.AotBlocks[0x18ab8] = function(S)
        -- 0x00018ab8 JAL
        S.R1 = 0x18abc
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x18ab8] = 1

EsoDoom.AotBlocks[0x18abc] = function(S)
        -- 0x00018abc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00018ac0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00018ac4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00018ac8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00018acc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018ad0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018ad4 SW
        S.mem[(S.R3 + (396))] = S.R10
        -- 0x00018ad8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00018adc JAL
        S.pc = 0x170f8
        return
end
EsoDoom.AotBlockInsnCounts[0x18abc] = 9

EsoDoom.AotBlocks[0x18ae0] = function(S)
        -- 0x00018ae0 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18afc else S.pc = 0x18ae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ae0] = 1

EsoDoom.AotBlocks[0x18ae4] = function(S)
        -- 0x00018ae4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018ae8 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18934 else S.pc = 0x18aec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ae4] = 2

EsoDoom.AotBlocks[0x18aec] = function(S)
        -- 0x00018aec ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00018af0 JAL
        S.pc = 0x1893c
        return
end
EsoDoom.AotBlockInsnCounts[0x18aec] = 2

EsoDoom.AotBlocks[0x18af4] = function(S)
        -- 0x00018af4 ADDI
        S.R8 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018af8 JAL
        S.pc = 0x1893c
        return
end
EsoDoom.AotBlockInsnCounts[0x18af4] = 2

EsoDoom.AotBlocks[0x18afc] = function(S)
        -- 0x00018afc ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018b00 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1894c else S.pc = 0x18b04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18afc] = 2

EsoDoom.AotBlocks[0x18b00] = function(S)
        -- 0x00018b00 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1894c else S.pc = 0x18b04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b00] = 1

EsoDoom.AotBlocks[0x18b04] = function(S)
        -- 0x00018b04 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018b08 JAL
        S.pc = 0x18964
        return
end
EsoDoom.AotBlockInsnCounts[0x18b04] = 2

EsoDoom.AotBlocks[0x18b0c] = function(S)
        -- 0x00018b0c SW
        S.mem[(S.R3 + (-720))] = S.R0
        -- 0x00018b10 BNE
        if S.R14 ~= S.R0 then S.pc = 0x18990 else S.pc = 0x18b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b0c] = 2

EsoDoom.AotBlocks[0x18b14] = function(S)
        -- 0x00018b14 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018b18 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018b1c BNE
        if S.R14 ~= S.R15 then S.pc = 0x18a54 else S.pc = 0x18b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b14] = 3

EsoDoom.AotBlocks[0x18b20] = function(S)
        -- 0x00018b20 LUI
        S.R15 = 0x48b000
        -- 0x00018b24 ADDI
        S.R15 = BitAnd((S.R15 + (-1456)), 0xFFFFFFFF)
        -- 0x00018b28 LW
        S.R14 = S.mem[(S.R15 + (1076))] or 0
        -- 0x00018b2c LW
        S.R6 = S.mem[(S.R15 + (1104))] or 0
        -- 0x00018b30 LW
        S.R17 = S.mem[(S.R15 + (1132))] or 0
        -- 0x00018b34 LW
        S.R16 = S.mem[(S.R15 + (1160))] or 0
        -- 0x00018b38 LW
        S.R10 = S.mem[(S.R15 + (1188))] or 0
        -- 0x00018b3c LW
        S.R11 = S.mem[(S.R15 + (1216))] or 0
        -- 0x00018b40 LW
        S.R13 = S.mem[(S.R15 + (1244))] or 0
        -- 0x00018b44 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00018b48 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00018b4c SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00018b50 SW
        S.mem[(S.R15 + (1076))] = S.R14
        -- 0x00018b54 LW
        S.R14 = S.mem[(S.R15 + (1272))] or 0
        -- 0x00018b58 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00018b5c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00018b60 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00018b64 SW
        S.mem[(S.R15 + (1104))] = S.R6
        -- 0x00018b68 SW
        S.mem[(S.R15 + (1132))] = S.R17
        -- 0x00018b6c LW
        S.R6 = S.mem[(S.R15 + (1300))] or 0
        -- 0x00018b70 LW
        S.R17 = S.mem[(S.R15 + (1328))] or 0
        -- 0x00018b74 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00018b78 SW
        S.mem[(S.R15 + (1160))] = S.R16
        -- 0x00018b7c SW
        S.mem[(S.R15 + (1188))] = S.R10
        -- 0x00018b80 LW
        S.R16 = S.mem[(S.R15 + (1356))] or 0
        -- 0x00018b84 LW
        S.R10 = S.mem[(S.R15 + (1384))] or 0
        -- 0x00018b88 SW
        S.mem[(S.R15 + (1216))] = S.R11
        -- 0x00018b8c LW
        S.R11 = S.mem[(S.R15 + (1412))] or 0
        -- 0x00018b90 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00018b94 SW
        S.mem[(S.R15 + (1244))] = S.R13
        -- 0x00018b98 LUI
        S.R13 = 0x485000
        -- 0x00018b9c SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00018ba0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00018ba4 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00018ba8 SW
        S.mem[(S.R15 + (1272))] = S.R14
        -- 0x00018bac LUI
        S.R14 = 0x1000
        -- 0x00018bb0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00018bb4 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00018bb8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00018bbc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00018bc0 SW
        S.mem[(S.R15 + (1300))] = S.R6
        -- 0x00018bc4 SW
        S.mem[(S.R15 + (1328))] = S.R17
        -- 0x00018bc8 LUI
        S.R6 = 0xf0000
        -- 0x00018bcc LUI
        S.R17 = 0xa0000
        -- 0x00018bd0 SW
        S.mem[(S.R15 + (1356))] = S.R16
        -- 0x00018bd4 SW
        S.mem[(S.R15 + (1384))] = S.R10
        -- 0x00018bd8 SW
        S.mem[(S.R15 + (1412))] = S.R11
        -- 0x00018bdc SW
        S.mem[(S.R13 + (1532))] = S.R6
        -- 0x00018be0 SW
        S.mem[(S.R14 + (-1092))] = S.R17
        -- 0x00018be4 SW
        S.mem[(S.R14 + (-1184))] = S.R17
        -- 0x00018be8 JAL
        S.pc = 0x18a54
        return
end
EsoDoom.AotBlockInsnCounts[0x18b20] = 51

EsoDoom.AotBlocks[0x18bec] = function(S)
        -- 0x00018bec ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00018bf0 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18ab0 else S.pc = 0x18bf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18bec] = 2

EsoDoom.AotBlocks[0x18bf4] = function(S)
        -- 0x00018bf4 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00018bf8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x18c24 else S.pc = 0x18bfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18bf4] = 2

EsoDoom.AotBlocks[0x18bfc] = function(S)
        -- 0x00018bfc LUI
        S.R10 = 0x67000
        -- 0x00018c00 ADDI
        S.R10 = BitAnd((S.R10 + (-1912)), 0xFFFFFFFF)
        -- 0x00018c04 JAL
        S.pc = 0x18ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x18bfc] = 3

EsoDoom.AotBlocks[0x18c08] = function(S)
        -- 0x00018c08 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018c0c SW
        S.mem[(S.R3 + (-720))] = S.R13
        -- 0x00018c10 BNE
        if S.R14 ~= S.R0 then S.pc = 0x18990 else S.pc = 0x18c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18c08] = 3

EsoDoom.AotBlocks[0x18c14] = function(S)
        -- 0x00018c14 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018c18 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018c1c BNE
        if S.R14 ~= S.R15 then S.pc = 0x18990 else S.pc = 0x18c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18c14] = 3

EsoDoom.AotBlocks[0x18c20] = function(S)
        -- 0x00018c20 JAL
        S.pc = 0x18a54
        return
end
EsoDoom.AotBlockInsnCounts[0x18c20] = 1

EsoDoom.AotBlocks[0x18c24] = function(S)
        -- 0x00018c24 LUI
        S.R10 = 0x67000
        -- 0x00018c28 ADDI
        S.R10 = BitAnd((S.R10 + (-1904)), 0xFFFFFFFF)
        -- 0x00018c2c JAL
        S.pc = 0x18ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x18c24] = 3

EsoDoom.AotBlocks[0x18c30] = function(S)
        -- 0x00018c30 LUI
        S.R10 = 0x67000
        -- 0x00018c34 ADDI
        S.R10 = BitAnd((S.R10 + (-1568)), 0xFFFFFFFF)
        -- 0x00018c38 JAL
        S.pc = 0x18ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x18c30] = 3

EsoDoom.AotBlocks[0x18c3c] = function(S)
        -- 0x00018c3c LUI
        S.R11 = 0x67000
        -- 0x00018c40 LUI
        S.R10 = 0x497000
        -- 0x00018c44 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00018c48 ADDI
        S.R11 = BitAnd((S.R11 + (-1560)), 0xFFFFFFFF)
        -- 0x00018c4c ADDI
        S.R10 = BitAnd((S.R10 + (1636)), 0xFFFFFFFF)
        -- 0x00018c50 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018c54 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018c58 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00018c5c JAL
        S.R1 = 0x18c60
        S.pc = 0x523c8
        return
end
EsoDoom.AotBlockInsnCounts[0x18c3c] = 9

EsoDoom.AotBlocks[0x18c60] = function(S)
        -- 0x00018c60 SW
        S.mem[(S.R3 + (-272))] = S.R10
        -- 0x00018c64 BEQ
        if S.R10 == S.R0 then S.pc = 0x18ce0 else S.pc = 0x18c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18c60] = 2

EsoDoom.AotBlocks[0x18c68] = function(S)
        -- 0x00018c68 SW
        S.mem[(S.R3 + (-276))] = S.R0
        -- 0x00018c6c JAL
        S.R1 = 0x18c70
        S.pc = 0x2df70
        return
end
EsoDoom.AotBlockInsnCounts[0x18c68] = 2

EsoDoom.AotBlocks[0x18c70] = function(S)
        -- 0x00018c70 BEQ
        if S.R10 == S.R0 then S.pc = 0x18ccc else S.pc = 0x18c74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18c70] = 1

EsoDoom.AotBlocks[0x18c74] = function(S)
        -- 0x00018c74 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018c78 LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018c7c LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018c80 LW
        S.R14 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018c84 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00018c88 JAL
        S.R1 = 0x18c8c
        S.pc = 0x188e4
        return
end
EsoDoom.AotBlockInsnCounts[0x18c74] = 6

EsoDoom.AotBlocks[0x18c7c] = function(S)
        -- 0x00018c7c LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018c80 LW
        S.R14 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018c84 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00018c88 JAL
        S.R1 = 0x18c8c
        S.pc = 0x188e4
        return
end
EsoDoom.AotBlockInsnCounts[0x18c7c] = 4

EsoDoom.AotBlocks[0x18c8c] = function(S)
        -- 0x00018c8c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018c90 SW
        S.mem[(S.R3 + (-112))] = S.R14
        -- 0x00018c94 JAL
        S.R1 = 0x18c98
        S.pc = 0x2f1a8
        return
end
EsoDoom.AotBlockInsnCounts[0x18c8c] = 3

EsoDoom.AotBlocks[0x18c98] = function(S)
        -- 0x00018c98 JAL
        S.R1 = 0x18c9c
        S.pc = 0x30920
        return
end
EsoDoom.AotBlockInsnCounts[0x18c98] = 1

EsoDoom.AotBlocks[0x18c9c] = function(S)
        -- 0x00018c9c JAL
        S.R1 = 0x18ca0
        S.pc = 0x31a40
        return
end
EsoDoom.AotBlockInsnCounts[0x18c9c] = 1

EsoDoom.AotBlocks[0x18ca0] = function(S)
        -- 0x00018ca0 JAL
        S.R1 = 0x18ca4
        S.pc = 0x32ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x18ca0] = 1

EsoDoom.AotBlocks[0x18ca4] = function(S)
        -- 0x00018ca4 JAL
        S.R1 = 0x18ca8
        S.pc = 0x2e330
        return
end
EsoDoom.AotBlockInsnCounts[0x18ca4] = 1

EsoDoom.AotBlocks[0x18ca8] = function(S)
        -- 0x00018ca8 BEQ
        if S.R10 == S.R0 then S.pc = 0x18cf0 else S.pc = 0x18cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ca8] = 1

EsoDoom.AotBlocks[0x18cac] = function(S)
        -- 0x00018cac LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018cb0 JAL
        S.R1 = 0x18cb4
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x18cac] = 2

EsoDoom.AotBlocks[0x18cb4] = function(S)
        -- 0x00018cb4 LW
        S.R15 = S.mem[(S.R3 + (128))] or 0
        -- 0x00018cb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18d0c else S.pc = 0x18cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x18cb4] = 2

EsoDoom.AotBlocks[0x18cbc] = function(S)
        -- 0x00018cbc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018cc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018cc4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018cc8 JAL
        S.pc = 0x3b914
        return
end
EsoDoom.AotBlockInsnCounts[0x18cbc] = 4

EsoDoom.AotBlocks[0x18ccc] = function(S)
        -- 0x00018ccc LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018cd0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018cd4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018cd8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018cdc JAL
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x18ccc] = 5

EsoDoom.AotBlocks[0x18ce0] = function(S)
        -- 0x00018ce0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018ce4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018ce8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018cec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ce0] = 4

EsoDoom.AotBlocks[0x18cf0] = function(S)
        -- 0x00018cf0 LUI
        S.R10 = 0x67000
        -- 0x00018cf4 ADDI
        S.R10 = BitAnd((S.R10 + (-1556)), 0xFFFFFFFF)
        -- 0x00018cf8 JAL
        S.R1 = 0x18cfc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x18cf0] = 3

EsoDoom.AotBlocks[0x18cfc] = function(S)
        -- 0x00018cfc LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018d00 JAL
        S.R1 = 0x18d04
        S.pc = 0x51a58
        return
end
EsoDoom.AotBlockInsnCounts[0x18cfc] = 2

EsoDoom.AotBlocks[0x18d04] = function(S)
        -- 0x00018d04 LW
        S.R15 = S.mem[(S.R3 + (128))] or 0
        -- 0x00018d08 BEQ
        if S.R15 == S.R0 then S.pc = 0x18cbc else S.pc = 0x18d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d04] = 2

EsoDoom.AotBlocks[0x18d0c] = function(S)
        -- 0x00018d0c JAL
        S.R1 = 0x18d10
        S.pc = 0x3c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x18d0c] = 1

EsoDoom.AotBlocks[0x18d10] = function(S)
        -- 0x00018d10 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018d14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018d18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018d1c JAL
        S.pc = 0x3b914
        return
end
EsoDoom.AotBlockInsnCounts[0x18d10] = 4

EsoDoom.AotBlocks[0x18d20] = function(S)
        -- 0x00018d20 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00018d24 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018d28 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018d2c SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x00018d30 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00018d34 JAL
        S.R1 = 0x18d38
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x18d20] = 6

EsoDoom.AotBlocks[0x18d38] = function(S)
        -- 0x00018d38 ADDI
        S.R8 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x00018d3c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00018d40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018d44 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018d48 JAL
        S.R1 = 0x18d4c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x18d38] = 5

EsoDoom.AotBlocks[0x18d4c] = function(S)
        -- 0x00018d4c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018d50 LUI
        S.R12 = 0x67000
        -- 0x00018d54 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018d58 ADDI
        S.R12 = BitAnd((S.R12 + (-1540)), 0xFFFFFFFF)
        -- 0x00018d5c SW
        S.mem[(S.R3 + (-800))] = S.R10
        -- 0x00018d60 JAL
        S.R1 = 0x18d64
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x18d4c] = 6

EsoDoom.AotBlocks[0x18d64] = function(S)
        -- 0x00018d64 LUI
        S.R10 = 0x67000
        -- 0x00018d68 ADDI
        S.R10 = BitAnd((S.R10 + (-1532)), 0xFFFFFFFF)
        -- 0x00018d6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018d70 JAL
        S.R1 = 0x18d74
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x18d64] = 4

EsoDoom.AotBlocks[0x18d74] = function(S)
        -- 0x00018d74 BNE
        if S.R10 ~= S.R0 then S.pc = 0x18db0 else S.pc = 0x18d78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d74] = 1

EsoDoom.AotBlocks[0x18d78] = function(S)
        -- 0x00018d78 LUI
        S.R8 = 0x20000
        -- 0x00018d7c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018d80 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00018d84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018d88 JAL
        S.R1 = 0x18d8c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x18d78] = 5

EsoDoom.AotBlocks[0x18d80] = function(S)
        -- 0x00018d80 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00018d84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018d88 JAL
        S.R1 = 0x18d8c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x18d80] = 3

EsoDoom.AotBlocks[0x18d8c] = function(S)
        -- 0x00018d8c ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x00018d90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018d94 SW
        S.mem[(S.R3 + (-832))] = S.R8
        -- 0x00018d98 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018d9c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018da0 SW
        S.mem[(S.R3 + (-824))] = S.R10
        -- 0x00018da4 SW
        S.mem[(S.R3 + (-804))] = S.R14
        -- 0x00018da8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018dac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d8c] = 9

EsoDoom.AotBlocks[0x18db0] = function(S)
        -- 0x00018db0 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00018db4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00018db8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00018dbc LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00018dc0 JAL
        S.R1 = 0x18dc4
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x18db0] = 5

EsoDoom.AotBlocks[0x18dc4] = function(S)
        -- 0x00018dc4 SLLI
        S.R10 = BitAnd((S.R10 * 1024), 0xFFFFFFFF)
        -- 0x00018dc8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018dcc JAL
        S.pc = 0x18d80
        return
end
EsoDoom.AotBlockInsnCounts[0x18dc4] = 3

EsoDoom.AotBlocks[0x18dd0] = function(S)
        -- 0x00018dd0 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018dd4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018dd8 BEQ
        if S.R15 == S.R14 then S.pc = 0x18dfc else S.pc = 0x18ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x18dd0] = 3

EsoDoom.AotBlocks[0x18ddc] = function(S)
        -- 0x00018ddc BLTU
        if S.R14 < S.R15 then S.pc = 0x18dec else S.pc = 0x18de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ddc] = 1

EsoDoom.AotBlocks[0x18de0] = function(S)
        -- 0x00018de0 BEQ
        if S.R15 == S.R0 then S.pc = 0x18e04 else S.pc = 0x18de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18de0] = 1

EsoDoom.AotBlocks[0x18de4] = function(S)
        -- 0x00018de4 ADDI
        S.R10 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00018de8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18de4] = 2

EsoDoom.AotBlocks[0x18dec] = function(S)
        -- 0x00018dec ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018df0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x18e28 else S.pc = 0x18df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18dec] = 2

EsoDoom.AotBlocks[0x18df4] = function(S)
        -- 0x00018df4 ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00018df8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18df4] = 2

EsoDoom.AotBlocks[0x18dfc] = function(S)
        -- 0x00018dfc ADDI
        S.R10 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x00018e00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18dfc] = 2

EsoDoom.AotBlocks[0x18e04] = function(S)
        -- 0x00018e04 LUI
        S.R10 = 0x67000
        -- 0x00018e08 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00018e0c ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x00018e10 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00018e14 JAL
        S.R1 = 0x18e18
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x18e04] = 5

EsoDoom.AotBlocks[0x18e18] = function(S)
        -- 0x00018e18 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018e1c ADDI
        S.R10 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00018e20 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018e24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e18] = 4

EsoDoom.AotBlocks[0x18e28] = function(S)
        -- 0x00018e28 ADDI
        S.R10 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00018e2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e28] = 2

EsoDoom.AotBlocks[0x18e30] = function(S)
        -- 0x00018e30 LUI
        S.R10 = 0x64000
        -- 0x00018e34 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00018e38 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00018e3c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00018e40 JAL
        S.R1 = 0x18e44
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x18e30] = 5

EsoDoom.AotBlocks[0x18e44] = function(S)
        -- 0x00018e44 LW
        S.R14 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00018e48 SLTU
        S.R16 = (S.R0 < S.R10) and 1 or 0
        -- 0x00018e4c SLTIU
        S.R12 = (S.R10 < 0x1) and 1 or 0
        -- 0x00018e50 SW
        S.mem[(S.R3 + (-808))] = S.R16
        -- 0x00018e54 SW
        S.mem[(S.R3 + (-812))] = S.R12
        -- 0x00018e58 SW
        S.mem[(S.R3 + (-828))] = S.R14
        -- 0x00018e5c BEQ
        if S.R10 == S.R0 then S.pc = 0x18f74 else S.pc = 0x18e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e44] = 7

EsoDoom.AotBlocks[0x18e60] = function(S)
        -- 0x00018e60 ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018e64 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00018e68 ADDI
        S.R13 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x00018e6c SB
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
        -- 0x00018e70 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018e74 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018e78 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018e7c SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018e80 SB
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
        -- 0x00018e84 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018e88 LW
        S.R13 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018e8c ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018e90 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018e94 SB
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
        -- 0x00018e98 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018e9c LW
        S.R13 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018ea0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ea4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ea8 SB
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
        -- 0x00018eac LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018eb0 LW
        S.R13 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00018eb4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018eb8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ebc SB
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
        -- 0x00018ec0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018ec4 LW
        S.R13 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018ec8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ecc SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ed0 SB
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
        -- 0x00018ed4 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018ed8 LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018edc ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ee0 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ee4 SB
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
        -- 0x00018ee8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018eec LW
        S.R13 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00018ef0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ef4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ef8 SB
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
        -- 0x00018efc LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f00 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018f04 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f08 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f0c SB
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
        -- 0x00018f10 LUI
        S.R14 = 0x498000
        -- 0x00018f14 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018f18 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018f1c LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f20 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f24 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f28 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f2c LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f30 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00018f34 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f38 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f3c SB
        do local a = S.R13 + (0)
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
        -- 0x00018f40 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f44 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00018f48 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f4c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f50 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f54 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f58 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00018f5c ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f60 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f64 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f68 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018f6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018f70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e60] = 69

EsoDoom.AotBlocks[0x18e70] = function(S)
        -- 0x00018e70 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018e74 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018e78 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018e7c SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018e80 SB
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
        -- 0x00018e84 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018e88 LW
        S.R13 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018e8c ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018e90 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018e94 SB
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
        -- 0x00018e98 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018e9c LW
        S.R13 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018ea0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ea4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ea8 SB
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
        -- 0x00018eac LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018eb0 LW
        S.R13 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00018eb4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018eb8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ebc SB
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
        -- 0x00018ec0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018ec4 LW
        S.R13 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018ec8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ecc SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ed0 SB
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
        -- 0x00018ed4 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018ed8 LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018edc ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ee0 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ee4 SB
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
        -- 0x00018ee8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018eec LW
        S.R13 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00018ef0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018ef4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ef8 SB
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
        -- 0x00018efc LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f00 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018f04 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f08 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f0c SB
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
        -- 0x00018f10 LUI
        S.R14 = 0x498000
        -- 0x00018f14 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018f18 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018f1c LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f20 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f24 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f28 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f2c LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f30 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00018f34 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f38 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f3c SB
        do local a = S.R13 + (0)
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
        -- 0x00018f40 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f44 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00018f48 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f4c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f50 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f54 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f58 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00018f5c ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f60 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f64 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f68 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018f6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018f70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e70] = 65

EsoDoom.AotBlocks[0x18f00] = function(S)
        -- 0x00018f00 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018f04 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f08 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f0c SB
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
        -- 0x00018f10 LUI
        S.R14 = 0x498000
        -- 0x00018f14 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018f18 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018f1c LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f20 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f24 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f28 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f2c LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f30 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00018f34 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f38 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f3c SB
        do local a = S.R13 + (0)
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
        -- 0x00018f40 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f44 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00018f48 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f4c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00018f50 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f54 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f58 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00018f5c ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00018f60 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f64 SB
        do local a = S.R13 + (0)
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
        -- 0x00018f68 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018f6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018f70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f00] = 29

EsoDoom.AotBlocks[0x18f74] = function(S)
        -- 0x00018f74 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018f78 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018f7c BEQ
        if S.R13 == S.R12 then S.pc = 0x18fc0 else S.pc = 0x18f80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f74] = 3

EsoDoom.AotBlocks[0x18f80] = function(S)
        -- 0x00018f80 BLTU
        if S.R12 < S.R13 then S.pc = 0x18f9c else S.pc = 0x18f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f80] = 1

EsoDoom.AotBlocks[0x18f84] = function(S)
        -- 0x00018f84 BEQ
        if S.R13 == S.R0 then S.pc = 0x18fac else S.pc = 0x18f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f84] = 1

EsoDoom.AotBlocks[0x18f88] = function(S)
        -- 0x00018f88 ADDI
        S.R12 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00018f8c ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f90 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00018f94 SB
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
        -- 0x00018f98 JAL
        S.pc = 0x18e70
        return
end
EsoDoom.AotBlockInsnCounts[0x18f88] = 5

EsoDoom.AotBlocks[0x18f8c] = function(S)
        -- 0x00018f8c ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f90 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00018f94 SB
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
        -- 0x00018f98 JAL
        S.pc = 0x18e70
        return
end
EsoDoom.AotBlockInsnCounts[0x18f8c] = 4

EsoDoom.AotBlocks[0x18f9c] = function(S)
        -- 0x00018f9c ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018fa0 BNE
        if S.R13 ~= S.R12 then S.pc = 0x18fc8 else S.pc = 0x18fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f9c] = 2

EsoDoom.AotBlocks[0x18fa4] = function(S)
        -- 0x00018fa4 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00018fa8 JAL
        S.pc = 0x18f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x18fa4] = 2

EsoDoom.AotBlocks[0x18fac] = function(S)
        -- 0x00018fac LUI
        S.R10 = 0x67000
        -- 0x00018fb0 ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x00018fb4 JAL
        S.R1 = 0x18fb8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x18fac] = 3

EsoDoom.AotBlocks[0x18fb8] = function(S)
        -- 0x00018fb8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fbc JAL
        S.pc = 0x18f88
        return
end
EsoDoom.AotBlockInsnCounts[0x18fb8] = 2

EsoDoom.AotBlocks[0x18fc0] = function(S)
        -- 0x00018fc0 ADDI
        S.R12 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x00018fc4 JAL
        S.pc = 0x18f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x18fc0] = 2

EsoDoom.AotBlocks[0x18fc8] = function(S)
        -- 0x00018fc8 ADDI
        S.R12 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00018fcc JAL
        S.pc = 0x18f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x18fc8] = 2

EsoDoom.AotBlocks[0x18fd0] = function(S)
        -- 0x00018fd0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00018fd4 SW
        S.mem[(S.R3 + (-924))] = S.R10
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00018fdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18fd0] = 4

EsoDoom.AotBlocks[0x18fd8] = function(S)
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00018fdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18fd8] = 2

EsoDoom.AotBlocks[0x18fe0] = function(S)
        -- 0x00018fe0 LW
        S.R10 = S.mem[(S.R3 + (-924))] or 0
        -- 0x00018fe4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00018fe8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018fec SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018ff0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00018ff4 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00018ff8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018ffc JAL
        S.R1 = 0x19000
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x18fe0] = 8

EsoDoom.AotBlocks[0x19000] = function(S)
        -- 0x00019000 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00019004 SW
        S.mem[(S.R3 + (-824))] = S.R10
        -- 0x00019008 ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001900c SW
        S.mem[(S.R3 + (-828))] = S.R14
        -- 0x00019010 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019014 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019018 BEQ
        if S.R15 == S.R14 then S.pc = 0x19188 else S.pc = 0x1901c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19000] = 7

EsoDoom.AotBlocks[0x1901c] = function(S)
        -- 0x0001901c BLTU
        if S.R14 < S.R15 then S.pc = 0x19178 else S.pc = 0x19020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1901c] = 1

EsoDoom.AotBlocks[0x19020] = function(S)
        -- 0x00019020 BEQ
        if S.R15 == S.R0 then S.pc = 0x19110 else S.pc = 0x19024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19020] = 1

EsoDoom.AotBlocks[0x19024] = function(S)
        -- 0x00019024 ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00019028 BEQ
        if S.R9 == S.R15 then S.pc = 0x19124 else S.pc = 0x1902c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19024] = 2

EsoDoom.AotBlocks[0x19028] = function(S)
        -- 0x00019028 BEQ
        if S.R9 == S.R15 then S.pc = 0x19124 else S.pc = 0x1902c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19028] = 1

EsoDoom.AotBlocks[0x1902c] = function(S)
        -- 0x0001902c ADDI
        S.R15 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x00019030 BNE
        if S.R9 ~= S.R15 then S.pc = 0x1915c else S.pc = 0x19034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1902c] = 2

EsoDoom.AotBlocks[0x19034] = function(S)
        -- 0x00019034 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019038 SW
        S.mem[(S.R3 + (-808))] = S.R14
        -- 0x0001903c LW
        S.R15 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019040 LUI
        S.R14 = 0x498000
        -- 0x00019044 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00019048 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001904c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019050 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00019054 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019058 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001905c ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019060 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019064 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019068 ADDI
        S.R13 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001906c LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019070 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019074 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019078 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001907c LBU
        do local a = S.R15 + (4); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019080 LBU
        do local a = S.R15 + (5); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019084 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019088 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001908c LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019090 SW
        S.mem[(S.R3 + (-768))] = S.R10
        -- 0x00019094 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019098 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x0001909c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000190a0 SW
        S.mem[(S.R3 + (-1020))] = S.R6
        -- 0x000190a4 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x000190a8 SW
        S.mem[(S.R14 + (0))] = S.R29
        -- 0x000190ac SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000190b0 SW
        S.mem[(S.R3 + (-1024))] = S.R30
        -- 0x000190b4 SW
        S.mem[(S.R3 + (-1016))] = S.R28
        -- 0x000190b8 SW
        S.mem[(S.R3 + (-776))] = S.R17
        -- 0x000190bc SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000190c0 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x000190c4 BEQ
        if S.R13 == S.R0 then S.pc = 0x1912c else S.pc = 0x190c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19034] = 37

EsoDoom.AotBlocks[0x1903c] = function(S)
        -- 0x0001903c LW
        S.R15 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019040 LUI
        S.R14 = 0x498000
        -- 0x00019044 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00019048 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001904c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019050 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00019054 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019058 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001905c ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019060 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019064 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019068 ADDI
        S.R13 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001906c LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019070 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019074 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019078 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001907c LBU
        do local a = S.R15 + (4); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019080 LBU
        do local a = S.R15 + (5); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019084 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019088 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001908c LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019090 SW
        S.mem[(S.R3 + (-768))] = S.R10
        -- 0x00019094 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019098 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x0001909c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000190a0 SW
        S.mem[(S.R3 + (-1020))] = S.R6
        -- 0x000190a4 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x000190a8 SW
        S.mem[(S.R14 + (0))] = S.R29
        -- 0x000190ac SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000190b0 SW
        S.mem[(S.R3 + (-1024))] = S.R30
        -- 0x000190b4 SW
        S.mem[(S.R3 + (-1016))] = S.R28
        -- 0x000190b8 SW
        S.mem[(S.R3 + (-776))] = S.R17
        -- 0x000190bc SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000190c0 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x000190c4 BEQ
        if S.R13 == S.R0 then S.pc = 0x1912c else S.pc = 0x190c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1903c] = 35

EsoDoom.AotBlocks[0x19088] = function(S)
        -- 0x00019088 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001908c LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019090 SW
        S.mem[(S.R3 + (-768))] = S.R10
        -- 0x00019094 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019098 SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x0001909c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000190a0 SW
        S.mem[(S.R3 + (-1020))] = S.R6
        -- 0x000190a4 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x000190a8 SW
        S.mem[(S.R14 + (0))] = S.R29
        -- 0x000190ac SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000190b0 SW
        S.mem[(S.R3 + (-1024))] = S.R30
        -- 0x000190b4 SW
        S.mem[(S.R3 + (-1016))] = S.R28
        -- 0x000190b8 SW
        S.mem[(S.R3 + (-776))] = S.R17
        -- 0x000190bc SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000190c0 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x000190c4 BEQ
        if S.R13 == S.R0 then S.pc = 0x1912c else S.pc = 0x190c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19088] = 16

EsoDoom.AotBlocks[0x190c8] = function(S)
        -- 0x000190c8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000190cc SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x000190d0 SW
        S.mem[(S.R3 + (-820))] = S.R15
        -- 0x000190d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000190d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000190dc ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000190e0 SW
        S.mem[(S.R3 + (-1732))] = S.R0
        -- 0x000190e4 JAL
        S.R1 = 0x190e8
        S.pc = 0x188e4
        return
end
EsoDoom.AotBlockInsnCounts[0x190c8] = 8

EsoDoom.AotBlocks[0x190d4] = function(S)
        -- 0x000190d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000190d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000190dc ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000190e0 SW
        S.mem[(S.R3 + (-1732))] = S.R0
        -- 0x000190e4 JAL
        S.R1 = 0x190e8
        S.pc = 0x188e4
        return
end
EsoDoom.AotBlockInsnCounts[0x190d4] = 5

EsoDoom.AotBlocks[0x190e8] = function(S)
        -- 0x000190e8 SW
        S.mem[(S.R3 + (-1732))] = S.R8
        -- 0x000190ec JAL
        S.R1 = 0x190f0
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x190e8] = 2

EsoDoom.AotBlocks[0x190f0] = function(S)
        -- 0x000190f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000190f4 SW
        S.mem[(S.R3 + (-816))] = S.R8
        -- 0x000190f8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000190fc SW
        S.mem[(S.R3 + (-760))] = S.R10
        -- 0x00019100 SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x00019104 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019108 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001910c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x190f0] = 8

EsoDoom.AotBlocks[0x19110] = function(S)
        -- 0x00019110 LUI
        S.R10 = 0x67000
        -- 0x00019114 ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x00019118 JAL
        S.R1 = 0x1911c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x19110] = 3

EsoDoom.AotBlocks[0x1911c] = function(S)
        -- 0x0001911c ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00019120 JAL
        S.pc = 0x19028
        return
end
EsoDoom.AotBlockInsnCounts[0x1911c] = 2

EsoDoom.AotBlocks[0x19124] = function(S)
        -- 0x00019124 SW
        S.mem[(S.R3 + (-808))] = S.R0
        -- 0x00019128 JAL
        S.pc = 0x1903c
        return
end
EsoDoom.AotBlockInsnCounts[0x19124] = 2

EsoDoom.AotBlocks[0x1912c] = function(S)
        -- 0x0001912c LUI
        S.R10 = 0x65000
        -- 0x00019130 ADDI
        S.R10 = BitAnd((S.R10 + (-2040)), 0xFFFFFFFF)
        -- 0x00019134 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00019138 JAL
        S.R1 = 0x1913c
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x1912c] = 4

EsoDoom.AotBlocks[0x1913c] = function(S)
        -- 0x0001913c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019140 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x190c8 else S.pc = 0x19144 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1913c] = 2

EsoDoom.AotBlocks[0x19144] = function(S)
        -- 0x00019144 LUI
        S.R10 = 0x67000
        -- 0x00019148 ADDI
        S.R10 = BitAnd((S.R10 + (-1228)), 0xFFFFFFFF)
        -- 0x0001914c JAL
        S.R1 = 0x19150
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x19144] = 3

EsoDoom.AotBlocks[0x19150] = function(S)
        -- 0x00019150 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019154 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x190c8 else S.pc = 0x19158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19150] = 2

EsoDoom.AotBlocks[0x19158] = function(S)
        -- 0x00019158 JAL
        S.pc = 0x190d4
        return
end
EsoDoom.AotBlockInsnCounts[0x19158] = 1

EsoDoom.AotBlocks[0x1915c] = function(S)
        -- 0x0001915c LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00019160 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019164 BEQ
        if S.R15 == S.R14 then S.pc = 0x19204 else S.pc = 0x19168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1915c] = 3

EsoDoom.AotBlocks[0x19168] = function(S)
        -- 0x00019168 BLTU
        if S.R14 < S.R15 then S.pc = 0x19198 else S.pc = 0x1916c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19168] = 1

EsoDoom.AotBlocks[0x1916c] = function(S)
        -- 0x0001916c BEQ
        if S.R15 == S.R0 then S.pc = 0x191dc else S.pc = 0x19170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1916c] = 1

EsoDoom.AotBlocks[0x19170] = function(S)
        -- 0x00019170 ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00019174 JAL
        S.pc = 0x191a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19170] = 2

EsoDoom.AotBlocks[0x19178] = function(S)
        -- 0x00019178 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001917c BNE
        if S.R15 ~= S.R14 then S.pc = 0x19190 else S.pc = 0x19180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19178] = 2

EsoDoom.AotBlocks[0x19180] = function(S)
        -- 0x00019180 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00019184 JAL
        S.pc = 0x19028
        return
end
EsoDoom.AotBlockInsnCounts[0x19180] = 2

EsoDoom.AotBlocks[0x19188] = function(S)
        -- 0x00019188 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0001918c JAL
        S.pc = 0x19028
        return
end
EsoDoom.AotBlockInsnCounts[0x19188] = 2

EsoDoom.AotBlocks[0x19190] = function(S)
        -- 0x00019190 ADDI
        S.R15 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00019194 JAL
        S.pc = 0x19028
        return
end
EsoDoom.AotBlockInsnCounts[0x19190] = 2

EsoDoom.AotBlocks[0x19198] = function(S)
        -- 0x00019198 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001919c BNE
        if S.R15 ~= S.R14 then S.pc = 0x19250 else S.pc = 0x191a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19198] = 2

EsoDoom.AotBlocks[0x191a0] = function(S)
        -- 0x000191a0 ADDI
        S.R17 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x000191a4 ADDI
        S.R15 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x000191a8 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000191ac BLTU
        if S.R14 < S.R15 then S.pc = 0x191f0 else S.pc = 0x191b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x191a0] = 4

EsoDoom.AotBlocks[0x191a4] = function(S)
        -- 0x000191a4 ADDI
        S.R15 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x000191a8 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000191ac BLTU
        if S.R14 < S.R15 then S.pc = 0x191f0 else S.pc = 0x191b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x191a4] = 3

EsoDoom.AotBlocks[0x191b0] = function(S)
        -- 0x000191b0 LUI
        S.R14 = 0x6b000
        -- 0x000191b4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000191b8 ADDI
        S.R14 = BitAnd((S.R14 + (-728)), 0xFFFFFFFF)
        -- 0x000191bc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000191c0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000191c4 LUI
        S.R10 = 0x67000
        -- 0x000191c8 ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000191cc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000191d0 ADDI
        S.R10 = BitAnd((S.R10 + (-1448)), 0xFFFFFFFF)
        -- 0x000191d4 JAL
        S.R1 = 0x191d8
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x191b0] = 10

EsoDoom.AotBlocks[0x191c4] = function(S)
        -- 0x000191c4 LUI
        S.R10 = 0x67000
        -- 0x000191c8 ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000191cc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000191d0 ADDI
        S.R10 = BitAnd((S.R10 + (-1448)), 0xFFFFFFFF)
        -- 0x000191d4 JAL
        S.R1 = 0x191d8
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x191c4] = 5

EsoDoom.AotBlocks[0x191d8] = function(S)
        -- 0x000191d8 JAL
        S.pc = 0x1903c
        return
end
EsoDoom.AotBlockInsnCounts[0x191d8] = 1

EsoDoom.AotBlocks[0x191dc] = function(S)
        -- 0x000191dc LUI
        S.R10 = 0x67000
        -- 0x000191e0 ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x000191e4 JAL
        S.R1 = 0x191e8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x191dc] = 3

EsoDoom.AotBlocks[0x191e0] = function(S)
        -- 0x000191e0 ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x000191e4 JAL
        S.R1 = 0x191e8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x191e0] = 2

EsoDoom.AotBlocks[0x191e8] = function(S)
        -- 0x000191e8 ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x000191ec JAL
        S.pc = 0x191a4
        return
end
EsoDoom.AotBlockInsnCounts[0x191e8] = 2

EsoDoom.AotBlocks[0x191f0] = function(S)
        -- 0x000191f0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000191f4 BLTU
        if S.R15 < S.R9 then S.pc = 0x1920c else S.pc = 0x191f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x191f0] = 2

EsoDoom.AotBlocks[0x191f8] = function(S)
        -- 0x000191f8 LUI
        S.R13 = 0x67000
        -- 0x000191fc ADDI
        S.R13 = BitAnd((S.R13 + (-1480)), 0xFFFFFFFF)
        -- 0x00019200 JAL
        S.pc = 0x191c4
        return
end
EsoDoom.AotBlockInsnCounts[0x191f8] = 3

EsoDoom.AotBlocks[0x19204] = function(S)
        -- 0x00019204 ADDI
        S.R17 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x00019208 JAL
        S.pc = 0x191a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19204] = 2

EsoDoom.AotBlocks[0x1920c] = function(S)
        -- 0x0001920c LUI
        S.R13 = 0x51eb8000
        -- 0x00019210 ADDI
        S.R13 = BitAnd((S.R13 + (1311)), 0xFFFFFFFF)
        -- 0x00019214 MULHU
        S.R13 = math.floor((S.R9 * S.R13) / 0x100000000)
        -- 0x00019218 ADDI
        S.R14 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0001921c LUI
        S.R8 = 0x497000
        -- 0x00019220 LUI
        S.R12 = 0x67000
        -- 0x00019224 ADDI
        S.R12 = BitAnd((S.R12 + (-1464)), 0xFFFFFFFF)
        -- 0x00019228 ADDI
        S.R10 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x0001922c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00019230 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00019234 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x00019238 MUL
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001923c SUB
        S.R14 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x00019240 JAL
        S.R1 = 0x19244
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1920c] = 14

EsoDoom.AotBlocks[0x19244] = function(S)
        -- 0x00019244 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019248 ADDI
        S.R13 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x0001924c JAL
        S.pc = 0x191c4
        return
end
EsoDoom.AotBlockInsnCounts[0x19244] = 3

EsoDoom.AotBlocks[0x19250] = function(S)
        -- 0x00019250 ADDI
        S.R17 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00019254 JAL
        S.pc = 0x191a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19250] = 2

EsoDoom.AotBlocks[0x19258] = function(S)
        -- 0x00019258 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001925c LUI
        S.R15 = 0x67000
        -- 0x00019260 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00019264 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019268 ADDI
        S.R10 = BitAnd((S.R15 + (-1216)), 0xFFFFFFFF)
        -- 0x0001926c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00019270 JAL
        S.R1 = 0x19274
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x19258] = 7

EsoDoom.AotBlocks[0x19274] = function(S)
        -- 0x00019274 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019278 SW
        S.mem[(S.R3 + (-924))] = S.R8
        -- 0x0001927c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019280 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019284 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00019288 SW
        S.mem[(S.R3 + (-756))] = S.R10
        -- 0x0001928c SW
        S.mem[(S.R3 + (-752))] = S.R15
        -- 0x00019290 SW
        S.mem[(S.R3 + (-1108))] = S.R15
        -- 0x00019294 SW
        S.mem[(S.R3 + (-708))] = S.R13
        -- 0x00019298 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001929c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19274] = 11

EsoDoom.AotBlocks[0x192a0] = function(S)
        -- 0x000192a0 LW
        S.R14 = S.mem[(S.R3 + (-752))] or 0
        -- 0x000192a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000192a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000192ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x192d0 else S.pc = 0x192b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x192a0] = 4

EsoDoom.AotBlocks[0x192b0] = function(S)
        -- 0x000192b0 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000192b4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x19328 else S.pc = 0x192b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x192b0] = 2

EsoDoom.AotBlocks[0x192b8] = function(S)
        -- 0x000192b8 LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x000192bc BNE
        if S.R13 ~= S.R0 then S.pc = 0x1938c else S.pc = 0x192c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x192b8] = 2

EsoDoom.AotBlocks[0x192c0] = function(S)
        -- 0x000192c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000192c4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000192c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000192cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x192c0] = 4

EsoDoom.AotBlocks[0x192d0] = function(S)
        -- 0x000192d0 JAL
        S.R1 = 0x192d4
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x192d0] = 1

EsoDoom.AotBlocks[0x192d4] = function(S)
        -- 0x000192d4 SW
        S.mem[(S.R3 + (-752))] = S.R0
        -- 0x000192d8 LW
        S.R11 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000192dc FLW
        S.fpu.flw(14, S.R3 + (-1832))
        -- 0x000192e0 OP_FP
        S.fpu.op_fp(15, 7, 11, 0, 104)
        -- 0x000192e4 LW
        S.R14 = S.mem[(S.R3 + (-760))] or 0
        -- 0x000192e8 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 8)
        -- 0x000192ec LUI
        S.R15 = 0x67000
        -- 0x000192f0 SUB
        S.R12 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000192f4 OP_FP
        S.fpu.op_fp(14, 7, 12, 0, 104)
        -- 0x000192f8 ADDI
        S.R10 = BitAnd((S.R15 + (-1208)), 0xFFFFFFFF)
        -- 0x000192fc OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 12)
        -- 0x00019300 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00019304 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00019308 OP_FP
        S.fpu.op_fp(15, 0, 15, 0, 33)
        -- 0x0001930c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x00019310 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019314 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00019318 JAL
        S.R1 = 0x1931c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x192d4] = 18

EsoDoom.AotBlocks[0x1931c] = function(S)
        -- 0x0001931c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019320 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00019324 BEQ
        if S.R15 == S.R0 then S.pc = 0x192b8 else S.pc = 0x19328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1931c] = 3

EsoDoom.AotBlocks[0x19328] = function(S)
        -- 0x00019328 LW
        S.R10 = S.mem[(S.R3 + (-924))] or 0
        -- 0x0001932c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00019330 JAL
        S.R1 = 0x19334
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x19328] = 3

EsoDoom.AotBlocks[0x19334] = function(S)
        -- 0x00019334 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00019338 LUI
        S.R15 = 0x498000
        -- 0x0001933c LW
        S.R14 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00019340 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00019344 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00019348 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x0001934c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00019350 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00019354 SW
        S.mem[(S.R3 + (-820))] = S.R0
        -- 0x00019358 SW
        S.mem[(S.R3 + (-772))] = S.R0
        -- 0x0001935c SW
        S.mem[(S.R3 + (-768))] = S.R0
        -- 0x00019360 SW
        S.mem[(S.R3 + (-1020))] = S.R0
        -- 0x00019364 SW
        S.mem[(S.R3 + (-1024))] = S.R0
        -- 0x00019368 SW
        S.mem[(S.R3 + (-1016))] = S.R0
        -- 0x0001936c SW
        S.mem[(S.R3 + (-776))] = S.R0
        -- 0x00019370 BEQ
        if S.R14 == S.R0 then S.pc = 0x193e8 else S.pc = 0x19374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19334] = 16

EsoDoom.AotBlocks[0x19374] = function(S)
        -- 0x00019374 JAL
        S.R1 = 0x19378
        S.pc = 0x1ba5c
        return
end
EsoDoom.AotBlockInsnCounts[0x19374] = 1

EsoDoom.AotBlocks[0x19378] = function(S)
        -- 0x00019378 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001937c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019380 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00019384 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019388 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19378] = 5

EsoDoom.AotBlocks[0x1937c] = function(S)
        -- 0x0001937c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019380 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00019384 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019388 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1937c] = 4

EsoDoom.AotBlocks[0x1938c] = function(S)
        -- 0x0001938c LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019390 ADDI
        S.R11 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x00019394 ADDI
        S.R10 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00019398 SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x0001939c SB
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
        -- 0x000193a0 LW
        S.R11 = S.mem[(S.R3 + (-824))] or 0
        -- 0x000193a4 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000193a8 LW
        S.R10 = S.mem[(S.R3 + (-800))] or 0
        -- 0x000193ac SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x000193b0 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x000193b4 JAL
        S.R1 = 0x193b8
        S.pc = 0x1f174
        return
end
EsoDoom.AotBlockInsnCounts[0x1938c] = 11

EsoDoom.AotBlocks[0x193b8] = function(S)
        -- 0x000193b8 LW
        S.R10 = S.mem[(S.R3 + (-824))] or 0
        -- 0x000193bc JAL
        S.R1 = 0x193c0
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x193b8] = 2

EsoDoom.AotBlocks[0x193c0] = function(S)
        -- 0x000193c0 LW
        S.R11 = S.mem[(S.R3 + (-800))] or 0
        -- 0x000193c4 LUI
        S.R10 = 0x67000
        -- 0x000193c8 ADDI
        S.R10 = BitAnd((S.R10 + (-1164)), 0xFFFFFFFF)
        -- 0x000193cc SW
        S.mem[(S.R3 + (-804))] = S.R0
        -- 0x000193d0 JAL
        S.R1 = 0x193d4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x193c0] = 5

EsoDoom.AotBlocks[0x193d4] = function(S)
        -- 0x000193d4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000193d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000193dc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000193e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000193e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x193d4] = 5

EsoDoom.AotBlocks[0x193e8] = function(S)
        -- 0x000193e8 JAL
        S.R1 = 0x193ec
        S.pc = 0x13a20
        return
end
EsoDoom.AotBlockInsnCounts[0x193e8] = 1

EsoDoom.AotBlocks[0x193ec] = function(S)
        -- 0x000193ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000193f0 JAL
        S.pc = 0x1937c
        return
end
EsoDoom.AotBlockInsnCounts[0x193ec] = 2

EsoDoom.AotBlocks[0x193f4] = function(S)
        -- 0x000193f4 LW
        S.R15 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000193f8 ADDI
        S.R13 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x000193fc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019400 BEQ
        if S.R12 == S.R13 then S.pc = 0x19488 else S.pc = 0x19404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x193f4] = 4

EsoDoom.AotBlocks[0x19404] = function(S)
        -- 0x00019404 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00019408 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001940c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019410 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00019414 SB
        do local a = S.R10 + (0)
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
        -- 0x00019418 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001941c LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019420 ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019424 SB
        do local a = S.R10 + (1)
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
        -- 0x00019428 LW
        S.R12 = S.mem[(S.R3 + (-808))] or 0
        -- 0x0001942c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019430 BNE
        if S.R12 ~= S.R0 then S.pc = 0x19454 else S.pc = 0x19434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19404] = 12

EsoDoom.AotBlocks[0x19408] = function(S)
        -- 0x00019408 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001940c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019410 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00019414 SB
        do local a = S.R10 + (0)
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
        -- 0x00019418 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001941c LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019420 ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019424 SB
        do local a = S.R10 + (1)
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
        -- 0x00019428 LW
        S.R12 = S.mem[(S.R3 + (-808))] or 0
        -- 0x0001942c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019430 BNE
        if S.R12 ~= S.R0 then S.pc = 0x19454 else S.pc = 0x19434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19408] = 11

EsoDoom.AotBlocks[0x19434] = function(S)
        -- 0x00019434 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019438 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001943c SH
        do local a = S.R10 + (2)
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
        -- 0x00019440 ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019444 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x00019448 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001944c SB
        do local a = S.R10 + (5)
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
        -- 0x00019450 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19434] = 8

EsoDoom.AotBlocks[0x19454] = function(S)
        -- 0x00019454 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019458 ADDI
        S.R13 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0001945c SH
        do local a = S.R10 + (2)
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
        -- 0x00019460 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019464 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019468 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001946c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00019470 SH
        do local a = S.R10 + (2)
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
        -- 0x00019474 ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019478 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x0001947c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019480 SB
        do local a = S.R10 + (5)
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
        -- 0x00019484 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19454] = 13

EsoDoom.AotBlocks[0x19488] = function(S)
        -- 0x00019488 JAL
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x19488] = 1

EsoDoom.AotBlocks[0x1948c] = function(S)
        -- 0x0001948c LW
        S.R14 = S.mem[(S.R3 + (-1496))] or 0
        -- 0x00019490 LUI
        S.R15 = 0x498000
        -- 0x00019494 ADDI
        S.R15 = BitAnd((S.R15 + (-1924)), 0xFFFFFFFF)
        -- 0x00019498 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001949c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000194a0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000194a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000194a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000194ac ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000194b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x195d0 else S.pc = 0x194b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1948c] = 10

EsoDoom.AotBlocks[0x1949c] = function(S)
        -- 0x0001949c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000194a0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000194a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000194a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000194ac ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000194b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x195d0 else S.pc = 0x194b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1949c] = 6

EsoDoom.AotBlocks[0x194b4] = function(S)
        -- 0x000194b4 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000194b8 LB
        do local a = S.R14 + (0); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R12 = v end
        -- 0x000194bc ADDI
        S.R10 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000194c0 SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x000194c4 SB
        do local a = S.R13 + (0)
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
        -- 0x000194c8 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000194cc LB
        do local a = S.R14 + (1); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x000194d0 ADDI
        S.R16 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000194d4 SW
        S.mem[(S.R3 + (-828))] = S.R16
        -- 0x000194d8 SB
        do local a = S.R12 + (0)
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
        -- 0x000194dc LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000194e0 LW
        S.R16 = S.mem[(S.R3 + (-808))] or 0
        -- 0x000194e4 LH
        do local a = S.R14 + (2); local m = a % 4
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
        -- 0x000194e8 ADDI
        S.R10 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000194ec SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x000194f0 BEQ
        if S.R16 == S.R0 then S.pc = 0x195b8 else S.pc = 0x194f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x194b4] = 16

EsoDoom.AotBlocks[0x194f4] = function(S)
        -- 0x000194f4 SB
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
        -- 0x000194f8 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000194fc LB
        do local a = S.R14 + (3); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R11 = v end
        -- 0x00019500 ADDI
        S.R10 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00019504 SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x00019508 SB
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
        -- 0x0001950c LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019510 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019514 SB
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
        -- 0x00019518 LW
        S.R10 = S.mem[(S.R3 + (-832))] or 0
        -- 0x0001951c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019520 ADDI
        S.R12 = BitAnd((S.R10 + (-16)), 0xFFFFFFFF)
        -- 0x00019524 BGEU
        if S.R12 >= S.R13 then S.pc = 0x195a8 else S.pc = 0x19528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x194f4] = 13

EsoDoom.AotBlocks[0x1950c] = function(S)
        -- 0x0001950c LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019510 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019514 SB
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
        -- 0x00019518 LW
        S.R10 = S.mem[(S.R3 + (-832))] or 0
        -- 0x0001951c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019520 ADDI
        S.R12 = BitAnd((S.R10 + (-16)), 0xFFFFFFFF)
        -- 0x00019524 BGEU
        if S.R12 >= S.R13 then S.pc = 0x195a8 else S.pc = 0x19528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1950c] = 7

EsoDoom.AotBlocks[0x19528] = function(S)
        -- 0x00019528 LW
        S.R13 = S.mem[(S.R3 + (-1756))] or 0
        -- 0x0001952c BNE
        if S.R13 ~= S.R0 then S.pc = 0x195c4 else S.pc = 0x19530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19528] = 2

EsoDoom.AotBlocks[0x19530] = function(S)
        -- 0x00019530 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00019534 LW
        S.R13 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00019538 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001953c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019540 SUB
        S.R13 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00019544 SLLI
        S.R6 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00019548 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001954c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00019550 SW
        S.mem[(S.R2 + (8))] = S.R6
        -- 0x00019554 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00019558 JAL
        S.R1 = 0x1955c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x19530] = 11

EsoDoom.AotBlocks[0x1954c] = function(S)
        -- 0x0001954c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00019550 SW
        S.mem[(S.R2 + (8))] = S.R6
        -- 0x00019554 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00019558 JAL
        S.R1 = 0x1955c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1954c] = 4

EsoDoom.AotBlocks[0x1955c] = function(S)
        -- 0x0001955c LW
        S.R11 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00019560 LW
        S.R16 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019564 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00019568 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0001956c SUB
        S.R16 = BitAnd((S.R16 - S.R11), 0xFFFFFFFF)
        -- 0x00019570 ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00019574 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00019578 JAL
        S.R1 = 0x1957c
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x1955c] = 8

EsoDoom.AotBlocks[0x1957c] = function(S)
        -- 0x0001957c LW
        S.R10 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00019580 JAL
        S.R1 = 0x19584
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x1957c] = 2

EsoDoom.AotBlocks[0x19584] = function(S)
        -- 0x00019584 LW
        S.R28 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019588 LW
        S.R6 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001958c LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x00019590 SW
        S.mem[(S.R3 + (-824))] = S.R28
        -- 0x00019594 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019598 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001959c ADD
        S.R6 = BitAnd((S.R28 + S.R6), 0xFFFFFFFF)
        -- 0x000195a0 SW
        S.mem[(S.R3 + (-832))] = S.R6
        -- 0x000195a4 SW
        S.mem[(S.R3 + (-828))] = S.R16
        -- 0x000195a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000195ac ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000195b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000195b4 JAL
        S.pc = 0x193f4
        return
end
EsoDoom.AotBlockInsnCounts[0x19584] = 13

EsoDoom.AotBlocks[0x195a8] = function(S)
        -- 0x000195a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000195ac ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000195b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000195b4 JAL
        S.pc = 0x193f4
        return
end
EsoDoom.AotBlockInsnCounts[0x195a8] = 4

EsoDoom.AotBlocks[0x195b8] = function(S)
        -- 0x000195b8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x000195bc SB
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
        -- 0x000195c0 JAL
        S.pc = 0x1950c
        return
end
EsoDoom.AotBlockInsnCounts[0x195b8] = 3

EsoDoom.AotBlocks[0x195c4] = function(S)
        -- 0x000195c4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000195c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000195cc JAL
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x195c4] = 3

EsoDoom.AotBlocks[0x195d0] = function(S)
        -- 0x000195d0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000195d4 JAL
        S.R1 = 0x195d8
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x195d0] = 2

EsoDoom.AotBlocks[0x195d8] = function(S)
        -- 0x000195d8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000195dc JAL
        S.pc = 0x194b4
        return
end
EsoDoom.AotBlockInsnCounts[0x195d8] = 2

EsoDoom.AotBlocks[0x195e0] = function(S)
        -- 0x000195e0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000195e4 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000195e8 LUI
        S.R21 = 0x498000
        -- 0x000195ec ADDI
        S.R21 = BitAnd((S.R21 + (980)), 0xFFFFFFFF)
        -- 0x000195f0 LW
        S.R15 = S.mem[(S.R21 + (0))] or 0
        -- 0x000195f4 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000195f8 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000195fc LUI
        S.R22 = 0x498000
        -- 0x00019600 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00019604 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00019608 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001960c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00019610 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00019614 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00019618 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0001961c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00019620 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00019624 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00019628 ADDI
        S.R22 = BitAnd((S.R22 + (-172)), 0xFFFFFFFF)
        -- 0x0001962c BEQ
        if S.R15 == S.R0 then S.pc = 0x1963c else S.pc = 0x19630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x195e0] = 20

EsoDoom.AotBlocks[0x19630] = function(S)
        -- 0x00019630 LW
        S.R14 = S.mem[(S.R22 + (4))] or 0
        -- 0x00019634 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019638 BEQ
        if S.R14 == S.R15 then S.pc = 0x19be0 else S.pc = 0x1963c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19630] = 3

EsoDoom.AotBlocks[0x1963c] = function(S)
        -- 0x0001963c LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x00019640 BEQ
        if S.R15 == S.R0 then S.pc = 0x19650 else S.pc = 0x19644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1963c] = 2

EsoDoom.AotBlocks[0x19644] = function(S)
        -- 0x00019644 LW
        S.R14 = S.mem[(S.R22 + (292))] or 0
        -- 0x00019648 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001964c BEQ
        if S.R14 == S.R15 then S.pc = 0x19bc0 else S.pc = 0x19650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19644] = 3

EsoDoom.AotBlocks[0x19650] = function(S)
        -- 0x00019650 LW
        S.R15 = S.mem[(S.R21 + (8))] or 0
        -- 0x00019654 BEQ
        if S.R15 == S.R0 then S.pc = 0x19664 else S.pc = 0x19658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19650] = 2

EsoDoom.AotBlocks[0x19658] = function(S)
        -- 0x00019658 LW
        S.R10 = S.mem[(S.R22 + (580))] or 0
        -- 0x0001965c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019660 BEQ
        if S.R10 == S.R15 then S.pc = 0x19bcc else S.pc = 0x19664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19658] = 3

EsoDoom.AotBlocks[0x19664] = function(S)
        -- 0x00019664 LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x00019668 BEQ
        if S.R15 == S.R0 then S.pc = 0x19678 else S.pc = 0x1966c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19664] = 2

EsoDoom.AotBlocks[0x1966c] = function(S)
        -- 0x0001966c LW
        S.R14 = S.mem[(S.R22 + (868))] or 0
        -- 0x00019670 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019674 BEQ
        if S.R14 == S.R15 then S.pc = 0x19bd4 else S.pc = 0x19678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1966c] = 3

EsoDoom.AotBlocks[0x19678] = function(S)
        -- 0x00019678 LW
        S.R15 = S.mem[(S.R3 + (-708))] or 0
        -- 0x0001967c BEQ
        if S.R15 == S.R0 then S.pc = 0x19824 else S.pc = 0x19680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19678] = 2

EsoDoom.AotBlocks[0x19680] = function(S)
        -- 0x00019680 LUI
        S.R18 = 0x6b000
        -- 0x00019684 ADDI
        S.R18 = BitAnd((S.R18 + (-764)), 0xFFFFFFFF)
        -- 0x00019688 ADDI
        S.R9 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0001968c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019690 ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00019694 BEQ
        if S.R15 == S.R9 then S.pc = 0x1988c else S.pc = 0x19698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19680] = 6

EsoDoom.AotBlocks[0x19694] = function(S)
        -- 0x00019694 BEQ
        if S.R15 == S.R9 then S.pc = 0x1988c else S.pc = 0x19698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19694] = 1

EsoDoom.AotBlocks[0x19698] = function(S)
        -- 0x00019698 BEQ
        if S.R15 == S.R19 then S.pc = 0x198a0 else S.pc = 0x1969c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19698] = 1

EsoDoom.AotBlocks[0x1969c] = function(S)
        -- 0x0001969c BLTU
        if S.R20 < S.R15 then S.pc = 0x19ca8 else S.pc = 0x196a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1969c] = 1

EsoDoom.AotBlocks[0x196a0] = function(S)
        -- 0x000196a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000196a4 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x000196a8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000196ac JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x196a0] = 4

EsoDoom.AotBlocks[0x196b0] = function(S)
        -- 0x000196b0 LUI
        S.R15 = 0x498000
        -- 0x000196b4 LW
        S.R15 = S.mem[(S.R15 + (-376))] or 0
        -- 0x000196b8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000196bc SW
        S.mem[(S.R3 + (-728))] = S.R15
        -- 0x000196c0 SW
        S.mem[(S.R3 + (-712))] = S.R0
        -- 0x000196c4 JAL
        S.R1 = 0x196c8
        S.pc = 0x170f8
        return
end
EsoDoom.AotBlockInsnCounts[0x196b0] = 6

EsoDoom.AotBlocks[0x196c8] = function(S)
        -- 0x000196c8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000196cc SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000196d0 SW
        S.mem[(S.R3 + (-764))] = S.R14
        -- 0x000196d4 LW
        S.R14 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000196d8 LW
        S.R18 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000196dc LUI
        S.R15 = 0x80000000
        -- 0x000196e0 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x000196e4 DIV
        do local a = S.R18; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R18 = r end
        -- 0x000196e8 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000196ec AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R15)
        -- 0x000196f0 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19700 else S.pc = 0x196f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x196c8] = 11

EsoDoom.AotBlocks[0x196d4] = function(S)
        -- 0x000196d4 LW
        S.R14 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000196d8 LW
        S.R18 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000196dc LUI
        S.R15 = 0x80000000
        -- 0x000196e0 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x000196e4 DIV
        do local a = S.R18; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R18 = r end
        -- 0x000196e8 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000196ec AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R15)
        -- 0x000196f0 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19700 else S.pc = 0x196f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x196d4] = 8

EsoDoom.AotBlocks[0x196f4] = function(S)
        -- 0x000196f4 ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x000196f8 ORI
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, 0xffffff80), 0xFFFFFFFF)
        -- 0x000196fc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00019700 LUI
        S.R15 = 0x498000
        -- 0x00019704 ADDI
        S.R15 = BitAnd((S.R15 + (-900)), 0xFFFFFFFF)
        -- 0x00019708 LUI
        S.R16 = 0x485000
        -- 0x0001970c LUI
        S.R14 = 0x498000
        -- 0x00019710 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00019714 ADDI
        S.R25 = BitAnd((S.R16 + (-1828)), 0xFFFFFFFF)
        -- 0x00019718 ADDI
        S.R24 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x0001971c ADDI
        S.R20 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x00019720 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019724 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019728 LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001972c BNE
        if S.R13 ~= S.R0 then S.pc = 0x198a8 else S.pc = 0x19730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x196f4] = 15

EsoDoom.AotBlocks[0x19700] = function(S)
        -- 0x00019700 LUI
        S.R15 = 0x498000
        -- 0x00019704 ADDI
        S.R15 = BitAnd((S.R15 + (-900)), 0xFFFFFFFF)
        -- 0x00019708 LUI
        S.R16 = 0x485000
        -- 0x0001970c LUI
        S.R14 = 0x498000
        -- 0x00019710 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00019714 ADDI
        S.R25 = BitAnd((S.R16 + (-1828)), 0xFFFFFFFF)
        -- 0x00019718 ADDI
        S.R24 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x0001971c ADDI
        S.R20 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x00019720 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019724 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019728 LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001972c BNE
        if S.R13 ~= S.R0 then S.pc = 0x198a8 else S.pc = 0x19730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19700] = 12

EsoDoom.AotBlocks[0x19728] = function(S)
        -- 0x00019728 LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001972c BNE
        if S.R13 ~= S.R0 then S.pc = 0x198a8 else S.pc = 0x19730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19728] = 2

EsoDoom.AotBlocks[0x19730] = function(S)
        -- 0x00019730 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00019734 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00019738 ADDI
        S.R18 = BitAnd((S.R18 + (128)), 0xFFFFFFFF)
        -- 0x0001973c ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00019740 ADDI
        S.R24 = BitAnd((S.R24 + (4)), 0xFFFFFFFF)
        -- 0x00019744 ADDI
        S.R20 = BitAnd((S.R20 + (288)), 0xFFFFFFFF)
        -- 0x00019748 BNE
        if S.R19 ~= S.R23 then S.pc = 0x19728 else S.pc = 0x1974c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19730] = 7

EsoDoom.AotBlocks[0x1974c] = function(S)
        -- 0x0001974c LW
        S.R15 = S.mem[(S.R21 + (0))] or 0
        -- 0x00019750 BEQ
        if S.R15 == S.R0 then S.pc = 0x19764 else S.pc = 0x19754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1974c] = 2

EsoDoom.AotBlocks[0x19754] = function(S)
        -- 0x00019754 LBU
        do local a = S.R22 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019758 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0001975c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00019760 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19aa4 else S.pc = 0x19764 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19754] = 4

EsoDoom.AotBlocks[0x19764] = function(S)
        -- 0x00019764 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x00019768 BEQ
        if S.R15 == S.R0 then S.pc = 0x1977c else S.pc = 0x1976c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19764] = 2

EsoDoom.AotBlocks[0x1976c] = function(S)
        -- 0x0001976c LBU
        do local a = S.R22 + (301); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019770 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x00019774 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00019778 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19a68 else S.pc = 0x1977c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1976c] = 4

EsoDoom.AotBlocks[0x1977c] = function(S)
        -- 0x0001977c LW
        S.R15 = S.mem[(S.R21 + (8))] or 0
        -- 0x00019780 BEQ
        if S.R15 == S.R0 then S.pc = 0x19794 else S.pc = 0x19784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1977c] = 2

EsoDoom.AotBlocks[0x19784] = function(S)
        -- 0x00019784 LBU
        do local a = S.R22 + (589); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019788 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0001978c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00019790 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19a2c else S.pc = 0x19794 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19784] = 4

EsoDoom.AotBlocks[0x19794] = function(S)
        -- 0x00019794 LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x00019798 BEQ
        if S.R15 == S.R0 then S.pc = 0x197ac else S.pc = 0x1979c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19794] = 2

EsoDoom.AotBlocks[0x1979c] = function(S)
        -- 0x0001979c LBU
        do local a = S.R22 + (877); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000197a0 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x000197a4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x000197a8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x199f0 else S.pc = 0x197ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1979c] = 4

EsoDoom.AotBlocks[0x197ac] = function(S)
        -- 0x000197ac LW
        S.R15 = S.mem[(S.R3 + (-704))] or 0
        -- 0x000197b0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000197b4 BEQ
        if S.R15 == S.R14 then S.pc = 0x19afc else S.pc = 0x197b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x197ac] = 3

EsoDoom.AotBlocks[0x197b8] = function(S)
        -- 0x000197b8 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000197bc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000197c0 SW
        S.mem[(S.R3 + (-704))] = S.R15
        -- 0x000197c4 BEQ
        if S.R15 == S.R14 then S.pc = 0x19b7c else S.pc = 0x197c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x197b8] = 4

EsoDoom.AotBlocks[0x197c8] = function(S)
        -- 0x000197c8 BLTU
        if S.R14 < S.R15 then S.pc = 0x19950 else S.pc = 0x197cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x197c8] = 1

EsoDoom.AotBlocks[0x197cc] = function(S)
        -- 0x000197cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x19b04 else S.pc = 0x197d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x197cc] = 1

EsoDoom.AotBlocks[0x197d0] = function(S)
        -- 0x000197d0 JAL
        S.R1 = 0x197d4
        S.pc = 0x38f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x197d0] = 1

EsoDoom.AotBlocks[0x197d4] = function(S)
        -- 0x000197d4 JAL
        S.R1 = 0x197d8
        S.pc = 0x43008
        return
end
EsoDoom.AotBlockInsnCounts[0x197d4] = 1

EsoDoom.AotBlocks[0x197d8] = function(S)
        -- 0x000197d8 JAL
        S.R1 = 0x197dc
        S.pc = 0x110d4
        return
end
EsoDoom.AotBlockInsnCounts[0x197d8] = 1

EsoDoom.AotBlocks[0x197dc] = function(S)
        -- 0x000197dc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000197e0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000197e4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000197e8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000197ec LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000197f0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000197f4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000197f8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000197fc LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019800 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019804 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019808 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001980c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019810 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019814 JAL
        S.pc = 0x1acbc
        return
end
EsoDoom.AotBlockInsnCounts[0x197dc] = 15

EsoDoom.AotBlocks[0x19818] = function(S)
        -- 0x00019818 JAL
        S.R1 = 0x1981c
        S.pc = 0x15094
        return
end
EsoDoom.AotBlockInsnCounts[0x19818] = 1

EsoDoom.AotBlocks[0x1981c] = function(S)
        -- 0x0001981c LW
        S.R15 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00019820 BNE
        if S.R15 ~= S.R0 then S.pc = 0x19694 else S.pc = 0x19824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1981c] = 2

EsoDoom.AotBlocks[0x19824] = function(S)
        -- 0x00019824 JAL
        S.pc = 0x196d4
        return
end
EsoDoom.AotBlockInsnCounts[0x19824] = 1

EsoDoom.AotBlocks[0x19828] = function(S)
        -- 0x00019828 JAL
        S.R1 = 0x1982c
        S.pc = 0x18008
        return
end
EsoDoom.AotBlockInsnCounts[0x19828] = 1

EsoDoom.AotBlocks[0x1982c] = function(S)
        -- 0x0001982c JAL
        S.pc = 0x1981c
        return
end
EsoDoom.AotBlockInsnCounts[0x1982c] = 1

EsoDoom.AotBlocks[0x19830] = function(S)
        -- 0x00019830 JAL
        S.R1 = 0x19834
        S.pc = 0x18fe0
        return
end
EsoDoom.AotBlockInsnCounts[0x19830] = 1

EsoDoom.AotBlocks[0x19834] = function(S)
        -- 0x00019834 JAL
        S.pc = 0x1981c
        return
end
EsoDoom.AotBlockInsnCounts[0x19834] = 1

EsoDoom.AotBlocks[0x19838] = function(S)
        -- 0x00019838 JAL
        S.R1 = 0x1983c
        S.pc = 0x1870c
        return
end
EsoDoom.AotBlockInsnCounts[0x19838] = 1

EsoDoom.AotBlocks[0x1983c] = function(S)
        -- 0x0001983c JAL
        S.pc = 0x1981c
        return
end
EsoDoom.AotBlockInsnCounts[0x1983c] = 1

EsoDoom.AotBlocks[0x19840] = function(S)
        -- 0x00019840 JAL
        S.R1 = 0x19844
        S.pc = 0x18c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x19840] = 1

EsoDoom.AotBlocks[0x19844] = function(S)
        -- 0x00019844 JAL
        S.pc = 0x1981c
        return
end
EsoDoom.AotBlockInsnCounts[0x19844] = 1

EsoDoom.AotBlocks[0x19848] = function(S)
        -- 0x00019848 LW
        S.R12 = S.mem[(S.R3 + (-920))] or 0
        -- 0x0001984c LW
        S.R11 = S.mem[(S.R3 + (-916))] or 0
        -- 0x00019850 LW
        S.R10 = S.mem[(S.R3 + (-912))] or 0
        -- 0x00019854 SW
        S.mem[(S.R21 + (12))] = S.R0
        -- 0x00019858 SW
        S.mem[(S.R21 + (8))] = S.R0
        -- 0x0001985c SW
        S.mem[(S.R21 + (4))] = S.R0
        -- 0x00019860 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00019864 SW
        S.mem[(S.R3 + (-820))] = S.R0
        -- 0x00019868 SW
        S.mem[(S.R3 + (-772))] = S.R0
        -- 0x0001986c SW
        S.mem[(S.R3 + (-768))] = S.R0
        -- 0x00019870 SW
        S.mem[(S.R3 + (-1020))] = S.R0
        -- 0x00019874 SW
        S.mem[(S.R3 + (-1024))] = S.R0
        -- 0x00019878 SW
        S.mem[(S.R3 + (-1016))] = S.R0
        -- 0x0001987c SW
        S.mem[(S.R3 + (-776))] = S.R0
        -- 0x00019880 JAL
        S.R1 = 0x19884
        S.pc = 0x188e4
        return
end
EsoDoom.AotBlockInsnCounts[0x19848] = 15

EsoDoom.AotBlocks[0x19884] = function(S)
        -- 0x00019884 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00019888 JAL
        S.pc = 0x196d4
        return
end
EsoDoom.AotBlockInsnCounts[0x19884] = 2

EsoDoom.AotBlocks[0x1988c] = function(S)
        -- 0x0001988c LUI
        S.R10 = 0x67000
        -- 0x00019890 ADDI
        S.R10 = BitAnd((S.R10 + (-1144)), 0xFFFFFFFF)
        -- 0x00019894 JAL
        S.R1 = 0x19898
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1988c] = 3

EsoDoom.AotBlocks[0x19898] = function(S)
        -- 0x00019898 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x0001989c JAL
        S.pc = 0x196d4
        return
end
EsoDoom.AotBlockInsnCounts[0x19898] = 2

EsoDoom.AotBlocks[0x198a0] = function(S)
        -- 0x000198a0 JAL
        S.R1 = 0x198a4
        S.pc = 0x170f8
        return
end
EsoDoom.AotBlockInsnCounts[0x198a0] = 1

EsoDoom.AotBlocks[0x198a4] = function(S)
        -- 0x000198a4 JAL
        S.pc = 0x1981c
        return
end
EsoDoom.AotBlockInsnCounts[0x198a4] = 1

EsoDoom.AotBlocks[0x198a8] = function(S)
        -- 0x000198a8 LW
        S.R13 = S.mem[(S.R3 + (-1000))] or 0
        -- 0x000198ac SLLI
        S.R11 = BitAnd((S.R19 * 16), 0xFFFFFFFF)
        -- 0x000198b0 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000198b4 ADD
        S.R11 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000198b8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000198bc JAL
        S.R1 = 0x198c0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x198a8] = 6

EsoDoom.AotBlocks[0x198c0] = function(S)
        -- 0x000198c0 LW
        S.R13 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000198c4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19ae0 else S.pc = 0x198c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x198c0] = 2

EsoDoom.AotBlocks[0x198c8] = function(S)
        -- 0x000198c8 LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x000198cc BNE
        if S.R13 ~= S.R0 then S.pc = 0x19af0 else S.pc = 0x198d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x198c8] = 2

EsoDoom.AotBlocks[0x198d0] = function(S)
        -- 0x000198d0 LB
        do local a = S.R20 + (0); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x000198d4 ADDI
        S.R15 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000198d8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x198e4 else S.pc = 0x198dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x198d0] = 3

EsoDoom.AotBlocks[0x198dc] = function(S)
        -- 0x000198dc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000198e0 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x000198e4 LW
        S.R13 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000198e8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1f)
        -- 0x000198ec BNE
        if S.R12 ~= S.R0 then S.pc = 0x19908 else S.pc = 0x198f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x198dc] = 5

EsoDoom.AotBlocks[0x198e4] = function(S)
        -- 0x000198e4 LW
        S.R13 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000198e8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1f)
        -- 0x000198ec BNE
        if S.R12 ~= S.R0 then S.pc = 0x19908 else S.pc = 0x198f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x198e4] = 3

EsoDoom.AotBlocks[0x198f0] = function(S)
        -- 0x000198f0 LUI
        S.R12 = 0x80000000
        -- 0x000198f4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x000198f8 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000198fc AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R12)
        -- 0x00019900 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19994 else S.pc = 0x19904 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x198f0] = 5

EsoDoom.AotBlocks[0x19904] = function(S)
        -- 0x00019904 BEQ
        if S.R13 == S.R19 then S.pc = 0x199a4 else S.pc = 0x19908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19904] = 1

EsoDoom.AotBlocks[0x19908] = function(S)
        -- 0x00019908 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001990c BEQ
        if S.R13 == S.R0 then S.pc = 0x19730 else S.pc = 0x19910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19908] = 2

EsoDoom.AotBlocks[0x19910] = function(S)
        -- 0x00019910 LW
        S.R13 = S.mem[(S.R3 + (-820))] or 0
        -- 0x00019914 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19730 else S.pc = 0x19918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19910] = 2

EsoDoom.AotBlocks[0x19918] = function(S)
        -- 0x00019918 LW
        S.R12 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001991c LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00019920 REM
        do local a = S.R12; local b = S.R13; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R13 = r end
        -- 0x00019924 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19730 else S.pc = 0x19928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19918] = 4

EsoDoom.AotBlocks[0x19928] = function(S)
        -- 0x00019928 ADDI
        S.R13 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0001992c BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1993c else S.pc = 0x19930 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19928] = 2

EsoDoom.AotBlocks[0x19930] = function(S)
        -- 0x00019930 LBU
        do local a = S.R18 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019934 LBU
        do local a = S.R20 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019938 BNE
        if S.R12 ~= S.R11 then S.pc = 0x19c2c else S.pc = 0x1993c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19930] = 3

EsoDoom.AotBlocks[0x1993c] = function(S)
        -- 0x0001993c LW
        S.R13 = S.mem[(S.R20 + (-8))] or 0
        -- 0x00019940 BEQ
        if S.R13 == S.R0 then S.pc = 0x19c9c else S.pc = 0x19944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1993c] = 2

EsoDoom.AotBlocks[0x19944] = function(S)
        -- 0x00019944 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x00019948 SB
        do local a = S.R18 + (0)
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
        -- 0x0001994c JAL
        S.pc = 0x19730
        return
end
EsoDoom.AotBlockInsnCounts[0x19944] = 3

EsoDoom.AotBlocks[0x19950] = function(S)
        -- 0x00019950 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019954 BNE
        if S.R15 ~= S.R14 then S.pc = 0x19b40 else S.pc = 0x19958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19950] = 2

EsoDoom.AotBlocks[0x19958] = function(S)
        -- 0x00019958 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001995c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019960 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019964 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019968 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001996c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019970 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019974 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019978 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001997c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019980 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019984 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019988 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001998c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019990 JAL
        S.pc = 0x13a00
        return
end
EsoDoom.AotBlockInsnCounts[0x19958] = 15

EsoDoom.AotBlocks[0x19988] = function(S)
        -- 0x00019988 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001998c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019990 JAL
        S.pc = 0x13a00
        return
end
EsoDoom.AotBlockInsnCounts[0x19988] = 3

EsoDoom.AotBlocks[0x19994] = function(S)
        -- 0x00019994 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00019998 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0xfffffffc), 0xFFFFFFFF)
        -- 0x0001999c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000199a0 BNE
        if S.R13 ~= S.R19 then S.pc = 0x19908 else S.pc = 0x199a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19994] = 4

EsoDoom.AotBlocks[0x199a4] = function(S)
        -- 0x000199a4 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x000199a8 BEQ
        if S.R13 == S.R0 then S.pc = 0x19908 else S.pc = 0x199ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x199a4] = 2

EsoDoom.AotBlocks[0x199ac] = function(S)
        -- 0x000199ac LW
        S.R13 = S.mem[(S.R25 + (0))] or 0
        -- 0x000199b0 LUI
        S.R29 = 0x497000
        -- 0x000199b4 LUI
        S.R12 = 0x67000
        -- 0x000199b8 ADDI
        S.R12 = BitAnd((S.R12 + (-1132)), 0xFFFFFFFF)
        -- 0x000199bc ADDI
        S.R10 = BitAnd((S.R29 + (1556)), 0xFFFFFFFF)
        -- 0x000199c0 ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x000199c4 JAL
        S.R1 = 0x199c8
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x199ac] = 7

EsoDoom.AotBlocks[0x199c8] = function(S)
        -- 0x000199c8 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000199cc LUI
        S.R29 = 0x497000
        -- 0x000199d0 ADDI
        S.R29 = BitAnd((S.R29 + (1556)), 0xFFFFFFFF)
        -- 0x000199d4 SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x000199d8 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000199dc SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000199e0 ADD
        S.R13 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000199e4 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x000199e8 SW
        S.mem[(S.R13 + (224))] = S.R29
        -- 0x000199ec JAL
        S.pc = 0x19908
        return
end
EsoDoom.AotBlockInsnCounts[0x199c8] = 10

EsoDoom.AotBlocks[0x199f0] = function(S)
        -- 0x000199f0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000199f4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000199f8 BEQ
        if S.R14 == S.R13 then S.pc = 0x19c1c else S.pc = 0x199fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x199f0] = 3

EsoDoom.AotBlocks[0x199fc] = function(S)
        -- 0x000199fc ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019a00 BNE
        if S.R14 ~= S.R13 then S.pc = 0x197ac else S.pc = 0x19a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x199fc] = 2

EsoDoom.AotBlocks[0x19a04] = function(S)
        -- 0x00019a04 LUI
        S.R10 = 0x497000
        -- 0x00019a08 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019a0c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019a10 BEQ
        if S.R14 == S.R0 then S.pc = 0x19c6c else S.pc = 0x19a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a04] = 4

EsoDoom.AotBlocks[0x19a14] = function(S)
        -- 0x00019a14 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019a18 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019a1c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019a20 SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019a24 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019a28 JAL
        S.pc = 0x197ac
        return
end
EsoDoom.AotBlockInsnCounts[0x19a14] = 6

EsoDoom.AotBlocks[0x19a28] = function(S)
        -- 0x00019a28 JAL
        S.pc = 0x197ac
        return
end
EsoDoom.AotBlockInsnCounts[0x19a28] = 1

EsoDoom.AotBlocks[0x19a2c] = function(S)
        -- 0x00019a2c ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019a30 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019a34 BEQ
        if S.R14 == S.R13 then S.pc = 0x19c0c else S.pc = 0x19a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a2c] = 3

EsoDoom.AotBlocks[0x19a38] = function(S)
        -- 0x00019a38 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019a3c BNE
        if S.R14 ~= S.R13 then S.pc = 0x19794 else S.pc = 0x19a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a38] = 2

EsoDoom.AotBlocks[0x19a40] = function(S)
        -- 0x00019a40 LUI
        S.R10 = 0x497000
        -- 0x00019a44 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019a48 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019a4c BEQ
        if S.R14 == S.R0 then S.pc = 0x19c3c else S.pc = 0x19a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a40] = 4

EsoDoom.AotBlocks[0x19a50] = function(S)
        -- 0x00019a50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019a54 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019a58 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019a5c SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019a60 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019a64 JAL
        S.pc = 0x19794
        return
end
EsoDoom.AotBlockInsnCounts[0x19a50] = 6

EsoDoom.AotBlocks[0x19a68] = function(S)
        -- 0x00019a68 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019a6c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019a70 BEQ
        if S.R14 == S.R13 then S.pc = 0x19bfc else S.pc = 0x19a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a68] = 3

EsoDoom.AotBlocks[0x19a74] = function(S)
        -- 0x00019a74 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019a78 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1977c else S.pc = 0x19a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a74] = 2

EsoDoom.AotBlocks[0x19a7c] = function(S)
        -- 0x00019a7c LUI
        S.R10 = 0x497000
        -- 0x00019a80 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019a84 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019a88 BEQ
        if S.R14 == S.R0 then S.pc = 0x19c54 else S.pc = 0x19a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a7c] = 4

EsoDoom.AotBlocks[0x19a8c] = function(S)
        -- 0x00019a8c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019a90 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019a94 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019a98 SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019a9c SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019aa0 JAL
        S.pc = 0x1977c
        return
end
EsoDoom.AotBlockInsnCounts[0x19a8c] = 6

EsoDoom.AotBlocks[0x19aa4] = function(S)
        -- 0x00019aa4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019aa8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019aac BEQ
        if S.R14 == S.R13 then S.pc = 0x19bec else S.pc = 0x19ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19aa4] = 3

EsoDoom.AotBlocks[0x19ab0] = function(S)
        -- 0x00019ab0 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019ab4 BNE
        if S.R14 ~= S.R13 then S.pc = 0x19764 else S.pc = 0x19ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ab0] = 2

EsoDoom.AotBlocks[0x19ab8] = function(S)
        -- 0x00019ab8 LUI
        S.R10 = 0x497000
        -- 0x00019abc ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019ac0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019ac4 BEQ
        if S.R14 == S.R0 then S.pc = 0x19c84 else S.pc = 0x19ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ab8] = 4

EsoDoom.AotBlocks[0x19ac8] = function(S)
        -- 0x00019ac8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019acc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019ad0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019ad4 SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019ad8 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019adc JAL
        S.pc = 0x19764
        return
end
EsoDoom.AotBlockInsnCounts[0x19ac8] = 6

EsoDoom.AotBlocks[0x19adc] = function(S)
        -- 0x00019adc JAL
        S.pc = 0x19764
        return
end
EsoDoom.AotBlockInsnCounts[0x19adc] = 1

EsoDoom.AotBlocks[0x19ae0] = function(S)
        -- 0x00019ae0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00019ae4 JAL
        S.R1 = 0x19ae8
        S.pc = 0x193f4
        return
end
EsoDoom.AotBlockInsnCounts[0x19ae0] = 2

EsoDoom.AotBlocks[0x19ae8] = function(S)
        -- 0x00019ae8 LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00019aec BEQ
        if S.R13 == S.R0 then S.pc = 0x198d0 else S.pc = 0x19af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ae8] = 2

EsoDoom.AotBlocks[0x19af0] = function(S)
        -- 0x00019af0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00019af4 JAL
        S.R1 = 0x19af8
        S.pc = 0x1948c
        return
end
EsoDoom.AotBlockInsnCounts[0x19af0] = 2

EsoDoom.AotBlocks[0x19af8] = function(S)
        -- 0x00019af8 JAL
        S.pc = 0x198d0
        return
end
EsoDoom.AotBlockInsnCounts[0x19af8] = 1

EsoDoom.AotBlocks[0x19afc] = function(S)
        -- 0x00019afc LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00019b00 BNE
        if S.R14 ~= S.R15 then S.pc = 0x19bb8 else S.pc = 0x19b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19afc] = 2

EsoDoom.AotBlocks[0x19b04] = function(S)
        -- 0x00019b04 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019b08 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019b0c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019b10 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019b14 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019b18 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019b1c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019b20 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019b24 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019b28 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019b2c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019b30 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019b34 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019b38 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019b3c JAL
        S.pc = 0x4982c
        return
end
EsoDoom.AotBlockInsnCounts[0x19b04] = 15

EsoDoom.AotBlocks[0x19b40] = function(S)
        -- 0x00019b40 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019b44 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019b48 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019b4c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019b50 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019b54 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019b58 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019b5c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019b60 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019b64 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019b68 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019b6c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019b70 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019b74 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019b78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b40] = 15

EsoDoom.AotBlocks[0x19b7c] = function(S)
        -- 0x00019b7c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019b80 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019b84 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019b88 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019b8c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019b90 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019b94 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019b98 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019b9c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019ba0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019ba4 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019ba8 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019bac LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019bb0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019bb4 JAL
        S.pc = 0x1537c
        return
end
EsoDoom.AotBlockInsnCounts[0x19b7c] = 15

EsoDoom.AotBlocks[0x19b8c] = function(S)
        -- 0x00019b8c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019b90 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019b94 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019b98 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019b9c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019ba0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019ba4 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019ba8 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019bac LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019bb0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019bb4 JAL
        S.pc = 0x1537c
        return
end
EsoDoom.AotBlockInsnCounts[0x19b8c] = 11

EsoDoom.AotBlocks[0x19b90] = function(S)
        -- 0x00019b90 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019b94 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019b98 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019b9c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019ba0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019ba4 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019ba8 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019bac LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019bb0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019bb4 JAL
        S.pc = 0x1537c
        return
end
EsoDoom.AotBlockInsnCounts[0x19b90] = 10

EsoDoom.AotBlocks[0x19b9c] = function(S)
        -- 0x00019b9c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019ba0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019ba4 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019ba8 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019bac LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019bb0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019bb4 JAL
        S.pc = 0x1537c
        return
end
EsoDoom.AotBlockInsnCounts[0x19b9c] = 7

EsoDoom.AotBlocks[0x19bb8] = function(S)
        -- 0x00019bb8 JAL
        S.R1 = 0x19bbc
        S.pc = 0x45968
        return
end
EsoDoom.AotBlockInsnCounts[0x19bb8] = 1

EsoDoom.AotBlocks[0x19bbc] = function(S)
        -- 0x00019bbc JAL
        S.pc = 0x197b8
        return
end
EsoDoom.AotBlockInsnCounts[0x19bbc] = 1

EsoDoom.AotBlocks[0x19bc0] = function(S)
        -- 0x00019bc0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019bc4 JAL
        S.R1 = 0x19bc8
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x19bc0] = 2

EsoDoom.AotBlocks[0x19bc8] = function(S)
        -- 0x00019bc8 JAL
        S.pc = 0x19650
        return
end
EsoDoom.AotBlockInsnCounts[0x19bc8] = 1

EsoDoom.AotBlocks[0x19bcc] = function(S)
        -- 0x00019bcc JAL
        S.R1 = 0x19bd0
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x19bcc] = 1

EsoDoom.AotBlocks[0x19bd0] = function(S)
        -- 0x00019bd0 JAL
        S.pc = 0x19664
        return
end
EsoDoom.AotBlockInsnCounts[0x19bd0] = 1

EsoDoom.AotBlocks[0x19bd4] = function(S)
        -- 0x00019bd4 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019bd8 JAL
        S.R1 = 0x19bdc
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x19bd4] = 2

EsoDoom.AotBlocks[0x19bdc] = function(S)
        -- 0x00019bdc JAL
        S.pc = 0x19678
        return
end
EsoDoom.AotBlockInsnCounts[0x19bdc] = 1

EsoDoom.AotBlocks[0x19be0] = function(S)
        -- 0x00019be0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019be4 JAL
        S.R1 = 0x19be8
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x19be0] = 2

EsoDoom.AotBlocks[0x19be8] = function(S)
        -- 0x00019be8 JAL
        S.pc = 0x1963c
        return
end
EsoDoom.AotBlockInsnCounts[0x19be8] = 1

EsoDoom.AotBlocks[0x19bec] = function(S)
        -- 0x00019bec LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019bf0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019bf4 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019bf8 JAL
        S.pc = 0x19764
        return
end
EsoDoom.AotBlockInsnCounts[0x19bec] = 4

EsoDoom.AotBlocks[0x19bfc] = function(S)
        -- 0x00019bfc LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019c00 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019c04 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019c08 JAL
        S.pc = 0x1977c
        return
end
EsoDoom.AotBlockInsnCounts[0x19bfc] = 4

EsoDoom.AotBlocks[0x19c08] = function(S)
        -- 0x00019c08 JAL
        S.pc = 0x1977c
        return
end
EsoDoom.AotBlockInsnCounts[0x19c08] = 1

EsoDoom.AotBlocks[0x19c0c] = function(S)
        -- 0x00019c0c LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019c10 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019c14 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019c18 JAL
        S.pc = 0x19794
        return
end
EsoDoom.AotBlockInsnCounts[0x19c0c] = 4

EsoDoom.AotBlocks[0x19c1c] = function(S)
        -- 0x00019c1c LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019c20 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019c24 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019c28 JAL
        S.pc = 0x197ac
        return
end
EsoDoom.AotBlockInsnCounts[0x19c1c] = 4

EsoDoom.AotBlocks[0x19c2c] = function(S)
        -- 0x00019c2c LUI
        S.R10 = 0x67000
        -- 0x00019c30 ADDI
        S.R10 = BitAnd((S.R10 + (-1116)), 0xFFFFFFFF)
        -- 0x00019c34 JAL
        S.R1 = 0x19c38
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x19c2c] = 3

EsoDoom.AotBlocks[0x19c38] = function(S)
        -- 0x00019c38 JAL
        S.pc = 0x1993c
        return
end
EsoDoom.AotBlockInsnCounts[0x19c38] = 1

EsoDoom.AotBlocks[0x19c3c] = function(S)
        -- 0x00019c3c LUI
        S.R11 = 0x67000
        -- 0x00019c40 ADDI
        S.R11 = BitAnd((S.R11 + (-1076)), 0xFFFFFFFF)
        -- 0x00019c44 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019c48 JAL
        S.R1 = 0x19c4c
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19c3c] = 4

EsoDoom.AotBlocks[0x19c44] = function(S)
        -- 0x00019c44 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019c48 JAL
        S.R1 = 0x19c4c
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19c44] = 2

EsoDoom.AotBlocks[0x19c4c] = function(S)
        -- 0x00019c4c LBU
        do local a = S.R22 + (589); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019c50 JAL
        S.pc = 0x19a50
        return
end
EsoDoom.AotBlockInsnCounts[0x19c4c] = 2

EsoDoom.AotBlocks[0x19c54] = function(S)
        -- 0x00019c54 LUI
        S.R11 = 0x67000
        -- 0x00019c58 ADDI
        S.R11 = BitAnd((S.R11 + (-1076)), 0xFFFFFFFF)
        -- 0x00019c5c ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019c60 JAL
        S.R1 = 0x19c64
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19c54] = 4

EsoDoom.AotBlocks[0x19c64] = function(S)
        -- 0x00019c64 LBU
        do local a = S.R22 + (301); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019c68 JAL
        S.pc = 0x19a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x19c64] = 2

EsoDoom.AotBlocks[0x19c6c] = function(S)
        -- 0x00019c6c LUI
        S.R11 = 0x67000
        -- 0x00019c70 ADDI
        S.R11 = BitAnd((S.R11 + (-1076)), 0xFFFFFFFF)
        -- 0x00019c74 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019c78 JAL
        S.R1 = 0x19c7c
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19c6c] = 4

EsoDoom.AotBlocks[0x19c7c] = function(S)
        -- 0x00019c7c LBU
        do local a = S.R22 + (877); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019c80 JAL
        S.pc = 0x19a14
        return
end
EsoDoom.AotBlockInsnCounts[0x19c7c] = 2

EsoDoom.AotBlocks[0x19c84] = function(S)
        -- 0x00019c84 LUI
        S.R11 = 0x67000
        -- 0x00019c88 ADDI
        S.R11 = BitAnd((S.R11 + (-1076)), 0xFFFFFFFF)
        -- 0x00019c8c ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019c90 JAL
        S.R1 = 0x19c94
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x19c84] = 4

EsoDoom.AotBlocks[0x19c94] = function(S)
        -- 0x00019c94 LBU
        do local a = S.R22 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019c98 JAL
        S.pc = 0x19ac8
        return
end
EsoDoom.AotBlockInsnCounts[0x19c94] = 2

EsoDoom.AotBlocks[0x19c98] = function(S)
        -- 0x00019c98 JAL
        S.pc = 0x19ac8
        return
end
EsoDoom.AotBlockInsnCounts[0x19c98] = 1

EsoDoom.AotBlocks[0x19c9c] = function(S)
        -- 0x00019c9c LW
        S.R13 = S.mem[(S.R3 + (-480))] or 0
        -- 0x00019ca0 SB
        do local a = S.R18 + (0)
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
        -- 0x00019ca4 JAL
        S.pc = 0x19730
        return
end
EsoDoom.AotBlockInsnCounts[0x19c9c] = 3

EsoDoom.AotBlocks[0x19ca8] = function(S)
        -- 0x00019ca8 JAL
        S.pc = 0x19ca8
        return
end
EsoDoom.AotBlockInsnCounts[0x19ca8] = 1

EsoDoom.AotBlocks[0x19cac] = function(S)
        -- 0x00019cac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019cb0 SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x00019cb4 SB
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
        -- 0x00019cb8 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00019cbc SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00019cc0 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x00019cc4 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00019cc8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00019ccc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19cac] = 9

EsoDoom.AotBlocks[0x19cd0] = function(S)
        -- 0x00019cd0 LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x00019cd4 ADDI
        S.R14 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00019cd8 BEQ
        if S.R15 == S.R14 then S.pc = 0x19d04 else S.pc = 0x19cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x19cd0] = 3

EsoDoom.AotBlocks[0x19cdc] = function(S)
        -- 0x00019cdc ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00019ce0 SW
        S.mem[(S.R10 + (100))] = S.R14
        -- 0x00019ce4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00019ce8 SB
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
        -- 0x00019cec ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00019cf0 SB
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
        -- 0x00019cf4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019cf8 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00019cfc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019d00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19cdc] = 10

EsoDoom.AotBlocks[0x19d00] = function(S)
        -- 0x00019d00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d00] = 1

EsoDoom.AotBlocks[0x19d04] = function(S)
        -- 0x00019d04 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019d08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d04] = 2

EsoDoom.AotBlocks[0x19d0c] = function(S)
        -- 0x00019d0c LW
        S.R12 = S.mem[(S.R10 + (100))] or 0
        -- 0x00019d10 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00019d14 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00019d18 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00019d1c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00019d20 LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x00019d24 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019d28 ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00019d2c BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19e24 else S.pc = 0x19d30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d0c] = 9

EsoDoom.AotBlocks[0x19d30] = function(S)
        -- 0x00019d30 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00019d34 LUI
        S.R20 = 0x47c000
        -- 0x00019d38 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00019d3c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00019d40 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00019d44 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00019d48 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00019d4c SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00019d50 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00019d54 ADDI
        S.R20 = BitAnd((S.R20 + (1409)), 0xFFFFFFFF)
        -- 0x00019d58 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019d5c ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019d60 ADDI
        S.R21 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019d64 ADDI
        S.R23 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00019d68 ADDI
        S.R24 = BitAnd((S.R0 + (95)), 0xFFFFFFFF)
        -- 0x00019d6c ADDI
        S.R18 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00019d70 JAL
        S.pc = 0x19dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x19d30] = 17

EsoDoom.AotBlocks[0x19d74] = function(S)
        -- 0x00019d74 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00019d78 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19dfc else S.pc = 0x19d7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d74] = 2

EsoDoom.AotBlocks[0x19d7c] = function(S)
        -- 0x00019d7c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00019d80 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00019d84 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019d88 BLTU
        if S.R24 < S.R14 then S.pc = 0x19dfc else S.pc = 0x19d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d7c] = 4

EsoDoom.AotBlocks[0x19d8c] = function(S)
        -- 0x00019d8c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00019d90 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00019d94 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00019d98 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019d9c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019da0 SLLI
        S.R19 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019da4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R14), 0xFFFFFFFF)
        -- 0x00019da8 SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x00019dac SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00019db0 ADD
        S.R19 = BitAnd((S.R19 + S.R16), 0xFFFFFFFF)
        -- 0x00019db4 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19e04 else S.pc = 0x19db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d8c] = 11

EsoDoom.AotBlocks[0x19db8] = function(S)
        -- 0x00019db8 LW
        S.R11 = S.mem[(S.R9 + (4))] or 0
        -- 0x00019dbc JAL
        S.R1 = 0x19dc0
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x19db8] = 2

EsoDoom.AotBlocks[0x19dc0] = function(S)
        -- 0x00019dc0 LW
        S.R12 = S.mem[(S.R9 + (100))] or 0
        -- 0x00019dc4 ADDI
        S.R16 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00019dc8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00019dcc BGE
        do local a = S.R8; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19e04 else S.pc = 0x19dd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19dc0] = 4

EsoDoom.AotBlocks[0x19dc8] = function(S)
        -- 0x00019dc8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00019dcc BGE
        do local a = S.R8; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19e04 else S.pc = 0x19dd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19dc8] = 2

EsoDoom.AotBlocks[0x19dd0] = function(S)
        -- 0x00019dd0 ADD
        S.R15 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00019dd4 LBU
        do local a = S.R15 + (16); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019dd8 ADD
        S.R15 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00019ddc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019de0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00019de4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x00019de8 BNE
        if S.R13 ~= S.R22 then S.pc = 0x19df4 else S.pc = 0x19dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x19dd0] = 7

EsoDoom.AotBlocks[0x19dec] = function(S)
        -- 0x00019dec ADDI
        S.R15 = BitAnd((S.R14 + (-32)), 0xFFFFFFFF)
        -- 0x00019df0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00019df4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00019df8 BNE
        if S.R14 ~= S.R21 then S.pc = 0x19d74 else S.pc = 0x19dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x19dec] = 4

EsoDoom.AotBlocks[0x19df4] = function(S)
        -- 0x00019df4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00019df8 BNE
        if S.R14 ~= S.R21 then S.pc = 0x19d74 else S.pc = 0x19dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x19df4] = 2

EsoDoom.AotBlocks[0x19dfc] = function(S)
        -- 0x00019dfc ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00019e00 BGE
        do local a = S.R23; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19dc8 else S.pc = 0x19e04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19dfc] = 2

EsoDoom.AotBlocks[0x19e00] = function(S)
        -- 0x00019e00 BGE
        do local a = S.R23; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19dc8 else S.pc = 0x19e04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e00] = 1

EsoDoom.AotBlocks[0x19e04] = function(S)
        -- 0x00019e04 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019e08 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019e0c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019e10 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019e14 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019e18 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019e1c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019e20 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019e24 BEQ
        if S.R25 == S.R0 then S.pc = 0x19e68 else S.pc = 0x19e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e04] = 9

EsoDoom.AotBlocks[0x19e24] = function(S)
        -- 0x00019e24 BEQ
        if S.R25 == S.R0 then S.pc = 0x19e68 else S.pc = 0x19e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e24] = 1

EsoDoom.AotBlocks[0x19e28] = function(S)
        -- 0x00019e28 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00019e2c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00019e30 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019e34 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00019e38 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00019e3c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00019e40 LW
        S.R12 = S.mem[(S.R15 + (380))] or 0
        -- 0x00019e44 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00019e48 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019e4c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019e50 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019e54 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00019e58 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00019e5c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00019e60 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00019e64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19e7c else S.pc = 0x19e68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e28] = 16

EsoDoom.AotBlocks[0x19e64] = function(S)
        -- 0x00019e64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19e7c else S.pc = 0x19e68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e64] = 1

EsoDoom.AotBlocks[0x19e68] = function(S)
        -- 0x00019e68 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019e6c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019e70 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019e74 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00019e78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e68] = 5

EsoDoom.AotBlocks[0x19e7c] = function(S)
        -- 0x00019e7c LW
        S.R11 = S.mem[(S.R9 + (4))] or 0
        -- 0x00019e80 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019e84 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019e88 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019e8c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019e90 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00019e94 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x19e7c] = 7

EsoDoom.AotBlocks[0x19e84] = function(S)
        -- 0x00019e84 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019e88 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019e8c ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019e90 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00019e94 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x19e84] = 5

EsoDoom.AotBlocks[0x19e94] = function(S)
        -- 0x00019e94 JAL
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x19e94] = 1

EsoDoom.AotBlocks[0x19e98] = function(S)
        -- 0x00019e98 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00019e9c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00019ea0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00019ea4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00019ea8 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019eac BNE
        if S.R15 ~= S.R0 then S.pc = 0x19f84 else S.pc = 0x19eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e98] = 6

EsoDoom.AotBlocks[0x19eb0] = function(S)
        -- 0x00019eb0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00019eb4 LW
        S.R15 = S.mem[(S.R3 + (104))] or 0
        -- 0x00019eb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x19fa4 else S.pc = 0x19ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x19eb0] = 3

EsoDoom.AotBlocks[0x19ebc] = function(S)
        -- 0x00019ebc LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00019ec0 BEQ
        if S.R15 == S.R0 then S.pc = 0x19fb4 else S.pc = 0x19ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ebc] = 2

EsoDoom.AotBlocks[0x19ec4] = function(S)
        -- 0x00019ec4 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00019ec8 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00019ecc LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019ed0 LBU
        do local a = S.R13 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019ed4 LBU
        do local a = S.R13 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019ed8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00019edc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00019ee0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00019ee4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00019ee8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00019eec ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00019ef0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19fc8 else S.pc = 0x19ef4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ec4] = 12

EsoDoom.AotBlocks[0x19ef4] = function(S)
        -- 0x00019ef4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00019ef8 LW
        S.R8 = S.mem[(S.R10 + (4))] or 0
        -- 0x00019efc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00019f00 SLLI
        S.R9 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00019f04 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00019f08 SLLI
        S.R9 = BitAnd((S.R9 * 64), 0xFFFFFFFF)
        -- 0x00019f0c JAL
        S.pc = 0x19f28
        return
end
EsoDoom.AotBlockInsnCounts[0x19ef4] = 7

EsoDoom.AotBlocks[0x19f10] = function(S)
        -- 0x00019f10 JAL
        S.R1 = 0x19f14
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x19f10] = 1

EsoDoom.AotBlocks[0x19f14] = function(S)
        -- 0x00019f14 LW
        S.R15 = S.mem[(S.R19 + (4))] or 0
        -- 0x00019f18 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00019f1c ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x00019f20 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00019f24 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19f74 else S.pc = 0x19f28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f14] = 5

EsoDoom.AotBlocks[0x19f28] = function(S)
        -- 0x00019f28 LW
        S.R15 = S.mem[(S.R3 + (100))] or 0
        -- 0x00019f2c ADDI
        S.R11 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00019f30 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00019f34 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19f10 else S.pc = 0x19f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f28] = 4

EsoDoom.AotBlocks[0x19f38] = function(S)
        -- 0x00019f38 LW
        S.R14 = S.mem[(S.R3 + (108))] or 0
        -- 0x00019f3c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00019f40 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19f10 else S.pc = 0x19f44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f38] = 3

EsoDoom.AotBlocks[0x19f44] = function(S)
        -- 0x00019f44 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x00019f48 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00019f4c JAL
        S.R1 = 0x19f50
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x19f44] = 3

EsoDoom.AotBlocks[0x19f50] = function(S)
        -- 0x00019f50 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x00019f54 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x00019f58 ADD
        S.R10 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00019f5c ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x00019f60 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00019f64 JAL
        S.R1 = 0x19f68
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x19f50] = 6

EsoDoom.AotBlocks[0x19f68] = function(S)
        -- 0x00019f68 LW
        S.R15 = S.mem[(S.R19 + (4))] or 0
        -- 0x00019f6c ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00019f70 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19f28 else S.pc = 0x19f74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f68] = 3

EsoDoom.AotBlocks[0x19f74] = function(S)
        -- 0x00019f74 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019f78 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019f7c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019f80 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019f84 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x00019f88 BEQ
        if S.R15 == S.R0 then S.pc = 0x19f94 else S.pc = 0x19f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f74] = 6

EsoDoom.AotBlocks[0x19f80] = function(S)
        -- 0x00019f80 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019f84 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x00019f88 BEQ
        if S.R15 == S.R0 then S.pc = 0x19f94 else S.pc = 0x19f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f80] = 3

EsoDoom.AotBlocks[0x19f84] = function(S)
        -- 0x00019f84 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x00019f88 BEQ
        if S.R15 == S.R0 then S.pc = 0x19f94 else S.pc = 0x19f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f84] = 2

EsoDoom.AotBlocks[0x19f8c] = function(S)
        -- 0x00019f8c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00019f90 SW
        S.mem[(S.R19 + (104))] = S.R15
        -- 0x00019f94 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019f98 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019f9c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019fa0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f8c] = 6

EsoDoom.AotBlocks[0x19f94] = function(S)
        -- 0x00019f94 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019f98 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019f9c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019fa0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f94] = 4

EsoDoom.AotBlocks[0x19fa4] = function(S)
        -- 0x00019fa4 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x00019fa8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019fac BNE
        if S.R15 ~= S.R0 then S.pc = 0x19f8c else S.pc = 0x19fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19fa4] = 3

EsoDoom.AotBlocks[0x19fb0] = function(S)
        -- 0x00019fb0 JAL
        S.pc = 0x19f94
        return
end
EsoDoom.AotBlockInsnCounts[0x19fb0] = 1

EsoDoom.AotBlocks[0x19fb4] = function(S)
        -- 0x00019fb4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019fb8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019fbc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019fc0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019fc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19fb4] = 5

EsoDoom.AotBlocks[0x19fc8] = function(S)
        -- 0x00019fc8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019fcc LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019fd0 JAL
        S.pc = 0x19f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x19fc8] = 3

EsoDoom.AotBlocks[0x19fd4] = function(S)
        -- 0x00019fd4 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019fd8 SW
        S.mem[(S.R10 + (436))] = S.R0
        -- 0x00019fdc SW
        S.mem[(S.R10 + (432))] = S.R13
        -- 0x00019fe0 SW
        S.mem[(S.R10 + (440))] = S.R16
        -- 0x00019fe4 SW
        S.mem[(S.R10 + (444))] = S.R17
        -- 0x00019fe8 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a0e8 else S.pc = 0x19fec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19fd4] = 6

EsoDoom.AotBlocks[0x19fec] = function(S)
        -- 0x00019fec SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00019ff0 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00019ff4 SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x00019ff8 SW
        S.mem[(S.R10 + (12))] = S.R15
        -- 0x00019ffc SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x0001a000 SB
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
        -- 0x0001a004 SW
        S.mem[(S.R10 + (104))] = S.R17
        -- 0x0001a008 BEQ
        if S.R13 == S.R17 then S.pc = 0x1a0e8 else S.pc = 0x1a00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19fec] = 8

EsoDoom.AotBlocks[0x1a000] = function(S)
        -- 0x0001a000 SB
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
        -- 0x0001a004 SW
        S.mem[(S.R10 + (104))] = S.R17
        -- 0x0001a008 BEQ
        if S.R13 == S.R17 then S.pc = 0x1a0e8 else S.pc = 0x1a00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a000] = 3

EsoDoom.AotBlocks[0x1a00c] = function(S)
        -- 0x0001a00c LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a010 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001a014 LBU
        do local a = S.R6 + (3); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a018 LBU
        do local a = S.R6 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a01c SW
        S.mem[(S.R10 + (108))] = S.R11
        -- 0x0001a020 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0001a024 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R6), 0xFFFFFFFF)
        -- 0x0001a028 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0001a02c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0001a030 ADD
        S.R16 = BitAnd((S.R16 + S.R17), 0xFFFFFFFF)
        -- 0x0001a034 SUB
        S.R16 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x0001a038 SW
        S.mem[(S.R10 + (116))] = S.R14
        -- 0x0001a03c SW
        S.mem[(S.R10 + (120))] = S.R15
        -- 0x0001a040 SW
        S.mem[(S.R10 + (112))] = S.R16
        -- 0x0001a044 SW
        S.mem[(S.R10 + (208))] = S.R0
        -- 0x0001a048 SB
        do local a = S.R10 + (124)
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
        -- 0x0001a04c SW
        S.mem[(S.R10 + (212))] = S.R17
        -- 0x0001a050 BEQ
        if S.R13 == S.R28 then S.pc = 0x1a0e8 else S.pc = 0x1a054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a00c] = 18

EsoDoom.AotBlocks[0x1a04c] = function(S)
        -- 0x0001a04c SW
        S.mem[(S.R10 + (212))] = S.R17
        -- 0x0001a050 BEQ
        if S.R13 == S.R28 then S.pc = 0x1a0e8 else S.pc = 0x1a054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a04c] = 2

EsoDoom.AotBlocks[0x1a054] = function(S)
        -- 0x0001a054 LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a058 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a05c LBU
        do local a = S.R6 + (3); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a060 LBU
        do local a = S.R6 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a064 SW
        S.mem[(S.R10 + (216))] = S.R11
        -- 0x0001a068 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0001a06c OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R6), 0xFFFFFFFF)
        -- 0x0001a070 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0001a074 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0001a078 ADD
        S.R16 = BitAnd((S.R16 + S.R17), 0xFFFFFFFF)
        -- 0x0001a07c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x0001a080 SUB
        S.R16 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x0001a084 SW
        S.mem[(S.R10 + (224))] = S.R14
        -- 0x0001a088 SW
        S.mem[(S.R10 + (228))] = S.R15
        -- 0x0001a08c SW
        S.mem[(S.R10 + (220))] = S.R16
        -- 0x0001a090 SW
        S.mem[(S.R10 + (316))] = S.R0
        -- 0x0001a094 SB
        do local a = S.R10 + (232)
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
        -- 0x0001a098 SW
        S.mem[(S.R10 + (320))] = S.R17
        -- 0x0001a09c BEQ
        if S.R13 == S.R28 then S.pc = 0x1a0e8 else S.pc = 0x1a0a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a054] = 19

EsoDoom.AotBlocks[0x1a088] = function(S)
        -- 0x0001a088 SW
        S.mem[(S.R10 + (228))] = S.R15
        -- 0x0001a08c SW
        S.mem[(S.R10 + (220))] = S.R16
        -- 0x0001a090 SW
        S.mem[(S.R10 + (316))] = S.R0
        -- 0x0001a094 SB
        do local a = S.R10 + (232)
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
        -- 0x0001a098 SW
        S.mem[(S.R10 + (320))] = S.R17
        -- 0x0001a09c BEQ
        if S.R13 == S.R28 then S.pc = 0x1a0e8 else S.pc = 0x1a0a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a088] = 6

EsoDoom.AotBlocks[0x1a0a0] = function(S)
        -- 0x0001a0a0 LW
        S.R16 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a0a4 LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a0a8 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a0ac SW
        S.mem[(S.R10 + (336))] = S.R15
        -- 0x0001a0b0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0001a0b4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x0001a0b8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0001a0bc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0001a0c0 ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0001a0c4 SW
        S.mem[(S.R10 + (332))] = S.R14
        -- 0x0001a0c8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0001a0cc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001a0d0 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0001a0d4 SW
        S.mem[(S.R10 + (324))] = S.R11
        -- 0x0001a0d8 SW
        S.mem[(S.R10 + (424))] = S.R0
        -- 0x0001a0dc SB
        do local a = S.R10 + (340)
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
        -- 0x0001a0e0 SW
        S.mem[(S.R10 + (428))] = S.R17
        -- 0x0001a0e4 SW
        S.mem[(S.R10 + (328))] = S.R12
        -- 0x0001a0e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0a0] = 19

EsoDoom.AotBlocks[0x1a0e8] = function(S)
        -- 0x0001a0e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0e8] = 1

EsoDoom.AotBlocks[0x1a0ec] = function(S)
        -- 0x0001a0ec LW
        S.R17 = S.mem[(S.R10 + (436))] or 0
        -- 0x0001a0f0 LW
        S.R14 = S.mem[(S.R10 + (432))] or 0
        -- 0x0001a0f4 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0001a0f8 BNE
        if S.R17 ~= S.R14 then S.pc = 0x1a100 else S.pc = 0x1a0fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0ec] = 4

EsoDoom.AotBlocks[0x1a0fc] = function(S)
        -- 0x0001a0fc ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a100 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a104 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a108 SW
        S.mem[(S.R10 + (436))] = S.R17
        -- 0x0001a10c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a110 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a114 SW
        S.mem[(S.R15 + (100))] = S.R0
        -- 0x0001a118 SB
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
        -- 0x0001a11c SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x0001a120 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a14c else S.pc = 0x1a124 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0fc] = 10

EsoDoom.AotBlocks[0x1a100] = function(S)
        -- 0x0001a100 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a104 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a108 SW
        S.mem[(S.R10 + (436))] = S.R17
        -- 0x0001a10c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a110 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a114 SW
        S.mem[(S.R15 + (100))] = S.R0
        -- 0x0001a118 SB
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
        -- 0x0001a11c SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x0001a120 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a14c else S.pc = 0x1a124 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a100] = 9

EsoDoom.AotBlocks[0x1a124] = function(S)
        -- 0x0001a124 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a128 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a12c BEQ
        if S.R14 == S.R13 then S.pc = 0x1a14c else S.pc = 0x1a130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a124] = 3

EsoDoom.AotBlocks[0x1a130] = function(S)
        -- 0x0001a130 SW
        S.mem[(S.R10 + (212))] = S.R15
        -- 0x0001a134 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001a138 BEQ
        if S.R14 == S.R13 then S.pc = 0x1a14c else S.pc = 0x1a13c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a130] = 3

EsoDoom.AotBlocks[0x1a13c] = function(S)
        -- 0x0001a13c SW
        S.mem[(S.R10 + (320))] = S.R15
        -- 0x0001a140 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a144 BEQ
        if S.R14 == S.R13 then S.pc = 0x1a14c else S.pc = 0x1a148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a13c] = 3

EsoDoom.AotBlocks[0x1a140] = function(S)
        -- 0x0001a140 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a144 BEQ
        if S.R14 == S.R13 then S.pc = 0x1a14c else S.pc = 0x1a148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a140] = 2

EsoDoom.AotBlocks[0x1a148] = function(S)
        -- 0x0001a148 SW
        S.mem[(S.R10 + (428))] = S.R15
        -- 0x0001a14c BEQ
        if S.R11 == S.R0 then S.pc = 0x1a1b4 else S.pc = 0x1a150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a148] = 2

EsoDoom.AotBlocks[0x1a14c] = function(S)
        -- 0x0001a14c BEQ
        if S.R11 == S.R0 then S.pc = 0x1a1b4 else S.pc = 0x1a150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a14c] = 1

EsoDoom.AotBlocks[0x1a150] = function(S)
        -- 0x0001a150 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a154 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a1b4 else S.pc = 0x1a158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a150] = 2

EsoDoom.AotBlocks[0x1a158] = function(S)
        -- 0x0001a158 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a15c MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a160 ADDI
        S.R30 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001a164 ADDI
        S.R29 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a168 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a16c JAL
        S.pc = 0x1a188
        return
end
EsoDoom.AotBlockInsnCounts[0x1a158] = 6

EsoDoom.AotBlocks[0x1a170] = function(S)
        -- 0x0001a170 SW
        S.mem[(S.R15 + (100))] = S.R16
        -- 0x0001a174 SB
        do local a = S.R28 + (16)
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
        -- 0x0001a178 SB
        do local a = S.R6 + (16)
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
        -- 0x0001a17c SW
        S.mem[(S.R15 + (104))] = S.R29
        -- 0x0001a180 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a184 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a1b4 else S.pc = 0x1a188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a170] = 6

EsoDoom.AotBlocks[0x1a188] = function(S)
        -- 0x0001a188 LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x0001a18c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001a190 ADDI
        S.R16 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001a194 ADD
        S.R28 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a198 ADD
        S.R6 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0001a19c BNE
        if S.R14 ~= S.R30 then S.pc = 0x1a170 else S.pc = 0x1a1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a188] = 6

EsoDoom.AotBlocks[0x1a1a0] = function(S)
        -- 0x0001a1a0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a1a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a21c else S.pc = 0x1a1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1a0] = 2

EsoDoom.AotBlocks[0x1a1a8] = function(S)
        -- 0x0001a1a8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a1ac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001a1b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a1a8 else S.pc = 0x1a1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1a8] = 3

EsoDoom.AotBlocks[0x1a1b4] = function(S)
        -- 0x0001a1b4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a1b8 BEQ
        if S.R14 == S.R0 then S.pc = 0x1a228 else S.pc = 0x1a1bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1b4] = 2

EsoDoom.AotBlocks[0x1a1bc] = function(S)
        -- 0x0001a1bc ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a1c0 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a1c4 ADDI
        S.R28 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001a1c8 ADDI
        S.R6 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a1cc ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0001a1d0 JAL
        S.pc = 0x1a1ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1bc] = 6

EsoDoom.AotBlocks[0x1a1d4] = function(S)
        -- 0x0001a1d4 SW
        S.mem[(S.R10 + (100))] = S.R13
        -- 0x0001a1d8 SB
        do local a = S.R16 + (16)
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
        -- 0x0001a1dc SB
        do local a = S.R11 + (16)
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
        -- 0x0001a1e0 SW
        S.mem[(S.R10 + (104))] = S.R6
        -- 0x0001a1e4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a1e8 BEQ
        if S.R14 == S.R0 then S.pc = 0x1a22c else S.pc = 0x1a1ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1d4] = 6

EsoDoom.AotBlocks[0x1a1ec] = function(S)
        -- 0x0001a1ec LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x0001a1f0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001a1f4 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001a1f8 ADD
        S.R16 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a1fc ADD
        S.R11 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0001a200 BNE
        if S.R15 ~= S.R28 then S.pc = 0x1a1d4 else S.pc = 0x1a204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1ec] = 6

EsoDoom.AotBlocks[0x1a1f8] = function(S)
        -- 0x0001a1f8 ADD
        S.R16 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a1fc ADD
        S.R11 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0001a200 BNE
        if S.R15 ~= S.R28 then S.pc = 0x1a1d4 else S.pc = 0x1a204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1f8] = 3

EsoDoom.AotBlocks[0x1a204] = function(S)
        -- 0x0001a204 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a208 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a230 else S.pc = 0x1a20c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a204] = 2

EsoDoom.AotBlocks[0x1a20c] = function(S)
        -- 0x0001a20c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a210 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001a214 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a20c else S.pc = 0x1a218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a20c] = 3

EsoDoom.AotBlocks[0x1a218] = function(S)
        -- 0x0001a218 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a218] = 1

EsoDoom.AotBlocks[0x1a21c] = function(S)
        -- 0x0001a21c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a220 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001a224 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a204 else S.pc = 0x1a228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a21c] = 3

EsoDoom.AotBlocks[0x1a228] = function(S)
        -- 0x0001a228 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a228] = 1

EsoDoom.AotBlocks[0x1a22c] = function(S)
        -- 0x0001a22c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a22c] = 1

EsoDoom.AotBlocks[0x1a230] = function(S)
        -- 0x0001a230 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a230] = 1

EsoDoom.AotBlocks[0x1a234] = function(S)
        -- 0x0001a234 LW
        S.R15 = S.mem[(S.R10 + (440))] or 0
        -- 0x0001a238 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001a23c BEQ
        if S.R15 == S.R0 then S.pc = 0x1a2ac else S.pc = 0x1a240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a234] = 3

EsoDoom.AotBlocks[0x1a240] = function(S)
        -- 0x0001a240 LW
        S.R15 = S.mem[(S.R10 + (432))] or 0
        -- 0x0001a244 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a2ac else S.pc = 0x1a248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a240] = 2

EsoDoom.AotBlocks[0x1a248] = function(S)
        -- 0x0001a248 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001a24c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001a250 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001a254 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001a258 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001a25c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001a260 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a264 ADDI
        S.R18 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a268 LW
        S.R10 = S.mem[(S.R9 + (436))] or 0
        -- 0x0001a26c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a270 SUB
        S.R10 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x0001a274 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a27c else S.pc = 0x1a278 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a248] = 12

EsoDoom.AotBlocks[0x1a268] = function(S)
        -- 0x0001a268 LW
        S.R10 = S.mem[(S.R9 + (436))] or 0
        -- 0x0001a26c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a270 SUB
        S.R10 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x0001a274 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a27c else S.pc = 0x1a278 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a268] = 4

EsoDoom.AotBlocks[0x1a278] = function(S)
        -- 0x0001a278 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a27c MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a280 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a284 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0001a288 JAL
        S.R1 = 0x1a28c
        S.pc = 0x19d0c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a278] = 5

EsoDoom.AotBlocks[0x1a27c] = function(S)
        -- 0x0001a27c MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a280 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a284 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0001a288 JAL
        S.R1 = 0x1a28c
        S.pc = 0x19d0c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a27c] = 4

EsoDoom.AotBlocks[0x1a28c] = function(S)
        -- 0x0001a28c LW
        S.R15 = S.mem[(S.R9 + (432))] or 0
        -- 0x0001a290 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a268 else S.pc = 0x1a294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a28c] = 2

EsoDoom.AotBlocks[0x1a294] = function(S)
        -- 0x0001a294 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a298 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001a29c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001a2a0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001a2a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001a2a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a294] = 6

EsoDoom.AotBlocks[0x1a2ac] = function(S)
        -- 0x0001a2ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2ac] = 1

EsoDoom.AotBlocks[0x1a2b0] = function(S)
        -- 0x0001a2b0 LW
        S.R14 = S.mem[(S.R10 + (432))] or 0
        -- 0x0001a2b4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001a2b8 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001a2bc SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001a2c0 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001a2c4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a5c8 else S.pc = 0x1a2c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2b0] = 6

EsoDoom.AotBlocks[0x1a2c8] = function(S)
        -- 0x0001a2c8 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a2cc SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001a2d0 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001a2d4 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0001a2d8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001a2dc SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001a2e0 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0001a2e4 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0001a2e8 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001a2ec SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001a2f0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001a2f4 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0001a2f8 ADDI
        S.R26 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0001a2fc ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a300 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a3e8 else S.pc = 0x1a304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2c8] = 15

EsoDoom.AotBlocks[0x1a304] = function(S)
        -- 0x0001a304 LW
        S.R13 = S.mem[(S.R27 + (440))] or 0
        -- 0x0001a308 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a30c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a3e8 else S.pc = 0x1a310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a304] = 3

EsoDoom.AotBlocks[0x1a310] = function(S)
        -- 0x0001a310 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a314 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a318 LW
        S.R14 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001a31c BNE
        if S.R14 ~= S.R0 then S.pc = 0x1a5b0 else S.pc = 0x1a320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a310] = 4

EsoDoom.AotBlocks[0x1a320] = function(S)
        -- 0x0001a320 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a324 BEQ
        if S.R14 == S.R0 then S.pc = 0x1a5e4 else S.pc = 0x1a328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a320] = 2

EsoDoom.AotBlocks[0x1a328] = function(S)
        -- 0x0001a328 LW
        S.R14 = S.mem[(S.R26 + (4))] or 0
        -- 0x0001a32c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a330 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a334 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a338 SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x0001a33c OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R14), 0xFFFFFFFF)
        -- 0x0001a340 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0001a344 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0001a348 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001a34c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a4c0 else S.pc = 0x1a350 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a328] = 10

EsoDoom.AotBlocks[0x1a350] = function(S)
        -- 0x0001a350 LW
        S.R8 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001a354 SLLI
        S.R25 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001a358 ADD
        S.R25 = BitAnd((S.R25 + S.R8), 0xFFFFFFFF)
        -- 0x0001a35c SLLI
        S.R25 = BitAnd((S.R25 * 64), 0xFFFFFFFF)
        -- 0x0001a360 JAL
        S.pc = 0x1a37c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a350] = 5

EsoDoom.AotBlocks[0x1a364] = function(S)
        -- 0x0001a364 JAL
        S.R1 = 0x1a368
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1a364] = 1

EsoDoom.AotBlocks[0x1a368] = function(S)
        -- 0x0001a368 LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001a36c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a370 ADDI
        S.R25 = BitAnd((S.R25 + (320)), 0xFFFFFFFF)
        -- 0x0001a374 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001a378 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a3c8 else S.pc = 0x1a37c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a368] = 5

EsoDoom.AotBlocks[0x1a37c] = function(S)
        -- 0x0001a37c LW
        S.R15 = S.mem[(S.R3 + (100))] or 0
        -- 0x0001a380 ADDI
        S.R11 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001a384 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001a388 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a364 else S.pc = 0x1a38c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a37c] = 4

EsoDoom.AotBlocks[0x1a38c] = function(S)
        -- 0x0001a38c LW
        S.R14 = S.mem[(S.R3 + (108))] or 0
        -- 0x0001a390 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a394 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a364 else S.pc = 0x1a398 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a38c] = 3

EsoDoom.AotBlocks[0x1a398] = function(S)
        -- 0x0001a398 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a39c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a3a0 JAL
        S.R1 = 0x1a3a4
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1a398] = 3

EsoDoom.AotBlocks[0x1a3a4] = function(S)
        -- 0x0001a3a4 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a3a8 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0001a3ac ADD
        S.R10 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x0001a3b0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a3b4 JAL
        S.R1 = 0x1a3b8
        S.pc = 0x3bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3a4] = 5

EsoDoom.AotBlocks[0x1a3b8] = function(S)
        -- 0x0001a3b8 LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001a3bc ADDI
        S.R25 = BitAnd((S.R25 + (320)), 0xFFFFFFFF)
        -- 0x0001a3c0 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001a3c4 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a37c else S.pc = 0x1a3c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3b8] = 4

EsoDoom.AotBlocks[0x1a3c8] = function(S)
        -- 0x0001a3c8 LW
        S.R15 = S.mem[(S.R26 + (100))] or 0
        -- 0x0001a3cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a4c0 else S.pc = 0x1a3d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3c8] = 2

EsoDoom.AotBlocks[0x1a3cc] = function(S)
        -- 0x0001a3cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a4c0 else S.pc = 0x1a3d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3cc] = 1

EsoDoom.AotBlocks[0x1a3d0] = function(S)
        -- 0x0001a3d0 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a3d4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a3d8 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a568 else S.pc = 0x1a3dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3d0] = 3

EsoDoom.AotBlocks[0x1a3d4] = function(S)
        -- 0x0001a3d4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a3d8 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a568 else S.pc = 0x1a3dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3d4] = 2

EsoDoom.AotBlocks[0x1a3dc] = function(S)
        -- 0x0001a3dc ADDI
        S.R26 = BitAnd((S.R26 + (108)), 0xFFFFFFFF)
        -- 0x0001a3e0 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a3e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a304 else S.pc = 0x1a3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3dc] = 3

EsoDoom.AotBlocks[0x1a3e0] = function(S)
        -- 0x0001a3e0 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a3e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a304 else S.pc = 0x1a3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3e0] = 2

EsoDoom.AotBlocks[0x1a3e8] = function(S)
        -- 0x0001a3e8 LW
        S.R13 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001a3ec LW
        S.R15 = S.mem[(S.R26 + (100))] or 0
        -- 0x0001a3f0 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a4a8 else S.pc = 0x1a3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3e8] = 3

EsoDoom.AotBlocks[0x1a3f4] = function(S)
        -- 0x0001a3f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a404 else S.pc = 0x1a3f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3f4] = 1

EsoDoom.AotBlocks[0x1a3f8] = function(S)
        -- 0x0001a3f8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a3fc SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a400 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a404 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a408 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a568 else S.pc = 0x1a40c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3f8] = 5

EsoDoom.AotBlocks[0x1a404] = function(S)
        -- 0x0001a404 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a408 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a568 else S.pc = 0x1a40c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a404] = 2

EsoDoom.AotBlocks[0x1a40c] = function(S)
        -- 0x0001a40c LW
        S.R13 = S.mem[(S.R27 + (440))] or 0
        -- 0x0001a410 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a414 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a4d0 else S.pc = 0x1a418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a40c] = 3

EsoDoom.AotBlocks[0x1a410] = function(S)
        -- 0x0001a410 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a414 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a4d0 else S.pc = 0x1a418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a410] = 2

EsoDoom.AotBlocks[0x1a418] = function(S)
        -- 0x0001a418 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a41c BEQ
        if S.R15 == S.R0 then S.pc = 0x1a600 else S.pc = 0x1a420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a418] = 2

EsoDoom.AotBlocks[0x1a420] = function(S)
        -- 0x0001a420 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a424 MUL
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a428 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a42c LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a430 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a66c else S.pc = 0x1a434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a420] = 5

EsoDoom.AotBlocks[0x1a434] = function(S)
        -- 0x0001a434 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a438 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a43c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a434] = 2

EsoDoom.AotBlocks[0x1a43c] = function(S)
        -- 0x0001a43c LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a440 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a620 else S.pc = 0x1a444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a43c] = 2

EsoDoom.AotBlocks[0x1a444] = function(S)
        -- 0x0001a444 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a448 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a44c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a450 ADDI
        S.R12 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a454 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a458 SW
        S.mem[(S.R15 + (104))] = S.R11
        -- 0x0001a45c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a444] = 7

EsoDoom.AotBlocks[0x1a460] = function(S)
        -- 0x0001a460 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a464 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a640 else S.pc = 0x1a468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a460] = 2

EsoDoom.AotBlocks[0x1a468] = function(S)
        -- 0x0001a468 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a46c MUL
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a470 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a474 ADD
        S.R18 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x0001a478 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a47c SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a480 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a468] = 7

EsoDoom.AotBlocks[0x1a484] = function(S)
        -- 0x0001a484 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a488 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a53c else S.pc = 0x1a48c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a484] = 2

EsoDoom.AotBlocks[0x1a48c] = function(S)
        -- 0x0001a48c ADDI
        S.R14 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a490 MUL
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a494 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a498 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001a49c ADD
        S.R14 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x0001a4a0 SW
        S.mem[(S.R14 + (104))] = S.R12
        -- 0x0001a4a4 JAL
        S.pc = 0x1a550
        return
end
EsoDoom.AotBlockInsnCounts[0x1a48c] = 7

EsoDoom.AotBlocks[0x1a4a8] = function(S)
        -- 0x0001a4a8 LW
        S.R13 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a4ac BEQ
        if S.R13 == S.R0 then S.pc = 0x1a3cc else S.pc = 0x1a4b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4a8] = 2

EsoDoom.AotBlocks[0x1a4b0] = function(S)
        -- 0x0001a4b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a328 else S.pc = 0x1a4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4b0] = 1

EsoDoom.AotBlocks[0x1a4b4] = function(S)
        -- 0x0001a4b4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4b8 BLT
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a3dc else S.pc = 0x1a4bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4b4] = 2

EsoDoom.AotBlocks[0x1a4bc] = function(S)
        -- 0x0001a4bc JAL
        S.pc = 0x1a568
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4bc] = 1

EsoDoom.AotBlocks[0x1a4c0] = function(S)
        -- 0x0001a4c0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a4c4 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a4c8 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a4cc JAL
        S.pc = 0x1a3d4
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4c0] = 4

EsoDoom.AotBlocks[0x1a4d0] = function(S)
        -- 0x0001a4d0 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a4d4 MUL
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a4d8 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a4dc LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a4e0 BEQ
        if S.R12 == S.R0 then S.pc = 0x1a4ec else S.pc = 0x1a4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4d0] = 5

EsoDoom.AotBlocks[0x1a4e4] = function(S)
        -- 0x0001a4e4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a4e8 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a4ec ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4f0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a4f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4e4] = 4

EsoDoom.AotBlocks[0x1a4ec] = function(S)
        -- 0x0001a4ec ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4f0 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a4f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4ec] = 2

EsoDoom.AotBlocks[0x1a4f4] = function(S)
        -- 0x0001a4f4 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a4f8 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a4fc ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a500 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a504 BEQ
        if S.R12 == S.R0 then S.pc = 0x1a510 else S.pc = 0x1a508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4f4] = 5

EsoDoom.AotBlocks[0x1a508] = function(S)
        -- 0x0001a508 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a50c SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a510 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a514 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a508] = 4

EsoDoom.AotBlocks[0x1a510] = function(S)
        -- 0x0001a510 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a514 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a510] = 2

EsoDoom.AotBlocks[0x1a518] = function(S)
        -- 0x0001a518 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a51c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a520 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a524 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a528 BEQ
        if S.R12 == S.R0 then S.pc = 0x1a534 else S.pc = 0x1a52c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a518] = 5

EsoDoom.AotBlocks[0x1a52c] = function(S)
        -- 0x0001a52c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a530 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a534 ADDI
        S.R18 = BitAnd((S.R18 + (3)), 0xFFFFFFFF)
        -- 0x0001a538 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a53c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a52c] = 4

EsoDoom.AotBlocks[0x1a534] = function(S)
        -- 0x0001a534 ADDI
        S.R18 = BitAnd((S.R18 + (3)), 0xFFFFFFFF)
        -- 0x0001a538 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a56c else S.pc = 0x1a53c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a534] = 2

EsoDoom.AotBlocks[0x1a53c] = function(S)
        -- 0x0001a53c ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a540 MUL
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a544 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a548 LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a54c BEQ
        if S.R15 == S.R0 then S.pc = 0x1a56c else S.pc = 0x1a550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a53c] = 5

EsoDoom.AotBlocks[0x1a550] = function(S)
        -- 0x0001a550 ADDI
        S.R14 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a554 MUL
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a558 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a55c ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x0001a560 SW
        S.mem[(S.R18 + (104))] = S.R15
        -- 0x0001a564 JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a550] = 6

EsoDoom.AotBlocks[0x1a568] = function(S)
        -- 0x0001a568 LW
        S.R13 = S.mem[(S.R27 + (440))] or 0
        -- 0x0001a56c LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a570 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001a574 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001a578 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001a57c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001a580 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001a584 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001a588 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001a58c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001a590 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a594 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a598 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001a59c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a5a0 SW
        S.mem[(S.R27 + (444))] = S.R15
        -- 0x0001a5a4 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a5a8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001a5ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a568] = 18

EsoDoom.AotBlocks[0x1a56c] = function(S)
        -- 0x0001a56c LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a570 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001a574 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001a578 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001a57c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0001a580 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001a584 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001a588 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001a58c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001a590 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a594 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a598 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001a59c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a5a0 SW
        S.mem[(S.R27 + (444))] = S.R15
        -- 0x0001a5a4 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a5a8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001a5ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a56c] = 17

EsoDoom.AotBlocks[0x1a5b0] = function(S)
        -- 0x0001a5b0 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a5b4 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a5b8 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a5bc ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a5c0 BLT
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a410 else S.pc = 0x1a5c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5b0] = 5

EsoDoom.AotBlocks[0x1a5c4] = function(S)
        -- 0x0001a5c4 JAL
        S.pc = 0x1a56c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5c4] = 1

EsoDoom.AotBlocks[0x1a5c8] = function(S)
        -- 0x0001a5c8 LW
        S.R13 = S.mem[(S.R10 + (440))] or 0
        -- 0x0001a5cc LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0001a5d0 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a5d4 SW
        S.mem[(S.R27 + (444))] = S.R15
        -- 0x0001a5d8 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a5dc ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0001a5e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5c8] = 7

