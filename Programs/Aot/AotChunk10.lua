-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x34e88] = function(S)
        -- 0x00034e88 ADDI
        S.R14 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00034e8c SB
        do local a = S.R19 + (12)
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
        -- 0x00034e90 ADDI
        S.R14 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00034e94 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e88] = 4

EsoDoom.AotBlocks[0x34e98] = function(S)
        -- 0x00034e98 ADDI
        S.R14 = BitAnd((S.R0 + (74)), 0xFFFFFFFF)
        -- 0x00034e9c SB
        do local a = S.R19 + (13)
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
        -- 0x00034ea0 ADDI
        S.R14 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x00034ea4 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e98] = 4

EsoDoom.AotBlocks[0x34ea8] = function(S)
        -- 0x00034ea8 ADDI
        S.R14 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00034eac SB
        do local a = S.R19 + (14)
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
        -- 0x00034eb0 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00034eb4 BEQ
        if S.R9 == S.R14 then S.pc = 0x34d2c else S.pc = 0x34eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ea8] = 4

EsoDoom.AotBlocks[0x34eb8] = function(S)
        -- 0x00034eb8 SB
        do local a = S.R19 + (15)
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
        -- 0x00034ebc ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00034ec0 BEQ
        if S.R9 == S.R13 then S.pc = 0x34d2c else S.pc = 0x34ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34eb8] = 3

EsoDoom.AotBlocks[0x34ec4] = function(S)
        -- 0x00034ec4 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00034ec8 LUI
        S.R11 = 0x6a000
        -- 0x00034ecc ADDI
        S.R11 = BitAnd((S.R11 + (-1824)), 0xFFFFFFFF)
        -- 0x00034ed0 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00034ed4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034ed8 JAL
        S.R1 = 0x34edc
        S.pc = 0x524ac
        return
end
EsoDoom.AotBlockInsnCounts[0x34ec4] = 6

EsoDoom.AotBlocks[0x34edc] = function(S)
        -- 0x00034edc LUI
        S.R10 = 0x6a000
        -- 0x00034ee0 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x00034ee4 JAL
        S.R1 = 0x34ee8
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x34edc] = 3

EsoDoom.AotBlocks[0x34ee8] = function(S)
        -- 0x00034ee8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x34fb0 else S.pc = 0x34eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ee8] = 1

EsoDoom.AotBlocks[0x34eec] = function(S)
        -- 0x00034eec LUI
        S.R11 = 0x1000
        -- 0x00034ef0 ADDI
        S.R11 = BitAnd((S.R11 + (-256)), 0xFFFFFFFF)
        -- 0x00034ef4 ADDI
        S.R12 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00034ef8 ADDI
        S.R10 = BitAnd((S.R19 + (16)), 0xFFFFFFFF)
        -- 0x00034efc JAL
        S.R1 = 0x34f00
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x34eec] = 5

EsoDoom.AotBlocks[0x34ef4] = function(S)
        -- 0x00034ef4 ADDI
        S.R12 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00034ef8 ADDI
        S.R10 = BitAnd((S.R19 + (16)), 0xFFFFFFFF)
        -- 0x00034efc JAL
        S.R1 = 0x34f00
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x34ef4] = 3

EsoDoom.AotBlocks[0x34f00] = function(S)
        -- 0x00034f00 JAL
        S.pc = 0x34d2c
        return
end
EsoDoom.AotBlockInsnCounts[0x34f00] = 1

EsoDoom.AotBlocks[0x34f04] = function(S)
        -- 0x00034f04 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00034f08 ADDI
        S.R9 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00034f0c BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34f4c else S.pc = 0x34f10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f04] = 3

EsoDoom.AotBlocks[0x34f10] = function(S)
        -- 0x00034f10 LUI
        S.R12 = 0x6a000
        -- 0x00034f14 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034f18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034f1c ADDI
        S.R12 = BitAnd((S.R12 + (-1840)), 0xFFFFFFFF)
        -- 0x00034f20 JAL
        S.R1 = 0x34f24
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x34f10] = 5

EsoDoom.AotBlocks[0x34f24] = function(S)
        -- 0x00034f24 JAL
        S.pc = 0x34c28
        return
end
EsoDoom.AotBlockInsnCounts[0x34f24] = 1

EsoDoom.AotBlocks[0x34f28] = function(S)
        -- 0x00034f28 JAL
        S.R1 = 0x34f2c
        S.pc = 0x3af48
        return
end
EsoDoom.AotBlockInsnCounts[0x34f28] = 1

EsoDoom.AotBlocks[0x34f2c] = function(S)
        -- 0x00034f2c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034f30 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034f34 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034f38 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00034f3c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034f40 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034f44 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034f48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f2c] = 8

EsoDoom.AotBlocks[0x34f4c] = function(S)
        -- 0x00034f4c LUI
        S.R12 = 0x6a000
        -- 0x00034f50 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034f54 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034f58 ADDI
        S.R12 = BitAnd((S.R12 + (-1832)), 0xFFFFFFFF)
        -- 0x00034f5c JAL
        S.R1 = 0x34f60
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x34f4c] = 5

EsoDoom.AotBlocks[0x34f60] = function(S)
        -- 0x00034f60 JAL
        S.pc = 0x34c28
        return
end
EsoDoom.AotBlockInsnCounts[0x34f60] = 1

EsoDoom.AotBlocks[0x34f64] = function(S)
        -- 0x00034f64 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034f68 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00034f6c JAL
        S.R1 = 0x34f70
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x34f64] = 3

EsoDoom.AotBlocks[0x34f70] = function(S)
        -- 0x00034f70 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00034f74 BEQ
        if S.R15 == S.R0 then S.pc = 0x34d64 else S.pc = 0x34f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f70] = 2

EsoDoom.AotBlocks[0x34f78] = function(S)
        -- 0x00034f78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034f7c SW
        S.mem[(S.R18 + (288))] = S.R0
        -- 0x00034f80 JAL
        S.R1 = 0x34f84
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x34f78] = 3

EsoDoom.AotBlocks[0x34f84] = function(S)
        -- 0x00034f84 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00034f88 BEQ
        if S.R15 == S.R0 then S.pc = 0x34d6c else S.pc = 0x34f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f84] = 2

EsoDoom.AotBlocks[0x34f8c] = function(S)
        -- 0x00034f8c ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034f90 SW
        S.mem[(S.R18 + (576))] = S.R0
        -- 0x00034f94 JAL
        S.R1 = 0x34f98
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x34f8c] = 3

EsoDoom.AotBlocks[0x34f98] = function(S)
        -- 0x00034f98 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00034f9c BEQ
        if S.R15 == S.R0 then S.pc = 0x34d74 else S.pc = 0x34fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f98] = 2

EsoDoom.AotBlocks[0x34fa0] = function(S)
        -- 0x00034fa0 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00034fa4 SW
        S.mem[(S.R18 + (864))] = S.R0
        -- 0x00034fa8 JAL
        S.R1 = 0x34fac
        S.pc = 0x17dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x34fa0] = 3

EsoDoom.AotBlocks[0x34fac] = function(S)
        -- 0x00034fac JAL
        S.pc = 0x34d74
        return
end
EsoDoom.AotBlockInsnCounts[0x34fac] = 1

EsoDoom.AotBlocks[0x34fb0] = function(S)
        -- 0x00034fb0 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00034fb4 JAL
        S.pc = 0x34ef4
        return
end
EsoDoom.AotBlockInsnCounts[0x34fb0] = 2

EsoDoom.AotBlocks[0x34fb8] = function(S)
        -- 0x00034fb8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00034fbc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00034fc0 JAL
        S.R1 = 0x34fc4
        S.pc = 0x36c04
        return
end
EsoDoom.AotBlockInsnCounts[0x34fb8] = 3

EsoDoom.AotBlocks[0x34fc4] = function(S)
        -- 0x00034fc4 JAL
        S.R1 = 0x34fc8
        S.pc = 0x35718
        return
end
EsoDoom.AotBlockInsnCounts[0x34fc4] = 1

EsoDoom.AotBlocks[0x34fc8] = function(S)
        -- 0x00034fc8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034fcc LUI
        S.R10 = 0x48e000
        -- 0x00034fd0 ADDI
        S.R10 = BitAnd((S.R10 + (1044)), 0xFFFFFFFF)
        -- 0x00034fd4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00034fd8 JAL
        S.pc = 0x3ecb8
        return
end
EsoDoom.AotBlockInsnCounts[0x34fc8] = 5

EsoDoom.AotBlocks[0x34fdc] = function(S)
        -- 0x00034fdc LW
        S.R15 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00034fe0 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00034fe4 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00034fe8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00034fec SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00034ff0 LH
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
          S.R24 = h end
        -- 0x00034ff4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00034ff8 BEQ
        if S.R24 == S.R0 then S.pc = 0x351f4 else S.pc = 0x34ffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fdc] = 8

EsoDoom.AotBlocks[0x34ffc] = function(S)
        -- 0x00034ffc LH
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
        -- 0x00035000 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00035004 LW
        S.R26 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00035008 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003500c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00035010 LUI
        S.R9 = 0x49a000
        -- 0x00035014 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00035018 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0003501c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00035020 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00035024 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00035028 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0003502c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00035030 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00035034 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00035038 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0003503c ADDI
        S.R9 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x00035040 LW
        S.R15 = S.mem[(S.R26 + (20))] or 0
        -- 0x00035044 LW
        S.R14 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00035048 LW
        S.R13 = S.mem[(S.R15 + (56))] or 0
        -- 0x0003504c BEQ
        if S.R13 == S.R14 then S.pc = 0x351bc else S.pc = 0x35050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ffc] = 21

EsoDoom.AotBlocks[0x35040] = function(S)
        -- 0x00035040 LW
        S.R15 = S.mem[(S.R26 + (20))] or 0
        -- 0x00035044 LW
        S.R14 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00035048 LW
        S.R13 = S.mem[(S.R15 + (56))] or 0
        -- 0x0003504c BEQ
        if S.R13 == S.R14 then S.pc = 0x351bc else S.pc = 0x35050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35040] = 4

EsoDoom.AotBlocks[0x35050] = function(S)
        -- 0x00035050 SW
        S.mem[(S.R15 + (56))] = S.R14
        -- 0x00035054 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00035058 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003505c LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00035060 LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035064 LW
        S.R22 = S.mem[(S.R14 + (4))] or 0
        -- 0x00035068 BNE
        if S.R11 ~= S.R0 then S.pc = 0x35208 else S.pc = 0x3506c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35050] = 7

EsoDoom.AotBlocks[0x3506c] = function(S)
        -- 0x0003506c LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x00035070 BEQ
        if S.R8 == S.R13 then S.pc = 0x353f0 else S.pc = 0x35074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3506c] = 2

EsoDoom.AotBlocks[0x35074] = function(S)
        -- 0x00035074 LW
        S.R27 = S.mem[(S.R10 + (4))] or 0
        -- 0x00035078 LW
        S.R14 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003507c LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00035080 BLT
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35324 else S.pc = 0x35084 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35074] = 4

EsoDoom.AotBlocks[0x35084] = function(S)
        -- 0x00035084 BEQ
        if S.R13 == S.R10 then S.pc = 0x3540c else S.pc = 0x35088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35084] = 1

EsoDoom.AotBlocks[0x35088] = function(S)
        -- 0x00035088 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = (a < b) and 1 or 0 end
        -- 0x0003508c BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35330 else S.pc = 0x35090 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35088] = 2

EsoDoom.AotBlocks[0x35090] = function(S)
        -- 0x00035090 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00035094 BEQ
        if S.R14 == S.R17 then S.pc = 0x351bc else S.pc = 0x35098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35090] = 2

EsoDoom.AotBlocks[0x35094] = function(S)
        -- 0x00035094 BEQ
        if S.R14 == S.R17 then S.pc = 0x351bc else S.pc = 0x35098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35094] = 1

EsoDoom.AotBlocks[0x35098] = function(S)
        -- 0x00035098 LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x0003509c SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x000350a0 SUB
        S.R18 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x000350a4 BNE
        if S.R10 ~= S.R8 then S.pc = 0x35238 else S.pc = 0x350a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35098] = 4

EsoDoom.AotBlocks[0x350a8] = function(S)
        -- 0x000350a8 LW
        S.R14 = S.mem[(S.R3 + (-156))] or 0
        -- 0x000350ac BEQ
        if S.R8 == S.R13 then S.pc = 0x3541c else S.pc = 0x350b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350a8] = 2

EsoDoom.AotBlocks[0x350b0] = function(S)
        -- 0x000350b0 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3538c else S.pc = 0x350b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x350b0] = 1

EsoDoom.AotBlocks[0x350b4] = function(S)
        -- 0x000350b4 BEQ
        if S.R8 == S.R14 then S.pc = 0x350c8 else S.pc = 0x350b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350b4] = 1

EsoDoom.AotBlocks[0x350b8] = function(S)
        -- 0x000350b8 SLT
        do local a = S.R0; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x000350bc BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35398 else S.pc = 0x350c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x350b8] = 2

EsoDoom.AotBlocks[0x350c0] = function(S)
        -- 0x000350c0 SLT
        do local a = S.R0; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000350c4 BEQ
        if S.R14 == S.R13 then S.pc = 0x351bc else S.pc = 0x350c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350c0] = 2

EsoDoom.AotBlocks[0x350c4] = function(S)
        -- 0x000350c4 BEQ
        if S.R14 == S.R13 then S.pc = 0x351bc else S.pc = 0x350c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350c4] = 1

EsoDoom.AotBlocks[0x350c8] = function(S)
        -- 0x000350c8 LW
        S.R14 = S.mem[(S.R15 + (52))] or 0
        -- 0x000350cc BEQ
        if S.R14 == S.R0 then S.pc = 0x3528c else S.pc = 0x350d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350c8] = 2

EsoDoom.AotBlocks[0x350d0] = function(S)
        -- 0x000350d0 LHU
        do local a = S.R15 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000350d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x000350d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x3528c else S.pc = 0x350dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x350d0] = 3

EsoDoom.AotBlocks[0x350dc] = function(S)
        -- 0x000350dc LW
        S.R19 = S.mem[(S.R26 + (24))] or 0
        -- 0x000350e0 LW
        S.R23 = S.mem[(S.R26 + (28))] or 0
        -- 0x000350e4 LW
        S.R25 = S.mem[(S.R19 + (0))] or 0
        -- 0x000350e8 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x000350ec LW
        S.R10 = S.mem[(S.R19 + (4))] or 0
        -- 0x000350f0 LW
        S.R14 = S.mem[(S.R23 + (4))] or 0
        -- 0x000350f4 BEQ
        if S.R25 == S.R15 then S.pc = 0x35338 else S.pc = 0x350f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350dc] = 7

EsoDoom.AotBlocks[0x350f8] = function(S)
        -- 0x000350f8 ADDI
        S.R21 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000350fc BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35104 else S.pc = 0x35100 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x350f8] = 2

EsoDoom.AotBlocks[0x35100] = function(S)
        -- 0x00035100 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035104 BGE
        do local a = S.R25; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3510c else S.pc = 0x35108 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35100] = 2

EsoDoom.AotBlocks[0x35104] = function(S)
        -- 0x00035104 BGE
        do local a = S.R25; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3510c else S.pc = 0x35108 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35104] = 1

EsoDoom.AotBlocks[0x35108] = function(S)
        -- 0x00035108 ADDI
        S.R25 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003510c BGE
        do local a = S.R25; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3528c else S.pc = 0x35110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35108] = 2

EsoDoom.AotBlocks[0x3510c] = function(S)
        -- 0x0003510c BGE
        do local a = S.R25; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3528c else S.pc = 0x35110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3510c] = 1

EsoDoom.AotBlocks[0x35110] = function(S)
        -- 0x00035110 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00035114 JAL
        S.R1 = 0x35118
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x35110] = 2

EsoDoom.AotBlocks[0x35118] = function(S)
        -- 0x00035118 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003511c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00035120 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 8), 0xFFFFFFFF)
        -- 0x00035124 JAL
        S.R1 = 0x35128
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x35118] = 4

EsoDoom.AotBlocks[0x35128] = function(S)
        -- 0x00035128 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003512c SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00035130 BEQ
        if S.R6 == S.R10 then S.pc = 0x35174 else S.pc = 0x35134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35128] = 3

EsoDoom.AotBlocks[0x35134] = function(S)
        -- 0x00035134 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00035138 ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0003513c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035140 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00035144 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00035148 JAL
        S.R1 = 0x3514c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x35134] = 6

EsoDoom.AotBlocks[0x3514c] = function(S)
        -- 0x0003514c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035150 LW
        S.R10 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035154 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00035158 SUB
        S.R10 = BitAnd((S.R10 - S.R22), 0xFFFFFFFF)
        -- 0x0003515c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00035160 JAL
        S.R1 = 0x35164
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3514c] = 6

EsoDoom.AotBlocks[0x35164] = function(S)
        -- 0x00035164 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035168 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003516c JAL
        S.R1 = 0x35170
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x35164] = 3

EsoDoom.AotBlocks[0x35170] = function(S)
        -- 0x00035170 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035174 LW
        S.R10 = S.mem[(S.R19 + (0))] or 0
        -- 0x00035178 LW
        S.R11 = S.mem[(S.R23 + (0))] or 0
        -- 0x0003517c BEQ
        if S.R10 == S.R11 then S.pc = 0x351a4 else S.pc = 0x35180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35170] = 4

EsoDoom.AotBlocks[0x35174] = function(S)
        -- 0x00035174 LW
        S.R10 = S.mem[(S.R19 + (0))] or 0
        -- 0x00035178 LW
        S.R11 = S.mem[(S.R23 + (0))] or 0
        -- 0x0003517c BEQ
        if S.R10 == S.R11 then S.pc = 0x351a4 else S.pc = 0x35180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35174] = 3

EsoDoom.AotBlocks[0x35180] = function(S)
        -- 0x00035180 LW
        S.R10 = S.mem[(S.R3 + (-144))] or 0
        -- 0x00035184 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035188 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003518c SUB
        S.R10 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x00035190 JAL
        S.R1 = 0x35194
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x35180] = 5

EsoDoom.AotBlocks[0x35194] = function(S)
        -- 0x00035194 LW
        S.R11 = S.mem[(S.R3 + (-152))] or 0
        -- 0x00035198 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003519c BGE
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x351a4 else S.pc = 0x351a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35194] = 3

EsoDoom.AotBlocks[0x351a0] = function(S)
        -- 0x000351a0 SW
        S.mem[(S.R3 + (-152))] = S.R10
        -- 0x000351a4 LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x000351a8 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000351ac BNE
        if S.R11 ~= S.R13 then S.pc = 0x35264 else S.pc = 0x351b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351a0] = 4

EsoDoom.AotBlocks[0x351a4] = function(S)
        -- 0x000351a4 LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x000351a8 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000351ac BNE
        if S.R11 ~= S.R13 then S.pc = 0x35264 else S.pc = 0x351b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351a4] = 3

EsoDoom.AotBlocks[0x351b0] = function(S)
        -- 0x000351b0 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x000351b4 LW
        S.R14 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000351b8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3528c else S.pc = 0x351bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x351b0] = 3

EsoDoom.AotBlocks[0x351b4] = function(S)
        -- 0x000351b4 LW
        S.R14 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000351b8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3528c else S.pc = 0x351bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x351b4] = 2

EsoDoom.AotBlocks[0x351bc] = function(S)
        -- 0x000351bc ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x000351c0 ADDI
        S.R26 = BitAnd((S.R26 + (32)), 0xFFFFFFFF)
        -- 0x000351c4 BNE
        if S.R24 ~= S.R0 then S.pc = 0x35040 else S.pc = 0x351c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351bc] = 3

EsoDoom.AotBlocks[0x351c8] = function(S)
        -- 0x000351c8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000351cc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000351d0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000351d4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000351d8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000351dc LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000351e0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000351e4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000351e8 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000351ec LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x000351f0 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000351f4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000351f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000351fc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035200 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00035204 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351c8] = 16

EsoDoom.AotBlocks[0x351f4] = function(S)
        -- 0x000351f4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000351f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000351fc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035200 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00035204 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351f4] = 5

EsoDoom.AotBlocks[0x35208] = function(S)
        -- 0x00035208 LW
        S.R28 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003520c LW
        S.R27 = S.mem[(S.R10 + (4))] or 0
        -- 0x00035210 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035214 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00035218 BNE
        if S.R28 ~= S.R0 then S.pc = 0x352cc else S.pc = 0x3521c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35208] = 5

EsoDoom.AotBlocks[0x3521c] = function(S)
        -- 0x0003521c BEQ
        if S.R8 == S.R14 then S.pc = 0x35424 else S.pc = 0x35220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3521c] = 1

EsoDoom.AotBlocks[0x35220] = function(S)
        -- 0x00035220 BLT
        do local a = S.R14; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x353a0 else S.pc = 0x35224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35220] = 1

EsoDoom.AotBlocks[0x35224] = function(S)
        -- 0x00035224 BEQ
        if S.R10 == S.R14 then S.pc = 0x3542c else S.pc = 0x35228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35224] = 1

EsoDoom.AotBlocks[0x35228] = function(S)
        -- 0x00035228 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0003522c BLT
        do local a = S.R14; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x353ac else S.pc = 0x35230 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35228] = 2

EsoDoom.AotBlocks[0x35230] = function(S)
        -- 0x00035230 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00035234 JAL
        S.pc = 0x35094
        return
end
EsoDoom.AotBlockInsnCounts[0x35230] = 2

EsoDoom.AotBlocks[0x35238] = function(S)
        -- 0x00035238 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x0003523c LW
        S.R17 = S.mem[(S.R3 + (-160))] or 0
        -- 0x00035240 LW
        S.R10 = S.mem[(S.R3 + (-156))] or 0
        -- 0x00035244 BNE
        if S.R27 ~= S.R0 then S.pc = 0x35340 else S.pc = 0x35248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35238] = 4

EsoDoom.AotBlocks[0x3523c] = function(S)
        -- 0x0003523c LW
        S.R17 = S.mem[(S.R3 + (-160))] or 0
        -- 0x00035240 LW
        S.R10 = S.mem[(S.R3 + (-156))] or 0
        -- 0x00035244 BNE
        if S.R27 ~= S.R0 then S.pc = 0x35340 else S.pc = 0x35248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3523c] = 3

EsoDoom.AotBlocks[0x35248] = function(S)
        -- 0x00035248 BEQ
        if S.R22 == S.R13 then S.pc = 0x3543c else S.pc = 0x3524c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35248] = 1

EsoDoom.AotBlocks[0x3524c] = function(S)
        -- 0x0003524c BLT
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x353b4 else S.pc = 0x35250 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3524c] = 1

EsoDoom.AotBlocks[0x35250] = function(S)
        -- 0x00035250 BEQ
        if S.R22 == S.R10 then S.pc = 0x350c8 else S.pc = 0x35254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35250] = 1

EsoDoom.AotBlocks[0x35254] = function(S)
        -- 0x00035254 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x00035258 BLT
        do local a = S.R22; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x353c0 else S.pc = 0x3525c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35254] = 2

EsoDoom.AotBlocks[0x3525c] = function(S)
        -- 0x0003525c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x00035260 JAL
        S.pc = 0x350c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3525c] = 2

EsoDoom.AotBlocks[0x35264] = function(S)
        -- 0x00035264 LW
        S.R10 = S.mem[(S.R3 + (-144))] or 0
        -- 0x00035268 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003526c SUB
        S.R10 = BitAnd((S.R21 - S.R10), 0xFFFFFFFF)
        -- 0x00035270 JAL
        S.R1 = 0x35274
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x35264] = 4

EsoDoom.AotBlocks[0x35274] = function(S)
        -- 0x00035274 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x00035278 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x351b4 else S.pc = 0x3527c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35274] = 2

EsoDoom.AotBlocks[0x3527c] = function(S)
        -- 0x0003527c SW
        S.mem[(S.R3 + (-148))] = S.R10
        -- 0x00035280 LW
        S.R14 = S.mem[(S.R3 + (-152))] or 0
        -- 0x00035284 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035288 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x351bc else S.pc = 0x3528c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3527c] = 4

EsoDoom.AotBlocks[0x3528c] = function(S)
        -- 0x0003528c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00035290 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00035294 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00035298 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003529c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000352a0 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000352a4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000352a8 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000352ac LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000352b0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000352b4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x000352b8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000352bc LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000352c0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000352c4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000352c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3528c] = 16

EsoDoom.AotBlocks[0x352cc] = function(S)
        -- 0x000352cc LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x000352d0 SUB
        S.R13 = BitAnd((S.R22 - S.R14), 0xFFFFFFFF)
        -- 0x000352d4 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x000352d8 SUB
        S.R17 = BitAnd((S.R8 - S.R6), 0xFFFFFFFF)
        -- 0x000352dc SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x000352e0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000352e4 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000352e8 MUL
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000352ec MUL
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000352f0 BLT
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x353c8 else S.pc = 0x352f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352cc] = 10

EsoDoom.AotBlocks[0x352f4] = function(S)
        -- 0x000352f4 BEQ
        if S.R17 == S.R13 then S.pc = 0x35444 else S.pc = 0x352f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x352f4] = 1

EsoDoom.AotBlocks[0x352f8] = function(S)
        -- 0x000352f8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000352fc SUB
        S.R6 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x00035300 SUB
        S.R14 = BitAnd((S.R27 - S.R14), 0xFFFFFFFF)
        -- 0x00035304 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00035308 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003530c MUL
        do local a = S.R6; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R6 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035310 MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035314 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35098 else S.pc = 0x35318 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352f8] = 8

EsoDoom.AotBlocks[0x352fc] = function(S)
        -- 0x000352fc SUB
        S.R6 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x00035300 SUB
        S.R14 = BitAnd((S.R27 - S.R14), 0xFFFFFFFF)
        -- 0x00035304 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00035308 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003530c MUL
        do local a = S.R6; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R6 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035310 MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035314 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35098 else S.pc = 0x35318 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352fc] = 7

EsoDoom.AotBlocks[0x35318] = function(S)
        -- 0x00035318 BEQ
        if S.R14 == S.R6 then S.pc = 0x35458 else S.pc = 0x3531c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35318] = 1

EsoDoom.AotBlocks[0x3531c] = function(S)
        -- 0x0003531c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035320 JAL
        S.pc = 0x35094
        return
end
EsoDoom.AotBlockInsnCounts[0x3531c] = 2

EsoDoom.AotBlocks[0x35324] = function(S)
        -- 0x00035324 BEQ
        if S.R13 == S.R10 then S.pc = 0x3540c else S.pc = 0x35328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35324] = 1

EsoDoom.AotBlocks[0x35328] = function(S)
        -- 0x00035328 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0003532c BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35090 else S.pc = 0x35330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35328] = 2

EsoDoom.AotBlocks[0x35330] = function(S)
        -- 0x00035330 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00035334 JAL
        S.pc = 0x35094
        return
end
EsoDoom.AotBlockInsnCounts[0x35330] = 2

EsoDoom.AotBlocks[0x35338] = function(S)
        -- 0x00035338 BNE
        if S.R14 ~= S.R10 then S.pc = 0x350f8 else S.pc = 0x3533c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35338] = 1

EsoDoom.AotBlocks[0x3533c] = function(S)
        -- 0x0003533c JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x3533c] = 1

EsoDoom.AotBlocks[0x35340] = function(S)
        -- 0x00035340 SUB
        S.R13 = BitAnd((S.R13 - S.R8), 0xFFFFFFFF)
        -- 0x00035344 SUB
        S.R14 = BitAnd((S.R14 - S.R22), 0xFFFFFFFF)
        -- 0x00035348 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x0003534c SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00035350 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035354 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00035358 MUL
        do local a = S.R13; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003535c SUB
        S.R10 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x00035360 SUB
        S.R17 = BitAnd((S.R17 - S.R22), 0xFFFFFFFF)
        -- 0x00035364 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00035368 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x0003536c MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035370 MUL
        do local a = S.R10; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035374 MUL
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035378 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x353e8 else S.pc = 0x3537c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35340] = 15

EsoDoom.AotBlocks[0x3537c] = function(S)
        -- 0x0003537c BEQ
        if S.R13 == S.R14 then S.pc = 0x3544c else S.pc = 0x35380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3537c] = 1

EsoDoom.AotBlocks[0x35380] = function(S)
        -- 0x00035380 BLT
        do local a = S.R17; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x350c8 else S.pc = 0x35384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35380] = 1

EsoDoom.AotBlocks[0x35384] = function(S)
        -- 0x00035384 BNE
        if S.R17 ~= S.R10 then S.pc = 0x351bc else S.pc = 0x35388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35384] = 1

EsoDoom.AotBlocks[0x35388] = function(S)
        -- 0x00035388 JAL
        S.pc = 0x350c8
        return
end
EsoDoom.AotBlockInsnCounts[0x35388] = 1

EsoDoom.AotBlocks[0x3538c] = function(S)
        -- 0x0003538c BEQ
        if S.R8 == S.R14 then S.pc = 0x350c8 else S.pc = 0x35390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3538c] = 1

EsoDoom.AotBlocks[0x35390] = function(S)
        -- 0x00035390 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00035394 BGE
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x350c0 else S.pc = 0x35398 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35390] = 2

EsoDoom.AotBlocks[0x35398] = function(S)
        -- 0x00035398 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x0003539c JAL
        S.pc = 0x350c4
        return
end
EsoDoom.AotBlockInsnCounts[0x35398] = 2

EsoDoom.AotBlocks[0x353a0] = function(S)
        -- 0x000353a0 BEQ
        if S.R10 == S.R14 then S.pc = 0x3542c else S.pc = 0x353a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x353a0] = 1

EsoDoom.AotBlocks[0x353a4] = function(S)
        -- 0x000353a4 SLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = (a < b) and 1 or 0 end
        -- 0x000353a8 BGE
        do local a = S.R14; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35230 else S.pc = 0x353ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x353a4] = 2

EsoDoom.AotBlocks[0x353ac] = function(S)
        -- 0x000353ac SLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000353b0 JAL
        S.pc = 0x35094
        return
end
EsoDoom.AotBlockInsnCounts[0x353ac] = 2

EsoDoom.AotBlocks[0x353b4] = function(S)
        -- 0x000353b4 BEQ
        if S.R22 == S.R10 then S.pc = 0x350c8 else S.pc = 0x353b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x353b4] = 1

EsoDoom.AotBlocks[0x353b8] = function(S)
        -- 0x000353b8 SLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x000353bc BGE
        do local a = S.R22; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3525c else S.pc = 0x353c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x353b8] = 2

EsoDoom.AotBlocks[0x353c0] = function(S)
        -- 0x000353c0 SLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000353c4 JAL
        S.pc = 0x350c4
        return
end
EsoDoom.AotBlockInsnCounts[0x353c0] = 2

EsoDoom.AotBlocks[0x353c8] = function(S)
        -- 0x000353c8 SUB
        S.R6 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x000353cc SUB
        S.R14 = BitAnd((S.R27 - S.R14), 0xFFFFFFFF)
        -- 0x000353d0 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x000353d4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000353d8 MUL
        do local a = S.R6; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R6 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000353dc MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000353e0 BGE
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35098 else S.pc = 0x353e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x353c8] = 7

EsoDoom.AotBlocks[0x353e4] = function(S)
        -- 0x000353e4 JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x353e4] = 1

EsoDoom.AotBlocks[0x353e8] = function(S)
        -- 0x000353e8 BGE
        do local a = S.R17; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x350c8 else S.pc = 0x353ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x353e8] = 1

EsoDoom.AotBlocks[0x353ec] = function(S)
        -- 0x000353ec JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x353ec] = 1

