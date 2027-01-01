-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x3e0d4] = function(S)
        -- 0x0003e0d4 LW
        S.R6 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003e0d8 LUI
        S.R17 = 0x4c9000
        -- 0x0003e0dc ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x0003e0e0 ADDI
        S.R17 = BitAnd((S.R17 + (1708)), 0xFFFFFFFF)
        -- 0x0003e0e4 SW
        S.mem[(S.R3 + (324))] = S.R6
        -- 0x0003e0e8 LUI
        S.R6 = 0x4ca000
        -- 0x0003e0ec ADDI
        S.R6 = BitAnd((S.R6 + (-1748)), 0xFFFFFFFF)
        -- 0x0003e0f0 SW
        S.mem[(S.R15 + (36))] = S.R17
        -- 0x0003e0f4 LUI
        S.R17 = 0x80000000
        -- 0x0003e0f8 SW
        S.mem[(S.R15 + (40))] = S.R6
        -- 0x0003e0fc SW
        S.mem[(S.R15 + (32))] = S.R17
        -- 0x0003e100 ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0003e104 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003e108 SW
        S.mem[(S.R15 + (28))] = S.R6
        -- 0x0003e10c SW
        S.mem[(S.R15 + (24))] = S.R17
        -- 0x0003e110 SW
        S.mem[(S.R3 + (388))] = S.R16
        -- 0x0003e114 BEQ
        if S.R16 == S.R0 then S.pc = 0x3dee4 else S.pc = 0x3e118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e0d4] = 17

EsoDoom.AotBlocks[0x3e118] = function(S)
        -- 0x0003e118 LW
        S.R14 = S.mem[(S.R3 + (360))] or 0
        -- 0x0003e11c LW
        S.R13 = S.mem[(S.R3 + (356))] or 0
        -- 0x0003e120 LUI
        S.R12 = 0x80000000
        -- 0x0003e124 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003e128 BGEU
        if S.R12 >= S.R15 then S.pc = 0x3e130 else S.pc = 0x3e12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e118] = 5

EsoDoom.AotBlocks[0x3e12c] = function(S)
        -- 0x0003e12c SUB
        S.R15 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003e130 LUI
        S.R14 = 0x40000000
        -- 0x0003e134 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3e13c else S.pc = 0x3e138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e12c] = 3

EsoDoom.AotBlocks[0x3e130] = function(S)
        -- 0x0003e130 LUI
        S.R14 = 0x40000000
        -- 0x0003e134 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3e13c else S.pc = 0x3e138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e130] = 2

EsoDoom.AotBlocks[0x3e138] = function(S)
        -- 0x0003e138 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003e13c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e140 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003e144 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e148 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e14c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e150 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e154 JAL
        S.R1 = 0x3e158
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e138] = 8

EsoDoom.AotBlocks[0x3e13c] = function(S)
        -- 0x0003e13c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e140 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003e144 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e148 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e14c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e150 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e154 JAL
        S.R1 = 0x3e158
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e13c] = 7

EsoDoom.AotBlocks[0x3e158] = function(S)
        -- 0x0003e158 LW
        S.R13 = S.mem[(S.R3 + (360))] or 0
        -- 0x0003e15c LW
        S.R15 = S.mem[(S.R3 + (356))] or 0
        -- 0x0003e160 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0003e164 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e16c else S.pc = 0x3e168 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e158] = 4

EsoDoom.AotBlocks[0x3e168] = function(S)
        -- 0x0003e168 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e16c LW
        S.R14 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003e170 LW
        S.R11 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003e174 LW
        S.R15 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003e178 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003e17c LW
        S.R17 = S.mem[(S.R11 + (8))] or 0
        -- 0x0003e180 LUI
        S.R16 = 0x40000000
        -- 0x0003e184 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003e188 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003e18c LW
        S.R16 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003e190 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003e194 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003e198 SW
        S.mem[(S.R3 + (340))] = S.R10
        -- 0x0003e19c SW
        S.mem[(S.R3 + (344))] = S.R15
        -- 0x0003e1a0 LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003e1a4 BEQ
        if S.R16 == S.R0 then S.pc = 0x3e474 else S.pc = 0x3e1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e168] = 16

EsoDoom.AotBlocks[0x3e16c] = function(S)
        -- 0x0003e16c LW
        S.R14 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003e170 LW
        S.R11 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003e174 LW
        S.R15 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003e178 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003e17c LW
        S.R17 = S.mem[(S.R11 + (8))] or 0
        -- 0x0003e180 LUI
        S.R16 = 0x40000000
        -- 0x0003e184 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003e188 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003e18c LW
        S.R16 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003e190 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003e194 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003e198 SW
        S.mem[(S.R3 + (340))] = S.R10
        -- 0x0003e19c SW
        S.mem[(S.R3 + (344))] = S.R15
        -- 0x0003e1a0 LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003e1a4 BEQ
        if S.R16 == S.R0 then S.pc = 0x3e474 else S.pc = 0x3e1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e16c] = 15

EsoDoom.AotBlocks[0x3e1a8] = function(S)
        -- 0x0003e1a8 LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003e1ac LW
        S.R15 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e1b0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003e1b4 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003e1b8 LW
        S.R11 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003e1bc SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003e1c0 JAL
        S.pc = 0x3dee4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1a8] = 7

EsoDoom.AotBlocks[0x3e1c4] = function(S)
        -- 0x0003e1c4 LH
        do local a = S.R17 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R21 = h end
        -- 0x0003e1c8 BNE
        if S.R7 ~= S.R21 then S.pc = 0x3de78 else S.pc = 0x3e1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1c4] = 2

EsoDoom.AotBlocks[0x3e1cc] = function(S)
        -- 0x0003e1cc SW
        S.mem[(S.R3 + (312))] = S.R30
        -- 0x0003e1d0 BEQ
        if S.R13 == S.R16 then S.pc = 0x3e560 else S.pc = 0x3e1d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1cc] = 2

EsoDoom.AotBlocks[0x3e1d4] = function(S)
        -- 0x0003e1d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e1d8 SW
        S.mem[(S.R3 + (384))] = S.R11
        -- 0x0003e1dc ADDI
        S.R11 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0003e1e0 BNE
        if S.R21 ~= S.R7 then S.pc = 0x3de88 else S.pc = 0x3e1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1d4] = 4

EsoDoom.AotBlocks[0x3e1e0] = function(S)
        -- 0x0003e1e0 BNE
        if S.R21 ~= S.R7 then S.pc = 0x3de88 else S.pc = 0x3e1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1e0] = 1

EsoDoom.AotBlocks[0x3e1e4] = function(S)
        -- 0x0003e1e4 LH
        do local a = S.R17 + (12); local m = a % 4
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
        -- 0x0003e1e8 LH
        do local a = S.R12 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R7 = h end
        -- 0x0003e1ec SUB
        S.R17 = BitAnd((S.R17 - S.R7), 0xFFFFFFFF)
        -- 0x0003e1f0 SLTU
        S.R17 = (S.R0 < S.R17) and 1 or 0
        -- 0x0003e1f4 JAL
        S.pc = 0x3de8c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1e4] = 5

EsoDoom.AotBlocks[0x3e1f8] = function(S)
        -- 0x0003e1f8 LH
        do local a = S.R17 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R21 = h end
        -- 0x0003e1fc LH
        do local a = S.R12 + (8); local m = a % 4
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
        -- 0x0003e200 BNE
        if S.R21 ~= S.R20 then S.pc = 0x3de7c else S.pc = 0x3e204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1f8] = 3

EsoDoom.AotBlocks[0x3e204] = function(S)
        -- 0x0003e204 LH
        do local a = S.R17 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R21 = h end
        -- 0x0003e208 LH
        do local a = S.R12 + (12); local m = a % 4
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
        -- 0x0003e20c SUB
        S.R21 = BitAnd((S.R21 - S.R20), 0xFFFFFFFF)
        -- 0x0003e210 SLTU
        S.R21 = (S.R0 < S.R21) and 1 or 0
        -- 0x0003e214 JAL
        S.pc = 0x3de80
        return
end
EsoDoom.AotBlockInsnCounts[0x3e204] = 5

EsoDoom.AotBlocks[0x3e218] = function(S)
        -- 0x0003e218 LW
        S.R6 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003e21c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003e220 BLT
        do local a = S.R10; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3de10 else S.pc = 0x3e224 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e218] = 3

EsoDoom.AotBlocks[0x3e224] = function(S)
        -- 0x0003e224 BGE
        do local a = S.R6; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e450 else S.pc = 0x3e228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e224] = 1

EsoDoom.AotBlocks[0x3e228] = function(S)
        -- 0x0003e228 LUI
        S.R31 = 0x80000000
        -- 0x0003e22c SW
        S.mem[(S.R15 + (32))] = S.R31
        -- 0x0003e230 SW
        S.mem[(S.R15 + (24))] = S.R30
        -- 0x0003e234 ADDI
        S.R31 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003e238 JAL
        S.pc = 0x3de1c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e228] = 5

EsoDoom.AotBlocks[0x3e23c] = function(S)
        -- 0x0003e23c LH
        do local a = S.R17 + (10); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R21 = h end
        -- 0x0003e240 JAL
        S.pc = 0x3e1e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e23c] = 2

EsoDoom.AotBlocks[0x3e244] = function(S)
        -- 0x0003e244 LW
        S.R17 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003e248 ADD
        S.R17 = BitAnd((S.R17 + S.R30), 0xFFFFFFFF)
        -- 0x0003e24c LW
        S.R29 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003e250 ADD
        S.R29 = BitAnd((S.R13 + S.R29), 0xFFFFFFFF)
        -- 0x0003e254 SUB
        S.R29 = BitAnd((S.R29 - S.R14), 0xFFFFFFFF)
        -- 0x0003e258 JAL
        S.pc = 0x3e0d4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e244] = 6

EsoDoom.AotBlocks[0x3e25c] = function(S)
        -- 0x0003e25c LW
        S.R13 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003e260 BEQ
        if S.R13 == S.R0 then S.pc = 0x3e4bc else S.pc = 0x3e264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e25c] = 2

EsoDoom.AotBlocks[0x3e264] = function(S)
        -- 0x0003e264 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e268 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003e26c BEQ
        if S.R14 == S.R0 then S.pc = 0x3dfdc else S.pc = 0x3e270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e264] = 3

EsoDoom.AotBlocks[0x3e270] = function(S)
        -- 0x0003e270 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x0003e274 BEQ
        if S.R14 == S.R0 then S.pc = 0x3e2b8 else S.pc = 0x3e278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e270] = 2

EsoDoom.AotBlocks[0x3e278] = function(S)
        -- 0x0003e278 BEQ
        if S.R12 == S.R0 then S.pc = 0x3dfdc else S.pc = 0x3e27c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e278] = 1

EsoDoom.AotBlocks[0x3e27c] = function(S)
        -- 0x0003e27c LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x0003e280 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x0003e284 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3e298 else S.pc = 0x3e288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e27c] = 3

EsoDoom.AotBlocks[0x3e288] = function(S)
        -- 0x0003e288 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x0003e28c LUI
        S.R13 = 0x80000000
        -- 0x0003e290 SW
        S.mem[(S.R15 + (24))] = S.R14
        -- 0x0003e294 SW
        S.mem[(S.R15 + (32))] = S.R13
        -- 0x0003e298 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e29c BNE
        if S.R13 ~= S.R0 then S.pc = 0x3dfdc else S.pc = 0x3e2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e288] = 6

EsoDoom.AotBlocks[0x3e298] = function(S)
        -- 0x0003e298 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e29c BNE
        if S.R13 ~= S.R0 then S.pc = 0x3dfdc else S.pc = 0x3e2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e298] = 2

EsoDoom.AotBlocks[0x3e2a0] = function(S)
        -- 0x0003e2a0 LUI
        S.R13 = 0x80000000
        -- 0x0003e2a4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0003e2a8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003e2ac SW
        S.mem[(S.R15 + (24))] = S.R14
        -- 0x0003e2b0 SW
        S.mem[(S.R15 + (28))] = S.R13
        -- 0x0003e2b4 JAL
        S.pc = 0x3dfdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2a0] = 6

EsoDoom.AotBlocks[0x3e2b8] = function(S)
        -- 0x0003e2b8 LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e2bc LW
        S.R10 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e2c0 LUI
        S.R11 = 0x4a8000
        -- 0x0003e2c4 SLLI
        S.R19 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0003e2c8 SUB
        S.R12 = BitAnd((S.R12 - S.R8), 0xFFFFFFFF)
        -- 0x0003e2cc ADDI
        S.R11 = BitAnd((S.R11 + (392)), 0xFFFFFFFF)
        -- 0x0003e2d0 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003e2d4 ADD
        S.R11 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0003e2d8 JAL
        S.R1 = 0x3e2dc
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2b8] = 9

EsoDoom.AotBlocks[0x3e2dc] = function(S)
        -- 0x0003e2dc LW
        S.R14 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e2e0 LW
        S.R13 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e2e4 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e2e8 SUB
        S.R14 = BitAnd((S.R14 - S.R8), 0xFFFFFFFF)
        -- 0x0003e2ec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003e2f0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003e2f4 SUB
        S.R13 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x0003e2f8 LW
        S.R12 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003e2fc SW
        S.mem[(S.R3 + (244))] = S.R14
        -- 0x0003e300 SW
        S.mem[(S.R15 + (40))] = S.R13
        -- 0x0003e304 JAL
        S.pc = 0x3e278
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2dc] = 11

EsoDoom.AotBlocks[0x3e308] = function(S)
        -- 0x0003e308 LW
        S.R13 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003e30c OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R16), 0xFFFFFFFF)
        -- 0x0003e310 LW
        S.R14 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e314 ORI
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, 0x1), 0xFFFFFFFF)
        -- 0x0003e318 SW
        S.mem[(S.R3 + (388))] = S.R17
        -- 0x0003e31c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003e320 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e324 LW
        S.R13 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e328 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003e32c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003e330 SW
        S.mem[(S.R3 + (244))] = S.R14
        -- 0x0003e334 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003e338 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e33c SW
        S.mem[(S.R15 + (44))] = S.R13
        -- 0x0003e340 SW
        S.mem[(S.R3 + (260))] = S.R13
        -- 0x0003e344 SW
        S.mem[(S.R3 + (376))] = S.R14
        -- 0x0003e348 JAL
        S.pc = 0x3e118
        return
end
EsoDoom.AotBlockInsnCounts[0x3e308] = 17

EsoDoom.AotBlocks[0x3e34c] = function(S)
        -- 0x0003e34c LH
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
          S.R16 = h end
        -- 0x0003e350 LW
        S.R5 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003e354 LW
        S.R29 = S.mem[(S.R3 + (-88))] or 0
        -- 0x0003e358 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003e35c ADD
        S.R16 = BitAnd((S.R5 + S.R16), 0xFFFFFFFF)
        -- 0x0003e360 LHU
        do local a = S.R29 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R29 = h end
        -- 0x0003e364 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003e368 ANDI
        S.R29 = EsoDoom.BitAnd(S.R29, 0x10)
        -- 0x0003e36c SW
        S.mem[(S.R3 + (368))] = S.R16
        -- 0x0003e370 BEQ
        if S.R29 == S.R0 then S.pc = 0x3e378 else S.pc = 0x3e374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e34c] = 10

EsoDoom.AotBlocks[0x3e374] = function(S)
        -- 0x0003e374 ADDI
        S.R31 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e378 JAL
        S.pc = 0x3debc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e374] = 2

EsoDoom.AotBlocks[0x3e378] = function(S)
        -- 0x0003e378 JAL
        S.pc = 0x3debc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e378] = 1

EsoDoom.AotBlocks[0x3e37c] = function(S)
        -- 0x0003e37c LH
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
          S.R7 = h end
        -- 0x0003e380 LW
        S.R17 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003e384 LW
        S.R30 = S.mem[(S.R3 + (-88))] or 0
        -- 0x0003e388 SLLI
        S.R7 = BitAnd((S.R7 * 4), 0xFFFFFFFF)
        -- 0x0003e38c ADD
        S.R17 = BitAnd((S.R17 + S.R7), 0xFFFFFFFF)
        -- 0x0003e390 LW
        S.R17 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003e394 LHU
        do local a = S.R30 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R30 = h end
        -- 0x0003e398 SW
        S.mem[(S.R3 + (372))] = S.R17
        -- 0x0003e39c ANDI
        S.R30 = EsoDoom.BitAnd(S.R30, 0x8)
        -- 0x0003e3a0 BEQ
        if S.R30 == S.R0 then S.pc = 0x3e458 else S.pc = 0x3e3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e37c] = 10

EsoDoom.AotBlocks[0x3e3a4] = function(S)
        -- 0x0003e3a4 SW
        S.mem[(S.R3 + (320))] = S.R11
        -- 0x0003e3a8 ADDI
        S.R6 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e3ac JAL
        S.pc = 0x3deb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3a4] = 3

EsoDoom.AotBlocks[0x3e3b0] = function(S)
        -- 0x0003e3b0 LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e3b4 LW
        S.R11 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003e3b8 LW
        S.R10 = S.mem[(S.R3 + (252))] or 0
        -- 0x0003e3bc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003e3c0 JAL
        S.R1 = 0x3e3c4
        S.pc = 0x3d1e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3b0] = 5

EsoDoom.AotBlocks[0x3e3c4] = function(S)
        -- 0x0003e3c4 SW
        S.mem[(S.R3 + (252))] = S.R10
        -- 0x0003e3c8 JAL
        S.pc = 0x3dfb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3c4] = 2

EsoDoom.AotBlocks[0x3e3cc] = function(S)
        -- 0x0003e3cc LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e3d0 LW
        S.R10 = S.mem[(S.R3 + (248))] or 0
        -- 0x0003e3d4 LW
        S.R11 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003e3d8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003e3dc JAL
        S.R1 = 0x3e3e0
        S.pc = 0x3d1e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3cc] = 5

EsoDoom.AotBlocks[0x3e3e0] = function(S)
        -- 0x0003e3e0 SW
        S.mem[(S.R3 + (248))] = S.R10
        -- 0x0003e3e4 JAL
        S.pc = 0x3dfa8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3e0] = 2

EsoDoom.AotBlocks[0x3e3e8] = function(S)
        -- 0x0003e3e8 LW
        S.R13 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003e3ec LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e3f0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003e3f4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 4), 0xFFFFFFFF)
        -- 0x0003e3f8 JAL
        S.R1 = 0x3e3fc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3e8] = 5

EsoDoom.AotBlocks[0x3e3fc] = function(S)
        -- 0x0003e3fc SUB
        S.R13 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0003e400 LW
        S.R11 = S.mem[(S.R3 + (300))] or 0
        -- 0x0003e404 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003e408 SW
        S.mem[(S.R3 + (292))] = S.R13
        -- 0x0003e40c JAL
        S.R1 = 0x3e410
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3fc] = 5

EsoDoom.AotBlocks[0x3e410] = function(S)
        -- 0x0003e410 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e414 SW
        S.mem[(S.R3 + (284))] = S.R10
        -- 0x0003e418 JAL
        S.pc = 0x3dfa0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e410] = 3

EsoDoom.AotBlocks[0x3e41c] = function(S)
        -- 0x0003e41c LW
        S.R15 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003e420 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e424 SRAI
        S.R26 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003e428 JAL
        S.R1 = 0x3e42c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e41c] = 4

