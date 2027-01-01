-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x30e3c] = function(S)
        -- 0x00030e3c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030e40 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030e44 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030e48 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030e4c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R19), 0xFFFFFFFF)
        -- 0x00030e50 SH
        do local a = S.R21 + (-10)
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
        -- 0x00030e54 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030e58 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030e5c JAL
        S.R1 = 0x30e60
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30e3c] = 9

EsoDoom.AotBlocks[0x30e60] = function(S)
        -- 0x00030e60 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030e64 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030e68 BEQ
        if S.R10 == S.R0 then S.pc = 0x31198 else S.pc = 0x30e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x30e60] = 3

EsoDoom.AotBlocks[0x30e6c] = function(S)
        -- 0x00030e6c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030e70 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030e74 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030e78 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030e7c LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030e80 JAL
        S.R1 = 0x30e84
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30e6c] = 6

EsoDoom.AotBlocks[0x30e84] = function(S)
        -- 0x00030e84 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030e88 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030e8c BEQ
        if S.R10 == S.R0 then S.pc = 0x31178 else S.pc = 0x30e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30e84] = 3

EsoDoom.AotBlocks[0x30e90] = function(S)
        -- 0x00030e90 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030e94 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030e98 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030e9c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030ea0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R19), 0xFFFFFFFF)
        -- 0x00030ea4 SH
        do local a = S.R21 + (-8)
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
        -- 0x00030ea8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030eac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030eb0 JAL
        S.R1 = 0x30eb4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30e90] = 9

EsoDoom.AotBlocks[0x30eb4] = function(S)
        -- 0x00030eb4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030eb8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ebc BEQ
        if S.R10 == S.R0 then S.pc = 0x31158 else S.pc = 0x30ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30eb4] = 3

EsoDoom.AotBlocks[0x30ec0] = function(S)
        -- 0x00030ec0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030ec4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030ec8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030ecc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030ed0 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030ed4 JAL
        S.R1 = 0x30ed8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30ec0] = 6

EsoDoom.AotBlocks[0x30ed8] = function(S)
        -- 0x00030ed8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030edc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030ee0 BEQ
        if S.R10 == S.R0 then S.pc = 0x31138 else S.pc = 0x30ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30ed8] = 3

EsoDoom.AotBlocks[0x30ee4] = function(S)
        -- 0x00030ee4 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00030ee8 ADDI
        S.R20 = BitAnd((S.R21 + (-4)), 0xFFFFFFFF)
        -- 0x00030eec ADDI
        S.R25 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00030ef0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00030ef4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R19), 0xFFFFFFFF)
        -- 0x00030ef8 SH
        do local a = S.R21 + (-6)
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
        -- 0x00030efc LH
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
        -- 0x00030f00 BEQ
        if S.R14 == S.R25 then S.pc = 0x30de0 else S.pc = 0x30f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30ee4] = 8

EsoDoom.AotBlocks[0x30efc] = function(S)
        -- 0x00030efc LH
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
        -- 0x00030f00 BEQ
        if S.R14 == S.R25 then S.pc = 0x30de0 else S.pc = 0x30f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30efc] = 2

EsoDoom.AotBlocks[0x30f04] = function(S)
        -- 0x00030f04 LW
        S.R19 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00030f08 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00030f0c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00030f10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00030f14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030f18 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00030f1c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00030f20 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00030f24 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00030f28 JAL
        S.R1 = 0x30f2c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x30f04] = 10

EsoDoom.AotBlocks[0x30f2c] = function(S)
        -- 0x00030f2c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00030f30 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00030f34 BNE
        if S.R10 ~= S.R0 then S.pc = 0x30c54 else S.pc = 0x30f38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x30f2c] = 3

EsoDoom.AotBlocks[0x30f38] = function(S)
        -- 0x00030f38 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030f3c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030f40 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030f44 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030f48 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030f4c JAL
        S.R1 = 0x30f50
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30f38] = 6

EsoDoom.AotBlocks[0x30f50] = function(S)
        -- 0x00030f50 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030f54 JAL
        S.pc = 0x30c54
        return
end
EsoDoom.AotBlockInsnCounts[0x30f50] = 2

EsoDoom.AotBlocks[0x30f58] = function(S)
        -- 0x00030f58 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030f5c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030f60 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030f64 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030f68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030f6c JAL
        S.R1 = 0x30f70
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30f58] = 6

EsoDoom.AotBlocks[0x30f70] = function(S)
        -- 0x00030f70 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030f74 JAL
        S.pc = 0x30dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x30f70] = 2

EsoDoom.AotBlocks[0x30f78] = function(S)
        -- 0x00030f78 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030f7c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030f80 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030f84 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030f88 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030f8c JAL
        S.R1 = 0x30f90
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30f78] = 6

EsoDoom.AotBlocks[0x30f90] = function(S)
        -- 0x00030f90 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030f94 JAL
        S.pc = 0x30dac
        return
end
EsoDoom.AotBlockInsnCounts[0x30f90] = 2

EsoDoom.AotBlocks[0x30f98] = function(S)
        -- 0x00030f98 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030f9c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030fa0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030fa4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030fa8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030fac JAL
        S.R1 = 0x30fb0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30f98] = 6

EsoDoom.AotBlocks[0x30fb0] = function(S)
        -- 0x00030fb0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030fb4 JAL
        S.pc = 0x30d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x30fb0] = 2

EsoDoom.AotBlocks[0x30fb8] = function(S)
        -- 0x00030fb8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030fbc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030fc0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030fc4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030fc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030fcc JAL
        S.R1 = 0x30fd0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30fb8] = 6

EsoDoom.AotBlocks[0x30fd0] = function(S)
        -- 0x00030fd0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030fd4 JAL
        S.pc = 0x30d58
        return
end
EsoDoom.AotBlockInsnCounts[0x30fd0] = 2

EsoDoom.AotBlocks[0x30fd8] = function(S)
        -- 0x00030fd8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030fdc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00030fe0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00030fe4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00030fe8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00030fec JAL
        S.R1 = 0x30ff0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30fd8] = 6

EsoDoom.AotBlocks[0x30ff0] = function(S)
        -- 0x00030ff0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00030ff4 JAL
        S.pc = 0x30d28
        return
end
EsoDoom.AotBlockInsnCounts[0x30ff0] = 2

EsoDoom.AotBlocks[0x30ff8] = function(S)
        -- 0x00030ff8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00030ffc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031000 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031004 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031008 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003100c JAL
        S.R1 = 0x31010
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x30ff8] = 6

EsoDoom.AotBlocks[0x31010] = function(S)
        -- 0x00031010 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031014 JAL
        S.pc = 0x30d04
        return
end
EsoDoom.AotBlockInsnCounts[0x31010] = 2

EsoDoom.AotBlocks[0x31018] = function(S)
        -- 0x00031018 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003101c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031020 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031024 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031028 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003102c JAL
        S.R1 = 0x31030
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31018] = 6

EsoDoom.AotBlocks[0x31030] = function(S)
        -- 0x00031030 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031034 JAL
        S.pc = 0x30cd0
        return
end
EsoDoom.AotBlockInsnCounts[0x31030] = 2

EsoDoom.AotBlocks[0x31038] = function(S)
        -- 0x00031038 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003103c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031040 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031044 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031048 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003104c JAL
        S.R1 = 0x31050
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31038] = 6

EsoDoom.AotBlocks[0x31050] = function(S)
        -- 0x00031050 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031054 JAL
        S.pc = 0x30c78
        return
end
EsoDoom.AotBlockInsnCounts[0x31050] = 2

EsoDoom.AotBlocks[0x31058] = function(S)
        -- 0x00031058 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003105c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031060 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031064 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031068 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003106c JAL
        S.R1 = 0x31070
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31058] = 6

EsoDoom.AotBlocks[0x31070] = function(S)
        -- 0x00031070 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031074 JAL
        S.pc = 0x30cac
        return
end
EsoDoom.AotBlockInsnCounts[0x31070] = 2

EsoDoom.AotBlocks[0x31078] = function(S)
        -- 0x00031078 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003107c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031080 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031084 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031088 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003108c JAL
        S.R1 = 0x31090
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31078] = 6

EsoDoom.AotBlocks[0x31090] = function(S)
        -- 0x00031090 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031094 JAL
        S.pc = 0x30b90
        return
end
EsoDoom.AotBlockInsnCounts[0x31090] = 2

EsoDoom.AotBlocks[0x31098] = function(S)
        -- 0x00031098 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003109c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000310a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000310a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000310a8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000310ac JAL
        S.R1 = 0x310b0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31098] = 6

EsoDoom.AotBlocks[0x310b0] = function(S)
        -- 0x000310b0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000310b4 JAL
        S.pc = 0x30b60
        return
end
EsoDoom.AotBlockInsnCounts[0x310b0] = 2

EsoDoom.AotBlocks[0x310b8] = function(S)
        -- 0x000310b8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000310bc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000310c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000310c4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000310c8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000310cc JAL
        S.R1 = 0x310d0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x310b8] = 6

EsoDoom.AotBlocks[0x310d0] = function(S)
        -- 0x000310d0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000310d4 JAL
        S.pc = 0x30b3c
        return
end
EsoDoom.AotBlockInsnCounts[0x310d0] = 2

EsoDoom.AotBlocks[0x310d8] = function(S)
        -- 0x000310d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000310dc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000310e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000310e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000310e8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000310ec JAL
        S.R1 = 0x310f0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x310d8] = 6

EsoDoom.AotBlocks[0x310f0] = function(S)
        -- 0x000310f0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000310f4 JAL
        S.pc = 0x30b0c
        return
end
EsoDoom.AotBlockInsnCounts[0x310f0] = 2

EsoDoom.AotBlocks[0x310f8] = function(S)
        -- 0x000310f8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000310fc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031100 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031104 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031108 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003110c JAL
        S.R1 = 0x31110
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x310f8] = 6

EsoDoom.AotBlocks[0x31110] = function(S)
        -- 0x00031110 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031114 JAL
        S.pc = 0x30ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x31110] = 2

EsoDoom.AotBlocks[0x31118] = function(S)
        -- 0x00031118 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003111c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031120 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031124 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031128 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003112c JAL
        S.R1 = 0x31130
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31118] = 6

EsoDoom.AotBlocks[0x31120] = function(S)
        -- 0x00031120 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031124 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031128 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003112c JAL
        S.R1 = 0x31130
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31120] = 4

EsoDoom.AotBlocks[0x31130] = function(S)
        -- 0x00031130 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031134 JAL
        S.pc = 0x30ab8
        return
end
EsoDoom.AotBlockInsnCounts[0x31130] = 2

EsoDoom.AotBlocks[0x31138] = function(S)
        -- 0x00031138 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003113c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031140 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031144 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031148 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003114c JAL
        S.R1 = 0x31150
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31138] = 6

EsoDoom.AotBlocks[0x31150] = function(S)
        -- 0x00031150 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031154 JAL
        S.pc = 0x30ee4
        return
end
EsoDoom.AotBlockInsnCounts[0x31150] = 2

EsoDoom.AotBlocks[0x31158] = function(S)
        -- 0x00031158 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003115c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031160 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031164 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031168 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003116c JAL
        S.R1 = 0x31170
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31158] = 6

EsoDoom.AotBlocks[0x31170] = function(S)
        -- 0x00031170 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031174 JAL
        S.pc = 0x30ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x31170] = 2

EsoDoom.AotBlocks[0x31178] = function(S)
        -- 0x00031178 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003117c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00031180 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031184 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031188 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003118c JAL
        S.R1 = 0x31190
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31178] = 6

EsoDoom.AotBlocks[0x31190] = function(S)
        -- 0x00031190 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031194 JAL
        S.pc = 0x30e90
        return
end
EsoDoom.AotBlockInsnCounts[0x31190] = 2

EsoDoom.AotBlocks[0x31198] = function(S)
        -- 0x00031198 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003119c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000311a0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000311a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000311a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000311ac JAL
        S.R1 = 0x311b0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31198] = 6

EsoDoom.AotBlocks[0x311b0] = function(S)
        -- 0x000311b0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000311b4 JAL
        S.pc = 0x30e6c
        return
end
EsoDoom.AotBlockInsnCounts[0x311b0] = 2

EsoDoom.AotBlocks[0x311b8] = function(S)
        -- 0x000311b8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000311bc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000311c0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000311c4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000311c8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000311cc JAL
        S.R1 = 0x311d0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x311b8] = 6

EsoDoom.AotBlocks[0x311d0] = function(S)
        -- 0x000311d0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000311d4 JAL
        S.pc = 0x30e3c
        return
end
EsoDoom.AotBlockInsnCounts[0x311d0] = 2

EsoDoom.AotBlocks[0x311d8] = function(S)
        -- 0x000311d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000311dc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000311e0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000311e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000311e8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000311ec JAL
        S.R1 = 0x311f0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x311d8] = 6

EsoDoom.AotBlocks[0x311f0] = function(S)
        -- 0x000311f0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000311f4 JAL
        S.pc = 0x30e18
        return
end
EsoDoom.AotBlockInsnCounts[0x311f0] = 2

EsoDoom.AotBlocks[0x311f8] = function(S)
        -- 0x000311f8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000311fc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031200 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031204 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031208 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003120c JAL
        S.R1 = 0x31210
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x311f8] = 6

EsoDoom.AotBlocks[0x31210] = function(S)
        -- 0x00031210 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031214 JAL
        S.pc = 0x30990
        return
end
EsoDoom.AotBlockInsnCounts[0x31210] = 2

EsoDoom.AotBlocks[0x31218] = function(S)
        -- 0x00031218 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003121c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031220 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031224 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031228 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003122c JAL
        S.R1 = 0x31230
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31218] = 6

EsoDoom.AotBlocks[0x31230] = function(S)
        -- 0x00031230 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031234 JAL
        S.pc = 0x309e8
        return
end
EsoDoom.AotBlockInsnCounts[0x31230] = 2

EsoDoom.AotBlocks[0x31238] = function(S)
        -- 0x00031238 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003123c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031240 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031244 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031248 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003124c JAL
        S.R1 = 0x31250
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31238] = 6

EsoDoom.AotBlocks[0x31250] = function(S)
        -- 0x00031250 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031254 JAL
        S.pc = 0x309b4
        return
end
EsoDoom.AotBlockInsnCounts[0x31250] = 2

EsoDoom.AotBlocks[0x31258] = function(S)
        -- 0x00031258 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003125c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031260 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031264 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031268 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003126c JAL
        S.R1 = 0x31270
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31258] = 6

EsoDoom.AotBlocks[0x31268] = function(S)
        -- 0x00031268 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003126c JAL
        S.R1 = 0x31270
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31268] = 2

EsoDoom.AotBlocks[0x31270] = function(S)
        -- 0x00031270 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031274 JAL
        S.pc = 0x30a94
        return
end
EsoDoom.AotBlockInsnCounts[0x31270] = 2

EsoDoom.AotBlocks[0x31278] = function(S)
        -- 0x00031278 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003127c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031280 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031284 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031288 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003128c JAL
        S.R1 = 0x31290
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31278] = 6

EsoDoom.AotBlocks[0x31290] = function(S)
        -- 0x00031290 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00031294 JAL
        S.pc = 0x30a64
        return
end
EsoDoom.AotBlockInsnCounts[0x31290] = 2

EsoDoom.AotBlocks[0x31298] = function(S)
        -- 0x00031298 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003129c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000312a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000312a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000312a8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000312ac JAL
        S.R1 = 0x312b0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31298] = 6

EsoDoom.AotBlocks[0x312b0] = function(S)
        -- 0x000312b0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000312b4 JAL
        S.pc = 0x30a40
        return
end
EsoDoom.AotBlockInsnCounts[0x312b0] = 2

EsoDoom.AotBlocks[0x312b8] = function(S)
        -- 0x000312b8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000312bc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000312c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000312c4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000312c8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000312cc JAL
        S.R1 = 0x312d0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x312b8] = 6

EsoDoom.AotBlocks[0x312d0] = function(S)
        -- 0x000312d0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000312d4 JAL
        S.pc = 0x30a0c
        return
end
EsoDoom.AotBlockInsnCounts[0x312d0] = 2

EsoDoom.AotBlocks[0x312d8] = function(S)
        -- 0x000312d8 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x000312dc LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x000312e0 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x000312e4 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x000312e8 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x000312ec LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000312f0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x000312f4 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x000312f8 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x000312fc LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x00031300 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x00031304 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x00031308 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003130c ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00031310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x312d8] = 15

EsoDoom.AotBlocks[0x312e0] = function(S)
        -- 0x000312e0 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x000312e4 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x000312e8 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x000312ec LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000312f0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x000312f4 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x000312f8 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x000312fc LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x00031300 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x00031304 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x00031308 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003130c ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00031310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x312e0] = 13

EsoDoom.AotBlocks[0x31314] = function(S)
        -- 0x00031314 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00031318 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003131c LUI
        S.R18 = 0x49a000
        -- 0x00031320 ADDI
        S.R18 = BitAnd((S.R18 + (1528)), 0xFFFFFFFF)
        -- 0x00031324 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00031328 LW
        S.R8 = S.mem[(S.R18 + (4))] or 0
        -- 0x0003132c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00031330 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00031334 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00031338 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003133c BEQ
        if S.R8 == S.R18 then S.pc = 0x31a14 else S.pc = 0x31340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31314] = 11

EsoDoom.AotBlocks[0x31340] = function(S)
        -- 0x00031340 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00031344 LUI
        S.R21 = 0x2a000
        -- 0x00031348 ADDI
        S.R21 = BitAnd((S.R21 + (1948)), 0xFFFFFFFF)
        -- 0x0003134c ADDI
        S.R20 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031350 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031354 BEQ
        if S.R15 == S.R21 then S.pc = 0x313a8 else S.pc = 0x31358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31340] = 6

EsoDoom.AotBlocks[0x31350] = function(S)
        -- 0x00031350 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031354 BEQ
        if S.R15 == S.R21 then S.pc = 0x313a8 else S.pc = 0x31358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31350] = 2

EsoDoom.AotBlocks[0x31358] = function(S)
        -- 0x00031358 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003135c BNE
        if S.R8 ~= S.R18 then S.pc = 0x31350 else S.pc = 0x31360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31358] = 2

EsoDoom.AotBlocks[0x31360] = function(S)
        -- 0x00031360 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00031364 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031368 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003136c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031370 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031374 SB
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
        -- 0x00031378 JAL
        S.R1 = 0x3137c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31360] = 7

EsoDoom.AotBlocks[0x31364] = function(S)
        -- 0x00031364 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031368 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003136c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031370 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031374 SB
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
        -- 0x00031378 JAL
        S.R1 = 0x3137c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31364] = 6

EsoDoom.AotBlocks[0x3137c] = function(S)
        -- 0x0003137c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031380 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031384 BEQ
        if S.R10 == S.R0 then S.pc = 0x3181c else S.pc = 0x31388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3137c] = 3

EsoDoom.AotBlocks[0x31388] = function(S)
        -- 0x00031388 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003138c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00031390 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00031394 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00031398 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003139c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000313a0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000313a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31388] = 8

EsoDoom.AotBlocks[0x313a8] = function(S)
        -- 0x000313a8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000313ac SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000313b0 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000313b4 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000313b8 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000313bc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000313c0 SB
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
        -- 0x000313c4 JAL
        S.R1 = 0x313c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x313a8] = 8

EsoDoom.AotBlocks[0x313c8] = function(S)
        -- 0x000313c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000313cc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000313d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x319c8 else S.pc = 0x313d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x313c8] = 3

EsoDoom.AotBlocks[0x313d4] = function(S)
        -- 0x000313d4 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000313d8 JAL
        S.R1 = 0x313dc
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x313d4] = 2

EsoDoom.AotBlocks[0x313dc] = function(S)
        -- 0x000313dc SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000313e0 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x000313e4 BEQ
        if S.R22 == S.R0 then S.pc = 0x31464 else S.pc = 0x313e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x313dc] = 3

EsoDoom.AotBlocks[0x313e8] = function(S)
        -- 0x000313e8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000313ec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000313f0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000313f4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000313f8 SB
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
        -- 0x000313fc JAL
        S.R1 = 0x31400
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x313e8] = 6

EsoDoom.AotBlocks[0x31400] = function(S)
        -- 0x00031400 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031404 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031408 BEQ
        if S.R10 == S.R0 then S.pc = 0x317cc else S.pc = 0x3140c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31400] = 3

EsoDoom.AotBlocks[0x3140c] = function(S)
        -- 0x0003140c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031410 BEQ
        if S.R22 == S.R11 then S.pc = 0x31464 else S.pc = 0x31414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3140c] = 2

EsoDoom.AotBlocks[0x31414] = function(S)
        -- 0x00031414 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031418 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003141c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031420 SB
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
        -- 0x00031424 JAL
        S.R1 = 0x31428
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31414] = 5

EsoDoom.AotBlocks[0x31428] = function(S)
        -- 0x00031428 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003142c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031430 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031434 BEQ
        if S.R10 == S.R0 then S.pc = 0x31a1c else S.pc = 0x31438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31428] = 4

EsoDoom.AotBlocks[0x31438] = function(S)
        -- 0x00031438 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003143c BNE
        if S.R22 ~= S.R15 then S.pc = 0x31464 else S.pc = 0x31440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31438] = 2

EsoDoom.AotBlocks[0x31440] = function(S)
        -- 0x00031440 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031444 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031448 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003144c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031450 SB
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
        -- 0x00031454 JAL
        S.R1 = 0x31458
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31440] = 6

EsoDoom.AotBlocks[0x31458] = function(S)
        -- 0x00031458 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003145c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031460 BEQ
        if S.R10 == S.R0 then S.pc = 0x317f4 else S.pc = 0x31464 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31458] = 3

EsoDoom.AotBlocks[0x31464] = function(S)
        -- 0x00031464 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00031468 JAL
        S.R1 = 0x3146c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31464] = 2

EsoDoom.AotBlocks[0x3146c] = function(S)
        -- 0x0003146c LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x00031470 JAL
        S.R1 = 0x31474
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3146c] = 2

EsoDoom.AotBlocks[0x31474] = function(S)
        -- 0x00031474 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031478 JAL
        S.R1 = 0x3147c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31474] = 2

EsoDoom.AotBlocks[0x3147c] = function(S)
        -- 0x0003147c LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00031480 JAL
        S.R1 = 0x31484
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3147c] = 2

EsoDoom.AotBlocks[0x31484] = function(S)
        -- 0x00031484 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x00031488 JAL
        S.R1 = 0x3148c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31484] = 2

EsoDoom.AotBlocks[0x3148c] = function(S)
        -- 0x0003148c LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x00031490 JAL
        S.R1 = 0x31494
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3148c] = 2

EsoDoom.AotBlocks[0x31494] = function(S)
        -- 0x00031494 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00031498 JAL
        S.R1 = 0x3149c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31494] = 2

EsoDoom.AotBlocks[0x3149c] = function(S)
        -- 0x0003149c LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x000314a0 JAL
        S.R1 = 0x314a4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3149c] = 2

EsoDoom.AotBlocks[0x314a4] = function(S)
        -- 0x000314a4 LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x000314a8 JAL
        S.R1 = 0x314ac
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314a4] = 2

EsoDoom.AotBlocks[0x314ac] = function(S)
        -- 0x000314ac LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x000314b0 JAL
        S.R1 = 0x314b4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314ac] = 2

EsoDoom.AotBlocks[0x314b4] = function(S)
        -- 0x000314b4 LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x000314b8 JAL
        S.R1 = 0x314bc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314b4] = 2

EsoDoom.AotBlocks[0x314bc] = function(S)
        -- 0x000314bc LW
        S.R10 = S.mem[(S.R8 + (44))] or 0
        -- 0x000314c0 JAL
        S.R1 = 0x314c4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314bc] = 2

EsoDoom.AotBlocks[0x314c4] = function(S)
        -- 0x000314c4 LW
        S.R10 = S.mem[(S.R8 + (48))] or 0
        -- 0x000314c8 JAL
        S.R1 = 0x314cc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314c4] = 2

EsoDoom.AotBlocks[0x314cc] = function(S)
        -- 0x000314cc LW
        S.R10 = S.mem[(S.R8 + (52))] or 0
        -- 0x000314d0 JAL
        S.R1 = 0x314d4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314cc] = 2

EsoDoom.AotBlocks[0x314d4] = function(S)
        -- 0x000314d4 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x000314d8 JAL
        S.R1 = 0x314dc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314d4] = 2

EsoDoom.AotBlocks[0x314dc] = function(S)
        -- 0x000314dc LW
        S.R10 = S.mem[(S.R8 + (60))] or 0
        -- 0x000314e0 JAL
        S.R1 = 0x314e4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314dc] = 2

EsoDoom.AotBlocks[0x314e4] = function(S)
        -- 0x000314e4 LW
        S.R10 = S.mem[(S.R8 + (64))] or 0
        -- 0x000314e8 JAL
        S.R1 = 0x314ec
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314e4] = 2

EsoDoom.AotBlocks[0x314ec] = function(S)
        -- 0x000314ec LW
        S.R10 = S.mem[(S.R8 + (68))] or 0
        -- 0x000314f0 JAL
        S.R1 = 0x314f4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314ec] = 2

EsoDoom.AotBlocks[0x314f4] = function(S)
        -- 0x000314f4 LW
        S.R10 = S.mem[(S.R8 + (72))] or 0
        -- 0x000314f8 JAL
        S.R1 = 0x314fc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314f4] = 2

EsoDoom.AotBlocks[0x314fc] = function(S)
        -- 0x000314fc LW
        S.R10 = S.mem[(S.R8 + (76))] or 0
        -- 0x00031500 JAL
        S.R1 = 0x31504
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x314fc] = 2

EsoDoom.AotBlocks[0x31504] = function(S)
        -- 0x00031504 LW
        S.R10 = S.mem[(S.R8 + (80))] or 0
        -- 0x00031508 JAL
        S.R1 = 0x3150c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31504] = 2

EsoDoom.AotBlocks[0x3150c] = function(S)
        -- 0x0003150c LW
        S.R10 = S.mem[(S.R8 + (84))] or 0
        -- 0x00031510 JAL
        S.R1 = 0x31514
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3150c] = 2

EsoDoom.AotBlocks[0x31514] = function(S)
        -- 0x00031514 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00031518 JAL
        S.R1 = 0x3151c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31514] = 2

EsoDoom.AotBlocks[0x3151c] = function(S)
        -- 0x0003151c LW
        S.R10 = S.mem[(S.R8 + (92))] or 0
        -- 0x00031520 JAL
        S.R1 = 0x31524
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3151c] = 2

EsoDoom.AotBlocks[0x31524] = function(S)
        -- 0x00031524 LW
        S.R10 = S.mem[(S.R8 + (96))] or 0
        -- 0x00031528 JAL
        S.R1 = 0x3152c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31524] = 2

EsoDoom.AotBlocks[0x3152c] = function(S)
        -- 0x0003152c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00031530 LUI
        S.R14 = 0x488000
        -- 0x00031534 ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x00031538 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003153c LUI
        S.R10 = 0xb6db7000
        -- 0x00031540 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00031544 ADDI
        S.R10 = BitAnd((S.R10 + (-585)), 0xFFFFFFFF)
        -- 0x00031548 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003154c JAL
        S.R1 = 0x31550
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3152c] = 9

EsoDoom.AotBlocks[0x31550] = function(S)
        -- 0x00031550 LW
        S.R10 = S.mem[(S.R8 + (104))] or 0
        -- 0x00031554 JAL
        S.R1 = 0x31558
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31550] = 2

EsoDoom.AotBlocks[0x31558] = function(S)
        -- 0x00031558 LW
        S.R10 = S.mem[(S.R8 + (108))] or 0
        -- 0x0003155c JAL
        S.R1 = 0x31560
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31558] = 2

EsoDoom.AotBlocks[0x31560] = function(S)
        -- 0x00031560 LW
        S.R10 = S.mem[(S.R8 + (112))] or 0
        -- 0x00031564 JAL
        S.R1 = 0x31568
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31560] = 2

EsoDoom.AotBlocks[0x31568] = function(S)
        -- 0x00031568 LW
        S.R10 = S.mem[(S.R8 + (116))] or 0
        -- 0x0003156c JAL
        S.R1 = 0x31570
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31568] = 2

EsoDoom.AotBlocks[0x31570] = function(S)
        -- 0x00031570 LW
        S.R10 = S.mem[(S.R8 + (120))] or 0
        -- 0x00031574 JAL
        S.R1 = 0x31578
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31570] = 2

EsoDoom.AotBlocks[0x31578] = function(S)
        -- 0x00031578 LW
        S.R10 = S.mem[(S.R8 + (124))] or 0
        -- 0x0003157c JAL
        S.R1 = 0x31580
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31578] = 2

EsoDoom.AotBlocks[0x31580] = function(S)
        -- 0x00031580 LW
        S.R10 = S.mem[(S.R8 + (128))] or 0
        -- 0x00031584 JAL
        S.R1 = 0x31588
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31580] = 2