EsoDoom.AotBlocks[0x353f0] = function(S)
        -- 0x000353f0 LW
        S.R18 = S.mem[(S.R10 + (0))] or 0
        -- 0x000353f4 BEQ
        if S.R8 == S.R18 then S.pc = 0x351bc else S.pc = 0x353f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x353f0] = 2

EsoDoom.AotBlocks[0x353f8] = function(S)
        -- 0x000353f8 LW
        S.R27 = S.mem[(S.R10 + (4))] or 0
        -- 0x000353fc LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035400 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x00035404 SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00035408 JAL
        S.pc = 0x3523c
        return
end
EsoDoom.AotBlockInsnCounts[0x353f8] = 5

EsoDoom.AotBlocks[0x3540c] = function(S)
        -- 0x0003540c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035410 SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00035414 SUB
        S.R18 = BitAnd((S.R13 - S.R8), 0xFFFFFFFF)
        -- 0x00035418 JAL
        S.pc = 0x3523c
        return
end
EsoDoom.AotBlockInsnCounts[0x3540c] = 4

EsoDoom.AotBlocks[0x3541c] = function(S)
        -- 0x0003541c BNE
        if S.R8 ~= S.R14 then S.pc = 0x350c8 else S.pc = 0x35420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3541c] = 1

EsoDoom.AotBlocks[0x35420] = function(S)
        -- 0x00035420 JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x35420] = 1

EsoDoom.AotBlocks[0x35424] = function(S)
        -- 0x00035424 BNE
        if S.R10 ~= S.R8 then S.pc = 0x35098 else S.pc = 0x35428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35424] = 1

EsoDoom.AotBlocks[0x35428] = function(S)
        -- 0x00035428 JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x35428] = 1

EsoDoom.AotBlocks[0x3542c] = function(S)
        -- 0x0003542c LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x00035430 SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00035434 SUB
        S.R18 = BitAnd((S.R14 - S.R8), 0xFFFFFFFF)
        -- 0x00035438 JAL
        S.pc = 0x3523c
        return
end
EsoDoom.AotBlockInsnCounts[0x3542c] = 4

EsoDoom.AotBlocks[0x3543c] = function(S)
        -- 0x0003543c BNE
        if S.R10 ~= S.R22 then S.pc = 0x350c8 else S.pc = 0x35440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3543c] = 1

EsoDoom.AotBlocks[0x35440] = function(S)
        -- 0x00035440 JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x35440] = 1

EsoDoom.AotBlocks[0x35444] = function(S)
        -- 0x00035444 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035448 JAL
        S.pc = 0x352fc
        return
end
EsoDoom.AotBlockInsnCounts[0x35444] = 2

EsoDoom.AotBlocks[0x3544c] = function(S)
        -- 0x0003544c BLT
        do local a = S.R17; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x350c8 else S.pc = 0x35450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3544c] = 1

EsoDoom.AotBlocks[0x35450] = function(S)
        -- 0x00035450 BNE
        if S.R17 ~= S.R10 then S.pc = 0x350c8 else S.pc = 0x35454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35450] = 1

EsoDoom.AotBlocks[0x35454] = function(S)
        -- 0x00035454 JAL
        S.pc = 0x351bc
        return
end
EsoDoom.AotBlockInsnCounts[0x35454] = 1

EsoDoom.AotBlocks[0x35458] = function(S)
        -- 0x00035458 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003545c JAL
        S.pc = 0x35094
        return
end
EsoDoom.AotBlockInsnCounts[0x35458] = 2

EsoDoom.AotBlocks[0x35460] = function(S)
        -- 0x00035460 SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00035464 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x355ec else S.pc = 0x35468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35460] = 2

EsoDoom.AotBlocks[0x35468] = function(S)
        -- 0x00035468 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003546c LUI
        S.R11 = 0x49a000
        -- 0x00035470 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00035474 ADDI
        S.R11 = BitAnd((S.R11 + (-104)), 0xFFFFFFFF)
        -- 0x00035478 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0003547c MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035480 LW
        S.R15 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00035484 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00035488 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003548c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00035490 BNE
        if S.R14 ~= S.R0 then S.pc = 0x35530 else S.pc = 0x35494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35468] = 11

EsoDoom.AotBlocks[0x3547c] = function(S)
        -- 0x0003547c MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035480 LW
        S.R15 = S.mem[(S.R3 + (-208))] or 0
        -- 0x00035484 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00035488 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003548c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00035490 BNE
        if S.R14 ~= S.R0 then S.pc = 0x35530 else S.pc = 0x35494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3547c] = 6

EsoDoom.AotBlocks[0x35494] = function(S)
        -- 0x00035494 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035498 BEQ
        if S.R13 == S.R12 then S.pc = 0x354a8 else S.pc = 0x3549c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35494] = 2

EsoDoom.AotBlocks[0x3549c] = function(S)
        -- 0x0003549c LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x000354a0 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35548 else S.pc = 0x354a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3549c] = 2

EsoDoom.AotBlocks[0x354a4] = function(S)
        -- 0x000354a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000354a8 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000354ac ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000354b0 LHU
        do local a = S.R13 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x000354b4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000354b8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000354bc JAL
        S.R1 = 0x354c0
        S.pc = 0x35460
        return
end
EsoDoom.AotBlockInsnCounts[0x354a4] = 7

EsoDoom.AotBlocks[0x354a8] = function(S)
        -- 0x000354a8 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000354ac ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000354b0 LHU
        do local a = S.R13 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x000354b4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000354b8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000354bc JAL
        S.R1 = 0x354c0
        S.pc = 0x35460
        return
end
EsoDoom.AotBlockInsnCounts[0x354a8] = 6

EsoDoom.AotBlocks[0x354c0] = function(S)
        -- 0x000354c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x35570 else S.pc = 0x354c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x354c0] = 1

EsoDoom.AotBlocks[0x354c4] = function(S)
        -- 0x000354c4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000354c8 LUI
        S.R11 = 0x49a000
        -- 0x000354cc LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000354d0 LW
        S.R12 = S.mem[(S.R3 + (-156))] or 0
        -- 0x000354d4 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000354d8 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x000354dc ADDI
        S.R11 = BitAnd((S.R11 + (-104)), 0xFFFFFFFF)
        -- 0x000354e0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x35550 else S.pc = 0x354e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x354c4] = 8

EsoDoom.AotBlocks[0x354e4] = function(S)
        -- 0x000354e4 LW
        S.R29 = S.mem[(S.R15 + (0))] or 0
        -- 0x000354e8 BEQ
        if S.R12 == S.R29 then S.pc = 0x354fc else S.pc = 0x354ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x354e4] = 2

EsoDoom.AotBlocks[0x354ec] = function(S)
        -- 0x000354ec LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000354f0 BLT
        do local a = S.R29; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35568 else S.pc = 0x354f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x354ec] = 2

EsoDoom.AotBlocks[0x354f4] = function(S)
        -- 0x000354f4 SLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x000354f8 BEQ
        if S.R14 == S.R13 then S.pc = 0x35570 else S.pc = 0x354fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x354f4] = 2

EsoDoom.AotBlocks[0x354f8] = function(S)
        -- 0x000354f8 BEQ
        if S.R14 == S.R13 then S.pc = 0x35570 else S.pc = 0x354fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x354f8] = 1

EsoDoom.AotBlocks[0x354fc] = function(S)
        -- 0x000354fc XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00035500 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00035504 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035508 LHU
        do local a = S.R15 + (48); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0003550c SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00035510 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00035514 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3547c else S.pc = 0x35518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x354fc] = 7

EsoDoom.AotBlocks[0x35518] = function(S)
        -- 0x00035518 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003551c LUI
        S.R15 = 0xffff8000
        -- 0x00035520 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00035524 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00035528 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003552c JAL
        S.pc = 0x34fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x35518] = 6

EsoDoom.AotBlocks[0x35530] = function(S)
        -- 0x00035530 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00035534 LW
        S.R12 = S.mem[(S.R11 + (4))] or 0
        -- 0x00035538 LW
        S.R29 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003553c BNE
        if S.R10 ~= S.R0 then S.pc = 0x3557c else S.pc = 0x35540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35530] = 4

EsoDoom.AotBlocks[0x35540] = function(S)
        -- 0x00035540 BEQ
        if S.R13 == S.R29 then S.pc = 0x355e4 else S.pc = 0x35544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35540] = 1

EsoDoom.AotBlocks[0x35544] = function(S)
        -- 0x00035544 BGE
        do local a = S.R29; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x354a4 else S.pc = 0x35548 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35544] = 1

EsoDoom.AotBlocks[0x35548] = function(S)
        -- 0x00035548 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0003554c JAL
        S.pc = 0x354a8
        return
end
EsoDoom.AotBlockInsnCounts[0x35548] = 2

EsoDoom.AotBlocks[0x35550] = function(S)
        -- 0x00035550 LW
        S.R30 = S.mem[(S.R15 + (12))] or 0
        -- 0x00035554 LW
        S.R29 = S.mem[(S.R3 + (-160))] or 0
        -- 0x00035558 LW
        S.R31 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003555c BNE
        if S.R30 ~= S.R0 then S.pc = 0x355a8 else S.pc = 0x35560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35550] = 4

EsoDoom.AotBlocks[0x35560] = function(S)
        -- 0x00035560 BEQ
        if S.R12 == S.R31 then S.pc = 0x354fc else S.pc = 0x35564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35560] = 1

EsoDoom.AotBlocks[0x35564] = function(S)
        -- 0x00035564 BLT
        do local a = S.R31; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x354f4 else S.pc = 0x35568 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35564] = 1

EsoDoom.AotBlocks[0x35568] = function(S)
        -- 0x00035568 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0003556c BNE
        if S.R14 ~= S.R13 then S.pc = 0x354fc else S.pc = 0x35570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35568] = 2

EsoDoom.AotBlocks[0x35570] = function(S)
        -- 0x00035570 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035574 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035578 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35570] = 3

EsoDoom.AotBlocks[0x3557c] = function(S)
        -- 0x0003557c LW
        S.R30 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035580 SUB
        S.R12 = BitAnd((S.R12 - S.R29), 0xFFFFFFFF)
        -- 0x00035584 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00035588 SUB
        S.R13 = BitAnd((S.R13 - S.R30), 0xFFFFFFFF)
        -- 0x0003558c SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00035590 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00035594 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035598 MUL
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003559c MUL
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000355a0 SLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000355a4 JAL
        S.pc = 0x354a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3557c] = 11

EsoDoom.AotBlocks[0x355a8] = function(S)
        -- 0x000355a8 LW
        S.R5 = S.mem[(S.R15 + (0))] or 0
        -- 0x000355ac SUB
        S.R29 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x000355b0 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x000355b4 SUB
        S.R12 = BitAnd((S.R12 - S.R5), 0xFFFFFFFF)
        -- 0x000355b8 SRAI
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R30, 16), 0xFFFFFFFF)
        -- 0x000355bc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000355c0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000355c4 MUL
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R29 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000355c8 MUL
        do local a = S.R12; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000355cc BLT
        do local a = S.R29; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x355dc else S.pc = 0x355d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x355a8] = 10

EsoDoom.AotBlocks[0x355d0] = function(S)
        -- 0x000355d0 BEQ
        if S.R12 == S.R29 then S.pc = 0x354fc else S.pc = 0x355d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x355d0] = 1

EsoDoom.AotBlocks[0x355d4] = function(S)
        -- 0x000355d4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000355d8 JAL
        S.pc = 0x354f8
        return
end
EsoDoom.AotBlockInsnCounts[0x355d4] = 2

EsoDoom.AotBlocks[0x355dc] = function(S)
        -- 0x000355dc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000355e0 JAL
        S.pc = 0x354f8
        return
end
EsoDoom.AotBlockInsnCounts[0x355dc] = 2

EsoDoom.AotBlocks[0x355e4] = function(S)
        -- 0x000355e4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000355e8 JAL
        S.pc = 0x354a8
        return
end
EsoDoom.AotBlockInsnCounts[0x355e4] = 2

EsoDoom.AotBlocks[0x355ec] = function(S)
        -- 0x000355ec ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000355f0 BNE
        if S.R10 ~= S.R15 then S.pc = 0x355fc else S.pc = 0x355f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x355ec] = 2

EsoDoom.AotBlocks[0x355f4] = function(S)
        -- 0x000355f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000355f8 JAL
        S.pc = 0x34fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x355f4] = 2

EsoDoom.AotBlocks[0x355fc] = function(S)
        -- 0x000355fc LUI
        S.R15 = 0xffff8000
        -- 0x00035600 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00035604 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00035608 JAL
        S.pc = 0x34fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x355fc] = 4

EsoDoom.AotBlocks[0x3560c] = function(S)
        -- 0x0003560c LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00035610 LW
        S.R16 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00035614 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035618 LUI
        S.R13 = 0xba2e9000
        -- 0x0003561c ADDI
        S.R13 = BitAnd((S.R13 + (-1117)), 0xFFFFFFFF)
        -- 0x00035620 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00035624 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00035628 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003562c LW
        S.R14 = S.mem[(S.R11 + (52))] or 0
        -- 0x00035630 LW
        S.R17 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00035634 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035638 LW
        S.R12 = S.mem[(S.R3 + (-260))] or 0
        -- 0x0003563c SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x00035640 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00035644 MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035648 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003564c MUL
        do local a = S.R15; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035650 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035654 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00035658 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0003565c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00035660 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00035664 SLL
        S.R15 = BitAnd((S.R13 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00035668 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x0003566c BEQ
        if S.R15 == S.R0 then S.pc = 0x35684 else S.pc = 0x35670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3560c] = 25

EsoDoom.AotBlocks[0x35670] = function(S)
        -- 0x00035670 LW
        S.R15 = S.mem[(S.R3 + (-168))] or 0
        -- 0x00035674 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035678 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003567c SW
        S.mem[(S.R3 + (-168))] = S.R15
        -- 0x00035680 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35670] = 5

EsoDoom.AotBlocks[0x35684] = function(S)
        -- 0x00035684 LW
        S.R14 = S.mem[(S.R10 + (68))] or 0
        -- 0x00035688 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x0003568c LW
        S.R12 = S.mem[(S.R11 + (20))] or 0
        -- 0x00035690 ADDI
        S.R16 = BitAnd((S.R3 + (-168)), 0xFFFFFFFF)
        -- 0x00035694 LW
        S.R13 = S.mem[(S.R11 + (68))] or 0
        -- 0x00035698 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0003569c LW
        S.R7 = S.mem[(S.R3 + (-204))] or 0
        -- 0x000356a0 LW
        S.R31 = S.mem[(S.R10 + (12))] or 0
        -- 0x000356a4 LW
        S.R29 = S.mem[(S.R11 + (12))] or 0
        -- 0x000356a8 LW
        S.R30 = S.mem[(S.R10 + (16))] or 0
        -- 0x000356ac LW
        S.R28 = S.mem[(S.R11 + (16))] or 0
        -- 0x000356b0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000356b4 LW
        S.R11 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000356b8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x000356bc SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000356c0 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000356c4 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000356c8 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000356cc LUI
        S.R14 = 0x49a000
        -- 0x000356d0 ADDI
        S.R10 = BitAnd((S.R7 + (-1)), 0xFFFFFFFF)
        -- 0x000356d4 ADDI
        S.R14 = BitAnd((S.R14 + (-104)), 0xFFFFFFFF)
        -- 0x000356d8 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x000356dc SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x000356e0 SW
        S.mem[(S.R3 + (-144))] = S.R15
        -- 0x000356e4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000356e8 SUB
        S.R17 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x000356ec SUB
        S.R16 = BitAnd((S.R28 - S.R30), 0xFFFFFFFF)
        -- 0x000356f0 SW
        S.mem[(S.R3 + (-148))] = S.R13
        -- 0x000356f4 SW
        S.mem[(S.R3 + (-152))] = S.R12
        -- 0x000356f8 SW
        S.mem[(S.R3 + (-1384))] = S.R11
        -- 0x000356fc SW
        S.mem[(S.R14 + (8))] = S.R17
        -- 0x00035700 SW
        S.mem[(S.R14 + (0))] = S.R31
        -- 0x00035704 SW
        S.mem[(S.R14 + (4))] = S.R30
        -- 0x00035708 SW
        S.mem[(S.R14 + (12))] = S.R16
        -- 0x0003570c SW
        S.mem[(S.R3 + (-156))] = S.R29
        -- 0x00035710 SW
        S.mem[(S.R3 + (-160))] = S.R28
        -- 0x00035714 JAL
        S.pc = 0x35460
        return
end
EsoDoom.AotBlockInsnCounts[0x35684] = 37

EsoDoom.AotBlocks[0x35718] = function(S)
        -- 0x00035718 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003571c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00035720 LUI
        S.R8 = 0x490000
        -- 0x00035724 ADDI
        S.R8 = BitAnd((S.R8 + (-556)), 0xFFFFFFFF)
        -- 0x00035728 LUI
        S.R14 = 0x49a000
        -- 0x0003572c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00035730 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00035734 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x00035738 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003573c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00035740 SW
        S.mem[(S.R3 + (-120))] = S.R14
        -- 0x00035744 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00035748 BEQ
        if S.R15 == S.R18 then S.pc = 0x35840 else S.pc = 0x3574c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35718] = 13

EsoDoom.AotBlocks[0x3574c] = function(S)
        -- 0x0003574c LUI
        S.R14 = 0x6a000
        -- 0x00035750 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00035754 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00035758 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003575c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00035760 ADDI
        S.R8 = BitAnd((S.R8 + (13)), 0xFFFFFFFF)
        -- 0x00035764 ADDI
        S.R22 = BitAnd((S.R14 + (-1744)), 0xFFFFFFFF)
        -- 0x00035768 ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003576c JAL
        S.pc = 0x357dc
        return
end
EsoDoom.AotBlockInsnCounts[0x3574c] = 9

EsoDoom.AotBlocks[0x35770] = function(S)
        -- 0x00035770 JAL
        S.R1 = 0x35774
        S.pc = 0x3ae10
        return
end
EsoDoom.AotBlockInsnCounts[0x35770] = 1

EsoDoom.AotBlocks[0x35774] = function(S)
        -- 0x00035774 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035778 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003577c BEQ
        if S.R15 == S.R18 then S.pc = 0x357d0 else S.pc = 0x35780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35774] = 3

EsoDoom.AotBlocks[0x35780] = function(S)
        -- 0x00035780 LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00035784 JAL
        S.R1 = 0x35788
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x35780] = 2

EsoDoom.AotBlocks[0x35788] = function(S)
        -- 0x00035788 SW
        S.mem[(S.R21 + (4))] = S.R10
        -- 0x0003578c LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00035790 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00035794 JAL
        S.R1 = 0x35798
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x35788] = 4

EsoDoom.AotBlocks[0x35798] = function(S)
        -- 0x00035798 SW
        S.mem[(S.R21 + (8))] = S.R10
        -- 0x0003579c LW
        S.R15 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000357a0 LW
        S.R12 = S.mem[(S.R8 + (-13))] or 0
        -- 0x000357a4 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000357a8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000357ac SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000357b0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000357b4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000357b8 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x000357bc BGE
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35818 else S.pc = 0x357c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35798] = 10

EsoDoom.AotBlocks[0x3579c] = function(S)
        -- 0x0003579c LW
        S.R15 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000357a0 LW
        S.R12 = S.mem[(S.R8 + (-13))] or 0
        -- 0x000357a4 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000357a8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000357ac SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000357b0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000357b4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000357b8 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x000357bc BGE
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35818 else S.pc = 0x357c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3579c] = 9

EsoDoom.AotBlocks[0x357c0] = function(S)
        -- 0x000357c0 LW
        S.R13 = S.mem[(S.R8 + (11))] or 0
        -- 0x000357c4 ADDI
        S.R14 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000357c8 SW
        S.mem[(S.R3 + (-120))] = S.R14
        -- 0x000357cc SW
        S.mem[(S.R15 + (16))] = S.R13
        -- 0x000357d0 LW
        S.R15 = S.mem[(S.R8 + (15))] or 0
        -- 0x000357d4 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x000357d8 BEQ
        if S.R15 == S.R18 then S.pc = 0x35830 else S.pc = 0x357dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x357c0] = 7

EsoDoom.AotBlocks[0x357d0] = function(S)
        -- 0x000357d0 LW
        S.R15 = S.mem[(S.R8 + (15))] or 0
        -- 0x000357d4 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x000357d8 BEQ
        if S.R15 == S.R18 then S.pc = 0x35830 else S.pc = 0x357dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x357d0] = 3

EsoDoom.AotBlocks[0x357dc] = function(S)
        -- 0x000357dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000357e0 ADDI
        S.R19 = BitAnd((S.R8 + (-9)), 0xFFFFFFFF)
        -- 0x000357e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x35770 else S.pc = 0x357e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x357dc] = 3

EsoDoom.AotBlocks[0x357e8] = function(S)
        -- 0x000357e8 JAL
        S.R1 = 0x357ec
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x357e8] = 1

EsoDoom.AotBlocks[0x357ec] = function(S)
        -- 0x000357ec ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000357f0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000357f4 BEQ
        if S.R15 == S.R18 then S.pc = 0x357d0 else S.pc = 0x357f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x357ec] = 3

EsoDoom.AotBlocks[0x357f8] = function(S)
        -- 0x000357f8 LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000357fc JAL
        S.R1 = 0x35800
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x357f8] = 2

EsoDoom.AotBlocks[0x35800] = function(S)
        -- 0x00035800 SW
        S.mem[(S.R21 + (4))] = S.R10
        -- 0x00035804 LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00035808 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003580c JAL
        S.R1 = 0x35810
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x35800] = 4

EsoDoom.AotBlocks[0x35810] = function(S)
        -- 0x00035810 SW
        S.mem[(S.R21 + (8))] = S.R10
        -- 0x00035814 JAL
        S.pc = 0x3579c
        return
end
EsoDoom.AotBlockInsnCounts[0x35810] = 2

EsoDoom.AotBlocks[0x35818] = function(S)
        -- 0x00035818 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0003581c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00035820 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00035824 JAL
        S.R1 = 0x35828
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x35818] = 4

EsoDoom.AotBlocks[0x35828] = function(S)
        -- 0x00035828 LW
        S.R15 = S.mem[(S.R3 + (-120))] or 0
        -- 0x0003582c JAL
        S.pc = 0x357c0
        return
end
EsoDoom.AotBlockInsnCounts[0x35828] = 2

EsoDoom.AotBlocks[0x35830] = function(S)
        -- 0x00035830 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035834 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00035838 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003583c LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00035840 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035844 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00035848 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003584c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00035850 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035854 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35830] = 10

EsoDoom.AotBlocks[0x35840] = function(S)
        -- 0x00035840 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035844 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00035848 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003584c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00035850 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035854 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35840] = 6

EsoDoom.AotBlocks[0x35858] = function(S)
        -- 0x00035858 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0003585c MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035860 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00035864 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00035868 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003586c LW
        S.R10 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00035870 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035874 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x00035878 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003587c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035880 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00035884 LH
        do local a = S.R15 + (22); local m = a % 4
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
        -- 0x00035888 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003588c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035890 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00035894 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00035898 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35858] = 17

EsoDoom.AotBlocks[0x3589c] = function(S)
        -- 0x0003589c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000358a0 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000358a4 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000358a8 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000358ac SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000358b0 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000358b4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000358b8 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x000358bc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000358c0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000358c4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000358c8 LH
        do local a = S.R15 + (22); local m = a % 4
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
        -- 0x000358cc SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000358d0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000358d4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000358d8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000358dc LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x000358e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3589c] = 18

EsoDoom.AotBlocks[0x358e4] = function(S)
        -- 0x000358e4 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000358e8 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000358ec LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000358f0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000358f4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000358f8 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x000358fc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00035900 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035904 LHU
        do local a = S.R15 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00035908 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x4)
        -- 0x0003590c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358e4] = 11

EsoDoom.AotBlocks[0x35910] = function(S)
        -- 0x00035910 LHU
        do local a = S.R10 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00035914 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035918 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0003591c BEQ
        if S.R15 == S.R0 then S.pc = 0x35934 else S.pc = 0x35920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35910] = 4

EsoDoom.AotBlocks[0x35920] = function(S)
        -- 0x00035920 LW
        S.R10 = S.mem[(S.R10 + (48))] or 0
        -- 0x00035924 BEQ
        if S.R10 == S.R11 then S.pc = 0x3592c else S.pc = 0x35928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35920] = 2

EsoDoom.AotBlocks[0x35928] = function(S)
        -- 0x00035928 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35928] = 1

EsoDoom.AotBlocks[0x3592c] = function(S)
        -- 0x0003592c LW
        S.R10 = S.mem[(S.R14 + (52))] or 0
        -- 0x00035930 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3592c] = 2

EsoDoom.AotBlocks[0x35934] = function(S)
        -- 0x00035934 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035938 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35934] = 2

EsoDoom.AotBlocks[0x3593c] = function(S)
        -- 0x0003593c LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035940 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035944 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00035948 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35988 else S.pc = 0x3594c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3593c] = 4

EsoDoom.AotBlocks[0x3594c] = function(S)
        -- 0x0003594c LW
        S.R15 = S.mem[(S.R11 + (84))] or 0
        -- 0x00035950 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035954 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035958 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003595c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035960 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035964 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035968 BEQ
        if S.R14 == S.R0 then S.pc = 0x35984 else S.pc = 0x3596c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3594c] = 8

EsoDoom.AotBlocks[0x35958] = function(S)
        -- 0x00035958 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003595c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035960 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035964 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035968 BEQ
        if S.R14 == S.R0 then S.pc = 0x35984 else S.pc = 0x3596c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35958] = 5

EsoDoom.AotBlocks[0x3596c] = function(S)
        -- 0x0003596c LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035970 BEQ
        if S.R11 == S.R14 then S.pc = 0x3598c else S.pc = 0x35974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3596c] = 2

EsoDoom.AotBlocks[0x35974] = function(S)
        -- 0x00035974 BEQ
        if S.R14 == S.R0 then S.pc = 0x35984 else S.pc = 0x35978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35974] = 1

EsoDoom.AotBlocks[0x35978] = function(S)
        -- 0x00035978 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003597c BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35984 else S.pc = 0x35980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35978] = 2

EsoDoom.AotBlocks[0x35980] = function(S)
        -- 0x00035980 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035984 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35958 else S.pc = 0x35988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35980] = 2

EsoDoom.AotBlocks[0x35984] = function(S)
        -- 0x00035984 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35958 else S.pc = 0x35988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35984] = 1

EsoDoom.AotBlocks[0x35988] = function(S)
        -- 0x00035988 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35988] = 1

EsoDoom.AotBlocks[0x3598c] = function(S)
        -- 0x0003598c LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035990 JAL
        S.pc = 0x35974
        return
end
EsoDoom.AotBlockInsnCounts[0x3598c] = 2

EsoDoom.AotBlocks[0x35994] = function(S)
        -- 0x00035994 LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035998 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x359ec else S.pc = 0x3599c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35994] = 2

EsoDoom.AotBlocks[0x3599c] = function(S)
        -- 0x0003599c LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x000359a0 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000359a4 LUI
        S.R11 = 0xfe0c0000
        -- 0x000359a8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000359ac LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000359b0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000359b4 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x000359b8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000359bc BEQ
        if S.R14 == S.R0 then S.pc = 0x359d8 else S.pc = 0x359c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3599c] = 9

EsoDoom.AotBlocks[0x359ac] = function(S)
        -- 0x000359ac LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000359b0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000359b4 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x000359b8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000359bc BEQ
        if S.R14 == S.R0 then S.pc = 0x359d8 else S.pc = 0x359c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359ac] = 5

EsoDoom.AotBlocks[0x359c0] = function(S)
        -- 0x000359c0 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x000359c4 BEQ
        if S.R10 == S.R14 then S.pc = 0x359e4 else S.pc = 0x359c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359c0] = 2

EsoDoom.AotBlocks[0x359c8] = function(S)
        -- 0x000359c8 BEQ
        if S.R14 == S.R0 then S.pc = 0x359d8 else S.pc = 0x359cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x359c8] = 1

EsoDoom.AotBlocks[0x359cc] = function(S)
        -- 0x000359cc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000359d0 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x359d8 else S.pc = 0x359d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x359cc] = 2

EsoDoom.AotBlocks[0x359d4] = function(S)
        -- 0x000359d4 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000359d8 BNE
        if S.R12 ~= S.R15 then S.pc = 0x359ac else S.pc = 0x359dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x359d4] = 2

EsoDoom.AotBlocks[0x359d8] = function(S)
        -- 0x000359d8 BNE
        if S.R12 ~= S.R15 then S.pc = 0x359ac else S.pc = 0x359dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x359d8] = 1

EsoDoom.AotBlocks[0x359dc] = function(S)
        -- 0x000359dc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000359e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359dc] = 2

EsoDoom.AotBlocks[0x359e4] = function(S)
        -- 0x000359e4 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x000359e8 JAL
        S.pc = 0x359c8
        return
end
EsoDoom.AotBlockInsnCounts[0x359e4] = 2

EsoDoom.AotBlocks[0x359ec] = function(S)
        -- 0x000359ec LUI
        S.R11 = 0xfe0c0000
        -- 0x000359f0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000359f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359ec] = 3

EsoDoom.AotBlocks[0x359f8] = function(S)
        -- 0x000359f8 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000359fc LW
        S.R10 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035a00 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35b28 else S.pc = 0x35a04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x359f8] = 3

EsoDoom.AotBlocks[0x35a04] = function(S)
        -- 0x00035a04 ADDI
        S.R2 = BitAnd((S.R2 + (-144)), 0xFFFFFFFF)
        -- 0x00035a08 SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x00035a0c ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035a10 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035a14 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035a18 ADDI
        S.R28 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00035a1c ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x00035a20 ADDI
        S.R29 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00035a24 LW
        S.R14 = S.mem[(S.R16 + (84))] or 0
        -- 0x00035a28 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00035a2c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00035a30 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035a34 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035a38 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035a3c BEQ
        if S.R14 == S.R0 then S.pc = 0x35a6c else S.pc = 0x35a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a04] = 15

EsoDoom.AotBlocks[0x35a24] = function(S)
        -- 0x00035a24 LW
        S.R14 = S.mem[(S.R16 + (84))] or 0
        -- 0x00035a28 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00035a2c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00035a30 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035a34 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035a38 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035a3c BEQ
        if S.R14 == S.R0 then S.pc = 0x35a6c else S.pc = 0x35a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a24] = 7

EsoDoom.AotBlocks[0x35a40] = function(S)
        -- 0x00035a40 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035a44 BEQ
        if S.R16 == S.R14 then S.pc = 0x35ab4 else S.pc = 0x35a48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a40] = 2

EsoDoom.AotBlocks[0x35a48] = function(S)
        -- 0x00035a48 BEQ
        if S.R14 == S.R0 then S.pc = 0x35a6c else S.pc = 0x35a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a48] = 1

EsoDoom.AotBlocks[0x35a4c] = function(S)
        -- 0x00035a4c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035a50 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35a6c else S.pc = 0x35a54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a4c] = 2

EsoDoom.AotBlocks[0x35a54] = function(S)
        -- 0x00035a54 BEQ
        if S.R12 == S.R28 then S.pc = 0x35abc else S.pc = 0x35a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a54] = 1

EsoDoom.AotBlocks[0x35a58] = function(S)
        -- 0x00035a58 BEQ
        if S.R12 == S.R29 then S.pc = 0x35ac4 else S.pc = 0x35a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a58] = 1

EsoDoom.AotBlocks[0x35a5c] = function(S)
        -- 0x00035a5c SLLI
        S.R14 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035a60 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00035a64 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00035a68 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00035a6c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00035a70 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35a24 else S.pc = 0x35a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a5c] = 6

EsoDoom.AotBlocks[0x35a6c] = function(S)
        -- 0x00035a6c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00035a70 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35a24 else S.pc = 0x35a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a6c] = 2