EsoDoom.AotBlocks[0x3e42c] = function(S)
        -- 0x0003e42c SUB
        S.R15 = BitAnd((S.R26 - S.R10), 0xFFFFFFFF)
        -- 0x0003e430 LW
        S.R11 = S.mem[(S.R3 + (304))] or 0
        -- 0x0003e434 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003e438 SW
        S.mem[(S.R3 + (296))] = S.R15
        -- 0x0003e43c JAL
        S.R1 = 0x3e440
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e42c] = 5

EsoDoom.AotBlocks[0x3e440] = function(S)
        -- 0x0003e440 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e444 LW
        S.R15 = S.mem[(S.R3 + (300))] or 0
        -- 0x0003e448 SW
        S.mem[(S.R3 + (288))] = S.R10
        -- 0x0003e44c JAL
        S.pc = 0x3df98
        return
end
EsoDoom.AotBlockInsnCounts[0x3e440] = 4

EsoDoom.AotBlocks[0x3e450] = function(S)
        -- 0x0003e450 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e454 JAL
        S.pc = 0x3de1c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e450] = 2

EsoDoom.AotBlocks[0x3e458] = function(S)
        -- 0x0003e458 LW
        S.R5 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003e45c ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003e460 LW
        S.R5 = S.mem[(S.R5 + (0))] or 0
        -- 0x0003e464 ADD
        S.R6 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x0003e468 SUB
        S.R6 = BitAnd((S.R6 - S.R14), 0xFFFFFFFF)
        -- 0x0003e46c SW
        S.mem[(S.R3 + (320))] = S.R6
        -- 0x0003e470 JAL
        S.pc = 0x3deb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e458] = 7

EsoDoom.AotBlocks[0x3e474] = function(S)
        -- 0x0003e474 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003e478 LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x0003e47c LH
        do local a = S.R12 + (12); local m = a % 4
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
        -- 0x0003e480 LW
        S.R11 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003e484 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003e488 LW
        S.R10 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003e48c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003e490 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003e494 BEQ
        if S.R10 == S.R11 then S.pc = 0x3e574 else S.pc = 0x3e498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e474] = 9

EsoDoom.AotBlocks[0x3e498] = function(S)
        -- 0x0003e498 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e49c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003e4a0 BEQ
        if S.R13 == S.R14 then S.pc = 0x3e558 else S.pc = 0x3e4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e498] = 3

EsoDoom.AotBlocks[0x3e4a4] = function(S)
        -- 0x0003e4a4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e510 else S.pc = 0x3e4a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4a4] = 1

EsoDoom.AotBlocks[0x3e4a8] = function(S)
        -- 0x0003e4a8 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003e4ac BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e520 else S.pc = 0x3e4b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4a8] = 2

EsoDoom.AotBlocks[0x3e4b0] = function(S)
        -- 0x0003e4b0 LUI
        S.R15 = 0x4a2000
        -- 0x0003e4b4 ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x0003e4b8 JAL
        S.pc = 0x3e518
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4b0] = 3

EsoDoom.AotBlocks[0x3e4bc] = function(S)
        -- 0x0003e4bc LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e4c0 LW
        S.R10 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e4c4 LUI
        S.R11 = 0x4a8000
        -- 0x0003e4c8 SLLI
        S.R18 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0003e4cc SUB
        S.R12 = BitAnd((S.R12 - S.R8), 0xFFFFFFFF)
        -- 0x0003e4d0 ADDI
        S.R11 = BitAnd((S.R11 + (-248)), 0xFFFFFFFF)
        -- 0x0003e4d4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003e4d8 ADD
        S.R11 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0003e4dc JAL
        S.R1 = 0x3e4e0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4bc] = 9

EsoDoom.AotBlocks[0x3e4e0] = function(S)
        -- 0x0003e4e0 LW
        S.R13 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e4e4 LW
        S.R11 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e4e8 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e4ec SUB
        S.R13 = BitAnd((S.R13 - S.R8), 0xFFFFFFFF)
        -- 0x0003e4f0 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e4f4 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0003e4f8 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x0003e4fc LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x0003e500 LW
        S.R12 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003e504 SW
        S.mem[(S.R3 + (244))] = S.R13
        -- 0x0003e508 SW
        S.mem[(S.R15 + (36))] = S.R11
        -- 0x0003e50c JAL
        S.pc = 0x3e264
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4e0] = 12

EsoDoom.AotBlocks[0x3e510] = function(S)
        -- 0x0003e510 LUI
        S.R15 = 0x4a1000
        -- 0x0003e514 ADDI
        S.R15 = BitAnd((S.R15 + (1604)), 0xFFFFFFFF)
        -- 0x0003e518 SW
        S.mem[(S.R3 + (264))] = S.R15
        -- 0x0003e51c JAL
        S.pc = 0x3e1a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e510] = 4

EsoDoom.AotBlocks[0x3e518] = function(S)
        -- 0x0003e518 SW
        S.mem[(S.R3 + (264))] = S.R15
        -- 0x0003e51c JAL
        S.pc = 0x3e1a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e518] = 2

EsoDoom.AotBlocks[0x3e520] = function(S)
        -- 0x0003e520 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003e524 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e528 LUI
        S.R13 = 0x4a1000
        -- 0x0003e52c ADDI
        S.R13 = BitAnd((S.R13 + (1604)), 0xFFFFFFFF)
        -- 0x0003e530 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003e534 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003e538 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003e53c SW
        S.mem[(S.R3 + (264))] = S.R15
        -- 0x0003e540 LW
        S.R15 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e544 LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003e548 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003e54c LW
        S.R11 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003e550 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003e554 JAL
        S.pc = 0x3dee4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e520] = 14

EsoDoom.AotBlocks[0x3e558] = function(S)
        -- 0x0003e558 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003e55c JAL
        S.pc = 0x3e4a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e558] = 2

EsoDoom.AotBlocks[0x3e560] = function(S)
        -- 0x0003e560 LH
        do local a = S.R12 + (8); local m = a % 4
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
        -- 0x0003e564 LH
        do local a = S.R17 + (8); local m = a % 4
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
        -- 0x0003e568 BNE
        if S.R20 ~= S.R11 then S.pc = 0x3e1d4 else S.pc = 0x3e56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e560] = 3

EsoDoom.AotBlocks[0x3e56c] = function(S)
        -- 0x0003e56c ADDI
        S.R11 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0003e570 JAL
        S.pc = 0x3e204
        return
end
EsoDoom.AotBlockInsnCounts[0x3e56c] = 2

EsoDoom.AotBlocks[0x3e574] = function(S)
        -- 0x0003e574 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003e578 JAL
        S.pc = 0x3e4a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e574] = 2

EsoDoom.AotBlocks[0x3e57c] = function(S)
        -- 0x0003e57c LUI
        S.R14 = 0x640000
        -- 0x0003e580 SW
        S.mem[(S.R3 + (392))] = S.R14
        -- 0x0003e584 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e57c] = 3

EsoDoom.AotBlocks[0x3e588] = function(S)
        -- 0x0003e588 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003e58c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003e590 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003e594 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003e598 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003e59c ADDI
        S.R15 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0003e5a0 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e5a4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e5a8 ADDI
        S.R16 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003e5ac ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003e5b0 BLTU
        if S.R15 < S.R11 then S.pc = 0x3e67c else S.pc = 0x3e5b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e588] = 11

EsoDoom.AotBlocks[0x3e5a0] = function(S)
        -- 0x0003e5a0 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e5a4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e5a8 ADDI
        S.R16 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003e5ac ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003e5b0 BLTU
        if S.R15 < S.R11 then S.pc = 0x3e67c else S.pc = 0x3e5b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5a0] = 5

EsoDoom.AotBlocks[0x3e5b4] = function(S)
        -- 0x0003e5b4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003e5b8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x3e694 else S.pc = 0x3e5bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5b4] = 2

EsoDoom.AotBlocks[0x3e5bc] = function(S)
        -- 0x0003e5bc LUI
        S.R10 = 0x6a000
        -- 0x0003e5c0 ADDI
        S.R10 = BitAnd((S.R10 + (-824)), 0xFFFFFFFF)
        -- 0x0003e5c4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e5c8 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0003e5cc JAL
        S.R1 = 0x3e5d0
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5bc] = 5

EsoDoom.AotBlocks[0x3e5d0] = function(S)
        -- 0x0003e5d0 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e5d4 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e5d8 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e5e0 else S.pc = 0x3e5dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5d0] = 3

EsoDoom.AotBlocks[0x3e5dc] = function(S)
        -- 0x0003e5dc SW
        S.mem[(S.R3 + (428))] = S.R9
        -- 0x0003e5e0 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0003e5e4 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e5e8 LUI
        S.R14 = 0x4c9000
        -- 0x0003e5ec SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e5f0 ADDI
        S.R14 = BitAnd((S.R14 + (896)), 0xFFFFFFFF)
        -- 0x0003e5f4 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e5f8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e5fc BEQ
        if S.R13 == S.R0 then S.pc = 0x3e77c else S.pc = 0x3e600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5dc] = 9

EsoDoom.AotBlocks[0x3e5e0] = function(S)
        -- 0x0003e5e0 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0003e5e4 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e5e8 LUI
        S.R14 = 0x4c9000
        -- 0x0003e5ec SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e5f0 ADDI
        S.R14 = BitAnd((S.R14 + (896)), 0xFFFFFFFF)
        -- 0x0003e5f4 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e5f8 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e5fc BEQ
        if S.R13 == S.R0 then S.pc = 0x3e77c else S.pc = 0x3e600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5e0] = 8

EsoDoom.AotBlocks[0x3e600] = function(S)
        -- 0x0003e600 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e604 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e608 ADDI
        S.R17 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0003e60c ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x0003e610 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003e614 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003e618 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e61c LH
        do local a = S.R12 + (4); local m = a % 4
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
        -- 0x0003e620 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e624 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e628 SW
        S.mem[(S.R13 + (0))] = S.R11
        -- 0x0003e62c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e630 BNE
        if S.R12 ~= S.R13 then S.pc = 0x3e748 else S.pc = 0x3e634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e600] = 13

EsoDoom.AotBlocks[0x3e634] = function(S)
        -- 0x0003e634 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e638 LW
        S.R12 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003e63c SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003e640 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e644 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e648 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003e64c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e650 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003e654 SB
        do local a = S.R15 + (20)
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
        -- 0x0003e658 SUB
        S.R8 = BitAnd((S.R8 - S.R12), 0xFFFFFFFF)
        -- 0x0003e65c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e660 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e664 SH
        do local a = S.R14 + (4)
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
        -- 0x0003e668 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003e66c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003e670 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003e674 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003e678 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e634] = 18

EsoDoom.AotBlocks[0x3e67c] = function(S)
        -- 0x0003e67c LUI
        S.R10 = 0x6a000
        -- 0x0003e680 ADDI
        S.R10 = BitAnd((S.R10 + (-824)), 0xFFFFFFFF)
        -- 0x0003e684 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e688 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0003e68c JAL
        S.R1 = 0x3e690
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3e67c] = 5

EsoDoom.AotBlocks[0x3e690] = function(S)
        -- 0x0003e690 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e694 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e698 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e6a0 else S.pc = 0x3e69c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e690] = 3

EsoDoom.AotBlocks[0x3e694] = function(S)
        -- 0x0003e694 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e698 BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e6a0 else S.pc = 0x3e69c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e694] = 2

EsoDoom.AotBlocks[0x3e69c] = function(S)
        -- 0x0003e69c SW
        S.mem[(S.R3 + (428))] = S.R9
        -- 0x0003e6a0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3e5e0 else S.pc = 0x3e6a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e69c] = 2

EsoDoom.AotBlocks[0x3e6a0] = function(S)
        -- 0x0003e6a0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3e5e0 else S.pc = 0x3e6a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6a0] = 1

EsoDoom.AotBlocks[0x3e6a4] = function(S)
        -- 0x0003e6a4 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0003e6a8 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e6ac LUI
        S.R14 = 0x4c9000
        -- 0x0003e6b0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e6b4 ADDI
        S.R14 = BitAnd((S.R14 + (896)), 0xFFFFFFFF)
        -- 0x0003e6b8 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e6bc LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e6c0 BEQ
        if S.R12 == S.R0 then S.pc = 0x3e7ac else S.pc = 0x3e6c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6a4] = 8

EsoDoom.AotBlocks[0x3e6c4] = function(S)
        -- 0x0003e6c4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e6c8 BEQ
        if S.R12 == S.R13 then S.pc = 0x3e7e0 else S.pc = 0x3e6cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6c4] = 2

EsoDoom.AotBlocks[0x3e6cc] = function(S)
        -- 0x0003e6cc LW
        S.R12 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003e6d0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R18, 0xff)
        -- 0x0003e6d4 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e6d8 SUB
        S.R12 = BitAnd((S.R8 - S.R12), 0xFFFFFFFF)
        -- 0x0003e6dc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e6e0 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0003e6e4 SLLI
        S.R13 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0003e6e8 SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0003e6ec ADD
        S.R17 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e6f0 ADDI
        S.R12 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003e6f4 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003e6f8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0003e6fc SW
        S.mem[(S.R17 + (0))] = S.R0
        -- 0x0003e700 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0003e704 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003e708 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003e70c SLLI
        S.R10 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003e710 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0003e714 SW
        S.mem[(S.R12 + (4))] = S.R11
        -- 0x0003e718 SW
        S.mem[(S.R12 + (8))] = S.R11
        -- 0x0003e71c SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0003e720 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e724 ADD
        S.R14 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003e728 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003e72c SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0003e730 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e734 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003e738 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003e73c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003e740 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003e744 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6cc] = 31

EsoDoom.AotBlocks[0x3e748] = function(S)
        -- 0x0003e748 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e74c LUI
        S.R10 = 0x6a000
        -- 0x0003e750 ADDI
        S.R13 = BitAnd((S.R16 + (48)), 0xFFFFFFFF)
        -- 0x0003e754 ADDI
        S.R10 = BitAnd((S.R10 + (-644)), 0xFFFFFFFF)
        -- 0x0003e758 ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e75c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003e760 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003e764 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0003e768 JAL
        S.R1 = 0x3e76c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3e748] = 9

EsoDoom.AotBlocks[0x3e76c] = function(S)
        -- 0x0003e76c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e770 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e774 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e778 JAL
        S.pc = 0x3e634
        return
end
EsoDoom.AotBlockInsnCounts[0x3e76c] = 4

EsoDoom.AotBlocks[0x3e778] = function(S)
        -- 0x0003e778 JAL
        S.pc = 0x3e634
        return
end
EsoDoom.AotBlockInsnCounts[0x3e778] = 1

EsoDoom.AotBlocks[0x3e77c] = function(S)
        -- 0x0003e77c LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e780 LUI
        S.R10 = 0x6a000
        -- 0x0003e784 ADDI
        S.R10 = BitAnd((S.R10 + (-712)), 0xFFFFFFFF)
        -- 0x0003e788 ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e78c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0003e790 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003e794 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e798 JAL
        S.R1 = 0x3e79c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3e77c] = 8

EsoDoom.AotBlocks[0x3e79c] = function(S)
        -- 0x0003e79c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e7a0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e7a4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e7a8 JAL
        S.pc = 0x3e600
        return
end
EsoDoom.AotBlockInsnCounts[0x3e79c] = 4

EsoDoom.AotBlocks[0x3e7ac] = function(S)
        -- 0x0003e7ac LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e7b0 LUI
        S.R10 = 0x6a000
        -- 0x0003e7b4 ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e7b8 ADDI
        S.R10 = BitAnd((S.R10 + (-768)), 0xFFFFFFFF)
        -- 0x0003e7bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003e7c0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003e7c4 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0003e7c8 JAL
        S.R1 = 0x3e7cc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3e7ac] = 8

EsoDoom.AotBlocks[0x3e7cc] = function(S)
        -- 0x0003e7cc LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e7d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e7d4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e7d8 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e7dc JAL
        S.pc = 0x3e6c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e7cc] = 5

EsoDoom.AotBlocks[0x3e7e0] = function(S)
        -- 0x0003e7e0 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e7e4 LUI
        S.R10 = 0x6a000
        -- 0x0003e7e8 ADDI
        S.R10 = BitAnd((S.R10 + (-712)), 0xFFFFFFFF)
        -- 0x0003e7ec ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e7f0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003e7f4 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e7f8 JAL
        S.R1 = 0x3e7fc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3e7e0] = 7

EsoDoom.AotBlocks[0x3e7fc] = function(S)
        -- 0x0003e7fc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e800 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e804 JAL
        S.pc = 0x3e6cc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e7fc] = 3

EsoDoom.AotBlocks[0x3e808] = function(S)
        -- 0x0003e808 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003e80c BEQ
        if S.R15 == S.R0 then S.pc = 0x3ebc0 else S.pc = 0x3e810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e808] = 2

EsoDoom.AotBlocks[0x3e810] = function(S)
        -- 0x0003e810 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0003e814 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003e818 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0003e81c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e820 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003e824 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003e828 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3e820 else S.pc = 0x3e82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e810] = 7

EsoDoom.AotBlocks[0x3e820] = function(S)
        -- 0x0003e820 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003e824 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003e828 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3e820 else S.pc = 0x3e82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e820] = 3

EsoDoom.AotBlocks[0x3e82c] = function(S)
        -- 0x0003e82c SUB
        S.R14 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003e830 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0003e834 SW
        S.mem[(S.R3 + (432))] = S.R13
        -- 0x0003e838 BEQ
        if S.R10 == S.R15 then S.pc = 0x3eaf8 else S.pc = 0x3e83c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e82c] = 4

EsoDoom.AotBlocks[0x3e83c] = function(S)
        -- 0x0003e83c SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0003e840 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e844 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e848 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e84c SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003e850 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0003e854 JAL
        S.R1 = 0x3e858
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3e83c] = 7

EsoDoom.AotBlocks[0x3e858] = function(S)
        -- 0x0003e858 LW
        S.R8 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003e85c SW
        S.mem[(S.R3 + (436))] = S.R10
        -- 0x0003e860 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ebc8 else S.pc = 0x3e864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e858] = 3

EsoDoom.AotBlocks[0x3e864] = function(S)
        -- 0x0003e864 LW
        S.R12 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003e868 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0003e86c SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0003e870 LW
        S.R21 = S.mem[(S.R3 + (0))] or 0
        -- 0x0003e874 LUI
        S.R14 = 0x6a000
        -- 0x0003e878 LUI
        S.R15 = 0x6a000
        -- 0x0003e87c SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003e880 ADDI
        S.R14 = BitAnd((S.R14 + (-524)), 0xFFFFFFFF)
        -- 0x0003e884 ADDI
        S.R15 = BitAnd((S.R15 + (-580)), 0xFFFFFFFF)
        -- 0x0003e888 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0003e88c SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0003e890 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0003e894 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0003e898 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0003e89c SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0003e8a0 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0003e8a4 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0003e8a8 SW
        S.mem[(S.R2 + (24))] = S.R12
        -- 0x0003e8ac SW
        S.mem[(S.R2 + (0))] = S.R24
        -- 0x0003e8b0 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0003e8b4 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0003e8b8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003e8bc ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e8c0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0003e8c4 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e8c8 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e8cc LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003e8d0 ADDI
        S.R12 = BitAnd((S.R0 + (812)), 0xFFFFFFFF)
        -- 0x0003e8d4 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e8d8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e8dc LUI
        S.R15 = 0x4c9000
        -- 0x0003e8e0 ADDI
        S.R10 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003e8e4 SW
        S.mem[(S.R3 + (424))] = S.R14
        -- 0x0003e8e8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e8ec JAL
        S.R1 = 0x3e8f0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e864] = 35