EsoDoom.AotBlocks[0x31588] = function(S)
        -- 0x00031588 LW
        S.R15 = S.mem[(S.R8 + (132))] or 0
        -- 0x0003158c BEQ
        if S.R15 == S.R0 then S.pc = 0x317c0 else S.pc = 0x31590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31588] = 2

EsoDoom.AotBlocks[0x31590] = function(S)
        -- 0x00031590 LUI
        S.R14 = 0x498000
        -- 0x00031594 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00031598 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003159c LUI
        S.R15 = 0x38e39000
        -- 0x000315a0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 5), 0xFFFFFFFF)
        -- 0x000315a4 ADDI
        S.R15 = BitAnd((S.R15 + (-455)), 0xFFFFFFFF)
        -- 0x000315a8 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000315ac ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000315b0 JAL
        S.R1 = 0x315b4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x31590] = 9

EsoDoom.AotBlocks[0x315b4] = function(S)
        -- 0x000315b4 LW
        S.R10 = S.mem[(S.R8 + (136))] or 0
        -- 0x000315b8 JAL
        S.R1 = 0x315bc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x315b4] = 2

EsoDoom.AotBlocks[0x315bc] = function(S)
        -- 0x000315bc LBU
        do local a = S.R8 + (141); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000315c0 LBU
        do local a = S.R8 + (140); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000315c4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000315c8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000315cc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000315d0 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000315d4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000315d8 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x000315dc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000315e0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000315e4 SB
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
        -- 0x000315e8 JAL
        S.R1 = 0x315ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x315bc] = 12

EsoDoom.AotBlocks[0x315ec] = function(S)
        -- 0x000315ec LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000315f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000315f4 BEQ
        if S.R10 == S.R0 then S.pc = 0x319ec else S.pc = 0x315f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x315ec] = 3

EsoDoom.AotBlocks[0x315f8] = function(S)
        -- 0x000315f8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000315fc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031600 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00031604 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031608 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003160c SB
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
        -- 0x00031610 JAL
        S.R1 = 0x31614
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x315f8] = 7

EsoDoom.AotBlocks[0x31614] = function(S)
        -- 0x00031614 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031618 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003161c BEQ
        if S.R10 == S.R0 then S.pc = 0x31978 else S.pc = 0x31620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31614] = 3

EsoDoom.AotBlocks[0x31620] = function(S)
        -- 0x00031620 LBU
        do local a = S.R8 + (143); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031624 LBU
        do local a = S.R8 + (142); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031628 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003162c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031630 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00031634 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00031638 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003163c SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00031640 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031644 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031648 SB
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
        -- 0x0003164c JAL
        S.R1 = 0x31650
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31620] = 12

EsoDoom.AotBlocks[0x31650] = function(S)
        -- 0x00031650 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031654 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00031658 BEQ
        if S.R10 == S.R0 then S.pc = 0x319a0 else S.pc = 0x3165c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31650] = 3

EsoDoom.AotBlocks[0x3165c] = function(S)
        -- 0x0003165c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031660 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031664 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00031668 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003166c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031670 SB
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
        -- 0x00031674 JAL
        S.R1 = 0x31678
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3165c] = 7

EsoDoom.AotBlocks[0x31678] = function(S)
        -- 0x00031678 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003167c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031680 BEQ
        if S.R10 == S.R0 then S.pc = 0x31888 else S.pc = 0x31684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31678] = 3

EsoDoom.AotBlocks[0x31684] = function(S)
        -- 0x00031684 LBU
        do local a = S.R8 + (145); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031688 LBU
        do local a = S.R8 + (144); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003168c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031690 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031694 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00031698 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003169c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000316a0 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x000316a4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000316a8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000316ac SB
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
        -- 0x000316b0 JAL
        S.R1 = 0x316b4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31684] = 12

EsoDoom.AotBlocks[0x316b4] = function(S)
        -- 0x000316b4 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000316b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000316bc BEQ
        if S.R10 == S.R0 then S.pc = 0x318b0 else S.pc = 0x316c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x316b4] = 3

EsoDoom.AotBlocks[0x316c0] = function(S)
        -- 0x000316c0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000316c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000316c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x000316cc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000316d0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000316d4 SB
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
        -- 0x000316d8 JAL
        S.R1 = 0x316dc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x316c0] = 7

EsoDoom.AotBlocks[0x316dc] = function(S)
        -- 0x000316dc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000316e0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000316e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x318d8 else S.pc = 0x316e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x316dc] = 3

EsoDoom.AotBlocks[0x316e8] = function(S)
        -- 0x000316e8 LBU
        do local a = S.R8 + (147); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000316ec LBU
        do local a = S.R8 + (146); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000316f0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000316f4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000316f8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000316fc SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00031700 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031704 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00031708 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003170c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031710 SB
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
        -- 0x00031714 JAL
        S.R1 = 0x31718
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x316e8] = 12

EsoDoom.AotBlocks[0x31718] = function(S)
        -- 0x00031718 LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003171c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00031720 BEQ
        if S.R10 == S.R0 then S.pc = 0x31900 else S.pc = 0x31724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31718] = 3

EsoDoom.AotBlocks[0x31724] = function(S)
        -- 0x00031724 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031728 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003172c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00031730 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031734 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031738 SB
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
        -- 0x0003173c JAL
        S.R1 = 0x31740
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31724] = 7

EsoDoom.AotBlocks[0x31740] = function(S)
        -- 0x00031740 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031744 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031748 BEQ
        if S.R10 == S.R0 then S.pc = 0x31928 else S.pc = 0x3174c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31740] = 3

EsoDoom.AotBlocks[0x3174c] = function(S)
        -- 0x0003174c LBU
        do local a = S.R8 + (149); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031750 LBU
        do local a = S.R8 + (148); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031754 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031758 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003175c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00031760 SLLI
        S.R22 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00031764 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031768 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x0003176c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031770 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00031774 SB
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
        -- 0x00031778 JAL
        S.R1 = 0x3177c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3174c] = 12

EsoDoom.AotBlocks[0x3177c] = function(S)
        -- 0x0003177c LW
        S.R14 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031780 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00031784 BEQ
        if S.R10 == S.R0 then S.pc = 0x31950 else S.pc = 0x31788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3177c] = 3

EsoDoom.AotBlocks[0x31788] = function(S)
        -- 0x00031788 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003178c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031790 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 8), 0xFFFFFFFF)
        -- 0x00031794 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031798 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003179c SB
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
        -- 0x000317a0 JAL
        S.R1 = 0x317a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31788] = 7

EsoDoom.AotBlocks[0x317a4] = function(S)
        -- 0x000317a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000317a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000317ac BEQ
        if S.R10 == S.R0 then S.pc = 0x31860 else S.pc = 0x317b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x317a4] = 3

EsoDoom.AotBlocks[0x317b0] = function(S)
        -- 0x000317b0 LW
        S.R10 = S.mem[(S.R8 + (152))] or 0
        -- 0x000317b4 JAL
        S.R1 = 0x317b8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x317b0] = 2

EsoDoom.AotBlocks[0x317b8] = function(S)
        -- 0x000317b8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000317bc JAL
        S.pc = 0x31358
        return
end
EsoDoom.AotBlockInsnCounts[0x317b8] = 2

EsoDoom.AotBlocks[0x317c0] = function(S)
        -- 0x000317c0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000317c4 JAL
        S.R1 = 0x317c8
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x317c0] = 2

EsoDoom.AotBlocks[0x317c8] = function(S)
        -- 0x000317c8 JAL
        S.pc = 0x315b4
        return
end
EsoDoom.AotBlockInsnCounts[0x317c8] = 1

EsoDoom.AotBlocks[0x317cc] = function(S)
        -- 0x000317cc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000317d0 LUI
        S.R10 = 0x69000
        -- 0x000317d4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x000317d8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000317dc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000317e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000317e4 JAL
        S.R1 = 0x317e8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x317cc] = 7

EsoDoom.AotBlocks[0x317e8] = function(S)
        -- 0x000317e8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000317ec SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000317f0 JAL
        S.pc = 0x3140c
        return
end
EsoDoom.AotBlockInsnCounts[0x317e8] = 3

EsoDoom.AotBlocks[0x317f4] = function(S)
        -- 0x000317f4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000317f8 LUI
        S.R10 = 0x69000
        -- 0x000317fc ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00031800 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031804 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031808 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003180c JAL
        S.R1 = 0x31810
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x317f4] = 7

EsoDoom.AotBlocks[0x31810] = function(S)
        -- 0x00031810 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031814 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031818 JAL
        S.pc = 0x31464
        return
end
EsoDoom.AotBlockInsnCounts[0x31810] = 3

EsoDoom.AotBlocks[0x3181c] = function(S)
        -- 0x0003181c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031820 LUI
        S.R10 = 0x69000
        -- 0x00031824 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00031828 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003182c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031830 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031834 JAL
        S.R1 = 0x31838
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3181c] = 7

EsoDoom.AotBlocks[0x31838] = function(S)
        -- 0x00031838 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003183c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00031840 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031844 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031848 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003184c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00031850 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00031854 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00031858 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003185c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31838] = 10

EsoDoom.AotBlocks[0x31860] = function(S)
        -- 0x00031860 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031864 LUI
        S.R10 = 0x69000
        -- 0x00031868 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0003186c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031870 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031874 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031878 JAL
        S.R1 = 0x3187c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31860] = 7

EsoDoom.AotBlocks[0x3187c] = function(S)
        -- 0x0003187c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031880 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031884 JAL
        S.pc = 0x317b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3187c] = 3

EsoDoom.AotBlocks[0x31888] = function(S)
        -- 0x00031888 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003188c LUI
        S.R10 = 0x69000
        -- 0x00031890 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00031894 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031898 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003189c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318a0 JAL
        S.R1 = 0x318a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31888] = 7

EsoDoom.AotBlocks[0x318a4] = function(S)
        -- 0x000318a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318a8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000318ac JAL
        S.pc = 0x31684
        return
end
EsoDoom.AotBlockInsnCounts[0x318a4] = 3

EsoDoom.AotBlocks[0x318b0] = function(S)
        -- 0x000318b0 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000318b4 LUI
        S.R10 = 0x69000
        -- 0x000318b8 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x000318bc LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000318c0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000318c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318c8 JAL
        S.R1 = 0x318cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x318b0] = 7

EsoDoom.AotBlocks[0x318cc] = function(S)
        -- 0x000318cc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318d0 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x000318d4 JAL
        S.pc = 0x316c0
        return
end
EsoDoom.AotBlockInsnCounts[0x318cc] = 3

EsoDoom.AotBlocks[0x318d8] = function(S)
        -- 0x000318d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000318dc LUI
        S.R10 = 0x69000
        -- 0x000318e0 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x000318e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000318e8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000318ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318f0 JAL
        S.R1 = 0x318f4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x318d8] = 7

EsoDoom.AotBlocks[0x318f4] = function(S)
        -- 0x000318f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000318f8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000318fc JAL
        S.pc = 0x316e8
        return
end
EsoDoom.AotBlockInsnCounts[0x318f4] = 3

EsoDoom.AotBlocks[0x31900] = function(S)
        -- 0x00031900 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031904 LUI
        S.R10 = 0x69000
        -- 0x00031908 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0003190c LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00031910 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031914 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031918 JAL
        S.R1 = 0x3191c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31900] = 7

EsoDoom.AotBlocks[0x3191c] = function(S)
        -- 0x0003191c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031920 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031924 JAL
        S.pc = 0x31724
        return
end
EsoDoom.AotBlockInsnCounts[0x3191c] = 3

EsoDoom.AotBlocks[0x31928] = function(S)
        -- 0x00031928 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003192c LUI
        S.R10 = 0x69000
        -- 0x00031930 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00031934 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031938 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003193c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031940 JAL
        S.R1 = 0x31944
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31928] = 7

EsoDoom.AotBlocks[0x31944] = function(S)
        -- 0x00031944 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031948 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003194c JAL
        S.pc = 0x3174c
        return
end
EsoDoom.AotBlockInsnCounts[0x31944] = 3

EsoDoom.AotBlocks[0x31950] = function(S)
        -- 0x00031950 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031954 LUI
        S.R10 = 0x69000
        -- 0x00031958 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x0003195c LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00031960 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031964 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031968 JAL
        S.R1 = 0x3196c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31950] = 7

EsoDoom.AotBlocks[0x31968] = function(S)
        -- 0x00031968 JAL
        S.R1 = 0x3196c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31968] = 1

EsoDoom.AotBlocks[0x3196c] = function(S)
        -- 0x0003196c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031970 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031974 JAL
        S.pc = 0x31788
        return
end
EsoDoom.AotBlockInsnCounts[0x3196c] = 3

EsoDoom.AotBlocks[0x31978] = function(S)
        -- 0x00031978 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003197c LUI
        S.R10 = 0x69000
        -- 0x00031980 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00031984 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031988 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003198c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031990 JAL
        S.R1 = 0x31994
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31978] = 7

EsoDoom.AotBlocks[0x31994] = function(S)
        -- 0x00031994 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031998 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003199c JAL
        S.pc = 0x31620
        return
end
EsoDoom.AotBlockInsnCounts[0x31994] = 3

EsoDoom.AotBlocks[0x319a0] = function(S)
        -- 0x000319a0 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000319a4 LUI
        S.R10 = 0x69000
        -- 0x000319a8 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x000319ac LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000319b0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000319b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319b8 JAL
        S.R1 = 0x319bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x319a0] = 7

EsoDoom.AotBlocks[0x319bc] = function(S)
        -- 0x000319bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000319c0 SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x000319c4 JAL
        S.pc = 0x3165c
        return
end
EsoDoom.AotBlockInsnCounts[0x319bc] = 3

EsoDoom.AotBlocks[0x319c8] = function(S)
        -- 0x000319c8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000319cc LUI
        S.R10 = 0x69000
        -- 0x000319d0 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x000319d4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000319d8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000319dc ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000319e0 JAL
        S.R1 = 0x319e4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x319c8] = 7

EsoDoom.AotBlocks[0x319e4] = function(S)
        -- 0x000319e4 SW
        S.mem[(S.R3 + (-276))] = S.R22
        -- 0x000319e8 JAL
        S.pc = 0x313d4
        return
end
EsoDoom.AotBlockInsnCounts[0x319e4] = 2

EsoDoom.AotBlocks[0x319ec] = function(S)
        -- 0x000319ec LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000319f0 LUI
        S.R10 = 0x69000
        -- 0x000319f4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x000319f8 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x000319fc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031a00 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a04 JAL
        S.R1 = 0x31a08
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x319ec] = 7

EsoDoom.AotBlocks[0x31a08] = function(S)
        -- 0x00031a08 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a0c SW
        S.mem[(S.R3 + (-276))] = S.R14
        -- 0x00031a10 JAL
        S.pc = 0x315f8
        return
end
EsoDoom.AotBlockInsnCounts[0x31a08] = 3

EsoDoom.AotBlocks[0x31a14] = function(S)
        -- 0x00031a14 ADDI
        S.R20 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031a18 JAL
        S.pc = 0x31364
        return
end
EsoDoom.AotBlockInsnCounts[0x31a14] = 2

EsoDoom.AotBlocks[0x31a1c] = function(S)
        -- 0x00031a1c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031a20 LUI
        S.R10 = 0x69000
        -- 0x00031a24 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00031a28 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031a2c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00031a30 JAL
        S.R1 = 0x31a34
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31a1c] = 6

EsoDoom.AotBlocks[0x31a34] = function(S)
        -- 0x00031a34 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031a38 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00031a3c JAL
        S.pc = 0x31438
        return
end
EsoDoom.AotBlockInsnCounts[0x31a34] = 3

EsoDoom.AotBlocks[0x31a40] = function(S)
        -- 0x00031a40 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00031a44 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00031a48 LUI
        S.R9 = 0x49a000
        -- 0x00031a4c ADDI
        S.R9 = BitAnd((S.R9 + (1528)), 0xFFFFFFFF)
        -- 0x00031a50 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00031a54 LW
        S.R8 = S.mem[(S.R9 + (4))] or 0
        -- 0x00031a58 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00031a5c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00031a60 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00031a64 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00031a68 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00031a6c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00031a70 BEQ
        if S.R8 == S.R9 then S.pc = 0x31a94 else S.pc = 0x31a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31a40] = 13

EsoDoom.AotBlocks[0x31a74] = function(S)
        -- 0x00031a74 LUI
        S.R18 = 0x2a000
        -- 0x00031a78 ADDI
        S.R18 = BitAnd((S.R18 + (1948)), 0xFFFFFFFF)
        -- 0x00031a7c LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031a80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031a84 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x00031a88 BEQ
        if S.R15 == S.R18 then S.pc = 0x31edc else S.pc = 0x31a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31a74] = 6

EsoDoom.AotBlocks[0x31a7c] = function(S)
        -- 0x00031a7c LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00031a80 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031a84 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x00031a88 BEQ
        if S.R15 == S.R18 then S.pc = 0x31edc else S.pc = 0x31a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31a7c] = 4

EsoDoom.AotBlocks[0x31a8c] = function(S)
        -- 0x00031a8c JAL
        S.R1 = 0x31a90
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x31a8c] = 1

EsoDoom.AotBlocks[0x31a90] = function(S)
        -- 0x00031a90 BNE
        if S.R8 ~= S.R9 then S.pc = 0x31a7c else S.pc = 0x31a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31a90] = 1

EsoDoom.AotBlocks[0x31a94] = function(S)
        -- 0x00031a94 JAL
        S.R1 = 0x31a98
        S.pc = 0x38f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x31a94] = 1

EsoDoom.AotBlocks[0x31a98] = function(S)
        -- 0x00031a98 LUI
        S.R15 = 0x69000
        -- 0x00031a9c LUI
        S.R21 = 0x488000
        -- 0x00031aa0 LUI
        S.R20 = 0x485000
        -- 0x00031aa4 ADDI
        S.R23 = BitAnd((S.R15 + (2016)), 0xFFFFFFFF)
        -- 0x00031aa8 ADDI
        S.R21 = BitAnd((S.R21 + (-1456)), 0xFFFFFFFF)
        -- 0x00031aac ADDI
        S.R20 = BitAnd((S.R20 + (-1772)), 0xFFFFFFFF)
        -- 0x00031ab0 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031ab4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031ab8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031abc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ac0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ac4 JAL
        S.R1 = 0x31ac8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31a98] = 12

EsoDoom.AotBlocks[0x31ab4] = function(S)
        -- 0x00031ab4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031ab8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031abc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ac0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031ac4 JAL
        S.R1 = 0x31ac8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31ab4] = 5

EsoDoom.AotBlocks[0x31ac8] = function(S)
        -- 0x00031ac8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031acc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031ad0 BEQ
        if S.R10 == S.R0 then S.pc = 0x31f1c else S.pc = 0x31ad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31ac8] = 3

EsoDoom.AotBlocks[0x31ad4] = function(S)
        -- 0x00031ad4 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031ad8 BEQ
        if S.R11 == S.R0 then S.pc = 0x31ef4 else S.pc = 0x31adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x31ad4] = 2

EsoDoom.AotBlocks[0x31adc] = function(S)
        -- 0x00031adc BNE
        if S.R11 ~= S.R19 then S.pc = 0x31ee8 else S.pc = 0x31ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31adc] = 1

EsoDoom.AotBlocks[0x31ae0] = function(S)
        -- 0x00031ae0 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031ae4 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00031ae8 JAL
        S.R1 = 0x31aec
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x31ae0] = 3

EsoDoom.AotBlocks[0x31aec] = function(S)
        -- 0x00031aec SUB
        S.R8 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00031af0 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x3)
        -- 0x00031af4 BEQ
        if S.R8 == S.R0 then S.pc = 0x31b68 else S.pc = 0x31af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31aec] = 3

EsoDoom.AotBlocks[0x31af8] = function(S)
        -- 0x00031af8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031afc ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00031b00 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00031b04 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031b08 JAL
        S.R1 = 0x31b0c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31af8] = 5

EsoDoom.AotBlocks[0x31b0c] = function(S)
        -- 0x00031b0c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031b10 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031b14 BEQ
        if S.R10 == S.R0 then S.pc = 0x32128 else S.pc = 0x31b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b0c] = 3

EsoDoom.AotBlocks[0x31b18] = function(S)
        -- 0x00031b18 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031b1c BEQ
        if S.R8 == S.R22 then S.pc = 0x31b68 else S.pc = 0x31b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b18] = 2

EsoDoom.AotBlocks[0x31b20] = function(S)
        -- 0x00031b20 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031b24 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00031b28 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00031b2c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031b30 JAL
        S.R1 = 0x31b34
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31b20] = 5

EsoDoom.AotBlocks[0x31b34] = function(S)
        -- 0x00031b34 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031b38 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031b3c BEQ
        if S.R10 == S.R0 then S.pc = 0x31f4c else S.pc = 0x31b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b34] = 3

EsoDoom.AotBlocks[0x31b40] = function(S)
        -- 0x00031b40 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00031b44 BNE
        if S.R8 ~= S.R15 then S.pc = 0x31b68 else S.pc = 0x31b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b40] = 2

EsoDoom.AotBlocks[0x31b48] = function(S)
        -- 0x00031b48 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031b4c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031b50 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031b54 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031b58 JAL
        S.R1 = 0x31b5c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31b48] = 5

EsoDoom.AotBlocks[0x31b5c] = function(S)
        -- 0x00031b5c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031b60 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031b64 BEQ
        if S.R10 == S.R0 then S.pc = 0x31f70 else S.pc = 0x31b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31b5c] = 3

EsoDoom.AotBlocks[0x31b68] = function(S)
        -- 0x00031b68 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00031b6c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00031b70 ADDI
        S.R10 = BitAnd((S.R0 + (156)), 0xFFFFFFFF)
        -- 0x00031b74 JAL
        S.R1 = 0x31b78
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x31b68] = 4

EsoDoom.AotBlocks[0x31b78] = function(S)
        -- 0x00031b78 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00031b7c JAL
        S.R1 = 0x31b80
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31b78] = 2

EsoDoom.AotBlocks[0x31b80] = function(S)
        -- 0x00031b80 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00031b84 JAL
        S.R1 = 0x31b88
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31b80] = 2

EsoDoom.AotBlocks[0x31b88] = function(S)
        -- 0x00031b88 SW
        S.mem[(S.R8 + (4))] = S.R10
        -- 0x00031b8c JAL
        S.R1 = 0x31b90
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31b88] = 2

EsoDoom.AotBlocks[0x31b90] = function(S)
        -- 0x00031b90 SW
        S.mem[(S.R8 + (8))] = S.R10
        -- 0x00031b94 JAL
        S.R1 = 0x31b98
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31b90] = 2

EsoDoom.AotBlocks[0x31b98] = function(S)
        -- 0x00031b98 SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x00031b9c JAL
        S.R1 = 0x31ba0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31b98] = 2

EsoDoom.AotBlocks[0x31ba0] = function(S)
        -- 0x00031ba0 SW
        S.mem[(S.R8 + (16))] = S.R10
        -- 0x00031ba4 JAL
        S.R1 = 0x31ba8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31ba0] = 2

EsoDoom.AotBlocks[0x31ba8] = function(S)
        -- 0x00031ba8 SW
        S.mem[(S.R8 + (20))] = S.R10
        -- 0x00031bac JAL
        S.R1 = 0x31bb0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31ba8] = 2

EsoDoom.AotBlocks[0x31bb0] = function(S)
        -- 0x00031bb0 SW
        S.mem[(S.R8 + (24))] = S.R10
        -- 0x00031bb4 JAL
        S.R1 = 0x31bb8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bb0] = 2

EsoDoom.AotBlocks[0x31bb8] = function(S)
        -- 0x00031bb8 SW
        S.mem[(S.R8 + (28))] = S.R10
        -- 0x00031bbc JAL
        S.R1 = 0x31bc0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bb8] = 2

EsoDoom.AotBlocks[0x31bc0] = function(S)
        -- 0x00031bc0 SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x00031bc4 JAL
        S.R1 = 0x31bc8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bc0] = 2

EsoDoom.AotBlocks[0x31bc8] = function(S)
        -- 0x00031bc8 SW
        S.mem[(S.R8 + (36))] = S.R10
        -- 0x00031bcc JAL
        S.R1 = 0x31bd0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bc8] = 2

EsoDoom.AotBlocks[0x31bd0] = function(S)
        -- 0x00031bd0 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00031bd4 JAL
        S.R1 = 0x31bd8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bd0] = 2

EsoDoom.AotBlocks[0x31bd8] = function(S)
        -- 0x00031bd8 SW
        S.mem[(S.R8 + (44))] = S.R10
        -- 0x00031bdc JAL
        S.R1 = 0x31be0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bd8] = 2

EsoDoom.AotBlocks[0x31be0] = function(S)
        -- 0x00031be0 SW
        S.mem[(S.R8 + (48))] = S.R10
        -- 0x00031be4 JAL
        S.R1 = 0x31be8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31be0] = 2

EsoDoom.AotBlocks[0x31be8] = function(S)
        -- 0x00031be8 SW
        S.mem[(S.R8 + (52))] = S.R10
        -- 0x00031bec JAL
        S.R1 = 0x31bf0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31be8] = 2

EsoDoom.AotBlocks[0x31bf0] = function(S)
        -- 0x00031bf0 SW
        S.mem[(S.R8 + (56))] = S.R10
        -- 0x00031bf4 JAL
        S.R1 = 0x31bf8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bf0] = 2

EsoDoom.AotBlocks[0x31bf8] = function(S)
        -- 0x00031bf8 SW
        S.mem[(S.R8 + (60))] = S.R10
        -- 0x00031bfc JAL
        S.R1 = 0x31c00
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31bf8] = 2

EsoDoom.AotBlocks[0x31c00] = function(S)
        -- 0x00031c00 SW
        S.mem[(S.R8 + (64))] = S.R10
        -- 0x00031c04 JAL
        S.R1 = 0x31c08
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c00] = 2

EsoDoom.AotBlocks[0x31c08] = function(S)
        -- 0x00031c08 SW
        S.mem[(S.R8 + (68))] = S.R10
        -- 0x00031c0c JAL
        S.R1 = 0x31c10
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c08] = 2

EsoDoom.AotBlocks[0x31c10] = function(S)
        -- 0x00031c10 SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x00031c14 JAL
        S.R1 = 0x31c18
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c10] = 2

EsoDoom.AotBlocks[0x31c18] = function(S)
        -- 0x00031c18 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x00031c1c JAL
        S.R1 = 0x31c20
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c18] = 2

EsoDoom.AotBlocks[0x31c20] = function(S)
        -- 0x00031c20 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x00031c24 JAL
        S.R1 = 0x31c28
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c20] = 2

EsoDoom.AotBlocks[0x31c28] = function(S)
        -- 0x00031c28 SW
        S.mem[(S.R8 + (84))] = S.R10
        -- 0x00031c2c JAL
        S.R1 = 0x31c30
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c28] = 2

EsoDoom.AotBlocks[0x31c30] = function(S)
        -- 0x00031c30 SW
        S.mem[(S.R8 + (88))] = S.R10
        -- 0x00031c34 JAL
        S.R1 = 0x31c38
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c30] = 2

EsoDoom.AotBlocks[0x31c38] = function(S)
        -- 0x00031c38 SW
        S.mem[(S.R8 + (92))] = S.R10
        -- 0x00031c3c JAL
        S.R1 = 0x31c40
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c38] = 2

EsoDoom.AotBlocks[0x31c40] = function(S)
        -- 0x00031c40 SW
        S.mem[(S.R8 + (96))] = S.R10
        -- 0x00031c44 JAL
        S.R1 = 0x31c48
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c40] = 2

EsoDoom.AotBlocks[0x31c48] = function(S)
        -- 0x00031c48 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00031c4c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00031c50 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00031c54 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00031c58 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00031c5c JAL
        S.R1 = 0x31c60
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c48] = 6

EsoDoom.AotBlocks[0x31c60] = function(S)
        -- 0x00031c60 SW
        S.mem[(S.R8 + (104))] = S.R10
        -- 0x00031c64 JAL
        S.R1 = 0x31c68
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c60] = 2

EsoDoom.AotBlocks[0x31c68] = function(S)
        -- 0x00031c68 SW
        S.mem[(S.R8 + (108))] = S.R10
        -- 0x00031c6c JAL
        S.R1 = 0x31c70
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c68] = 2

EsoDoom.AotBlocks[0x31c70] = function(S)
        -- 0x00031c70 SW
        S.mem[(S.R8 + (112))] = S.R10
        -- 0x00031c74 JAL
        S.R1 = 0x31c78
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c70] = 2

EsoDoom.AotBlocks[0x31c78] = function(S)
        -- 0x00031c78 SW
        S.mem[(S.R8 + (116))] = S.R10
        -- 0x00031c7c JAL
        S.R1 = 0x31c80
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c78] = 2