EsoDoom.AotBlocks[0x35a74] = function(S)
        -- 0x00035a74 BEQ
        if S.R12 == S.R0 then S.pc = 0x35b18 else S.pc = 0x35a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a74] = 1

EsoDoom.AotBlocks[0x35a78] = function(S)
        -- 0x00035a78 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035a7c LW
        S.R10 = S.mem[(S.R2 + (40))] or 0
        -- 0x00035a80 BEQ
        if S.R12 == S.R15 then S.pc = 0x35aa8 else S.pc = 0x35a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a78] = 3

EsoDoom.AotBlocks[0x35a84] = function(S)
        -- 0x00035a84 ADDI
        S.R15 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x00035a88 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035a8c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035a90 ADDI
        S.R15 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00035a94 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035a98 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035a9c BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35aa4 else S.pc = 0x35aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a84] = 7

EsoDoom.AotBlocks[0x35a94] = function(S)
        -- 0x00035a94 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035a98 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035a9c BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35aa4 else S.pc = 0x35aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a94] = 3

EsoDoom.AotBlocks[0x35aa0] = function(S)
        -- 0x00035aa0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035aa4 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35a94 else S.pc = 0x35aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35aa0] = 2

EsoDoom.AotBlocks[0x35aa4] = function(S)
        -- 0x00035aa4 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35a94 else S.pc = 0x35aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35aa4] = 1

EsoDoom.AotBlocks[0x35aa8] = function(S)
        -- 0x00035aa8 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00035aac ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00035ab0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35aa8] = 3

EsoDoom.AotBlocks[0x35ab4] = function(S)
        -- 0x00035ab4 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035ab8 JAL
        S.pc = 0x35a48
        return
end
EsoDoom.AotBlockInsnCounts[0x35ab4] = 2

EsoDoom.AotBlocks[0x35abc] = function(S)
        -- 0x00035abc ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00035ac0 JAL
        S.pc = 0x35a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x35abc] = 2

EsoDoom.AotBlocks[0x35ac4] = function(S)
        -- 0x00035ac4 LUI
        S.R10 = 0x6a000
        -- 0x00035ac8 ADDI
        S.R10 = BitAnd((S.R10 + (-1704)), 0xFFFFFFFF)
        -- 0x00035acc SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x00035ad0 SW
        S.mem[(S.R2 + (24))] = S.R16
        -- 0x00035ad4 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00035ad8 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00035adc SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00035ae0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00035ae4 JAL
        S.R1 = 0x35ae8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x35ac4] = 9

EsoDoom.AotBlocks[0x35ae8] = function(S)
        -- 0x00035ae8 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00035aec LW
        S.R16 = S.mem[(S.R2 + (24))] or 0
        -- 0x00035af0 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00035af4 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035af8 LW
        S.R10 = S.mem[(S.R16 + (80))] or 0
        -- 0x00035afc LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035b00 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00035b04 LW
        S.R11 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035b08 ADDI
        S.R28 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00035b0c ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x00035b10 ADDI
        S.R29 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00035b14 JAL
        S.pc = 0x35a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x35ae8] = 12

EsoDoom.AotBlocks[0x35b18] = function(S)
        -- 0x00035b18 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00035b1c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035b20 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00035b24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b18] = 4

EsoDoom.AotBlocks[0x35b28] = function(S)
        -- 0x00035b28 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035b2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b28] = 2

EsoDoom.AotBlocks[0x35b30] = function(S)
        -- 0x00035b30 LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035b34 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35b8c else S.pc = 0x35b38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b30] = 2

EsoDoom.AotBlocks[0x35b38] = function(S)
        -- 0x00035b38 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x00035b3c SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035b40 LUI
        S.R11 = 0x80000000
        -- 0x00035b44 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035b48 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00035b4c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035b50 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035b54 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035b58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035b5c BEQ
        if S.R14 == S.R0 then S.pc = 0x35b78 else S.pc = 0x35b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b38] = 10

EsoDoom.AotBlocks[0x35b4c] = function(S)
        -- 0x00035b4c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035b50 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035b54 LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035b58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035b5c BEQ
        if S.R14 == S.R0 then S.pc = 0x35b78 else S.pc = 0x35b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b4c] = 5

EsoDoom.AotBlocks[0x35b60] = function(S)
        -- 0x00035b60 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035b64 BEQ
        if S.R10 == S.R14 then S.pc = 0x35b84 else S.pc = 0x35b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b60] = 2

EsoDoom.AotBlocks[0x35b68] = function(S)
        -- 0x00035b68 BEQ
        if S.R14 == S.R0 then S.pc = 0x35b78 else S.pc = 0x35b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b68] = 1

EsoDoom.AotBlocks[0x35b6c] = function(S)
        -- 0x00035b6c LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00035b70 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35b78 else S.pc = 0x35b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b6c] = 2

EsoDoom.AotBlocks[0x35b74] = function(S)
        -- 0x00035b74 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035b78 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35b4c else S.pc = 0x35b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b74] = 2

EsoDoom.AotBlocks[0x35b78] = function(S)
        -- 0x00035b78 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35b4c else S.pc = 0x35b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b78] = 1

EsoDoom.AotBlocks[0x35b7c] = function(S)
        -- 0x00035b7c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035b80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b7c] = 2

EsoDoom.AotBlocks[0x35b84] = function(S)
        -- 0x00035b84 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035b88 JAL
        S.pc = 0x35b68
        return
end
EsoDoom.AotBlockInsnCounts[0x35b84] = 2

EsoDoom.AotBlocks[0x35b8c] = function(S)
        -- 0x00035b8c LUI
        S.R11 = 0x80000000
        -- 0x00035b90 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00035b94 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035b98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b8c] = 4

EsoDoom.AotBlocks[0x35b9c] = function(S)
        -- 0x00035b9c LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035ba0 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35bf4 else S.pc = 0x35ba4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b9c] = 2

EsoDoom.AotBlocks[0x35ba4] = function(S)
        -- 0x00035ba4 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x00035ba8 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035bac ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035bb0 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035bb4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035bb8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035bbc LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035bc0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035bc4 BEQ
        if S.R14 == S.R0 then S.pc = 0x35be0 else S.pc = 0x35bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ba4] = 9

EsoDoom.AotBlocks[0x35bb4] = function(S)
        -- 0x00035bb4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035bb8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035bbc LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035bc0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035bc4 BEQ
        if S.R14 == S.R0 then S.pc = 0x35be0 else S.pc = 0x35bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bb4] = 5

EsoDoom.AotBlocks[0x35bc8] = function(S)
        -- 0x00035bc8 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035bcc BEQ
        if S.R10 == S.R14 then S.pc = 0x35bec else S.pc = 0x35bd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bc8] = 2

EsoDoom.AotBlocks[0x35bd0] = function(S)
        -- 0x00035bd0 BEQ
        if S.R14 == S.R0 then S.pc = 0x35be0 else S.pc = 0x35bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bd0] = 1

EsoDoom.AotBlocks[0x35bd4] = function(S)
        -- 0x00035bd4 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00035bd8 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35be0 else S.pc = 0x35bdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bd4] = 2

EsoDoom.AotBlocks[0x35bdc] = function(S)
        -- 0x00035bdc ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035be0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35bb4 else S.pc = 0x35be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bdc] = 2

EsoDoom.AotBlocks[0x35be0] = function(S)
        -- 0x00035be0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35bb4 else S.pc = 0x35be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35be0] = 1

EsoDoom.AotBlocks[0x35be4] = function(S)
        -- 0x00035be4 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035be8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35be4] = 2

EsoDoom.AotBlocks[0x35bec] = function(S)
        -- 0x00035bec LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035bf0 JAL
        S.pc = 0x35bd0
        return
end
EsoDoom.AotBlockInsnCounts[0x35bec] = 2

EsoDoom.AotBlocks[0x35bf4] = function(S)
        -- 0x00035bf4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035bf8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035bfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bf4] = 3

EsoDoom.AotBlocks[0x35c00] = function(S)
        -- 0x00035c00 LW
        S.R12 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00035c04 ADDI
        S.R14 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00035c08 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35c44 else S.pc = 0x35c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c00] = 3

EsoDoom.AotBlocks[0x35c0c] = function(S)
        -- 0x00035c0c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00035c10 MUL
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035c14 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00035c18 LH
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
          S.R10 = h end
        -- 0x00035c1c ADDI
        S.R15 = BitAnd((S.R15 + (104)), 0xFFFFFFFF)
        -- 0x00035c20 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00035c24 JAL
        S.pc = 0x35c30
        return
end
EsoDoom.AotBlockInsnCounts[0x35c0c] = 7

EsoDoom.AotBlocks[0x35c28] = function(S)
        -- 0x00035c28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00035c2c BEQ
        if S.R14 == S.R12 then S.pc = 0x35c44 else S.pc = 0x35c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c28] = 2

EsoDoom.AotBlocks[0x35c30] = function(S)
        -- 0x00035c30 LH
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
        -- 0x00035c34 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00035c38 BNE
        if S.R13 ~= S.R10 then S.pc = 0x35c28 else S.pc = 0x35c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c30] = 3

EsoDoom.AotBlocks[0x35c3c] = function(S)
        -- 0x00035c3c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035c40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c3c] = 2

EsoDoom.AotBlocks[0x35c44] = function(S)
        -- 0x00035c44 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00035c48 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035c4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c44] = 3

EsoDoom.AotBlocks[0x35c50] = function(S)
        -- 0x00035c50 LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035c54 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35c94 else S.pc = 0x35c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c50] = 2

EsoDoom.AotBlocks[0x35c58] = function(S)
        -- 0x00035c58 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x00035c5c SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035c60 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035c64 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035c68 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035c6c LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035c70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035c74 BEQ
        if S.R14 == S.R0 then S.pc = 0x35c90 else S.pc = 0x35c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c58] = 8

EsoDoom.AotBlocks[0x35c64] = function(S)
        -- 0x00035c64 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035c68 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035c6c LHU
        do local a = S.R13 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00035c70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035c74 BEQ
        if S.R14 == S.R0 then S.pc = 0x35c90 else S.pc = 0x35c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c64] = 5

EsoDoom.AotBlocks[0x35c78] = function(S)
        -- 0x00035c78 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035c7c BEQ
        if S.R10 == S.R14 then S.pc = 0x35c9c else S.pc = 0x35c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c78] = 2

EsoDoom.AotBlocks[0x35c80] = function(S)
        -- 0x00035c80 BEQ
        if S.R14 == S.R0 then S.pc = 0x35c90 else S.pc = 0x35c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c80] = 1

EsoDoom.AotBlocks[0x35c84] = function(S)
        -- 0x00035c84 LH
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
          S.R14 = h end
        -- 0x00035c88 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35c90 else S.pc = 0x35c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c84] = 2

EsoDoom.AotBlocks[0x35c8c] = function(S)
        -- 0x00035c8c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035c90 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35c64 else S.pc = 0x35c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c8c] = 2

EsoDoom.AotBlocks[0x35c90] = function(S)
        -- 0x00035c90 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35c64 else S.pc = 0x35c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c90] = 1

EsoDoom.AotBlocks[0x35c94] = function(S)
        -- 0x00035c94 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035c98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c94] = 2

EsoDoom.AotBlocks[0x35c9c] = function(S)
        -- 0x00035c9c LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035ca0 JAL
        S.pc = 0x35c80
        return
end
EsoDoom.AotBlockInsnCounts[0x35c9c] = 2

EsoDoom.AotBlocks[0x35ca4] = function(S)
        -- 0x00035ca4 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00035ca8 LW
        S.R16 = S.mem[(S.R12 + (132))] or 0
        -- 0x00035cac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00035cb0 SLLI
        S.R10 = BitAnd((S.R10 * 64), 0xFFFFFFFF)
        -- 0x00035cb4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00035cb8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00035cbc BEQ
        if S.R16 == S.R0 then S.pc = 0x35cec else S.pc = 0x35cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ca4] = 7

EsoDoom.AotBlocks[0x35cc0] = function(S)
        -- 0x00035cc0 LH
        do local a = S.R15 + (18); local m = a % 4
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
        -- 0x00035cc4 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00035cc8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035ccc ADDI
        S.R10 = BitAnd((S.R0 + (141)), 0xFFFFFFFF)
        -- 0x00035cd0 BLTU
        if S.R10 < S.R13 then S.pc = 0x35d04 else S.pc = 0x35cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cc0] = 5

EsoDoom.AotBlocks[0x35cc4] = function(S)
        -- 0x00035cc4 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00035cc8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035ccc ADDI
        S.R10 = BitAnd((S.R0 + (141)), 0xFFFFFFFF)
        -- 0x00035cd0 BLTU
        if S.R10 < S.R13 then S.pc = 0x35d04 else S.pc = 0x35cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cc4] = 4

EsoDoom.AotBlocks[0x35cd4] = function(S)
        -- 0x00035cd4 LUI
        S.R13 = 0x6b000
        -- 0x00035cd8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00035cdc ADDI
        S.R13 = BitAnd((S.R13 + (548)), 0xFFFFFFFF)
        -- 0x00035ce0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00035ce4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035ce8 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cd4] = 6

EsoDoom.AotBlocks[0x35cec] = function(S)
        -- 0x00035cec LW
        S.R14 = S.mem[(S.R12 + (88))] or 0
        -- 0x00035cf0 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00035cf4 BEQ
        if S.R14 == S.R13 then S.pc = 0x35d04 else S.pc = 0x35cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cec] = 3

EsoDoom.AotBlocks[0x35cf8] = function(S)
        -- 0x00035cf8 ADDI
        S.R14 = BitAnd((S.R14 + (-31)), 0xFFFFFFFF)
        -- 0x00035cfc ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035d00 BLTU
        if S.R10 < S.R14 then S.pc = 0x35d10 else S.pc = 0x35d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cf8] = 3

EsoDoom.AotBlocks[0x35d04] = function(S)
        -- 0x00035d04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035d08 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035d0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d04] = 3

EsoDoom.AotBlocks[0x35d10] = function(S)
        -- 0x00035d10 LH
        do local a = S.R15 + (18); local m = a % 4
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
        -- 0x00035d14 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00035d18 BEQ
        if S.R14 == S.R13 then S.pc = 0x361e8 else S.pc = 0x35d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d10] = 3

EsoDoom.AotBlocks[0x35d1c] = function(S)
        -- 0x00035d1c BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35d50 else S.pc = 0x35d20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d1c] = 1

EsoDoom.AotBlocks[0x35d20] = function(S)
        -- 0x00035d20 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00035d24 BEQ
        if S.R14 == S.R13 then S.pc = 0x36200 else S.pc = 0x35d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d20] = 2

EsoDoom.AotBlocks[0x35d28] = function(S)
        -- 0x00035d28 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00035d2c BEQ
        if S.R14 == S.R13 then S.pc = 0x35df0 else S.pc = 0x35d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d28] = 2

EsoDoom.AotBlocks[0x35d30] = function(S)
        -- 0x00035d30 BNE
        if S.R14 ~= S.R10 then S.pc = 0x35d04 else S.pc = 0x35d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d30] = 1

EsoDoom.AotBlocks[0x35d34] = function(S)
        -- 0x00035d34 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035d38 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d3c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d40 JAL
        S.R1 = 0x35d44
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35d34] = 4

EsoDoom.AotBlocks[0x35d38] = function(S)
        -- 0x00035d38 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d3c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d40 JAL
        S.R1 = 0x35d44
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35d38] = 3

EsoDoom.AotBlocks[0x35d44] = function(S)
        -- 0x00035d44 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035d48 SH
        do local a = S.R15 + (18)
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
        -- 0x00035d4c JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35d44] = 3

EsoDoom.AotBlocks[0x35d50] = function(S)
        -- 0x00035d50 ADDI
        S.R13 = BitAnd((S.R0 + (97)), 0xFFFFFFFF)
        -- 0x00035d54 BEQ
        if S.R14 == S.R13 then S.pc = 0x35ddc else S.pc = 0x35d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d50] = 2

EsoDoom.AotBlocks[0x35d58] = function(S)
        -- 0x00035d58 ADDI
        S.R13 = BitAnd((S.R14 + (-125)), 0xFFFFFFFF)
        -- 0x00035d5c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00035d60 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035d64 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035d68 BGEU
        if S.R10 >= S.R13 then S.pc = 0x35cc4 else S.pc = 0x35d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d58] = 5

EsoDoom.AotBlocks[0x35d6c] = function(S)
        -- 0x00035d6c JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35d6c] = 1

EsoDoom.AotBlocks[0x35d70] = function(S)
        -- 0x00035d70 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035d74 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d78 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d7c JAL
        S.R1 = 0x35d80
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x35d70] = 4

EsoDoom.AotBlocks[0x35d74] = function(S)
        -- 0x00035d74 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d78 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d7c JAL
        S.R1 = 0x35d80
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x35d74] = 3

EsoDoom.AotBlocks[0x35d80] = function(S)
        -- 0x00035d80 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035d84 SH
        do local a = S.R15 + (18)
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
        -- 0x00035d88 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35d80] = 3

EsoDoom.AotBlocks[0x35d8c] = function(S)
        -- 0x00035d8c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00035d90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d94 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d98 JAL
        S.R1 = 0x35d9c
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35d8c] = 4

EsoDoom.AotBlocks[0x35d90] = function(S)
        -- 0x00035d90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d94 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d98 JAL
        S.R1 = 0x35d9c
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35d90] = 3

EsoDoom.AotBlocks[0x35d9c] = function(S)
        -- 0x00035d9c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035da0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035da4 SH
        do local a = S.R15 + (18)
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
        -- 0x00035da8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035dac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d9c] = 5

EsoDoom.AotBlocks[0x35db0] = function(S)
        -- 0x00035db0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035db4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035db8 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00035dbc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035dc0 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35db0] = 5

EsoDoom.AotBlocks[0x35dc4] = function(S)
        -- 0x00035dc4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035dc8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035dcc ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035dd0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035dd4 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35dc4] = 5

EsoDoom.AotBlocks[0x35dd8] = function(S)
        -- 0x00035dd8 BNE
        if S.R16 ~= S.R0 then S.pc = 0x35d04 else S.pc = 0x35ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x35dd8] = 1

EsoDoom.AotBlocks[0x35ddc] = function(S)
        -- 0x00035ddc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035de0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035de4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035de8 JAL
        S.pc = 0x38dec
        return
end
EsoDoom.AotBlockInsnCounts[0x35ddc] = 4

EsoDoom.AotBlocks[0x35dec] = function(S)
        -- 0x00035dec BNE
        if S.R16 ~= S.R0 then S.pc = 0x35d04 else S.pc = 0x35df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35dec] = 1

EsoDoom.AotBlocks[0x35df0] = function(S)
        -- 0x00035df0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035df4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035df8 JAL
        S.R1 = 0x35dfc
        S.pc = 0x38dec
        return
end
EsoDoom.AotBlockInsnCounts[0x35df0] = 3

EsoDoom.AotBlocks[0x35dfc] = function(S)
        -- 0x00035dfc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035e00 SH
        do local a = S.R15 + (18)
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
        -- 0x00035e04 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35dfc] = 3

EsoDoom.AotBlocks[0x35e08] = function(S)
        -- 0x00035e08 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e10 JAL
        S.pc = 0x18098
        return
end
EsoDoom.AotBlockInsnCounts[0x35e08] = 3

EsoDoom.AotBlocks[0x35e14] = function(S)
        -- 0x00035e14 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035e18 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035e1c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e20 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035e24 JAL
        S.R1 = 0x35e28
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x35e14] = 5

EsoDoom.AotBlocks[0x35e1c] = function(S)
        -- 0x00035e1c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e20 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035e24 JAL
        S.R1 = 0x35e28
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x35e1c] = 3

EsoDoom.AotBlocks[0x35e28] = function(S)
        -- 0x00035e28 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035e2c SH
        do local a = S.R15 + (18)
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
        -- 0x00035e30 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35e28] = 3

EsoDoom.AotBlocks[0x35e34] = function(S)
        -- 0x00035e34 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e38 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e3c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035e40 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035e44 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e48 JAL
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x35e34] = 6

EsoDoom.AotBlocks[0x35e4c] = function(S)
        -- 0x00035e4c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035e50 JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x35e4c] = 2

EsoDoom.AotBlocks[0x35e54] = function(S)
        -- 0x00035e54 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035e58 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x35e54] = 2

EsoDoom.AotBlocks[0x35e5c] = function(S)
        -- 0x00035e5c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00035e60 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x35e5c] = 2

EsoDoom.AotBlocks[0x35e64] = function(S)
        -- 0x00035e64 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035e68 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x35e64] = 2

EsoDoom.AotBlocks[0x35e6c] = function(S)
        -- 0x00035e6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e70 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e74 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035e78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e7c JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35e6c] = 5

EsoDoom.AotBlocks[0x35e80] = function(S)
        -- 0x00035e80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e84 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e88 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00035e8c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e90 JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35e80] = 5

EsoDoom.AotBlocks[0x35e94] = function(S)
        -- 0x00035e94 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e98 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e9c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035ea0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ea4 JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35e94] = 5

EsoDoom.AotBlocks[0x35e9c] = function(S)
        -- 0x00035e9c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035ea0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ea4 JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35e9c] = 3

EsoDoom.AotBlocks[0x35ea8] = function(S)
        -- 0x00035ea8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035eac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035eb0 JAL
        S.R1 = 0x35eb4
        S.pc = 0x26940
        return
end
EsoDoom.AotBlockInsnCounts[0x35ea8] = 3

EsoDoom.AotBlocks[0x35eb4] = function(S)
        -- 0x00035eb4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035eb8 SH
        do local a = S.R15 + (18)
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
        -- 0x00035ebc JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35eb4] = 3

EsoDoom.AotBlocks[0x35ec0] = function(S)
        -- 0x00035ec0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035ec4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ec8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035ecc JAL
        S.R1 = 0x35ed0
        S.pc = 0x24dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x35ec0] = 4

EsoDoom.AotBlocks[0x35ec4] = function(S)
        -- 0x00035ec4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ec8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035ecc JAL
        S.R1 = 0x35ed0
        S.pc = 0x24dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x35ec4] = 3

EsoDoom.AotBlocks[0x35ed0] = function(S)
        -- 0x00035ed0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035ed4 SH
        do local a = S.R15 + (18)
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
        -- 0x00035ed8 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x35ed0] = 3

EsoDoom.AotBlocks[0x35edc] = function(S)
        -- 0x00035edc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ee0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ee4 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035ee8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035eec JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35edc] = 5

EsoDoom.AotBlocks[0x35ef0] = function(S)
        -- 0x00035ef0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ef4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ef8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035efc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f00 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35ef0] = 5

EsoDoom.AotBlocks[0x35f04] = function(S)
        -- 0x00035f04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f08 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f0c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035f10 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035f14 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f18 JAL
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x35f04] = 6

EsoDoom.AotBlocks[0x35f1c] = function(S)
        -- 0x00035f1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f20 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f24 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00035f28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f2c JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35f1c] = 5

EsoDoom.AotBlocks[0x35f30] = function(S)
        -- 0x00035f30 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f34 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f38 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00035f3c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f40 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35f30] = 5

EsoDoom.AotBlocks[0x35f44] = function(S)
        -- 0x00035f44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f48 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f4c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035f50 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f54 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35f44] = 5

EsoDoom.AotBlocks[0x35f58] = function(S)
        -- 0x00035f58 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f5c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f60 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035f64 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f68 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35f58] = 5

EsoDoom.AotBlocks[0x35f6c] = function(S)
        -- 0x00035f6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f70 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f74 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035f78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f7c JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35f6c] = 5

EsoDoom.AotBlocks[0x35f80] = function(S)
        -- 0x00035f80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f84 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f88 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f8c JAL
        S.pc = 0x2bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x35f80] = 4

EsoDoom.AotBlocks[0x35f90] = function(S)
        -- 0x00035f90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f94 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f98 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035f9c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035fa0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035fa4 JAL
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x35f90] = 6

EsoDoom.AotBlocks[0x35fa8] = function(S)
        -- 0x00035fa8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035fac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fb0 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035fb4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035fb8 JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x35fa8] = 5

EsoDoom.AotBlocks[0x35fbc] = function(S)
        -- 0x00035fbc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035fc0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fc4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00035fc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035fcc JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35fbc] = 5

EsoDoom.AotBlocks[0x35fd0] = function(S)
        -- 0x00035fd0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035fd4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fd8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035fdc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035fe0 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35fd0] = 5

EsoDoom.AotBlocks[0x35fe4] = function(S)
        -- 0x00035fe4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035fe8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035ff0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ff4 JAL
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35fe4] = 5

EsoDoom.AotBlocks[0x35ff8] = function(S)
        -- 0x00035ff8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ffc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036000 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00036004 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036008 JAL
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x35ff8] = 5

EsoDoom.AotBlocks[0x3600c] = function(S)
        -- 0x0003600c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036010 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036014 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036018 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003601c JAL
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x3600c] = 5

EsoDoom.AotBlocks[0x36020] = function(S)
        -- 0x00036020 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036024 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036028 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0003602c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036030 JAL
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x36020] = 5

EsoDoom.AotBlocks[0x36034] = function(S)
        -- 0x00036034 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036038 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003603c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00036040 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036044 JAL
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x36034] = 5

EsoDoom.AotBlocks[0x36048] = function(S)
        -- 0x00036048 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003604c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036050 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036054 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036058 JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x36048] = 5

EsoDoom.AotBlocks[0x3605c] = function(S)
        -- 0x0003605c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036060 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036064 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036068 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003606c JAL
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x3605c] = 5

EsoDoom.AotBlocks[0x36070] = function(S)
        -- 0x00036070 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036074 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036078 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003607c JAL
        S.pc = 0x1fa58
        return
end
EsoDoom.AotBlockInsnCounts[0x36070] = 4

EsoDoom.AotBlocks[0x36080] = function(S)
        -- 0x00036080 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036084 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036088 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003608c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036090 JAL
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x36080] = 5

EsoDoom.AotBlocks[0x36094] = function(S)
        -- 0x00036094 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036098 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003609c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000360a0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000360a4 JAL
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x36094] = 5

EsoDoom.AotBlocks[0x360a8] = function(S)
        -- 0x000360a8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000360ac JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x360a8] = 2

EsoDoom.AotBlocks[0x360b0] = function(S)
        -- 0x000360b0 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000360b4 JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x360b0] = 2

EsoDoom.AotBlocks[0x360b8] = function(S)
        -- 0x000360b8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000360bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000360c0 JAL
        S.R1 = 0x360c4
        S.pc = 0x1fa58
        return
end
EsoDoom.AotBlockInsnCounts[0x360b8] = 3

EsoDoom.AotBlocks[0x360c4] = function(S)
        -- 0x000360c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000360c8 SH
        do local a = S.R15 + (18)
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
        -- 0x000360cc JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x360c4] = 3

EsoDoom.AotBlocks[0x360d0] = function(S)
        -- 0x000360d0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000360d4 JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x360d0] = 2

EsoDoom.AotBlocks[0x360d8] = function(S)
        -- 0x000360d8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000360dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000360e0 JAL
        S.R1 = 0x360e4
        S.pc = 0x2bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x360d8] = 3

EsoDoom.AotBlocks[0x360e4] = function(S)
        -- 0x000360e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000360e8 SH
        do local a = S.R15 + (18)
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
        -- 0x000360ec JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x360e4] = 3

EsoDoom.AotBlocks[0x360f0] = function(S)
        -- 0x000360f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000360f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000360f8 JAL
        S.pc = 0x35e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x360f0] = 3

EsoDoom.AotBlocks[0x360fc] = function(S)
        -- 0x000360fc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036100 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036104 JAL
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x360fc] = 3

EsoDoom.AotBlocks[0x36108] = function(S)
        -- 0x00036108 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003610c JAL
        S.pc = 0x35d74
        return
end
EsoDoom.AotBlockInsnCounts[0x36108] = 2

EsoDoom.AotBlocks[0x36110] = function(S)
        -- 0x00036110 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036114 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036118 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003611c JAL
        S.R1 = 0x36120
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x36110] = 4

EsoDoom.AotBlocks[0x36120] = function(S)
        -- 0x00036120 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036124 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036128 JAL
        S.R1 = 0x3612c
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x36120] = 3

EsoDoom.AotBlocks[0x3612c] = function(S)
        -- 0x0003612c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036130 SH
        do local a = S.R15 + (18)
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
        -- 0x00036134 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x3612c] = 3

EsoDoom.AotBlocks[0x36138] = function(S)
        -- 0x00036138 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003613c JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x36138] = 2

EsoDoom.AotBlocks[0x36140] = function(S)
        -- 0x00036140 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00036144 JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x36140] = 2

EsoDoom.AotBlocks[0x36148] = function(S)
        -- 0x00036148 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003614c JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x36148] = 2

EsoDoom.AotBlocks[0x36150] = function(S)
        -- 0x00036150 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00036154 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036158 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003615c JAL
        S.R1 = 0x36160
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x36150] = 4

EsoDoom.AotBlocks[0x36154] = function(S)
        -- 0x00036154 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036158 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003615c JAL
        S.R1 = 0x36160
        S.pc = 0x26a14
        return
end
EsoDoom.AotBlockInsnCounts[0x36154] = 3

EsoDoom.AotBlocks[0x36160] = function(S)
        -- 0x00036160 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036164 SH
        do local a = S.R15 + (18)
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
        -- 0x00036168 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x36160] = 3

EsoDoom.AotBlocks[0x3616c] = function(S)
        -- 0x0003616c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00036170 JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x3616c] = 2

EsoDoom.AotBlocks[0x36174] = function(S)
        -- 0x00036174 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036178 JAL
        S.pc = 0x35d74
        return
end
EsoDoom.AotBlockInsnCounts[0x36174] = 2

EsoDoom.AotBlocks[0x3617c] = function(S)
        -- 0x0003617c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036180 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036184 JAL
        S.pc = 0x35e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x3617c] = 3

EsoDoom.AotBlocks[0x36188] = function(S)
        -- 0x00036188 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003618c JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x36188] = 2

EsoDoom.AotBlocks[0x36190] = function(S)
        -- 0x00036190 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036194 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036198 JAL
        S.R1 = 0x3619c
        S.pc = 0x26838
        return
end
EsoDoom.AotBlockInsnCounts[0x36190] = 3

EsoDoom.AotBlocks[0x3619c] = function(S)
        -- 0x0003619c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000361a0 SH
        do local a = S.R15 + (18)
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
        -- 0x000361a4 JAL
        S.pc = 0x35d04
        return
end
EsoDoom.AotBlockInsnCounts[0x3619c] = 3

EsoDoom.AotBlocks[0x361a8] = function(S)
        -- 0x000361a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000361ac JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x361a8] = 2

EsoDoom.AotBlocks[0x361b0] = function(S)
        -- 0x000361b0 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000361b4 JAL
        S.pc = 0x36154
        return
end
EsoDoom.AotBlockInsnCounts[0x361b0] = 2

EsoDoom.AotBlocks[0x361b8] = function(S)
        -- 0x000361b8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000361bc JAL
        S.pc = 0x36154
        return
end
EsoDoom.AotBlockInsnCounts[0x361b8] = 2

EsoDoom.AotBlocks[0x361c0] = function(S)
        -- 0x000361c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000361c4 JAL
        S.pc = 0x35ec4
        return
end
EsoDoom.AotBlockInsnCounts[0x361c0] = 2

EsoDoom.AotBlocks[0x361c8] = function(S)
        -- 0x000361c8 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000361cc JAL
        S.pc = 0x35d74
        return
end
EsoDoom.AotBlockInsnCounts[0x361c8] = 2

EsoDoom.AotBlocks[0x361d0] = function(S)
        -- 0x000361d0 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000361d4 JAL
        S.pc = 0x35d90
        return