EsoDoom.AotBlocks[0x3e8cc] = function(S)
        -- 0x0003e8cc LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003e8d0 ADDI
        S.R12 = BitAnd((S.R0 + (812)), 0xFFFFFFFF)
        -- 0x0003e8d4 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e8d8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e8dc LUI
        S.R15 = 0x4c9000
        -- 0x0003e8e0 ADDI
        S.R10 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003e8e4 SW
        S.mem[(S.R3 + (424))] = S.R14
        -- 0x0003e8e8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e8ec JAL
        S.R1 = 0x3e8f0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8cc] = 9

EsoDoom.AotBlocks[0x3e8d0] = function(S)
        -- 0x0003e8d0 ADDI
        S.R12 = BitAnd((S.R0 + (812)), 0xFFFFFFFF)
        -- 0x0003e8d4 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e8d8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e8dc LUI
        S.R15 = 0x4c9000
        -- 0x0003e8e0 ADDI
        S.R10 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003e8e4 SW
        S.mem[(S.R3 + (424))] = S.R14
        -- 0x0003e8e8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e8ec JAL
        S.R1 = 0x3e8f0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8d0] = 8

EsoDoom.AotBlocks[0x3e8f0] = function(S)
        -- 0x0003e8f0 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003e8f4 SW
        S.mem[(S.R3 + (428))] = S.R18
        -- 0x0003e8f8 BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3eb0c else S.pc = 0x3e8fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8f0] = 3

EsoDoom.AotBlocks[0x3e8fc] = function(S)
        -- 0x0003e8fc LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e900 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003e904 SLLI
        S.R9 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003e908 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e90c JAL
        S.pc = 0x3e93c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8fc] = 5

EsoDoom.AotBlocks[0x3e910] = function(S)
        -- 0x0003e910 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e914 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e918 JAL
        S.R1 = 0x3e91c
        S.pc = 0x3e588
        return
end
EsoDoom.AotBlockInsnCounts[0x3e910] = 3

EsoDoom.AotBlocks[0x3e91c] = function(S)
        -- 0x0003e91c LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003e920 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003e924 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003e928 BNE
        if S.R11 ~= S.R0 then S.pc = 0x3e9a0 else S.pc = 0x3e92c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e91c] = 4

EsoDoom.AotBlocks[0x3e92c] = function(S)
        -- 0x0003e92c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003e930 BLT
        do local a = S.R21; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e9c0 else S.pc = 0x3e934 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e92c] = 2

EsoDoom.AotBlocks[0x3e934] = function(S)
        -- 0x0003e934 LW
        S.R14 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e938 ADDI
        S.R9 = BitAnd((S.R9 + (28)), 0xFFFFFFFF)
        -- 0x0003e93c LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003e940 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003e944 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0003e948 ADD
        S.R24 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003e94c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003e950 JAL
        S.R1 = 0x3e954
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e934] = 8

EsoDoom.AotBlocks[0x3e93c] = function(S)
        -- 0x0003e93c LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003e940 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003e944 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0003e948 ADD
        S.R24 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003e94c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003e950 JAL
        S.R1 = 0x3e954
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e93c] = 6

EsoDoom.AotBlocks[0x3e954] = function(S)
        -- 0x0003e954 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3e92c else S.pc = 0x3e958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e954] = 1

EsoDoom.AotBlocks[0x3e958] = function(S)
        -- 0x0003e958 LBU
        do local a = S.R24 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003e95c LBU
        do local a = S.R24 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003e960 LW
        S.R14 = S.mem[(S.R3 + (-1164))] or 0
        -- 0x0003e964 ADDI
        S.R11 = BitAnd((S.R11 + (-65)), 0xFFFFFFFF)
        -- 0x0003e968 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0003e96c BEQ
        if S.R14 == S.R0 then S.pc = 0x3e910 else S.pc = 0x3e970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e958] = 6

EsoDoom.AotBlocks[0x3e970] = function(S)
        -- 0x0003e970 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003e974 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0003e978 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x0003e97c JAL
        S.R1 = 0x3e980
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e970] = 4

EsoDoom.AotBlocks[0x3e980] = function(S)
        -- 0x0003e980 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e984 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e988 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e98c JAL
        S.R1 = 0x3e990
        S.pc = 0x3e588
        return
end
EsoDoom.AotBlockInsnCounts[0x3e980] = 4

EsoDoom.AotBlocks[0x3e990] = function(S)
        -- 0x0003e990 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003e994 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003e998 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003e99c BEQ
        if S.R11 == S.R0 then S.pc = 0x3e92c else S.pc = 0x3e9a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e990] = 4

EsoDoom.AotBlocks[0x3e9a0] = function(S)
        -- 0x0003e9a0 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003e9a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e9a8 ADDI
        S.R11 = BitAnd((S.R11 + (-65)), 0xFFFFFFFF)
        -- 0x0003e9ac ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e9b0 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0003e9b4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003e9b8 JAL
        S.R1 = 0x3e9bc
        S.pc = 0x3e588
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9a0] = 7

EsoDoom.AotBlocks[0x3e9bc] = function(S)
        -- 0x0003e9bc BGE
        do local a = S.R21; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e934 else S.pc = 0x3e9c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9bc] = 1

EsoDoom.AotBlocks[0x3e9c0] = function(S)
        -- 0x0003e9c0 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e9c4 BEQ
        if S.R14 == S.R18 then S.pc = 0x3eb08 else S.pc = 0x3e9c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9c0] = 2

EsoDoom.AotBlocks[0x3e9c8] = function(S)
        -- 0x0003e9c8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003e9cc SW
        S.mem[(S.R3 + (428))] = S.R14
        -- 0x0003e9d0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ea58 else S.pc = 0x3e9d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9c8] = 3

EsoDoom.AotBlocks[0x3e9d4] = function(S)
        -- 0x0003e9d4 LUI
        S.R15 = 0x4c9000
        -- 0x0003e9d8 ADDI
        S.R8 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003e9dc ADDI
        S.R9 = BitAnd((S.R0 + (65)), 0xFFFFFFFF)
        -- 0x0003e9e0 JAL
        S.pc = 0x3ea3c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9d4] = 4

EsoDoom.AotBlocks[0x3e9e4] = function(S)
        -- 0x0003e9e4 BNE
        if S.R15 ~= S.R26 then S.pc = 0x3ea2c else S.pc = 0x3e9e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9e4] = 1

EsoDoom.AotBlocks[0x3e9e8] = function(S)
        -- 0x0003e9e8 LH
        do local a = S.R8 + (4); local m = a % 4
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
        -- 0x0003e9ec BEQ
        if S.R15 == S.R18 then S.pc = 0x3ebac else S.pc = 0x3e9f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9e8] = 2

EsoDoom.AotBlocks[0x3e9f0] = function(S)
        -- 0x0003e9f0 LH
        do local a = S.R8 + (6); local m = a % 4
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
        -- 0x0003e9f4 BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb98 else S.pc = 0x3e9f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9f0] = 2

EsoDoom.AotBlocks[0x3e9f8] = function(S)
        -- 0x0003e9f8 LH
        do local a = S.R8 + (8); local m = a % 4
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
        -- 0x0003e9fc BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb84 else S.pc = 0x3ea00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9f8] = 2

EsoDoom.AotBlocks[0x3ea00] = function(S)
        -- 0x0003ea00 LH
        do local a = S.R8 + (10); local m = a % 4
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
        -- 0x0003ea04 BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb70 else S.pc = 0x3ea08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea00] = 2

EsoDoom.AotBlocks[0x3ea08] = function(S)
        -- 0x0003ea08 LH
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
        -- 0x0003ea0c BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb5c else S.pc = 0x3ea10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea08] = 2

EsoDoom.AotBlocks[0x3ea10] = function(S)
        -- 0x0003ea10 LH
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
        -- 0x0003ea14 BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb48 else S.pc = 0x3ea18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea10] = 2

EsoDoom.AotBlocks[0x3ea18] = function(S)
        -- 0x0003ea18 LH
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
        -- 0x0003ea1c BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb34 else S.pc = 0x3ea20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea18] = 2

EsoDoom.AotBlocks[0x3ea20] = function(S)
        -- 0x0003ea20 LH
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
        -- 0x0003ea24 BEQ
        if S.R15 == S.R18 then S.pc = 0x3eb1c else S.pc = 0x3ea28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea20] = 2

EsoDoom.AotBlocks[0x3ea28] = function(S)
        -- 0x0003ea28 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003ea2c ADDI
        S.R15 = BitAnd((S.R9 + (-64)), 0xFFFFFFFF)
        -- 0x0003ea30 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003ea34 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ea58 else S.pc = 0x3ea38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea28] = 4

EsoDoom.AotBlocks[0x3ea2c] = function(S)
        -- 0x0003ea2c ADDI
        S.R15 = BitAnd((S.R9 + (-64)), 0xFFFFFFFF)
        -- 0x0003ea30 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003ea34 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ea58 else S.pc = 0x3ea38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea2c] = 3

EsoDoom.AotBlocks[0x3ea38] = function(S)
        -- 0x0003ea38 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003ea3c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003ea40 BNE
        if S.R15 ~= S.R18 then S.pc = 0x3e9e4 else S.pc = 0x3ea44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea38] = 3

EsoDoom.AotBlocks[0x3ea3c] = function(S)
        -- 0x0003ea3c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003ea40 BNE
        if S.R15 ~= S.R18 then S.pc = 0x3e9e4 else S.pc = 0x3ea44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea3c] = 2

EsoDoom.AotBlocks[0x3ea44] = function(S)
        -- 0x0003ea44 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ea48 LW
        S.R10 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ea4c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ea50 JAL
        S.R1 = 0x3ea54
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea44] = 4

EsoDoom.AotBlocks[0x3ea54] = function(S)
        -- 0x0003ea54 JAL
        S.pc = 0x3ea28
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea54] = 1

EsoDoom.AotBlocks[0x3ea58] = function(S)
        -- 0x0003ea58 LW
        S.R8 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003ea5c SLLI
        S.R10 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0003ea60 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003ea64 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x0003ea68 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0003ea6c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ea70 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ea74 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003ea78 JAL
        S.R1 = 0x3ea7c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea58] = 9

EsoDoom.AotBlocks[0x3ea7c] = function(S)
        -- 0x0003ea7c LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003ea80 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003ea84 SW
        S.mem[(S.R8 + (4))] = S.R10
        -- 0x0003ea88 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0003ea8c LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003ea90 SLLI
        S.R12 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0003ea94 LUI
        S.R13 = 0x4c9000
        -- 0x0003ea98 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0003ea9c ADDI
        S.R11 = BitAnd((S.R13 + (896)), 0xFFFFFFFF)
        -- 0x0003eaa0 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003eaa4 JAL
        S.R1 = 0x3eaa8
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea7c] = 11

EsoDoom.AotBlocks[0x3eaa8] = function(S)
        -- 0x0003eaa8 LW
        S.R8 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003eaac LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003eab0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003eab4 ADDI
        S.R25 = BitAnd((S.R25 + (8)), 0xFFFFFFFF)
        -- 0x0003eab8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003eabc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003eac0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0003eac4 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0003eac8 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e8cc else S.pc = 0x3eacc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaa8] = 9

EsoDoom.AotBlocks[0x3eaac] = function(S)
        -- 0x0003eaac LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003eab0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003eab4 ADDI
        S.R25 = BitAnd((S.R25 + (8)), 0xFFFFFFFF)
        -- 0x0003eab8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003eabc ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003eac0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0003eac4 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0003eac8 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e8cc else S.pc = 0x3eacc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaac] = 8

EsoDoom.AotBlocks[0x3eacc] = function(S)
        -- 0x0003eacc LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003ead0 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003ead4 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003ead8 LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003eadc LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003eae0 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003eae4 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003eae8 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003eaec LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003eaf0 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003eaf4 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003eaf8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003eafc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003eb00 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003eb04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eacc] = 15

EsoDoom.AotBlocks[0x3eaf8] = function(S)
        -- 0x0003eaf8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003eafc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003eb00 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003eb04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaf8] = 4

EsoDoom.AotBlocks[0x3eb08] = function(S)
        -- 0x0003eb08 LW
        S.R8 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003eb0c LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003eb10 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0003eb14 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003eb18 JAL
        S.pc = 0x3eaac
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb08] = 5

EsoDoom.AotBlocks[0x3eb0c] = function(S)
        -- 0x0003eb0c LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003eb10 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0003eb14 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003eb18 JAL
        S.pc = 0x3eaac
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb0c] = 4

EsoDoom.AotBlocks[0x3eb1c] = function(S)
        -- 0x0003eb1c LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb20 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eb24 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb28 JAL
        S.R1 = 0x3eb2c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb1c] = 4

EsoDoom.AotBlocks[0x3eb2c] = function(S)
        -- 0x0003eb2c LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003eb30 JAL
        S.pc = 0x3ea2c
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb2c] = 2

EsoDoom.AotBlocks[0x3eb34] = function(S)
        -- 0x0003eb34 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb38 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eb3c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb40 JAL
        S.R1 = 0x3eb44
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb34] = 4

EsoDoom.AotBlocks[0x3eb44] = function(S)
        -- 0x0003eb44 JAL
        S.pc = 0x3ea20
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb44] = 1

EsoDoom.AotBlocks[0x3eb48] = function(S)
        -- 0x0003eb48 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb4c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eb50 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb54 JAL
        S.R1 = 0x3eb58
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb48] = 4

EsoDoom.AotBlocks[0x3eb58] = function(S)
        -- 0x0003eb58 JAL
        S.pc = 0x3ea18
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb58] = 1

EsoDoom.AotBlocks[0x3eb5c] = function(S)
        -- 0x0003eb5c LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb60 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eb64 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb68 JAL
        S.R1 = 0x3eb6c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb5c] = 4

EsoDoom.AotBlocks[0x3eb6c] = function(S)
        -- 0x0003eb6c JAL
        S.pc = 0x3ea10
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb6c] = 1

EsoDoom.AotBlocks[0x3eb70] = function(S)
        -- 0x0003eb70 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb74 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eb78 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb7c JAL
        S.R1 = 0x3eb80
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb70] = 4

EsoDoom.AotBlocks[0x3eb80] = function(S)
        -- 0x0003eb80 JAL
        S.pc = 0x3ea08
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb80] = 1

EsoDoom.AotBlocks[0x3eb84] = function(S)
        -- 0x0003eb84 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb88 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eb8c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb90 JAL
        S.R1 = 0x3eb94
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb84] = 4

EsoDoom.AotBlocks[0x3eb94] = function(S)
        -- 0x0003eb94 JAL
        S.pc = 0x3ea00
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb94] = 1

EsoDoom.AotBlocks[0x3eb98] = function(S)
        -- 0x0003eb98 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb9c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003eba0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eba4 JAL
        S.R1 = 0x3eba8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb98] = 4

EsoDoom.AotBlocks[0x3eba8] = function(S)
        -- 0x0003eba8 JAL
        S.pc = 0x3e9f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3eba8] = 1

EsoDoom.AotBlocks[0x3ebac] = function(S)
        -- 0x0003ebac LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ebb0 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ebb4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ebb8 JAL
        S.R1 = 0x3ebbc
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebac] = 4

EsoDoom.AotBlocks[0x3ebbc] = function(S)
        -- 0x0003ebbc JAL
        S.pc = 0x3e9f0
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebbc] = 1

EsoDoom.AotBlocks[0x3ebc0] = function(S)
        -- 0x0003ebc0 SW
        S.mem[(S.R3 + (432))] = S.R0
        -- 0x0003ebc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebc0] = 2

EsoDoom.AotBlocks[0x3ebc8] = function(S)
        -- 0x0003ebc8 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003ebcc LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ebd0 JAL
        S.pc = 0x3eaf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebc8] = 3

EsoDoom.AotBlocks[0x3ebd4] = function(S)
        -- 0x0003ebd4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003ebd8 LUI
        S.R15 = 0x4ca000
        -- 0x0003ebdc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003ebe0 ADDI
        S.R12 = BitAnd((S.R0 + (640)), 0xFFFFFFFF)
        -- 0x0003ebe4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ebe8 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003ebec ADDI
        S.R10 = BitAnd((S.R15 + (-1748)), 0xFFFFFFFF)
        -- 0x0003ebf0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ebf4 JAL
        S.R1 = 0x3ebf8
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebd4] = 9

EsoDoom.AotBlocks[0x3ebf8] = function(S)
        -- 0x0003ebf8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ebfc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ec00 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec04 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ec08 JAL
        S.pc = 0x3e808
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebf8] = 5

EsoDoom.AotBlocks[0x3ec0c] = function(S)
        -- 0x0003ec0c LUI
        S.R15 = 0x4c7000
        -- 0x0003ec10 ADDI
        S.R15 = BitAnd((S.R15 + (1408)), 0xFFFFFFFF)
        -- 0x0003ec14 SW
        S.mem[(S.R3 + (420))] = S.R15
        -- 0x0003ec18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec0c] = 4

EsoDoom.AotBlocks[0x3ec1c] = function(S)
        -- 0x0003ec1c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003ec20 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003ec24 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003ec28 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003ec2c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ec30 ADDI
        S.R23 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003ec34 LW
        S.R22 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003ec38 BEQ
        if S.R14 == S.R23 then S.pc = 0x3ed3c else S.pc = 0x3ec3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec1c] = 8

EsoDoom.AotBlocks[0x3ec3c] = function(S)
        -- 0x0003ec3c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003ec40 LUI
        S.R21 = 0x10000
        -- 0x0003ec44 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003ec48 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003ec4c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003ec50 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003ec54 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003ec58 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003ec5c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003ec60 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003ec64 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0003ec68 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ec6c ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0003ec70 LW
        S.R6 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003ec74 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ec78 LW
        S.R30 = S.mem[(S.R3 + (404))] or 0
        -- 0x0003ec7c MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ec80 ADDI
        S.R28 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003ec84 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003ec88 SUB
        S.R13 = BitAnd((S.R22 - S.R14), 0xFFFFFFFF)
        -- 0x0003ec8c LW
        S.R14 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003ec90 LW
        S.R29 = S.mem[(S.R3 + (416))] or 0
        -- 0x0003ec94 LW
        S.R11 = S.mem[(S.R3 + (412))] or 0
        -- 0x0003ec98 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003ec9c ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x0003eca0 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003eca4 MUL
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003eca8 ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003ecac LH
        do local a = S.R29 + (0); local m = a % 4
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
        -- 0x0003ecb0 ADD
        S.R14 = BitAnd((S.R12 + S.R21), 0xFFFFFFFF)
        -- 0x0003ecb4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ecb8 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003ecbc ADDI
        S.R10 = BitAnd((S.R8 + (3)), 0xFFFFFFFF)
        -- 0x0003ecc0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003ecc4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003ecc8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003eccc SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003ecd0 BLT
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ecdc else S.pc = 0x3ecd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec3c] = 38