EsoDoom.AotBlocks[0x31c80] = function(S)
        -- 0x00031c80 SW
        S.mem[(S.R8 + (120))] = S.R10
        -- 0x00031c84 JAL
        S.R1 = 0x31c88
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c80] = 2

EsoDoom.AotBlocks[0x31c88] = function(S)
        -- 0x00031c88 SW
        S.mem[(S.R8 + (124))] = S.R10
        -- 0x00031c8c JAL
        S.R1 = 0x31c90
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c88] = 2

EsoDoom.AotBlocks[0x31c90] = function(S)
        -- 0x00031c90 SW
        S.mem[(S.R8 + (128))] = S.R10
        -- 0x00031c94 JAL
        S.R1 = 0x31c98
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c90] = 2

EsoDoom.AotBlocks[0x31c98] = function(S)
        -- 0x00031c98 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x31f44 else S.pc = 0x31c9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x31c98] = 1

EsoDoom.AotBlocks[0x31c9c] = function(S)
        -- 0x00031c9c ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00031ca0 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00031ca4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00031ca8 LUI
        S.R14 = 0x498000
        -- 0x00031cac SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00031cb0 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00031cb4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00031cb8 SW
        S.mem[(S.R8 + (132))] = S.R15
        -- 0x00031cbc SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x00031cc0 JAL
        S.R1 = 0x31cc4
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31c9c] = 10

EsoDoom.AotBlocks[0x31cc0] = function(S)
        -- 0x00031cc0 JAL
        S.R1 = 0x31cc4
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31cc0] = 1

EsoDoom.AotBlocks[0x31cc4] = function(S)
        -- 0x00031cc4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031cc8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031ccc SW
        S.mem[(S.R8 + (136))] = S.R10
        -- 0x00031cd0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031cd4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031cd8 JAL
        S.R1 = 0x31cdc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31cc4] = 6

EsoDoom.AotBlocks[0x31cdc] = function(S)
        -- 0x00031cdc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031ce0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031ce4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32100 else S.pc = 0x31ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31cdc] = 3

EsoDoom.AotBlocks[0x31ce8] = function(S)
        -- 0x00031ce8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031cec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031cf0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031cf4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031cf8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031cfc JAL
        S.R1 = 0x31d00
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31ce8] = 6

EsoDoom.AotBlocks[0x31d00] = function(S)
        -- 0x00031d00 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031d04 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031d08 BEQ
        if S.R10 == S.R0 then S.pc = 0x320b0 else S.pc = 0x31d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31d00] = 3

EsoDoom.AotBlocks[0x31d0c] = function(S)
        -- 0x00031d0c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031d10 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031d14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031d18 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031d1c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031d20 SB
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
        -- 0x00031d24 SB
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
        -- 0x00031d28 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031d2c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031d30 JAL
        S.R1 = 0x31d34
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31d0c] = 10

EsoDoom.AotBlocks[0x31d34] = function(S)
        -- 0x00031d34 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031d38 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031d3c BEQ
        if S.R10 == S.R0 then S.pc = 0x320d8 else S.pc = 0x31d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31d34] = 3

EsoDoom.AotBlocks[0x31d40] = function(S)
        -- 0x00031d40 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031d44 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031d48 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031d4c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031d50 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031d54 JAL
        S.R1 = 0x31d58
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31d40] = 6

EsoDoom.AotBlocks[0x31d58] = function(S)
        -- 0x00031d58 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031d5c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031d60 BEQ
        if S.R10 == S.R0 then S.pc = 0x31f98 else S.pc = 0x31d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31d58] = 3

EsoDoom.AotBlocks[0x31d64] = function(S)
        -- 0x00031d64 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031d68 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031d6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031d70 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031d74 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031d78 SB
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
        -- 0x00031d7c SB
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
        -- 0x00031d80 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031d84 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031d88 JAL
        S.R1 = 0x31d8c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31d64] = 10

EsoDoom.AotBlocks[0x31d8c] = function(S)
        -- 0x00031d8c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031d90 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031d94 BEQ
        if S.R10 == S.R0 then S.pc = 0x31fc0 else S.pc = 0x31d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31d8c] = 3

EsoDoom.AotBlocks[0x31d98] = function(S)
        -- 0x00031d98 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031d9c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031da0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031da4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031da8 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031dac JAL
        S.R1 = 0x31db0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31d98] = 6

EsoDoom.AotBlocks[0x31db0] = function(S)
        -- 0x00031db0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031db4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031db8 BEQ
        if S.R10 == S.R0 then S.pc = 0x31fe8 else S.pc = 0x31dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x31db0] = 3

EsoDoom.AotBlocks[0x31dbc] = function(S)
        -- 0x00031dbc LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031dc0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031dc4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031dc8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031dcc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031dd0 SB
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
        -- 0x00031dd4 SB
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
        -- 0x00031dd8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031ddc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031de0 JAL
        S.R1 = 0x31de4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31dbc] = 10

EsoDoom.AotBlocks[0x31de4] = function(S)
        -- 0x00031de4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031de8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031dec BEQ
        if S.R10 == S.R0 then S.pc = 0x32010 else S.pc = 0x31df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31de4] = 3

EsoDoom.AotBlocks[0x31df0] = function(S)
        -- 0x00031df0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031df4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031df8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031dfc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e00 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e04 JAL
        S.R1 = 0x31e08
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31df0] = 6

EsoDoom.AotBlocks[0x31e08] = function(S)
        -- 0x00031e08 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e0c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e10 BEQ
        if S.R10 == S.R0 then S.pc = 0x32038 else S.pc = 0x31e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e08] = 3

EsoDoom.AotBlocks[0x31e14] = function(S)
        -- 0x00031e14 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e18 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031e1c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031e20 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031e24 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031e28 SB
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
        -- 0x00031e2c SB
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
        -- 0x00031e30 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e34 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e38 JAL
        S.R1 = 0x31e3c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31e14] = 10

EsoDoom.AotBlocks[0x31e3c] = function(S)
        -- 0x00031e3c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e40 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e44 BEQ
        if S.R10 == S.R0 then S.pc = 0x32060 else S.pc = 0x31e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e3c] = 3

EsoDoom.AotBlocks[0x31e48] = function(S)
        -- 0x00031e48 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00031e4c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031e50 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00031e54 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00031e58 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R22 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e5c JAL
        S.R1 = 0x31e60
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x31e48] = 6

EsoDoom.AotBlocks[0x31e60] = function(S)
        -- 0x00031e60 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00031e64 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00031e68 BEQ
        if S.R10 == S.R0 then S.pc = 0x32088 else S.pc = 0x31e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x31e60] = 3

EsoDoom.AotBlocks[0x31e6c] = function(S)
        -- 0x00031e6c LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00031e70 SB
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
        -- 0x00031e74 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00031e78 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00031e7c SB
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
        -- 0x00031e80 JAL
        S.R1 = 0x31e84
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31e6c] = 6

EsoDoom.AotBlocks[0x31e80] = function(S)
        -- 0x00031e80 JAL
        S.R1 = 0x31e84
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x31e80] = 1

EsoDoom.AotBlocks[0x31e84] = function(S)
        -- 0x00031e84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031e88 SW
        S.mem[(S.R8 + (120))] = S.R0
        -- 0x00031e8c SW
        S.mem[(S.R8 + (152))] = S.R0
        -- 0x00031e90 JAL
        S.R1 = 0x31e94
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x31e84] = 4

EsoDoom.AotBlocks[0x31e94] = function(S)
        -- 0x00031e94 LW
        S.R15 = S.mem[(S.R8 + (88))] or 0
        -- 0x00031e98 ADDI
        S.R14 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00031e9c LW
        S.R13 = S.mem[(S.R8 + (52))] or 0
        -- 0x00031ea0 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00031ea4 LUI
        S.R14 = 0x2a000
        -- 0x00031ea8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00031eac ADDI
        S.R14 = BitAnd((S.R14 + (1948)), 0xFFFFFFFF)
        -- 0x00031eb0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00031eb4 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00031eb8 LW
        S.R13 = S.mem[(S.R13 + (4))] or 0
        -- 0x00031ebc SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00031ec0 SW
        S.mem[(S.R8 + (56))] = S.R12
        -- 0x00031ec4 SW
        S.mem[(S.R8 + (60))] = S.R13
        -- 0x00031ec8 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x00031ecc SW
        S.mem[(S.R8 + (92))] = S.R15
        -- 0x00031ed0 JAL
        S.R1 = 0x31ed4
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x31e94] = 16

EsoDoom.AotBlocks[0x31ed4] = function(S)
        -- 0x00031ed4 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00031ed8 JAL
        S.pc = 0x31ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x31ed4] = 2

EsoDoom.AotBlocks[0x31edc] = function(S)
        -- 0x00031edc JAL
        S.R1 = 0x31ee0
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x31edc] = 1

EsoDoom.AotBlocks[0x31ee0] = function(S)
        -- 0x00031ee0 BNE
        if S.R8 ~= S.R9 then S.pc = 0x31a7c else S.pc = 0x31ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31ee0] = 1

EsoDoom.AotBlocks[0x31ee4] = function(S)
        -- 0x00031ee4 JAL
        S.pc = 0x31a94
        return
end
EsoDoom.AotBlockInsnCounts[0x31ee4] = 1

EsoDoom.AotBlocks[0x31ee8] = function(S)
        -- 0x00031ee8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00031eec JAL
        S.R1 = 0x31ef0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x31ee8] = 2

EsoDoom.AotBlocks[0x31ef0] = function(S)
        -- 0x00031ef0 JAL
        S.pc = 0x31ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x31ef0] = 1

EsoDoom.AotBlocks[0x31ef4] = function(S)
        -- 0x00031ef4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00031ef8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00031efc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00031f00 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00031f04 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00031f08 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00031f0c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00031f10 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00031f14 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00031f18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x31ef4] = 10

EsoDoom.AotBlocks[0x31f1c] = function(S)
        -- 0x00031f1c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031f20 LUI
        S.R10 = 0x69000
        -- 0x00031f24 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00031f28 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031f2c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031f30 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031f34 JAL
        S.R1 = 0x31f38
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31f1c] = 7

EsoDoom.AotBlocks[0x31f38] = function(S)
        -- 0x00031f38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031f3c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031f40 JAL
        S.pc = 0x31ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x31f38] = 3

EsoDoom.AotBlocks[0x31f44] = function(S)
        -- 0x00031f44 SW
        S.mem[(S.R8 + (132))] = S.R0
        -- 0x00031f48 JAL
        S.pc = 0x31cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x31f44] = 2

EsoDoom.AotBlocks[0x31f4c] = function(S)
        -- 0x00031f4c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031f50 LUI
        S.R10 = 0x69000
        -- 0x00031f54 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00031f58 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031f5c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031f60 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00031f64 JAL
        S.R1 = 0x31f68
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31f4c] = 7

EsoDoom.AotBlocks[0x31f68] = function(S)
        -- 0x00031f68 SW
        S.mem[(S.R3 + (-276))] = S.R22
        -- 0x00031f6c JAL
        S.pc = 0x31b40
        return
end
EsoDoom.AotBlockInsnCounts[0x31f68] = 2

EsoDoom.AotBlocks[0x31f70] = function(S)
        -- 0x00031f70 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031f74 LUI
        S.R10 = 0x69000
        -- 0x00031f78 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00031f7c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031f80 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031f84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031f88 JAL
        S.R1 = 0x31f8c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31f70] = 7

EsoDoom.AotBlocks[0x31f8c] = function(S)
        -- 0x00031f8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031f90 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031f94 JAL
        S.pc = 0x31b68
        return
end
EsoDoom.AotBlockInsnCounts[0x31f8c] = 3

EsoDoom.AotBlocks[0x31f98] = function(S)
        -- 0x00031f98 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031f9c LUI
        S.R10 = 0x69000
        -- 0x00031fa0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00031fa4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031fa8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031fac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031fb0 JAL
        S.R1 = 0x31fb4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31f98] = 7

EsoDoom.AotBlocks[0x31fb4] = function(S)
        -- 0x00031fb4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031fb8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031fbc JAL
        S.pc = 0x31d64
        return
end
EsoDoom.AotBlockInsnCounts[0x31fb4] = 3

EsoDoom.AotBlocks[0x31fc0] = function(S)
        -- 0x00031fc0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031fc4 LUI
        S.R10 = 0x69000
        -- 0x00031fc8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00031fcc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031fd0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031fd4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031fd8 JAL
        S.R1 = 0x31fdc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31fc0] = 7

EsoDoom.AotBlocks[0x31fdc] = function(S)
        -- 0x00031fdc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00031fe0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00031fe4 JAL
        S.pc = 0x31d98
        return
end
EsoDoom.AotBlockInsnCounts[0x31fdc] = 3

EsoDoom.AotBlocks[0x31fe8] = function(S)
        -- 0x00031fe8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00031fec LUI
        S.R10 = 0x69000
        -- 0x00031ff0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00031ff4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00031ff8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00031ffc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032000 JAL
        S.R1 = 0x32004
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x31fe8] = 7

EsoDoom.AotBlocks[0x32004] = function(S)
        -- 0x00032004 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032008 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003200c JAL
        S.pc = 0x31dbc
        return
end
EsoDoom.AotBlockInsnCounts[0x32004] = 3

EsoDoom.AotBlocks[0x32010] = function(S)
        -- 0x00032010 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032014 LUI
        S.R10 = 0x69000
        -- 0x00032018 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0003201c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032020 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032024 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032028 JAL
        S.R1 = 0x3202c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32010] = 7

EsoDoom.AotBlocks[0x3202c] = function(S)
        -- 0x0003202c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032030 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032034 JAL
        S.pc = 0x31df0
        return
end
EsoDoom.AotBlockInsnCounts[0x3202c] = 3

EsoDoom.AotBlocks[0x32038] = function(S)
        -- 0x00032038 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003203c LUI
        S.R10 = 0x69000
        -- 0x00032040 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00032044 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032048 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003204c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032050 JAL
        S.R1 = 0x32054
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32038] = 7

EsoDoom.AotBlocks[0x32054] = function(S)
        -- 0x00032054 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032058 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003205c JAL
        S.pc = 0x31e14
        return
end
EsoDoom.AotBlockInsnCounts[0x32054] = 3

EsoDoom.AotBlocks[0x32060] = function(S)
        -- 0x00032060 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032064 LUI
        S.R10 = 0x69000
        -- 0x00032068 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0003206c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032070 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032074 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032078 JAL
        S.R1 = 0x3207c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32060] = 7

EsoDoom.AotBlocks[0x3207c] = function(S)
        -- 0x0003207c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032080 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032084 JAL
        S.pc = 0x31e48
        return
end
EsoDoom.AotBlockInsnCounts[0x3207c] = 3

EsoDoom.AotBlocks[0x32088] = function(S)
        -- 0x00032088 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003208c LUI
        S.R10 = 0x69000
        -- 0x00032090 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00032094 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032098 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003209c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320a0 JAL
        S.R1 = 0x320a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32088] = 7

EsoDoom.AotBlocks[0x3209c] = function(S)
        -- 0x0003209c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320a0 JAL
        S.R1 = 0x320a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3209c] = 2

EsoDoom.AotBlocks[0x320a4] = function(S)
        -- 0x000320a4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320a8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320ac JAL
        S.pc = 0x31e6c
        return
end
EsoDoom.AotBlockInsnCounts[0x320a4] = 3

EsoDoom.AotBlocks[0x320b0] = function(S)
        -- 0x000320b0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000320b4 LUI
        S.R10 = 0x69000
        -- 0x000320b8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000320bc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000320c0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000320c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320c8 JAL
        S.R1 = 0x320cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x320b0] = 7

EsoDoom.AotBlocks[0x320cc] = function(S)
        -- 0x000320cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320d0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320d4 JAL
        S.pc = 0x31d0c
        return
end
EsoDoom.AotBlockInsnCounts[0x320cc] = 3

EsoDoom.AotBlocks[0x320d8] = function(S)
        -- 0x000320d8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000320dc LUI
        S.R10 = 0x69000
        -- 0x000320e0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000320e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000320e8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000320ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320f0 JAL
        S.R1 = 0x320f4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x320d8] = 7

EsoDoom.AotBlocks[0x320f4] = function(S)
        -- 0x000320f4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000320f8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000320fc JAL
        S.pc = 0x31d40
        return
end
EsoDoom.AotBlockInsnCounts[0x320f4] = 3

EsoDoom.AotBlocks[0x32100] = function(S)
        -- 0x00032100 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032104 LUI
        S.R10 = 0x69000
        -- 0x00032108 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0003210c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032110 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00032114 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032118 JAL
        S.R1 = 0x3211c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32100] = 7

EsoDoom.AotBlocks[0x3211c] = function(S)
        -- 0x0003211c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032120 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032124 JAL
        S.pc = 0x31ce8
        return
end
EsoDoom.AotBlockInsnCounts[0x3211c] = 3

EsoDoom.AotBlocks[0x32128] = function(S)
        -- 0x00032128 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003212c LUI
        S.R10 = 0x69000
        -- 0x00032130 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00032134 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032138 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003213c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032140 JAL
        S.R1 = 0x32144
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32128] = 7

EsoDoom.AotBlocks[0x32144] = function(S)
        -- 0x00032144 SW
        S.mem[(S.R3 + (-276))] = S.R19
        -- 0x00032148 JAL
        S.pc = 0x31b18
        return
end
EsoDoom.AotBlockInsnCounts[0x32144] = 2

EsoDoom.AotBlocks[0x3214c] = function(S)
        -- 0x0003214c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00032150 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00032154 LUI
        S.R20 = 0x49a000
        -- 0x00032158 ADDI
        S.R20 = BitAnd((S.R20 + (1528)), 0xFFFFFFFF)
        -- 0x0003215c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00032160 LW
        S.R8 = S.mem[(S.R20 + (4))] or 0
        -- 0x00032164 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00032168 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003216c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00032170 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00032174 BEQ
        if S.R8 == S.R20 then S.pc = 0x32c04 else S.pc = 0x32178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3214c] = 11

EsoDoom.AotBlocks[0x32178] = function(S)
        -- 0x00032178 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003217c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00032180 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00032184 LUI
        S.R21 = 0x1f000
        -- 0x00032188 LUI
        S.R22 = 0x20000
        -- 0x0003218c LUI
        S.R23 = 0x24000
        -- 0x00032190 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00032194 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00032198 ADDI
        S.R21 = BitAnd((S.R21 + (1400)), 0xFFFFFFFF)
        -- 0x0003219c ADDI
        S.R22 = BitAnd((S.R22 + (-1592)), 0xFFFFFFFF)
        -- 0x000321a0 ADDI
        S.R23 = BitAnd((S.R23 + (-528)), 0xFFFFFFFF)
        -- 0x000321a4 ADDI
        S.R19 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000321a8 LUI
        S.R24 = 0x2b000
        -- 0x000321ac LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x000321b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000321b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x32430 else S.pc = 0x321b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32178] = 16

EsoDoom.AotBlocks[0x321ac] = function(S)
        -- 0x000321ac LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x000321b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000321b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x32430 else S.pc = 0x321b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321ac] = 3

EsoDoom.AotBlocks[0x321b8] = function(S)
        -- 0x000321b8 BEQ
        if S.R15 == S.R21 then S.pc = 0x32254 else S.pc = 0x321bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x321b8] = 1

EsoDoom.AotBlocks[0x321bc] = function(S)
        -- 0x000321bc BEQ
        if S.R15 == S.R22 then S.pc = 0x32310 else S.pc = 0x321c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321bc] = 1

EsoDoom.AotBlocks[0x321c0] = function(S)
        -- 0x000321c0 BEQ
        if S.R15 == S.R23 then S.pc = 0x32530 else S.pc = 0x321c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321c0] = 1

EsoDoom.AotBlocks[0x321c4] = function(S)
        -- 0x000321c4 ADDI
        S.R14 = BitAnd((S.R24 + (1740)), 0xFFFFFFFF)
        -- 0x000321c8 BEQ
        if S.R15 == S.R14 then S.pc = 0x326a0 else S.pc = 0x321cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x321c4] = 2

EsoDoom.AotBlocks[0x321cc] = function(S)
        -- 0x000321cc LUI
        S.R14 = 0x26000
        -- 0x000321d0 ADDI
        S.R14 = BitAnd((S.R14 + (1276)), 0xFFFFFFFF)
        -- 0x000321d4 BEQ
        if S.R15 == S.R14 then S.pc = 0x327e0 else S.pc = 0x321d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321cc] = 3

EsoDoom.AotBlocks[0x321d8] = function(S)
        -- 0x000321d8 LUI
        S.R14 = 0x26000
        -- 0x000321dc ADDI
        S.R14 = BitAnd((S.R14 + (992)), 0xFFFFFFFF)
        -- 0x000321e0 BEQ
        if S.R15 == S.R14 then S.pc = 0x328f8 else S.pc = 0x321e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321d8] = 3

EsoDoom.AotBlocks[0x321e4] = function(S)
        -- 0x000321e4 LUI
        S.R14 = 0x26000
        -- 0x000321e8 ADDI
        S.R14 = BitAnd((S.R14 + (1060)), 0xFFFFFFFF)
        -- 0x000321ec BEQ
        if S.R15 == S.R14 then S.pc = 0x32944 else S.pc = 0x321f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321e4] = 3

EsoDoom.AotBlocks[0x321f0] = function(S)
        -- 0x000321f0 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x000321f4 BNE
        if S.R8 ~= S.R20 then S.pc = 0x321ac else S.pc = 0x321f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x321f0] = 2

EsoDoom.AotBlocks[0x321f8] = function(S)
        -- 0x000321f8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000321fc LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00032200 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00032204 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00032208 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003220c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032210 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032214 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00032218 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003221c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032220 SB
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
        -- 0x00032224 JAL
        S.R1 = 0x32228
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x321f8] = 12

EsoDoom.AotBlocks[0x3220c] = function(S)
        -- 0x0003220c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032210 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032214 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00032218 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003221c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032220 SB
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
        -- 0x00032224 JAL
        S.R1 = 0x32228
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3220c] = 7

EsoDoom.AotBlocks[0x32228] = function(S)
        -- 0x00032228 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003222c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032230 BEQ
        if S.R10 == S.R0 then S.pc = 0x32b98 else S.pc = 0x32234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32228] = 3

EsoDoom.AotBlocks[0x32234] = function(S)
        -- 0x00032234 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00032238 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003223c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00032240 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00032244 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00032248 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003224c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00032250 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32234] = 8

EsoDoom.AotBlocks[0x32254] = function(S)
        -- 0x00032254 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032258 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003225c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032260 SB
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
        -- 0x00032264 JAL
        S.R1 = 0x32268
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32254] = 5

EsoDoom.AotBlocks[0x32268] = function(S)
        -- 0x00032268 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003226c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032270 BEQ
        if S.R10 == S.R0 then S.pc = 0x32a70 else S.pc = 0x32274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32268] = 3

EsoDoom.AotBlocks[0x32274] = function(S)
        -- 0x00032274 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032278 JAL
        S.R1 = 0x3227c
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32274] = 2

EsoDoom.AotBlocks[0x3227c] = function(S)
        -- 0x0003227c SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032280 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032284 BEQ
        if S.R25 == S.R0 then S.pc = 0x32304 else S.pc = 0x32288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3227c] = 3

EsoDoom.AotBlocks[0x32288] = function(S)
        -- 0x00032288 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003228c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032290 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032294 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032298 SB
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
        -- 0x0003229c JAL
        S.R1 = 0x322a0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32288] = 6

EsoDoom.AotBlocks[0x322a0] = function(S)
        -- 0x000322a0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000322a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000322a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x32b48 else S.pc = 0x322ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x322a0] = 3

EsoDoom.AotBlocks[0x322ac] = function(S)
        -- 0x000322ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000322b0 BEQ
        if S.R25 == S.R11 then S.pc = 0x32304 else S.pc = 0x322b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322ac] = 2

EsoDoom.AotBlocks[0x322b4] = function(S)
        -- 0x000322b4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000322b8 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000322bc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000322c0 SB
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
        -- 0x000322c4 JAL
        S.R1 = 0x322c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x322b4] = 5

EsoDoom.AotBlocks[0x322bc] = function(S)
        -- 0x000322bc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000322c0 SB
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
        -- 0x000322c4 JAL
        S.R1 = 0x322c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x322bc] = 3

EsoDoom.AotBlocks[0x322c8] = function(S)
        -- 0x000322c8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000322cc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000322d0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000322d4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c80 else S.pc = 0x322d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322c8] = 4

EsoDoom.AotBlocks[0x322d8] = function(S)
        -- 0x000322d8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000322dc BNE
        if S.R25 ~= S.R15 then S.pc = 0x32304 else S.pc = 0x322e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322d8] = 2

EsoDoom.AotBlocks[0x322e0] = function(S)
        -- 0x000322e0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000322e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000322e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000322ec ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000322f0 SB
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
        -- 0x000322f4 JAL
        S.R1 = 0x322f8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x322e0] = 6

EsoDoom.AotBlocks[0x322f8] = function(S)
        -- 0x000322f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000322fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032300 BEQ
        if S.R10 == S.R0 then S.pc = 0x32508 else S.pc = 0x32304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x322f8] = 3

EsoDoom.AotBlocks[0x32304] = function(S)
        -- 0x00032304 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00032308 JAL
        S.R1 = 0x3230c
        S.pc = 0x2d754
        return
end
EsoDoom.AotBlockInsnCounts[0x32304] = 2

EsoDoom.AotBlocks[0x3230c] = function(S)
        -- 0x0003230c JAL
        S.pc = 0x321f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3230c] = 1

EsoDoom.AotBlocks[0x32310] = function(S)
        -- 0x00032310 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032314 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00032318 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0003231c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032320 SB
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
        -- 0x00032324 JAL
        S.R1 = 0x32328
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32310] = 6

EsoDoom.AotBlocks[0x32328] = function(S)
        -- 0x00032328 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003232c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032330 BEQ
        if S.R10 == S.R0 then S.pc = 0x32a98 else S.pc = 0x32334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32328] = 3

EsoDoom.AotBlocks[0x32334] = function(S)
        -- 0x00032334 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032338 JAL
        S.R1 = 0x3233c
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32334] = 2

EsoDoom.AotBlocks[0x3233c] = function(S)
        -- 0x0003233c SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032340 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032344 BEQ
        if S.R25 == S.R0 then S.pc = 0x323c4 else S.pc = 0x32348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3233c] = 3

EsoDoom.AotBlocks[0x32348] = function(S)
        -- 0x00032348 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003234c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032350 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032354 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032358 SB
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
        -- 0x0003235c JAL
        S.R1 = 0x32360
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32348] = 6

EsoDoom.AotBlocks[0x32360] = function(S)
        -- 0x00032360 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032364 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032368 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c30 else S.pc = 0x3236c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32360] = 3

EsoDoom.AotBlocks[0x3236c] = function(S)
        -- 0x0003236c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032370 BEQ
        if S.R25 == S.R11 then S.pc = 0x323c4 else S.pc = 0x32374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3236c] = 2

EsoDoom.AotBlocks[0x32374] = function(S)
        -- 0x00032374 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032378 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003237c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032380 SB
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
        -- 0x00032384 JAL
        S.R1 = 0x32388
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32374] = 5

EsoDoom.AotBlocks[0x32388] = function(S)
        -- 0x00032388 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003238c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032390 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032394 BEQ
        if S.R10 == S.R0 then S.pc = 0x32d1c else S.pc = 0x32398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32388] = 4

EsoDoom.AotBlocks[0x32398] = function(S)
        -- 0x00032398 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003239c BNE
        if S.R25 ~= S.R15 then S.pc = 0x323c4 else S.pc = 0x323a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32398] = 2

EsoDoom.AotBlocks[0x323a0] = function(S)
        -- 0x000323a0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000323a4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000323a8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000323ac ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000323b0 SB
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
        -- 0x000323b4 JAL
        S.R1 = 0x323b8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x323a0] = 6

EsoDoom.AotBlocks[0x323b8] = function(S)
        -- 0x000323b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000323bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000323c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x32dd8 else S.pc = 0x323c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x323b8] = 3

EsoDoom.AotBlocks[0x323c4] = function(S)
        -- 0x000323c4 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000323c8 JAL
        S.R1 = 0x323cc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x323c4] = 2

EsoDoom.AotBlocks[0x323cc] = function(S)
        -- 0x000323cc LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x000323d0 JAL
        S.R1 = 0x323d4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x323cc] = 2

EsoDoom.AotBlocks[0x323d4] = function(S)
        -- 0x000323d4 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x000323d8 JAL
        S.R1 = 0x323dc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x323d4] = 2

EsoDoom.AotBlocks[0x323dc] = function(S)
        -- 0x000323dc LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x000323e0 JAL
        S.R1 = 0x323e4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x323dc] = 2