end
EsoDoom.AotBlockInsnCounts[0x361d0] = 2

EsoDoom.AotBlocks[0x361d8] = function(S)
        -- 0x000361d8 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000361dc JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x361d8] = 2

EsoDoom.AotBlocks[0x361e0] = function(S)
        -- 0x000361e0 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000361e4 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x361e0] = 2

EsoDoom.AotBlocks[0x361e8] = function(S)
        -- 0x000361e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000361ec ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000361f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000361f4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000361f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000361fc JAL
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x361e8] = 6

EsoDoom.AotBlocks[0x36200] = function(S)
        -- 0x00036200 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036204 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036208 JAL
        S.pc = 0x35e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x36200] = 3

EsoDoom.AotBlocks[0x3620c] = function(S)
        -- 0x0003620c LW
        S.R13 = S.mem[(S.R10 + (132))] or 0
        -- 0x00036210 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036214 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00036218 LH
        do local a = S.R11 + (18); local m = a % 4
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
        -- 0x0003621c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00036220 BEQ
        if S.R13 == S.R0 then S.pc = 0x36288 else S.pc = 0x36224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3620c] = 6

EsoDoom.AotBlocks[0x36224] = function(S)
        -- 0x00036224 ADDI
        S.R13 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x00036228 BEQ
        if S.R14 == S.R13 then S.pc = 0x3629c else S.pc = 0x3622c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36224] = 2

EsoDoom.AotBlocks[0x3622c] = function(S)
        -- 0x0003622c ADDI
        S.R13 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x00036230 BEQ
        if S.R14 == S.R13 then S.pc = 0x36260 else S.pc = 0x36234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3622c] = 2

EsoDoom.AotBlocks[0x36234] = function(S)
        -- 0x00036234 ADDI
        S.R13 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00036238 BNE
        if S.R14 ~= S.R13 then S.pc = 0x36290 else S.pc = 0x3623c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36234] = 2

EsoDoom.AotBlocks[0x3623c] = function(S)
        -- 0x0003623c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036240 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036244 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036248 JAL
        S.R1 = 0x3624c
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3623c] = 4

EsoDoom.AotBlocks[0x3624c] = function(S)
        -- 0x0003624c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036250 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036254 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036258 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003625c JAL
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x3624c] = 5

EsoDoom.AotBlocks[0x36260] = function(S)
        -- 0x00036260 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036264 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036268 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003626c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036270 JAL
        S.R1 = 0x36274
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x36260] = 5

EsoDoom.AotBlocks[0x36274] = function(S)
        -- 0x00036274 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036278 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003627c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036280 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036284 JAL
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x36274] = 5

EsoDoom.AotBlocks[0x36288] = function(S)
        -- 0x00036288 ADDI
        S.R13 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x0003628c BEQ
        if S.R14 == S.R13 then S.pc = 0x3629c else S.pc = 0x36290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36288] = 2

EsoDoom.AotBlocks[0x36290] = function(S)
        -- 0x00036290 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036294 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036298 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36290] = 3

EsoDoom.AotBlocks[0x3629c] = function(S)
        -- 0x0003629c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000362a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000362a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000362a8 JAL
        S.R1 = 0x362ac
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x3629c] = 4

EsoDoom.AotBlocks[0x362ac] = function(S)
        -- 0x000362ac LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000362b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000362b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000362b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000362bc JAL
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x362ac] = 5

EsoDoom.AotBlocks[0x362c0] = function(S)
        -- 0x000362c0 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x000362c4 LW
        S.R15 = S.mem[(S.R13 + (52))] or 0
        -- 0x000362c8 LW
        S.R12 = S.mem[(S.R13 + (20))] or 0
        -- 0x000362cc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000362d0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x000362d4 BEQ
        if S.R12 == S.R15 then S.pc = 0x362dc else S.pc = 0x362d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x362c0] = 6

EsoDoom.AotBlocks[0x362d8] = function(S)
        -- 0x000362d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x362d8] = 1

EsoDoom.AotBlocks[0x362dc] = function(S)
        -- 0x000362dc LH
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
        -- 0x000362e0 ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000362e4 ADDI
        S.R15 = BitAnd((S.R11 + (-4)), 0xFFFFFFFF)
        -- 0x000362e8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000362ec SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000362f0 BLTU
        if S.R12 < S.R15 then S.pc = 0x363e0 else S.pc = 0x362f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x362dc] = 6

EsoDoom.AotBlocks[0x362f4] = function(S)
        -- 0x000362f4 LUI
        S.R12 = 0x6b000
        -- 0x000362f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000362fc ADDI
        S.R12 = BitAnd((S.R12 + (1116)), 0xFFFFFFFF)
        -- 0x00036300 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00036304 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036308 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003630c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00036310 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00036314 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x362f4] = 9

EsoDoom.AotBlocks[0x36318] = function(S)
        -- 0x00036318 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003631c LUI
        S.R10 = 0x6a000
        -- 0x00036320 ADDI
        S.R10 = BitAnd((S.R10 + (-1636)), 0xFFFFFFFF)
        -- 0x00036324 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036328 JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x36318] = 5

EsoDoom.AotBlocks[0x3632c] = function(S)
        -- 0x0003632c LW
        S.R15 = S.mem[(S.R10 + (64))] or 0
        -- 0x00036330 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36418 else S.pc = 0x36334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3632c] = 2

EsoDoom.AotBlocks[0x36334] = function(S)
        -- 0x00036334 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00036338 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x0003633c BEQ
        if S.R15 == S.R0 then S.pc = 0x363ec else S.pc = 0x36340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36334] = 3

EsoDoom.AotBlocks[0x36340] = function(S)
        -- 0x00036340 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036344 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036348 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36340] = 3

EsoDoom.AotBlocks[0x3634c] = function(S)
        -- 0x0003634c LW
        S.R14 = S.mem[(S.R10 + (204))] or 0
        -- 0x00036350 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00036354 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffd)
        -- 0x00036358 SW
        S.mem[(S.R10 + (204))] = S.R14
        -- 0x0003635c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x00036360 BEQ
        if S.R15 == S.R0 then S.pc = 0x363f8 else S.pc = 0x36364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3634c] = 6

EsoDoom.AotBlocks[0x36364] = function(S)
        -- 0x00036364 LW
        S.R14 = S.mem[(S.R16 + (40))] or 0
        -- 0x00036368 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0003636c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36340 else S.pc = 0x36370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36364] = 3

EsoDoom.AotBlocks[0x36370] = function(S)
        -- 0x00036370 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036374 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036378 JAL
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x36370] = 3

EsoDoom.AotBlocks[0x3637c] = function(S)
        -- 0x0003637c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00036380 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x00036384 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x00036388 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0003638c BNE
        if S.R15 ~= S.R0 then S.pc = 0x36340 else S.pc = 0x36390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3637c] = 5

EsoDoom.AotBlocks[0x36390] = function(S)
        -- 0x00036390 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00036394 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00036398 JAL
        S.pc = 0x363cc
        return
end
EsoDoom.AotBlockInsnCounts[0x36390] = 3

EsoDoom.AotBlocks[0x3639c] = function(S)
        -- 0x0003639c LW
        S.R15 = S.mem[(S.R10 + (220))] or 0
        -- 0x000363a0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000363a4 SW
        S.mem[(S.R10 + (220))] = S.R15
        -- 0x000363a8 SH
        do local a = S.R14 + (14)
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
        -- 0x000363ac JAL
        S.pc = 0x36340
        return
end
EsoDoom.AotBlockInsnCounts[0x3639c] = 5

EsoDoom.AotBlocks[0x363b0] = function(S)
        -- 0x000363b0 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000363b4 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x000363b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000363bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000363c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36340 else S.pc = 0x363c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x363b0] = 5

EsoDoom.AotBlocks[0x363c4] = function(S)
        -- 0x000363c4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000363c8 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000363cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000363d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000363d4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000363d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000363dc JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x363c4] = 7

EsoDoom.AotBlocks[0x363cc] = function(S)
        -- 0x000363cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000363d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000363d4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000363d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000363dc JAL
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x363cc] = 5

EsoDoom.AotBlocks[0x363e0] = function(S)
        -- 0x000363e0 LUI
        S.R10 = 0x6a000
        -- 0x000363e4 ADDI
        S.R10 = BitAnd((S.R10 + (-1636)), 0xFFFFFFFF)
        -- 0x000363e8 JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x363e0] = 3

EsoDoom.AotBlocks[0x363ec] = function(S)
        -- 0x000363ec LW
        S.R10 = S.mem[(S.R16 + (0))] or 0
        -- 0x000363f0 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000363f4 JAL
        S.pc = 0x363cc
        return
end
EsoDoom.AotBlockInsnCounts[0x363ec] = 3

EsoDoom.AotBlocks[0x363f8] = function(S)
        -- 0x000363f8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000363fc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036400 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00036404 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036408 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0003640c JAL
        S.R1 = 0x36410
        S.pc = 0x260b0
        return
end
EsoDoom.AotBlockInsnCounts[0x363f8] = 6

EsoDoom.AotBlocks[0x36410] = function(S)
        -- 0x00036410 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036414 JAL
        S.pc = 0x36364
        return
end
EsoDoom.AotBlockInsnCounts[0x36410] = 2

EsoDoom.AotBlocks[0x36418] = function(S)
        -- 0x00036418 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003641c JAL
        S.R1 = 0x36420
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x36418] = 2

EsoDoom.AotBlocks[0x36420] = function(S)
        -- 0x00036420 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00036424 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036428 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36334 else S.pc = 0x3642c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36420] = 3

EsoDoom.AotBlocks[0x3642c] = function(S)
        -- 0x0003642c JAL
        S.pc = 0x36340
        return
end
EsoDoom.AotBlockInsnCounts[0x3642c] = 1

EsoDoom.AotBlocks[0x36430] = function(S)
        -- 0x00036430 LW
        S.R14 = S.mem[(S.R3 + (-124))] or 0
        -- 0x00036434 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00036438 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003643c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036440 BEQ
        if S.R14 == S.R15 then S.pc = 0x36618 else S.pc = 0x36444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36430] = 5

EsoDoom.AotBlocks[0x36444] = function(S)
        -- 0x00036444 LW
        S.R29 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00036448 LUI
        S.R14 = 0x49a000
        -- 0x0003644c ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x00036450 BGEU
        if S.R14 >= S.R29 then S.pc = 0x364e0 else S.pc = 0x36454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36444] = 4

EsoDoom.AotBlocks[0x36454] = function(S)
        -- 0x00036454 LW
        S.R31 = S.mem[(S.R3 + (-44))] or 0
        -- 0x00036458 LW
        S.R30 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003645c LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036460 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x364d8 else S.pc = 0x36464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36454] = 4

EsoDoom.AotBlocks[0x3645c] = function(S)
        -- 0x0003645c LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036460 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x364d8 else S.pc = 0x36464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3645c] = 2

EsoDoom.AotBlocks[0x36464] = function(S)
        -- 0x00036464 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00036468 SLLI
        S.R10 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003646c ADD
        S.R16 = BitAnd((S.R30 + S.R10), 0xFFFFFFFF)
        -- 0x00036470 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00036474 ADD
        S.R10 = BitAnd((S.R31 + S.R10), 0xFFFFFFFF)
        -- 0x00036478 JAL
        S.pc = 0x3649c
        return
end
EsoDoom.AotBlockInsnCounts[0x36464] = 6

EsoDoom.AotBlocks[0x3647c] = function(S)
        -- 0x0003647c SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x00036480 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00036484 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036488 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0003648c ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00036490 ADD
        S.R15 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00036494 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x364d8 else S.pc = 0x36498 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3647c] = 7

EsoDoom.AotBlocks[0x36498] = function(S)
        -- 0x00036498 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0003649c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000364a0 LW
        S.R6 = S.mem[(S.R14 + (16))] or 0
        -- 0x000364a4 LW
        S.R17 = S.mem[(S.R14 + (0))] or 0
        -- 0x000364a8 DIV
        do local a = S.R15; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000364ac ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000364b0 REM
        do local a = S.R15; local b = S.R11; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R15 = r end
        -- 0x000364b4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000364b8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x3647c else S.pc = 0x364bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36498] = 9

EsoDoom.AotBlocks[0x3649c] = function(S)
        -- 0x0003649c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000364a0 LW
        S.R6 = S.mem[(S.R14 + (16))] or 0
        -- 0x000364a4 LW
        S.R17 = S.mem[(S.R14 + (0))] or 0
        -- 0x000364a8 DIV
        do local a = S.R15; local b = S.R6; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000364ac ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000364b0 REM
        do local a = S.R15; local b = S.R11; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R15 = r end
        -- 0x000364b4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000364b8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x3647c else S.pc = 0x364bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3649c] = 8

EsoDoom.AotBlocks[0x364bc] = function(S)
        -- 0x000364bc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000364c0 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x000364c4 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x000364c8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000364cc ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x000364d0 ADD
        S.R15 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000364d4 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36498 else S.pc = 0x364d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x364bc] = 7

EsoDoom.AotBlocks[0x364d8] = function(S)
        -- 0x000364d8 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x000364dc BLTU
        if S.R14 < S.R29 then S.pc = 0x3645c else S.pc = 0x364e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x364d8] = 2

EsoDoom.AotBlocks[0x364e0] = function(S)
        -- 0x000364e0 LH
        do local a = S.R3 + (-132); local m = a % 4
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
        -- 0x000364e4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36518 else S.pc = 0x364e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x364e0] = 2

EsoDoom.AotBlocks[0x364e8] = function(S)
        -- 0x000364e8 LUI
        S.R15 = 0x49a000
        -- 0x000364ec LW
        S.R16 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000364f0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000364f4 ADDI
        S.R15 = BitAnd((S.R15 + (-88)), 0xFFFFFFFF)
        -- 0x000364f8 ADD
        S.R12 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000364fc ADDI
        S.R11 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00036500 LUI
        S.R10 = 0x10000
        -- 0x00036504 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036508 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003650c LH
        do local a = S.R14 + (18); local m = a % 4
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
        -- 0x00036510 BEQ
        if S.R13 == S.R11 then S.pc = 0x365bc else S.pc = 0x36514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x364e8] = 11

EsoDoom.AotBlocks[0x36504] = function(S)
        -- 0x00036504 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036508 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003650c LH
        do local a = S.R14 + (18); local m = a % 4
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
        -- 0x00036510 BEQ
        if S.R13 == S.R11 then S.pc = 0x365bc else S.pc = 0x36514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36504] = 4

EsoDoom.AotBlocks[0x36514] = function(S)
        -- 0x00036514 BNE
        if S.R12 ~= S.R15 then S.pc = 0x36504 else S.pc = 0x36518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36514] = 1

EsoDoom.AotBlocks[0x36518] = function(S)
        -- 0x00036518 LUI
        S.R15 = 0x49a000
        -- 0x0003651c ADDI
        S.R15 = BitAnd((S.R15 + (808)), 0xFFFFFFFF)
        -- 0x00036520 ADDI
        S.R12 = BitAnd((S.R15 + (320)), 0xFFFFFFFF)
        -- 0x00036524 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036528 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003652c JAL
        S.pc = 0x36578
        return
end
EsoDoom.AotBlockInsnCounts[0x36518] = 6

EsoDoom.AotBlocks[0x36530] = function(S)
        -- 0x00036530 BEQ
        if S.R14 == S.R10 then S.pc = 0x365f0 else S.pc = 0x36534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36530] = 1

EsoDoom.AotBlocks[0x36534] = function(S)
        -- 0x00036534 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3655c else S.pc = 0x36538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36534] = 1

EsoDoom.AotBlocks[0x36538] = function(S)
        -- 0x00036538 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003653c LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00036540 LW
        S.R6 = S.mem[(S.R15 + (8))] or 0
        -- 0x00036544 LH
        do local a = S.R14 + (22); local m = a % 4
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
        -- 0x00036548 SLLI
        S.R14 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x0003654c ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00036550 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036554 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00036558 SH
        do local a = S.R14 + (8)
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
        -- 0x0003655c SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00036560 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036564 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00036568 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x0003656c SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00036570 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036574 BEQ
        if S.R12 == S.R15 then S.pc = 0x365e4 else S.pc = 0x36578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36538] = 16

EsoDoom.AotBlocks[0x3655c] = function(S)
        -- 0x0003655c SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00036560 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036564 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00036568 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x0003656c SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00036570 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036574 BEQ
        if S.R12 == S.R15 then S.pc = 0x365e4 else S.pc = 0x36578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3655c] = 7

EsoDoom.AotBlocks[0x36570] = function(S)
        -- 0x00036570 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036574 BEQ
        if S.R12 == S.R15 then S.pc = 0x365e4 else S.pc = 0x36578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36570] = 2

EsoDoom.AotBlocks[0x36578] = function(S)
        -- 0x00036578 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003657c ADDI
        S.R13 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00036580 BEQ
        if S.R14 == S.R0 then S.pc = 0x36570 else S.pc = 0x36584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36578] = 3

EsoDoom.AotBlocks[0x36584] = function(S)
        -- 0x00036584 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x00036588 BNE
        if S.R13 ~= S.R0 then S.pc = 0x36570 else S.pc = 0x3658c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36584] = 2

EsoDoom.AotBlocks[0x3658c] = function(S)
        -- 0x0003658c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00036590 BNE
        if S.R14 ~= S.R11 then S.pc = 0x36530 else S.pc = 0x36594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3658c] = 2

EsoDoom.AotBlocks[0x36594] = function(S)
        -- 0x00036594 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036598 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003659c LW
        S.R6 = S.mem[(S.R15 + (8))] or 0
        -- 0x000365a0 LH
        do local a = S.R14 + (22); local m = a % 4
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
        -- 0x000365a4 SLLI
        S.R14 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x000365a8 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000365ac SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000365b0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000365b4 SH
        do local a = S.R14 + (12)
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
        -- 0x000365b8 JAL
        S.pc = 0x3655c
        return
end
EsoDoom.AotBlockInsnCounts[0x36594] = 10

EsoDoom.AotBlocks[0x365bc] = function(S)
        -- 0x000365bc LH
        do local a = S.R14 + (22); local m = a % 4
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
        -- 0x000365c0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000365c4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000365c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000365cc ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x000365d0 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x000365d4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000365d8 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x000365dc BNE
        if S.R12 ~= S.R15 then S.pc = 0x36504 else S.pc = 0x365e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x365bc] = 9

EsoDoom.AotBlocks[0x365e0] = function(S)
        -- 0x000365e0 JAL
        S.pc = 0x36518
        return
end
EsoDoom.AotBlockInsnCounts[0x365e0] = 1

EsoDoom.AotBlocks[0x365e4] = function(S)
        -- 0x000365e4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000365e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000365ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x365e4] = 3

EsoDoom.AotBlocks[0x365f0] = function(S)
        -- 0x000365f0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000365f4 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000365f8 LW
        S.R6 = S.mem[(S.R15 + (8))] or 0
        -- 0x000365fc LH
        do local a = S.R14 + (22); local m = a % 4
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
        -- 0x00036600 SLLI
        S.R14 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00036604 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00036608 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003660c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00036610 SH
        do local a = S.R14 + (10)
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
        -- 0x00036614 JAL
        S.pc = 0x3655c
        return
end
EsoDoom.AotBlockInsnCounts[0x365f0] = 10

EsoDoom.AotBlocks[0x36618] = function(S)
        -- 0x00036618 LW
        S.R15 = S.mem[(S.R3 + (-128))] or 0
        -- 0x0003661c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00036620 SW
        S.mem[(S.R3 + (-128))] = S.R15
        -- 0x00036624 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36444 else S.pc = 0x36628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36618] = 4

EsoDoom.AotBlocks[0x36628] = function(S)
        -- 0x00036628 JAL
        S.R1 = 0x3662c
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x36628] = 1

EsoDoom.AotBlocks[0x3662c] = function(S)
        -- 0x0003662c JAL
        S.pc = 0x36444
        return
end
EsoDoom.AotBlockInsnCounts[0x3662c] = 1

EsoDoom.AotBlocks[0x36630] = function(S)
        -- 0x00036630 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00036634 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00036638 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003663c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00036640 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00036644 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00036648 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0003664c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00036650 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00036654 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00036658 LUI
        S.R18 = 0x24000
        -- 0x0003665c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00036660 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00036664 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00036668 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0003666c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00036670 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00036674 ADDI
        S.R9 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00036678 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003667c ADDI
        S.R18 = BitAnd((S.R18 + (-300)), 0xFFFFFFFF)
        -- 0x00036680 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036684 ADDI
        S.R23 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00036688 ADDI
        S.R19 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0003668c BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x366d4 else S.pc = 0x36690 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36630] = 24

EsoDoom.AotBlocks[0x36690] = function(S)
        -- 0x00036690 MUL
        do local a = S.R15; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00036694 LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00036698 LH
        do local a = S.R25 + (20); local m = a % 4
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
        -- 0x0003669c ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000366a0 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000366a4 JAL
        S.pc = 0x366b4
        return
end
EsoDoom.AotBlockInsnCounts[0x36690] = 6

EsoDoom.AotBlocks[0x366a8] = function(S)
        -- 0x000366a8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000366ac ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000366b0 BEQ
        if S.R9 == S.R14 then S.pc = 0x366d4 else S.pc = 0x366b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x366a8] = 3

EsoDoom.AotBlocks[0x366b4] = function(S)
        -- 0x000366b4 LH
        do local a = S.R8 + (16); local m = a % 4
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
        -- 0x000366b8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x366a8 else S.pc = 0x366bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x366b4] = 2

EsoDoom.AotBlocks[0x366bc] = function(S)
        -- 0x000366bc LW
        S.R15 = S.mem[(S.R8 + (76))] or 0
        -- 0x000366c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x36710 else S.pc = 0x366c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x366bc] = 2

EsoDoom.AotBlocks[0x366c4] = function(S)
        -- 0x000366c4 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000366c8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000366cc ADDI
        S.R9 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000366d0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36690 else S.pc = 0x366d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x366c4] = 4

EsoDoom.AotBlocks[0x366c8] = function(S)
        -- 0x000366c8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000366cc ADDI
        S.R9 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000366d0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36690 else S.pc = 0x366d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x366c8] = 3

EsoDoom.AotBlocks[0x366d4] = function(S)
        -- 0x000366d4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000366d8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000366dc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000366e0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000366e4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000366e8 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000366ec LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000366f0 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000366f4 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000366f8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000366fc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00036700 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00036704 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036708 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003670c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x366d4] = 15

EsoDoom.AotBlocks[0x36710] = function(S)
        -- 0x00036710 LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x00036714 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036718 LHU
        do local a = S.R14 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0003671c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00036720 BEQ
        if S.R15 == S.R0 then S.pc = 0x367e8 else S.pc = 0x36724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36710] = 5

EsoDoom.AotBlocks[0x36724] = function(S)
        -- 0x00036724 LW
        S.R21 = S.mem[(S.R14 + (48))] or 0
        -- 0x00036728 BEQ
        if S.R21 == S.R8 then S.pc = 0x3680c else S.pc = 0x3672c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36724] = 2

EsoDoom.AotBlocks[0x3672c] = function(S)
        -- 0x0003672c BEQ
        if S.R21 == S.R0 then S.pc = 0x367e8 else S.pc = 0x36730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3672c] = 1

EsoDoom.AotBlocks[0x36730] = function(S)
        -- 0x00036730 LW
        S.R13 = S.mem[(S.R21 + (80))] or 0
        -- 0x00036734 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x367dc else S.pc = 0x36738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36730] = 2

EsoDoom.AotBlocks[0x36738] = function(S)
        -- 0x00036738 LW
        S.R14 = S.mem[(S.R21 + (84))] or 0
        -- 0x0003673c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036740 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036744 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00036748 BEQ
        if S.R15 == S.R8 then S.pc = 0x36814 else S.pc = 0x3674c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36738] = 5

EsoDoom.AotBlocks[0x36740] = function(S)
        -- 0x00036740 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036744 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00036748 BEQ
        if S.R15 == S.R8 then S.pc = 0x36814 else S.pc = 0x3674c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36740] = 3

EsoDoom.AotBlocks[0x3674c] = function(S)
        -- 0x0003674c BEQ
        if S.R15 == S.R0 then S.pc = 0x36828 else S.pc = 0x36750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3674c] = 1

EsoDoom.AotBlocks[0x36750] = function(S)
        -- 0x00036750 LW
        S.R26 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036754 LH
        do local a = S.R15 + (8); local m = a % 4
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
        -- 0x00036758 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003675c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00036760 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00036764 JAL
        S.R1 = 0x36768
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x36750] = 6

EsoDoom.AotBlocks[0x36758] = function(S)
        -- 0x00036758 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003675c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00036760 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00036764 JAL
        S.R1 = 0x36768
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x36758] = 4

EsoDoom.AotBlocks[0x36768] = function(S)
        -- 0x00036768 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003676c JAL
        S.R1 = 0x36770
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x36768] = 2

EsoDoom.AotBlocks[0x36770] = function(S)
        -- 0x00036770 SW
        S.mem[(S.R21 + (76))] = S.R20
        -- 0x00036774 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036778 SW
        S.mem[(S.R20 + (20))] = S.R21
        -- 0x0003677c LUI
        S.R21 = 0x8000
        -- 0x00036780 SW
        S.mem[(S.R20 + (24))] = S.R15
        -- 0x00036784 SH
        do local a = S.R20 + (32)
          local v = S.R27; local m = a % 4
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
        -- 0x00036788 SW
        S.mem[(S.R20 + (8))] = S.R18
        -- 0x0003678c SW
        S.mem[(S.R20 + (12))] = S.R19
        -- 0x00036790 SW
        S.mem[(S.R20 + (16))] = S.R0
        -- 0x00036794 SW
        S.mem[(S.R20 + (28))] = S.R0
        -- 0x00036798 SW
        S.mem[(S.R20 + (36))] = S.R26
        -- 0x0003679c SW
        S.mem[(S.R20 + (40))] = S.R21
        -- 0x000367a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000367a4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000367a8 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000367ac JAL
        S.R1 = 0x367b0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x36770] = 16

EsoDoom.AotBlocks[0x36784] = function(S)
        -- 0x00036784 SH
        do local a = S.R20 + (32)
          local v = S.R27; local m = a % 4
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
        -- 0x00036788 SW
        S.mem[(S.R20 + (8))] = S.R18
        -- 0x0003678c SW
        S.mem[(S.R20 + (12))] = S.R19
        -- 0x00036790 SW
        S.mem[(S.R20 + (16))] = S.R0
        -- 0x00036794 SW
        S.mem[(S.R20 + (28))] = S.R0
        -- 0x00036798 SW
        S.mem[(S.R20 + (36))] = S.R26
        -- 0x0003679c SW
        S.mem[(S.R20 + (40))] = S.R21
        -- 0x000367a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000367a4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000367a8 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000367ac JAL
        S.R1 = 0x367b0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x36784] = 11

EsoDoom.AotBlocks[0x36798] = function(S)
        -- 0x00036798 SW
        S.mem[(S.R20 + (36))] = S.R26
        -- 0x0003679c SW
        S.mem[(S.R20 + (40))] = S.R21
        -- 0x000367a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000367a4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000367a8 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000367ac JAL
        S.R1 = 0x367b0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x36798] = 6

EsoDoom.AotBlocks[0x367b0] = function(S)
        -- 0x000367b0 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000367b4 JAL
        S.R1 = 0x367b8
        S.pc = 0x39014
        return
end
EsoDoom.AotBlockInsnCounts[0x367b0] = 2

EsoDoom.AotBlocks[0x367b8] = function(S)
        -- 0x000367b8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000367bc SW
        S.mem[(S.R8 + (76))] = S.R20
        -- 0x000367c0 SW
        S.mem[(S.R20 + (8))] = S.R18
        -- 0x000367c4 SW
        S.mem[(S.R20 + (12))] = S.R0
        -- 0x000367c8 SW
        S.mem[(S.R20 + (16))] = S.R0
        -- 0x000367cc SW
        S.mem[(S.R20 + (20))] = S.R8
        -- 0x000367d0 SW
        S.mem[(S.R20 + (40))] = S.R21
        -- 0x000367d4 SW
        S.mem[(S.R20 + (36))] = S.R26
        -- 0x000367d8 SW
        S.mem[(S.R20 + (24))] = S.R15
        -- 0x000367dc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000367e0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000367e4 JAL
        S.pc = 0x366c8
        return
end
EsoDoom.AotBlockInsnCounts[0x367b8] = 12

EsoDoom.AotBlocks[0x367dc] = function(S)
        -- 0x000367dc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000367e0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000367e4 JAL
        S.pc = 0x366c8
        return
end
EsoDoom.AotBlockInsnCounts[0x367dc] = 3

EsoDoom.AotBlocks[0x367e0] = function(S)
        -- 0x000367e0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000367e4 JAL
        S.pc = 0x366c8
        return
end
EsoDoom.AotBlockInsnCounts[0x367e0] = 2

EsoDoom.AotBlocks[0x367e8] = function(S)
        -- 0x000367e8 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000367ec LUI
        S.R10 = 0x6a000
        -- 0x000367f0 ADDI
        S.R10 = BitAnd((S.R10 + (-1592)), 0xFFFFFFFF)
        -- 0x000367f4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000367f8 ADDI
        S.R12 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x000367fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036800 JAL
        S.R1 = 0x36804
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x367e8] = 7

EsoDoom.AotBlocks[0x36800] = function(S)
        -- 0x00036800 JAL
        S.R1 = 0x36804
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x36800] = 1

EsoDoom.AotBlocks[0x36804] = function(S)
        -- 0x00036804 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036808 JAL
        S.pc = 0x366d4
        return
end
EsoDoom.AotBlockInsnCounts[0x36804] = 2

EsoDoom.AotBlocks[0x3680c] = function(S)
        -- 0x0003680c LW
        S.R21 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036810 JAL
        S.pc = 0x3672c
        return
end
EsoDoom.AotBlockInsnCounts[0x3680c] = 2

EsoDoom.AotBlocks[0x36814] = function(S)
        -- 0x00036814 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00036818 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003681c BNE
        if S.R12 ~= S.R13 then S.pc = 0x36740 else S.pc = 0x36820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36814] = 3

EsoDoom.AotBlocks[0x36820] = function(S)
        -- 0x00036820 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036824 JAL
        S.pc = 0x367e0
        return
end
EsoDoom.AotBlockInsnCounts[0x36820] = 2

EsoDoom.AotBlocks[0x36828] = function(S)
        -- 0x00036828 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0003682c LUI
        S.R10 = 0x6a000
        -- 0x00036830 ADDI
        S.R10 = BitAnd((S.R10 + (-1500)), 0xFFFFFFFF)
        -- 0x00036834 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00036838 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x0003683c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036840 JAL
        S.R1 = 0x36844
        S.pc = 0x52fd4
        return
end
EsoDoom.AotBlockInsnCounts[0x36828] = 7

EsoDoom.AotBlocks[0x36844] = function(S)
        -- 0x00036844 LW
        S.R13 = S.mem[(S.R3 + (-1388))] or 0
        -- 0x00036848 BNE
        if S.R13 ~= S.R0 then S.pc = 0x36858 else S.pc = 0x3684c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36844] = 2

EsoDoom.AotBlocks[0x3684c] = function(S)
        -- 0x0003684c LH
        do local a = S.R3 + (-140); local m = a % 4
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
        -- 0x00036850 LW
        S.R26 = S.mem[(S.R3 + (-136))] or 0
        -- 0x00036854 JAL
        S.pc = 0x36758
        return
end
EsoDoom.AotBlockInsnCounts[0x3684c] = 3

EsoDoom.AotBlocks[0x36850] = function(S)
        -- 0x00036850 LW
        S.R26 = S.mem[(S.R3 + (-136))] or 0
        -- 0x00036854 JAL
        S.pc = 0x36758
        return