EsoDoom.AotBlocks[0x3ec70] = function(S)
        -- 0x0003ec70 LW
        S.R6 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003ec74 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ec78 LW
        S.R30 = S.mem[(S.R3 + (404))] or 0
        -- 0x0003ec7c MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ec80 ADDI
        S.R28 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003ec84 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003ec88 SUB
        S.R13 = BitAnd((S.R22 - S.R14), 0xFFFFFFFF)
        -- 0x0003ec8c LW
        S.R14 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003ec90 LW
        S.R29 = S.mem[(S.R3 + (416))] or 0
        -- 0x0003ec94 LW
        S.R11 = S.mem[(S.R3 + (412))] or 0
        -- 0x0003ec98 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003ec9c ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x0003eca0 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003eca4 MUL
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003eca8 ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003ecac LH
        do local a = S.R29 + (0); local m = a % 4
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
        -- 0x0003ecb0 ADD
        S.R14 = BitAnd((S.R12 + S.R21), 0xFFFFFFFF)
        -- 0x0003ecb4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ecb8 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003ecbc ADDI
        S.R10 = BitAnd((S.R8 + (3)), 0xFFFFFFFF)
        -- 0x0003ecc0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003ecc4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003ecc8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003eccc SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003ecd0 BLT
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ecdc else S.pc = 0x3ecd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec70] = 25

EsoDoom.AotBlocks[0x3ecd4] = function(S)
        -- 0x0003ecd4 ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0003ecd8 SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003ecdc LH
        do local a = S.R11 + (0); local m = a % 4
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
        -- 0x0003ece0 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ecec else S.pc = 0x3ece4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecd4] = 4

EsoDoom.AotBlocks[0x3ecdc] = function(S)
        -- 0x0003ecdc LH
        do local a = S.R11 + (0); local m = a % 4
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
        -- 0x0003ece0 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ecec else S.pc = 0x3ece4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecdc] = 2

EsoDoom.AotBlocks[0x3ece4] = function(S)
        -- 0x0003ece4 ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003ece8 SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003ecec BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ed54 else S.pc = 0x3ecf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ece4] = 3

EsoDoom.AotBlocks[0x3ecec] = function(S)
        -- 0x0003ecec BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ed54 else S.pc = 0x3ecf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecec] = 1

EsoDoom.AotBlocks[0x3ecf0] = function(S)
        -- 0x0003ecf0 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003ecf4 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003ecf8 SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003ecfc JALR
        do local t = S.R15 + (0); S.R1 = 0x3ed00; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecf0] = 4

EsoDoom.AotBlocks[0x3ed14] = function(S)
        -- 0x0003ed14 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003ed18 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003ed1c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003ed20 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ed24 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ed28 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003ed2c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003ed30 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ed34 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003ed38 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ed3c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003ed40 SW
        S.mem[(S.R3 + (72))] = S.R22
        -- 0x0003ed44 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ed48 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003ed4c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003ed50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed14] = 16

EsoDoom.AotBlocks[0x3ed3c] = function(S)
        -- 0x0003ed3c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003ed40 SW
        S.mem[(S.R3 + (72))] = S.R22
        -- 0x0003ed44 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ed48 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003ed4c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003ed50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed3c] = 6

EsoDoom.AotBlocks[0x3ed54] = function(S)
        -- 0x0003ed54 ADD
        S.R8 = BitAnd((S.R8 + S.R28), 0xFFFFFFFF)
        -- 0x0003ed58 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ed5c BNE
        if S.R14 ~= S.R23 then S.pc = 0x3ec70 else S.pc = 0x3ed60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed54] = 3

EsoDoom.AotBlocks[0x3ed60] = function(S)
        -- 0x0003ed60 JAL
        S.pc = 0x3ed14
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed60] = 1

EsoDoom.AotBlocks[0x3ed64] = function(S)
        -- 0x0003ed64 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003ed68 LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003ed6c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003ed70 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ed74 LW
        S.R10 = S.mem[(S.R10 + (48))] or 0
        -- 0x0003ed78 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ed7c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003ed80 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003ed84 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003ed88 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003ed8c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003ed90 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003ed94 JAL
        S.R1 = 0x3ed98
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed64] = 13

EsoDoom.AotBlocks[0x3ed98] = function(S)
        -- 0x0003ed98 LW
        S.R15 = S.mem[(S.R18 + (52))] or 0
        -- 0x0003ed9c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003eda0 SW
        S.mem[(S.R3 + (92))] = S.R15
        -- 0x0003eda4 BEQ
        if S.R15 == S.R0 then S.pc = 0x3eea8 else S.pc = 0x3eda8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed98] = 4

EsoDoom.AotBlocks[0x3eda8] = function(S)
        -- 0x0003eda8 LW
        S.R15 = S.mem[(S.R18 + (56))] or 0
        -- 0x0003edac SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 26), 0xFFFFFFFF)
        -- 0x0003edb0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0003edb4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3ee84 else S.pc = 0x3edb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eda8] = 4

EsoDoom.AotBlocks[0x3edb8] = function(S)
        -- 0x0003edb8 LW
        S.R15 = S.mem[(S.R18 + (40))] or 0
        -- 0x0003edbc BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3edc4 else S.pc = 0x3edc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edb8] = 2

EsoDoom.AotBlocks[0x3edc0] = function(S)
        -- 0x0003edc0 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003edc4 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003edc8 LW
        S.R10 = S.mem[(S.R18 + (44))] or 0
        -- 0x0003edcc LW
        S.R11 = S.mem[(S.R18 + (36))] or 0
        -- 0x0003edd0 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0003edd4 LW
        S.R20 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003edd8 SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003eddc SW
        S.mem[(S.R3 + (408))] = S.R11
        -- 0x0003ede0 LW
        S.R19 = S.mem[(S.R18 + (32))] or 0
        -- 0x0003ede4 SW
        S.mem[(S.R3 + (72))] = S.R10
        -- 0x0003ede8 JAL
        S.R1 = 0x3edec
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3edc0] = 11

EsoDoom.AotBlocks[0x3edc4] = function(S)
        -- 0x0003edc4 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003edc8 LW
        S.R10 = S.mem[(S.R18 + (44))] or 0
        -- 0x0003edcc LW
        S.R11 = S.mem[(S.R18 + (36))] or 0
        -- 0x0003edd0 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0003edd4 LW
        S.R20 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003edd8 SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003eddc SW
        S.mem[(S.R3 + (408))] = S.R11
        -- 0x0003ede0 LW
        S.R19 = S.mem[(S.R18 + (32))] or 0
        -- 0x0003ede4 SW
        S.mem[(S.R3 + (72))] = S.R10
        -- 0x0003ede8 JAL
        S.R1 = 0x3edec
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3edc4] = 10

EsoDoom.AotBlocks[0x3edec] = function(S)
        -- 0x0003edec LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x0003edf0 LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003edf4 SUB
        S.R10 = BitAnd((S.R20 - S.R10), 0xFFFFFFFF)
        -- 0x0003edf8 SW
        S.mem[(S.R3 + (404))] = S.R10
        -- 0x0003edfc SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003ee00 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ee5c else S.pc = 0x3ee04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edec] = 6

EsoDoom.AotBlocks[0x3ee04] = function(S)
        -- 0x0003ee04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0003ee08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003ee0c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003ee10 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ee14 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ee18 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ee1c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ee20 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0003ee24 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0003ee28 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003ee2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003ee30 SLLI
        S.R10 = BitAnd((S.R10 * 16777216), 0xFFFFFFFF)
        -- 0x0003ee34 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003ee38 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003ee3c JAL
        S.R1 = 0x3ee40
        S.pc = 0x3ec1c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee04] = 15

EsoDoom.AotBlocks[0x3ee40] = function(S)
        -- 0x0003ee40 LW
        S.R15 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003ee44 LW
        S.R13 = S.mem[(S.R18 + (40))] or 0
        -- 0x0003ee48 LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003ee4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ee50 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003ee54 ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x0003ee58 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ee04 else S.pc = 0x3ee5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee40] = 7

EsoDoom.AotBlocks[0x3ee5c] = function(S)
        -- 0x0003ee5c LW
        S.R15 = S.mem[(S.R3 + (144))] or 0
        -- 0x0003ee60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ee64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003ee68 SW
        S.mem[(S.R3 + (148))] = S.R15
        -- 0x0003ee6c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003ee70 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ee74 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ee78 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ee7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003ee80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee5c] = 10

EsoDoom.AotBlocks[0x3ee84] = function(S)
        -- 0x0003ee84 LW
        S.R14 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003ee88 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 18), 0xFFFFFFFF)
        -- 0x0003ee8c LW
        S.R13 = S.mem[(S.R3 + (136))] or 0
        -- 0x0003ee90 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x300)
        -- 0x0003ee94 ADDI
        S.R15 = BitAnd((S.R15 + (-256)), 0xFFFFFFFF)
        -- 0x0003ee98 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003ee9c SW
        S.mem[(S.R3 + (60))] = S.R15
        -- 0x0003eea0 SW
        S.mem[(S.R3 + (148))] = S.R13
        -- 0x0003eea4 JAL
        S.pc = 0x3edb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee84] = 9

EsoDoom.AotBlocks[0x3eea8] = function(S)
        -- 0x0003eea8 LW
        S.R15 = S.mem[(S.R3 + (140))] or 0
        -- 0x0003eeac SW
        S.mem[(S.R3 + (148))] = S.R15
        -- 0x0003eeb0 JAL
        S.pc = 0x3edb8
        return
end
EsoDoom.AotBlockInsnCounts[0x3eea8] = 3

EsoDoom.AotBlocks[0x3eeb4] = function(S)
        -- 0x0003eeb4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003eeb8 LW
        S.R14 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003eebc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003eec0 LW
        S.R18 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003eec4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003eec8 LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003eecc LW
        S.R11 = S.mem[(S.R3 + (172))] or 0
        -- 0x0003eed0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003eed4 LW
        S.R9 = S.mem[(S.R10 + (16))] or 0
        -- 0x0003eed8 SUB
        S.R18 = BitAnd((S.R18 - S.R14), 0xFFFFFFFF)
        -- 0x0003eedc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003eee0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003eee4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003eee8 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0003eeec SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003eef0 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003eef4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003eef8 JAL
        S.R1 = 0x3eefc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3eeb4] = 18

EsoDoom.AotBlocks[0x3eefc] = function(S)
        -- 0x0003eefc LW
        S.R11 = S.mem[(S.R3 + (168))] or 0
        -- 0x0003ef00 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ef04 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ef08 JAL
        S.R1 = 0x3ef0c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3eefc] = 4

EsoDoom.AotBlocks[0x3ef0c] = function(S)
        -- 0x0003ef0c ADD
        S.R15 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0003ef10 LUI
        S.R14 = 0x40000
        -- 0x0003ef14 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ef3c else S.pc = 0x3ef18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef0c] = 3

EsoDoom.AotBlocks[0x3ef18] = function(S)
        -- 0x0003ef18 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ef1c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ef20 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003ef24 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003ef28 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ef2c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003ef30 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ef34 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003ef38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef18] = 9

EsoDoom.AotBlocks[0x3ef3c] = function(S)
        -- 0x0003ef3c LW
        S.R10 = S.mem[(S.R3 + (200))] or 0
        -- 0x0003ef40 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003ef44 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003ef48 JAL
        S.R1 = 0x3ef4c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef3c] = 4

EsoDoom.AotBlocks[0x3ef4c] = function(S)
        -- 0x0003ef4c LW
        S.R11 = S.mem[(S.R3 + (168))] or 0
        -- 0x0003ef50 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ef54 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003ef58 JAL
        S.R1 = 0x3ef5c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef4c] = 4

EsoDoom.AotBlocks[0x3ef5c] = function(S)
        -- 0x0003ef5c LW
        S.R11 = S.mem[(S.R3 + (172))] or 0
        -- 0x0003ef60 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ef64 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ef68 JAL
        S.R1 = 0x3ef6c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef5c] = 4

EsoDoom.AotBlocks[0x3ef6c] = function(S)
        -- 0x0003ef6c SUB
        S.R9 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0003ef70 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ef74 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ef78 BGE
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ef80 else S.pc = 0x3ef7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef6c] = 4

EsoDoom.AotBlocks[0x3ef7c] = function(S)
        -- 0x0003ef7c SUB
        S.R14 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x0003ef80 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003ef84 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ef18 else S.pc = 0x3ef88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef7c] = 3

EsoDoom.AotBlocks[0x3ef80] = function(S)
        -- 0x0003ef80 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003ef84 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ef18 else S.pc = 0x3ef88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef80] = 2

EsoDoom.AotBlocks[0x3ef88] = function(S)
        -- 0x0003ef88 LW
        S.R13 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003ef8c LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003ef90 LW
        S.R14 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003ef94 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0003ef98 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x0003ef9c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003efa0 LW
        S.R18 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003efa4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0003efa8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0003efac SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003efb0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003efb4 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003efb8 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003efbc SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003efc0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f11c else S.pc = 0x3efc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef88] = 15

EsoDoom.AotBlocks[0x3efc4] = function(S)
        -- 0x0003efc4 LBU
        do local a = S.R18 + (20); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003efc8 LH
        do local a = S.R18 + (4); local m = a % 4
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
        -- 0x0003efcc ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003efd0 LW
        S.R15 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003efd4 SLLI
        S.R20 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003efd8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003efdc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003efe0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003efe4 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0003efe8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003efec JAL
        S.R1 = 0x3eff0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3efc4] = 11

EsoDoom.AotBlocks[0x3efd0] = function(S)
        -- 0x0003efd0 LW
        S.R15 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003efd4 SLLI
        S.R20 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003efd8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003efdc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003efe0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003efe4 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0003efe8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003efec JAL
        S.R1 = 0x3eff0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3efd0] = 8

EsoDoom.AotBlocks[0x3eff0] = function(S)
        -- 0x0003eff0 LW
        S.R12 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003eff4 LW
        S.R13 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003eff8 ADD
        S.R18 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0003effc SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x0003f000 BGE
        do local a = S.R13; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f00c else S.pc = 0x3f004 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eff0] = 5

EsoDoom.AotBlocks[0x3f004] = function(S)
        -- 0x0003f004 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f008 JAL
        S.pc = 0x3ef18
        return
end
EsoDoom.AotBlockInsnCounts[0x3f004] = 2

EsoDoom.AotBlocks[0x3f00c] = function(S)
        -- 0x0003f00c LW
        S.R13 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f010 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f014 ADD
        S.R13 = BitAnd((S.R13 + S.R20), 0xFFFFFFFF)
        -- 0x0003f018 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003f01c ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0003f020 JAL
        S.R1 = 0x3f024
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f00c] = 6

EsoDoom.AotBlocks[0x3f024] = function(S)
        -- 0x0003f024 LW
        S.R15 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f028 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003f02c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003f030 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003f034 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f004 else S.pc = 0x3f038 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f024] = 5

EsoDoom.AotBlocks[0x3f038] = function(S)
        -- 0x0003f038 LW
        S.R9 = S.mem[(S.R3 + (420))] or 0
        -- 0x0003f03c LUI
        S.R13 = 0x4c9000
        -- 0x0003f040 ADDI
        S.R13 = BitAnd((S.R13 + (896)), 0xFFFFFFFF)
        -- 0x0003f044 BEQ
        if S.R9 == S.R13 then S.pc = 0x3f188 else S.pc = 0x3f048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f038] = 4

EsoDoom.AotBlocks[0x3f048] = function(S)
        -- 0x0003f048 ADDI
        S.R13 = BitAnd((S.R9 + (60)), 0xFFFFFFFF)
        -- 0x0003f04c SW
        S.mem[(S.R3 + (420))] = S.R13
        -- 0x0003f050 LW
        S.R13 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f054 LW
        S.R11 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f058 SLL
        S.R13 = BitAnd((S.R21 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f05c SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x0003f060 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f064 LW
        S.R12 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003f068 SW
        S.mem[(S.R9 + (56))] = S.R11
        -- 0x0003f06c LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f070 SW
        S.mem[(S.R9 + (16))] = S.R13
        -- 0x0003f074 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x0003f078 ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x0003f07c SW
        S.mem[(S.R9 + (20))] = S.R11
        -- 0x0003f080 SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x0003f084 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f088 LW
        S.R12 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003f08c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003f090 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x0003f094 SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003f098 SW
        S.mem[(S.R9 + (44))] = S.R12
        -- 0x0003f09c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003f0a0 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f0a8 else S.pc = 0x3f0a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f048] = 23

EsoDoom.AotBlocks[0x3f050] = function(S)
        -- 0x0003f050 LW
        S.R13 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f054 LW
        S.R11 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f058 SLL
        S.R13 = BitAnd((S.R21 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f05c SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x0003f060 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f064 LW
        S.R12 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003f068 SW
        S.mem[(S.R9 + (56))] = S.R11
        -- 0x0003f06c LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f070 SW
        S.mem[(S.R9 + (16))] = S.R13
        -- 0x0003f074 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x0003f078 ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x0003f07c SW
        S.mem[(S.R9 + (20))] = S.R11
        -- 0x0003f080 SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x0003f084 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f088 LW
        S.R12 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003f08c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003f090 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x0003f094 SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003f098 SW
        S.mem[(S.R9 + (44))] = S.R12
        -- 0x0003f09c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003f0a0 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f0a8 else S.pc = 0x3f0a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f050] = 21

EsoDoom.AotBlocks[0x3f080] = function(S)
        -- 0x0003f080 SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x0003f084 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f088 LW
        S.R12 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003f08c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003f090 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x0003f094 SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003f098 SW
        S.mem[(S.R9 + (44))] = S.R12
        -- 0x0003f09c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003f0a0 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f0a8 else S.pc = 0x3f0a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f080] = 9

EsoDoom.AotBlocks[0x3f0a4] = function(S)
        -- 0x0003f0a4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f0a8 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f0ac SW
        S.mem[(S.R9 + (8))] = S.R11
        -- 0x0003f0b0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f0b8 else S.pc = 0x3f0b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0a4] = 4

EsoDoom.AotBlocks[0x3f0a8] = function(S)
        -- 0x0003f0a8 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f0ac SW
        S.mem[(S.R9 + (8))] = S.R11
        -- 0x0003f0b0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f0b8 else S.pc = 0x3f0b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0a8] = 3

EsoDoom.AotBlocks[0x3f0b4] = function(S)
        -- 0x0003f0b4 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f0b8 SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0003f0bc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f0c0 LUI
        S.R10 = 0x10000
        -- 0x0003f0c4 JAL
        S.R1 = 0x3f0c8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0b4] = 5

EsoDoom.AotBlocks[0x3f0b8] = function(S)
        -- 0x0003f0b8 SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0003f0bc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f0c0 LUI
        S.R10 = 0x10000
        -- 0x0003f0c4 JAL
        S.R1 = 0x3f0c8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0b8] = 4

EsoDoom.AotBlocks[0x3f0c8] = function(S)
        -- 0x0003f0c8 BEQ
        if S.R22 == S.R0 then S.pc = 0x3f158 else S.pc = 0x3f0cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0c8] = 1

EsoDoom.AotBlocks[0x3f0cc] = function(S)
        -- 0x0003f0cc LW
        S.R15 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f0d0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003f0d4 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003f0d8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f0dc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f0e0 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f0e4 SW
        S.mem[(S.R9 + (40))] = S.R10
        -- 0x0003f0e8 SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x0003f0ec BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f100 else S.pc = 0x3f0f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0cc] = 9

EsoDoom.AotBlocks[0x3f0e0] = function(S)
        -- 0x0003f0e0 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f0e4 SW
        S.mem[(S.R9 + (40))] = S.R10
        -- 0x0003f0e8 SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x0003f0ec BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f100 else S.pc = 0x3f0f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0e0] = 4