EsoDoom.AotBlocks[0x323e4] = function(S)
        -- 0x000323e4 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000323e8 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x000323ec LUI
        S.R10 = 0xba2e9000
        -- 0x000323f0 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x000323f4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000323f8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000323fc MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00032400 JAL
        S.R1 = 0x32404
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x323e4] = 8

EsoDoom.AotBlocks[0x32404] = function(S)
        -- 0x00032404 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x00032408 JAL
        S.R1 = 0x3240c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32404] = 2

EsoDoom.AotBlocks[0x3240c] = function(S)
        -- 0x0003240c LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00032410 JAL
        S.R1 = 0x32414
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3240c] = 2

EsoDoom.AotBlocks[0x32414] = function(S)
        -- 0x00032414 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x00032418 JAL
        S.R1 = 0x3241c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32414] = 2

EsoDoom.AotBlocks[0x3241c] = function(S)
        -- 0x0003241c LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x00032420 JAL
        S.R1 = 0x32424
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3241c] = 2

EsoDoom.AotBlocks[0x32424] = function(S)
        -- 0x00032424 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x00032428 JAL
        S.R1 = 0x3242c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32424] = 2

EsoDoom.AotBlocks[0x3242c] = function(S)
        -- 0x0003242c JAL
        S.pc = 0x321f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3242c] = 1

EsoDoom.AotBlocks[0x32430] = function(S)
        -- 0x00032430 LUI
        S.R15 = 0x499000
        -- 0x00032434 ADDI
        S.R15 = BitAnd((S.R15 + (-932)), 0xFFFFFFFF)
        -- 0x00032438 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003243c ADDI
        S.R11 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00032440 JAL
        S.pc = 0x32448
        return
end
EsoDoom.AotBlockInsnCounts[0x32430] = 5

EsoDoom.AotBlocks[0x32444] = function(S)
        -- 0x00032444 BEQ
        if S.R14 == S.R11 then S.pc = 0x321f0 else S.pc = 0x32448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32444] = 1

EsoDoom.AotBlocks[0x32448] = function(S)
        -- 0x00032448 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003244c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00032450 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00032454 BNE
        if S.R12 ~= S.R8 then S.pc = 0x32444 else S.pc = 0x32458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32448] = 4

EsoDoom.AotBlocks[0x32458] = function(S)
        -- 0x00032458 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003245c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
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
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32458] = 5

EsoDoom.AotBlocks[0x3246c] = function(S)
        -- 0x0003246c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032470 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032474 BEQ
        if S.R10 == S.R0 then S.pc = 0x32db0 else S.pc = 0x32478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3246c] = 3

EsoDoom.AotBlocks[0x32478] = function(S)
        -- 0x00032478 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003247c JAL
        S.R1 = 0x32480
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32478] = 2

EsoDoom.AotBlocks[0x32480] = function(S)
        -- 0x00032480 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032484 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032488 BEQ
        if S.R25 == S.R0 then S.pc = 0x32304 else S.pc = 0x3248c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32480] = 3

EsoDoom.AotBlocks[0x3248c] = function(S)
        -- 0x0003248c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032490 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032494 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032498 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003249c SB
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
        -- 0x000324a0 JAL
        S.R1 = 0x324a4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3248c] = 6

EsoDoom.AotBlocks[0x324a4] = function(S)
        -- 0x000324a4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000324a8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000324ac BEQ
        if S.R10 == S.R0 then S.pc = 0x32e74 else S.pc = 0x324b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x324a4] = 3

EsoDoom.AotBlocks[0x324b0] = function(S)
        -- 0x000324b0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000324b4 BEQ
        if S.R25 == S.R11 then S.pc = 0x32304 else S.pc = 0x324b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x324b0] = 2

EsoDoom.AotBlocks[0x324b8] = function(S)
        -- 0x000324b8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000324bc ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000324c0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000324c4 SB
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
        -- 0x000324c8 JAL
        S.R1 = 0x324cc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x324b8] = 5

EsoDoom.AotBlocks[0x324cc] = function(S)
        -- 0x000324cc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000324d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000324d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000324d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e9c else S.pc = 0x324dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x324cc] = 4

EsoDoom.AotBlocks[0x324dc] = function(S)
        -- 0x000324dc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000324e0 BNE
        if S.R25 ~= S.R15 then S.pc = 0x32304 else S.pc = 0x324e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x324dc] = 2

EsoDoom.AotBlocks[0x324e4] = function(S)
        -- 0x000324e4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000324e8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000324ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000324f0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000324f4 SB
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
        -- 0x000324f8 JAL
        S.R1 = 0x324fc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x324e4] = 6

EsoDoom.AotBlocks[0x324fc] = function(S)
        -- 0x000324fc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032500 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032504 BNE
        if S.R15 ~= S.R0 then S.pc = 0x32304 else S.pc = 0x32508 end
        return
end
EsoDoom.AotBlockInsnCounts[0x324fc] = 3

EsoDoom.AotBlocks[0x32508] = function(S)
        -- 0x00032508 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003250c LUI
        S.R10 = 0x69000
        -- 0x00032510 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032514 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032518 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003251c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032520 JAL
        S.R1 = 0x32524
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32508] = 7

EsoDoom.AotBlocks[0x32524] = function(S)
        -- 0x00032524 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032528 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003252c JAL
        S.pc = 0x32304
        return
end
EsoDoom.AotBlockInsnCounts[0x32524] = 3

EsoDoom.AotBlocks[0x32530] = function(S)
        -- 0x00032530 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032534 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00032538 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003253c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032540 SB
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
        -- 0x00032544 JAL
        S.R1 = 0x32548
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32530] = 6

EsoDoom.AotBlocks[0x32548] = function(S)
        -- 0x00032548 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003254c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032550 BEQ
        if S.R10 == S.R0 then S.pc = 0x32b20 else S.pc = 0x32554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32548] = 3

EsoDoom.AotBlocks[0x32554] = function(S)
        -- 0x00032554 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032558 JAL
        S.R1 = 0x3255c
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32554] = 2

EsoDoom.AotBlocks[0x3255c] = function(S)
        -- 0x0003255c SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032560 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032564 BEQ
        if S.R25 == S.R0 then S.pc = 0x325e4 else S.pc = 0x32568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3255c] = 3

EsoDoom.AotBlocks[0x32568] = function(S)
        -- 0x00032568 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003256c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032570 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032574 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032578 SB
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
        -- 0x0003257c JAL
        S.R1 = 0x32580
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32568] = 6

EsoDoom.AotBlocks[0x32580] = function(S)
        -- 0x00032580 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032584 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032588 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c58 else S.pc = 0x3258c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32580] = 3

EsoDoom.AotBlocks[0x3258c] = function(S)
        -- 0x0003258c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032590 BEQ
        if S.R25 == S.R11 then S.pc = 0x325e4 else S.pc = 0x32594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3258c] = 2

EsoDoom.AotBlocks[0x32594] = function(S)
        -- 0x00032594 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032598 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003259c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000325a0 SB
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
        -- 0x000325a4 JAL
        S.R1 = 0x325a8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32594] = 5

EsoDoom.AotBlocks[0x325a8] = function(S)
        -- 0x000325a8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000325ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000325b0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000325b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x32d40 else S.pc = 0x325b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x325a8] = 4

EsoDoom.AotBlocks[0x325b8] = function(S)
        -- 0x000325b8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000325bc BNE
        if S.R25 ~= S.R15 then S.pc = 0x325e4 else S.pc = 0x325c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x325b8] = 2

EsoDoom.AotBlocks[0x325c0] = function(S)
        -- 0x000325c0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000325c4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000325c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000325cc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000325d0 SB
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
        -- 0x000325d4 JAL
        S.R1 = 0x325d8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x325c0] = 6

EsoDoom.AotBlocks[0x325d8] = function(S)
        -- 0x000325d8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000325dc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000325e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e00 else S.pc = 0x325e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x325d8] = 3

EsoDoom.AotBlocks[0x325e4] = function(S)
        -- 0x000325e4 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000325e8 JAL
        S.R1 = 0x325ec
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x325e4] = 2

EsoDoom.AotBlocks[0x325ec] = function(S)
        -- 0x000325ec LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x000325f0 JAL
        S.R1 = 0x325f4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x325ec] = 2

EsoDoom.AotBlocks[0x325f4] = function(S)
        -- 0x000325f4 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x000325f8 JAL
        S.R1 = 0x325fc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x325f4] = 2

EsoDoom.AotBlocks[0x325fc] = function(S)
        -- 0x000325fc LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00032600 JAL
        S.R1 = 0x32604
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x325fc] = 2

EsoDoom.AotBlocks[0x32604] = function(S)
        -- 0x00032604 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x00032608 JAL
        S.R1 = 0x3260c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32604] = 2

EsoDoom.AotBlocks[0x3260c] = function(S)
        -- 0x0003260c LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00032610 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00032614 LUI
        S.R10 = 0xba2e9000
        -- 0x00032618 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x0003261c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00032620 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00032624 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00032628 JAL
        S.R1 = 0x3262c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3260c] = 8

EsoDoom.AotBlocks[0x3262c] = function(S)
        -- 0x0003262c LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00032630 JAL
        S.R1 = 0x32634
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3262c] = 2

EsoDoom.AotBlocks[0x32634] = function(S)
        -- 0x00032634 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x00032638 JAL
        S.R1 = 0x3263c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32634] = 2

EsoDoom.AotBlocks[0x3263c] = function(S)
        -- 0x0003263c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032640 LH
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
        -- 0x00032644 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032648 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003264c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032650 SB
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
        -- 0x00032654 JAL
        S.R1 = 0x32658
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3263c] = 7

EsoDoom.AotBlocks[0x32658] = function(S)
        -- 0x00032658 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003265c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032660 BEQ
        if S.R10 == S.R0 then S.pc = 0x32af8 else S.pc = 0x32664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32658] = 3

EsoDoom.AotBlocks[0x32664] = function(S)
        -- 0x00032664 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032668 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003266c SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 8), 0xFFFFFFFF)
        -- 0x00032670 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032674 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032678 SB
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
        -- 0x0003267c JAL
        S.R1 = 0x32680
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32664] = 7

EsoDoom.AotBlocks[0x32680] = function(S)
        -- 0x00032680 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032684 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032688 BEQ
        if S.R10 == S.R0 then S.pc = 0x32ad0 else S.pc = 0x3268c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32680] = 3

EsoDoom.AotBlocks[0x3268c] = function(S)
        -- 0x0003268c LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x00032690 JAL
        S.R1 = 0x32694
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3268c] = 2

EsoDoom.AotBlocks[0x32694] = function(S)
        -- 0x00032694 LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x00032698 JAL
        S.R1 = 0x3269c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32694] = 2

EsoDoom.AotBlocks[0x3269c] = function(S)
        -- 0x0003269c JAL
        S.pc = 0x321f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3269c] = 1

EsoDoom.AotBlocks[0x326a0] = function(S)
        -- 0x000326a0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000326a4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000326a8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000326ac ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000326b0 SB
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
        -- 0x000326b4 JAL
        S.R1 = 0x326b8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x326a0] = 6

EsoDoom.AotBlocks[0x326b8] = function(S)
        -- 0x000326b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000326bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000326c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x32b70 else S.pc = 0x326c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x326b8] = 3

EsoDoom.AotBlocks[0x326c4] = function(S)
        -- 0x000326c4 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000326c8 JAL
        S.R1 = 0x326cc
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x326c4] = 2

EsoDoom.AotBlocks[0x326cc] = function(S)
        -- 0x000326cc SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000326d0 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x000326d4 BEQ
        if S.R25 == S.R0 then S.pc = 0x32754 else S.pc = 0x326d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x326cc] = 3

EsoDoom.AotBlocks[0x326d8] = function(S)
        -- 0x000326d8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000326dc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000326e0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000326e4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000326e8 SB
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
        -- 0x000326ec JAL
        S.R1 = 0x326f0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x326d8] = 6

EsoDoom.AotBlocks[0x326f0] = function(S)
        -- 0x000326f0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000326f4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000326f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x32ca4 else S.pc = 0x326fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x326f0] = 3

EsoDoom.AotBlocks[0x326fc] = function(S)
        -- 0x000326fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032700 BEQ
        if S.R25 == S.R11 then S.pc = 0x32754 else S.pc = 0x32704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x326fc] = 2

EsoDoom.AotBlocks[0x32704] = function(S)
        -- 0x00032704 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032708 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003270c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032710 SB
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
        -- 0x00032714 JAL
        S.R1 = 0x32718
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32704] = 5

EsoDoom.AotBlocks[0x32718] = function(S)
        -- 0x00032718 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003271c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032720 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032724 BEQ
        if S.R10 == S.R0 then S.pc = 0x32d64 else S.pc = 0x32728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32718] = 4

EsoDoom.AotBlocks[0x32728] = function(S)
        -- 0x00032728 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003272c BNE
        if S.R25 ~= S.R15 then S.pc = 0x32754 else S.pc = 0x32730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32728] = 2

EsoDoom.AotBlocks[0x32730] = function(S)
        -- 0x00032730 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032734 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032738 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003273c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032740 SB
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
        -- 0x00032744 JAL
        S.R1 = 0x32748
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32730] = 6

EsoDoom.AotBlocks[0x32748] = function(S)
        -- 0x00032748 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003274c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032750 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e4c else S.pc = 0x32754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32748] = 3

EsoDoom.AotBlocks[0x32754] = function(S)
        -- 0x00032754 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00032758 JAL
        S.R1 = 0x3275c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32754] = 2

EsoDoom.AotBlocks[0x3275c] = function(S)
        -- 0x0003275c LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x00032760 JAL
        S.R1 = 0x32764
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3275c] = 2

EsoDoom.AotBlocks[0x32764] = function(S)
        -- 0x00032764 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x00032768 JAL
        S.R1 = 0x3276c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32764] = 2

EsoDoom.AotBlocks[0x3276c] = function(S)
        -- 0x0003276c LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00032770 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00032774 LUI
        S.R10 = 0xba2e9000
        -- 0x00032778 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x0003277c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00032780 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00032784 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00032788 JAL
        S.R1 = 0x3278c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3276c] = 8

EsoDoom.AotBlocks[0x3278c] = function(S)
        -- 0x0003278c LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x00032790 JAL
        S.R1 = 0x32794
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3278c] = 2

EsoDoom.AotBlocks[0x32794] = function(S)
        -- 0x00032794 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x00032798 JAL
        S.R1 = 0x3279c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32794] = 2

EsoDoom.AotBlocks[0x3279c] = function(S)
        -- 0x0003279c LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x000327a0 JAL
        S.R1 = 0x327a4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3279c] = 2

EsoDoom.AotBlocks[0x327a4] = function(S)
        -- 0x000327a4 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x000327a8 JAL
        S.R1 = 0x327ac
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327a4] = 2

EsoDoom.AotBlocks[0x327ac] = function(S)
        -- 0x000327ac LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x000327b0 JAL
        S.R1 = 0x327b4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327ac] = 2

EsoDoom.AotBlocks[0x327b4] = function(S)
        -- 0x000327b4 LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x000327b8 JAL
        S.R1 = 0x327bc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327b4] = 2

EsoDoom.AotBlocks[0x327bc] = function(S)
        -- 0x000327bc LW
        S.R10 = S.mem[(S.R8 + (40))] or 0
        -- 0x000327c0 JAL
        S.R1 = 0x327c4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327bc] = 2

EsoDoom.AotBlocks[0x327c4] = function(S)
        -- 0x000327c4 LW
        S.R10 = S.mem[(S.R8 + (44))] or 0
        -- 0x000327c8 JAL
        S.R1 = 0x327cc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327c4] = 2

EsoDoom.AotBlocks[0x327cc] = function(S)
        -- 0x000327cc LW
        S.R10 = S.mem[(S.R8 + (48))] or 0
        -- 0x000327d0 JAL
        S.R1 = 0x327d4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327cc] = 2

EsoDoom.AotBlocks[0x327d4] = function(S)
        -- 0x000327d4 LW
        S.R10 = S.mem[(S.R8 + (52))] or 0
        -- 0x000327d8 JAL
        S.R1 = 0x327dc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x327d4] = 2

EsoDoom.AotBlocks[0x327dc] = function(S)
        -- 0x000327dc JAL
        S.pc = 0x321f0
        return
end
EsoDoom.AotBlockInsnCounts[0x327dc] = 1

EsoDoom.AotBlocks[0x327e0] = function(S)
        -- 0x000327e0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000327e4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000327e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000327ec ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000327f0 SB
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
        -- 0x000327f4 JAL
        S.R1 = 0x327f8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x327e0] = 6

EsoDoom.AotBlocks[0x327f8] = function(S)
        -- 0x000327f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000327fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032800 BEQ
        if S.R10 == S.R0 then S.pc = 0x3291c else S.pc = 0x32804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x327f8] = 3

EsoDoom.AotBlocks[0x32804] = function(S)
        -- 0x00032804 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032808 JAL
        S.R1 = 0x3280c
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32804] = 2

EsoDoom.AotBlocks[0x3280c] = function(S)
        -- 0x0003280c SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032810 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032814 BEQ
        if S.R25 == S.R0 then S.pc = 0x32894 else S.pc = 0x32818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3280c] = 3

EsoDoom.AotBlocks[0x32818] = function(S)
        -- 0x00032818 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003281c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032820 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032824 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032828 SB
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
        -- 0x0003282c JAL
        S.R1 = 0x32830
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32818] = 6

EsoDoom.AotBlocks[0x32830] = function(S)
        -- 0x00032830 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032834 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032838 BEQ
        if S.R10 == S.R0 then S.pc = 0x32bdc else S.pc = 0x3283c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32830] = 3

EsoDoom.AotBlocks[0x3283c] = function(S)
        -- 0x0003283c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032840 BEQ
        if S.R25 == S.R11 then S.pc = 0x32894 else S.pc = 0x32844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3283c] = 2

EsoDoom.AotBlocks[0x32844] = function(S)
        -- 0x00032844 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032848 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003284c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032850 SB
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
        -- 0x00032854 JAL
        S.R1 = 0x32858
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32844] = 5

EsoDoom.AotBlocks[0x32858] = function(S)
        -- 0x00032858 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003285c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032860 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032864 BEQ
        if S.R10 == S.R0 then S.pc = 0x32c0c else S.pc = 0x32868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32858] = 4

EsoDoom.AotBlocks[0x32868] = function(S)
        -- 0x00032868 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003286c BNE
        if S.R25 ~= S.R15 then S.pc = 0x32894 else S.pc = 0x32870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32868] = 2

EsoDoom.AotBlocks[0x32870] = function(S)
        -- 0x00032870 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032874 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032878 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003287c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032880 SB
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
        -- 0x00032884 JAL
        S.R1 = 0x32888
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32870] = 6

EsoDoom.AotBlocks[0x32888] = function(S)
        -- 0x00032888 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x0003288c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032890 BEQ
        if S.R10 == S.R0 then S.pc = 0x32cf4 else S.pc = 0x32894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32888] = 3

EsoDoom.AotBlocks[0x32894] = function(S)
        -- 0x00032894 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00032898 JAL
        S.R1 = 0x3289c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32894] = 2

EsoDoom.AotBlocks[0x3289c] = function(S)
        -- 0x0003289c LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x000328a0 JAL
        S.R1 = 0x328a4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x3289c] = 2

EsoDoom.AotBlocks[0x328a4] = function(S)
        -- 0x000328a4 LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x000328a8 JAL
        S.R1 = 0x328ac
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328a4] = 2

EsoDoom.AotBlocks[0x328ac] = function(S)
        -- 0x000328ac LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000328b0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x000328b4 LUI
        S.R10 = 0xba2e9000
        -- 0x000328b8 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x000328bc SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000328c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000328c4 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000328c8 JAL
        S.R1 = 0x328cc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328ac] = 8

EsoDoom.AotBlocks[0x328cc] = function(S)
        -- 0x000328cc LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x000328d0 JAL
        S.R1 = 0x328d4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328cc] = 2

EsoDoom.AotBlocks[0x328d4] = function(S)
        -- 0x000328d4 LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x000328d8 JAL
        S.R1 = 0x328dc
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328d4] = 2

EsoDoom.AotBlocks[0x328dc] = function(S)
        -- 0x000328dc LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x000328e0 JAL
        S.R1 = 0x328e4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328dc] = 2

EsoDoom.AotBlocks[0x328e4] = function(S)
        -- 0x000328e4 LW
        S.R10 = S.mem[(S.R8 + (28))] or 0
        -- 0x000328e8 JAL
        S.R1 = 0x328ec
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328e4] = 2

EsoDoom.AotBlocks[0x328ec] = function(S)
        -- 0x000328ec LW
        S.R10 = S.mem[(S.R8 + (32))] or 0
        -- 0x000328f0 JAL
        S.R1 = 0x328f4
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x328ec] = 2

EsoDoom.AotBlocks[0x328f4] = function(S)
        -- 0x000328f4 JAL
        S.pc = 0x321f0
        return
end
EsoDoom.AotBlockInsnCounts[0x328f4] = 1

EsoDoom.AotBlocks[0x328f8] = function(S)
        -- 0x000328f8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000328fc ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00032900 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032904 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032908 SB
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
        -- 0x0003290c JAL
        S.R1 = 0x32910
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x328f8] = 6

EsoDoom.AotBlocks[0x32910] = function(S)
        -- 0x00032910 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032914 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032918 BNE
        if S.R10 ~= S.R0 then S.pc = 0x32804 else S.pc = 0x3291c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32910] = 3

EsoDoom.AotBlocks[0x3291c] = function(S)
        -- 0x0003291c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032920 LUI
        S.R10 = 0x69000
        -- 0x00032924 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032928 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003292c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032930 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032934 JAL
        S.R1 = 0x32938
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3291c] = 7

EsoDoom.AotBlocks[0x32938] = function(S)
        -- 0x00032938 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003293c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032940 JAL
        S.pc = 0x32804
        return
end
EsoDoom.AotBlockInsnCounts[0x32938] = 3

EsoDoom.AotBlocks[0x32944] = function(S)
        -- 0x00032944 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032948 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0003294c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032950 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00032954 SB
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
        -- 0x00032958 JAL
        S.R1 = 0x3295c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32944] = 6

EsoDoom.AotBlocks[0x3295c] = function(S)
        -- 0x0003295c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032960 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032964 BEQ
        if S.R10 == S.R0 then S.pc = 0x32ccc else S.pc = 0x32968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3295c] = 3

EsoDoom.AotBlocks[0x32968] = function(S)
        -- 0x00032968 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003296c JAL
        S.R1 = 0x32970
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32968] = 2

EsoDoom.AotBlocks[0x32970] = function(S)
        -- 0x00032970 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032974 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032978 BEQ
        if S.R25 == S.R0 then S.pc = 0x32a1c else S.pc = 0x3297c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32970] = 3

EsoDoom.AotBlocks[0x3297c] = function(S)
        -- 0x0003297c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032980 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032984 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032988 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003298c SB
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
        -- 0x00032990 JAL
        S.R1 = 0x32994
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3297c] = 6

EsoDoom.AotBlocks[0x32994] = function(S)
        -- 0x00032994 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032998 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003299c BEQ
        if S.R10 == S.R0 then S.pc = 0x32d88 else S.pc = 0x329a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32994] = 3

EsoDoom.AotBlocks[0x329a0] = function(S)
        -- 0x000329a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000329a4 BEQ
        if S.R25 == S.R11 then S.pc = 0x32a1c else S.pc = 0x329a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x329a0] = 2

EsoDoom.AotBlocks[0x329a8] = function(S)
        -- 0x000329a8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000329ac ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000329b0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000329b4 SB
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
        -- 0x000329b8 JAL
        S.R1 = 0x329bc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x329a8] = 5

EsoDoom.AotBlocks[0x329bc] = function(S)
        -- 0x000329bc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000329c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000329c4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000329c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x32e28 else S.pc = 0x329cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x329bc] = 4

EsoDoom.AotBlocks[0x329cc] = function(S)
        -- 0x000329cc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000329d0 BNE
        if S.R25 ~= S.R15 then S.pc = 0x32a1c else S.pc = 0x329d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x329cc] = 2

EsoDoom.AotBlocks[0x329d4] = function(S)
        -- 0x000329d4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000329d8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000329dc ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000329e0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000329e4 SB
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
        -- 0x000329e8 JAL
        S.R1 = 0x329ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x329d4] = 6

EsoDoom.AotBlocks[0x329ec] = function(S)
        -- 0x000329ec LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000329f0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000329f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x32a1c else S.pc = 0x329f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x329ec] = 3

EsoDoom.AotBlocks[0x329f8] = function(S)
        -- 0x000329f8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000329fc LUI
        S.R10 = 0x69000
        -- 0x00032a00 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032a04 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032a08 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032a0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a10 JAL
        S.R1 = 0x32a14
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x329f8] = 7

EsoDoom.AotBlocks[0x32a14] = function(S)
        -- 0x00032a14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a18 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032a1c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00032a20 JAL
        S.R1 = 0x32a24
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a14] = 4

EsoDoom.AotBlocks[0x32a1c] = function(S)
        -- 0x00032a1c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00032a20 JAL
        S.R1 = 0x32a24
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a1c] = 2

EsoDoom.AotBlocks[0x32a24] = function(S)
        -- 0x00032a24 LW
        S.R10 = S.mem[(S.R8 + (4))] or 0
        -- 0x00032a28 JAL
        S.R1 = 0x32a2c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a24] = 2

EsoDoom.AotBlocks[0x32a2c] = function(S)
        -- 0x00032a2c LW
        S.R10 = S.mem[(S.R8 + (8))] or 0
        -- 0x00032a30 JAL
        S.R1 = 0x32a34
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a2c] = 2

EsoDoom.AotBlocks[0x32a34] = function(S)
        -- 0x00032a34 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00032a38 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00032a3c LUI
        S.R10 = 0xba2e9000
        -- 0x00032a40 ADDI
        S.R10 = BitAnd((S.R10 + (-1117)), 0xFFFFFFFF)
        -- 0x00032a44 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00032a48 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00032a4c MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00032a50 JAL
        S.R1 = 0x32a54
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a34] = 8

EsoDoom.AotBlocks[0x32a54] = function(S)
        -- 0x00032a54 LW
        S.R10 = S.mem[(S.R8 + (16))] or 0
        -- 0x00032a58 JAL
        S.R1 = 0x32a5c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a54] = 2

EsoDoom.AotBlocks[0x32a5c] = function(S)
        -- 0x00032a5c LW
        S.R10 = S.mem[(S.R8 + (20))] or 0
        -- 0x00032a60 JAL
        S.R1 = 0x32a64
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a5c] = 2

EsoDoom.AotBlocks[0x32a64] = function(S)
        -- 0x00032a64 LW
        S.R10 = S.mem[(S.R8 + (24))] or 0
        -- 0x00032a68 JAL
        S.R1 = 0x32a6c
        S.pc = 0x2d450
        return
end
EsoDoom.AotBlockInsnCounts[0x32a64] = 2

EsoDoom.AotBlocks[0x32a6c] = function(S)
        -- 0x00032a6c JAL
        S.pc = 0x321f0
        return
end
EsoDoom.AotBlockInsnCounts[0x32a6c] = 1

EsoDoom.AotBlocks[0x32a70] = function(S)
        -- 0x00032a70 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032a74 LUI
        S.R10 = 0x69000
        -- 0x00032a78 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032a7c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032a80 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032a84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a88 JAL
        S.R1 = 0x32a8c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32a70] = 7

EsoDoom.AotBlocks[0x32a8c] = function(S)
        -- 0x00032a8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032a90 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032a94 JAL
        S.pc = 0x32274
        return
end
EsoDoom.AotBlockInsnCounts[0x32a8c] = 3

EsoDoom.AotBlocks[0x32a98] = function(S)
        -- 0x00032a98 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032a9c LUI
        S.R10 = 0x69000
        -- 0x00032aa0 ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00032aa4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032aa8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032aac ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032ab0 JAL
        S.R1 = 0x32ab4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32a98] = 7

EsoDoom.AotBlocks[0x32ab4] = function(S)
        -- 0x00032ab4 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032ab8 SW
        S.mem[(S.R3 + (-276))] = S.R25
        -- 0x00032abc JAL
        S.R1 = 0x32ac0
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32ab4] = 3

EsoDoom.AotBlocks[0x32ac0] = function(S)
        -- 0x00032ac0 SUB
        S.R25 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032ac4 ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x3)
        -- 0x00032ac8 BNE
        if S.R25 ~= S.R0 then S.pc = 0x32348 else S.pc = 0x32acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x32ac0] = 3

EsoDoom.AotBlocks[0x32acc] = function(S)
        -- 0x00032acc JAL
        S.pc = 0x323c4
        return
end
EsoDoom.AotBlockInsnCounts[0x32acc] = 1

EsoDoom.AotBlocks[0x32ad0] = function(S)
        -- 0x00032ad0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ad4 LUI
        S.R10 = 0x69000
        -- 0x00032ad8 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032adc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032ae0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032ae4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ae8 JAL
        S.R1 = 0x32aec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32ad0] = 7