end
EsoDoom.AotBlockInsnCounts[0x36850] = 2

EsoDoom.AotBlocks[0x36858] = function(S)
        -- 0x00036858 LUI
        S.R10 = 0x6a000
        -- 0x0003685c SW
        S.mem[(S.R3 + (-1388))] = S.R0
        -- 0x00036860 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00036864 ADDI
        S.R10 = BitAnd((S.R10 + (-1380)), 0xFFFFFFFF)
        -- 0x00036868 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003686c SW
        S.mem[(S.R3 + (-136))] = S.R0
        -- 0x00036870 SW
        S.mem[(S.R3 + (-140))] = S.R15
        -- 0x00036874 JAL
        S.R1 = 0x36878
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x36858] = 8

EsoDoom.AotBlocks[0x36878] = function(S)
        -- 0x00036878 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36884 else S.pc = 0x3687c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36878] = 1

EsoDoom.AotBlocks[0x3687c] = function(S)
        -- 0x0003687c LH
        do local a = S.R3 + (-140); local m = a % 4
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
        -- 0x00036880 JAL
        S.pc = 0x36850
        return
end
EsoDoom.AotBlockInsnCounts[0x3687c] = 2

EsoDoom.AotBlocks[0x36884] = function(S)
        -- 0x00036884 LW
        S.R13 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00036888 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0003688c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00036890 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00036894 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00036898 ADDI
        S.R11 = BitAnd((S.R3 + (-136)), 0xFFFFFFFF)
        -- 0x0003689c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000368a0 JAL
        S.R1 = 0x368a4
        S.pc = 0x1f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x36884] = 8

EsoDoom.AotBlocks[0x368a4] = function(S)
        -- 0x000368a4 LW
        S.R13 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000368a8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000368ac ADDI
        S.R11 = BitAnd((S.R3 + (-140)), 0xFFFFFFFF)
        -- 0x000368b0 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000368b4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000368b8 JAL
        S.R1 = 0x368bc
        S.pc = 0x1f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x368a4] = 6

EsoDoom.AotBlocks[0x368bc] = function(S)
        -- 0x000368bc LW
        S.R15 = S.mem[(S.R3 + (-140))] or 0
        -- 0x000368c0 LW
        S.R12 = S.mem[(S.R3 + (8))] or 0
        -- 0x000368c4 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x368d4 else S.pc = 0x368c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x368bc] = 3

EsoDoom.AotBlocks[0x368c8] = function(S)
        -- 0x000368c8 SLLI
        S.R27 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000368cc SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x000368d0 JAL
        S.pc = 0x36850
        return
end
EsoDoom.AotBlockInsnCounts[0x368c8] = 3

EsoDoom.AotBlocks[0x368d4] = function(S)
        -- 0x000368d4 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000368d8 LUI
        S.R11 = 0x6a000
        -- 0x000368dc ADDI
        S.R11 = BitAnd((S.R11 + (-1372)), 0xFFFFFFFF)
        -- 0x000368e0 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000368e4 ADDI
        S.R13 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x000368e8 JAL
        S.R1 = 0x368ec
        S.pc = 0x524ac
        return
end
EsoDoom.AotBlockInsnCounts[0x368d4] = 6

EsoDoom.AotBlocks[0x368ec] = function(S)
        -- 0x000368ec ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x000368f0 SW
        S.mem[(S.R3 + (-140))] = S.R15
        -- 0x000368f4 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000368f8 JAL
        S.pc = 0x36850
        return
end
EsoDoom.AotBlockInsnCounts[0x368ec] = 4

EsoDoom.AotBlocks[0x368fc] = function(S)
        -- 0x000368fc LW
        S.R15 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00036900 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00036904 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00036908 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003690c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00036910 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00036914 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00036918 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003691c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00036920 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3692c else S.pc = 0x36924 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x368fc] = 10

EsoDoom.AotBlocks[0x36924] = function(S)
        -- 0x00036924 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00036928 BNE
        if S.R14 ~= S.R0 then S.pc = 0x36bec else S.pc = 0x3692c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36924] = 2

EsoDoom.AotBlocks[0x3692c] = function(S)
        -- 0x0003692c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036930 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036934 SW
        S.mem[(S.R3 + (-124))] = S.R13
        -- 0x00036938 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3698c else S.pc = 0x3693c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3692c] = 4

EsoDoom.AotBlocks[0x36930] = function(S)
        -- 0x00036930 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036934 SW
        S.mem[(S.R3 + (-124))] = S.R13
        -- 0x00036938 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3698c else S.pc = 0x3693c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36930] = 3

EsoDoom.AotBlocks[0x3693c] = function(S)
        -- 0x0003693c LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00036940 LUI
        S.R18 = 0x6b000
        -- 0x00036944 ADDI
        S.R18 = BitAnd((S.R18 + (1168)), 0xFFFFFFFF)
        -- 0x00036948 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003694c ADDI
        S.R20 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00036950 LH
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
        -- 0x00036954 BEQ
        if S.R15 == S.R0 then S.pc = 0x36980 else S.pc = 0x36958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3693c] = 7

EsoDoom.AotBlocks[0x36950] = function(S)
        -- 0x00036950 LH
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
        -- 0x00036954 BEQ
        if S.R15 == S.R0 then S.pc = 0x36980 else S.pc = 0x36958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36950] = 2

EsoDoom.AotBlocks[0x36958] = function(S)
        -- 0x00036958 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003695c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00036960 BLTU
        if S.R20 < S.R13 then S.pc = 0x36980 else S.pc = 0x36964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36958] = 3

EsoDoom.AotBlocks[0x36964] = function(S)
        -- 0x00036964 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00036968 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0003696c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036970 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36964] = 4

EsoDoom.AotBlocks[0x36974] = function(S)
        -- 0x00036974 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036978 JAL
        S.R1 = 0x3697c
        S.pc = 0x26b00
        return
end
EsoDoom.AotBlockInsnCounts[0x36974] = 2

EsoDoom.AotBlocks[0x3697c] = function(S)
        -- 0x0003697c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036980 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036984 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036988 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x3698c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3697c] = 4

EsoDoom.AotBlocks[0x36980] = function(S)
        -- 0x00036980 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036984 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036988 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x3698c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36980] = 3

EsoDoom.AotBlocks[0x3698c] = function(S)
        -- 0x0003698c LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00036990 SH
        do local a = S.R3 + (-132)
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
        -- 0x00036994 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36a10 else S.pc = 0x36998 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3698c] = 3

EsoDoom.AotBlocks[0x36998] = function(S)
        -- 0x00036998 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0003699c LUI
        S.R20 = 0x49a000
        -- 0x000369a0 LUI
        S.R15 = 0x6a000
        -- 0x000369a4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000369a8 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000369ac LW
        S.R11 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000369b0 ADDI
        S.R20 = BitAnd((S.R20 + (-88)), 0xFFFFFFFF)
        -- 0x000369b4 ADDI
        S.R24 = BitAnd((S.R15 + (-1220)), 0xFFFFFFFF)
        -- 0x000369b8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000369bc ADDI
        S.R18 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x000369c0 ADDI
        S.R21 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000369c4 JAL
        S.pc = 0x369d0
        return
end
EsoDoom.AotBlockInsnCounts[0x36998] = 12

EsoDoom.AotBlocks[0x369c8] = function(S)
        -- 0x000369c8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000369cc BGE
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36a04 else S.pc = 0x369d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x369c8] = 2

EsoDoom.AotBlocks[0x369d0] = function(S)
        -- 0x000369d0 SLLI
        S.R9 = BitAnd((S.R8 * 64), 0xFFFFFFFF)
        -- 0x000369d4 ADD
        S.R15 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000369d8 LH
        do local a = S.R15 + (18); local m = a % 4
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
        -- 0x000369dc BNE
        if S.R14 ~= S.R18 then S.pc = 0x369c8 else S.pc = 0x369e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x369d0] = 4

EsoDoom.AotBlocks[0x369e0] = function(S)
        -- 0x000369e0 LH
        do local a = S.R3 + (-132); local m = a % 4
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
        -- 0x000369e4 BLT
        do local a = S.R21; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36a84 else S.pc = 0x369e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x369e0] = 2

EsoDoom.AotBlocks[0x369e8] = function(S)
        -- 0x000369e8 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000369ec ADD
        S.R12 = BitAnd((S.R20 + S.R12), 0xFFFFFFFF)
        -- 0x000369f0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000369f4 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000369f8 SH
        do local a = S.R3 + (-132)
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
        -- 0x000369fc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00036a00 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x369d0 else S.pc = 0x36a04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x369e8] = 7

EsoDoom.AotBlocks[0x36a04] = function(S)
        -- 0x00036a04 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036a08 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036a0c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00036a10 LUI
        S.R10 = 0x499000
        -- 0x00036a14 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00036a18 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036a1c ADDI
        S.R10 = BitAnd((S.R10 + (-932)), 0xFFFFFFFF)
        -- 0x00036a20 JAL
        S.R1 = 0x36a24
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a04] = 8

EsoDoom.AotBlocks[0x36a10] = function(S)
        -- 0x00036a10 LUI
        S.R10 = 0x499000
        -- 0x00036a14 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00036a18 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036a1c ADDI
        S.R10 = BitAnd((S.R10 + (-932)), 0xFFFFFFFF)
        -- 0x00036a20 JAL
        S.R1 = 0x36a24
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a10] = 5

EsoDoom.AotBlocks[0x36a24] = function(S)
        -- 0x00036a24 LUI
        S.R10 = 0x49a000
        -- 0x00036a28 ADDI
        S.R10 = BitAnd((S.R10 + (-452)), 0xFFFFFFFF)
        -- 0x00036a2c ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00036a30 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036a34 JAL
        S.R1 = 0x36a38
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a24] = 5

EsoDoom.AotBlocks[0x36a38] = function(S)
        -- 0x00036a38 LUI
        S.R15 = 0x49a000
        -- 0x00036a3c ADDI
        S.R15 = BitAnd((S.R15 + (808)), 0xFFFFFFFF)
        -- 0x00036a40 ADDI
        S.R14 = BitAnd((S.R15 + (320)), 0xFFFFFFFF)
        -- 0x00036a44 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00036a48 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036a4c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00036a50 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00036a54 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00036a58 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036a5c BNE
        if S.R14 ~= S.R15 then S.pc = 0x36a44 else S.pc = 0x36a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a38] = 10

EsoDoom.AotBlocks[0x36a44] = function(S)
        -- 0x00036a44 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00036a48 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036a4c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00036a50 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00036a54 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00036a58 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036a5c BNE
        if S.R14 ~= S.R15 then S.pc = 0x36a44 else S.pc = 0x36a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a44] = 7

EsoDoom.AotBlocks[0x36a60] = function(S)
        -- 0x00036a60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00036a64 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00036a68 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00036a6c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00036a70 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036a74 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036a78 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00036a7c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00036a80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a60] = 9

EsoDoom.AotBlocks[0x36a84] = function(S)
        -- 0x00036a84 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00036a88 JAL
        S.R1 = 0x36a8c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x36a84] = 2

EsoDoom.AotBlocks[0x36a8c] = function(S)
        -- 0x00036a8c LW
        S.R11 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00036a90 LH
        do local a = S.R3 + (-132); local m = a % 4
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
        -- 0x00036a94 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00036a98 ADD
        S.R15 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00036a9c JAL
        S.pc = 0x369e8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a8c] = 5

EsoDoom.AotBlocks[0x36aa0] = function(S)
        -- 0x00036aa0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036aa4 JAL
        S.R1 = 0x36aa8
        S.pc = 0x26668
        return
end
EsoDoom.AotBlockInsnCounts[0x36aa0] = 2

EsoDoom.AotBlocks[0x36aa8] = function(S)
        -- 0x00036aa8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036aac ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036ab0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036ab4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36ab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36aa8] = 4

EsoDoom.AotBlocks[0x36ab8] = function(S)
        -- 0x00036ab8 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36ab8] = 1

EsoDoom.AotBlocks[0x36abc] = function(S)
        -- 0x00036abc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00036ac0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036ac4 JAL
        S.R1 = 0x36ac8
        S.pc = 0x202a0
        return
end
EsoDoom.AotBlockInsnCounts[0x36abc] = 3

EsoDoom.AotBlocks[0x36ac8] = function(S)
        -- 0x00036ac8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036acc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036ad0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036ad4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36ad8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ac8] = 4

EsoDoom.AotBlocks[0x36ad8] = function(S)
        -- 0x00036ad8 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36ad8] = 1

EsoDoom.AotBlocks[0x36adc] = function(S)
        -- 0x00036adc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036ae0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036ae4 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00036ae8 JAL
        S.R1 = 0x36aec
        S.pc = 0x26768
        return
end
EsoDoom.AotBlockInsnCounts[0x36adc] = 4

EsoDoom.AotBlocks[0x36aec] = function(S)
        -- 0x00036aec LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036af0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036af4 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036af8 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36aec] = 4

EsoDoom.AotBlocks[0x36afc] = function(S)
        -- 0x00036afc JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36afc] = 1

EsoDoom.AotBlocks[0x36b00] = function(S)
        -- 0x00036b00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036b04 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036b08 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00036b0c JAL
        S.R1 = 0x36b10
        S.pc = 0x26768
        return
end
EsoDoom.AotBlockInsnCounts[0x36b00] = 4

EsoDoom.AotBlocks[0x36b10] = function(S)
        -- 0x00036b10 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036b14 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036b18 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036b1c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36b20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b10] = 4

EsoDoom.AotBlocks[0x36b20] = function(S)
        -- 0x00036b20 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36b20] = 1

EsoDoom.AotBlocks[0x36b24] = function(S)
        -- 0x00036b24 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036b28 JAL
        S.R1 = 0x36b2c
        S.pc = 0x20234
        return
end
EsoDoom.AotBlockInsnCounts[0x36b24] = 2

EsoDoom.AotBlocks[0x36b2c] = function(S)
        -- 0x00036b2c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036b30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036b34 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036b38 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36b3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b2c] = 4

EsoDoom.AotBlocks[0x36b3c] = function(S)
        -- 0x00036b3c JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36b3c] = 1

EsoDoom.AotBlocks[0x36b40] = function(S)
        -- 0x00036b40 LW
        S.R15 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00036b44 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036b48 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036b4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00036b50 SW
        S.mem[(S.R3 + (-796))] = S.R15
        -- 0x00036b54 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36b58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b40] = 6

EsoDoom.AotBlocks[0x36b58] = function(S)
        -- 0x00036b58 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36b58] = 1

EsoDoom.AotBlocks[0x36b5c] = function(S)
        -- 0x00036b5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036b60 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036b64 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00036b68 JAL
        S.R1 = 0x36b6c
        S.pc = 0x26768
        return
end
EsoDoom.AotBlockInsnCounts[0x36b5c] = 4

EsoDoom.AotBlocks[0x36b6c] = function(S)
        -- 0x00036b6c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036b70 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00036b74 SH
        do local a = S.R8 + (14)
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
        -- 0x00036b78 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036b7c ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036b80 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b6c] = 6

EsoDoom.AotBlocks[0x36b84] = function(S)
        -- 0x00036b84 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36b84] = 1

EsoDoom.AotBlocks[0x36b88] = function(S)
        -- 0x00036b88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036b8c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036b90 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00036b94 JAL
        S.R1 = 0x36b98
        S.pc = 0x26768
        return
end
EsoDoom.AotBlockInsnCounts[0x36b88] = 4

EsoDoom.AotBlocks[0x36b98] = function(S)
        -- 0x00036b98 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036b9c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036ba0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036ba4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36ba8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b98] = 4

EsoDoom.AotBlocks[0x36ba8] = function(S)
        -- 0x00036ba8 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36ba8] = 1

EsoDoom.AotBlocks[0x36bac] = function(S)
        -- 0x00036bac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036bb0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036bb4 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00036bb8 JAL
        S.R1 = 0x36bbc
        S.pc = 0x26768
        return
end
EsoDoom.AotBlockInsnCounts[0x36bac] = 4

EsoDoom.AotBlocks[0x36bbc] = function(S)
        -- 0x00036bbc LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036bc0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036bc4 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036bc8 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36bbc] = 4

EsoDoom.AotBlocks[0x36bcc] = function(S)
        -- 0x00036bcc JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36bcc] = 1

EsoDoom.AotBlocks[0x36bd0] = function(S)
        -- 0x00036bd0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036bd4 JAL
        S.R1 = 0x36bd8
        S.pc = 0x266dc
        return
end
EsoDoom.AotBlockInsnCounts[0x36bd0] = 2

EsoDoom.AotBlocks[0x36bd8] = function(S)
        -- 0x00036bd8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036bdc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036be0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036be4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x36950 else S.pc = 0x36be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36bd8] = 4

EsoDoom.AotBlocks[0x36be8] = function(S)
        -- 0x00036be8 JAL
        S.pc = 0x3698c
        return
end
EsoDoom.AotBlockInsnCounts[0x36be8] = 1

EsoDoom.AotBlocks[0x36bec] = function(S)
        -- 0x00036bec LUI
        S.R14 = 0x1000
        -- 0x00036bf0 ADDI
        S.R14 = BitAnd((S.R14 + (-1996)), 0xFFFFFFFF)
        -- 0x00036bf4 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00036bf8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036bfc SW
        S.mem[(S.R3 + (-128))] = S.R15
        -- 0x00036c00 JAL
        S.pc = 0x36930
        return
end
EsoDoom.AotBlockInsnCounts[0x36bec] = 6

EsoDoom.AotBlocks[0x36c04] = function(S)
        -- 0x00036c04 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00036c08 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036c0c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00036c10 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00036c14 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00036c18 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00036c1c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00036c20 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036c24 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00036c28 BEQ
        if S.R14 == S.R19 then S.pc = 0x36ce0 else S.pc = 0x36c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c04] = 10

EsoDoom.AotBlocks[0x36c2c] = function(S)
        -- 0x00036c2c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036c30 BEQ
        if S.R15 == S.R14 then S.pc = 0x36d08 else S.pc = 0x36c34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c2c] = 2

EsoDoom.AotBlocks[0x36c34] = function(S)
        -- 0x00036c34 LUI
        S.R8 = 0x490000
        -- 0x00036c38 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036c3c LH
        do local a = S.R8 + (18); local m = a % 4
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
        -- 0x00036c40 BEQ
        if S.R15 == S.R0 then S.pc = 0x36cf4 else S.pc = 0x36c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c34] = 4

EsoDoom.AotBlocks[0x36c44] = function(S)
        -- 0x00036c44 LUI
        S.R20 = 0x49a000
        -- 0x00036c48 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00036c4c ADDI
        S.R20 = BitAnd((S.R20 + (1128)), 0xFFFFFFFF)
        -- 0x00036c50 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036c54 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36c9c else S.pc = 0x36c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c44] = 5

EsoDoom.AotBlocks[0x36c54] = function(S)
        -- 0x00036c54 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36c9c else S.pc = 0x36c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c54] = 1

EsoDoom.AotBlocks[0x36c58] = function(S)
        -- 0x00036c58 LH
        do local a = S.R8 + (38); local m = a % 4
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
        -- 0x00036c5c ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x00036c60 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36c54 else S.pc = 0x36c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c58] = 3

EsoDoom.AotBlocks[0x36c64] = function(S)
        -- 0x00036c64 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036c68 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00036c6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036c70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036c74 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00036c78 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00036c7c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00036c80 SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00036c84 SW
        S.mem[(S.R3 + (-116))] = S.R13
        -- 0x00036c88 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00036c8c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036c90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00036c94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036c98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c64] = 14

EsoDoom.AotBlocks[0x36c6c] = function(S)
        -- 0x00036c6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036c70 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036c74 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00036c78 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00036c7c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00036c80 SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00036c84 SW
        S.mem[(S.R3 + (-116))] = S.R13
        -- 0x00036c88 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00036c8c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036c90 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00036c94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036c98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c6c] = 12

EsoDoom.AotBlocks[0x36c9c] = function(S)
        -- 0x00036c9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036ca0 JAL
        S.R1 = 0x36ca4
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x36c9c] = 2

EsoDoom.AotBlocks[0x36ca4] = function(S)
        -- 0x00036ca4 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00036ca8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00036cac ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00036cb0 ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00036cb4 ADDI
        S.R9 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00036cb8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00036cbc ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x00036cc0 JAL
        S.R1 = 0x36cc4
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x36ca4] = 8

EsoDoom.AotBlocks[0x36cc4] = function(S)
        -- 0x00036cc4 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00036cc8 LH
        do local a = S.R8 + (18); local m = a % 4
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
        -- 0x00036ccc ADD
        S.R9 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00036cd0 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00036cd4 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x00036cd8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36c54 else S.pc = 0x36cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36cc4] = 6

EsoDoom.AotBlocks[0x36cdc] = function(S)
        -- 0x00036cdc JAL
        S.pc = 0x36c64
        return
end
EsoDoom.AotBlockInsnCounts[0x36cdc] = 1

EsoDoom.AotBlocks[0x36ce0] = function(S)
        -- 0x00036ce0 LUI
        S.R8 = 0x490000
        -- 0x00036ce4 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036ce8 LH
        do local a = S.R8 + (18); local m = a % 4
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
        -- 0x00036cec ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036cf0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36c44 else S.pc = 0x36cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ce0] = 5

EsoDoom.AotBlocks[0x36cf4] = function(S)
        -- 0x00036cf4 LUI
        S.R20 = 0x49a000
        -- 0x00036cf8 ADDI
        S.R20 = BitAnd((S.R20 + (1128)), 0xFFFFFFFF)
        -- 0x00036cfc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036d00 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036d04 JAL
        S.pc = 0x36c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x36cf4] = 5

EsoDoom.AotBlocks[0x36d08] = function(S)
        -- 0x00036d08 ADDI
        S.R19 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036d0c JAL
        S.pc = 0x36c34
        return
end
EsoDoom.AotBlockInsnCounts[0x36d08] = 2

EsoDoom.AotBlocks[0x36d10] = function(S)
        -- 0x00036d10 BNE
        if S.R11 ~= S.R0 then S.pc = 0x36d18 else S.pc = 0x36d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d10] = 1

EsoDoom.AotBlocks[0x36d14] = function(S)
        -- 0x00036d14 SH
        do local a = S.R10 + (18)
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
        -- 0x00036d18 LW
        S.R12 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00036d1c BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37370 else S.pc = 0x36d20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d14] = 3

EsoDoom.AotBlocks[0x36d18] = function(S)
        -- 0x00036d18 LW
        S.R12 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00036d1c BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37370 else S.pc = 0x36d20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d18] = 2

EsoDoom.AotBlocks[0x36d20] = function(S)
        -- 0x00036d20 LH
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
          S.R14 = h end
        -- 0x00036d24 LW
        S.R28 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00036d28 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036d2c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00036d30 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00036d34 LUI
        S.R29 = 0x49a000
        -- 0x00036d38 ADD
        S.R28 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x00036d3c ADDI
        S.R29 = BitAnd((S.R29 + (1128)), 0xFFFFFFFF)
        -- 0x00036d40 LH
        do local a = S.R28 + (8); local m = a % 4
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
        -- 0x00036d44 LH
        do local a = S.R28 + (12); local m = a % 4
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
        -- 0x00036d48 LH
        do local a = S.R28 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R6 = h end
        -- 0x00036d4c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036d50 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00036d54 ADDI
        S.R13 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00036d58 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036d5c JAL
        S.pc = 0x36d70
        return
end
EsoDoom.AotBlockInsnCounts[0x36d20] = 16

EsoDoom.AotBlocks[0x36d60] = function(S)
        -- 0x00036d60 BEQ
        if S.R15 == S.R17 then S.pc = 0x36d9c else S.pc = 0x36d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d60] = 1

EsoDoom.AotBlocks[0x36d64] = function(S)
        -- 0x00036d64 BEQ
        if S.R15 == S.R6 then S.pc = 0x36edc else S.pc = 0x36d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d64] = 1

EsoDoom.AotBlocks[0x36d68] = function(S)
        -- 0x00036d68 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00036d6c BEQ
        if S.R14 == S.R12 then S.pc = 0x36d94 else S.pc = 0x36d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d68] = 2

EsoDoom.AotBlocks[0x36d70] = function(S)
        -- 0x00036d70 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00036d74 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00036d78 BNE
        if S.R15 ~= S.R16 then S.pc = 0x36d60 else S.pc = 0x36d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d70] = 3

EsoDoom.AotBlocks[0x36d7c] = function(S)
        -- 0x00036d7c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00036d80 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036d84 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x00036d88 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00036d8c SH
        do local a = S.R28 + (8)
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
        -- 0x00036d90 BNE
        if S.R11 ~= S.R0 then S.pc = 0x36fc8 else S.pc = 0x36d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d7c] = 6

EsoDoom.AotBlocks[0x36d94] = function(S)
        -- 0x00036d94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036d98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d94] = 2

EsoDoom.AotBlocks[0x36d9c] = function(S)
        -- 0x00036d9c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00036da0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036da4 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x00036da8 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00036dac SH
        do local a = S.R28 + (12)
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
        -- 0x00036db0 BEQ
        if S.R11 == S.R0 then S.pc = 0x36d94 else S.pc = 0x36db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d9c] = 6

EsoDoom.AotBlocks[0x36db4] = function(S)
        -- 0x00036db4 LUI
        S.R14 = 0x49a000
        -- 0x00036db8 ADDI
        S.R14 = BitAnd((S.R14 + (808)), 0xFFFFFFFF)
        -- 0x00036dbc LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036dc0 BEQ
        if S.R13 == S.R0 then S.pc = 0x36dcc else S.pc = 0x36dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36db4] = 4

EsoDoom.AotBlocks[0x36dc4] = function(S)
        -- 0x00036dc4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036dc8 BEQ
        if S.R10 == S.R12 then S.pc = 0x36d94 else S.pc = 0x36dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dc4] = 2

EsoDoom.AotBlocks[0x36dcc] = function(S)
        -- 0x00036dcc LW
        S.R11 = S.mem[(S.R14 + (32))] or 0
        -- 0x00036dd0 BEQ
        if S.R11 == S.R0 then S.pc = 0x36ddc else S.pc = 0x36dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dcc] = 2

EsoDoom.AotBlocks[0x36dd4] = function(S)
        -- 0x00036dd4 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00036dd8 BEQ
        if S.R10 == S.R12 then S.pc = 0x36d94 else S.pc = 0x36ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dd4] = 2

EsoDoom.AotBlocks[0x36ddc] = function(S)
        -- 0x00036ddc LW
        S.R12 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036de0 BEQ
        if S.R12 == S.R0 then S.pc = 0x36dec else S.pc = 0x36de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ddc] = 2

EsoDoom.AotBlocks[0x36de4] = function(S)
        -- 0x00036de4 LW
        S.R16 = S.mem[(S.R14 + (40))] or 0
        -- 0x00036de8 BEQ
        if S.R10 == S.R16 then S.pc = 0x36d94 else S.pc = 0x36dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x36de4] = 2

EsoDoom.AotBlocks[0x36dec] = function(S)
        -- 0x00036dec LW
        S.R16 = S.mem[(S.R14 + (72))] or 0
        -- 0x00036df0 BEQ
        if S.R16 == S.R0 then S.pc = 0x36dfc else S.pc = 0x36df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dec] = 2

EsoDoom.AotBlocks[0x36df4] = function(S)
        -- 0x00036df4 LW
        S.R17 = S.mem[(S.R14 + (60))] or 0
        -- 0x00036df8 BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x36dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36df4] = 2

EsoDoom.AotBlocks[0x36dfc] = function(S)
        -- 0x00036dfc LW
        S.R29 = S.mem[(S.R14 + (92))] or 0
        -- 0x00036e00 BEQ
        if S.R29 == S.R0 then S.pc = 0x36e0c else S.pc = 0x36e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dfc] = 2

EsoDoom.AotBlocks[0x36e04] = function(S)
        -- 0x00036e04 LW
        S.R17 = S.mem[(S.R14 + (80))] or 0
        -- 0x00036e08 BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x36e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e04] = 2

EsoDoom.AotBlocks[0x36e0c] = function(S)
        -- 0x00036e0c LW
        S.R28 = S.mem[(S.R14 + (112))] or 0
        -- 0x00036e10 BEQ
        if S.R28 == S.R0 then S.pc = 0x36e1c else S.pc = 0x36e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e0c] = 2

EsoDoom.AotBlocks[0x36e14] = function(S)
        -- 0x00036e14 LW
        S.R17 = S.mem[(S.R14 + (100))] or 0
        -- 0x00036e18 BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x36e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e14] = 2

EsoDoom.AotBlocks[0x36e1c] = function(S)
        -- 0x00036e1c LW
        S.R6 = S.mem[(S.R14 + (132))] or 0
        -- 0x00036e20 BEQ
        if S.R6 == S.R0 then S.pc = 0x36e2c else S.pc = 0x36e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e1c] = 2

EsoDoom.AotBlocks[0x36e24] = function(S)
        -- 0x00036e24 LW
        S.R17 = S.mem[(S.R14 + (120))] or 0
        -- 0x00036e28 BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x36e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e24] = 2

EsoDoom.AotBlocks[0x36e2c] = function(S)
        -- 0x00036e2c LW
        S.R17 = S.mem[(S.R14 + (152))] or 0
        -- 0x00036e30 BEQ
        if S.R17 == S.R0 then S.pc = 0x36e3c else S.pc = 0x36e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e2c] = 2

EsoDoom.AotBlocks[0x36e34] = function(S)
        -- 0x00036e34 LW
        S.R30 = S.mem[(S.R14 + (140))] or 0
        -- 0x00036e38 BEQ
        if S.R10 == S.R30 then S.pc = 0x36d94 else S.pc = 0x36e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e34] = 2

EsoDoom.AotBlocks[0x36e3c] = function(S)
        -- 0x00036e3c LW
        S.R30 = S.mem[(S.R14 + (172))] or 0
        -- 0x00036e40 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00036e44 ADDI
        S.R9 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00036e48 BEQ
        if S.R30 == S.R0 then S.pc = 0x36e54 else S.pc = 0x36e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e3c] = 4

EsoDoom.AotBlocks[0x36e4c] = function(S)
        -- 0x00036e4c LW
        S.R30 = S.mem[(S.R14 + (160))] or 0
        -- 0x00036e50 BEQ
        if S.R10 == S.R30 then S.pc = 0x37368 else S.pc = 0x36e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e4c] = 2

EsoDoom.AotBlocks[0x36e54] = function(S)
        -- 0x00036e54 LW
        S.R7 = S.mem[(S.R14 + (192))] or 0
        -- 0x00036e58 BEQ
        if S.R7 == S.R0 then S.pc = 0x36e64 else S.pc = 0x36e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e54] = 2

EsoDoom.AotBlocks[0x36e5c] = function(S)
        -- 0x00036e5c LW
        S.R30 = S.mem[(S.R14 + (180))] or 0
        -- 0x00036e60 BEQ
        if S.R10 == S.R30 then S.pc = 0x37368 else S.pc = 0x36e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e5c] = 2

EsoDoom.AotBlocks[0x36e64] = function(S)
        -- 0x00036e64 LW
        S.R5 = S.mem[(S.R14 + (212))] or 0
        -- 0x00036e68 BEQ
        if S.R5 == S.R0 then S.pc = 0x36e74 else S.pc = 0x36e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e64] = 2

EsoDoom.AotBlocks[0x36e6c] = function(S)
        -- 0x00036e6c LW
        S.R30 = S.mem[(S.R14 + (200))] or 0
        -- 0x00036e70 BEQ
        if S.R10 == S.R30 then S.pc = 0x37368 else S.pc = 0x36e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e6c] = 2