EsoDoom.AotBlocks[0x3f0f0] = function(S)
        -- 0x0003f0f0 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003f0f4 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003f0f8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f0fc SW
        S.mem[(S.R9 + (32))] = S.R15
        -- 0x0003f100 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f104 SW
        S.mem[(S.R9 + (48))] = S.R19
        -- 0x0003f108 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x0003f10c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f160 else S.pc = 0x3f110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0f0] = 8

EsoDoom.AotBlocks[0x3f100] = function(S)
        -- 0x0003f100 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f104 SW
        S.mem[(S.R9 + (48))] = S.R19
        -- 0x0003f108 SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x0003f10c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f160 else S.pc = 0x3f110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f100] = 4

EsoDoom.AotBlocks[0x3f110] = function(S)
        -- 0x0003f110 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f114 SW
        S.mem[(S.R9 + (52))] = S.R0
        -- 0x0003f118 JAL
        S.pc = 0x3ef18
        return
end
EsoDoom.AotBlockInsnCounts[0x3f110] = 3

EsoDoom.AotBlocks[0x3f11c] = function(S)
        -- 0x0003f11c LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f120 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f124 JAL
        S.R1 = 0x3f128
        S.pc = 0x3bedc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f11c] = 3

EsoDoom.AotBlocks[0x3f128] = function(S)
        -- 0x0003f128 LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x0003f12c LUI
        S.R15 = 0x90000000
        -- 0x0003f130 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003f134 ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003f138 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 29), 0xFFFFFFFF)
        -- 0x0003f13c SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003f140 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f144 ADD
        S.R18 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003f148 LH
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
          S.R19 = h end
        -- 0x0003f14c LBU
        do local a = S.R18 + (20); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003f150 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f154 JAL
        S.pc = 0x3efd0
        return
end
EsoDoom.AotBlockInsnCounts[0x3f128] = 12

EsoDoom.AotBlocks[0x3f158] = function(S)
        -- 0x0003f158 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f15c JAL
        S.pc = 0x3f0e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3f158] = 2

EsoDoom.AotBlocks[0x3f160] = function(S)
        -- 0x0003f160 LW
        S.R15 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003f164 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f174 else S.pc = 0x3f168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f160] = 2

EsoDoom.AotBlocks[0x3f168] = function(S)
        -- 0x0003f168 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f16c SW
        S.mem[(S.R9 + (52))] = S.R15
        -- 0x0003f170 JAL
        S.pc = 0x3ef18
        return
end
EsoDoom.AotBlockInsnCounts[0x3f168] = 3

EsoDoom.AotBlocks[0x3f174] = function(S)
        -- 0x0003f174 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f178 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003f17c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f194 else S.pc = 0x3f180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f174] = 3

EsoDoom.AotBlocks[0x3f180] = function(S)
        -- 0x0003f180 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003f184 JAL
        S.pc = 0x3f168
        return
end
EsoDoom.AotBlockInsnCounts[0x3f180] = 2

EsoDoom.AotBlocks[0x3f188] = function(S)
        -- 0x0003f188 LUI
        S.R9 = 0x4c7000
        -- 0x0003f18c ADDI
        S.R9 = BitAnd((S.R9 + (1348)), 0xFFFFFFFF)
        -- 0x0003f190 JAL
        S.pc = 0x3f050
        return
end
EsoDoom.AotBlockInsnCounts[0x3f188] = 3

EsoDoom.AotBlocks[0x3f194] = function(S)
        -- 0x0003f194 LW
        S.R13 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f198 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0003f19c ADDI
        S.R14 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003f1a0 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003f1a4 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x0003f1a8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f1b0 else S.pc = 0x3f1ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f194] = 6

EsoDoom.AotBlocks[0x3f1ac] = function(S)
        -- 0x0003f1ac ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003f1b0 LW
        S.R14 = S.mem[(S.R3 + (440))] or 0
        -- 0x0003f1b4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f1b8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f1bc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f1c0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f1c4 SW
        S.mem[(S.R9 + (52))] = S.R15
        -- 0x0003f1c8 JAL
        S.pc = 0x3ef18
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1ac] = 8

EsoDoom.AotBlocks[0x3f1b0] = function(S)
        -- 0x0003f1b0 LW
        S.R14 = S.mem[(S.R3 + (440))] or 0
        -- 0x0003f1b4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f1b8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f1bc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f1c0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f1c4 SW
        S.mem[(S.R9 + (52))] = S.R15
        -- 0x0003f1c8 JAL
        S.pc = 0x3ef18
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1b0] = 7

EsoDoom.AotBlocks[0x3f1cc] = function(S)
        -- 0x0003f1cc LW
        S.R14 = S.mem[(S.R10 + (68))] or 0
        -- 0x0003f1d0 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x0003f1d4 BEQ
        if S.R14 == S.R15 then S.pc = 0x3f260 else S.pc = 0x3f1d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1cc] = 3

EsoDoom.AotBlocks[0x3f1d8] = function(S)
        -- 0x0003f1d8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003f1dc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003f1e0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003f1e4 SW
        S.mem[(S.R10 + (68))] = S.R15
        -- 0x0003f1e8 LH
        do local a = S.R10 + (12); local m = a % 4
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
        -- 0x0003f1ec LW
        S.R14 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003f1f0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003f1f4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f1f8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f248 else S.pc = 0x3f1fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1d8] = 9

EsoDoom.AotBlocks[0x3f1fc] = function(S)
        -- 0x0003f1fc ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003f200 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f254 else S.pc = 0x3f204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1fc] = 2

EsoDoom.AotBlocks[0x3f204] = function(S)
        -- 0x0003f204 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f208 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f20c LUI
        S.R14 = 0x4a1000
        -- 0x0003f210 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003f214 ADDI
        S.R14 = BitAnd((S.R14 + (1604)), 0xFFFFFFFF)
        -- 0x0003f218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f21c LW
        S.R8 = S.mem[(S.R10 + (72))] or 0
        -- 0x0003f220 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003f224 BEQ
        if S.R8 == S.R0 then S.pc = 0x3f238 else S.pc = 0x3f228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f204] = 9

EsoDoom.AotBlocks[0x3f21c] = function(S)
        -- 0x0003f21c LW
        S.R8 = S.mem[(S.R10 + (72))] or 0
        -- 0x0003f220 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003f224 BEQ
        if S.R8 == S.R0 then S.pc = 0x3f238 else S.pc = 0x3f228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f21c] = 3

EsoDoom.AotBlocks[0x3f228] = function(S)
        -- 0x0003f228 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f22c JAL
        S.R1 = 0x3f230
        S.pc = 0x3eeb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f228] = 2

EsoDoom.AotBlocks[0x3f230] = function(S)
        -- 0x0003f230 LW
        S.R8 = S.mem[(S.R8 + (24))] or 0
        -- 0x0003f234 BNE
        if S.R8 ~= S.R0 then S.pc = 0x3f228 else S.pc = 0x3f238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f230] = 2

EsoDoom.AotBlocks[0x3f238] = function(S)
        -- 0x0003f238 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f23c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f240 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003f244 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f238] = 4

EsoDoom.AotBlocks[0x3f248] = function(S)
        -- 0x0003f248 LUI
        S.R15 = 0x4a1000
        -- 0x0003f24c ADDI
        S.R15 = BitAnd((S.R15 + (1604)), 0xFFFFFFFF)
        -- 0x0003f250 JAL
        S.pc = 0x3f21c
        return
end
EsoDoom.AotBlockInsnCounts[0x3f248] = 3

EsoDoom.AotBlocks[0x3f254] = function(S)
        -- 0x0003f254 LUI
        S.R15 = 0x4a2000
        -- 0x0003f258 ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x0003f25c JAL
        S.pc = 0x3f21c
        return
end
EsoDoom.AotBlockInsnCounts[0x3f254] = 3

EsoDoom.AotBlocks[0x3f260] = function(S)
        -- 0x0003f260 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f260] = 1

EsoDoom.AotBlocks[0x3f264] = function(S)
        -- 0x0003f264 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003f268 LW
        S.R14 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003f26c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f270 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f274 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0003f278 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0003f27c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003f280 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x0003f284 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003f288 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0003f28c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0003f290 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003f294 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f298 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f29c SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x0003f2a0 LH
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
          S.R9 = h end
        -- 0x0003f2a4 LW
        S.R14 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003f2a8 SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x0003f2ac SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003f2b0 SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x0003f2b4 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x0003f2b8 LW
        S.R8 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003f2bc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003f2c0 SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x0003f2c4 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x0003f2c8 SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x0003f2cc LUI
        S.R13 = 0xff600000
        -- 0x0003f2d0 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x0003f2d4 LBU
        do local a = S.R15 + (20); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003f2d8 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003f2dc LW
        S.R11 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f2e0 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x0003f2e4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f2e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f2ec ADDI
        S.R21 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f2f0 JAL
        S.R1 = 0x3f2f4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f264] = 36

EsoDoom.AotBlocks[0x3f2f4] = function(S)
        -- 0x0003f2f4 LW
        S.R15 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f2f8 LW
        S.R12 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f2fc ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003f300 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003f304 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f32c else S.pc = 0x3f308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f2f4] = 5

EsoDoom.AotBlocks[0x3f308] = function(S)
        -- 0x0003f308 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0003f30c LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x0003f310 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x0003f314 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0003f318 LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003f31c LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003f320 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003f324 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x0003f328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f308] = 9

EsoDoom.AotBlocks[0x3f32c] = function(S)
        -- 0x0003f32c LW
        S.R12 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f330 LW
        S.R11 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f334 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003f338 ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x0003f33c LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f340 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003f344 JAL
        S.R1 = 0x3f348
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f32c] = 7

EsoDoom.AotBlocks[0x3f348] = function(S)
        -- 0x0003f348 LW
        S.R14 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f34c ADD
        S.R12 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003f350 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0003f354 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003f358 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f308 else S.pc = 0x3f35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f348] = 5

EsoDoom.AotBlocks[0x3f35c] = function(S)
        -- 0x0003f35c LW
        S.R11 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003f360 LW
        S.R10 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003f364 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f368 ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x0003f36c LW
        S.R17 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003f370 LUI
        S.R14 = 0x648000
        -- 0x0003f374 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x0003f378 SUB
        S.R10 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x0003f37c SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0003f380 SW
        S.mem[(S.R2 + (64))] = S.R14
        -- 0x0003f384 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f388 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f390 else S.pc = 0x3f38c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f35c] = 12

EsoDoom.AotBlocks[0x3f38c] = function(S)
        -- 0x0003f38c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f390 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f394 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x0003f398 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f3a0 else S.pc = 0x3f39c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f38c] = 4

EsoDoom.AotBlocks[0x3f390] = function(S)
        -- 0x0003f390 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f394 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x0003f398 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f3a0 else S.pc = 0x3f39c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f390] = 3

EsoDoom.AotBlocks[0x3f39c] = function(S)
        -- 0x0003f39c ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f3a0 LW
        S.R10 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f3a4 LW
        S.R14 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f3a8 SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x0003f3ac SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f3b0 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0003f3b4 LW
        S.R13 = S.mem[(S.R3 + (444))] or 0
        -- 0x0003f3b8 ADDI
        S.R14 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f3bc BNE
        if S.R21 ~= S.R0 then S.pc = 0x3f424 else S.pc = 0x3f3c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f39c] = 9

EsoDoom.AotBlocks[0x3f3a0] = function(S)
        -- 0x0003f3a0 LW
        S.R10 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f3a4 LW
        S.R14 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f3a8 SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x0003f3ac SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f3b0 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0003f3b4 LW
        S.R13 = S.mem[(S.R3 + (444))] or 0
        -- 0x0003f3b8 ADDI
        S.R14 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f3bc BNE
        if S.R21 ~= S.R0 then S.pc = 0x3f424 else S.pc = 0x3f3c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3a0] = 8

EsoDoom.AotBlocks[0x3f3c0] = function(S)
        -- 0x0003f3c0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f3cc else S.pc = 0x3f3c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3c0] = 1

EsoDoom.AotBlocks[0x3f3c4] = function(S)
        -- 0x0003f3c4 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003f3c8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0003f3cc LW
        S.R15 = S.mem[(S.R3 + (164))] or 0
        -- 0x0003f3d0 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003f3d4 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0003f3d8 LW
        S.R15 = S.mem[(S.R15 + (60))] or 0
        -- 0x0003f3dc BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f3fc else S.pc = 0x3f3e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3c4] = 7

EsoDoom.AotBlocks[0x3f3cc] = function(S)
        -- 0x0003f3cc LW
        S.R15 = S.mem[(S.R3 + (164))] or 0
        -- 0x0003f3d0 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003f3d4 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0003f3d8 LW
        S.R15 = S.mem[(S.R15 + (60))] or 0
        -- 0x0003f3dc BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f3fc else S.pc = 0x3f3e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3cc] = 5

EsoDoom.AotBlocks[0x3f3e0] = function(S)
        -- 0x0003f3e0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f3e4 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003f3e8 SW
        S.mem[(S.R2 + (72))] = S.R15
        -- 0x0003f3ec SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0003f3f0 SW
        S.mem[(S.R2 + (60))] = S.R13
        -- 0x0003f3f4 JAL
        S.R1 = 0x3f3f8
        S.pc = 0x3ed64
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3e0] = 6

EsoDoom.AotBlocks[0x3f3e4] = function(S)
        -- 0x0003f3e4 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003f3e8 SW
        S.mem[(S.R2 + (72))] = S.R15
        -- 0x0003f3ec SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0003f3f0 SW
        S.mem[(S.R2 + (60))] = S.R13
        -- 0x0003f3f4 JAL
        S.R1 = 0x3f3f8
        S.pc = 0x3ed64
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3e4] = 5

EsoDoom.AotBlocks[0x3f3f8] = function(S)
        -- 0x0003f3f8 JAL
        S.pc = 0x3f308
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3f8] = 1

EsoDoom.AotBlocks[0x3f3fc] = function(S)
        -- 0x0003f3fc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0003f400 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f3e0 else S.pc = 0x3f404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3fc] = 2

EsoDoom.AotBlocks[0x3f404] = function(S)
        -- 0x0003f404 LW
        S.R15 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003f408 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f3e4 else S.pc = 0x3f40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f404] = 2

EsoDoom.AotBlocks[0x3f40c] = function(S)
        -- 0x0003f40c LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003f410 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f414 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003f418 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f43c else S.pc = 0x3f41c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f40c] = 4

EsoDoom.AotBlocks[0x3f41c] = function(S)
        -- 0x0003f41c LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003f420 JAL
        S.pc = 0x3f3e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f41c] = 2

EsoDoom.AotBlocks[0x3f424] = function(S)
        -- 0x0003f424 LW
        S.R14 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f428 SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x0003f42c ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x0003f430 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003f434 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f438 JAL
        S.pc = 0x3f3c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3f424] = 6

EsoDoom.AotBlocks[0x3f43c] = function(S)
        -- 0x0003f43c LW
        S.R15 = S.mem[(S.R3 + (440))] or 0
        -- 0x0003f440 LW
        S.R15 = S.mem[(S.R15 + (188))] or 0
        -- 0x0003f444 JAL
        S.pc = 0x3f3e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f43c] = 3

EsoDoom.AotBlocks[0x3f448] = function(S)
        -- 0x0003f448 LW
        S.R14 = S.mem[(S.R3 + (420))] or 0
        -- 0x0003f44c LUI
        S.R10 = 0x4c7000
        -- 0x0003f450 ADDI
        S.R10 = BitAnd((S.R10 + (1408)), 0xFFFFFFFF)
        -- 0x0003f454 BEQ
        if S.R14 == S.R10 then S.pc = 0x3f524 else S.pc = 0x3f458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f448] = 4

EsoDoom.AotBlocks[0x3f458] = function(S)
        -- 0x0003f458 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003f45c SUB
        S.R12 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0003f460 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f464 BGEU
        if S.R10 >= S.R14 then S.pc = 0x3f47c else S.pc = 0x3f468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f458] = 4

EsoDoom.AotBlocks[0x3f468] = function(S)
        -- 0x0003f468 ADDI
        S.R15 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x0003f46c ADDI
        S.R13 = BitAnd((S.R15 + (-120)), 0xFFFFFFFF)
        -- 0x0003f470 SW
        S.mem[(S.R15 + (-56))] = S.R15
        -- 0x0003f474 SW
        S.mem[(S.R15 + (-60))] = S.R13
        -- 0x0003f478 BLTU
        if S.R15 < S.R14 then S.pc = 0x3f468 else S.pc = 0x3f47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f468] = 5

EsoDoom.AotBlocks[0x3f47c] = function(S)
        -- 0x0003f47c ADDI
        S.R11 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0003f480 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0003f484 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0003f488 LUI
        S.R10 = 0x4c7000
        -- 0x0003f48c SW
        S.mem[(S.R14 + (-56))] = S.R11
        -- 0x0003f490 ADDI
        S.R10 = BitAnd((S.R10 + (1288)), 0xFFFFFFFF)
        -- 0x0003f494 ADDI
        S.R14 = BitAnd((S.R14 + (-60)), 0xFFFFFFFF)
        -- 0x0003f498 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003f49c SW
        S.mem[(S.R10 + (0))] = S.R10
        -- 0x0003f4a0 SW
        S.mem[(S.R10 + (4))] = S.R10
        -- 0x0003f4a4 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f514 else S.pc = 0x3f4a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f47c] = 11

EsoDoom.AotBlocks[0x3f4a8] = function(S)
        -- 0x0003f4a8 LUI
        S.R15 = 0xeeeef000
        -- 0x0003f4ac SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x0003f4b0 ADDI
        S.R15 = BitAnd((S.R15 + (-273)), 0xFFFFFFFF)
        -- 0x0003f4b4 MUL
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003f4b8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f4bc LUI
        S.R6 = 0x80000000
        -- 0x0003f4c0 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f4c4 BEQ
        if S.R12 == S.R11 then S.pc = 0x3f51c else S.pc = 0x3f4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4a8] = 8

EsoDoom.AotBlocks[0x3f4c0] = function(S)
        -- 0x0003f4c0 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f4c4 BEQ
        if S.R12 == S.R11 then S.pc = 0x3f51c else S.pc = 0x3f4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4c0] = 2

EsoDoom.AotBlocks[0x3f4c8] = function(S)
        -- 0x0003f4c8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003f4cc ADDI
        S.R13 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0003f4d0 LW
        S.R14 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003f4d4 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f4e0 else S.pc = 0x3f4d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4c8] = 4

EsoDoom.AotBlocks[0x3f4d0] = function(S)
        -- 0x0003f4d0 LW
        S.R14 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003f4d4 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f4e0 else S.pc = 0x3f4d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4d0] = 2

EsoDoom.AotBlocks[0x3f4d8] = function(S)
        -- 0x0003f4d8 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003f4dc ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f4e0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f4e4 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3f4d0 else S.pc = 0x3f4e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4d8] = 4

EsoDoom.AotBlocks[0x3f4e0] = function(S)
        -- 0x0003f4e0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f4e4 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3f4d0 else S.pc = 0x3f4e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4e0] = 2

EsoDoom.AotBlocks[0x3f4e8] = function(S)
        -- 0x0003f4e8 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003f4ec LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f4f0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0003f4f4 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x0003f4f8 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003f4fc SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0003f500 SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0003f504 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0003f508 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0003f50c SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0003f510 BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f4c0 else S.pc = 0x3f514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4e8] = 11

EsoDoom.AotBlocks[0x3f4ec] = function(S)
        -- 0x0003f4ec LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f4f0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0003f4f4 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x0003f4f8 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003f4fc SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0003f500 SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0003f504 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0003f508 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0003f50c SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0003f510 BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f4c0 else S.pc = 0x3f514 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4ec] = 10