EsoDoom.AotBlocks[0x32aec] = function(S)
        -- 0x00032aec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032af0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032af4 JAL
        S.pc = 0x3268c
        return
end
EsoDoom.AotBlockInsnCounts[0x32aec] = 3

EsoDoom.AotBlocks[0x32af8] = function(S)
        -- 0x00032af8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032afc LUI
        S.R10 = 0x69000
        -- 0x00032b00 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032b04 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032b08 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032b0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b10 JAL
        S.R1 = 0x32b14
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32af8] = 7

EsoDoom.AotBlocks[0x32b14] = function(S)
        -- 0x00032b14 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b18 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032b1c JAL
        S.pc = 0x32664
        return
end
EsoDoom.AotBlockInsnCounts[0x32b14] = 3

EsoDoom.AotBlocks[0x32b20] = function(S)
        -- 0x00032b20 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032b24 LUI
        S.R10 = 0x69000
        -- 0x00032b28 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032b2c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032b30 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032b34 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b38 JAL
        S.R1 = 0x32b3c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32b20] = 7

EsoDoom.AotBlocks[0x32b3c] = function(S)
        -- 0x00032b3c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b40 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032b44 JAL
        S.pc = 0x32554
        return
end
EsoDoom.AotBlockInsnCounts[0x32b3c] = 3

EsoDoom.AotBlocks[0x32b48] = function(S)
        -- 0x00032b48 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032b4c LUI
        S.R10 = 0x69000
        -- 0x00032b50 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032b54 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032b58 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032b5c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b60 JAL
        S.R1 = 0x32b64
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32b48] = 7

EsoDoom.AotBlocks[0x32b64] = function(S)
        -- 0x00032b64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b68 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032b6c JAL
        S.pc = 0x322ac
        return
end
EsoDoom.AotBlockInsnCounts[0x32b64] = 3

EsoDoom.AotBlocks[0x32b70] = function(S)
        -- 0x00032b70 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032b74 LUI
        S.R10 = 0x69000
        -- 0x00032b78 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032b7c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032b80 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032b84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b88 JAL
        S.R1 = 0x32b8c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32b70] = 7

EsoDoom.AotBlocks[0x32b8c] = function(S)
        -- 0x00032b8c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032b90 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032b94 JAL
        S.pc = 0x326c4
        return
end
EsoDoom.AotBlockInsnCounts[0x32b8c] = 3

EsoDoom.AotBlocks[0x32b98] = function(S)
        -- 0x00032b98 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032b9c LUI
        S.R10 = 0x69000
        -- 0x00032ba0 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032ba4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032ba8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032bac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bb0 JAL
        S.R1 = 0x32bb4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32b98] = 7

EsoDoom.AotBlocks[0x32bb4] = function(S)
        -- 0x00032bb4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00032bb8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00032bbc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bc0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032bc4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00032bc8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00032bcc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00032bd0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00032bd4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00032bd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32bb4] = 10

EsoDoom.AotBlocks[0x32bdc] = function(S)
        -- 0x00032bdc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032be0 LUI
        S.R10 = 0x69000
        -- 0x00032be4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032be8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032bec ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032bf0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bf4 JAL
        S.R1 = 0x32bf8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32bdc] = 7

EsoDoom.AotBlocks[0x32bf8] = function(S)
        -- 0x00032bf8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032bfc SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c00 JAL
        S.pc = 0x3283c
        return
end
EsoDoom.AotBlockInsnCounts[0x32bf8] = 3

EsoDoom.AotBlocks[0x32c04] = function(S)
        -- 0x00032c04 ADDI
        S.R19 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032c08 JAL
        S.pc = 0x3220c
        return
end
EsoDoom.AotBlockInsnCounts[0x32c04] = 2

EsoDoom.AotBlocks[0x32c0c] = function(S)
        -- 0x00032c0c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c10 LUI
        S.R10 = 0x69000
        -- 0x00032c14 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032c18 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c1c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c20 JAL
        S.R1 = 0x32c24
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32c0c] = 6

EsoDoom.AotBlocks[0x32c24] = function(S)
        -- 0x00032c24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c28 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032c2c JAL
        S.pc = 0x32868
        return
end
EsoDoom.AotBlockInsnCounts[0x32c24] = 3

EsoDoom.AotBlocks[0x32c30] = function(S)
        -- 0x00032c30 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c34 LUI
        S.R10 = 0x69000
        -- 0x00032c38 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032c3c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c40 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c44 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c48 JAL
        S.R1 = 0x32c4c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32c30] = 7

EsoDoom.AotBlocks[0x32c4c] = function(S)
        -- 0x00032c4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c50 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c54 JAL
        S.pc = 0x3236c
        return
end
EsoDoom.AotBlockInsnCounts[0x32c4c] = 3

EsoDoom.AotBlocks[0x32c58] = function(S)
        -- 0x00032c58 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c5c LUI
        S.R10 = 0x69000
        -- 0x00032c60 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032c64 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c68 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c70 JAL
        S.R1 = 0x32c74
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32c58] = 7

EsoDoom.AotBlocks[0x32c74] = function(S)
        -- 0x00032c74 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c78 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032c7c JAL
        S.pc = 0x3258c
        return
end
EsoDoom.AotBlockInsnCounts[0x32c74] = 3

EsoDoom.AotBlocks[0x32c80] = function(S)
        -- 0x00032c80 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032c84 LUI
        S.R10 = 0x69000
        -- 0x00032c88 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032c8c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032c90 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032c94 JAL
        S.R1 = 0x32c98
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32c80] = 6

EsoDoom.AotBlocks[0x32c98] = function(S)
        -- 0x00032c98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032c9c SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032ca0 JAL
        S.pc = 0x322d8
        return
end
EsoDoom.AotBlockInsnCounts[0x32c98] = 3

EsoDoom.AotBlocks[0x32ca4] = function(S)
        -- 0x00032ca4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ca8 LUI
        S.R10 = 0x69000
        -- 0x00032cac ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032cb0 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032cb4 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032cb8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032cbc JAL
        S.R1 = 0x32cc0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32ca4] = 7

EsoDoom.AotBlocks[0x32cc0] = function(S)
        -- 0x00032cc0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032cc4 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032cc8 JAL
        S.pc = 0x326fc
        return
end
EsoDoom.AotBlockInsnCounts[0x32cc0] = 3

EsoDoom.AotBlocks[0x32ccc] = function(S)
        -- 0x00032ccc LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032cd0 LUI
        S.R10 = 0x69000
        -- 0x00032cd4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032cd8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032cdc ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032ce0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032ce4 JAL
        S.R1 = 0x32ce8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32ccc] = 7

EsoDoom.AotBlocks[0x32ce8] = function(S)
        -- 0x00032ce8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032cec SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032cf0 JAL
        S.pc = 0x32968
        return
end
EsoDoom.AotBlockInsnCounts[0x32ce8] = 3

EsoDoom.AotBlocks[0x32cf4] = function(S)
        -- 0x00032cf4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032cf8 LUI
        S.R10 = 0x69000
        -- 0x00032cfc ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032d00 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d04 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d0c JAL
        S.R1 = 0x32d10
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32cf4] = 7

EsoDoom.AotBlocks[0x32d10] = function(S)
        -- 0x00032d10 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d14 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032d18 JAL
        S.pc = 0x32894
        return
end
EsoDoom.AotBlockInsnCounts[0x32d10] = 3

EsoDoom.AotBlocks[0x32d1c] = function(S)
        -- 0x00032d1c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d20 LUI
        S.R10 = 0x69000
        -- 0x00032d24 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032d28 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d2c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d30 JAL
        S.R1 = 0x32d34
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32d1c] = 6

EsoDoom.AotBlocks[0x32d34] = function(S)
        -- 0x00032d34 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d38 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032d3c JAL
        S.pc = 0x32398
        return
end
EsoDoom.AotBlockInsnCounts[0x32d34] = 3

EsoDoom.AotBlocks[0x32d40] = function(S)
        -- 0x00032d40 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d44 LUI
        S.R10 = 0x69000
        -- 0x00032d48 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032d4c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d50 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d54 JAL
        S.R1 = 0x32d58
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32d40] = 6

EsoDoom.AotBlocks[0x32d58] = function(S)
        -- 0x00032d58 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d5c SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032d60 JAL
        S.pc = 0x325b8
        return
end
EsoDoom.AotBlockInsnCounts[0x32d58] = 3

EsoDoom.AotBlocks[0x32d64] = function(S)
        -- 0x00032d64 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d68 LUI
        S.R10 = 0x69000
        -- 0x00032d6c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032d70 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d74 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d78 JAL
        S.R1 = 0x32d7c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32d64] = 6

EsoDoom.AotBlocks[0x32d7c] = function(S)
        -- 0x00032d7c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032d80 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032d84 JAL
        S.pc = 0x32728
        return
end
EsoDoom.AotBlockInsnCounts[0x32d7c] = 3

EsoDoom.AotBlocks[0x32d88] = function(S)
        -- 0x00032d88 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032d8c LUI
        S.R10 = 0x69000
        -- 0x00032d90 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032d94 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032d98 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032d9c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032da0 JAL
        S.R1 = 0x32da4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32d88] = 7

EsoDoom.AotBlocks[0x32da4] = function(S)
        -- 0x00032da4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032da8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032dac JAL
        S.pc = 0x329a0
        return
end
EsoDoom.AotBlockInsnCounts[0x32da4] = 3

EsoDoom.AotBlocks[0x32db0] = function(S)
        -- 0x00032db0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032db4 LUI
        S.R10 = 0x69000
        -- 0x00032db8 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032dbc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032dc0 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032dc4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032dc8 JAL
        S.R1 = 0x32dcc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32db0] = 7

EsoDoom.AotBlocks[0x32dcc] = function(S)
        -- 0x00032dcc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032dd0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032dd4 JAL
        S.pc = 0x32478
        return
end
EsoDoom.AotBlockInsnCounts[0x32dcc] = 3

EsoDoom.AotBlocks[0x32dd8] = function(S)
        -- 0x00032dd8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ddc LUI
        S.R10 = 0x69000
        -- 0x00032de0 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032de4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032de8 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032dec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032df0 JAL
        S.R1 = 0x32df4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32dd8] = 7

EsoDoom.AotBlocks[0x32df4] = function(S)
        -- 0x00032df4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032df8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032dfc JAL
        S.pc = 0x323c4
        return
end
EsoDoom.AotBlockInsnCounts[0x32df4] = 3

EsoDoom.AotBlocks[0x32e00] = function(S)
        -- 0x00032e00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e04 LUI
        S.R10 = 0x69000
        -- 0x00032e08 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032e0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e10 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e18 JAL
        S.R1 = 0x32e1c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32e00] = 7

EsoDoom.AotBlocks[0x32e1c] = function(S)
        -- 0x00032e1c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e20 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032e24 JAL
        S.pc = 0x325e4
        return
end
EsoDoom.AotBlockInsnCounts[0x32e1c] = 3

EsoDoom.AotBlocks[0x32e28] = function(S)
        -- 0x00032e28 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e2c LUI
        S.R10 = 0x69000
        -- 0x00032e30 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032e34 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e38 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e3c JAL
        S.R1 = 0x32e40
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32e28] = 6

EsoDoom.AotBlocks[0x32e40] = function(S)
        -- 0x00032e40 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e44 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032e48 JAL
        S.pc = 0x329cc
        return
end
EsoDoom.AotBlockInsnCounts[0x32e40] = 3

EsoDoom.AotBlocks[0x32e4c] = function(S)
        -- 0x00032e4c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e50 LUI
        S.R10 = 0x69000
        -- 0x00032e54 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032e58 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e5c ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e60 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e64 JAL
        S.R1 = 0x32e68
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32e4c] = 7

EsoDoom.AotBlocks[0x32e68] = function(S)
        -- 0x00032e68 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e6c SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032e70 JAL
        S.pc = 0x32754
        return
end
EsoDoom.AotBlockInsnCounts[0x32e68] = 3

EsoDoom.AotBlocks[0x32e74] = function(S)
        -- 0x00032e74 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032e78 LUI
        S.R10 = 0x69000
        -- 0x00032e7c ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032e80 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032e84 ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032e88 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e8c JAL
        S.R1 = 0x32e90
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32e74] = 7

EsoDoom.AotBlocks[0x32e90] = function(S)
        -- 0x00032e90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032e94 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00032e98 JAL
        S.pc = 0x324b0
        return
end
EsoDoom.AotBlockInsnCounts[0x32e90] = 3

EsoDoom.AotBlocks[0x32e9c] = function(S)
        -- 0x00032e9c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00032ea0 LUI
        S.R10 = 0x69000
        -- 0x00032ea4 ADDI
        S.R10 = BitAnd((S.R10 + (1836)), 0xFFFFFFFF)
        -- 0x00032ea8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00032eac ADDI
        S.R12 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00032eb0 JAL
        S.R1 = 0x32eb4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x32e9c] = 6

EsoDoom.AotBlocks[0x32eb4] = function(S)
        -- 0x00032eb4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032eb8 SW
        S.mem[(S.R3 + (-276))] = S.R11
        -- 0x00032ebc JAL
        S.pc = 0x324dc
        return
end
EsoDoom.AotBlockInsnCounts[0x32eb4] = 3

EsoDoom.AotBlocks[0x32ec0] = function(S)
        -- 0x00032ec0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00032ec4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00032ec8 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00032ecc SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00032ed0 LUI
        S.R18 = 0x6b000
        -- 0x00032ed4 LUI
        S.R19 = 0x69000
        -- 0x00032ed8 LUI
        S.R15 = 0x69000
        -- 0x00032edc LUI
        S.R20 = 0x26000
        -- 0x00032ee0 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00032ee4 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00032ee8 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00032eec SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00032ef0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00032ef4 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00032ef8 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00032efc ADDI
        S.R18 = BitAnd((S.R18 + (268)), 0xFFFFFFFF)
        -- 0x00032f00 ADDI
        S.R19 = BitAnd((S.R19 + (1884)), 0xFFFFFFFF)
        -- 0x00032f04 ADDI
        S.R24 = BitAnd((S.R15 + (1996)), 0xFFFFFFFF)
        -- 0x00032f08 ADDI
        S.R20 = BitAnd((S.R20 + (1060)), 0xFFFFFFFF)
        -- 0x00032f0c ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f10 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032f14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f18 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032f1c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032f20 JAL
        S.R1 = 0x32f24
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x32ec0] = 25

EsoDoom.AotBlocks[0x32f10] = function(S)
        -- 0x00032f10 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032f14 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f18 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032f1c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032f20 JAL
        S.R1 = 0x32f24
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x32f10] = 5

EsoDoom.AotBlocks[0x32f24] = function(S)
        -- 0x00032f24 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032f28 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032f2c BEQ
        if S.R10 == S.R0 then S.pc = 0x33780 else S.pc = 0x32f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f24] = 3

EsoDoom.AotBlocks[0x32f30] = function(S)
        -- 0x00032f30 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00032f34 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00032f38 BLTU
        if S.R15 < S.R11 then S.pc = 0x337a0 else S.pc = 0x32f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f30] = 3

EsoDoom.AotBlocks[0x32f3c] = function(S)
        -- 0x00032f3c SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00032f40 ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x00032f44 LW
        S.R15 = S.mem[(S.R11 + (0))] or 0
        -- 0x00032f48 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f3c] = 4

EsoDoom.AotBlocks[0x32f4c] = function(S)
        -- 0x00032f4c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032f50 JAL
        S.R1 = 0x32f54
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x32f4c] = 2

EsoDoom.AotBlocks[0x32f54] = function(S)
        -- 0x00032f54 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00032f58 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00032f5c BEQ
        if S.R22 == S.R0 then S.pc = 0x32fd0 else S.pc = 0x32f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f54] = 3

EsoDoom.AotBlocks[0x32f60] = function(S)
        -- 0x00032f60 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032f64 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f68 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032f6c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032f70 JAL
        S.R1 = 0x32f74
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x32f60] = 5

EsoDoom.AotBlocks[0x32f74] = function(S)
        -- 0x00032f74 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032f78 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032f7c BEQ
        if S.R10 == S.R0 then S.pc = 0x33b00 else S.pc = 0x32f80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f74] = 3

EsoDoom.AotBlocks[0x32f80] = function(S)
        -- 0x00032f80 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032f84 BEQ
        if S.R22 == S.R23 then S.pc = 0x32fd0 else S.pc = 0x32f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f80] = 2

EsoDoom.AotBlocks[0x32f88] = function(S)
        -- 0x00032f88 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032f8c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00032f90 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00032f94 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032f98 JAL
        S.R1 = 0x32f9c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x32f88] = 5

EsoDoom.AotBlocks[0x32f9c] = function(S)
        -- 0x00032f9c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032fa0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032fa4 BEQ
        if S.R10 == S.R0 then S.pc = 0x337d0 else S.pc = 0x32fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32f9c] = 3

EsoDoom.AotBlocks[0x32fa8] = function(S)
        -- 0x00032fa8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00032fac BNE
        if S.R22 ~= S.R15 then S.pc = 0x32fd0 else S.pc = 0x32fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32fa8] = 2

EsoDoom.AotBlocks[0x32fb0] = function(S)
        -- 0x00032fb0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00032fb4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00032fb8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00032fbc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00032fc0 JAL
        S.R1 = 0x32fc4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x32fb0] = 5

EsoDoom.AotBlocks[0x32fc4] = function(S)
        -- 0x00032fc4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00032fc8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00032fcc BEQ
        if S.R10 == S.R0 then S.pc = 0x338d0 else S.pc = 0x32fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x32fc4] = 3

EsoDoom.AotBlocks[0x32fd0] = function(S)
        -- 0x00032fd0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00032fd4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00032fd8 ADDI
        S.R10 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00032fdc JAL
        S.R1 = 0x32fe0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x32fd0] = 4

EsoDoom.AotBlocks[0x32fe0] = function(S)
        -- 0x00032fe0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00032fe4 JAL
        S.R1 = 0x32fe8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x32fe0] = 2

EsoDoom.AotBlocks[0x32fe8] = function(S)
        -- 0x00032fe8 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00032fec JAL
        S.R1 = 0x32ff0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x32fe8] = 2

EsoDoom.AotBlocks[0x32ff0] = function(S)
        -- 0x00032ff0 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x00032ff4 JAL
        S.R1 = 0x32ff8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x32ff0] = 2

EsoDoom.AotBlocks[0x32ff8] = function(S)
        -- 0x00032ff8 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x00032ffc JAL
        S.R1 = 0x33000
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x32ff8] = 2

EsoDoom.AotBlocks[0x33000] = function(S)
        -- 0x00033000 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033004 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033008 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003300c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033010 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x00033014 JAL
        S.R1 = 0x33018
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33000] = 6

EsoDoom.AotBlocks[0x33018] = function(S)
        -- 0x00033018 SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x0003301c JAL
        S.R1 = 0x33020
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33018] = 2

EsoDoom.AotBlocks[0x33020] = function(S)
        -- 0x00033020 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033024 JAL
        S.R1 = 0x33028
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33020] = 2

EsoDoom.AotBlocks[0x33028] = function(S)
        -- 0x00033028 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x0003302c SW
        S.mem[(S.R22 + (8))] = S.R20
        -- 0x00033030 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033034 JAL
        S.R1 = 0x33038
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33028] = 4

EsoDoom.AotBlocks[0x33038] = function(S)
        -- 0x00033038 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x33038] = 1

EsoDoom.AotBlocks[0x3303c] = function(S)
        -- 0x0003303c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033040 JAL
        S.R1 = 0x33044
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x3303c] = 2

EsoDoom.AotBlocks[0x33044] = function(S)
        -- 0x00033044 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033048 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x0003304c BEQ
        if S.R22 == S.R0 then S.pc = 0x330c0 else S.pc = 0x33050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33044] = 3

EsoDoom.AotBlocks[0x33050] = function(S)
        -- 0x00033050 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033054 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033058 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003305c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033060 JAL
        S.R1 = 0x33064
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33050] = 5

EsoDoom.AotBlocks[0x33064] = function(S)
        -- 0x00033064 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033068 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003306c BEQ
        if S.R10 == S.R0 then S.pc = 0x33ab0 else S.pc = 0x33070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33064] = 3

EsoDoom.AotBlocks[0x33070] = function(S)
        -- 0x00033070 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033074 BEQ
        if S.R22 == S.R23 then S.pc = 0x330c0 else S.pc = 0x33078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33070] = 2

EsoDoom.AotBlocks[0x33078] = function(S)
        -- 0x00033078 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003307c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033080 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033084 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033088 JAL
        S.R1 = 0x3308c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33078] = 5

EsoDoom.AotBlocks[0x3308c] = function(S)
        -- 0x0003308c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033090 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033094 BEQ
        if S.R10 == S.R0 then S.pc = 0x337f4 else S.pc = 0x33098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3308c] = 3

EsoDoom.AotBlocks[0x33098] = function(S)
        -- 0x00033098 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003309c BNE
        if S.R22 ~= S.R15 then S.pc = 0x330c0 else S.pc = 0x330a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33098] = 2

EsoDoom.AotBlocks[0x330a0] = function(S)
        -- 0x000330a0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000330a4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000330a8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000330ac ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000330b0 JAL
        S.R1 = 0x330b4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x330a0] = 5

EsoDoom.AotBlocks[0x330b4] = function(S)
        -- 0x000330b4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000330b8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000330bc BEQ
        if S.R10 == S.R0 then S.pc = 0x33998 else S.pc = 0x330c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x330b4] = 3

EsoDoom.AotBlocks[0x330c0] = function(S)
        -- 0x000330c0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000330c4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000330c8 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000330cc JAL
        S.R1 = 0x330d0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x330c0] = 4

EsoDoom.AotBlocks[0x330d0] = function(S)
        -- 0x000330d0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000330d4 JAL
        S.R1 = 0x330d8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x330d0] = 2

EsoDoom.AotBlocks[0x330d8] = function(S)
        -- 0x000330d8 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000330dc JAL
        S.R1 = 0x330e0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x330d8] = 2

EsoDoom.AotBlocks[0x330e0] = function(S)
        -- 0x000330e0 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000330e4 JAL
        S.R1 = 0x330e8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x330e0] = 2

EsoDoom.AotBlocks[0x330e8] = function(S)
        -- 0x000330e8 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000330ec JAL
        S.R1 = 0x330f0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x330e8] = 2

EsoDoom.AotBlocks[0x330f0] = function(S)
        -- 0x000330f0 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000330f4 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000330f8 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000330fc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033100 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x00033104 JAL
        S.R1 = 0x33108
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x330f0] = 6

EsoDoom.AotBlocks[0x33108] = function(S)
        -- 0x00033108 SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x0003310c JAL
        S.R1 = 0x33110
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33108] = 2

EsoDoom.AotBlocks[0x33110] = function(S)
        -- 0x00033110 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033114 JAL
        S.R1 = 0x33118
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33110] = 2

EsoDoom.AotBlocks[0x33118] = function(S)
        -- 0x00033118 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x0003311c JAL
        S.R1 = 0x33120
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33118] = 2

EsoDoom.AotBlocks[0x33120] = function(S)
        -- 0x00033120 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033124 JAL
        S.R1 = 0x33128
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33120] = 2

EsoDoom.AotBlocks[0x33128] = function(S)
        -- 0x00033128 LUI
        S.R15 = 0x26000
        -- 0x0003312c ADDI
        S.R15 = BitAnd((S.R15 + (992)), 0xFFFFFFFF)
        -- 0x00033130 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033134 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033138 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003313c JAL
        S.R1 = 0x33140
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33128] = 6

EsoDoom.AotBlocks[0x33140] = function(S)
        -- 0x00033140 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x33140] = 1

EsoDoom.AotBlocks[0x33144] = function(S)
        -- 0x00033144 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033148 JAL
        S.R1 = 0x3314c
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x33144] = 2

EsoDoom.AotBlocks[0x3314c] = function(S)
        -- 0x0003314c SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033150 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033154 BEQ
        if S.R22 == S.R0 then S.pc = 0x331c8 else S.pc = 0x33158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3314c] = 3

EsoDoom.AotBlocks[0x33158] = function(S)
        -- 0x00033158 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003315c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033160 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033164 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033168 JAL
        S.R1 = 0x3316c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33158] = 5

EsoDoom.AotBlocks[0x3316c] = function(S)
        -- 0x0003316c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033170 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033174 BEQ
        if S.R10 == S.R0 then S.pc = 0x33ad8 else S.pc = 0x33178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3316c] = 3

EsoDoom.AotBlocks[0x33178] = function(S)
        -- 0x00033178 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003317c BEQ
        if S.R22 == S.R23 then S.pc = 0x331c8 else S.pc = 0x33180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33178] = 2

EsoDoom.AotBlocks[0x33180] = function(S)
        -- 0x00033180 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033184 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033188 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003318c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033190 JAL
        S.R1 = 0x33194
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33180] = 5

EsoDoom.AotBlocks[0x33194] = function(S)
        -- 0x00033194 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033198 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003319c BEQ
        if S.R10 == S.R0 then S.pc = 0x33818 else S.pc = 0x331a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33194] = 3

EsoDoom.AotBlocks[0x331a0] = function(S)
        -- 0x000331a0 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000331a4 BNE
        if S.R22 ~= S.R15 then S.pc = 0x331c8 else S.pc = 0x331a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x331a0] = 2

EsoDoom.AotBlocks[0x331a8] = function(S)
        -- 0x000331a8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000331ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000331b0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000331b4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000331b8 JAL
        S.R1 = 0x331bc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x331a8] = 5

EsoDoom.AotBlocks[0x331bc] = function(S)
        -- 0x000331bc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000331c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000331c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x338a8 else S.pc = 0x331c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x331bc] = 3

EsoDoom.AotBlocks[0x331c8] = function(S)
        -- 0x000331c8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000331cc ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000331d0 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x000331d4 JAL
        S.R1 = 0x331d8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x331c8] = 4

EsoDoom.AotBlocks[0x331d8] = function(S)
        -- 0x000331d8 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000331dc JAL
        S.R1 = 0x331e0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x331d8] = 2

EsoDoom.AotBlocks[0x331e0] = function(S)
        -- 0x000331e0 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000331e4 JAL
        S.R1 = 0x331e8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x331e0] = 2

EsoDoom.AotBlocks[0x331e8] = function(S)
        -- 0x000331e8 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000331ec JAL
        S.R1 = 0x331f0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x331e8] = 2

EsoDoom.AotBlocks[0x331f0] = function(S)
        -- 0x000331f0 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000331f4 JAL
        S.R1 = 0x331f8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x331f0] = 2

EsoDoom.AotBlocks[0x331f8] = function(S)
        -- 0x000331f8 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000331fc MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033200 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00033204 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033208 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x0003320c JAL
        S.R1 = 0x33210
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x331f8] = 6

EsoDoom.AotBlocks[0x33210] = function(S)
        -- 0x00033210 SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x00033214 JAL
        S.R1 = 0x33218
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33210] = 2

EsoDoom.AotBlocks[0x33218] = function(S)
        -- 0x00033218 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0003321c JAL
        S.R1 = 0x33220
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33218] = 2

EsoDoom.AotBlocks[0x33220] = function(S)
        -- 0x00033220 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033224 JAL
        S.R1 = 0x33228
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33220] = 2

EsoDoom.AotBlocks[0x33228] = function(S)
        -- 0x00033228 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x0003322c JAL
        S.R1 = 0x33230
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33228] = 2

EsoDoom.AotBlocks[0x33230] = function(S)
        -- 0x00033230 LUI
        S.R15 = 0x26000
        -- 0x00033234 ADDI
        S.R15 = BitAnd((S.R15 + (1276)), 0xFFFFFFFF)
        -- 0x00033238 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x0003323c SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033240 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033244 JAL
        S.R1 = 0x33248
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33230] = 6

EsoDoom.AotBlocks[0x33248] = function(S)
        -- 0x00033248 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x33248] = 1

EsoDoom.AotBlocks[0x3324c] = function(S)
        -- 0x0003324c LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033250 JAL
        S.R1 = 0x33254
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x3324c] = 2

EsoDoom.AotBlocks[0x33254] = function(S)
        -- 0x00033254 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033258 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x0003325c BEQ
        if S.R22 == S.R0 then S.pc = 0x332d0 else S.pc = 0x33260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33254] = 3

EsoDoom.AotBlocks[0x33260] = function(S)
        -- 0x00033260 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033264 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033268 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003326c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033270 JAL
        S.R1 = 0x33274
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33260] = 5

EsoDoom.AotBlocks[0x33274] = function(S)
        -- 0x00033274 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033278 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003327c BEQ
        if S.R10 == S.R0 then S.pc = 0x33a60 else S.pc = 0x33280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33274] = 3

EsoDoom.AotBlocks[0x33280] = function(S)
        -- 0x00033280 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033284 BEQ
        if S.R22 == S.R23 then S.pc = 0x332d0 else S.pc = 0x33288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33280] = 2