EsoDoom.AotBlocks[0x36e74] = function(S)
        -- 0x00036e74 LW
        S.R31 = S.mem[(S.R14 + (232))] or 0
        -- 0x00036e78 BEQ
        if S.R31 == S.R0 then S.pc = 0x36e84 else S.pc = 0x36e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e74] = 2

EsoDoom.AotBlocks[0x36e7c] = function(S)
        -- 0x00036e7c LW
        S.R30 = S.mem[(S.R14 + (220))] or 0
        -- 0x00036e80 BEQ
        if S.R10 == S.R30 then S.pc = 0x37368 else S.pc = 0x36e84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e7c] = 2

EsoDoom.AotBlocks[0x36e84] = function(S)
        -- 0x00036e84 LW
        S.R30 = S.mem[(S.R14 + (252))] or 0
        -- 0x00036e88 SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00036e8c BEQ
        if S.R30 == S.R0 then S.pc = 0x36e98 else S.pc = 0x36e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e84] = 3

EsoDoom.AotBlocks[0x36e90] = function(S)
        -- 0x00036e90 LW
        S.R8 = S.mem[(S.R14 + (240))] or 0
        -- 0x00036e94 BEQ
        if S.R10 == S.R8 then S.pc = 0x37364 else S.pc = 0x36e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e90] = 2

EsoDoom.AotBlocks[0x36e98] = function(S)
        -- 0x00036e98 LW
        S.R8 = S.mem[(S.R14 + (272))] or 0
        -- 0x00036e9c SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x00036ea0 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036ea4 BEQ
        if S.R8 == S.R0 then S.pc = 0x36eb0 else S.pc = 0x36ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e98] = 4

EsoDoom.AotBlocks[0x36ea8] = function(S)
        -- 0x00036ea8 LW
        S.R8 = S.mem[(S.R14 + (260))] or 0
        -- 0x00036eac BEQ
        if S.R10 == S.R8 then S.pc = 0x370c4 else S.pc = 0x36eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ea8] = 2

EsoDoom.AotBlocks[0x36eb0] = function(S)
        -- 0x00036eb0 LW
        S.R8 = S.mem[(S.R14 + (292))] or 0
        -- 0x00036eb4 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x00036eb8 ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036ebc BEQ
        if S.R8 == S.R0 then S.pc = 0x371dc else S.pc = 0x36ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36eb0] = 4

EsoDoom.AotBlocks[0x36ec0] = function(S)
        -- 0x00036ec0 LW
        S.R8 = S.mem[(S.R14 + (280))] or 0
        -- 0x00036ec4 BNE
        if S.R10 ~= S.R8 then S.pc = 0x371dc else S.pc = 0x36ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ec0] = 2

EsoDoom.AotBlocks[0x36ec8] = function(S)
        -- 0x00036ec8 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036ecc LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036ed0 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036ed4 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036ed8 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x36ec8] = 5

EsoDoom.AotBlocks[0x36edc] = function(S)
        -- 0x00036edc XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00036ee0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036ee4 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x00036ee8 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00036eec SH
        do local a = S.R28 + (10)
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
        -- 0x00036ef0 BEQ
        if S.R11 == S.R0 then S.pc = 0x36d94 else S.pc = 0x36ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36edc] = 6

EsoDoom.AotBlocks[0x36ef4] = function(S)
        -- 0x00036ef4 LUI
        S.R14 = 0x49a000
        -- 0x00036ef8 ADDI
        S.R14 = BitAnd((S.R14 + (808)), 0xFFFFFFFF)
        -- 0x00036efc LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036f00 BEQ
        if S.R13 == S.R0 then S.pc = 0x36f0c else S.pc = 0x36f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ef4] = 4

EsoDoom.AotBlocks[0x36f04] = function(S)
        -- 0x00036f04 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036f08 BEQ
        if S.R10 == S.R12 then S.pc = 0x36d94 else S.pc = 0x36f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f04] = 2

EsoDoom.AotBlocks[0x36f0c] = function(S)
        -- 0x00036f0c LW
        S.R12 = S.mem[(S.R14 + (32))] or 0
        -- 0x00036f10 BEQ
        if S.R12 == S.R0 then S.pc = 0x36f1c else S.pc = 0x36f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f0c] = 2

EsoDoom.AotBlocks[0x36f14] = function(S)
        -- 0x00036f14 LW
        S.R11 = S.mem[(S.R14 + (20))] or 0
        -- 0x00036f18 BEQ
        if S.R10 == S.R11 then S.pc = 0x36d94 else S.pc = 0x36f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f14] = 2

EsoDoom.AotBlocks[0x36f1c] = function(S)
        -- 0x00036f1c LW
        S.R11 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036f20 BEQ
        if S.R11 == S.R0 then S.pc = 0x36f2c else S.pc = 0x36f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f1c] = 2

EsoDoom.AotBlocks[0x36f24] = function(S)
        -- 0x00036f24 LW
        S.R16 = S.mem[(S.R14 + (40))] or 0
        -- 0x00036f28 BEQ
        if S.R10 == S.R16 then S.pc = 0x36d94 else S.pc = 0x36f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f24] = 2

EsoDoom.AotBlocks[0x36f2c] = function(S)
        -- 0x00036f2c LW
        S.R28 = S.mem[(S.R14 + (72))] or 0
        -- 0x00036f30 BEQ
        if S.R28 == S.R0 then S.pc = 0x36f3c else S.pc = 0x36f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f2c] = 2

EsoDoom.AotBlocks[0x36f34] = function(S)
        -- 0x00036f34 LW
        S.R16 = S.mem[(S.R14 + (60))] or 0
        -- 0x00036f38 BEQ
        if S.R10 == S.R16 then S.pc = 0x36d94 else S.pc = 0x36f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f34] = 2

EsoDoom.AotBlocks[0x36f3c] = function(S)
        -- 0x00036f3c LW
        S.R6 = S.mem[(S.R14 + (92))] or 0
        -- 0x00036f40 BEQ
        if S.R6 == S.R0 then S.pc = 0x36f4c else S.pc = 0x36f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f3c] = 2

EsoDoom.AotBlocks[0x36f44] = function(S)
        -- 0x00036f44 LW
        S.R16 = S.mem[(S.R14 + (80))] or 0
        -- 0x00036f48 BEQ
        if S.R10 == S.R16 then S.pc = 0x36d94 else S.pc = 0x36f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f44] = 2

EsoDoom.AotBlocks[0x36f4c] = function(S)
        -- 0x00036f4c LW
        S.R17 = S.mem[(S.R14 + (112))] or 0
        -- 0x00036f50 BEQ
        if S.R17 == S.R0 then S.pc = 0x36f5c else S.pc = 0x36f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f4c] = 2

EsoDoom.AotBlocks[0x36f54] = function(S)
        -- 0x00036f54 LW
        S.R16 = S.mem[(S.R14 + (100))] or 0
        -- 0x00036f58 BEQ
        if S.R10 == S.R16 then S.pc = 0x36d94 else S.pc = 0x36f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f54] = 2

EsoDoom.AotBlocks[0x36f5c] = function(S)
        -- 0x00036f5c LW
        S.R16 = S.mem[(S.R14 + (132))] or 0
        -- 0x00036f60 BEQ
        if S.R16 == S.R0 then S.pc = 0x36f6c else S.pc = 0x36f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f5c] = 2

EsoDoom.AotBlocks[0x36f64] = function(S)
        -- 0x00036f64 LW
        S.R29 = S.mem[(S.R14 + (120))] or 0
        -- 0x00036f68 BEQ
        if S.R10 == S.R29 then S.pc = 0x36d94 else S.pc = 0x36f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f64] = 2

EsoDoom.AotBlocks[0x36f6c] = function(S)
        -- 0x00036f6c LW
        S.R7 = S.mem[(S.R14 + (152))] or 0
        -- 0x00036f70 BEQ
        if S.R7 == S.R0 then S.pc = 0x36f7c else S.pc = 0x36f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f6c] = 2

EsoDoom.AotBlocks[0x36f74] = function(S)
        -- 0x00036f74 LW
        S.R29 = S.mem[(S.R14 + (140))] or 0
        -- 0x00036f78 BEQ
        if S.R10 == S.R29 then S.pc = 0x36d94 else S.pc = 0x36f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f74] = 2

EsoDoom.AotBlocks[0x36f7c] = function(S)
        -- 0x00036f7c LW
        S.R5 = S.mem[(S.R14 + (172))] or 0
        -- 0x00036f80 BEQ
        if S.R5 == S.R0 then S.pc = 0x36f8c else S.pc = 0x36f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f7c] = 2

EsoDoom.AotBlocks[0x36f84] = function(S)
        -- 0x00036f84 LW
        S.R29 = S.mem[(S.R14 + (160))] or 0
        -- 0x00036f88 BEQ
        if S.R10 == S.R29 then S.pc = 0x36d94 else S.pc = 0x36f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f84] = 2

EsoDoom.AotBlocks[0x36f8c] = function(S)
        -- 0x00036f8c LW
        S.R31 = S.mem[(S.R14 + (192))] or 0
        -- 0x00036f90 BEQ
        if S.R31 == S.R0 then S.pc = 0x36f9c else S.pc = 0x36f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f8c] = 2

EsoDoom.AotBlocks[0x36f94] = function(S)
        -- 0x00036f94 LW
        S.R29 = S.mem[(S.R14 + (180))] or 0
        -- 0x00036f98 BEQ
        if S.R10 == S.R29 then S.pc = 0x36d94 else S.pc = 0x36f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f94] = 2

EsoDoom.AotBlocks[0x36f9c] = function(S)
        -- 0x00036f9c LW
        S.R30 = S.mem[(S.R14 + (212))] or 0
        -- 0x00036fa0 BEQ
        if S.R30 == S.R0 then S.pc = 0x36fac else S.pc = 0x36fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f9c] = 2

EsoDoom.AotBlocks[0x36fa4] = function(S)
        -- 0x00036fa4 LW
        S.R29 = S.mem[(S.R14 + (200))] or 0
        -- 0x00036fa8 BEQ
        if S.R10 == S.R29 then S.pc = 0x36d94 else S.pc = 0x36fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fa4] = 2

EsoDoom.AotBlocks[0x36fa8] = function(S)
        -- 0x00036fa8 BEQ
        if S.R10 == S.R29 then S.pc = 0x36d94 else S.pc = 0x36fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fa8] = 1

EsoDoom.AotBlocks[0x36fac] = function(S)
        -- 0x00036fac LW
        S.R29 = S.mem[(S.R14 + (232))] or 0
        -- 0x00036fb0 SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00036fb4 BEQ
        if S.R29 == S.R0 then S.pc = 0x370d4 else S.pc = 0x36fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fac] = 3

EsoDoom.AotBlocks[0x36fb8] = function(S)
        -- 0x00036fb8 LW
        S.R8 = S.mem[(S.R14 + (220))] or 0
        -- 0x00036fbc BNE
        if S.R10 ~= S.R8 then S.pc = 0x370d4 else S.pc = 0x36fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fb8] = 2

EsoDoom.AotBlocks[0x36fc0] = function(S)
        -- 0x00036fc0 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036fc4 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x36fc0] = 2

EsoDoom.AotBlocks[0x36fc8] = function(S)
        -- 0x00036fc8 LUI
        S.R14 = 0x49a000
        -- 0x00036fcc ADDI
        S.R14 = BitAnd((S.R14 + (808)), 0xFFFFFFFF)
        -- 0x00036fd0 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036fd4 BEQ
        if S.R13 == S.R0 then S.pc = 0x36fe0 else S.pc = 0x36fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fc8] = 4

EsoDoom.AotBlocks[0x36fd8] = function(S)
        -- 0x00036fd8 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036fdc BEQ
        if S.R10 == S.R12 then S.pc = 0x36d94 else S.pc = 0x36fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fd8] = 2

EsoDoom.AotBlocks[0x36fe0] = function(S)
        -- 0x00036fe0 LW
        S.R16 = S.mem[(S.R14 + (32))] or 0
        -- 0x00036fe4 BEQ
        if S.R16 == S.R0 then S.pc = 0x36ff0 else S.pc = 0x36fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fe0] = 2

EsoDoom.AotBlocks[0x36fe8] = function(S)
        -- 0x00036fe8 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00036fec BEQ
        if S.R10 == S.R12 then S.pc = 0x36d94 else S.pc = 0x36ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fe8] = 2

EsoDoom.AotBlocks[0x36ff0] = function(S)
        -- 0x00036ff0 LW
        S.R11 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036ff4 BEQ
        if S.R11 == S.R0 then S.pc = 0x37000 else S.pc = 0x36ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ff0] = 2

EsoDoom.AotBlocks[0x36ff8] = function(S)
        -- 0x00036ff8 LW
        S.R12 = S.mem[(S.R14 + (40))] or 0
        -- 0x00036ffc BEQ
        if S.R10 == S.R12 then S.pc = 0x36d94 else S.pc = 0x37000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ff8] = 2

EsoDoom.AotBlocks[0x37000] = function(S)
        -- 0x00037000 LW
        S.R12 = S.mem[(S.R14 + (72))] or 0
        -- 0x00037004 BEQ
        if S.R12 == S.R0 then S.pc = 0x37010 else S.pc = 0x37008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37000] = 2

EsoDoom.AotBlocks[0x37008] = function(S)
        -- 0x00037008 LW
        S.R17 = S.mem[(S.R14 + (60))] or 0
        -- 0x0003700c BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x37010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37008] = 2

EsoDoom.AotBlocks[0x37010] = function(S)
        -- 0x00037010 LW
        S.R29 = S.mem[(S.R14 + (92))] or 0
        -- 0x00037014 BEQ
        if S.R29 == S.R0 then S.pc = 0x37020 else S.pc = 0x37018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37010] = 2

EsoDoom.AotBlocks[0x37018] = function(S)
        -- 0x00037018 LW
        S.R17 = S.mem[(S.R14 + (80))] or 0
        -- 0x0003701c BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x37020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37018] = 2

EsoDoom.AotBlocks[0x37020] = function(S)
        -- 0x00037020 LW
        S.R28 = S.mem[(S.R14 + (112))] or 0
        -- 0x00037024 BEQ
        if S.R28 == S.R0 then S.pc = 0x37030 else S.pc = 0x37028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37020] = 2

EsoDoom.AotBlocks[0x37028] = function(S)
        -- 0x00037028 LW
        S.R17 = S.mem[(S.R14 + (100))] or 0
        -- 0x0003702c BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x37030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37028] = 2

EsoDoom.AotBlocks[0x37030] = function(S)
        -- 0x00037030 LW
        S.R6 = S.mem[(S.R14 + (132))] or 0
        -- 0x00037034 BEQ
        if S.R6 == S.R0 then S.pc = 0x37040 else S.pc = 0x37038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37030] = 2

EsoDoom.AotBlocks[0x37038] = function(S)
        -- 0x00037038 LW
        S.R17 = S.mem[(S.R14 + (120))] or 0
        -- 0x0003703c BEQ
        if S.R10 == S.R17 then S.pc = 0x36d94 else S.pc = 0x37040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37038] = 2

EsoDoom.AotBlocks[0x37040] = function(S)
        -- 0x00037040 LW
        S.R17 = S.mem[(S.R14 + (152))] or 0
        -- 0x00037044 BEQ
        if S.R17 == S.R0 then S.pc = 0x37050 else S.pc = 0x37048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37040] = 2

EsoDoom.AotBlocks[0x37048] = function(S)
        -- 0x00037048 LW
        S.R30 = S.mem[(S.R14 + (140))] or 0
        -- 0x0003704c BEQ
        if S.R10 == S.R30 then S.pc = 0x36d94 else S.pc = 0x37050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37048] = 2

EsoDoom.AotBlocks[0x37050] = function(S)
        -- 0x00037050 LW
        S.R30 = S.mem[(S.R14 + (172))] or 0
        -- 0x00037054 BEQ
        if S.R30 == S.R0 then S.pc = 0x37060 else S.pc = 0x37058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37050] = 2

EsoDoom.AotBlocks[0x37058] = function(S)
        -- 0x00037058 LW
        S.R31 = S.mem[(S.R14 + (160))] or 0
        -- 0x0003705c BEQ
        if S.R10 == S.R31 then S.pc = 0x36d94 else S.pc = 0x37060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37058] = 2

EsoDoom.AotBlocks[0x37060] = function(S)
        -- 0x00037060 LW
        S.R31 = S.mem[(S.R14 + (192))] or 0
        -- 0x00037064 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00037068 ADDI
        S.R9 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0003706c BEQ
        if S.R31 == S.R0 then S.pc = 0x37078 else S.pc = 0x37070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37060] = 4

EsoDoom.AotBlocks[0x37070] = function(S)
        -- 0x00037070 LW
        S.R31 = S.mem[(S.R14 + (180))] or 0
        -- 0x00037074 BEQ
        if S.R10 == S.R31 then S.pc = 0x37368 else S.pc = 0x37078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37070] = 2

EsoDoom.AotBlocks[0x37078] = function(S)
        -- 0x00037078 LW
        S.R7 = S.mem[(S.R14 + (212))] or 0
        -- 0x0003707c BEQ
        if S.R7 == S.R0 then S.pc = 0x37088 else S.pc = 0x37080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37078] = 2

EsoDoom.AotBlocks[0x37080] = function(S)
        -- 0x00037080 LW
        S.R31 = S.mem[(S.R14 + (200))] or 0
        -- 0x00037084 BEQ
        if S.R10 == S.R31 then S.pc = 0x37368 else S.pc = 0x37088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37080] = 2

EsoDoom.AotBlocks[0x37088] = function(S)
        -- 0x00037088 LW
        S.R5 = S.mem[(S.R14 + (232))] or 0
        -- 0x0003708c BEQ
        if S.R5 == S.R0 then S.pc = 0x37098 else S.pc = 0x37090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37088] = 2

EsoDoom.AotBlocks[0x37090] = function(S)
        -- 0x00037090 LW
        S.R31 = S.mem[(S.R14 + (220))] or 0
        -- 0x00037094 BEQ
        if S.R10 == S.R31 then S.pc = 0x37368 else S.pc = 0x37098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37090] = 2

EsoDoom.AotBlocks[0x37098] = function(S)
        -- 0x00037098 LW
        S.R31 = S.mem[(S.R14 + (252))] or 0
        -- 0x0003709c SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x000370a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x370ac else S.pc = 0x370a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37098] = 3

EsoDoom.AotBlocks[0x370a4] = function(S)
        -- 0x000370a4 LW
        S.R8 = S.mem[(S.R14 + (240))] or 0
        -- 0x000370a8 BEQ
        if S.R10 == S.R8 then S.pc = 0x37364 else S.pc = 0x370ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x370a4] = 2

EsoDoom.AotBlocks[0x370ac] = function(S)
        -- 0x000370ac LW
        S.R8 = S.mem[(S.R14 + (272))] or 0
        -- 0x000370b0 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x000370b4 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000370b8 BEQ
        if S.R8 == S.R0 then S.pc = 0x37114 else S.pc = 0x370bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x370ac] = 4

EsoDoom.AotBlocks[0x370bc] = function(S)
        -- 0x000370bc LW
        S.R8 = S.mem[(S.R14 + (260))] or 0
        -- 0x000370c0 BNE
        if S.R10 ~= S.R8 then S.pc = 0x37114 else S.pc = 0x370c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370bc] = 2

EsoDoom.AotBlocks[0x370c4] = function(S)
        -- 0x000370c4 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000370c8 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000370cc LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000370d0 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x370c4] = 4

EsoDoom.AotBlocks[0x370d4] = function(S)
        -- 0x000370d4 LW
        S.R8 = S.mem[(S.R14 + (252))] or 0
        -- 0x000370d8 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x000370dc ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000370e0 BEQ
        if S.R8 == S.R0 then S.pc = 0x370ec else S.pc = 0x370e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370d4] = 4

EsoDoom.AotBlocks[0x370e4] = function(S)
        -- 0x000370e4 LW
        S.R8 = S.mem[(S.R14 + (240))] or 0
        -- 0x000370e8 BEQ
        if S.R10 == S.R8 then S.pc = 0x37364 else S.pc = 0x370ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x370e4] = 2

EsoDoom.AotBlocks[0x370ec] = function(S)
        -- 0x000370ec LW
        S.R8 = S.mem[(S.R14 + (272))] or 0
        -- 0x000370f0 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x000370f4 ADDI
        S.R19 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000370f8 BEQ
        if S.R8 == S.R0 then S.pc = 0x37268 else S.pc = 0x370fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x370ec] = 4

EsoDoom.AotBlocks[0x370fc] = function(S)
        -- 0x000370fc LW
        S.R8 = S.mem[(S.R14 + (260))] or 0
        -- 0x00037100 BNE
        if S.R10 ~= S.R8 then S.pc = 0x37268 else S.pc = 0x37104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370fc] = 2

EsoDoom.AotBlocks[0x37104] = function(S)
        -- 0x00037104 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037108 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003710c LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x00037110 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x37104] = 4

EsoDoom.AotBlocks[0x37114] = function(S)
        -- 0x00037114 LW
        S.R8 = S.mem[(S.R14 + (292))] or 0
        -- 0x00037118 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x0003711c ADDI
        S.R19 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00037120 BEQ
        if S.R8 == S.R0 then S.pc = 0x37140 else S.pc = 0x37124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37114] = 4

EsoDoom.AotBlocks[0x37124] = function(S)
        -- 0x00037124 LW
        S.R8 = S.mem[(S.R14 + (280))] or 0
        -- 0x00037128 BNE
        if S.R10 ~= S.R8 then S.pc = 0x37140 else S.pc = 0x3712c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37124] = 2

EsoDoom.AotBlocks[0x3712c] = function(S)
        -- 0x0003712c LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037130 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00037134 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00037138 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003713c JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x3712c] = 5

EsoDoom.AotBlocks[0x37140] = function(S)
        -- 0x00037140 LW
        S.R8 = S.mem[(S.R14 + (312))] or 0
        -- 0x00037144 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x00037148 ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003714c BNE
        if S.R8 ~= S.R0 then S.pc = 0x3730c else S.pc = 0x37150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37140] = 4

EsoDoom.AotBlocks[0x37150] = function(S)
        -- 0x00037150 BEQ
        if S.R13 == S.R0 then S.pc = 0x37194 else S.pc = 0x37154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37150] = 1

EsoDoom.AotBlocks[0x37154] = function(S)
        -- 0x00037154 BEQ
        if S.R16 == S.R0 then S.pc = 0x3737c else S.pc = 0x37158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37154] = 1

EsoDoom.AotBlocks[0x37158] = function(S)
        -- 0x00037158 BEQ
        if S.R11 == S.R0 then S.pc = 0x37330 else S.pc = 0x3715c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37158] = 1

EsoDoom.AotBlocks[0x3715c] = function(S)
        -- 0x0003715c BEQ
        if S.R12 == S.R0 then S.pc = 0x373bc else S.pc = 0x37160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3715c] = 1

EsoDoom.AotBlocks[0x37160] = function(S)
        -- 0x00037160 BEQ
        if S.R29 == S.R0 then S.pc = 0x373b4 else S.pc = 0x37164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37160] = 1

EsoDoom.AotBlocks[0x37164] = function(S)
        -- 0x00037164 BEQ
        if S.R28 == S.R0 then S.pc = 0x373ac else S.pc = 0x37168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37164] = 1

EsoDoom.AotBlocks[0x37168] = function(S)
        -- 0x00037168 BEQ
        if S.R6 == S.R0 then S.pc = 0x373c4 else S.pc = 0x3716c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37168] = 1

EsoDoom.AotBlocks[0x3716c] = function(S)
        -- 0x0003716c BEQ
        if S.R17 == S.R0 then S.pc = 0x373e4 else S.pc = 0x37170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3716c] = 1

EsoDoom.AotBlocks[0x37170] = function(S)
        -- 0x00037170 BEQ
        if S.R30 == S.R0 then S.pc = 0x373dc else S.pc = 0x37174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37170] = 1

EsoDoom.AotBlocks[0x37174] = function(S)
        -- 0x00037174 BEQ
        if S.R9 == S.R0 then S.pc = 0x373d4 else S.pc = 0x37178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37174] = 1

EsoDoom.AotBlocks[0x37178] = function(S)
        -- 0x00037178 BEQ
        if S.R7 == S.R0 then S.pc = 0x373cc else S.pc = 0x3717c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37178] = 1

EsoDoom.AotBlocks[0x3717c] = function(S)
        -- 0x0003717c BEQ
        if S.R5 == S.R0 then S.pc = 0x3743c else S.pc = 0x37180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3717c] = 1

EsoDoom.AotBlocks[0x37180] = function(S)
        -- 0x00037180 BEQ
        if S.R31 == S.R0 then S.pc = 0x37434 else S.pc = 0x37184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37180] = 1

EsoDoom.AotBlocks[0x37184] = function(S)
        -- 0x00037184 BEQ
        if S.R18 == S.R0 then S.pc = 0x3742c else S.pc = 0x37188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37184] = 1

EsoDoom.AotBlocks[0x37188] = function(S)
        -- 0x00037188 BEQ
        if S.R19 == S.R0 then S.pc = 0x37424 else S.pc = 0x3718c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37188] = 1

EsoDoom.AotBlocks[0x3718c] = function(S)
        -- 0x0003718c ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00037190 BNE
        if S.R20 ~= S.R0 then S.pc = 0x372e8 else S.pc = 0x37194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3718c] = 2

EsoDoom.AotBlocks[0x37194] = function(S)
        -- 0x00037194 LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x00037198 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003719c ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000371a0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000371a4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000371a8 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000371ac ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x000371b0 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x000371b4 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x000371b8 SW
        S.mem[(S.R14 + (8))] = S.R15
        -- 0x000371bc SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x000371c0 SW
        S.mem[(S.R14 + (12))] = S.R12
        -- 0x000371c4 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000371c8 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000371cc LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000371d0 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000371d4 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000371d8 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x37194] = 18

EsoDoom.AotBlocks[0x371c4] = function(S)
        -- 0x000371c4 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000371c8 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000371cc LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000371d0 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000371d4 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000371d8 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x371c4] = 6

EsoDoom.AotBlocks[0x371dc] = function(S)
        -- 0x000371dc LW
        S.R8 = S.mem[(S.R14 + (312))] or 0
        -- 0x000371e0 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x000371e4 ADDI
        S.R19 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000371e8 BNE
        if S.R8 ~= S.R0 then S.pc = 0x37318 else S.pc = 0x371ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x371dc] = 4

EsoDoom.AotBlocks[0x371ec] = function(S)
        -- 0x000371ec BEQ
        if S.R13 == S.R0 then S.pc = 0x37230 else S.pc = 0x371f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371ec] = 1

EsoDoom.AotBlocks[0x371f0] = function(S)
        -- 0x000371f0 BEQ
        if S.R11 == S.R0 then S.pc = 0x37374 else S.pc = 0x371f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371f0] = 1

EsoDoom.AotBlocks[0x371f4] = function(S)
        -- 0x000371f4 BEQ
        if S.R12 == S.R0 then S.pc = 0x3735c else S.pc = 0x371f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371f4] = 1

EsoDoom.AotBlocks[0x371f8] = function(S)
        -- 0x000371f8 BEQ
        if S.R16 == S.R0 then S.pc = 0x373a4 else S.pc = 0x371fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x371f8] = 1

EsoDoom.AotBlocks[0x371fc] = function(S)
        -- 0x000371fc BEQ
        if S.R29 == S.R0 then S.pc = 0x3739c else S.pc = 0x37200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371fc] = 1

EsoDoom.AotBlocks[0x37200] = function(S)
        -- 0x00037200 BEQ
        if S.R28 == S.R0 then S.pc = 0x373fc else S.pc = 0x37204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37200] = 1

EsoDoom.AotBlocks[0x37204] = function(S)
        -- 0x00037204 BEQ
        if S.R6 == S.R0 then S.pc = 0x373f4 else S.pc = 0x37208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37204] = 1

EsoDoom.AotBlocks[0x37208] = function(S)
        -- 0x00037208 BEQ
        if S.R17 == S.R0 then S.pc = 0x3741c else S.pc = 0x3720c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37208] = 1

EsoDoom.AotBlocks[0x3720c] = function(S)
        -- 0x0003720c BEQ
        if S.R9 == S.R0 then S.pc = 0x37414 else S.pc = 0x37210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3720c] = 1

EsoDoom.AotBlocks[0x37210] = function(S)
        -- 0x00037210 BEQ
        if S.R7 == S.R0 then S.pc = 0x3740c else S.pc = 0x37214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37210] = 1

EsoDoom.AotBlocks[0x37214] = function(S)
        -- 0x00037214 BEQ
        if S.R5 == S.R0 then S.pc = 0x37404 else S.pc = 0x37218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37214] = 1

EsoDoom.AotBlocks[0x37218] = function(S)
        -- 0x00037218 BEQ
        if S.R31 == S.R0 then S.pc = 0x37494 else S.pc = 0x3721c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37218] = 1

EsoDoom.AotBlocks[0x3721c] = function(S)
        -- 0x0003721c BEQ
        if S.R30 == S.R0 then S.pc = 0x3748c else S.pc = 0x37220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3721c] = 1

EsoDoom.AotBlocks[0x37220] = function(S)
        -- 0x00037220 BEQ
        if S.R18 == S.R0 then S.pc = 0x37484 else S.pc = 0x37224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37220] = 1

EsoDoom.AotBlocks[0x37224] = function(S)
        -- 0x00037224 BEQ
        if S.R20 == S.R0 then S.pc = 0x374a4 else S.pc = 0x37228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37224] = 1

EsoDoom.AotBlocks[0x37228] = function(S)
        -- 0x00037228 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003722c BNE
        if S.R19 ~= S.R0 then S.pc = 0x372e8 else S.pc = 0x37230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37228] = 2

EsoDoom.AotBlocks[0x37230] = function(S)
        -- 0x00037230 LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x00037234 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037238 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0003723c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037240 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037244 ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x00037248 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003724c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00037250 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x00037254 SW
        S.mem[(S.R14 + (8))] = S.R15
        -- 0x00037258 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0003725c SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x00037260 SW
        S.mem[(S.R14 + (12))] = S.R12
        -- 0x00037264 JAL
        S.pc = 0x371c4
        return
end
EsoDoom.AotBlockInsnCounts[0x37230] = 14

EsoDoom.AotBlocks[0x3724c] = function(S)
        -- 0x0003724c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00037250 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x00037254 SW
        S.mem[(S.R14 + (8))] = S.R15
        -- 0x00037258 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0003725c SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x00037260 SW
        S.mem[(S.R14 + (12))] = S.R12
        -- 0x00037264 JAL
        S.pc = 0x371c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3724c] = 7

EsoDoom.AotBlocks[0x37268] = function(S)
        -- 0x00037268 LW
        S.R8 = S.mem[(S.R14 + (292))] or 0
        -- 0x0003726c SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x00037270 ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00037274 BEQ
        if S.R8 == S.R0 then S.pc = 0x37294 else S.pc = 0x37278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37268] = 4

EsoDoom.AotBlocks[0x37278] = function(S)
        -- 0x00037278 LW
        S.R8 = S.mem[(S.R14 + (280))] or 0
        -- 0x0003727c BNE
        if S.R10 ~= S.R8 then S.pc = 0x37294 else S.pc = 0x37280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37278] = 2

EsoDoom.AotBlocks[0x37280] = function(S)
        -- 0x00037280 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037284 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00037288 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003728c LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037290 JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x37280] = 5

EsoDoom.AotBlocks[0x37294] = function(S)
        -- 0x00037294 LW
        S.R8 = S.mem[(S.R14 + (312))] or 0
        -- 0x00037298 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x0003729c ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000372a0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x37324 else S.pc = 0x372a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37294] = 4

EsoDoom.AotBlocks[0x372a4] = function(S)
        -- 0x000372a4 BEQ
        if S.R13 == S.R0 then S.pc = 0x3733c else S.pc = 0x372a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372a4] = 1