EsoDoom.AotBlocks[0x3f514] = function(S)
        -- 0x0003f514 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003f518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f514] = 2

EsoDoom.AotBlocks[0x3f51c] = function(S)
        -- 0x0003f51c ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003f520 JAL
        S.pc = 0x3f4ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3f51c] = 2

EsoDoom.AotBlocks[0x3f524] = function(S)
        -- 0x0003f524 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f524] = 1

EsoDoom.AotBlocks[0x3f528] = function(S)
        -- 0x0003f528 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003f52c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003f530 LW
        S.R11 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003f534 LW
        S.R8 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003f538 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003f53c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003f540 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003f544 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003f548 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003f54c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003f550 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f554 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f558 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f8a0 else S.pc = 0x3f55c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f528] = 13

EsoDoom.AotBlocks[0x3f55c] = function(S)
        -- 0x0003f55c LUI
        S.R18 = 0x4c7000
        -- 0x0003f560 SUB
        S.R17 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0003f564 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003f568 LUI
        S.R19 = 0x4c7000
        -- 0x0003f56c ADDI
        S.R18 = BitAnd((S.R18 + (648)), 0xFFFFFFFF)
        -- 0x0003f570 BGEU
        if S.R15 >= S.R17 then S.pc = 0x3f868 else S.pc = 0x3f574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f55c] = 6

EsoDoom.AotBlocks[0x3f574] = function(S)
        -- 0x0003f574 SLLI
        S.R14 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003f578 ADDI
        S.R19 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0003f57c ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f580 ADD
        S.R15 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f584 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x0003f588 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0003f58c BNE
        if S.R10 ~= S.R0 then S.pc = 0x3f870 else S.pc = 0x3f590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f574] = 7

EsoDoom.AotBlocks[0x3f590] = function(S)
        -- 0x0003f590 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0003f594 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x0003f598 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003f59c LUI
        S.R10 = 0xffff0000
        -- 0x0003f5a0 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003f5a4 ADDI
        S.R10 = BitAnd((S.R10 + (-2)), 0xFFFFFFFF)
        -- 0x0003f5a8 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003f5ac SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x0003f5b0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003f5b4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003f5b8 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f5a8 else S.pc = 0x3f5bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f590] = 11

EsoDoom.AotBlocks[0x3f5a8] = function(S)
        -- 0x0003f5a8 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003f5ac SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x0003f5b0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003f5b4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003f5b8 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f5a8 else S.pc = 0x3f5bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5a8] = 5

EsoDoom.AotBlocks[0x3f5bc] = function(S)
        -- 0x0003f5bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0x1)
        -- 0x0003f5c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f5e4 else S.pc = 0x3f5c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5bc] = 2

EsoDoom.AotBlocks[0x3f5c4] = function(S)
        -- 0x0003f5c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0xfffffffe)
        -- 0x0003f5c8 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003f5cc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f5d0 ADD
        S.R10 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f5d4 ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f5d8 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f5dc SH
        do local a = S.R10 + (0)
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
        -- 0x0003f5e0 SH
        do local a = S.R15 + (0)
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
        -- 0x0003f5e4 LUI
        S.R20 = 0x49a000
        -- 0x0003f5e8 ADDI
        S.R20 = BitAnd((S.R20 + (1796)), 0xFFFFFFFF)
        -- 0x0003f5ec BLTU
        if S.R8 < S.R20 then S.pc = 0x3f66c else S.pc = 0x3f5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5c4] = 11

EsoDoom.AotBlocks[0x3f5e4] = function(S)
        -- 0x0003f5e4 LUI
        S.R20 = 0x49a000
        -- 0x0003f5e8 ADDI
        S.R20 = BitAnd((S.R20 + (1796)), 0xFFFFFFFF)
        -- 0x0003f5ec BLTU
        if S.R8 < S.R20 then S.pc = 0x3f66c else S.pc = 0x3f5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5e4] = 3

EsoDoom.AotBlocks[0x3f5f0] = function(S)
        -- 0x0003f5f0 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003f5f4 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f65c else S.pc = 0x3f5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5f0] = 2

EsoDoom.AotBlocks[0x3f5f8] = function(S)
        -- 0x0003f5f8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003f5fc BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f65c else S.pc = 0x3f600 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5f8] = 2

EsoDoom.AotBlocks[0x3f600] = function(S)
        -- 0x0003f600 LW
        S.R16 = S.mem[(S.R8 + (24))] or 0
        -- 0x0003f604 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3f610 else S.pc = 0x3f608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f600] = 2

EsoDoom.AotBlocks[0x3f608] = function(S)
        -- 0x0003f608 LW
        S.R13 = S.mem[(S.R8 + (44))] or 0
        -- 0x0003f60c BEQ
        if S.R13 == S.R0 then S.pc = 0x3f65c else S.pc = 0x3f610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f608] = 2

EsoDoom.AotBlocks[0x3f610] = function(S)
        -- 0x0003f610 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f618 else S.pc = 0x3f614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f610] = 1

EsoDoom.AotBlocks[0x3f614] = function(S)
        -- 0x0003f614 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003f618 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f620 else S.pc = 0x3f61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f614] = 2

EsoDoom.AotBlocks[0x3f618] = function(S)
        -- 0x0003f618 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f620 else S.pc = 0x3f61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f618] = 1

EsoDoom.AotBlocks[0x3f61c] = function(S)
        -- 0x0003f61c ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003f620 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f624 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f628 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f638 else S.pc = 0x3f62c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f61c] = 4

EsoDoom.AotBlocks[0x3f620] = function(S)
        -- 0x0003f620 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f624 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f628 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f638 else S.pc = 0x3f62c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f620] = 3

EsoDoom.AotBlocks[0x3f62c] = function(S)
        -- 0x0003f62c ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003f630 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f634 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0003f638 LW
        S.R17 = S.mem[(S.R9 + (36))] or 0
        -- 0x0003f63c BLT
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f700 else S.pc = 0x3f640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f62c] = 5

EsoDoom.AotBlocks[0x3f638] = function(S)
        -- 0x0003f638 LW
        S.R17 = S.mem[(S.R9 + (36))] or 0
        -- 0x0003f63c BLT
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f700 else S.pc = 0x3f640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f638] = 2

EsoDoom.AotBlocks[0x3f640] = function(S)
        -- 0x0003f640 BLT
        do local a = S.R10; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f6dc else S.pc = 0x3f644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f640] = 1

EsoDoom.AotBlocks[0x3f644] = function(S)
        -- 0x0003f644 LW
        S.R10 = S.mem[(S.R9 + (24))] or 0
        -- 0x0003f648 LW
        S.R13 = S.mem[(S.R8 + (28))] or 0
        -- 0x0003f64c LW
        S.R6 = S.mem[(S.R9 + (28))] or 0
        -- 0x0003f650 LW
        S.R17 = S.mem[(S.R8 + (32))] or 0
        -- 0x0003f654 BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f72c else S.pc = 0x3f658 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f644] = 5

EsoDoom.AotBlocks[0x3f658] = function(S)
        -- 0x0003f658 BLT
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f804 else S.pc = 0x3f65c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f658] = 1

EsoDoom.AotBlocks[0x3f65c] = function(S)
        -- 0x0003f65c ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f660 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f5f0 else S.pc = 0x3f664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f65c] = 2

EsoDoom.AotBlocks[0x3f664] = function(S)
        -- 0x0003f664 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f6b0 else S.pc = 0x3f668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f664] = 1

EsoDoom.AotBlocks[0x3f668] = function(S)
        -- 0x0003f668 SLLI
        S.R14 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003f66c LW
        S.R6 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003f670 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f674 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003f678 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f67c ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f680 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f684 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003f688 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f68c LH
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
          S.R10 = h end
        -- 0x0003f690 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f698 else S.pc = 0x3f694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f668] = 11

EsoDoom.AotBlocks[0x3f66c] = function(S)
        -- 0x0003f66c LW
        S.R6 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003f670 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f674 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003f678 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f67c ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f680 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f684 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003f688 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f68c LH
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
          S.R10 = h end
        -- 0x0003f690 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f698 else S.pc = 0x3f694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f66c] = 10

EsoDoom.AotBlocks[0x3f68c] = function(S)
        -- 0x0003f68c LH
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
          S.R10 = h end
        -- 0x0003f690 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f698 else S.pc = 0x3f694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f68c] = 2

EsoDoom.AotBlocks[0x3f694] = function(S)
        -- 0x0003f694 SH
        do local a = S.R15 + (0)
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
        -- 0x0003f698 LH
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
          S.R10 = h end
        -- 0x0003f69c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f6a0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f6a8 else S.pc = 0x3f6a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f694] = 4

EsoDoom.AotBlocks[0x3f698] = function(S)
        -- 0x0003f698 LH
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
          S.R10 = h end
        -- 0x0003f69c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f6a0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f6a8 else S.pc = 0x3f6a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f698] = 3

EsoDoom.AotBlocks[0x3f6a4] = function(S)
        -- 0x0003f6a4 SH
        do local a = S.R14 + (0)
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
        -- 0x0003f6a8 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f6ac BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f68c else S.pc = 0x3f6b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6a4] = 3

EsoDoom.AotBlocks[0x3f6a8] = function(S)
        -- 0x0003f6a8 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f6ac BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f68c else S.pc = 0x3f6b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6a8] = 2

EsoDoom.AotBlocks[0x3f6b0] = function(S)
        -- 0x0003f6b0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003f6b4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003f6b8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003f6bc SW
        S.mem[(S.R3 + (416))] = S.R18
        -- 0x0003f6c0 SW
        S.mem[(S.R3 + (412))] = S.R19
        -- 0x0003f6c4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003f6c8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003f6cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003f6d0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003f6d4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003f6d8 JAL
        S.pc = 0x3ed64
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6b0] = 11

EsoDoom.AotBlocks[0x3f6dc] = function(S)
        -- 0x0003f6dc LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003f6e0 LW
        S.R11 = S.mem[(S.R9 + (20))] or 0
        -- 0x0003f6e4 LW
        S.R10 = S.mem[(S.R9 + (16))] or 0
        -- 0x0003f6e8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003f6ec SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003f6f0 JAL
        S.R1 = 0x3f6f4
        S.pc = 0x3be24
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6dc] = 6

EsoDoom.AotBlocks[0x3f6f4] = function(S)
        -- 0x0003f6f4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f6f8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f6fc BNE
        if S.R10 ~= S.R0 then S.pc = 0x3f858 else S.pc = 0x3f700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6f4] = 3

EsoDoom.AotBlocks[0x3f700] = function(S)
        -- 0x0003f700 LW
        S.R13 = S.mem[(S.R8 + (44))] or 0
        -- 0x0003f704 BEQ
        if S.R13 == S.R0 then S.pc = 0x3f718 else S.pc = 0x3f708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f700] = 2

EsoDoom.AotBlocks[0x3f708] = function(S)
        -- 0x0003f708 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003f70c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f710 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f714 JAL
        S.R1 = 0x3f718
        S.pc = 0x3d604
        return
end
EsoDoom.AotBlockInsnCounts[0x3f708] = 4

EsoDoom.AotBlocks[0x3f718] = function(S)
        -- 0x0003f718 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f71c LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f720 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003f724 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f5f0 else S.pc = 0x3f728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f718] = 4

EsoDoom.AotBlocks[0x3f728] = function(S)
        -- 0x0003f728 JAL
        S.pc = 0x3f664
        return
end
EsoDoom.AotBlockInsnCounts[0x3f728] = 1

EsoDoom.AotBlocks[0x3f72c] = function(S)
        -- 0x0003f72c BGE
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f7b0 else S.pc = 0x3f730 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f72c] = 1

EsoDoom.AotBlocks[0x3f730] = function(S)
        -- 0x0003f730 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003f734 BEQ
        if S.R16 == S.R13 then S.pc = 0x3f7bc else S.pc = 0x3f738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f730] = 2

EsoDoom.AotBlocks[0x3f738] = function(S)
        -- 0x0003f738 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003f73c BEQ
        if S.R16 == S.R13 then S.pc = 0x3f810 else S.pc = 0x3f740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f738] = 2

EsoDoom.AotBlocks[0x3f740] = function(S)
        -- 0x0003f740 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003f744 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3f65c else S.pc = 0x3f748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f740] = 2

EsoDoom.AotBlocks[0x3f748] = function(S)
        -- 0x0003f748 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f65c else S.pc = 0x3f74c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f748] = 1

EsoDoom.AotBlocks[0x3f74c] = function(S)
        -- 0x0003f74c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f750 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003f754 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f758 ADD
        S.R10 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f75c ADD
        S.R13 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f760 ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f764 LH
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
          S.R17 = h end
        -- 0x0003f768 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f77c else S.pc = 0x3f76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f74c] = 8

EsoDoom.AotBlocks[0x3f754] = function(S)
        -- 0x0003f754 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f758 ADD
        S.R10 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f75c ADD
        S.R13 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f760 ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f764 LH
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
          S.R17 = h end
        -- 0x0003f768 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f77c else S.pc = 0x3f76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f754] = 6

EsoDoom.AotBlocks[0x3f764] = function(S)
        -- 0x0003f764 LH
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
          S.R17 = h end
        -- 0x0003f768 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f77c else S.pc = 0x3f76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f764] = 2

EsoDoom.AotBlocks[0x3f76c] = function(S)
        -- 0x0003f76c LW
        S.R17 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f770 ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0003f774 LH
        do local a = S.R17 + (0); local m = a % 4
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
        -- 0x0003f778 SH
        do local a = S.R10 + (0)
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
        -- 0x0003f77c LH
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
          S.R17 = h end
        -- 0x0003f780 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0003f784 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f798 else S.pc = 0x3f788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f76c] = 7

EsoDoom.AotBlocks[0x3f77c] = function(S)
        -- 0x0003f77c LH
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
          S.R17 = h end
        -- 0x0003f780 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0003f784 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f798 else S.pc = 0x3f788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f77c] = 3

EsoDoom.AotBlocks[0x3f788] = function(S)
        -- 0x0003f788 LW
        S.R17 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003f78c ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0003f790 LH
        do local a = S.R17 + (0); local m = a % 4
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
        -- 0x0003f794 SH
        do local a = S.R13 + (0)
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
        -- 0x0003f798 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f79c ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f7a0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x3f764 else S.pc = 0x3f7a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f788] = 7

EsoDoom.AotBlocks[0x3f798] = function(S)
        -- 0x0003f798 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f79c ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f7a0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x3f764 else S.pc = 0x3f7a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f798] = 3

EsoDoom.AotBlocks[0x3f7a4] = function(S)
        -- 0x0003f7a4 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f7a8 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f5f0 else S.pc = 0x3f7ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7a4] = 2

EsoDoom.AotBlocks[0x3f7ac] = function(S)
        -- 0x0003f7ac JAL
        S.pc = 0x3f664
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7ac] = 1

EsoDoom.AotBlocks[0x3f7b0] = function(S)
        -- 0x0003f7b0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xfffffffd)
        -- 0x0003f7b4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003f7b8 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3f65c else S.pc = 0x3f7bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7b0] = 3

EsoDoom.AotBlocks[0x3f7bc] = function(S)
        -- 0x0003f7bc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f65c else S.pc = 0x3f7c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7bc] = 1

EsoDoom.AotBlocks[0x3f7c0] = function(S)
        -- 0x0003f7c0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003f7c4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f7c8 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f7cc ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f7d0 ADD
        S.R14 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f7d4 LH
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
        -- 0x0003f7d8 BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f7ec else S.pc = 0x3f7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7c0] = 7

EsoDoom.AotBlocks[0x3f7d4] = function(S)
        -- 0x0003f7d4 LH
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
        -- 0x0003f7d8 BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f7ec else S.pc = 0x3f7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7d4] = 2

EsoDoom.AotBlocks[0x3f7dc] = function(S)
        -- 0x0003f7dc LW
        S.R13 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f7e0 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003f7e4 LH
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
          S.R13 = h end
        -- 0x0003f7e8 SH
        do local a = S.R14 + (0)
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
        -- 0x0003f7ec ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f7f0 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f7f4 BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f7d4 else S.pc = 0x3f7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7dc] = 7

EsoDoom.AotBlocks[0x3f7ec] = function(S)
        -- 0x0003f7ec ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f7f0 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f7f4 BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f7d4 else S.pc = 0x3f7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7ec] = 3

EsoDoom.AotBlocks[0x3f7f8] = function(S)
        -- 0x0003f7f8 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f7fc BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f5f0 else S.pc = 0x3f800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7f8] = 2

EsoDoom.AotBlocks[0x3f800] = function(S)
        -- 0x0003f800 JAL
        S.pc = 0x3f664
        return
end
EsoDoom.AotBlockInsnCounts[0x3f800] = 1

EsoDoom.AotBlocks[0x3f804] = function(S)
        -- 0x0003f804 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xfffffffe)
        -- 0x0003f808 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003f80c BNE
        if S.R16 ~= S.R13 then S.pc = 0x3f65c else S.pc = 0x3f810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f804] = 3

EsoDoom.AotBlocks[0x3f810] = function(S)
        -- 0x0003f810 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f65c else S.pc = 0x3f814 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f810] = 1

EsoDoom.AotBlocks[0x3f814] = function(S)
        -- 0x0003f814 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003f818 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f81c SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f820 ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f824 ADD
        S.R14 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f828 LH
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
        -- 0x0003f82c BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f840 else S.pc = 0x3f830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f814] = 7

EsoDoom.AotBlocks[0x3f828] = function(S)
        -- 0x0003f828 LH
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
        -- 0x0003f82c BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f840 else S.pc = 0x3f830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f828] = 2

EsoDoom.AotBlocks[0x3f830] = function(S)
        -- 0x0003f830 LW
        S.R13 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003f834 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003f838 LH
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
          S.R13 = h end
        -- 0x0003f83c SH
        do local a = S.R14 + (0)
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
        -- 0x0003f840 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f844 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f848 BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f828 else S.pc = 0x3f84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f830] = 7

EsoDoom.AotBlocks[0x3f840] = function(S)
        -- 0x0003f840 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f844 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f848 BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f828 else S.pc = 0x3f84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f840] = 3

EsoDoom.AotBlocks[0x3f84c] = function(S)
        -- 0x0003f84c ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f850 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f5f0 else S.pc = 0x3f854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f84c] = 2

EsoDoom.AotBlocks[0x3f854] = function(S)
        -- 0x0003f854 JAL
        S.pc = 0x3f664
        return
end
EsoDoom.AotBlockInsnCounts[0x3f854] = 1

EsoDoom.AotBlocks[0x3f858] = function(S)
        -- 0x0003f858 LW
        S.R16 = S.mem[(S.R8 + (24))] or 0
        -- 0x0003f85c LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f860 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003f864 JAL
        S.pc = 0x3f644
        return
end
EsoDoom.AotBlockInsnCounts[0x3f858] = 4

EsoDoom.AotBlocks[0x3f868] = function(S)
        -- 0x0003f868 ADDI
        S.R19 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0003f86c SLLI
        S.R14 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003f870 ADDI
        S.R15 = BitAnd((S.R19 + (2)), 0xFFFFFFFF)
        -- 0x0003f874 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f878 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f87c ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f880 ADD
        S.R15 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f884 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f888 SH
        do local a = S.R15 + (0)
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
        -- 0x0003f88c SH
        do local a = S.R13 + (0)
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
        -- 0x0003f890 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f894 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f898 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f888 else S.pc = 0x3f89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f868] = 13