EsoDoom.AotBlocks[0x33288] = function(S)
        -- 0x00033288 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003328c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033290 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033294 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033298 JAL
        S.R1 = 0x3329c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33288] = 5

EsoDoom.AotBlocks[0x3329c] = function(S)
        -- 0x0003329c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000332a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000332a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x3383c else S.pc = 0x332a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3329c] = 3

EsoDoom.AotBlocks[0x332a8] = function(S)
        -- 0x000332a8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000332ac BNE
        if S.R22 ~= S.R15 then S.pc = 0x332d0 else S.pc = 0x332b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x332a8] = 2

EsoDoom.AotBlocks[0x332b0] = function(S)
        -- 0x000332b0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000332b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000332b8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000332bc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000332c0 JAL
        S.R1 = 0x332c4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x332b0] = 5

EsoDoom.AotBlocks[0x332c4] = function(S)
        -- 0x000332c4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000332c8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000332cc BEQ
        if S.R10 == S.R0 then S.pc = 0x33920 else S.pc = 0x332d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x332c4] = 3

EsoDoom.AotBlocks[0x332d0] = function(S)
        -- 0x000332d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000332d4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000332d8 ADDI
        S.R10 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x000332dc JAL
        S.R1 = 0x332e0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x332d0] = 4

EsoDoom.AotBlocks[0x332e0] = function(S)
        -- 0x000332e0 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000332e4 JAL
        S.R1 = 0x332e8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x332e0] = 2

EsoDoom.AotBlocks[0x332e8] = function(S)
        -- 0x000332e8 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x000332ec JAL
        S.R1 = 0x332f0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x332e8] = 2

EsoDoom.AotBlocks[0x332f0] = function(S)
        -- 0x000332f0 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000332f4 JAL
        S.R1 = 0x332f8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x332f0] = 2

EsoDoom.AotBlocks[0x332f8] = function(S)
        -- 0x000332f8 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000332fc JAL
        S.R1 = 0x33300
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x332f8] = 2

EsoDoom.AotBlocks[0x33300] = function(S)
        -- 0x00033300 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033304 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033308 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003330c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033310 SW
        S.mem[(S.R22 + (12))] = S.R15
        -- 0x00033314 JAL
        S.R1 = 0x33318
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33300] = 6

EsoDoom.AotBlocks[0x33318] = function(S)
        -- 0x00033318 SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x0003331c JAL
        S.R1 = 0x33320
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33318] = 2

EsoDoom.AotBlocks[0x33320] = function(S)
        -- 0x00033320 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033324 JAL
        S.R1 = 0x33328
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33320] = 2

EsoDoom.AotBlocks[0x33328] = function(S)
        -- 0x00033328 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x0003332c JAL
        S.R1 = 0x33330
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33328] = 2

EsoDoom.AotBlocks[0x33330] = function(S)
        -- 0x00033330 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033334 JAL
        S.R1 = 0x33338
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33330] = 2

EsoDoom.AotBlocks[0x33338] = function(S)
        -- 0x00033338 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x0003333c JAL
        S.R1 = 0x33340
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33338] = 2

EsoDoom.AotBlocks[0x33340] = function(S)
        -- 0x00033340 SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033344 JAL
        S.R1 = 0x33348
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33340] = 2

EsoDoom.AotBlocks[0x33348] = function(S)
        -- 0x00033348 SW
        S.mem[(S.R22 + (40))] = S.R10
        -- 0x0003334c JAL
        S.R1 = 0x33350
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33348] = 2

EsoDoom.AotBlocks[0x33350] = function(S)
        -- 0x00033350 SW
        S.mem[(S.R22 + (44))] = S.R10
        -- 0x00033354 JAL
        S.R1 = 0x33358
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33350] = 2

EsoDoom.AotBlocks[0x33358] = function(S)
        -- 0x00033358 SW
        S.mem[(S.R22 + (48))] = S.R10
        -- 0x0003335c JAL
        S.R1 = 0x33360
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33358] = 2

EsoDoom.AotBlocks[0x33360] = function(S)
        -- 0x00033360 LW
        S.R14 = S.mem[(S.R22 + (12))] or 0
        -- 0x00033364 LW
        S.R15 = S.mem[(S.R22 + (8))] or 0
        -- 0x00033368 SW
        S.mem[(S.R22 + (52))] = S.R10
        -- 0x0003336c SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x00033370 BEQ
        if S.R15 == S.R0 then S.pc = 0x33380 else S.pc = 0x33374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33360] = 5

EsoDoom.AotBlocks[0x33374] = function(S)
        -- 0x00033374 LUI
        S.R15 = 0x2b000
        -- 0x00033378 ADDI
        S.R15 = BitAnd((S.R15 + (1740)), 0xFFFFFFFF)
        -- 0x0003337c SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033380 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033384 JAL
        S.R1 = 0x33388
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33374] = 5

EsoDoom.AotBlocks[0x33380] = function(S)
        -- 0x00033380 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033384 JAL
        S.R1 = 0x33388
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33380] = 2

EsoDoom.AotBlocks[0x33388] = function(S)
        -- 0x00033388 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0003338c JAL
        S.R1 = 0x33390
        S.pc = 0x2bb8c
        return
end
EsoDoom.AotBlockInsnCounts[0x33388] = 2

EsoDoom.AotBlocks[0x33390] = function(S)
        -- 0x00033390 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x33390] = 1

EsoDoom.AotBlocks[0x33394] = function(S)
        -- 0x00033394 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033398 JAL
        S.R1 = 0x3339c
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x33394] = 2

EsoDoom.AotBlocks[0x3339c] = function(S)
        -- 0x0003339c SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000333a0 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x000333a4 BEQ
        if S.R22 == S.R0 then S.pc = 0x33418 else S.pc = 0x333a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3339c] = 3

EsoDoom.AotBlocks[0x333a8] = function(S)
        -- 0x000333a8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000333ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000333b0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000333b4 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000333b8 JAL
        S.R1 = 0x333bc
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x333a8] = 5

EsoDoom.AotBlocks[0x333bc] = function(S)
        -- 0x000333bc LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000333c0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000333c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x33a88 else S.pc = 0x333c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x333bc] = 3

EsoDoom.AotBlocks[0x333c8] = function(S)
        -- 0x000333c8 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000333cc BEQ
        if S.R22 == S.R23 then S.pc = 0x33418 else S.pc = 0x333d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x333c8] = 2

EsoDoom.AotBlocks[0x333d0] = function(S)
        -- 0x000333d0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000333d4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000333d8 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000333dc ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000333e0 JAL
        S.R1 = 0x333e4
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x333d0] = 5

EsoDoom.AotBlocks[0x333e4] = function(S)
        -- 0x000333e4 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000333e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000333ec BEQ
        if S.R10 == S.R0 then S.pc = 0x33860 else S.pc = 0x333f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x333e4] = 3

EsoDoom.AotBlocks[0x333f0] = function(S)
        -- 0x000333f0 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000333f4 BNE
        if S.R22 ~= S.R15 then S.pc = 0x33418 else S.pc = 0x333f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x333f0] = 2

EsoDoom.AotBlocks[0x333f8] = function(S)
        -- 0x000333f8 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000333fc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033400 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033404 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033408 JAL
        S.R1 = 0x3340c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x333f8] = 5

EsoDoom.AotBlocks[0x3340c] = function(S)
        -- 0x0003340c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033410 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033414 BEQ
        if S.R10 == S.R0 then S.pc = 0x338f8 else S.pc = 0x33418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3340c] = 3

EsoDoom.AotBlocks[0x33418] = function(S)
        -- 0x00033418 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003341c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033420 ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00033424 JAL
        S.R1 = 0x33428
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x33418] = 4

EsoDoom.AotBlocks[0x33428] = function(S)
        -- 0x00033428 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003342c JAL
        S.R1 = 0x33430
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33428] = 2

EsoDoom.AotBlocks[0x33430] = function(S)
        -- 0x00033430 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00033434 JAL
        S.R1 = 0x33438
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33430] = 2

EsoDoom.AotBlocks[0x33434] = function(S)
        -- 0x00033434 JAL
        S.R1 = 0x33438
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33434] = 1

EsoDoom.AotBlocks[0x33438] = function(S)
        -- 0x00033438 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x0003343c JAL
        S.R1 = 0x33440
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33438] = 2

EsoDoom.AotBlocks[0x33440] = function(S)
        -- 0x00033440 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x00033444 JAL
        S.R1 = 0x33448
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33440] = 2

EsoDoom.AotBlocks[0x33448] = function(S)
        -- 0x00033448 SW
        S.mem[(S.R22 + (12))] = S.R10
        -- 0x0003344c JAL
        S.R1 = 0x33450
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33448] = 2

EsoDoom.AotBlocks[0x3344c] = function(S)
        -- 0x0003344c JAL
        S.R1 = 0x33450
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3344c] = 1

EsoDoom.AotBlocks[0x33450] = function(S)
        -- 0x00033450 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033454 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033458 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003345c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033460 SW
        S.mem[(S.R22 + (16))] = S.R15
        -- 0x00033464 JAL
        S.R1 = 0x33468
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33450] = 6

EsoDoom.AotBlocks[0x33468] = function(S)
        -- 0x00033468 SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x0003346c JAL
        S.R1 = 0x33470
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33468] = 2

EsoDoom.AotBlocks[0x33470] = function(S)
        -- 0x00033470 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033474 JAL
        S.R1 = 0x33478
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33470] = 2

EsoDoom.AotBlocks[0x33478] = function(S)
        -- 0x00033478 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x0003347c JAL
        S.R1 = 0x33480
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33478] = 2

EsoDoom.AotBlocks[0x33480] = function(S)
        -- 0x00033480 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033484 JAL
        S.R1 = 0x33488
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33480] = 2

EsoDoom.AotBlocks[0x33488] = function(S)
        -- 0x00033488 SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x0003348c JAL
        S.R1 = 0x33490
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33488] = 2

EsoDoom.AotBlocks[0x33490] = function(S)
        -- 0x00033490 SW
        S.mem[(S.R22 + (40))] = S.R10
        -- 0x00033494 JAL
        S.R1 = 0x33498
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33490] = 2

EsoDoom.AotBlocks[0x33498] = function(S)
        -- 0x00033498 LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x0003349c LW
        S.R15 = S.mem[(S.R22 + (8))] or 0
        -- 0x000334a0 SW
        S.mem[(S.R22 + (44))] = S.R10
        -- 0x000334a4 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x000334a8 BEQ
        if S.R15 == S.R0 then S.pc = 0x334b8 else S.pc = 0x334ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x33498] = 5

EsoDoom.AotBlocks[0x334ac] = function(S)
        -- 0x000334ac LUI
        S.R15 = 0x1f000
        -- 0x000334b0 ADDI
        S.R15 = BitAnd((S.R15 + (1400)), 0xFFFFFFFF)
        -- 0x000334b4 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x000334b8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000334bc JAL
        S.R1 = 0x334c0
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x334ac] = 5

EsoDoom.AotBlocks[0x334b8] = function(S)
        -- 0x000334b8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000334bc JAL
        S.R1 = 0x334c0
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x334b8] = 2

EsoDoom.AotBlocks[0x334c0] = function(S)
        -- 0x000334c0 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000334c4 JAL
        S.R1 = 0x334c8
        S.pc = 0x1f934
        return
end
EsoDoom.AotBlockInsnCounts[0x334c0] = 2

EsoDoom.AotBlocks[0x334c8] = function(S)
        -- 0x000334c8 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x334c8] = 1

EsoDoom.AotBlocks[0x334cc] = function(S)
        -- 0x000334cc LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000334d0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000334d4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000334d8 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000334dc LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000334e0 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000334e4 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000334e8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000334ec LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000334f0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000334f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000334f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x334cc] = 12

EsoDoom.AotBlocks[0x334fc] = function(S)
        -- 0x000334fc LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033500 JAL
        S.R1 = 0x33504
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x334fc] = 2

EsoDoom.AotBlocks[0x33504] = function(S)
        -- 0x00033504 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033508 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x0003350c BEQ
        if S.R22 == S.R0 then S.pc = 0x33580 else S.pc = 0x33510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33504] = 3

EsoDoom.AotBlocks[0x33510] = function(S)
        -- 0x00033510 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033514 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033518 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003351c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033520 JAL
        S.R1 = 0x33524
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33510] = 5

EsoDoom.AotBlocks[0x33524] = function(S)
        -- 0x00033524 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033528 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003352c BEQ
        if S.R10 == S.R0 then S.pc = 0x33a10 else S.pc = 0x33530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33524] = 3

EsoDoom.AotBlocks[0x33530] = function(S)
        -- 0x00033530 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033534 BEQ
        if S.R22 == S.R23 then S.pc = 0x33580 else S.pc = 0x33538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33530] = 2

EsoDoom.AotBlocks[0x33538] = function(S)
        -- 0x00033538 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003353c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033540 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033544 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033548 JAL
        S.R1 = 0x3354c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33538] = 5

EsoDoom.AotBlocks[0x3354c] = function(S)
        -- 0x0003354c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033550 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033554 BEQ
        if S.R10 == S.R0 then S.pc = 0x33884 else S.pc = 0x33558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3354c] = 3

EsoDoom.AotBlocks[0x33558] = function(S)
        -- 0x00033558 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003355c BNE
        if S.R22 ~= S.R15 then S.pc = 0x33580 else S.pc = 0x33560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33558] = 2

EsoDoom.AotBlocks[0x33560] = function(S)
        -- 0x00033560 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033564 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033568 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003356c ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033570 JAL
        S.R1 = 0x33574
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33560] = 5

EsoDoom.AotBlocks[0x33574] = function(S)
        -- 0x00033574 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033578 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003357c BEQ
        if S.R10 == S.R0 then S.pc = 0x33970 else S.pc = 0x33580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33574] = 3

EsoDoom.AotBlocks[0x33580] = function(S)
        -- 0x00033580 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033584 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033588 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x0003358c JAL
        S.R1 = 0x33590
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x33580] = 4

EsoDoom.AotBlocks[0x33590] = function(S)
        -- 0x00033590 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033594 JAL
        S.R1 = 0x33598
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33590] = 2

EsoDoom.AotBlocks[0x33598] = function(S)
        -- 0x00033598 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x0003359c JAL
        S.R1 = 0x335a0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33598] = 2

EsoDoom.AotBlocks[0x335a0] = function(S)
        -- 0x000335a0 SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x000335a4 JAL
        S.R1 = 0x335a8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x335a0] = 2

EsoDoom.AotBlocks[0x335a8] = function(S)
        -- 0x000335a8 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x000335ac JAL
        S.R1 = 0x335b0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x335a8] = 2

EsoDoom.AotBlocks[0x335b0] = function(S)
        -- 0x000335b0 SW
        S.mem[(S.R22 + (12))] = S.R10
        -- 0x000335b4 JAL
        S.R1 = 0x335b8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x335b0] = 2

EsoDoom.AotBlocks[0x335b8] = function(S)
        -- 0x000335b8 SW
        S.mem[(S.R22 + (16))] = S.R10
        -- 0x000335bc JAL
        S.R1 = 0x335c0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x335b8] = 2

EsoDoom.AotBlocks[0x335c0] = function(S)
        -- 0x000335c0 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000335c4 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000335c8 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000335cc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000335d0 SW
        S.mem[(S.R22 + (20))] = S.R15
        -- 0x000335d4 JAL
        S.R1 = 0x335d8
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x335c0] = 6

EsoDoom.AotBlocks[0x335d8] = function(S)
        -- 0x000335d8 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x000335dc JAL
        S.R1 = 0x335e0
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x335d8] = 2

EsoDoom.AotBlocks[0x335e0] = function(S)
        -- 0x000335e0 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000335e4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000335e8 SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x000335ec ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000335f0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000335f4 JAL
        S.R1 = 0x335f8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x335e0] = 6

EsoDoom.AotBlocks[0x335f8] = function(S)
        -- 0x000335f8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000335fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033600 BEQ
        if S.R10 == S.R0 then S.pc = 0x339c0 else S.pc = 0x33604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x335f8] = 3

EsoDoom.AotBlocks[0x33604] = function(S)
        -- 0x00033604 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033608 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003360c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033610 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x00033614 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R23 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033618 JAL
        S.R1 = 0x3361c
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x33604] = 6

EsoDoom.AotBlocks[0x3361c] = function(S)
        -- 0x0003361c LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033620 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033624 BEQ
        if S.R10 == S.R0 then S.pc = 0x339e8 else S.pc = 0x33628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3361c] = 3

EsoDoom.AotBlocks[0x33628] = function(S)
        -- 0x00033628 LBU
        do local a = S.R2 + (15); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003362c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033630 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R23), 0xFFFFFFFF)
        -- 0x00033634 SH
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
        -- 0x00033638 JAL
        S.R1 = 0x3363c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33628] = 5

EsoDoom.AotBlocks[0x3363c] = function(S)
        -- 0x0003363c SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033640 JAL
        S.R1 = 0x33644
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3363c] = 2

EsoDoom.AotBlocks[0x33644] = function(S)
        -- 0x00033644 LW
        S.R14 = S.mem[(S.R22 + (20))] or 0
        -- 0x00033648 SW
        S.mem[(S.R22 + (40))] = S.R10
        -- 0x0003364c LUI
        S.R15 = 0x24000
        -- 0x00033650 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x00033654 ADDI
        S.R15 = BitAnd((S.R15 + (-528)), 0xFFFFFFFF)
        -- 0x00033658 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x0003365c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033660 JAL
        S.R1 = 0x33664
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33644] = 8

EsoDoom.AotBlocks[0x33664] = function(S)
        -- 0x00033664 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x33664] = 1

EsoDoom.AotBlocks[0x33668] = function(S)
        -- 0x00033668 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0003366c JAL
        S.R1 = 0x33670
        S.pc = 0x52798
        return
end
EsoDoom.AotBlockInsnCounts[0x33668] = 2

EsoDoom.AotBlocks[0x33670] = function(S)
        -- 0x00033670 SUB
        S.R22 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00033674 ANDI
        S.R22 = EsoDoom.BitAnd(S.R22, 0x3)
        -- 0x00033678 BEQ
        if S.R22 == S.R0 then S.pc = 0x336ec else S.pc = 0x3367c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33670] = 3

EsoDoom.AotBlocks[0x3367c] = function(S)
        -- 0x0003367c LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00033680 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033684 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033688 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x0003368c JAL
        S.R1 = 0x33690
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x3367c] = 5

EsoDoom.AotBlocks[0x33690] = function(S)
        -- 0x00033690 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x00033694 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00033698 BEQ
        if S.R10 == S.R0 then S.pc = 0x33a38 else S.pc = 0x3369c end
        return
end
EsoDoom.AotBlockInsnCounts[0x33690] = 3

EsoDoom.AotBlocks[0x3369c] = function(S)
        -- 0x0003369c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000336a0 BEQ
        if S.R22 == S.R23 then S.pc = 0x336ec else S.pc = 0x336a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3369c] = 2

EsoDoom.AotBlocks[0x336a4] = function(S)
        -- 0x000336a4 LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000336a8 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000336ac ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000336b0 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000336b4 JAL
        S.R1 = 0x336b8
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x336a4] = 5

EsoDoom.AotBlocks[0x336b8] = function(S)
        -- 0x000336b8 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000336bc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000336c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x337ac else S.pc = 0x336c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x336b8] = 3

EsoDoom.AotBlocks[0x336c4] = function(S)
        -- 0x000336c4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000336c8 BNE
        if S.R22 ~= S.R15 then S.pc = 0x336ec else S.pc = 0x336cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x336c4] = 2

EsoDoom.AotBlocks[0x336cc] = function(S)
        -- 0x000336cc LW
        S.R13 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000336d0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000336d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000336d8 ADDI
        S.R10 = BitAnd((S.R2 + (15)), 0xFFFFFFFF)
        -- 0x000336dc JAL
        S.R1 = 0x336e0
        S.pc = 0x52778
        return
end
EsoDoom.AotBlockInsnCounts[0x336cc] = 5

EsoDoom.AotBlocks[0x336e0] = function(S)
        -- 0x000336e0 LW
        S.R15 = S.mem[(S.R3 + (-276))] or 0
        -- 0x000336e4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x000336e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x33948 else S.pc = 0x336ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x336e0] = 3

EsoDoom.AotBlocks[0x336ec] = function(S)
        -- 0x000336ec ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000336f0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000336f4 ADDI
        S.R10 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x000336f8 JAL
        S.R1 = 0x336fc
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x336ec] = 4

EsoDoom.AotBlocks[0x336fc] = function(S)
        -- 0x000336fc ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033700 JAL
        S.R1 = 0x33704
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x336fc] = 2

EsoDoom.AotBlocks[0x33704] = function(S)
        -- 0x00033704 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00033708 JAL
        S.R1 = 0x3370c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33704] = 2

EsoDoom.AotBlocks[0x3370c] = function(S)
        -- 0x0003370c SW
        S.mem[(S.R22 + (4))] = S.R10
        -- 0x00033710 JAL
        S.R1 = 0x33714
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3370c] = 2

EsoDoom.AotBlocks[0x33714] = function(S)
        -- 0x00033714 SW
        S.mem[(S.R22 + (8))] = S.R10
        -- 0x00033718 JAL
        S.R1 = 0x3371c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33714] = 2

EsoDoom.AotBlocks[0x3371c] = function(S)
        -- 0x0003371c SW
        S.mem[(S.R22 + (12))] = S.R10
        -- 0x00033720 JAL
        S.R1 = 0x33724
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3371c] = 2

EsoDoom.AotBlocks[0x33724] = function(S)
        -- 0x00033724 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033728 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003372c LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00033730 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033734 SW
        S.mem[(S.R22 + (16))] = S.R15
        -- 0x00033738 JAL
        S.R1 = 0x3373c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33724] = 6

EsoDoom.AotBlocks[0x3373c] = function(S)
        -- 0x0003373c SW
        S.mem[(S.R22 + (20))] = S.R10
        -- 0x00033740 JAL
        S.R1 = 0x33744
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3373c] = 2

EsoDoom.AotBlocks[0x33744] = function(S)
        -- 0x00033744 SW
        S.mem[(S.R22 + (24))] = S.R10
        -- 0x00033748 JAL
        S.R1 = 0x3374c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33744] = 2

EsoDoom.AotBlocks[0x3374c] = function(S)
        -- 0x0003374c SW
        S.mem[(S.R22 + (28))] = S.R10
        -- 0x00033750 JAL
        S.R1 = 0x33754
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3374c] = 2

EsoDoom.AotBlocks[0x33754] = function(S)
        -- 0x00033754 SW
        S.mem[(S.R22 + (32))] = S.R10
        -- 0x00033758 JAL
        S.R1 = 0x3375c
        S.pc = 0x2d5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x33754] = 2

EsoDoom.AotBlocks[0x3375c] = function(S)
        -- 0x0003375c LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x00033760 SW
        S.mem[(S.R22 + (36))] = S.R10
        -- 0x00033764 LUI
        S.R15 = 0x20000
        -- 0x00033768 SW
        S.mem[(S.R14 + (76))] = S.R22
        -- 0x0003376c ADDI
        S.R15 = BitAnd((S.R15 + (-1592)), 0xFFFFFFFF)
        -- 0x00033770 SW
        S.mem[(S.R22 + (8))] = S.R15
        -- 0x00033774 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00033778 JAL
        S.R1 = 0x3377c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x3375c] = 8

EsoDoom.AotBlocks[0x3377c] = function(S)
        -- 0x0003377c JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x3377c] = 1

EsoDoom.AotBlocks[0x33780] = function(S)
        -- 0x00033780 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033784 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033788 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003378c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033790 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00033794 JAL
        S.R1 = 0x33798
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33780] = 6

EsoDoom.AotBlocks[0x33798] = function(S)
        -- 0x00033798 SW
        S.mem[(S.R3 + (-276))] = S.R21
        -- 0x0003379c JAL
        S.pc = 0x32f30
        return
end
EsoDoom.AotBlockInsnCounts[0x33798] = 2

EsoDoom.AotBlocks[0x337a0] = function(S)
        -- 0x000337a0 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000337a4 JAL
        S.R1 = 0x337a8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x337a0] = 2

EsoDoom.AotBlocks[0x337a8] = function(S)
        -- 0x000337a8 JAL
        S.pc = 0x32f10
        return
end
EsoDoom.AotBlockInsnCounts[0x337a8] = 1

EsoDoom.AotBlocks[0x337ac] = function(S)
        -- 0x000337ac LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000337b0 LUI
        S.R10 = 0x69000
        -- 0x000337b4 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000337b8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000337bc ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000337c0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000337c4 JAL
        S.R1 = 0x337c8
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x337ac] = 7

EsoDoom.AotBlocks[0x337c8] = function(S)
        -- 0x000337c8 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000337cc JAL
        S.pc = 0x336c4
        return
end
EsoDoom.AotBlockInsnCounts[0x337c8] = 2

EsoDoom.AotBlocks[0x337d0] = function(S)
        -- 0x000337d0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000337d4 LUI
        S.R10 = 0x69000
        -- 0x000337d8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000337dc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000337e0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000337e4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000337e8 JAL
        S.R1 = 0x337ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x337d0] = 7

EsoDoom.AotBlocks[0x337ec] = function(S)
        -- 0x000337ec SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000337f0 JAL
        S.pc = 0x32fa8
        return
end
EsoDoom.AotBlockInsnCounts[0x337ec] = 2

EsoDoom.AotBlocks[0x337f4] = function(S)
        -- 0x000337f4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000337f8 LUI
        S.R10 = 0x69000
        -- 0x000337fc ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033800 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033804 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033808 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003380c JAL
        S.R1 = 0x33810
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x337f4] = 7

EsoDoom.AotBlocks[0x33810] = function(S)
        -- 0x00033810 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00033814 JAL
        S.pc = 0x33098
        return
end
EsoDoom.AotBlockInsnCounts[0x33810] = 2

EsoDoom.AotBlocks[0x33818] = function(S)
        -- 0x00033818 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003381c LUI
        S.R10 = 0x69000
        -- 0x00033820 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033824 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033828 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003382c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033830 JAL
        S.R1 = 0x33834
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33818] = 7

EsoDoom.AotBlocks[0x33834] = function(S)
        -- 0x00033834 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00033838 JAL
        S.pc = 0x331a0
        return
end
EsoDoom.AotBlockInsnCounts[0x33834] = 2

EsoDoom.AotBlocks[0x3383c] = function(S)
        -- 0x0003383c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033840 LUI
        S.R10 = 0x69000
        -- 0x00033844 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033848 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003384c ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033850 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033854 JAL
        S.R1 = 0x33858
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x3383c] = 7

EsoDoom.AotBlocks[0x33858] = function(S)
        -- 0x00033858 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x0003385c JAL
        S.pc = 0x332a8
        return
end
EsoDoom.AotBlockInsnCounts[0x33858] = 2

EsoDoom.AotBlocks[0x33860] = function(S)
        -- 0x00033860 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033864 LUI
        S.R10 = 0x69000
        -- 0x00033868 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0003386c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033870 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033874 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00033878 JAL
        S.R1 = 0x3387c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33860] = 7

EsoDoom.AotBlocks[0x3387c] = function(S)
        -- 0x0003387c SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x00033880 JAL
        S.pc = 0x333f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3387c] = 2

EsoDoom.AotBlocks[0x33884] = function(S)
        -- 0x00033884 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033888 LUI
        S.R10 = 0x69000
        -- 0x0003388c ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033890 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033894 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033898 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0003389c JAL
        S.R1 = 0x338a0
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33884] = 7

EsoDoom.AotBlocks[0x338a0] = function(S)
        -- 0x000338a0 SW
        S.mem[(S.R3 + (-276))] = S.R23
        -- 0x000338a4 JAL
        S.pc = 0x33558
        return
end
EsoDoom.AotBlockInsnCounts[0x338a0] = 2

EsoDoom.AotBlocks[0x338a8] = function(S)
        -- 0x000338a8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000338ac LUI
        S.R10 = 0x69000
        -- 0x000338b0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000338b4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000338b8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000338bc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000338c0 JAL
        S.R1 = 0x338c4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x338a8] = 7

EsoDoom.AotBlocks[0x338c4] = function(S)
        -- 0x000338c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000338c8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000338cc JAL
        S.pc = 0x331c8
        return
end
EsoDoom.AotBlockInsnCounts[0x338c4] = 3

EsoDoom.AotBlocks[0x338d0] = function(S)
        -- 0x000338d0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000338d4 LUI
        S.R10 = 0x69000
        -- 0x000338d8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000338dc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000338e0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000338e4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000338e8 JAL
        S.R1 = 0x338ec
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x338d0] = 7

EsoDoom.AotBlocks[0x338ec] = function(S)
        -- 0x000338ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000338f0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000338f4 JAL
        S.pc = 0x32fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x338ec] = 3