EsoDoom.AotBlocks[0x372a8] = function(S)
        -- 0x000372a8 BEQ
        if S.R12 == S.R0 then S.pc = 0x37338 else S.pc = 0x372ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x372a8] = 1

EsoDoom.AotBlocks[0x372ac] = function(S)
        -- 0x000372ac BEQ
        if S.R11 == S.R0 then S.pc = 0x37394 else S.pc = 0x372b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372ac] = 1

EsoDoom.AotBlocks[0x372b0] = function(S)
        -- 0x000372b0 BEQ
        if S.R28 == S.R0 then S.pc = 0x3738c else S.pc = 0x372b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372b0] = 1

EsoDoom.AotBlocks[0x372b4] = function(S)
        -- 0x000372b4 BEQ
        if S.R6 == S.R0 then S.pc = 0x37384 else S.pc = 0x372b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372b4] = 1

EsoDoom.AotBlocks[0x372b8] = function(S)
        -- 0x000372b8 BEQ
        if S.R17 == S.R0 then S.pc = 0x373ec else S.pc = 0x372bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x372b8] = 1

EsoDoom.AotBlocks[0x372bc] = function(S)
        -- 0x000372bc BEQ
        if S.R16 == S.R0 then S.pc = 0x3745c else S.pc = 0x372c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372bc] = 1

EsoDoom.AotBlocks[0x372c0] = function(S)
        -- 0x000372c0 BEQ
        if S.R7 == S.R0 then S.pc = 0x37454 else S.pc = 0x372c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372c0] = 1

EsoDoom.AotBlocks[0x372c4] = function(S)
        -- 0x000372c4 BEQ
        if S.R5 == S.R0 then S.pc = 0x3744c else S.pc = 0x372c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372c4] = 1

EsoDoom.AotBlocks[0x372c8] = function(S)
        -- 0x000372c8 BEQ
        if S.R31 == S.R0 then S.pc = 0x37444 else S.pc = 0x372cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x372c8] = 1

EsoDoom.AotBlocks[0x372cc] = function(S)
        -- 0x000372cc BEQ
        if S.R30 == S.R0 then S.pc = 0x3747c else S.pc = 0x372d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372cc] = 1

EsoDoom.AotBlocks[0x372d0] = function(S)
        -- 0x000372d0 BEQ
        if S.R29 == S.R0 then S.pc = 0x37474 else S.pc = 0x372d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372d0] = 1

EsoDoom.AotBlocks[0x372d4] = function(S)
        -- 0x000372d4 BEQ
        if S.R9 == S.R0 then S.pc = 0x3746c else S.pc = 0x372d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372d4] = 1

EsoDoom.AotBlocks[0x372d8] = function(S)
        -- 0x000372d8 BEQ
        if S.R19 == S.R0 then S.pc = 0x37464 else S.pc = 0x372dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x372d8] = 1

EsoDoom.AotBlocks[0x372dc] = function(S)
        -- 0x000372dc BEQ
        if S.R20 == S.R0 then S.pc = 0x3749c else S.pc = 0x372e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372dc] = 1

EsoDoom.AotBlocks[0x372e0] = function(S)
        -- 0x000372e0 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000372e4 BEQ
        if S.R18 == S.R0 then S.pc = 0x3733c else S.pc = 0x372e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x372e0] = 2

EsoDoom.AotBlocks[0x372e8] = function(S)
        -- 0x000372e8 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000372ec LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000372f0 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000372f4 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000372f8 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000372fc LUI
        S.R10 = 0x6a000
        -- 0x00037300 ADDI
        S.R10 = BitAnd((S.R10 + (-1164)), 0xFFFFFFFF)
        -- 0x00037304 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00037308 JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x372e8] = 9

EsoDoom.AotBlocks[0x3730c] = function(S)
        -- 0x0003730c LW
        S.R8 = S.mem[(S.R14 + (300))] or 0
        -- 0x00037310 BNE
        if S.R10 ~= S.R8 then S.pc = 0x37150 else S.pc = 0x37314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3730c] = 2

EsoDoom.AotBlocks[0x37314] = function(S)
        -- 0x00037314 JAL
        S.pc = 0x371c4
        return
end
EsoDoom.AotBlockInsnCounts[0x37314] = 1

EsoDoom.AotBlocks[0x37318] = function(S)
        -- 0x00037318 LW
        S.R8 = S.mem[(S.R14 + (300))] or 0
        -- 0x0003731c BNE
        if S.R10 ~= S.R8 then S.pc = 0x371ec else S.pc = 0x37320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37318] = 2

EsoDoom.AotBlocks[0x37320] = function(S)
        -- 0x00037320 JAL
        S.pc = 0x371c4
        return
end
EsoDoom.AotBlockInsnCounts[0x37320] = 1

EsoDoom.AotBlocks[0x37324] = function(S)
        -- 0x00037324 LW
        S.R8 = S.mem[(S.R14 + (300))] or 0
        -- 0x00037328 BNE
        if S.R10 ~= S.R8 then S.pc = 0x372a4 else S.pc = 0x3732c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37324] = 2

EsoDoom.AotBlocks[0x3732c] = function(S)
        -- 0x0003732c JAL
        S.pc = 0x371c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3732c] = 1

EsoDoom.AotBlocks[0x37330] = function(S)
        -- 0x00037330 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037334 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x37330] = 2

EsoDoom.AotBlocks[0x37338] = function(S)
        -- 0x00037338 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003733c LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x00037340 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037344 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00037348 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003734c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037350 ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x00037354 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037358 JAL
        S.pc = 0x3724c
        return
end
EsoDoom.AotBlockInsnCounts[0x37338] = 9

EsoDoom.AotBlocks[0x3733c] = function(S)
        -- 0x0003733c LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x00037340 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037344 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00037348 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003734c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037350 ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x00037354 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037358 JAL
        S.pc = 0x3724c
        return
end
EsoDoom.AotBlockInsnCounts[0x3733c] = 8

EsoDoom.AotBlocks[0x3735c] = function(S)
        -- 0x0003735c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037360 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x3735c] = 2

EsoDoom.AotBlocks[0x37364] = function(S)
        -- 0x00037364 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037368 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003736c JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x37364] = 3

EsoDoom.AotBlocks[0x37368] = function(S)
        -- 0x00037368 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003736c JAL
        S.pc = 0x36d94
        return
end
EsoDoom.AotBlockInsnCounts[0x37368] = 2

EsoDoom.AotBlocks[0x37370] = function(S)
        -- 0x00037370 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37370] = 1

EsoDoom.AotBlocks[0x37374] = function(S)
        -- 0x00037374 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037378 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x37374] = 2

EsoDoom.AotBlocks[0x3737c] = function(S)
        -- 0x0003737c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037380 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x3737c] = 2

EsoDoom.AotBlocks[0x37384] = function(S)
        -- 0x00037384 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00037388 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x37384] = 2

EsoDoom.AotBlocks[0x3738c] = function(S)
        -- 0x0003738c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037390 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x3738c] = 2

EsoDoom.AotBlocks[0x37394] = function(S)
        -- 0x00037394 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037398 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x37394] = 2

EsoDoom.AotBlocks[0x3739c] = function(S)
        -- 0x0003739c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000373a0 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x3739c] = 2

EsoDoom.AotBlocks[0x373a4] = function(S)
        -- 0x000373a4 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000373a8 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x373a4] = 2

EsoDoom.AotBlocks[0x373ac] = function(S)
        -- 0x000373ac ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000373b0 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373ac] = 2

EsoDoom.AotBlocks[0x373b4] = function(S)
        -- 0x000373b4 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000373b8 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373b4] = 2

EsoDoom.AotBlocks[0x373bc] = function(S)
        -- 0x000373bc ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000373c0 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373bc] = 2

EsoDoom.AotBlocks[0x373c4] = function(S)
        -- 0x000373c4 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000373c8 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373c4] = 2

EsoDoom.AotBlocks[0x373cc] = function(S)
        -- 0x000373cc ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000373d0 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373cc] = 2

EsoDoom.AotBlocks[0x373d4] = function(S)
        -- 0x000373d4 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000373d8 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373d4] = 2

EsoDoom.AotBlocks[0x373dc] = function(S)
        -- 0x000373dc ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000373e0 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373dc] = 2

EsoDoom.AotBlocks[0x373e4] = function(S)
        -- 0x000373e4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000373e8 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x373e4] = 2

EsoDoom.AotBlocks[0x373ec] = function(S)
        -- 0x000373ec ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000373f0 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x373ec] = 2

EsoDoom.AotBlocks[0x373f4] = function(S)
        -- 0x000373f4 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000373f8 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x373f4] = 2

EsoDoom.AotBlocks[0x373fc] = function(S)
        -- 0x000373fc ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00037400 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x373fc] = 2

EsoDoom.AotBlocks[0x37404] = function(S)
        -- 0x00037404 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00037408 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x37404] = 2

EsoDoom.AotBlocks[0x3740c] = function(S)
        -- 0x0003740c ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00037410 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x3740c] = 2

EsoDoom.AotBlocks[0x37414] = function(S)
        -- 0x00037414 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00037418 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x37414] = 2

EsoDoom.AotBlocks[0x3741c] = function(S)
        -- 0x0003741c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00037420 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x3741c] = 2

EsoDoom.AotBlocks[0x37424] = function(S)
        -- 0x00037424 ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x00037428 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x37424] = 2

EsoDoom.AotBlocks[0x3742c] = function(S)
        -- 0x0003742c ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00037430 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x3742c] = 2

EsoDoom.AotBlocks[0x37434] = function(S)
        -- 0x00037434 ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00037438 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x37434] = 2

EsoDoom.AotBlocks[0x3743c] = function(S)
        -- 0x0003743c ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00037440 JAL
        S.pc = 0x37194
        return
end
EsoDoom.AotBlockInsnCounts[0x3743c] = 2

EsoDoom.AotBlocks[0x37444] = function(S)
        -- 0x00037444 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00037448 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x37444] = 2

EsoDoom.AotBlocks[0x3744c] = function(S)
        -- 0x0003744c ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00037450 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x3744c] = 2

EsoDoom.AotBlocks[0x37454] = function(S)
        -- 0x00037454 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00037458 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x37454] = 2

EsoDoom.AotBlocks[0x3745c] = function(S)
        -- 0x0003745c ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00037460 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x3745c] = 2

EsoDoom.AotBlocks[0x37464] = function(S)
        -- 0x00037464 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00037468 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x37464] = 2

EsoDoom.AotBlocks[0x3746c] = function(S)
        -- 0x0003746c ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00037470 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x3746c] = 2

EsoDoom.AotBlocks[0x37474] = function(S)
        -- 0x00037474 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00037478 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x37474] = 2

EsoDoom.AotBlocks[0x3747c] = function(S)
        -- 0x0003747c ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00037480 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x3747c] = 2

EsoDoom.AotBlocks[0x37484] = function(S)
        -- 0x00037484 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00037488 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x37484] = 2

EsoDoom.AotBlocks[0x3748c] = function(S)
        -- 0x0003748c ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00037490 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x3748c] = 2

EsoDoom.AotBlocks[0x37494] = function(S)
        -- 0x00037494 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00037498 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x37494] = 2

EsoDoom.AotBlocks[0x3749c] = function(S)
        -- 0x0003749c ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x000374a0 JAL
        S.pc = 0x3733c
        return
end
EsoDoom.AotBlockInsnCounts[0x3749c] = 2

EsoDoom.AotBlocks[0x374a4] = function(S)
        -- 0x000374a4 ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x000374a8 JAL
        S.pc = 0x37230
        return
end
EsoDoom.AotBlockInsnCounts[0x374a4] = 2

EsoDoom.AotBlocks[0x374ac] = function(S)
        -- 0x000374ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000374b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000374b4 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000374b8 BEQ
        if S.R12 == S.R0 then S.pc = 0x374d8 else S.pc = 0x374bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x374ac] = 4

EsoDoom.AotBlocks[0x374bc] = function(S)
        -- 0x000374bc LH
        do local a = S.R11 + (18); local m = a % 4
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
        -- 0x000374c0 ADDI
        S.R14 = BitAnd((S.R0 + (124)), 0xFFFFFFFF)
        -- 0x000374c4 BEQ
        if S.R15 == S.R14 then S.pc = 0x3751c else S.pc = 0x374c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x374bc] = 3

EsoDoom.AotBlocks[0x374c8] = function(S)
        -- 0x000374c8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000374cc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000374d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000374d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x374c8] = 4

EsoDoom.AotBlocks[0x374d8] = function(S)
        -- 0x000374d8 LW
        S.R14 = S.mem[(S.R10 + (132))] or 0
        -- 0x000374dc BNE
        if S.R14 ~= S.R0 then S.pc = 0x374e4 else S.pc = 0x374e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x374d8] = 2

EsoDoom.AotBlocks[0x374e0] = function(S)
        -- 0x000374e0 JAL
        S.pc = 0x38dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x374e0] = 1

EsoDoom.AotBlocks[0x374e4] = function(S)
        -- 0x000374e4 LH
        do local a = S.R11 + (18); local m = a % 4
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
        -- 0x000374e8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000374ec ADDI
        S.R12 = BitAnd((S.R0 + (131)), 0xFFFFFFFF)
        -- 0x000374f0 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x37560 else S.pc = 0x374f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x374e4] = 4

EsoDoom.AotBlocks[0x374f4] = function(S)
        -- 0x000374f4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x374f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x374f4] = 1

EsoDoom.AotBlocks[0x374f8] = function(S)
        -- 0x000374f8 SLLI
        S.R11 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000374fc SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00037500 BLTU
        if S.R12 < S.R11 then S.pc = 0x37550 else S.pc = 0x37504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x374f8] = 3

EsoDoom.AotBlocks[0x37504] = function(S)
        -- 0x00037504 LUI
        S.R12 = 0x6b000
        -- 0x00037508 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003750c ADDI
        S.R12 = BitAnd((S.R12 + (1240)), 0xFFFFFFFF)
        -- 0x00037510 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00037514 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00037518 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37504] = 6

EsoDoom.AotBlocks[0x3751c] = function(S)
        -- 0x0003751c LW
        S.R14 = S.mem[(S.R10 + (132))] or 0
        -- 0x00037520 BNE
        if S.R14 ~= S.R0 then S.pc = 0x37550 else S.pc = 0x37524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3751c] = 2

EsoDoom.AotBlocks[0x37524] = function(S)
        -- 0x00037524 LHU
        do local a = S.R11 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00037528 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x0003752c BNE
        if S.R14 ~= S.R0 then S.pc = 0x374c8 else S.pc = 0x37530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37524] = 3

EsoDoom.AotBlocks[0x37530] = function(S)
        -- 0x00037530 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x00037534 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00037538 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003753c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037540 BLTU
        if S.R14 < S.R15 then S.pc = 0x374c8 else S.pc = 0x37544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37530] = 5

EsoDoom.AotBlocks[0x37544] = function(S)
        -- 0x00037544 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00037548 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003754c JAL
        S.R1 = 0x37550
        S.pc = 0x1ffc8
        return
end
EsoDoom.AotBlockInsnCounts[0x37544] = 3

EsoDoom.AotBlocks[0x37550] = function(S)
        -- 0x00037550 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037554 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037558 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003755c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37550] = 4

EsoDoom.AotBlocks[0x37554] = function(S)
        -- 0x00037554 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037558 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003755c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37554] = 3

EsoDoom.AotBlocks[0x37560] = function(S)
        -- 0x00037560 ADDI
        S.R12 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x00037564 BNE
        if S.R14 ~= S.R12 then S.pc = 0x3756c else S.pc = 0x37568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37560] = 2

EsoDoom.AotBlocks[0x37568] = function(S)
        -- 0x00037568 JAL
        S.pc = 0x38720
        return
end
EsoDoom.AotBlockInsnCounts[0x37568] = 1

EsoDoom.AotBlocks[0x3756c] = function(S)
        -- 0x0003756c BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x375bc else S.pc = 0x37570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3756c] = 1

EsoDoom.AotBlocks[0x37570] = function(S)
        -- 0x00037570 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037574 ADDI
        S.R14 = BitAnd((S.R14 + (-132)), 0xFFFFFFFF)
        -- 0x00037578 SLL
        S.R14 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0003757c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2a)
        -- 0x00037580 BEQ
        if S.R12 == S.R0 then S.pc = 0x37588 else S.pc = 0x37584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37570] = 5

EsoDoom.AotBlocks[0x37584] = function(S)
        -- 0x00037584 JAL
        S.pc = 0x38744
        return
end
EsoDoom.AotBlockInsnCounts[0x37584] = 1

EsoDoom.AotBlocks[0x37588] = function(S)
        -- 0x00037588 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x14)
        -- 0x0003758c BNE
        if S.R14 ~= S.R0 then S.pc = 0x3842c else S.pc = 0x37590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37588] = 2

EsoDoom.AotBlocks[0x37590] = function(S)
        -- 0x00037590 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00037594 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037598 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003759c JAL
        S.R1 = 0x375a0
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x37590] = 4

EsoDoom.AotBlocks[0x37594] = function(S)
        -- 0x00037594 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037598 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003759c JAL
        S.R1 = 0x375a0
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x37594] = 3

EsoDoom.AotBlocks[0x375a0] = function(S)
        -- 0x000375a0 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000375a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x375a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x375a0] = 2

EsoDoom.AotBlocks[0x375a8] = function(S)
        -- 0x000375a8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000375ac ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000375b0 JAL
        S.R1 = 0x375b4
        S.pc = 0x36d10
        return
end
EsoDoom.AotBlockInsnCounts[0x375a8] = 3

EsoDoom.AotBlocks[0x375b4] = function(S)
        -- 0x000375b4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000375b8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x375b4] = 2

EsoDoom.AotBlocks[0x375bc] = function(S)
        -- 0x000375bc ADDI
        S.R12 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x000375c0 BNE
        if S.R14 ~= S.R12 then S.pc = 0x375c8 else S.pc = 0x375c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x375bc] = 2

EsoDoom.AotBlocks[0x375c4] = function(S)
        -- 0x000375c4 JAL
        S.pc = 0x386fc
        return
end
EsoDoom.AotBlockInsnCounts[0x375c4] = 1

EsoDoom.AotBlocks[0x375c8] = function(S)
        -- 0x000375c8 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x000375cc BNE
        if S.R14 ~= S.R12 then S.pc = 0x37550 else S.pc = 0x375d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x375c8] = 2

EsoDoom.AotBlocks[0x375d0] = function(S)
        -- 0x000375d0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000375d4 ADDI
        S.R11 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000375d8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000375dc SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000375e0 JAL
        S.R1 = 0x375e4
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x375d0] = 5

EsoDoom.AotBlocks[0x375e4] = function(S)
        -- 0x000375e4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000375e8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000375ec BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x375f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x375e4] = 3

EsoDoom.AotBlocks[0x375f0] = function(S)
        -- 0x000375f0 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000375f4 SH
        do local a = S.R13 + (18)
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
        -- 0x000375f8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x375fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x375f0] = 3

EsoDoom.AotBlocks[0x375fc] = function(S)
        -- 0x000375fc LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037600 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037604 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037608 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003760c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037610 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037614 LUI
        S.R14 = 0x49a000
        -- 0x00037618 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x0003761c LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037620 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037624 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037628 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003762c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037630 JAL
        S.pc = 0x37650
        return
end
EsoDoom.AotBlockInsnCounts[0x375fc] = 14

EsoDoom.AotBlocks[0x37634] = function(S)
        -- 0x00037634 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3763c else S.pc = 0x37638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37634] = 1

EsoDoom.AotBlocks[0x37638] = function(S)
        -- 0x00037638 JAL
        S.pc = 0x38b7c
        return
end
EsoDoom.AotBlockInsnCounts[0x37638] = 1

EsoDoom.AotBlocks[0x3763c] = function(S)
        -- 0x0003763c BNE
        if S.R17 ~= S.R13 then S.pc = 0x37644 else S.pc = 0x37640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3763c] = 1

EsoDoom.AotBlocks[0x37640] = function(S)
        -- 0x00037640 JAL
        S.pc = 0x38b60
        return
end
EsoDoom.AotBlockInsnCounts[0x37640] = 1

EsoDoom.AotBlocks[0x37644] = function(S)
        -- 0x00037644 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037648 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003764c BEQ
        if S.R11 == S.R15 then S.pc = 0x37550 else S.pc = 0x37650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37644] = 3

EsoDoom.AotBlocks[0x37650] = function(S)
        -- 0x00037650 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037654 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37634 else S.pc = 0x37658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37650] = 2

EsoDoom.AotBlocks[0x37658] = function(S)
        -- 0x00037658 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003765c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037660 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037664 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037668 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003766c SH
        do local a = S.R6 + (8)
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
        -- 0x00037670 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37658] = 7

EsoDoom.AotBlocks[0x37674] = function(S)
        -- 0x00037674 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037678 JAL
        S.pc = 0x37594
        return
end
EsoDoom.AotBlockInsnCounts[0x37674] = 2

EsoDoom.AotBlocks[0x3767c] = function(S)
        -- 0x0003767c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037680 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037684 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037688 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003768c JAL
        S.R1 = 0x37690
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3767c] = 5

EsoDoom.AotBlocks[0x37690] = function(S)
        -- 0x00037690 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037694 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037698 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x3769c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37690] = 3

EsoDoom.AotBlocks[0x3769c] = function(S)
        -- 0x0003769c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000376a0 SH
        do local a = S.R13 + (18)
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
        -- 0x000376a4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x376a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3769c] = 3

EsoDoom.AotBlocks[0x376a8] = function(S)
        -- 0x000376a8 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000376ac LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000376b0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000376b4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000376b8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000376bc ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000376c0 LUI
        S.R14 = 0x49a000
        -- 0x000376c4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000376c8 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x000376cc LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x000376d0 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x000376d4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000376d8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000376dc JAL
        S.pc = 0x376fc
        return
end
EsoDoom.AotBlockInsnCounts[0x376a8] = 14

EsoDoom.AotBlocks[0x376e0] = function(S)
        -- 0x000376e0 BNE
        if S.R16 ~= S.R13 then S.pc = 0x376e8 else S.pc = 0x376e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x376e0] = 1

EsoDoom.AotBlocks[0x376e4] = function(S)
        -- 0x000376e4 JAL
        S.pc = 0x38b98
        return
end
EsoDoom.AotBlockInsnCounts[0x376e4] = 1

EsoDoom.AotBlocks[0x376e8] = function(S)
        -- 0x000376e8 BNE
        if S.R17 ~= S.R13 then S.pc = 0x376f0 else S.pc = 0x376ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x376e8] = 1

EsoDoom.AotBlocks[0x376ec] = function(S)
        -- 0x000376ec JAL
        S.pc = 0x38bd0
        return
end
EsoDoom.AotBlockInsnCounts[0x376ec] = 1

EsoDoom.AotBlocks[0x376f0] = function(S)
        -- 0x000376f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000376f4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000376f8 BEQ
        if S.R11 == S.R15 then S.pc = 0x37550 else S.pc = 0x376fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x376f0] = 3

EsoDoom.AotBlocks[0x376fc] = function(S)
        -- 0x000376fc LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037700 BNE
        if S.R10 ~= S.R13 then S.pc = 0x376e0 else S.pc = 0x37704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x376fc] = 2

EsoDoom.AotBlocks[0x37704] = function(S)
        -- 0x00037704 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037708 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003770c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037710 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037714 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037718 SH
        do local a = S.R6 + (8)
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
        -- 0x0003771c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37704] = 7

EsoDoom.AotBlocks[0x37720] = function(S)
        -- 0x00037720 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037724 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037728 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003772c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037730 JAL
        S.R1 = 0x37734
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x37720] = 5

EsoDoom.AotBlocks[0x37734] = function(S)
        -- 0x00037734 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037738 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003773c BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37734] = 3

EsoDoom.AotBlocks[0x37740] = function(S)
        -- 0x00037740 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037744 SH
        do local a = S.R13 + (18)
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
        -- 0x00037748 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x3774c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37740] = 3

EsoDoom.AotBlocks[0x3774c] = function(S)
        -- 0x0003774c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037750 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037754 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037758 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003775c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037760 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037764 LUI
        S.R14 = 0x49a000
        -- 0x00037768 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x0003776c LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037770 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037774 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037778 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003777c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037780 JAL
        S.pc = 0x377a0
        return
end
EsoDoom.AotBlockInsnCounts[0x3774c] = 14

EsoDoom.AotBlocks[0x37784] = function(S)
        -- 0x00037784 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3778c else S.pc = 0x37788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37784] = 1

EsoDoom.AotBlocks[0x37788] = function(S)
        -- 0x00037788 JAL
        S.pc = 0x38bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x37788] = 1

EsoDoom.AotBlocks[0x3778c] = function(S)
        -- 0x0003778c BNE
        if S.R17 ~= S.R13 then S.pc = 0x37794 else S.pc = 0x37790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3778c] = 1

EsoDoom.AotBlocks[0x37790] = function(S)
        -- 0x00037790 JAL
        S.pc = 0x38bec
        return
end
EsoDoom.AotBlockInsnCounts[0x37790] = 1

EsoDoom.AotBlocks[0x37794] = function(S)
        -- 0x00037794 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037798 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003779c BEQ
        if S.R11 == S.R15 then S.pc = 0x37550 else S.pc = 0x377a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37794] = 3

EsoDoom.AotBlocks[0x377a0] = function(S)
        -- 0x000377a0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000377a4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37784 else S.pc = 0x377a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x377a0] = 2

EsoDoom.AotBlocks[0x377a8] = function(S)
        -- 0x000377a8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000377ac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000377b0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000377b4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000377b8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000377bc SH
        do local a = S.R6 + (8)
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
        -- 0x000377c0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x377a8] = 7

EsoDoom.AotBlocks[0x377c4] = function(S)
        -- 0x000377c4 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000377c8 SH
        do local a = S.R13 + (18)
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
        -- 0x000377cc BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37840 else S.pc = 0x377d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x377c4] = 3

EsoDoom.AotBlocks[0x377d0] = function(S)
        -- 0x000377d0 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000377d4 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000377d8 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000377dc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000377e0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000377e4 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000377e8 LUI
        S.R14 = 0x49a000
        -- 0x000377ec ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000377f0 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x000377f4 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x000377f8 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x000377fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037800 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037804 JAL
        S.pc = 0x37824
        return
end
EsoDoom.AotBlockInsnCounts[0x377d0] = 14

EsoDoom.AotBlocks[0x37808] = function(S)
        -- 0x00037808 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37810 else S.pc = 0x3780c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37808] = 1

EsoDoom.AotBlocks[0x3780c] = function(S)
        -- 0x0003780c JAL
        S.pc = 0x38808
        return
end
EsoDoom.AotBlockInsnCounts[0x3780c] = 1

EsoDoom.AotBlocks[0x37810] = function(S)
        -- 0x00037810 BNE
        if S.R17 ~= S.R13 then S.pc = 0x37818 else S.pc = 0x37814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37810] = 1

EsoDoom.AotBlocks[0x37814] = function(S)
        -- 0x00037814 JAL
        S.pc = 0x38820
        return
end
EsoDoom.AotBlockInsnCounts[0x37814] = 1

EsoDoom.AotBlocks[0x37818] = function(S)
        -- 0x00037818 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003781c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037820 BEQ
        if S.R11 == S.R15 then S.pc = 0x37840 else S.pc = 0x37824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37818] = 3

EsoDoom.AotBlocks[0x37824] = function(S)
        -- 0x00037824 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037828 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37808 else S.pc = 0x3782c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37824] = 2

EsoDoom.AotBlocks[0x3782c] = function(S)
        -- 0x0003782c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037834 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037838 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003783c SH
        do local a = S.R6 + (8)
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
        -- 0x00037840 JAL
        S.R1 = 0x37844
        S.pc = 0x18098
        return
end
EsoDoom.AotBlockInsnCounts[0x3782c] = 6

EsoDoom.AotBlocks[0x37840] = function(S)
        -- 0x00037840 JAL
        S.R1 = 0x37844
        S.pc = 0x18098
        return
end
EsoDoom.AotBlockInsnCounts[0x37840] = 1

EsoDoom.AotBlocks[0x37844] = function(S)
        -- 0x00037844 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037848 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37844] = 2

EsoDoom.AotBlocks[0x3784c] = function(S)
        -- 0x0003784c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037850 JAL
        S.pc = 0x37594
        return
end
EsoDoom.AotBlockInsnCounts[0x3784c] = 2

EsoDoom.AotBlocks[0x37854] = function(S)
        -- 0x00037854 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037858 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003785c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037860 JAL
        S.R1 = 0x37864
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x37854] = 4

EsoDoom.AotBlocks[0x37858] = function(S)
        -- 0x00037858 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003785c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037860 JAL
        S.R1 = 0x37864
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x37858] = 3

EsoDoom.AotBlocks[0x37864] = function(S)
        -- 0x00037864 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037868 BNE
        if S.R10 ~= S.R0 then S.pc = 0x375a8 else S.pc = 0x3786c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37864] = 2

EsoDoom.AotBlocks[0x3786c] = function(S)
        -- 0x0003786c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037870 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x3786c] = 2

EsoDoom.AotBlocks[0x37874] = function(S)
        -- 0x00037874 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037878 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003787c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037880 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037884 JAL
        S.R1 = 0x37888
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x37874] = 5

EsoDoom.AotBlocks[0x3787c] = function(S)
        -- 0x0003787c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037880 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037884 JAL
        S.R1 = 0x37888
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x3787c] = 3

EsoDoom.AotBlocks[0x37888] = function(S)
        -- 0x00037888 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003788c BNE
        if S.R10 ~= S.R0 then S.pc = 0x375a8 else S.pc = 0x37890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37888] = 2

EsoDoom.AotBlocks[0x37890] = function(S)
        -- 0x00037890 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037894 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37890] = 2

EsoDoom.AotBlocks[0x37898] = function(S)
        -- 0x00037898 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003789c JAL
        S.pc = 0x37858
        return
end
EsoDoom.AotBlockInsnCounts[0x37898] = 2

EsoDoom.AotBlocks[0x378a0] = function(S)
        -- 0x000378a0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000378a4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000378a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000378ac SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000378b0 JAL
        S.R1 = 0x378b4
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x378a0] = 5

EsoDoom.AotBlocks[0x378b4] = function(S)
        -- 0x000378b4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000378b8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000378bc BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x378c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x378b4] = 3

EsoDoom.AotBlocks[0x378c0] = function(S)
        -- 0x000378c0 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000378c4 SH
        do local a = S.R13 + (18)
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
        -- 0x000378c8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x378cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x378c0] = 3

EsoDoom.AotBlocks[0x378cc] = function(S)
        -- 0x000378cc LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000378d0 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000378d4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000378d8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000378dc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000378e0 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000378e4 LUI
        S.R14 = 0x49a000
        -- 0x000378e8 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000378ec LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x000378f0 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x000378f4 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x000378f8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000378fc ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037900 JAL
        S.pc = 0x37920
        return
end
EsoDoom.AotBlockInsnCounts[0x378cc] = 14

EsoDoom.AotBlocks[0x37904] = function(S)
        -- 0x00037904 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3790c else S.pc = 0x37908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37904] = 1

EsoDoom.AotBlocks[0x37908] = function(S)
        -- 0x00037908 JAL
        S.pc = 0x38968
        return
end
EsoDoom.AotBlockInsnCounts[0x37908] = 1

EsoDoom.AotBlocks[0x3790c] = function(S)
        -- 0x0003790c BNE
        if S.R17 ~= S.R13 then S.pc = 0x37914 else S.pc = 0x37910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3790c] = 1

EsoDoom.AotBlocks[0x37910] = function(S)
        -- 0x00037910 JAL
        S.pc = 0x38914
        return