EsoDoom.AotBlocks[0x3f870] = function(S)
        -- 0x0003f870 ADDI
        S.R15 = BitAnd((S.R19 + (2)), 0xFFFFFFFF)
        -- 0x0003f874 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f878 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f87c ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f880 ADD
        S.R15 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f884 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f888 SH
        do local a = S.R15 + (0)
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
        -- 0x0003f88c SH
        do local a = S.R13 + (0)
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
        -- 0x0003f890 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f894 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f898 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f888 else S.pc = 0x3f89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f870] = 11

EsoDoom.AotBlocks[0x3f888] = function(S)
        -- 0x0003f888 SH
        do local a = S.R15 + (0)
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
        -- 0x0003f88c SH
        do local a = S.R13 + (0)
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
        -- 0x0003f890 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f894 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f898 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f888 else S.pc = 0x3f89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f888] = 5

EsoDoom.AotBlocks[0x3f89c] = function(S)
        -- 0x0003f89c JAL
        S.pc = 0x3f5e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f89c] = 1

EsoDoom.AotBlocks[0x3f8a0] = function(S)
        -- 0x0003f8a0 LUI
        S.R20 = 0x49a000
        -- 0x0003f8a4 LUI
        S.R18 = 0x4c7000
        -- 0x0003f8a8 LUI
        S.R19 = 0x4c7000
        -- 0x0003f8ac ADDI
        S.R20 = BitAnd((S.R20 + (1796)), 0xFFFFFFFF)
        -- 0x0003f8b0 ADDI
        S.R18 = BitAnd((S.R18 + (648)), 0xFFFFFFFF)
        -- 0x0003f8b4 ADDI
        S.R19 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0003f8b8 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f5f0 else S.pc = 0x3f8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8a0] = 7

EsoDoom.AotBlocks[0x3f8bc] = function(S)
        -- 0x0003f8bc JAL
        S.pc = 0x3f6b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8bc] = 1

EsoDoom.AotBlocks[0x3f8c0] = function(S)
        -- 0x0003f8c0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003f8c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003f8c8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003f8cc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003f8d0 JAL
        S.R1 = 0x3f8d4
        S.pc = 0x3f448
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8c0] = 5

EsoDoom.AotBlocks[0x3f8d4] = function(S)
        -- 0x0003f8d4 LW
        S.R14 = S.mem[(S.R3 + (420))] or 0
        -- 0x0003f8d8 LUI
        S.R15 = 0x4c7000
        -- 0x0003f8dc ADDI
        S.R15 = BitAnd((S.R15 + (1408)), 0xFFFFFFFF)
        -- 0x0003f8e0 BGEU
        if S.R15 >= S.R14 then S.pc = 0x3f904 else S.pc = 0x3f8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8d4] = 4

EsoDoom.AotBlocks[0x3f8e4] = function(S)
        -- 0x0003f8e4 LUI
        S.R9 = 0x4c7000
        -- 0x0003f8e8 ADDI
        S.R9 = BitAnd((S.R9 + (1288)), 0xFFFFFFFF)
        -- 0x0003f8ec LW
        S.R8 = S.mem[(S.R9 + (4))] or 0
        -- 0x0003f8f0 BEQ
        if S.R8 == S.R9 then S.pc = 0x3f904 else S.pc = 0x3f8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8e4] = 4

EsoDoom.AotBlocks[0x3f8f4] = function(S)
        -- 0x0003f8f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f8f8 JAL
        S.R1 = 0x3f8fc
        S.pc = 0x3f528
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8f4] = 2

EsoDoom.AotBlocks[0x3f8fc] = function(S)
        -- 0x0003f8fc LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003f900 BNE
        if S.R8 ~= S.R9 then S.pc = 0x3f8f4 else S.pc = 0x3f904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8fc] = 2

EsoDoom.AotBlocks[0x3f904] = function(S)
        -- 0x0003f904 LW
        S.R8 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003f908 LUI
        S.R9 = 0x49a000
        -- 0x0003f90c ADDI
        S.R9 = BitAnd((S.R9 + (1796)), 0xFFFFFFFF)
        -- 0x0003f910 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f914 BLTU
        if S.R8 < S.R9 then S.pc = 0x3f938 else S.pc = 0x3f918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f904] = 5

EsoDoom.AotBlocks[0x3f910] = function(S)
        -- 0x0003f910 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f914 BLTU
        if S.R8 < S.R9 then S.pc = 0x3f938 else S.pc = 0x3f918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f910] = 2

EsoDoom.AotBlocks[0x3f918] = function(S)
        -- 0x0003f918 LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x0003f91c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f920 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f910 else S.pc = 0x3f924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f918] = 3

EsoDoom.AotBlocks[0x3f924] = function(S)
        -- 0x0003f924 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003f928 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003f92c ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f930 JAL
        S.R1 = 0x3f934
        S.pc = 0x3d604
        return
end
EsoDoom.AotBlockInsnCounts[0x3f924] = 4

EsoDoom.AotBlocks[0x3f934] = function(S)
        -- 0x0003f934 BGEU
        if S.R8 >= S.R9 then S.pc = 0x3f918 else S.pc = 0x3f938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f934] = 1

EsoDoom.AotBlocks[0x3f938] = function(S)
        -- 0x0003f938 LW
        S.R15 = S.mem[(S.R3 + (224))] or 0
        -- 0x0003f93c BEQ
        if S.R15 == S.R0 then S.pc = 0x3f954 else S.pc = 0x3f940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f938] = 2

EsoDoom.AotBlocks[0x3f940] = function(S)
        -- 0x0003f940 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f944 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f948 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003f94c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003f950 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f940] = 5

EsoDoom.AotBlocks[0x3f954] = function(S)
        -- 0x0003f954 LW
        S.R8 = S.mem[(S.R3 + (164))] or 0
        -- 0x0003f958 LW
        S.R14 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003f95c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003f960 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x0003f964 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f968 LH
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
          S.R15 = h end
        -- 0x0003f96c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003f970 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f974 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f9e4 else S.pc = 0x3f978 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f954] = 9

EsoDoom.AotBlocks[0x3f978] = function(S)
        -- 0x0003f978 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003f97c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f9f0 else S.pc = 0x3f980 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f978] = 2

EsoDoom.AotBlocks[0x3f980] = function(S)
        -- 0x0003f980 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f984 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f988 LUI
        S.R14 = 0x4a1000
        -- 0x0003f98c SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003f990 ADDI
        S.R14 = BitAnd((S.R14 + (1604)), 0xFFFFFFFF)
        -- 0x0003f994 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f998 LUI
        S.R13 = 0x4c9000
        -- 0x0003f99c LUI
        S.R14 = 0x4ca000
        -- 0x0003f9a0 LW
        S.R12 = S.mem[(S.R8 + (252))] or 0
        -- 0x0003f9a4 ADDI
        S.R13 = BitAnd((S.R13 + (1708)), 0xFFFFFFFF)
        -- 0x0003f9a8 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x0003f9ac SW
        S.mem[(S.R3 + (416))] = S.R13
        -- 0x0003f9b0 SW
        S.mem[(S.R3 + (412))] = S.R14
        -- 0x0003f9b4 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003f9b8 BEQ
        if S.R12 == S.R0 then S.pc = 0x3f9c4 else S.pc = 0x3f9bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f980] = 15

EsoDoom.AotBlocks[0x3f998] = function(S)
        -- 0x0003f998 LUI
        S.R13 = 0x4c9000
        -- 0x0003f99c LUI
        S.R14 = 0x4ca000
        -- 0x0003f9a0 LW
        S.R12 = S.mem[(S.R8 + (252))] or 0
        -- 0x0003f9a4 ADDI
        S.R13 = BitAnd((S.R13 + (1708)), 0xFFFFFFFF)
        -- 0x0003f9a8 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x0003f9ac SW
        S.mem[(S.R3 + (416))] = S.R13
        -- 0x0003f9b0 SW
        S.mem[(S.R3 + (412))] = S.R14
        -- 0x0003f9b4 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003f9b8 BEQ
        if S.R12 == S.R0 then S.pc = 0x3f9c4 else S.pc = 0x3f9bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f998] = 9

EsoDoom.AotBlocks[0x3f9bc] = function(S)
        -- 0x0003f9bc ADDI
        S.R10 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0003f9c0 JAL
        S.R1 = 0x3f9c4
        S.pc = 0x3f264
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9bc] = 2

EsoDoom.AotBlocks[0x3f9c4] = function(S)
        -- 0x0003f9c4 LW
        S.R15 = S.mem[(S.R8 + (268))] or 0
        -- 0x0003f9c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f940 else S.pc = 0x3f9cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9c4] = 2

EsoDoom.AotBlocks[0x3f9cc] = function(S)
        -- 0x0003f9cc ADDI
        S.R10 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0003f9d0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f9d4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f9d8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003f9dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003f9e0 JAL
        S.pc = 0x3f264
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9cc] = 6

EsoDoom.AotBlocks[0x3f9e4] = function(S)
        -- 0x0003f9e4 LUI
        S.R15 = 0x4a1000
        -- 0x0003f9e8 ADDI
        S.R15 = BitAnd((S.R15 + (1604)), 0xFFFFFFFF)
        -- 0x0003f9ec JAL
        S.pc = 0x3f998
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9e4] = 3

EsoDoom.AotBlocks[0x3f9f0] = function(S)
        -- 0x0003f9f0 LUI
        S.R15 = 0x4a2000
        -- 0x0003f9f4 ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x0003f9f8 JAL
        S.pc = 0x3f998
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9f0] = 3