EsoDoom.AotBlocks[0x338f8] = function(S)
        -- 0x000338f8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000338fc LUI
        S.R10 = 0x69000
        -- 0x00033900 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033904 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033908 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003390c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033910 JAL
        S.R1 = 0x33914
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x338f8] = 7

EsoDoom.AotBlocks[0x33914] = function(S)
        -- 0x00033914 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033918 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003391c JAL
        S.pc = 0x33418
        return
end
EsoDoom.AotBlockInsnCounts[0x33914] = 3

EsoDoom.AotBlocks[0x33920] = function(S)
        -- 0x00033920 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033924 LUI
        S.R10 = 0x69000
        -- 0x00033928 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0003392c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033930 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033934 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033938 JAL
        S.R1 = 0x3393c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33920] = 7

EsoDoom.AotBlocks[0x3393c] = function(S)
        -- 0x0003393c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033940 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033944 JAL
        S.pc = 0x332d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3393c] = 3

EsoDoom.AotBlocks[0x33948] = function(S)
        -- 0x00033948 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003394c LUI
        S.R10 = 0x69000
        -- 0x00033950 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033954 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033958 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x0003395c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033960 JAL
        S.R1 = 0x33964
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33948] = 7

EsoDoom.AotBlocks[0x33964] = function(S)
        -- 0x00033964 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033968 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x0003396c JAL
        S.pc = 0x336ec
        return
end
EsoDoom.AotBlockInsnCounts[0x33964] = 3

EsoDoom.AotBlocks[0x33970] = function(S)
        -- 0x00033970 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033974 LUI
        S.R10 = 0x69000
        -- 0x00033978 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x0003397c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033980 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033984 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033988 JAL
        S.R1 = 0x3398c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33970] = 7

EsoDoom.AotBlocks[0x3398c] = function(S)
        -- 0x0003398c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033990 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033994 JAL
        S.pc = 0x33580
        return
end
EsoDoom.AotBlockInsnCounts[0x3398c] = 3

EsoDoom.AotBlocks[0x33998] = function(S)
        -- 0x00033998 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003399c LUI
        S.R10 = 0x69000
        -- 0x000339a0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000339a4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000339a8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000339ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339b0 JAL
        S.R1 = 0x339b4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33998] = 7

EsoDoom.AotBlocks[0x339b4] = function(S)
        -- 0x000339b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339b8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000339bc JAL
        S.pc = 0x330c0
        return
end
EsoDoom.AotBlockInsnCounts[0x339b4] = 3

EsoDoom.AotBlocks[0x339c0] = function(S)
        -- 0x000339c0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000339c4 LUI
        S.R10 = 0x69000
        -- 0x000339c8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000339cc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000339d0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000339d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339d8 JAL
        S.R1 = 0x339dc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x339c0] = 7

EsoDoom.AotBlocks[0x339dc] = function(S)
        -- 0x000339dc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000339e0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x000339e4 JAL
        S.pc = 0x33604
        return
end
EsoDoom.AotBlockInsnCounts[0x339dc] = 3

EsoDoom.AotBlocks[0x339e8] = function(S)
        -- 0x000339e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000339ec LUI
        S.R10 = 0x69000
        -- 0x000339f0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x000339f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000339f8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x000339fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a00 JAL
        S.R1 = 0x33a04
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x339e8] = 7

EsoDoom.AotBlocks[0x33a04] = function(S)
        -- 0x00033a04 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a08 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a0c JAL
        S.pc = 0x33628
        return
end
EsoDoom.AotBlockInsnCounts[0x33a04] = 3

EsoDoom.AotBlocks[0x33a10] = function(S)
        -- 0x00033a10 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a14 LUI
        S.R10 = 0x69000
        -- 0x00033a18 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033a1c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a20 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a28 JAL
        S.R1 = 0x33a2c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33a10] = 7

EsoDoom.AotBlocks[0x33a2c] = function(S)
        -- 0x00033a2c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a30 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a34 JAL
        S.pc = 0x33530
        return
end
EsoDoom.AotBlockInsnCounts[0x33a2c] = 3

EsoDoom.AotBlocks[0x33a38] = function(S)
        -- 0x00033a38 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a3c LUI
        S.R10 = 0x69000
        -- 0x00033a40 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033a44 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a48 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a4c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a50 JAL
        S.R1 = 0x33a54
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33a38] = 7

EsoDoom.AotBlocks[0x33a54] = function(S)
        -- 0x00033a54 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a58 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a5c JAL
        S.pc = 0x3369c
        return
end
EsoDoom.AotBlockInsnCounts[0x33a54] = 3

EsoDoom.AotBlocks[0x33a60] = function(S)
        -- 0x00033a60 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a64 LUI
        S.R10 = 0x69000
        -- 0x00033a68 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033a6c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a70 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a74 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a78 JAL
        S.R1 = 0x33a7c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33a60] = 7

EsoDoom.AotBlocks[0x33a7c] = function(S)
        -- 0x00033a7c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033a80 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033a84 JAL
        S.pc = 0x33280
        return
end
EsoDoom.AotBlockInsnCounts[0x33a7c] = 3

EsoDoom.AotBlocks[0x33a88] = function(S)
        -- 0x00033a88 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033a8c LUI
        S.R10 = 0x69000
        -- 0x00033a90 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033a94 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033a98 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033a9c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033aa0 JAL
        S.R1 = 0x33aa4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33a88] = 7

EsoDoom.AotBlocks[0x33aa4] = function(S)
        -- 0x00033aa4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033aa8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033aac JAL
        S.pc = 0x333c8
        return
end
EsoDoom.AotBlockInsnCounts[0x33aa4] = 3

EsoDoom.AotBlocks[0x33ab0] = function(S)
        -- 0x00033ab0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033ab4 LUI
        S.R10 = 0x69000
        -- 0x00033ab8 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033abc LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033ac0 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033ac4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033ac8 JAL
        S.R1 = 0x33acc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33ab0] = 7

EsoDoom.AotBlocks[0x33ac4] = function(S)
        -- 0x00033ac4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033ac8 JAL
        S.R1 = 0x33acc
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33ac4] = 2

EsoDoom.AotBlocks[0x33acc] = function(S)
        -- 0x00033acc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033ad0 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033ad4 JAL
        S.pc = 0x33070
        return
end
EsoDoom.AotBlockInsnCounts[0x33acc] = 3

EsoDoom.AotBlocks[0x33ad8] = function(S)
        -- 0x00033ad8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033adc LUI
        S.R10 = 0x69000
        -- 0x00033ae0 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033ae4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033ae8 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033aec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033af0 JAL
        S.R1 = 0x33af4
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33ad8] = 7

EsoDoom.AotBlocks[0x33af4] = function(S)
        -- 0x00033af4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033af8 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033afc JAL
        S.pc = 0x33178
        return
end
EsoDoom.AotBlockInsnCounts[0x33af4] = 3

EsoDoom.AotBlocks[0x33b00] = function(S)
        -- 0x00033b00 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00033b04 LUI
        S.R10 = 0x69000
        -- 0x00033b08 ADDI
        S.R10 = BitAnd((S.R10 + (1884)), 0xFFFFFFFF)
        -- 0x00033b0c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00033b10 ADDI
        S.R12 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00033b14 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b18 JAL
        S.R1 = 0x33b1c
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x33b00] = 7

EsoDoom.AotBlocks[0x33b1c] = function(S)
        -- 0x00033b1c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b20 SW
        S.mem[(S.R3 + (-276))] = S.R15
        -- 0x00033b24 JAL
        S.pc = 0x32f80
        return
end
EsoDoom.AotBlockInsnCounts[0x33b1c] = 3

EsoDoom.AotBlocks[0x33b28] = function(S)
        -- 0x00033b28 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00033b2c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00033b30 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00033b34 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00033b38 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00033b3c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033b40 JAL
        S.R1 = 0x33b44
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x33b28] = 7

EsoDoom.AotBlocks[0x33b44] = function(S)
        -- 0x00033b44 LUI
        S.R15 = 0xaaaab000
        -- 0x00033b48 ADDI
        S.R15 = BitAnd((S.R15 + (-1365)), 0xFFFFFFFF)
        -- 0x00033b4c MULHU
        S.R15 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x00033b50 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033b54 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033b58 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00033b5c SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00033b60 SW
        S.mem[(S.R3 + (-180))] = S.R15
        -- 0x00033b64 JAL
        S.R1 = 0x33b68
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x33b44] = 9

EsoDoom.AotBlocks[0x33b68] = function(S)
        -- 0x00033b68 LW
        S.R12 = S.mem[(S.R3 + (-180))] or 0
        -- 0x00033b6c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033b70 SW
        S.mem[(S.R3 + (-184))] = S.R10
        -- 0x00033b74 SLLI
        S.R12 = BitAnd((S.R12 * 32), 0xFFFFFFFF)
        -- 0x00033b78 JAL
        S.R1 = 0x33b7c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x33b68] = 5

EsoDoom.AotBlocks[0x33b7c] = function(S)
        -- 0x00033b7c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033b80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033b84 JAL
        S.R1 = 0x33b88
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x33b7c] = 3

EsoDoom.AotBlocks[0x33b88] = function(S)
        -- 0x00033b88 LW
        S.R13 = S.mem[(S.R3 + (-180))] or 0
        -- 0x00033b8c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33d5c else S.pc = 0x33b90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33b88] = 2

EsoDoom.AotBlocks[0x33b90] = function(S)
        -- 0x00033b90 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00033b94 LUI
        S.R15 = 0x49a000
        -- 0x00033b98 LUI
        S.R24 = 0x49a000
        -- 0x00033b9c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00033ba0 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00033ba4 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00033ba8 LW
        S.R19 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00033bac SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00033bb0 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00033bb4 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00033bb8 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00033bbc SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00033bc0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033bc4 ADDI
        S.R24 = BitAnd((S.R24 + (-332)), 0xFFFFFFFF)
        -- 0x00033bc8 ADDI
        S.R27 = BitAnd((S.R15 + (-328)), 0xFFFFFFFF)
        -- 0x00033bcc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033bd0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033bd4 JAL
        S.pc = 0x33c08
        return
end
EsoDoom.AotBlockInsnCounts[0x33b90] = 18

EsoDoom.AotBlocks[0x33bd8] = function(S)
        -- 0x00033bd8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00033bdc LW
        S.R11 = S.mem[(S.R3 + (-220))] or 0
        -- 0x00033be0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00033be4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00033be8 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00033bec BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33d18 else S.pc = 0x33bf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33bd8] = 6

EsoDoom.AotBlocks[0x33bf0] = function(S)
        -- 0x00033bf0 LW
        S.R11 = S.mem[(S.R12 + (16))] or 0
        -- 0x00033bf4 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033bf8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033bfc ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033c00 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033c04 BGE
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33d38 else S.pc = 0x33c08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33bf0] = 6

EsoDoom.AotBlocks[0x33bf4] = function(S)
        -- 0x00033bf4 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033bf8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033bfc ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033c00 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033c04 BGE
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33d38 else S.pc = 0x33c08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33bf4] = 5

EsoDoom.AotBlocks[0x33c08] = function(S)
        -- 0x00033c08 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c0c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c10 LW
        S.R10 = S.mem[(S.R3 + (-176))] or 0
        -- 0x00033c14 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033c18 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033c1c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033c20 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033c24 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033c28 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00033c2c LW
        S.R14 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00033c30 LW
        S.R12 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00033c34 SW
        S.mem[(S.R19 + (0))] = S.R15
        -- 0x00033c38 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c3c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c40 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033c44 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033c48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00033c4c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033c50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033c54 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033c58 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00033c5c SW
        S.mem[(S.R19 + (4))] = S.R10
        -- 0x00033c60 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c64 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033c6c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033c70 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033c74 SW
        S.mem[(S.R19 + (12))] = S.R15
        -- 0x00033c78 LBU
        do local a = S.R8 + (11); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c7c LBU
        do local a = S.R8 + (10); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c80 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033c84 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033c88 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033c8c SW
        S.mem[(S.R19 + (8))] = S.R15
        -- 0x00033c90 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c94 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033c98 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033c9c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00033ca0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033ca4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00033ca8 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00033cac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00033cb0 SW
        S.mem[(S.R19 + (20))] = S.R15
        -- 0x00033cb4 LBU
        do local a = S.R8 + (9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033cb8 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033cbc LHU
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
        -- 0x00033cc0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00033cc4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00033cc8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00033ccc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00033cd0 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033cd4 ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00033cd8 LH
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
        -- 0x00033cdc XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00033ce0 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033ce4 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00033ce8 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00033cec SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00033cf0 ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00033cf4 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x00033cf8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033cfc ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x4)
        -- 0x00033d00 SW
        S.mem[(S.R19 + (16))] = S.R10
        -- 0x00033d04 SW
        S.mem[(S.R19 + (24))] = S.R17
        -- 0x00033d08 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00033d0c BEQ
        if S.R16 == S.R0 then S.pc = 0x33bf4 else S.pc = 0x33d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33c08] = 66

EsoDoom.AotBlocks[0x33ce4] = function(S)
        -- 0x00033ce4 SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00033ce8 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00033cec SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00033cf0 ADD
        S.R10 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00033cf4 LW
        S.R17 = S.mem[(S.R10 + (16))] or 0
        -- 0x00033cf8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00033cfc ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x4)
        -- 0x00033d00 SW
        S.mem[(S.R19 + (16))] = S.R10
        -- 0x00033d04 SW
        S.mem[(S.R19 + (24))] = S.R17
        -- 0x00033d08 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00033d0c BEQ
        if S.R16 == S.R0 then S.pc = 0x33bf4 else S.pc = 0x33d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33ce4] = 11

EsoDoom.AotBlocks[0x33d04] = function(S)
        -- 0x00033d04 SW
        S.mem[(S.R19 + (24))] = S.R17
        -- 0x00033d08 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00033d0c BEQ
        if S.R16 == S.R0 then S.pc = 0x33bf4 else S.pc = 0x33d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33d04] = 3

EsoDoom.AotBlocks[0x33d10] = function(S)
        -- 0x00033d10 LH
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
        -- 0x00033d14 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33bd8 else S.pc = 0x33d18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33d10] = 2

EsoDoom.AotBlocks[0x33d18] = function(S)
        -- 0x00033d18 LW
        S.R15 = S.mem[(S.R3 + (-268))] or 0
        -- 0x00033d1c BEQ
        if S.R15 == S.R0 then S.pc = 0x33d78 else S.pc = 0x33d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33d18] = 2

EsoDoom.AotBlocks[0x33d20] = function(S)
        -- 0x00033d20 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033d24 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033d28 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033d2c ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033d30 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033d34 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x33c08 else S.pc = 0x33d38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33d20] = 6

EsoDoom.AotBlocks[0x33d24] = function(S)
        -- 0x00033d24 SW
        S.mem[(S.R19 + (28))] = S.R11
        -- 0x00033d28 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033d2c ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x00033d30 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033d34 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x33c08 else S.pc = 0x33d38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33d24] = 5

EsoDoom.AotBlocks[0x33d38] = function(S)
        -- 0x00033d38 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00033d3c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00033d40 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00033d44 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00033d48 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00033d4c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00033d50 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00033d54 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00033d58 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00033d5c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00033d60 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00033d64 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033d68 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033d6c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00033d70 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00033d74 JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x33d38] = 16

EsoDoom.AotBlocks[0x33d5c] = function(S)
        -- 0x00033d5c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00033d60 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00033d64 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033d68 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033d6c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00033d70 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00033d74 JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x33d5c] = 7

EsoDoom.AotBlocks[0x33d78] = function(S)
        -- 0x00033d78 ADDI
        S.R12 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033d7c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033d80 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033d84 JAL
        S.R1 = 0x33d88
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x33d78] = 4

EsoDoom.AotBlocks[0x33d88] = function(S)
        -- 0x00033d88 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033d8c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00033d90 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033d94 JAL
        S.R1 = 0x33d98
        S.pc = 0x1bd40
        return
end
EsoDoom.AotBlockInsnCounts[0x33d88] = 4

EsoDoom.AotBlocks[0x33d98] = function(S)
        -- 0x00033d98 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00033d9c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00033da0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00033da4 JAL
        S.R1 = 0x33da8
        S.pc = 0x1bd40
        return
end
EsoDoom.AotBlockInsnCounts[0x33d98] = 4

EsoDoom.AotBlocks[0x33da8] = function(S)
        -- 0x00033da8 LW
        S.R13 = S.mem[(S.R3 + (-180))] or 0
        -- 0x00033dac SW
        S.mem[(S.R3 + (-268))] = S.R18
        -- 0x00033db0 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00033db4 JAL
        S.pc = 0x33d24
        return
end
EsoDoom.AotBlockInsnCounts[0x33da8] = 4

EsoDoom.AotBlocks[0x33db8] = function(S)
        -- 0x00033db8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00033dbc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00033dc0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00033dc4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00033dc8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00033dcc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00033dd0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033dd4 JAL
        S.R1 = 0x33dd8
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x33db8] = 8

EsoDoom.AotBlocks[0x33dd8] = function(S)
        -- 0x00033dd8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00033ddc SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00033de0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033de4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033de8 SW
        S.mem[(S.R3 + (-196))] = S.R15
        -- 0x00033dec JAL
        S.R1 = 0x33df0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x33dd8] = 6

EsoDoom.AotBlocks[0x33df0] = function(S)
        -- 0x00033df0 SW
        S.mem[(S.R3 + (-200))] = S.R10
        -- 0x00033df4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033df8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033dfc JAL
        S.R1 = 0x33e00
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x33df0] = 4

EsoDoom.AotBlocks[0x33e00] = function(S)
        -- 0x00033e00 LW
        S.R12 = S.mem[(S.R3 + (-196))] or 0
        -- 0x00033e04 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033e08 LW
        S.R10 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00033e0c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033e10 SLLI
        S.R12 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00033e14 JAL
        S.R1 = 0x33e18
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x33e00] = 6

EsoDoom.AotBlocks[0x33e18] = function(S)
        -- 0x00033e18 LW
        S.R11 = S.mem[(S.R3 + (-196))] or 0
        -- 0x00033e1c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33e60 else S.pc = 0x33e20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33e18] = 2

EsoDoom.AotBlocks[0x33e20] = function(S)
        -- 0x00033e20 LW
        S.R14 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00033e24 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033e28 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e2c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e30 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00033e34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033e38 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033e3c SH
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
        -- 0x00033e40 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e44 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e48 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033e4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033e50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033e54 SH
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
        -- 0x00033e58 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033e5c BNE
        if S.R13 ~= S.R11 then S.pc = 0x33e28 else S.pc = 0x33e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33e20] = 16

EsoDoom.AotBlocks[0x33e28] = function(S)
        -- 0x00033e28 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e2c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e30 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00033e34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033e38 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033e3c SH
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
        -- 0x00033e40 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e44 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033e48 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00033e4c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033e50 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00033e54 SH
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
        -- 0x00033e58 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033e5c BNE
        if S.R13 ~= S.R11 then S.pc = 0x33e28 else S.pc = 0x33e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x33e28] = 14

EsoDoom.AotBlocks[0x33e60] = function(S)
        -- 0x00033e60 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00033e64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00033e68 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00033e6c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00033e70 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00033e74 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033e78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00033e7c JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x33e60] = 8

EsoDoom.AotBlocks[0x33e80] = function(S)
        -- 0x00033e80 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00033e84 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00033e88 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00033e8c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00033e90 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00033e94 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00033e98 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033e9c JAL
        S.R1 = 0x33ea0
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x33e80] = 8

EsoDoom.AotBlocks[0x33ea0] = function(S)
        -- 0x00033ea0 LUI
        S.R15 = 0x4ec4f000
        -- 0x00033ea4 ADDI
        S.R15 = BitAnd((S.R15 + (-945)), 0xFFFFFFFF)
        -- 0x00033ea8 MULHU
        S.R15 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x00033eac ADDI
        S.R8 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00033eb0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033eb4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033eb8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00033ebc MUL
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033ec0 SW
        S.mem[(S.R3 + (-188))] = S.R15
        -- 0x00033ec4 JAL
        S.R1 = 0x33ec8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x33ea0] = 10

EsoDoom.AotBlocks[0x33ec8] = function(S)
        -- 0x00033ec8 LW
        S.R12 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00033ecc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033ed0 SW
        S.mem[(S.R3 + (-192))] = S.R10
        -- 0x00033ed4 MUL
        do local a = S.R12; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033ed8 JAL
        S.R1 = 0x33edc
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x33ec8] = 5

EsoDoom.AotBlocks[0x33edc] = function(S)
        -- 0x00033edc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00033ee0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00033ee4 JAL
        S.R1 = 0x33ee8
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x33edc] = 3

EsoDoom.AotBlocks[0x33ee8] = function(S)
        -- 0x00033ee8 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00033eec BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x33fa0 else S.pc = 0x33ef0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33ee8] = 2

EsoDoom.AotBlocks[0x33ef0] = function(S)
        -- 0x00033ef0 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00033ef4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00033ef8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033efc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033f00 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f04 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f08 ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033f0c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f10 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033f14 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033f18 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x00033f1c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f20 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f24 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033f28 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033f30 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033f34 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00033f38 JAL
        S.R1 = 0x33f3c
        S.pc = 0x3acb0
        return
end
EsoDoom.AotBlockInsnCounts[0x33ef0] = 19

EsoDoom.AotBlocks[0x33f00] = function(S)
        -- 0x00033f00 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f04 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f08 ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00033f0c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f10 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033f14 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033f18 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x00033f1c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f20 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f24 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00033f28 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00033f30 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00033f34 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00033f38 JAL
        S.R1 = 0x33f3c
        S.pc = 0x3acb0
        return
end
EsoDoom.AotBlockInsnCounts[0x33f00] = 15

EsoDoom.AotBlocks[0x33f3c] = function(S)
        -- 0x00033f3c SH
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
        -- 0x00033f40 ADDI
        S.R10 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00033f44 JAL
        S.R1 = 0x33f48
        S.pc = 0x3acb0
        return
end
EsoDoom.AotBlockInsnCounts[0x33f3c] = 3

EsoDoom.AotBlocks[0x33f48] = function(S)
        -- 0x00033f48 SH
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
        -- 0x00033f4c LBU
        do local a = S.R8 + (21); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f50 LBU
        do local a = S.R8 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f54 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00033f58 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00033f60 SH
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
        -- 0x00033f64 LBU
        do local a = S.R8 + (23); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f68 LBU
        do local a = S.R8 + (22); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f6c ADDI
        S.R9 = BitAnd((S.R9 + (88)), 0xFFFFFFFF)
        -- 0x00033f70 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f74 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00033f78 SH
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
        -- 0x00033f7c LBU
        do local a = S.R8 + (25); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f80 LBU
        do local a = S.R8 + (24); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00033f84 SW
        S.mem[(S.R9 + (-16))] = S.R0
        -- 0x00033f88 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00033f8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00033f90 SH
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
        -- 0x00033f94 ADDI
        S.R8 = BitAnd((S.R8 + (26)), 0xFFFFFFFF)
        -- 0x00033f98 BLT
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x33f00 else S.pc = 0x33f9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x33f48] = 21

EsoDoom.AotBlocks[0x33f9c] = function(S)
        -- 0x00033f9c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00033fa0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00033fa4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00033fa8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033fac LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00033fb0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00033fb4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00033fb8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00033fbc JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x33f9c] = 9

EsoDoom.AotBlocks[0x33fa0] = function(S)
        -- 0x00033fa0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00033fa4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00033fa8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00033fac LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00033fb0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00033fb4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00033fb8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00033fbc JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x33fa0] = 8

EsoDoom.AotBlocks[0x33fc0] = function(S)
        -- 0x00033fc0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00033fc4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00033fc8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00033fcc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00033fd0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00033fd4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00033fd8 JAL
        S.R1 = 0x33fdc
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x33fc0] = 7

EsoDoom.AotBlocks[0x33fdc] = function(S)
        -- 0x00033fdc LUI
        S.R14 = 0x24925000
        -- 0x00033fe0 ADDI
        S.R14 = BitAnd((S.R14 + (-1755)), 0xFFFFFFFF)
        -- 0x00033fe4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00033fe8 MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x00033fec ADDI
        S.R10 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00033ff0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00033ff4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00033ff8 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00033ffc SW
        S.mem[(S.R3 + (-204))] = S.R15
        -- 0x00034000 JAL
        S.R1 = 0x34004
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x33fdc] = 10

EsoDoom.AotBlocks[0x34000] = function(S)
        -- 0x00034000 JAL
        S.R1 = 0x34004
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x34000] = 1

EsoDoom.AotBlocks[0x34004] = function(S)
        -- 0x00034004 SW
        S.mem[(S.R3 + (-208))] = S.R10
        -- 0x00034008 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003400c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034010 JAL
        S.R1 = 0x34014
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x34004] = 4

EsoDoom.AotBlocks[0x34014] = function(S)
        -- 0x00034014 LW
        S.R15 = S.mem[(S.R3 + (-204))] or 0
        -- 0x00034018 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34180 else S.pc = 0x3401c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34014] = 2