end
EsoDoom.AotBlockInsnCounts[0x37910] = 1

EsoDoom.AotBlocks[0x37914] = function(S)
        -- 0x00037914 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037918 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003791c BEQ
        if S.R11 == S.R15 then S.pc = 0x37550 else S.pc = 0x37920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37914] = 3

EsoDoom.AotBlocks[0x37920] = function(S)
        -- 0x00037920 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037924 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37904 else S.pc = 0x37928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37920] = 2

EsoDoom.AotBlocks[0x37928] = function(S)
        -- 0x00037928 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003792c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037930 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037934 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037938 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003793c SH
        do local a = S.R6 + (8)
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
        -- 0x00037940 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37928] = 7

EsoDoom.AotBlocks[0x37944] = function(S)
        -- 0x00037944 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037948 JAL
        S.pc = 0x37594
        return
end
EsoDoom.AotBlockInsnCounts[0x37944] = 2

EsoDoom.AotBlocks[0x3794c] = function(S)
        -- 0x0003794c ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00037950 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037954 JAL
        S.pc = 0x3787c
        return
end
EsoDoom.AotBlockInsnCounts[0x3794c] = 3

EsoDoom.AotBlocks[0x37958] = function(S)
        -- 0x00037958 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0003795c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037960 JAL
        S.pc = 0x3787c
        return
end
EsoDoom.AotBlockInsnCounts[0x37958] = 3

EsoDoom.AotBlocks[0x37964] = function(S)
        -- 0x00037964 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00037968 JAL
        S.pc = 0x37594
        return
end
EsoDoom.AotBlockInsnCounts[0x37964] = 2

EsoDoom.AotBlocks[0x3796c] = function(S)
        -- 0x0003796c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037970 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037974 JAL
        S.pc = 0x3787c
        return
end
EsoDoom.AotBlockInsnCounts[0x3796c] = 3

EsoDoom.AotBlocks[0x37978] = function(S)
        -- 0x00037978 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0003797c JAL
        S.pc = 0x37594
        return
end
EsoDoom.AotBlockInsnCounts[0x37978] = 2

EsoDoom.AotBlocks[0x37980] = function(S)
        -- 0x00037980 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037984 JAL
        S.pc = 0x37594
        return
end
EsoDoom.AotBlockInsnCounts[0x37980] = 2

EsoDoom.AotBlocks[0x37988] = function(S)
        -- 0x00037988 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003798c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00037990 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037994 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037998 JAL
        S.R1 = 0x3799c
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x37988] = 5

EsoDoom.AotBlocks[0x3799c] = function(S)
        -- 0x0003799c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000379a0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000379a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x379a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3799c] = 3

EsoDoom.AotBlocks[0x379a8] = function(S)
        -- 0x000379a8 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000379ac SH
        do local a = S.R13 + (18)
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
        -- 0x000379b0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x379b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x379a8] = 3

EsoDoom.AotBlocks[0x379b4] = function(S)
        -- 0x000379b4 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000379b8 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000379bc SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000379c0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000379c4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000379c8 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000379cc LUI
        S.R14 = 0x49a000
        -- 0x000379d0 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000379d4 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x000379d8 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x000379dc LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x000379e0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000379e4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000379e8 JAL
        S.pc = 0x37a08
        return
end
EsoDoom.AotBlockInsnCounts[0x379b4] = 14

EsoDoom.AotBlocks[0x379ec] = function(S)
        -- 0x000379ec BNE
        if S.R16 ~= S.R13 then S.pc = 0x379f4 else S.pc = 0x379f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379ec] = 1

EsoDoom.AotBlocks[0x379f0] = function(S)
        -- 0x000379f0 JAL
        S.pc = 0x388dc
        return
end
EsoDoom.AotBlockInsnCounts[0x379f0] = 1

EsoDoom.AotBlocks[0x379f4] = function(S)
        -- 0x000379f4 BNE
        if S.R17 ~= S.R13 then S.pc = 0x379fc else S.pc = 0x379f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379f4] = 1

EsoDoom.AotBlocks[0x379f8] = function(S)
        -- 0x000379f8 JAL
        S.pc = 0x389f4
        return
end
EsoDoom.AotBlockInsnCounts[0x379f8] = 1

EsoDoom.AotBlocks[0x379fc] = function(S)
        -- 0x000379fc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037a00 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037a04 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379fc] = 3

EsoDoom.AotBlocks[0x37a08] = function(S)
        -- 0x00037a08 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037a0c BNE
        if S.R10 ~= S.R13 then S.pc = 0x379ec else S.pc = 0x37a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a08] = 2

EsoDoom.AotBlocks[0x37a10] = function(S)
        -- 0x00037a10 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037a14 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037a18 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037a1c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037a20 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037a24 SH
        do local a = S.R6 + (8)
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
        -- 0x00037a28 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37a10] = 7

EsoDoom.AotBlocks[0x37a2c] = function(S)
        -- 0x00037a2c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037a30 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037a34 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037a38 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037a3c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037a40 JAL
        S.R1 = 0x37a44
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x37a2c] = 6

EsoDoom.AotBlocks[0x37a44] = function(S)
        -- 0x00037a44 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037a48 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037a4c BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a44] = 3

EsoDoom.AotBlocks[0x37a50] = function(S)
        -- 0x00037a50 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037a54 SH
        do local a = S.R13 + (18)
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
        -- 0x00037a58 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37a5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a50] = 3

EsoDoom.AotBlocks[0x37a5c] = function(S)
        -- 0x00037a5c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037a60 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037a64 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037a68 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037a6c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037a70 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037a74 LUI
        S.R14 = 0x49a000
        -- 0x00037a78 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037a7c LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037a80 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037a84 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037a88 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037a8c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037a90 JAL
        S.pc = 0x37aac
        return
end
EsoDoom.AotBlockInsnCounts[0x37a5c] = 14

EsoDoom.AotBlocks[0x37a94] = function(S)
        -- 0x00037a94 BEQ
        if S.R16 == S.R13 then S.pc = 0x388c0 else S.pc = 0x37a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a94] = 1

EsoDoom.AotBlocks[0x37a98] = function(S)
        -- 0x00037a98 BNE
        if S.R17 ~= S.R13 then S.pc = 0x37aa0 else S.pc = 0x37a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a98] = 1

EsoDoom.AotBlocks[0x37a9c] = function(S)
        -- 0x00037a9c JAL
        S.pc = 0x38a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x37a9c] = 1

EsoDoom.AotBlocks[0x37aa0] = function(S)
        -- 0x00037aa0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037aa4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037aa8 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x37aa0] = 3

EsoDoom.AotBlocks[0x37aac] = function(S)
        -- 0x00037aac LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037ab0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37a94 else S.pc = 0x37ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37aac] = 2

EsoDoom.AotBlocks[0x37ab4] = function(S)
        -- 0x00037ab4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037ab8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037abc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037ac0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037ac4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037ac8 SH
        do local a = S.R6 + (8)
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
        -- 0x00037acc JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37ab4] = 7

EsoDoom.AotBlocks[0x37ad0] = function(S)
        -- 0x00037ad0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037ad4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037ad8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037adc SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037ae0 JAL
        S.R1 = 0x37ae4
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x37ad0] = 5

EsoDoom.AotBlocks[0x37ae4] = function(S)
        -- 0x00037ae4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037ae8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037aec BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ae4] = 3

EsoDoom.AotBlocks[0x37af0] = function(S)
        -- 0x00037af0 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037af4 SH
        do local a = S.R13 + (18)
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
        -- 0x00037af8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37af0] = 3

EsoDoom.AotBlocks[0x37afc] = function(S)
        -- 0x00037afc LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037b00 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037b04 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037b08 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037b0c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037b10 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037b14 LUI
        S.R14 = 0x49a000
        -- 0x00037b18 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037b1c LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037b20 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037b24 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037b28 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037b2c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037b30 JAL
        S.pc = 0x37b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x37afc] = 14

EsoDoom.AotBlocks[0x37b34] = function(S)
        -- 0x00037b34 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37b3c else S.pc = 0x37b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b34] = 1

EsoDoom.AotBlocks[0x37b38] = function(S)
        -- 0x00037b38 JAL
        S.pc = 0x38d58
        return
end
EsoDoom.AotBlockInsnCounts[0x37b38] = 1

EsoDoom.AotBlocks[0x37b3c] = function(S)
        -- 0x00037b3c BEQ
        if S.R17 == S.R13 then S.pc = 0x38a2c else S.pc = 0x37b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b3c] = 1

EsoDoom.AotBlocks[0x37b40] = function(S)
        -- 0x00037b40 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037b44 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037b48 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b40] = 3

EsoDoom.AotBlocks[0x37b4c] = function(S)
        -- 0x00037b4c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037b50 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37b34 else S.pc = 0x37b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b4c] = 2

EsoDoom.AotBlocks[0x37b54] = function(S)
        -- 0x00037b54 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037b58 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037b5c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037b60 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037b64 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037b68 SH
        do local a = S.R6 + (8)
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
        -- 0x00037b6c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37b54] = 7

EsoDoom.AotBlocks[0x37b70] = function(S)
        -- 0x00037b70 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037b74 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037b78 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037b7c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037b80 JAL
        S.R1 = 0x37b84
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x37b70] = 5

EsoDoom.AotBlocks[0x37b84] = function(S)
        -- 0x00037b84 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037b88 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037b8c BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b84] = 3

EsoDoom.AotBlocks[0x37b90] = function(S)
        -- 0x00037b90 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037b94 SH
        do local a = S.R13 + (18)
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
        -- 0x00037b98 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37b9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b90] = 3

EsoDoom.AotBlocks[0x37b9c] = function(S)
        -- 0x00037b9c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037ba0 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037ba4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037ba8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037bac SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037bb0 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037bb4 LUI
        S.R14 = 0x49a000
        -- 0x00037bb8 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037bbc LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037bc0 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037bc4 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037bc8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037bcc ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037bd0 JAL
        S.pc = 0x37be8
        return
end
EsoDoom.AotBlockInsnCounts[0x37b9c] = 14

EsoDoom.AotBlocks[0x37bd4] = function(S)
        -- 0x00037bd4 BEQ
        if S.R16 == S.R13 then S.pc = 0x3894c else S.pc = 0x37bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bd4] = 1

EsoDoom.AotBlocks[0x37bd8] = function(S)
        -- 0x00037bd8 BEQ
        if S.R17 == S.R13 then S.pc = 0x38930 else S.pc = 0x37bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bd8] = 1

EsoDoom.AotBlocks[0x37bdc] = function(S)
        -- 0x00037bdc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037be0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037be4 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bdc] = 3

EsoDoom.AotBlocks[0x37be8] = function(S)
        -- 0x00037be8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037bec BNE
        if S.R10 ~= S.R13 then S.pc = 0x37bd4 else S.pc = 0x37bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37be8] = 2

EsoDoom.AotBlocks[0x37bf0] = function(S)
        -- 0x00037bf0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037bf4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037bf8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037bfc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037c00 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037c04 SH
        do local a = S.R6 + (8)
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
        -- 0x00037c08 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37bf0] = 7

EsoDoom.AotBlocks[0x37c0c] = function(S)
        -- 0x00037c0c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037c10 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037c14 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037c18 JAL
        S.R1 = 0x37c1c
        S.pc = 0x1f7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x37c0c] = 4

EsoDoom.AotBlocks[0x37c1c] = function(S)
        -- 0x00037c1c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037c20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x375a8 else S.pc = 0x37c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c1c] = 2

EsoDoom.AotBlocks[0x37c24] = function(S)
        -- 0x00037c24 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037c28 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37c24] = 2

EsoDoom.AotBlocks[0x37c2c] = function(S)
        -- 0x00037c2c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037c30 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037c34 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037c38 JAL
        S.R1 = 0x37c3c
        S.pc = 0x36630
        return
end
EsoDoom.AotBlockInsnCounts[0x37c2c] = 4

EsoDoom.AotBlocks[0x37c3c] = function(S)
        -- 0x00037c3c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037c40 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037c44 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c3c] = 3

EsoDoom.AotBlocks[0x37c48] = function(S)
        -- 0x00037c48 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037c4c SH
        do local a = S.R13 + (18)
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
        -- 0x00037c50 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c48] = 3

EsoDoom.AotBlocks[0x37c54] = function(S)
        -- 0x00037c54 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037c58 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037c5c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037c60 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037c64 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037c68 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037c6c LUI
        S.R14 = 0x49a000
        -- 0x00037c70 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037c74 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037c78 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037c7c LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037c80 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037c84 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037c88 JAL
        S.pc = 0x37ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x37c54] = 14

EsoDoom.AotBlocks[0x37c8c] = function(S)
        -- 0x00037c8c BEQ
        if S.R16 == S.R13 then S.pc = 0x38a64 else S.pc = 0x37c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c8c] = 1

EsoDoom.AotBlocks[0x37c90] = function(S)
        -- 0x00037c90 BEQ
        if S.R17 == S.R13 then S.pc = 0x38a10 else S.pc = 0x37c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c90] = 1

EsoDoom.AotBlocks[0x37c94] = function(S)
        -- 0x00037c94 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037c98 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037c9c BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37c94] = 3

EsoDoom.AotBlocks[0x37ca0] = function(S)
        -- 0x00037ca0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037ca4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37c8c else S.pc = 0x37ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ca0] = 2

EsoDoom.AotBlocks[0x37ca8] = function(S)
        -- 0x00037ca8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037cac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037cb0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037cb4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037cb8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037cbc SH
        do local a = S.R6 + (8)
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
        -- 0x00037cc0 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37ca8] = 7

EsoDoom.AotBlocks[0x37cc4] = function(S)
        -- 0x00037cc4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037cc8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037ccc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037cd0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037cd4 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037cd8 JAL
        S.R1 = 0x37cdc
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x37cc4] = 6

EsoDoom.AotBlocks[0x37cdc] = function(S)
        -- 0x00037cdc LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037ce0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037ce4 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37cdc] = 3

EsoDoom.AotBlocks[0x37ce8] = function(S)
        -- 0x00037ce8 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037cec SH
        do local a = S.R13 + (18)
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
        -- 0x00037cf0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37cf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ce8] = 3

EsoDoom.AotBlocks[0x37cf4] = function(S)
        -- 0x00037cf4 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037cf8 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037cfc SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037d00 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037d04 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037d08 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037d0c LUI
        S.R14 = 0x49a000
        -- 0x00037d10 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037d14 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037d18 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037d1c LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037d20 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037d24 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037d28 JAL
        S.pc = 0x37d44
        return
end
EsoDoom.AotBlockInsnCounts[0x37cf4] = 14

EsoDoom.AotBlocks[0x37d2c] = function(S)
        -- 0x00037d2c BNE
        if S.R16 ~= S.R13 then S.pc = 0x37d34 else S.pc = 0x37d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d2c] = 1

EsoDoom.AotBlocks[0x37d30] = function(S)
        -- 0x00037d30 JAL
        S.pc = 0x38d74
        return
end
EsoDoom.AotBlockInsnCounts[0x37d30] = 1

EsoDoom.AotBlocks[0x37d34] = function(S)
        -- 0x00037d34 BEQ
        if S.R17 == S.R13 then S.pc = 0x389bc else S.pc = 0x37d38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d34] = 1

EsoDoom.AotBlocks[0x37d38] = function(S)
        -- 0x00037d38 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037d3c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037d40 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37d44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d38] = 3

EsoDoom.AotBlocks[0x37d44] = function(S)
        -- 0x00037d44 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037d48 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37d2c else S.pc = 0x37d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d44] = 2

EsoDoom.AotBlocks[0x37d4c] = function(S)
        -- 0x00037d4c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037d50 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037d54 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037d58 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037d5c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037d60 SH
        do local a = S.R6 + (8)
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
        -- 0x00037d64 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37d4c] = 7

EsoDoom.AotBlocks[0x37d68] = function(S)
        -- 0x00037d68 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037d6c SH
        do local a = S.R13 + (18)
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
        -- 0x00037d70 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37ddc else S.pc = 0x37d74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37d68] = 3

EsoDoom.AotBlocks[0x37d74] = function(S)
        -- 0x00037d74 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037d78 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037d7c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037d80 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037d84 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037d88 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037d8c LUI
        S.R14 = 0x49a000
        -- 0x00037d90 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037d94 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037d98 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037d9c LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037da0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037da4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037da8 JAL
        S.pc = 0x37dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x37d74] = 14

EsoDoom.AotBlocks[0x37dac] = function(S)
        -- 0x00037dac BEQ
        if S.R16 == S.R13 then S.pc = 0x387f0 else S.pc = 0x37db0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37dac] = 1

EsoDoom.AotBlocks[0x37db0] = function(S)
        -- 0x00037db0 BEQ
        if S.R17 == S.R13 then S.pc = 0x38838 else S.pc = 0x37db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37db0] = 1

EsoDoom.AotBlocks[0x37db4] = function(S)
        -- 0x00037db4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037db8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037dbc BEQ
        if S.R15 == S.R11 then S.pc = 0x37ddc else S.pc = 0x37dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37db4] = 3

EsoDoom.AotBlocks[0x37dc0] = function(S)
        -- 0x00037dc0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037dc4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37dac else S.pc = 0x37dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37dc0] = 2

EsoDoom.AotBlocks[0x37dc8] = function(S)
        -- 0x00037dc8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037dcc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037dd0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037dd4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037dd8 SH
        do local a = S.R6 + (8)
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
        -- 0x00037ddc JAL
        S.R1 = 0x37de0
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x37dc8] = 6

EsoDoom.AotBlocks[0x37ddc] = function(S)
        -- 0x00037ddc JAL
        S.R1 = 0x37de0
        S.pc = 0x18088
        return
end
EsoDoom.AotBlockInsnCounts[0x37ddc] = 1

EsoDoom.AotBlocks[0x37de0] = function(S)
        -- 0x00037de0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037de4 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37de0] = 2

EsoDoom.AotBlocks[0x37de8] = function(S)
        -- 0x00037de8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037dec ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00037df0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037df4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037df8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037dfc JAL
        S.R1 = 0x37e00
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x37de8] = 6

EsoDoom.AotBlocks[0x37e00] = function(S)
        -- 0x00037e00 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037e04 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037e08 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e00] = 3

EsoDoom.AotBlocks[0x37e0c] = function(S)
        -- 0x00037e0c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037e10 SH
        do local a = S.R13 + (18)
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
        -- 0x00037e14 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e0c] = 3

EsoDoom.AotBlocks[0x37e14] = function(S)
        -- 0x00037e14 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e14] = 1

EsoDoom.AotBlocks[0x37e18] = function(S)
        -- 0x00037e18 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037e1c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037e20 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037e24 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037e28 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037e2c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037e30 LUI
        S.R14 = 0x49a000
        -- 0x00037e34 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037e38 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037e3c LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037e40 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037e44 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037e48 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037e4c JAL
        S.pc = 0x37e64
        return
end
EsoDoom.AotBlockInsnCounts[0x37e18] = 14

EsoDoom.AotBlocks[0x37e50] = function(S)
        -- 0x00037e50 BEQ
        if S.R16 == S.R13 then S.pc = 0x388f8 else S.pc = 0x37e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e50] = 1

EsoDoom.AotBlocks[0x37e54] = function(S)
        -- 0x00037e54 BEQ
        if S.R17 == S.R13 then S.pc = 0x3886c else S.pc = 0x37e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e54] = 1

EsoDoom.AotBlocks[0x37e58] = function(S)
        -- 0x00037e58 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037e5c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037e60 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e58] = 3

EsoDoom.AotBlocks[0x37e64] = function(S)
        -- 0x00037e64 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037e68 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37e50 else S.pc = 0x37e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e64] = 2

EsoDoom.AotBlocks[0x37e6c] = function(S)
        -- 0x00037e6c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037e70 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037e74 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037e78 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037e7c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037e80 SH
        do local a = S.R6 + (8)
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
        -- 0x00037e84 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37e6c] = 7

EsoDoom.AotBlocks[0x37e88] = function(S)
        -- 0x00037e88 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037e8c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037e90 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037e94 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037e98 JAL
        S.R1 = 0x37e9c
        S.pc = 0x24dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x37e88] = 5

EsoDoom.AotBlocks[0x37e9c] = function(S)
        -- 0x00037e9c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037ea0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037ea4 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37e9c] = 3

EsoDoom.AotBlocks[0x37ea8] = function(S)
        -- 0x00037ea8 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037eac SH
        do local a = S.R13 + (18)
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
        -- 0x00037eb0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37eb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ea8] = 3

EsoDoom.AotBlocks[0x37eb4] = function(S)
        -- 0x00037eb4 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037eb8 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037ebc SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037ec0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037ec4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037ec8 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037ecc LUI
        S.R14 = 0x49a000
        -- 0x00037ed0 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037ed4 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037ed8 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037edc LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037ee0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037ee4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037ee8 JAL
        S.pc = 0x37f00
        return
end
EsoDoom.AotBlockInsnCounts[0x37eb4] = 14

EsoDoom.AotBlocks[0x37eec] = function(S)
        -- 0x00037eec BEQ
        if S.R16 == S.R13 then S.pc = 0x38a80 else S.pc = 0x37ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37eec] = 1

EsoDoom.AotBlocks[0x37ef0] = function(S)
        -- 0x00037ef0 BEQ
        if S.R17 == S.R13 then S.pc = 0x38ab8 else S.pc = 0x37ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ef0] = 1

EsoDoom.AotBlocks[0x37ef4] = function(S)
        -- 0x00037ef4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037ef8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037efc BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ef4] = 3

EsoDoom.AotBlocks[0x37f00] = function(S)
        -- 0x00037f00 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037f04 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37eec else S.pc = 0x37f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f00] = 2

EsoDoom.AotBlocks[0x37f08] = function(S)
        -- 0x00037f08 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037f0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037f10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037f14 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037f18 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037f1c SH
        do local a = S.R6 + (8)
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
        -- 0x00037f20 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37f08] = 7

EsoDoom.AotBlocks[0x37f24] = function(S)
        -- 0x00037f24 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037f28 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037f2c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037f30 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037f34 JAL
        S.R1 = 0x37f38
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x37f24] = 5

EsoDoom.AotBlocks[0x37f38] = function(S)
        -- 0x00037f38 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037f3c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037f40 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f38] = 3

EsoDoom.AotBlocks[0x37f44] = function(S)
        -- 0x00037f44 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037f48 SH
        do local a = S.R13 + (18)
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
        -- 0x00037f4c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x37f50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f44] = 3

EsoDoom.AotBlocks[0x37f50] = function(S)
        -- 0x00037f50 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00037f54 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037f58 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037f5c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037f60 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037f64 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037f68 LUI
        S.R14 = 0x49a000
        -- 0x00037f6c ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037f70 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00037f74 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00037f78 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00037f7c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037f80 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037f84 JAL
        S.pc = 0x37f9c
        return
end
EsoDoom.AotBlockInsnCounts[0x37f50] = 14

EsoDoom.AotBlocks[0x37f88] = function(S)
        -- 0x00037f88 BEQ
        if S.R16 == S.R13 then S.pc = 0x38984 else S.pc = 0x37f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f88] = 1

EsoDoom.AotBlocks[0x37f8c] = function(S)
        -- 0x00037f8c BEQ
        if S.R17 == S.R13 then S.pc = 0x38a48 else S.pc = 0x37f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f8c] = 1

EsoDoom.AotBlocks[0x37f90] = function(S)
        -- 0x00037f90 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037f94 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037f98 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x37f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f90] = 3

EsoDoom.AotBlocks[0x37f9c] = function(S)
        -- 0x00037f9c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037fa0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37f88 else S.pc = 0x37fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37f9c] = 2

EsoDoom.AotBlocks[0x37fa4] = function(S)
        -- 0x00037fa4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037fa8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037fac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037fb0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037fb4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037fb8 SH
        do local a = S.R6 + (8)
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
        -- 0x00037fbc JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x37fa4] = 7

EsoDoom.AotBlocks[0x37fc0] = function(S)
        -- 0x00037fc0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037fc4 JAL
        S.pc = 0x37858
        return
end
EsoDoom.AotBlockInsnCounts[0x37fc0] = 2

EsoDoom.AotBlocks[0x37fc8] = function(S)
        -- 0x00037fc8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037fcc ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00037fd0 JAL
        S.pc = 0x3787c
        return
end
EsoDoom.AotBlockInsnCounts[0x37fc8] = 3

EsoDoom.AotBlocks[0x37fd4] = function(S)
        -- 0x00037fd4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037fd8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037fdc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037fe0 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037fe4 JAL
        S.R1 = 0x37fe8
        S.pc = 0x24dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x37fd4] = 5

EsoDoom.AotBlocks[0x37fe8] = function(S)
        -- 0x00037fe8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037fec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037ff0 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x37ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37fe8] = 3

EsoDoom.AotBlocks[0x37ff4] = function(S)
        -- 0x00037ff4 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037ff8 SH
        do local a = S.R13 + (18)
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
        -- 0x00037ffc BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x38000 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ff4] = 3

EsoDoom.AotBlocks[0x38000] = function(S)
        -- 0x00038000 LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00038004 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038008 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003800c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00038010 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038014 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038018 LUI
        S.R14 = 0x49a000
        -- 0x0003801c ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00038020 LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00038024 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00038028 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x0003802c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00038030 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038034 JAL
        S.pc = 0x3804c
        return
end
EsoDoom.AotBlockInsnCounts[0x38000] = 14

EsoDoom.AotBlocks[0x38038] = function(S)
        -- 0x00038038 BEQ
        if S.R16 == S.R13 then S.pc = 0x38b28 else S.pc = 0x3803c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38038] = 1

EsoDoom.AotBlocks[0x3803c] = function(S)
        -- 0x0003803c BEQ
        if S.R17 == S.R13 then S.pc = 0x38cb0 else S.pc = 0x38040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3803c] = 1

EsoDoom.AotBlocks[0x38040] = function(S)
        -- 0x00038040 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038044 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038048 BEQ
        if S.R11 == S.R15 then S.pc = 0x37550 else S.pc = 0x3804c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38040] = 3

EsoDoom.AotBlocks[0x3804c] = function(S)
        -- 0x0003804c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00038050 BNE
        if S.R10 ~= S.R13 then S.pc = 0x38038 else S.pc = 0x38054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3804c] = 2

EsoDoom.AotBlocks[0x38054] = function(S)
        -- 0x00038054 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038058 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003805c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00038060 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038064 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038068 SH
        do local a = S.R6 + (8)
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
        -- 0x0003806c JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38054] = 7

EsoDoom.AotBlocks[0x38070] = function(S)
        -- 0x00038070 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038074 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00038078 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003807c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038080 JAL
        S.R1 = 0x38084
        S.pc = 0x242e4
        return
end
EsoDoom.AotBlockInsnCounts[0x38070] = 5

EsoDoom.AotBlocks[0x38084] = function(S)
        -- 0x00038084 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038088 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003808c BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x38090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38084] = 3

EsoDoom.AotBlocks[0x38090] = function(S)
        -- 0x00038090 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038094 SH
        do local a = S.R13 + (18)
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
        -- 0x00038098 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x3809c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38090] = 3

EsoDoom.AotBlocks[0x3809c] = function(S)
        -- 0x0003809c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x000380a0 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000380a4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000380a8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000380ac SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000380b0 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000380b4 LUI
        S.R14 = 0x49a000
        -- 0x000380b8 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000380bc LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x000380c0 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x000380c4 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x000380c8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000380cc ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000380d0 JAL
        S.pc = 0x380e8
        return
end
EsoDoom.AotBlockInsnCounts[0x3809c] = 14

EsoDoom.AotBlocks[0x380d4] = function(S)
        -- 0x000380d4 BEQ
        if S.R16 == S.R13 then S.pc = 0x389a0 else S.pc = 0x380d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x380d4] = 1

EsoDoom.AotBlocks[0x380d8] = function(S)
        -- 0x000380d8 BEQ
        if S.R17 == S.R13 then S.pc = 0x389d8 else S.pc = 0x380dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x380d8] = 1

EsoDoom.AotBlocks[0x380dc] = function(S)
        -- 0x000380dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000380e0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000380e4 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x380e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x380dc] = 3

EsoDoom.AotBlocks[0x380e8] = function(S)
        -- 0x000380e8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000380ec BNE
        if S.R10 ~= S.R13 then S.pc = 0x380d4 else S.pc = 0x380f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x380e8] = 2

EsoDoom.AotBlocks[0x380f0] = function(S)
        -- 0x000380f0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000380f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000380f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000380fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00038100 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00038104 SH
        do local a = S.R6 + (8)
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
        -- 0x00038108 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x380f0] = 7

EsoDoom.AotBlocks[0x3810c] = function(S)
        -- 0x0003810c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00038110 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00038114 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00038118 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003811c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00038120 JAL
        S.R1 = 0x38124
        S.pc = 0x2b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x3810c] = 6

EsoDoom.AotBlocks[0x38124] = function(S)
        -- 0x00038124 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00038128 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003812c BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x38130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38124] = 3

EsoDoom.AotBlocks[0x38130] = function(S)
        -- 0x00038130 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00038134 SH
        do local a = S.R13 + (18)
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
        -- 0x00038138 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x3813c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x38130] = 3

EsoDoom.AotBlocks[0x3813c] = function(S)
        -- 0x0003813c LH
        do local a = S.R13 + (22); local m = a % 4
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
        -- 0x00038140 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00038144 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00038148 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003814c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00038150 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00038154 LUI
        S.R14 = 0x49a000
        -- 0x00038158 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x0003815c LH
        do local a = S.R6 + (8); local m = a % 4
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
        -- 0x00038160 LH
        do local a = S.R6 + (12); local m = a % 4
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
        -- 0x00038164 LH
        do local a = S.R6 + (10); local m = a % 4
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
        -- 0x00038168 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003816c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00038170 JAL
        S.pc = 0x38188
        return
end
EsoDoom.AotBlockInsnCounts[0x3813c] = 14

EsoDoom.AotBlocks[0x38174] = function(S)
        -- 0x00038174 BEQ
        if S.R16 == S.R13 then S.pc = 0x38ad4 else S.pc = 0x38178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38174] = 1

EsoDoom.AotBlocks[0x38178] = function(S)
        -- 0x00038178 BEQ
        if S.R17 == S.R13 then S.pc = 0x38d90 else S.pc = 0x3817c end
        return
end
EsoDoom.AotBlockInsnCounts[0x38178] = 1

EsoDoom.AotBlocks[0x3817c] = function(S)
        -- 0x0003817c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00038180 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00038184 BEQ
        if S.R15 == S.R11 then S.pc = 0x37550 else S.pc = 0x38188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3817c] = 3

EsoDoom.AotBlocks[0x38188] = function(S)
        -- 0x00038188 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003818c BNE
        if S.R10 ~= S.R13 then S.pc = 0x38174 else S.pc = 0x38190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x38188] = 2

EsoDoom.AotBlocks[0x38190] = function(S)
        -- 0x00038190 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00038194 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00038198 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003819c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000381a0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000381a4 SH
        do local a = S.R6 + (8)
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
        -- 0x000381a8 JAL
        S.pc = 0x37554
        return
end
EsoDoom.AotBlockInsnCounts[0x38190] = 7

EsoDoom.AotBlocks[0x381ac] = function(S)
        -- 0x000381ac ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000381b0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000381b4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000381b8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000381bc JAL
        S.R1 = 0x381c0
        S.pc = 0x1fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x381ac] = 5

EsoDoom.AotBlocks[0x381c0] = function(S)
        -- 0x000381c0 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000381c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000381c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x37550 else S.pc = 0x381cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x381c0] = 3

EsoDoom.AotBlocks[0x381cc] = function(S)
        -- 0x000381cc LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000381d0 SH
        do local a = S.R13 + (18)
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
        -- 0x000381d4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x37550 else S.pc = 0x381d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x381cc] = 3