EsoDoom.AotBlocks[0x3f9fc] = function(S)
        -- 0x0003f9fc ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0003fa00 SW
        S.mem[(S.R2 + (108))] = S.R8
        -- 0x0003fa04 SW
        S.mem[(S.R2 + (104))] = S.R9
        -- 0x0003fa08 SW
        S.mem[(S.R2 + (100))] = S.R18
        -- 0x0003fa0c SW
        S.mem[(S.R2 + (96))] = S.R19
        -- 0x0003fa10 SW
        S.mem[(S.R2 + (92))] = S.R20
        -- 0x0003fa14 SW
        S.mem[(S.R2 + (88))] = S.R21
        -- 0x0003fa18 SW
        S.mem[(S.R2 + (84))] = S.R22
        -- 0x0003fa1c SW
        S.mem[(S.R2 + (80))] = S.R23
        -- 0x0003fa20 SW
        S.mem[(S.R2 + (76))] = S.R24
        -- 0x0003fa24 SW
        S.mem[(S.R2 + (72))] = S.R25
        -- 0x0003fa28 SW
        S.mem[(S.R2 + (68))] = S.R26
        -- 0x0003fa2c SW
        S.mem[(S.R2 + (64))] = S.R27
        -- 0x0003fa30 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa34 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa38 LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa3c SB
        do local a = S.R2 + (3)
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
        -- 0x0003fa40 SB
        do local a = S.R2 + (2)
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
        -- 0x0003fa44 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa48 LBU
        do local a = S.R11 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa4c SB
        do local a = S.R2 + (1)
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
        -- 0x0003fa50 LBU
        do local a = S.R11 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa54 SB
        do local a = S.R2 + (0)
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
        -- 0x0003fa58 SB
        do local a = S.R2 + (7)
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
        -- 0x0003fa5c LBU
        do local a = S.R11 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa60 LBU
        do local a = S.R11 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa64 SB
        do local a = S.R2 + (6)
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
        -- 0x0003fa68 LBU
        do local a = S.R11 + (8); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa6c SB
        do local a = S.R2 + (5)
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
        -- 0x0003fa70 SB
        do local a = S.R2 + (4)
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
        -- 0x0003fa74 LBU
        do local a = S.R11 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa78 SB
        do local a = S.R2 + (11)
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
        -- 0x0003fa7c LBU
        do local a = S.R11 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa80 LBU
        do local a = S.R11 + (11); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa84 SB
        do local a = S.R2 + (10)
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
        -- 0x0003fa88 SB
        do local a = S.R2 + (9)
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
        -- 0x0003fa8c LBU
        do local a = S.R11 + (12); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa90 SB
        do local a = S.R2 + (8)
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
        -- 0x0003fa94 LBU
        do local a = S.R11 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa98 LBU
        do local a = S.R11 + (14); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fa9c SB
        do local a = S.R2 + (15)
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
        -- 0x0003faa0 LBU
        do local a = S.R11 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003faa4 SB
        do local a = S.R2 + (14)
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
        -- 0x0003faa8 LBU
        do local a = S.R11 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003faac SB
        do local a = S.R2 + (13)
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
        -- 0x0003fab0 SB
        do local a = S.R2 + (12)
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
        -- 0x0003fab4 LBU
        do local a = S.R11 + (17); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fab8 LBU
        do local a = S.R11 + (18); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fabc SB
        do local a = S.R2 + (19)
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
        -- 0x0003fac0 LBU
        do local a = S.R11 + (19); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fac4 SB
        do local a = S.R2 + (18)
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
        -- 0x0003fac8 SB
        do local a = S.R2 + (17)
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
        -- 0x0003facc LBU
        do local a = S.R11 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fad0 LBU
        do local a = S.R11 + (21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fad4 SB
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
        -- 0x0003fad8 LBU
        do local a = S.R11 + (22); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fadc SB
        do local a = S.R2 + (23)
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
        -- 0x0003fae0 SB
        do local a = S.R2 + (22)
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
        -- 0x0003fae4 LBU
        do local a = S.R11 + (23); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fae8 LBU
        do local a = S.R11 + (24); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003faec SB
        do local a = S.R2 + (21)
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
        -- 0x0003faf0 LW
        S.R26 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003faf4 LW
        S.R24 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003faf8 LBU
        do local a = S.R11 + (25); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fafc SB
        do local a = S.R2 + (20)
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
        -- 0x0003fb00 SB
        do local a = S.R2 + (27)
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
        -- 0x0003fb04 LBU
        do local a = S.R11 + (27); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb08 LBU
        do local a = S.R11 + (26); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb0c LBU
        do local a = S.R11 + (30); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb10 SB
        do local a = S.R2 + (24)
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
        -- 0x0003fb14 LBU
        do local a = S.R11 + (29); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb18 SB
        do local a = S.R2 + (25)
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
        -- 0x0003fb1c LBU
        do local a = S.R11 + (31); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb20 SB
        do local a = S.R2 + (30)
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
        -- 0x0003fb24 SB
        do local a = S.R2 + (29)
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
        -- 0x0003fb28 LBU
        do local a = S.R11 + (32); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb2c LBU
        do local a = S.R11 + (33); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb30 SB
        do local a = S.R2 + (28)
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
        -- 0x0003fb34 LBU
        do local a = S.R11 + (34); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb38 SB
        do local a = S.R2 + (35)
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
        -- 0x0003fb3c SB
        do local a = S.R2 + (34)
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
        -- 0x0003fb40 LBU
        do local a = S.R11 + (35); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb44 LBU
        do local a = S.R11 + (36); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb48 SB
        do local a = S.R2 + (33)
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
        -- 0x0003fb4c LBU
        do local a = S.R11 + (37); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb50 SB
        do local a = S.R2 + (26)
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
        -- 0x0003fb54 SB
        do local a = S.R2 + (32)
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
        -- 0x0003fb58 LBU
        do local a = S.R11 + (28); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb5c LBU
        do local a = S.R11 + (38); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb60 SB
        do local a = S.R2 + (39)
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
        -- 0x0003fb64 LBU
        do local a = S.R11 + (39); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb68 SB
        do local a = S.R2 + (38)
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
        -- 0x0003fb6c LBU
        do local a = S.R11 + (40); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb70 SB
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
        -- 0x0003fb74 SB
        do local a = S.R2 + (37)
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
        -- 0x0003fb78 SB
        do local a = S.R2 + (36)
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
        -- 0x0003fb7c LBU
        do local a = S.R11 + (41); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb80 SB
        do local a = S.R2 + (43)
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
        -- 0x0003fb84 LBU
        do local a = S.R11 + (43); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb88 LBU
        do local a = S.R11 + (42); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb8c SB
        do local a = S.R2 + (42)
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
        -- 0x0003fb90 SB
        do local a = S.R2 + (40)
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
        -- 0x0003fb94 LBU
        do local a = S.R11 + (44); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb98 LBU
        do local a = S.R11 + (45); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb9c ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003fba0 SB
        do local a = S.R2 + (41)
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
        -- 0x0003fba4 SB
        do local a = S.R2 + (47)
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
        -- 0x0003fba8 LBU
        do local a = S.R11 + (46); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbac SLLI
        S.R14 = BitAnd((S.R24 * 32), 0xFFFFFFFF)
        -- 0x0003fbb0 SB
        do local a = S.R2 + (46)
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
        -- 0x0003fbb4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R24, 27), 0xFFFFFFFF)
        -- 0x0003fbb8 LBU
        do local a = S.R11 + (47); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbbc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003fbc0 LBU
        do local a = S.R11 + (48); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbc4 SB
        do local a = S.R2 + (45)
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
        -- 0x0003fbc8 SB
        do local a = S.R2 + (44)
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
        -- 0x0003fbcc LBU
        do local a = S.R11 + (49); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbd0 LBU
        do local a = S.R11 + (50); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbd4 SB
        do local a = S.R2 + (51)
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
        -- 0x0003fbd8 LBU
        do local a = S.R11 + (51); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbdc SB
        do local a = S.R2 + (50)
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
        -- 0x0003fbe0 SB
        do local a = S.R2 + (49)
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
        -- 0x0003fbe4 LBU
        do local a = S.R11 + (52); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbe8 LBU
        do local a = S.R11 + (53); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbec SB
        do local a = S.R2 + (48)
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
        -- 0x0003fbf0 LBU
        do local a = S.R11 + (54); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbf4 SB
        do local a = S.R2 + (55)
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
        -- 0x0003fbf8 SB
        do local a = S.R2 + (54)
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
        -- 0x0003fbfc LBU
        do local a = S.R11 + (55); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc00 LBU
        do local a = S.R11 + (56); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc04 SB
        do local a = S.R2 + (53)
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
        -- 0x0003fc08 LBU
        do local a = S.R11 + (57); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc0c SB
        do local a = S.R2 + (52)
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
        -- 0x0003fc10 SB
        do local a = S.R2 + (59)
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
        -- 0x0003fc14 SB
        do local a = S.R2 + (58)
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
        -- 0x0003fc18 LBU
        do local a = S.R11 + (59); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc1c LW
        S.R16 = S.mem[(S.R23 + (4))] or 0
        -- 0x0003fc20 LW
        S.R31 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003fc24 SB
        do local a = S.R2 + (56)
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
        -- 0x0003fc28 LBU
        do local a = S.R11 + (61); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc2c LBU
        do local a = S.R11 + (60); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc30 SLLI
        S.R17 = BitAnd((S.R16 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fc34 SB
        do local a = S.R2 + (62)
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
        -- 0x0003fc38 LBU
        do local a = S.R11 + (62); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc3c LW
        S.R16 = S.mem[(S.R23 + (16))] or 0
        -- 0x0003fc40 LUI
        S.R15 = 0x5a828000
        -- 0x0003fc44 ADDI
        S.R15 = BitAnd((S.R15 + (-1639)), 0xFFFFFFFF)
        -- 0x0003fc48 SB
        do local a = S.R2 + (61)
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
        -- 0x0003fc4c ADD
        S.R13 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x0003fc50 SB
        do local a = S.R2 + (63)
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
        -- 0x0003fc54 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003fc58 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0003fc5c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003fc60 LW
        S.R10 = S.mem[(S.R23 + (4))] or 0
        -- 0x0003fc64 LBU
        do local a = S.R11 + (58); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc68 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R26, S.R14), 0xFFFFFFFF)
        -- 0x0003fc6c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x0003fc70 LW
        S.R10 = S.mem[(S.R23 + (12))] or 0
        -- 0x0003fc74 SB
        do local a = S.R2 + (57)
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
        -- 0x0003fc78 LW
        S.R12 = S.mem[(S.R23 + (4))] or 0
        -- 0x0003fc7c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x0003fc80 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003fc84 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R24, 2), 0xFFFFFFFF)
        -- 0x0003fc88 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x0003fc8c SLLI
        S.R5 = BitAnd((S.R24 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fc90 ADD
        S.R17 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x0003fc94 ADD
        S.R5 = BitAnd((S.R5 + S.R16), 0xFFFFFFFF)
        -- 0x0003fc98 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003fc9c SLLI
        S.R16 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0003fca0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x0003fca4 ADD
        S.R28 = BitAnd((S.R28 + S.R16), 0xFFFFFFFF)
        -- 0x0003fca8 LW
        S.R16 = S.mem[(S.R23 + (12))] or 0
        -- 0x0003fcac XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R26, S.R17), 0xFFFFFFFF)
        -- 0x0003fcb0 ADD
        S.R10 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003fcb4 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R24)
        -- 0x0003fcb8 LW
        S.R30 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003fcbc ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003fcc0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R26), 0xFFFFFFFF)
        -- 0x0003fcc4 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003fcc8 ADD
        S.R28 = BitAnd((S.R28 + S.R13), 0xFFFFFFFF)
        -- 0x0003fccc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0003fcd0 LW
        S.R29 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003fcd4 ADD
        S.R16 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0003fcd8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0003fcdc AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R14)
        -- 0x0003fce0 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fce4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003fce8 SLLI
        S.R6 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0003fcec ADD
        S.R16 = BitAnd((S.R16 + S.R26), 0xFFFFFFFF)
        -- 0x0003fcf0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x0003fcf4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x0003fcf8 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003fcfc ADD
        S.R10 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x0003fd00 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R5, S.R14), 0xFFFFFFFF)
        -- 0x0003fd04 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0003fd08 AND
        S.R16 = EsoDoom.BitAnd(S.R16, S.R28)
        -- 0x0003fd0c ADD
        S.R13 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x0003fd10 LW
        S.R6 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003fd14 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003fd18 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x0003fd1c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x0003fd20 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fd24 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0003fd28 ADD
        S.R16 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x0003fd2c SLLI
        S.R17 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x0003fd30 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0003fd34 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003fd38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003fd3c ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003fd40 AND
        S.R17 = EsoDoom.BitAnd(S.R17, S.R10)
        -- 0x0003fd44 ADD
        S.R16 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003fd48 ADD
        S.R5 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x0003fd4c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0003fd50 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003fd54 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x0003fd58 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fd5c ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0003fd60 ADD
        S.R17 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x0003fd64 SLLI
        S.R7 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0003fd68 SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x0003fd6c ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003fd70 ADD
        S.R5 = BitAnd((S.R5 + S.R17), 0xFFFFFFFF)
        -- 0x0003fd74 ADD
        S.R7 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003fd78 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x0003fd7c ADD
        S.R7 = BitAnd((S.R7 + S.R14), 0xFFFFFFFF)
        -- 0x0003fd80 AND
        S.R14 = EsoDoom.BitAnd(S.R17, S.R13)
        -- 0x0003fd84 LW
        S.R27 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003fd88 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0003fd8c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003fd90 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fd94 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003fd98 ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x0003fd9c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x0003fda0 SLLI
        S.R7 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0003fda4 ADD
        S.R17 = BitAnd((S.R17 + S.R7), 0xFFFFFFFF)
        -- 0x0003fda8 ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x0003fdac ADD
        S.R7 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0003fdb0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x0003fdb4 ADD
        S.R7 = BitAnd((S.R7 + S.R28), 0xFFFFFFFF)
        -- 0x0003fdb8 AND
        S.R28 = EsoDoom.BitAnd(S.R14, S.R5)
        -- 0x0003fdbc LW
        S.R20 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003fdc0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x0003fdc4 SLLI
        S.R14 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fdc8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x0003fdcc ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003fdd0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x0003fdd4 SLLI
        S.R7 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x0003fdd8 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0003fddc ADD
        S.R28 = BitAnd((S.R28 + S.R7), 0xFFFFFFFF)
        -- 0x0003fde0 ADD
        S.R28 = BitAnd((S.R28 + S.R5), 0xFFFFFFFF)
        -- 0x0003fde4 ADD
        S.R7 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0003fde8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0003fdec ADD
        S.R7 = BitAnd((S.R7 + S.R10), 0xFFFFFFFF)
        -- 0x0003fdf0 AND
        S.R10 = EsoDoom.BitAnd(S.R5, S.R17)
        -- 0x0003fdf4 LW
        S.R25 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003fdf8 SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0003fdfc XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x0003fe00 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fe04 ADD
        S.R17 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x0003fe08 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe0c SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x0003fe10 SLLI
        S.R7 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0003fe14 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe18 ADD
        S.R5 = BitAnd((S.R5 + S.R10), 0xFFFFFFFF)
        -- 0x0003fe1c ADD
        S.R7 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0003fe20 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0003fe24 LW
        S.R8 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003fe28 ADD
        S.R7 = BitAnd((S.R7 + S.R13), 0xFFFFFFFF)
        -- 0x0003fe2c AND
        S.R13 = EsoDoom.BitAnd(S.R10, S.R28)
        -- 0x0003fe30 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x0003fe34 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fe38 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0003fe3c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0003fe40 SLLI
        S.R10 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0003fe44 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x0003fe48 ADD
        S.R13 = BitAnd((S.R13 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe4c ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0003fe50 ADD
        S.R9 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0003fe54 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R17, S.R28), 0xFFFFFFFF)
        -- 0x0003fe58 ADD
        S.R13 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003fe5c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003fe60 AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R5)
        -- 0x0003fe64 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0003fe68 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x0003fe6c SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fe70 LW
        S.R7 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003fe74 ADD
        S.R5 = BitAnd((S.R5 + S.R10), 0xFFFFFFFF)
        -- 0x0003fe78 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003fe7c SLLI
        S.R10 = BitAnd((S.R9 * 32), 0xFFFFFFFF)
        -- 0x0003fe80 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 27), 0xFFFFFFFF)
        -- 0x0003fe84 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003fe88 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003fe8c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R5), 0xFFFFFFFF)
        -- 0x0003fe90 ADD
        S.R10 = BitAnd((S.R7 + S.R15), 0xFFFFFFFF)
        -- 0x0003fe94 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x0003fe98 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003fe9c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0003fea0 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R9, 2), 0xFFFFFFFF)
        -- 0x0003fea4 SLLI
        S.R9 = BitAnd((S.R9 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fea8 LW
        S.R22 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003feac ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x0003feb0 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003feb4 SLLI
        S.R17 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0003feb8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x0003febc ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003fec0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003fec4 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R9), 0xFFFFFFFF)
        -- 0x0003fec8 ADD
        S.R17 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0003fecc AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R13)
        -- 0x0003fed0 ADD
        S.R17 = BitAnd((S.R17 + S.R28), 0xFFFFFFFF)
        -- 0x0003fed4 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R5), 0xFFFFFFFF)
        -- 0x0003fed8 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0003fedc SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fee0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003fee4 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x0003fee8 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0003feec SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x0003fef0 SLLI
        S.R17 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0003fef4 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0003fef8 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0003fefc XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R9, S.R13), 0xFFFFFFFF)
        -- 0x0003ff00 ADD
        S.R17 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003ff04 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x0003ff08 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0003ff0c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R9), 0xFFFFFFFF)
        -- 0x0003ff10 ADD
        S.R17 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x0003ff14 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ff18 LW
        S.R5 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003ff1c ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x0003ff20 ADD
        S.R17 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0003ff24 SLLI
        S.R19 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0003ff28 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x0003ff2c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0003ff30 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ff34 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0003ff38 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0003ff3c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x0003ff40 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x0003ff44 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0003ff48 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0003ff4c SB
        do local a = S.R2 + (60)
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
        -- 0x0003ff50 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x0003ff54 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003ff58 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x0003ff5c SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x0003ff60 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0003ff64 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ff68 ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x0003ff6c ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0003ff70 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x0003ff74 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003ff78 ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x0003ff7c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x0003ff80 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0003ff84 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0003ff88 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0003ff8c SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x0003ff90 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x0003ff94 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0003ff98 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003ff9c ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0003ffa0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0003ffa4 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ffa8 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0003ffac XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x0003ffb0 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003ffb4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0003ffb8 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0003ffbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x0003ffc0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x0003ffc4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x0003ffc8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x0003ffcc SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0003ffd0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x0003ffd4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x0003ffd8 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0003ffdc SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0003ffe0 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ffe4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0003ffe8 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0003ffec SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0003fff0 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0003fff4 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x0003fff8 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0003fffc ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x00040000 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x00040004 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x00040008 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x0004000c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040010 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040014 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040018 SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0004001c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040020 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040024 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040028 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0004002c SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040030 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040034 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040038 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0004003c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040040 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040044 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040048 ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004004c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040050 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040054 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040060 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040064 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x00040068 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x0004006c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040070 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040078 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x0004007c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040080 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000400e8 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000400f0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000400f8 SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000400fc XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0004010c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00040110 LUI
        S.R9 = 0x6ed9f000
        -- 0x00040114 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040118 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x0004011c ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040120 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040124 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040128 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040134 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040140 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x00040148 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004014c SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040154 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x00040158 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x0004015c ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040164 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040168 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x0004016c ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040170 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040174 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x0004017c ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040180 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040190 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040194 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x000401a4 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x000401a8 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000401ac SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000401c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000401cc ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000401d4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000401d8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000401dc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000401e0 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000401e4 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000401e8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000401f0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000401f4 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000401f8 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000401fc SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040200 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x00040208 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004020c ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x00040214 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00040218 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040220 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x00040228 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004022c SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040230 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040234 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040238 ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x0004023c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040240 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040254 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040258 ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x0004025c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040260 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040264 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x00040268 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040270 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x0004027c ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040280 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040284 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x00040288 SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x0004028c ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040290 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040294 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040298 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004029c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x000402a4 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000402a8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x000402b8 ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000402bc SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000402c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000402c8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000402cc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000402e0 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000402e4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000402f0 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000402f4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000402f8 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x00040300 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040304 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x0004030c ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040310 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040314 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040318 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x0004032c ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040330 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x00040338 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x0004033c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040340 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x00040348 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x0004034c SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040354 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x00040358 ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x0004035c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040360 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040374 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040378 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040384 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x00040388 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040390 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040394 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x00040398 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000403a0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000403a4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x000403b8 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000403bc XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000403cc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000403d8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000403dc SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000403e4 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000403e8 ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000403ec SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000403f0 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x00040404 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x00040408 ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040410 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040418 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040420 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040424 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040428 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x0004042c ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040430 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040434 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x0004043c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040440 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040444 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x0004044c ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040450 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x0004045c ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040460 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x00040468 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040470 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x00040478 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004047c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040490 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040494 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x00040498 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x000404a4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x000404a8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x000404b0 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x000404b4 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x000404b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000404bc ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000404c0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000404c4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000404cc SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000404d0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000404d4 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000404dc ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000404e0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000404ec XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000404f0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000404f8 ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000404fc SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040500 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x00040508 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x0004050c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040520 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040524 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040528 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040530 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x00040538 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00040548 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004054c ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040550 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040554 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x00040568 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x0004056c ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040570 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040580 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040588 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x0004058c SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040590 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x00040598 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004059c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x000405b0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000405b4 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x000405b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000405c0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000405c8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000405d0 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000405d4 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000405d8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000405e0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000405e4 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000405f8 ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000405fc ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040604 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040608 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040618 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x0004061c SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040628 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040630 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040634 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x00040638 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x0004063c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040640 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040644 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x0004064c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040650 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040654 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x00040658 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040660 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040668 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040670 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040674 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x00040688 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x0004068c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040694 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040698 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x0004069c ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000406a4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000406a8 SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x000406b0 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x000406b8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000406bc SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000406c4 LUI
        S.R9 = 0x8f1bc000
        -- 0x000406c8 ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000406cc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000406d0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000406dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000406e8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000406ec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000406f0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000406f4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000406f8 AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000406fc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040700 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040704 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040708 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040714 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040718 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004071c SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040720 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040730 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040734 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040738 AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x0004073c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040740 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040744 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004074c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040750 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040754 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040758 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x0004076c ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040770 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040778 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x0004077c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040784 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040788 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x0004078c ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040790 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040794 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040798 AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x0004079c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000407a0 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x000407a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x000407a8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x000407ac ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000407b0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000407b4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000407bc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000407c0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000407cc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000407d0 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000407d4 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000407d8 AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000407dc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000407e0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000407e4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000407e8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000407ec SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000407f0 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000407f4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000407f8 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000407fc ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040800 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040804 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040818 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004081c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040820 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040824 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040828 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x0004082c ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040830 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040834 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040838 AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x0004083c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040840 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040844 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040848 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040854 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040858 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x0004085c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x00040868 ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0004086c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040874 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040878 AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x0004087c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040880 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040884 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040888 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x0004088c SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040890 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040894 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x00040898 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x0004089c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000408a0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000408a4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000408b8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000408bc ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000408c0 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000408c4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000408c8 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000408cc ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000408d0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000408d4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000408d8 AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000408dc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000408e0 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000408e4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000408e8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000408f4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000408f8 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000408fc SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040908 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x0004090c ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040914 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040918 AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x0004091c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040920 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040924 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040928 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x0004092c SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040930 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040934 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040938 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x0004093c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040940 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040944 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040958 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x0004095c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040960 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040964 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040968 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004096c ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040970 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040974 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040978 AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x0004097c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040980 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040984 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040988 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040994 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040998 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0004099c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x000409a8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x000409ac ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x000409b4 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x000409b8 AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x000409bc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x000409c0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x000409c4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000409c8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000409cc SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000409d0 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000409d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000409d8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409dc ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x000409e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000409e4 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000409ec ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x000409f0 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000409f8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000409fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040a00 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040a04 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040a08 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a0c ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040a10 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040a14 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040a18 AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040a1c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040a20 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040a24 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040a28 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040a34 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040a38 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040a3c SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040a48 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040a4c ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040a54 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040a58 AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040a5c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040a60 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040a64 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a68 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040a6c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040a70 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040a74 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040a78 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040a7c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a80 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040a84 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040a8c ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040a90 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040a98 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a9c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040aa0 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040aa4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040aa8 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040aac ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040ab0 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040ab4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040ab8 AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040abc XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ac0 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ac4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040ac8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040ad4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ad8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040adc SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040aec ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040af4 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040af8 AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040afc XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040b00 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040b04 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b08 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040b0c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040b10 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040b14 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040b18 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040b1c ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b20 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040b24 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040b2c ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040b30 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040b38 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040b3c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040b40 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040b44 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040b48 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b4c ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040b50 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040b54 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040b58 AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040b5c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040b60 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040b64 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040b68 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040b74 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040b78 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040b7c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040b88 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040b8c ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040b94 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040b98 AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b9c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040ba0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040ba4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ba8 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040bac SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040bb0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040bb4 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040bb8 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040bbc ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040bc4 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040bcc ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd0 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040bd8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040bdc ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040be0 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040be4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040be8 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bec ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040bf0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040bf4 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040bf8 AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040bfc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040c00 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040c04 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040c08 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040c14 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040c18 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040c1c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040c28 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040c2c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040c34 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040c38 AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040c3c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040c40 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040c44 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c48 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040c4c SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040c50 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040c54 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040c58 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040c5c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c60 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040c64 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040c6c ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040c74 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040c78 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040c7c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c80 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040c84 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040c88 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c8c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040c90 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040c94 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040c98 AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040c9c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040ca0 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040ca4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040ca8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040cb0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040cb4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040cb8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040cbc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040cc8 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040ccc ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040cd4 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040cd8 AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040cdc OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040ce0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040ce4 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040ce8 SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040cec XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040cf0 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040cf4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040cf8 ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040cfc ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040d00 LUI
        S.R19 = 0xca62c000
        -- 0x00040d04 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040d08 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040d0c ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040d18 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040d1c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d20 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d24 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040d2c ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040d30 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040d34 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040d40 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040d48 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040d54 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040d5c ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040d60 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040d64 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d68 ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040d6c ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040d74 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040d7c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040d80 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040d84 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040d88 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040d8c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040d90 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040d94 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040d98 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040d9c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040da8 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040dac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040dbc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040dc0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040dc4 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040dc8 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040dcc XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040dd0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040dd4 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040dd8 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040de0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040de4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040de8 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040dec SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040df0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040df8 ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040dfc ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040e00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040e04 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040e0c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040e10 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040e14 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040e18 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040e1c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040e24 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040e28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040e2c ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040e30 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040e34 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e38 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040e3c ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040e44 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040e48 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040e50 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040e54 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040e5c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040e60 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040e64 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040e68 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040e6c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040e70 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040e74 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040e78 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e7c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e84 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040e8c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040e90 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040e98 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040e9c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040ea4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ea8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040eb8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040ec4 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ec8 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ed0 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040ed4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040ed8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040ee0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040eec ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ef0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040ef4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040efc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040f00 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040f18 ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00040f1c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00040f20 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040f30 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040f34 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f38 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040f3c SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040f60 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040f64 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040f68 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040f78 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040f7c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f84 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040fa8 ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00040fac XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040fb0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040fc0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040fc4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fc8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040fcc SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040ff0 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00040ff4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040ff8 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00041008 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004100c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041010 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00041014 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00041038 ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x0004103c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041040 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041050 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041054 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041058 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x0004105c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041080 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x00041088 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x0004108c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x000410a0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x000410a8 SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000410ac ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410b0 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x000410b4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000410c0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000410c4 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000410c8 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000410d0 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000410dc ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000410e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000410e8 SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000410ec ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000410f0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000410f8 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000410fc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x0004110c ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x00041110 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00041118 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041124 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00041128 SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x0004112c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041130 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x00041138 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041144 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x00041148 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x0004114c ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041154 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00041158 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x00041168 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x0004116c ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041170 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041174 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00041178 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004117c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00041188 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041194 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x00041198 ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x0004119c ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x000411a0 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x000411a4 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x000411a8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x000411b0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000411b4 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x000411b8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000411bc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000411c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000411c8 SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000411cc SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000411d0 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000411d4 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000411d8 ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000411e0 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000411e4 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000411e8 ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000411f0 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000411f8 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00041200 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x00041204 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x00041208 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00041218 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004121c SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041220 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041224 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00041228 ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00041238 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0004123c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041240 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041244 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00041248 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004124c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041250 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041254 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041260 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041264 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x00041268 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041270 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004127c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041280 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041284 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x0004128c ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041290 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041294 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0004129c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000412a0 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000412a4 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000412a8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000412b0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000412b4 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x000412b8 LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000412bc ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000412c0 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000412cc SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000412d0 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000412d4 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000412d8 SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000412dc SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000412e0 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000412e4 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000412e8 LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000412ec LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000412f0 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000412f4 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000412f8 LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000412fc LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x00041300 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x00041304 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00041308 LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004130c ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00041310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9fc] = 1606