EsoDoom.AotBlocks[0x3401c] = function(S)
        -- 0x0003401c LW
        S.R15 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00034020 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034024 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034028 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003402c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034030 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034034 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034038 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003403c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00034040 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034044 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034048 ADDI
        S.R15 = BitAnd((S.R15 + (52)), 0xFFFFFFFF)
        -- 0x0003404c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034050 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034054 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034058 SW
        S.mem[(S.R15 + (-48))] = S.R14
        -- 0x0003405c LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034060 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034064 ADDI
        S.R10 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x00034068 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003406c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034070 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034074 SW
        S.mem[(S.R15 + (-44))] = S.R14
        -- 0x00034078 LBU
        do local a = S.R10 + (-21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003407c LBU
        do local a = S.R10 + (-22); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034080 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034084 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034088 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003408c SW
        S.mem[(S.R15 + (-40))] = S.R14
        -- 0x00034090 LBU
        do local a = S.R10 + (-3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034094 LBU
        do local a = S.R10 + (-4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034098 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003409c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340a0 SH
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
        -- 0x000340a4 LBU
        do local a = S.R10 + (-19); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340a8 LBU
        do local a = S.R10 + (-20); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340ac SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340b0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340b4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000340b8 SW
        S.mem[(S.R15 + (-36))] = S.R14
        -- 0x000340bc LBU
        do local a = S.R10 + (-17); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340c0 LBU
        do local a = S.R10 + (-18); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340c4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340c8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340cc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000340d0 SW
        S.mem[(S.R15 + (-32))] = S.R14
        -- 0x000340d4 LBU
        do local a = S.R10 + (-15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340d8 LBU
        do local a = S.R10 + (-16); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340dc SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340e0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340e4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000340e8 SW
        S.mem[(S.R15 + (-28))] = S.R14
        -- 0x000340ec LBU
        do local a = S.R10 + (-13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340f0 LBU
        do local a = S.R10 + (-14); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340f4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340f8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340fc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034100 SW
        S.mem[(S.R15 + (-24))] = S.R14
        -- 0x00034104 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034108 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003410c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034110 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034114 SH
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
        -- 0x00034118 LBU
        do local a = S.R10 + (-11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003411c LBU
        do local a = S.R10 + (-12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034120 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034124 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034128 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003412c SW
        S.mem[(S.R15 + (-20))] = S.R14
        -- 0x00034130 LBU
        do local a = S.R10 + (-9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034134 LBU
        do local a = S.R10 + (-10); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034138 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003413c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034140 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034144 SW
        S.mem[(S.R15 + (-16))] = S.R14
        -- 0x00034148 LBU
        do local a = S.R10 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003414c LBU
        do local a = S.R10 + (-8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034150 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034154 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034158 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003415c SW
        S.mem[(S.R15 + (-12))] = S.R14
        -- 0x00034160 LBU
        do local a = S.R10 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034164 LBU
        do local a = S.R10 + (-6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034168 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003416c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034170 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034174 SW
        S.mem[(S.R15 + (-8))] = S.R14
        -- 0x00034178 LW
        S.R14 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003417c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34024 else S.pc = 0x34180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3401c] = 89

EsoDoom.AotBlocks[0x34024] = function(S)
        -- 0x00034024 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034028 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003402c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034030 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034034 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034038 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003403c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00034040 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034044 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034048 ADDI
        S.R15 = BitAnd((S.R15 + (52)), 0xFFFFFFFF)
        -- 0x0003404c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034050 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034054 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034058 SW
        S.mem[(S.R15 + (-48))] = S.R14
        -- 0x0003405c LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034060 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034064 ADDI
        S.R10 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x00034068 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003406c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034070 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034074 SW
        S.mem[(S.R15 + (-44))] = S.R14
        -- 0x00034078 LBU
        do local a = S.R10 + (-21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003407c LBU
        do local a = S.R10 + (-22); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034080 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034084 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034088 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003408c SW
        S.mem[(S.R15 + (-40))] = S.R14
        -- 0x00034090 LBU
        do local a = S.R10 + (-3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034094 LBU
        do local a = S.R10 + (-4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034098 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003409c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340a0 SH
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
        -- 0x000340a4 LBU
        do local a = S.R10 + (-19); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340a8 LBU
        do local a = S.R10 + (-20); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340ac SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340b0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340b4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000340b8 SW
        S.mem[(S.R15 + (-36))] = S.R14
        -- 0x000340bc LBU
        do local a = S.R10 + (-17); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340c0 LBU
        do local a = S.R10 + (-18); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340c4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340c8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340cc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000340d0 SW
        S.mem[(S.R15 + (-32))] = S.R14
        -- 0x000340d4 LBU
        do local a = S.R10 + (-15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340d8 LBU
        do local a = S.R10 + (-16); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340dc SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340e0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340e4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000340e8 SW
        S.mem[(S.R15 + (-28))] = S.R14
        -- 0x000340ec LBU
        do local a = S.R10 + (-13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340f0 LBU
        do local a = S.R10 + (-14); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000340f4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000340f8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000340fc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034100 SW
        S.mem[(S.R15 + (-24))] = S.R14
        -- 0x00034104 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034108 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003410c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034110 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034114 SH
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
        -- 0x00034118 LBU
        do local a = S.R10 + (-11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003411c LBU
        do local a = S.R10 + (-12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034120 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034124 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034128 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003412c SW
        S.mem[(S.R15 + (-20))] = S.R14
        -- 0x00034130 LBU
        do local a = S.R10 + (-9); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034134 LBU
        do local a = S.R10 + (-10); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034138 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003413c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034140 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034144 SW
        S.mem[(S.R15 + (-16))] = S.R14
        -- 0x00034148 LBU
        do local a = S.R10 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003414c LBU
        do local a = S.R10 + (-8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034150 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034154 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034158 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003415c SW
        S.mem[(S.R15 + (-12))] = S.R14
        -- 0x00034160 LBU
        do local a = S.R10 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034164 LBU
        do local a = S.R10 + (-6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034168 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003416c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034170 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034174 SW
        S.mem[(S.R15 + (-8))] = S.R14
        -- 0x00034178 LW
        S.R14 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003417c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34024 else S.pc = 0x34180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34024] = 87

EsoDoom.AotBlocks[0x34134] = function(S)
        -- 0x00034134 LBU
        do local a = S.R10 + (-10); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034138 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003413c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034140 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034144 SW
        S.mem[(S.R15 + (-16))] = S.R14
        -- 0x00034148 LBU
        do local a = S.R10 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003414c LBU
        do local a = S.R10 + (-8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034150 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034154 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034158 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003415c SW
        S.mem[(S.R15 + (-12))] = S.R14
        -- 0x00034160 LBU
        do local a = S.R10 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034164 LBU
        do local a = S.R10 + (-6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034168 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003416c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00034170 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034174 SW
        S.mem[(S.R15 + (-8))] = S.R14
        -- 0x00034178 LW
        S.R14 = S.mem[(S.R3 + (-204))] or 0
        -- 0x0003417c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34024 else S.pc = 0x34180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34134] = 19

EsoDoom.AotBlocks[0x34180] = function(S)
        -- 0x00034180 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034184 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034188 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003418c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034190 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00034194 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00034198 JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x34180] = 7

EsoDoom.AotBlocks[0x3419c] = function(S)
        -- 0x0003419c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000341a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000341a4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000341a8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000341ac SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000341b0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000341b4 JAL
        S.R1 = 0x341b8
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3419c] = 7

EsoDoom.AotBlocks[0x341b8] = function(S)
        -- 0x000341b8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000341bc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000341c0 JAL
        S.R1 = 0x341c4
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x341b8] = 3

EsoDoom.AotBlocks[0x341c4] = function(S)
        -- 0x000341c4 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000341c8 BGEU
        if S.R15 >= S.R10 then S.pc = 0x342c4 else S.pc = 0x341cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x341c4] = 2

EsoDoom.AotBlocks[0x341cc] = function(S)
        -- 0x000341cc LUI
        S.R15 = 0xccccd000
        -- 0x000341d0 ADDI
        S.R15 = BitAnd((S.R15 + (-819)), 0xFFFFFFFF)
        -- 0x000341d4 MULHU
        S.R10 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x000341d8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000341dc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000341e0 LUI
        S.R19 = 0x3100000
        -- 0x000341e4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000341e8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000341ec SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000341f0 ADDI
        S.R19 = BitAnd((S.R19 + (191)), 0xFFFFFFFF)
        -- 0x000341f4 ADDI
        S.R18 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000341f8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 3), 0xFFFFFFFF)
        -- 0x000341fc SLLI
        S.R9 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00034200 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00034204 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00034208 ADDI
        S.R20 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0003420c ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00034210 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034214 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034218 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0003421c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034220 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034224 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034228 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0003422c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034230 BEQ
        if S.R14 == S.R18 then S.pc = 0x34250 else S.pc = 0x34234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x341cc] = 26

EsoDoom.AotBlocks[0x34210] = function(S)
        -- 0x00034210 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034214 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034218 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0003421c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034220 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034224 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034228 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0003422c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034230 BEQ
        if S.R14 == S.R18 then S.pc = 0x34250 else S.pc = 0x34234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34210] = 9

EsoDoom.AotBlocks[0x34234] = function(S)
        -- 0x00034234 ADDI
        S.R14 = BitAnd((S.R15 + (-64)), 0xFFFFFFFF)
        -- 0x00034238 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003423c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00034240 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00034244 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00034248 BLTU
        if S.R20 < S.R14 then S.pc = 0x34250 else S.pc = 0x3424c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34234] = 6

EsoDoom.AotBlocks[0x3424c] = function(S)
        -- 0x0003424c BNE
        if S.R13 ~= S.R0 then S.pc = 0x342b0 else S.pc = 0x34250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3424c] = 1

EsoDoom.AotBlocks[0x34250] = function(S)
        -- 0x00034250 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034254 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034258 ADDI
        S.R8 = BitAnd((S.R8 + (10)), 0xFFFFFFFF)
        -- 0x0003425c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034260 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00034264 SH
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
        -- 0x00034268 LBU
        do local a = S.R8 + (-7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003426c LBU
        do local a = S.R8 + (-8); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034270 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00034274 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00034278 SH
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
        -- 0x0003427c LBU
        do local a = S.R8 + (-5); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034280 LBU
        do local a = S.R8 + (-6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034284 SH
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
        -- 0x00034288 SLLI
        S.R15 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003428c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00034290 SH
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
        -- 0x00034294 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034298 LBU
        do local a = S.R8 + (-2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003429c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000342a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000342a4 SH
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
        -- 0x000342a8 JAL
        S.R1 = 0x342ac
        S.pc = 0x2acd0
        return
end
EsoDoom.AotBlockInsnCounts[0x34250] = 23

EsoDoom.AotBlocks[0x342ac] = function(S)
        -- 0x000342ac BNE
        if S.R9 ~= S.R8 then S.pc = 0x34210 else S.pc = 0x342b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x342ac] = 1

EsoDoom.AotBlocks[0x342b0] = function(S)
        -- 0x000342b0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000342b4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000342b8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000342bc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000342c0 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000342c4 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000342c8 JAL
        S.R1 = 0x342cc
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x342b0] = 7

EsoDoom.AotBlocks[0x342c4] = function(S)
        -- 0x000342c4 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000342c8 JAL
        S.R1 = 0x342cc
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x342c4] = 2

EsoDoom.AotBlocks[0x342cc] = function(S)
        -- 0x000342cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000342d0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000342d4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000342d8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000342dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x342cc] = 5

EsoDoom.AotBlocks[0x342e0] = function(S)
        -- 0x000342e0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000342e4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000342e8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000342ec SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000342f0 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000342f4 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000342f8 JAL
        S.R1 = 0x342fc
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x342e0] = 7

EsoDoom.AotBlocks[0x342fc] = function(S)
        -- 0x000342fc LUI
        S.R14 = 0x92492000
        -- 0x00034300 ADDI
        S.R14 = BitAnd((S.R14 + (1171)), 0xFFFFFFFF)
        -- 0x00034304 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00034308 MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x0003430c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034310 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034314 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00034318 SLLI
        S.R10 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003431c SW
        S.mem[(S.R3 + (-212))] = S.R15
        -- 0x00034320 JAL
        S.R1 = 0x34324
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x342fc] = 10

EsoDoom.AotBlocks[0x34300] = function(S)
        -- 0x00034300 ADDI
        S.R14 = BitAnd((S.R14 + (1171)), 0xFFFFFFFF)
        -- 0x00034304 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00034308 MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x0003430c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034310 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034314 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00034318 SLLI
        S.R10 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003431c SW
        S.mem[(S.R3 + (-212))] = S.R15
        -- 0x00034320 JAL
        S.R1 = 0x34324
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x34300] = 9

EsoDoom.AotBlocks[0x34324] = function(S)
        -- 0x00034324 LW
        S.R12 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00034328 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003432c SW
        S.mem[(S.R3 + (-216))] = S.R10
        -- 0x00034330 SLLI
        S.R12 = BitAnd((S.R12 * 64), 0xFFFFFFFF)
        -- 0x00034334 JAL
        S.R1 = 0x34338
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x34324] = 5

EsoDoom.AotBlocks[0x34338] = function(S)
        -- 0x00034338 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0003433c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034340 JAL
        S.R1 = 0x34344
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x34338] = 3

EsoDoom.AotBlocks[0x34344] = function(S)
        -- 0x00034344 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00034348 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34524 else S.pc = 0x3434c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34344] = 2

EsoDoom.AotBlocks[0x3434c] = function(S)
        -- 0x0003434c LW
        S.R8 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00034350 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00034354 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00034358 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003435c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00034360 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00034364 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00034368 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003436c SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00034370 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034374 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034378 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003437c ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00034380 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034384 LBU
        do local a = S.R9 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034388 LW
        S.R26 = S.mem[(S.R3 + (-176))] or 0
        -- 0x0003438c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034390 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034394 SH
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
        -- 0x00034398 LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003439c LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343a0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343a4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343a8 SH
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
        -- 0x000343ac LBU
        do local a = S.R9 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343b0 LBU
        do local a = S.R9 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343b4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343bc SH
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
        -- 0x000343c0 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343c4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343c8 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x000343cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000343d0 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000343d4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000343d8 SLLI
        S.R18 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x000343dc ADD
        S.R18 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x000343e0 SW
        S.mem[(S.R8 + (0))] = S.R18
        -- 0x000343e4 LBU
        do local a = S.R9 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343e8 LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343ec LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x000343f0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343f4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343f8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000343fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034400 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00034404 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00034408 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x0003440c SW
        S.mem[(S.R8 + (4))] = S.R26
        -- 0x00034410 SUB
        S.R11 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x00034414 SW
        S.mem[(S.R8 + (8))] = S.R11
        -- 0x00034418 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x0003441c LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034420 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034424 SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x00034428 BNE
        if S.R11 ~= S.R0 then S.pc = 0x344ec else S.pc = 0x3442c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3434c] = 56

EsoDoom.AotBlocks[0x34380] = function(S)
        -- 0x00034380 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034384 LBU
        do local a = S.R9 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034388 LW
        S.R26 = S.mem[(S.R3 + (-176))] or 0
        -- 0x0003438c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034390 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034394 SH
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
        -- 0x00034398 LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003439c LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343a0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343a4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343a8 SH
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
        -- 0x000343ac LBU
        do local a = S.R9 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343b0 LBU
        do local a = S.R9 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343b4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343bc SH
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
        -- 0x000343c0 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343c4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343c8 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x000343cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000343d0 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000343d4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000343d8 SLLI
        S.R18 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x000343dc ADD
        S.R18 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x000343e0 SW
        S.mem[(S.R8 + (0))] = S.R18
        -- 0x000343e4 LBU
        do local a = S.R9 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343e8 LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343ec LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x000343f0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343f4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343f8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000343fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034400 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00034404 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00034408 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x0003440c SW
        S.mem[(S.R8 + (4))] = S.R26
        -- 0x00034410 SUB
        S.R11 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x00034414 SW
        S.mem[(S.R8 + (8))] = S.R11
        -- 0x00034418 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x0003441c LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034420 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034424 SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x00034428 BNE
        if S.R11 ~= S.R0 then S.pc = 0x344ec else S.pc = 0x3442c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34380] = 43

EsoDoom.AotBlocks[0x343e8] = function(S)
        -- 0x000343e8 LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000343ec LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x000343f0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000343f4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000343f8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000343fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034400 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00034404 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00034408 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x0003440c SW
        S.mem[(S.R8 + (4))] = S.R26
        -- 0x00034410 SUB
        S.R11 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x00034414 SW
        S.mem[(S.R8 + (8))] = S.R11
        -- 0x00034418 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x0003441c LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034420 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00034424 SW
        S.mem[(S.R8 + (12))] = S.R10
        -- 0x00034428 BNE
        if S.R11 ~= S.R0 then S.pc = 0x344ec else S.pc = 0x3442c end
        return
end
EsoDoom.AotBlockInsnCounts[0x343e8] = 17

EsoDoom.AotBlocks[0x3442c] = function(S)
        -- 0x0003442c SW
        S.mem[(S.R8 + (44))] = S.R25
        -- 0x00034430 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34440 else S.pc = 0x34434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3442c] = 2

EsoDoom.AotBlocks[0x34430] = function(S)
        -- 0x00034430 BGE
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34440 else S.pc = 0x34434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34430] = 1

EsoDoom.AotBlocks[0x34434] = function(S)
        -- 0x00034434 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00034438 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0003443c ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00034440 SW
        S.mem[(S.R8 + (40))] = S.R16
        -- 0x00034444 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x00034448 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34458 else S.pc = 0x3444c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34434] = 6

EsoDoom.AotBlocks[0x34440] = function(S)
        -- 0x00034440 SW
        S.mem[(S.R8 + (40))] = S.R16
        -- 0x00034444 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x00034448 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34458 else S.pc = 0x3444c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34440] = 3

EsoDoom.AotBlocks[0x3444c] = function(S)
        -- 0x0003444c ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00034450 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00034454 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00034458 SW
        S.mem[(S.R8 + (28))] = S.R14
        -- 0x0003445c SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00034460 LBU
        do local a = S.R9 + (11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034464 LBU
        do local a = S.R9 + (10); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034468 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003446c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00034470 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034474 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00034478 SH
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
        -- 0x0003447c LBU
        do local a = S.R9 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034480 LBU
        do local a = S.R9 + (12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034484 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034488 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003448c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034490 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034494 SH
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
        -- 0x00034498 BEQ
        if S.R14 == S.R22 then S.pc = 0x34540 else S.pc = 0x3449c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3444c] = 20

EsoDoom.AotBlocks[0x34458] = function(S)
        -- 0x00034458 SW
        S.mem[(S.R8 + (28))] = S.R14
        -- 0x0003445c SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x00034460 LBU
        do local a = S.R9 + (11); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034464 LBU
        do local a = S.R9 + (10); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034468 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0003446c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00034470 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034474 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00034478 SH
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
        -- 0x0003447c LBU
        do local a = S.R9 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034480 LBU
        do local a = S.R9 + (12); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034484 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034488 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0003448c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034490 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034494 SH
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
        -- 0x00034498 BEQ
        if S.R14 == S.R22 then S.pc = 0x34540 else S.pc = 0x3449c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34458] = 17

EsoDoom.AotBlocks[0x3449c] = function(S)
        -- 0x0003449c LW
        S.R11 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000344a0 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000344a4 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000344a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000344ac ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000344b0 LW
        S.R14 = S.mem[(S.R14 + (16))] or 0
        -- 0x000344b4 SW
        S.mem[(S.R8 + (48))] = S.R14
        -- 0x000344b8 BEQ
        if S.R15 == S.R22 then S.pc = 0x344f8 else S.pc = 0x344bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3449c] = 8

EsoDoom.AotBlocks[0x344b4] = function(S)
        -- 0x000344b4 SW
        S.mem[(S.R8 + (48))] = S.R14
        -- 0x000344b8 BEQ
        if S.R15 == S.R22 then S.pc = 0x344f8 else S.pc = 0x344bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x344b4] = 2

EsoDoom.AotBlocks[0x344bc] = function(S)
        -- 0x000344bc LW
        S.R12 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000344c0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000344c4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000344c8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000344cc ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000344d0 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x000344d4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x000344d8 SW
        S.mem[(S.R8 + (52))] = S.R15
        -- 0x000344dc BGE
        do local a = S.R21; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34504 else S.pc = 0x344e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x344bc] = 9

EsoDoom.AotBlocks[0x344e0] = function(S)
        -- 0x000344e0 ADDI
        S.R9 = BitAnd((S.R9 + (14)), 0xFFFFFFFF)
        -- 0x000344e4 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000344e8 JAL
        S.pc = 0x34380
        return
end
EsoDoom.AotBlockInsnCounts[0x344e0] = 3

EsoDoom.AotBlocks[0x344ec] = function(S)
        -- 0x000344ec BNE
        if S.R10 ~= S.R0 then S.pc = 0x34548 else S.pc = 0x344f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x344ec] = 1

EsoDoom.AotBlocks[0x344f0] = function(S)
        -- 0x000344f0 SW
        S.mem[(S.R8 + (44))] = S.R0
        -- 0x000344f4 JAL
        S.pc = 0x34430
        return
end
EsoDoom.AotBlockInsnCounts[0x344f0] = 2

EsoDoom.AotBlocks[0x344f8] = function(S)
        -- 0x000344f8 SW
        S.mem[(S.R8 + (52))] = S.R0
        -- 0x000344fc ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00034500 BLT
        do local a = S.R21; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x344e0 else S.pc = 0x34504 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x344f8] = 3

EsoDoom.AotBlocks[0x34504] = function(S)
        -- 0x00034504 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034508 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003450c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00034510 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00034514 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034518 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003451c LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034520 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00034524 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034528 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003452c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034530 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00034534 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034538 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003453c JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x34504] = 15

EsoDoom.AotBlocks[0x34524] = function(S)
        -- 0x00034524 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034528 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003452c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034530 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00034534 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034538 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003453c JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x34524] = 7

EsoDoom.AotBlocks[0x34540] = function(S)
        -- 0x00034540 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034544 JAL
        S.pc = 0x344b4
        return
end
EsoDoom.AotBlockInsnCounts[0x34540] = 2

EsoDoom.AotBlocks[0x34548] = function(S)
        -- 0x00034548 JAL
        S.R1 = 0x3454c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x34548] = 1

EsoDoom.AotBlocks[0x3454c] = function(S)
        -- 0x0003454c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34570 else S.pc = 0x34550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3454c] = 1

EsoDoom.AotBlocks[0x34550] = function(S)
        -- 0x00034550 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034554 SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x00034558 LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003455c LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034560 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x00034564 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00034568 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x0003456c JAL
        S.pc = 0x34430
        return
end
EsoDoom.AotBlockInsnCounts[0x34550] = 8

EsoDoom.AotBlocks[0x34554] = function(S)
        -- 0x00034554 SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x00034558 LW
        S.R16 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003455c LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00034560 LW
        S.R12 = S.mem[(S.R26 + (0))] or 0
        -- 0x00034564 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00034568 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x0003456c JAL
        S.pc = 0x34430
        return
end
EsoDoom.AotBlockInsnCounts[0x34554] = 7

EsoDoom.AotBlocks[0x34570] = function(S)
        -- 0x00034570 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00034574 JAL
        S.pc = 0x34554
        return
end
EsoDoom.AotBlockInsnCounts[0x34570] = 2

EsoDoom.AotBlocks[0x34578] = function(S)
        -- 0x00034578 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003457c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00034580 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00034584 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00034588 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003458c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034590 JAL
        S.R1 = 0x34594
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x34578] = 7

EsoDoom.AotBlocks[0x34594] = function(S)
        -- 0x00034594 LUI
        S.R15 = 0x88889000
        -- 0x00034598 ADDI
        S.R15 = BitAnd((S.R15 + (-1911)), 0xFFFFFFFF)
        -- 0x0003459c MULHU
        S.R15 = math.floor((S.R10 * S.R15) / 0x100000000)
        -- 0x000345a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000345a4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000345a8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x000345ac SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000345b0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000345b4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000345b8 SW
        S.mem[(S.R3 + (-220))] = S.R15
        -- 0x000345bc JAL
        S.R1 = 0x345c0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x34594] = 11

EsoDoom.AotBlocks[0x345c0] = function(S)
        -- 0x000345c0 LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x000345c4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000345c8 SW
        S.mem[(S.R3 + (-224))] = S.R10
        -- 0x000345cc SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000345d0 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000345d4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000345d8 JAL
        S.R1 = 0x345dc
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x345c0] = 7

EsoDoom.AotBlocks[0x345dc] = function(S)
        -- 0x000345dc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000345e0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000345e4 JAL
        S.R1 = 0x345e8
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x345dc] = 3

EsoDoom.AotBlocks[0x345e8] = function(S)
        -- 0x000345e8 LW
        S.R15 = S.mem[(S.R3 + (-220))] or 0
        -- 0x000345ec BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x346b0 else S.pc = 0x345f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x345e8] = 2

EsoDoom.AotBlocks[0x345f0] = function(S)
        -- 0x000345f0 LW
        S.R9 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000345f4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000345f8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000345fc SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00034600 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00034604 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034608 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003460c ADDI
        S.R19 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00034610 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034614 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034618 ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003461c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034620 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034624 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034628 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0003462c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034630 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034634 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00034638 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003463c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034640 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034644 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00034648 JAL
        S.R1 = 0x3464c
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x345f0] = 23

EsoDoom.AotBlocks[0x34610] = function(S)
        -- 0x00034610 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034614 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034618 ADDI
        S.R10 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0003461c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034620 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034624 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034628 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0003462c LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034630 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034634 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00034638 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0003463c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00034640 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034644 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00034648 JAL
        S.R1 = 0x3464c
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x34610] = 15

EsoDoom.AotBlocks[0x3464c] = function(S)
        -- 0x0003464c SH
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
        -- 0x00034650 ADDI
        S.R10 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00034654 JAL
        S.R1 = 0x34658
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x3464c] = 3

EsoDoom.AotBlocks[0x34658] = function(S)
        -- 0x00034658 SH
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
        -- 0x0003465c ADDI
        S.R10 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x00034660 JAL
        S.R1 = 0x34664
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x34658] = 3

EsoDoom.AotBlocks[0x34664] = function(S)
        -- 0x00034664 SH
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
        -- 0x00034668 LBU
        do local a = S.R8 + (29); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003466c LBU
        do local a = S.R8 + (28); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034670 LW
        S.R14 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00034674 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034678 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003467c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034680 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00034684 MUL
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00034688 LW
        S.R13 = S.mem[(S.R3 + (-220))] or 0
        -- 0x0003468c ADDI
        S.R8 = BitAnd((S.R8 + (30)), 0xFFFFFFFF)
        -- 0x00034690 ADDI
        S.R9 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x00034694 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00034698 SW
        S.mem[(S.R9 + (-4))] = S.R15
        -- 0x0003469c BLT
        do local a = S.R21; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34610 else S.pc = 0x346a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34664] = 15

EsoDoom.AotBlocks[0x346a0] = function(S)
        -- 0x000346a0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000346a4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000346a8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x000346ac LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x000346b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000346b4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000346b8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000346bc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000346c0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000346c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000346c8 JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x346a0] = 11

EsoDoom.AotBlocks[0x346b0] = function(S)
        -- 0x000346b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000346b4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000346b8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000346bc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000346c0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000346c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000346c8 JAL
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x346b0] = 7

EsoDoom.AotBlocks[0x346cc] = function(S)
        -- 0x000346cc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000346d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000346d4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000346d8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000346dc JAL
        S.R1 = 0x346e0
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x346cc] = 5

EsoDoom.AotBlocks[0x346e0] = function(S)
        -- 0x000346e0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000346e4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000346e8 JAL
        S.R1 = 0x346ec
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x346e0] = 3

EsoDoom.AotBlocks[0x346ec] = function(S)
        -- 0x000346ec ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000346f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000346f4 SW
        S.mem[(S.R3 + (-244))] = S.R11
        -- 0x000346f8 JAL
        S.R1 = 0x346fc
        S.pc = 0x4a584
        return
end
EsoDoom.AotBlockInsnCounts[0x346ec] = 4

EsoDoom.AotBlocks[0x346fc] = function(S)
        -- 0x000346fc LW
        S.R15 = S.mem[(S.R3 + (-244))] or 0
        -- 0x00034700 LH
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
        -- 0x00034704 LH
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
        -- 0x00034708 LH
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
        -- 0x0003470c LH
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
        -- 0x00034710 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00034714 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00034718 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003471c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00034720 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034724 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034728 SW
        S.mem[(S.R3 + (-232))] = S.R10
        -- 0x0003472c SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00034730 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034734 SW
        S.mem[(S.R3 + (-240))] = S.R15
        -- 0x00034738 SW
        S.mem[(S.R3 + (-248))] = S.R13
        -- 0x0003473c SW
        S.mem[(S.R3 + (-252))] = S.R14
        -- 0x00034740 SW
        S.mem[(S.R3 + (-236))] = S.R16
        -- 0x00034744 JAL
        S.R1 = 0x34748
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x346fc] = 19

EsoDoom.AotBlocks[0x34748] = function(S)
        -- 0x00034748 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003474c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034750 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034754 SW
        S.mem[(S.R3 + (-256))] = S.R10
        -- 0x00034758 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003475c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00034760 JAL
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x34748] = 7

EsoDoom.AotBlocks[0x34764] = function(S)
        -- 0x00034764 LW
        S.R12 = S.mem[(S.R3 + (-196))] or 0
        -- 0x00034768 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003476c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00034770 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00034774 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00034778 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003477c BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x347b0 else S.pc = 0x34780 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34764] = 7

EsoDoom.AotBlocks[0x34780] = function(S)
        -- 0x00034780 LW
        S.R14 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00034784 LW
        S.R11 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00034788 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003478c LH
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
        -- 0x00034790 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034794 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00034798 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0003479c ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000347a0 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x000347a4 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x000347a8 SW
        S.mem[(S.R14 + (-8))] = S.R15
        -- 0x000347ac BNE
        if S.R13 ~= S.R12 then S.pc = 0x3478c else S.pc = 0x347b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34780] = 12

EsoDoom.AotBlocks[0x3478c] = function(S)
        -- 0x0003478c LH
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
        -- 0x00034790 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034794 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00034798 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0003479c ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000347a0 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x000347a4 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x000347a8 SW
        S.mem[(S.R14 + (-8))] = S.R15
        -- 0x000347ac BNE
        if S.R13 ~= S.R12 then S.pc = 0x3478c else S.pc = 0x347b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3478c] = 9

EsoDoom.AotBlocks[0x347b0] = function(S)
        -- 0x000347b0 LW
        S.R17 = S.mem[(S.R3 + (-212))] or 0
        -- 0x000347b4 SW
        S.mem[(S.R3 + (-228))] = S.R0
        -- 0x000347b8 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000347bc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000347c0 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34824 else S.pc = 0x347c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x347b0] = 5

EsoDoom.AotBlocks[0x347c4] = function(S)
        -- 0x000347c4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000347c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000347cc JAL
        S.pc = 0x347ec
        return
end
EsoDoom.AotBlockInsnCounts[0x347c4] = 3

EsoDoom.AotBlocks[0x347d0] = function(S)
        -- 0x000347d0 BEQ
        if S.R12 == S.R11 then S.pc = 0x3480c else S.pc = 0x347d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x347d0] = 1

EsoDoom.AotBlocks[0x347d4] = function(S)
        -- 0x000347d4 LW
        S.R13 = S.mem[(S.R11 + (80))] or 0
        -- 0x000347d8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000347dc ADDI
        S.R15 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x000347e0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000347e4 SW
        S.mem[(S.R11 + (80))] = S.R13
        -- 0x000347e8 BEQ
        if S.R10 == S.R17 then S.pc = 0x3481c else S.pc = 0x347ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x347d4] = 6

EsoDoom.AotBlocks[0x347ec] = function(S)
        -- 0x000347ec LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000347f0 LW
        S.R11 = S.mem[(S.R15 + (52))] or 0
        -- 0x000347f4 ADDI
        S.R16 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000347f8 LW
        S.R13 = S.mem[(S.R12 + (80))] or 0
        -- 0x000347fc ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00034800 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034804 SW
        S.mem[(S.R12 + (80))] = S.R13
        -- 0x00034808 BNE
        if S.R11 ~= S.R0 then S.pc = 0x347d0 else S.pc = 0x3480c end
        return
end
EsoDoom.AotBlockInsnCounts[0x347ec] = 8

EsoDoom.AotBlocks[0x3480c] = function(S)
        -- 0x0003480c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00034810 ADDI
        S.R14 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00034814 ADDI
        S.R15 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x00034818 BNE
        if S.R10 ~= S.R17 then S.pc = 0x347ec else S.pc = 0x3481c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3480c] = 4

