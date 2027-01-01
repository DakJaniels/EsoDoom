-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x3dde4] = function(S)
        -- 0x0003dde4 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0003dde8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003ddec LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003ddf0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ddf4 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003ddf8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ddfc LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003de00 JAL
        S.R1 = 0x3de04
        S.pc = 0x3c388
        return
end
EsoDoom.AotBlockInsnCounts[0x3dde4] = 8

EsoDoom.AotBlocks[0x3ddec] = function(S)
        -- 0x0003ddec LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003ddf0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ddf4 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003ddf8 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003ddfc LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003de00 JAL
        S.R1 = 0x3de04
        S.pc = 0x3c388
        return
end
EsoDoom.AotBlockInsnCounts[0x3ddec] = 6

EsoDoom.AotBlocks[0x3de04] = function(S)
        -- 0x0003de04 LUI
        S.R14 = 0x6e000
        -- 0x0003de08 ADDI
        S.R14 = BitAnd((S.R14 + (-1116)), 0xFFFFFFFF)
        -- 0x0003de0c SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0003de10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003de14 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003de18 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003de1c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003de20 JAL
        S.R1 = 0x3de24
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3de04] = 8

EsoDoom.AotBlocks[0x3de24] = function(S)
        -- 0x0003de24 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003de28 LUI
        S.R18 = 0x4a2000
        -- 0x0003de2c SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0003de30 ADDI
        S.R18 = BitAnd((S.R18 + (580)), 0xFFFFFFFF)
        -- 0x0003de34 SW
        S.mem[(S.R15 + (4))] = S.R8
        -- 0x0003de38 SW
        S.mem[(S.R15 + (8))] = S.R20
        -- 0x0003de3c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003de40 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003de44 SW
        S.mem[(S.R3 + (336))] = S.R10
        -- 0x0003de48 LW
        S.R10 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003de4c LW
        S.R12 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003de50 SW
        S.mem[(S.R3 + (352))] = S.R8
        -- 0x0003de54 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0003de58 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003de5c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0003de60 SW
        S.mem[(S.R3 + (348))] = S.R15
        -- 0x0003de64 JAL
        S.R1 = 0x3de68
        S.pc = 0x3c430
        return
end
EsoDoom.AotBlockInsnCounts[0x3de24] = 17

EsoDoom.AotBlocks[0x3de68] = function(S)
        -- 0x0003de68 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003de6c SW
        S.mem[(S.R3 + (332))] = S.R10
        -- 0x0003de70 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0003de74 BLT
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e138 else S.pc = 0x3de78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de68] = 4

EsoDoom.AotBlocks[0x3de78] = function(S)
        -- 0x0003de78 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0003de7c LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003de80 LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003de84 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003de88 LW
        S.R17 = S.mem[(S.R3 + (-96))] or 0
        -- 0x0003de8c LW
        S.R28 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003de90 SUB
        S.R16 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003de94 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003de98 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0003de9c SW
        S.mem[(S.R3 + (308))] = S.R16
        -- 0x0003dea0 SW
        S.mem[(S.R3 + (368))] = S.R0
        -- 0x0003dea4 LH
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
          S.R16 = h end
        -- 0x0003dea8 SUB
        S.R11 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003deac SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003deb0 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x0003deb4 SW
        S.mem[(S.R3 + (376))] = S.R0
        -- 0x0003deb8 SW
        S.mem[(S.R3 + (372))] = S.R0
        -- 0x0003debc SW
        S.mem[(S.R3 + (364))] = S.R0
        -- 0x0003dec0 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0003dec4 BEQ
        if S.R17 == S.R0 then S.pc = 0x3e180 else S.pc = 0x3dec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de78] = 20

EsoDoom.AotBlocks[0x3de7c] = function(S)
        -- 0x0003de7c LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003de80 LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003de84 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003de88 LW
        S.R17 = S.mem[(S.R3 + (-96))] or 0
        -- 0x0003de8c LW
        S.R28 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003de90 SUB
        S.R16 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003de94 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003de98 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0003de9c SW
        S.mem[(S.R3 + (308))] = S.R16
        -- 0x0003dea0 SW
        S.mem[(S.R3 + (368))] = S.R0
        -- 0x0003dea4 LH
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
          S.R16 = h end
        -- 0x0003dea8 SUB
        S.R11 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003deac SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003deb0 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x0003deb4 SW
        S.mem[(S.R3 + (376))] = S.R0
        -- 0x0003deb8 SW
        S.mem[(S.R3 + (372))] = S.R0
        -- 0x0003debc SW
        S.mem[(S.R3 + (364))] = S.R0
        -- 0x0003dec0 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0003dec4 BEQ
        if S.R17 == S.R0 then S.pc = 0x3e180 else S.pc = 0x3dec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3de7c] = 19

EsoDoom.AotBlocks[0x3dec8] = function(S)
        -- 0x0003dec8 LW
        S.R16 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003decc SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x0003ded0 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x0003ded4 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x0003ded8 BGE
        do local a = S.R16; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e11c else S.pc = 0x3dedc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dec8] = 5

EsoDoom.AotBlocks[0x3dedc] = function(S)
        -- 0x0003dedc ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003dee0 SW
        S.mem[(S.R15 + (28))] = S.R13
        -- 0x0003dee4 SW
        S.mem[(S.R15 + (24))] = S.R6
        -- 0x0003dee8 LW
        S.R6 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003deec ADDI
        S.R30 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003def0 BGE
        do local a = S.R10; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e308 else S.pc = 0x3def4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dedc] = 6

EsoDoom.AotBlocks[0x3dee8] = function(S)
        -- 0x0003dee8 LW
        S.R6 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003deec ADDI
        S.R30 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003def0 BGE
        do local a = S.R10; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e308 else S.pc = 0x3def4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dee8] = 3

EsoDoom.AotBlocks[0x3def4] = function(S)
        -- 0x0003def4 SW
        S.mem[(S.R15 + (24))] = S.R30
        -- 0x0003def8 SW
        S.mem[(S.R15 + (32))] = S.R10
        -- 0x0003defc ADDI
        S.R31 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003df00 BLT
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df24 else S.pc = 0x3df04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3def4] = 4

EsoDoom.AotBlocks[0x3df00] = function(S)
        -- 0x0003df00 BLT
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df24 else S.pc = 0x3df04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df00] = 1

EsoDoom.AotBlocks[0x3df04] = function(S)
        -- 0x0003df04 LUI
        S.R30 = 0x4ca000
        -- 0x0003df08 ADDI
        S.R30 = BitAnd((S.R30 + (-1748)), 0xFFFFFFFF)
        -- 0x0003df0c SW
        S.mem[(S.R15 + (40))] = S.R30
        -- 0x0003df10 LUI
        S.R30 = 0x80000000
        -- 0x0003df14 ADDI
        S.R30 = BitAnd((S.R30 + (-1)), 0xFFFFFFFF)
        -- 0x0003df18 SW
        S.mem[(S.R15 + (28))] = S.R30
        -- 0x0003df1c SW
        S.mem[(S.R15 + (24))] = S.R31
        -- 0x0003df20 ADDI
        S.R30 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003df24 BLT
        do local a = S.R16; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df40 else S.pc = 0x3df28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df04] = 9

EsoDoom.AotBlocks[0x3df24] = function(S)
        -- 0x0003df24 BLT
        do local a = S.R16; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df40 else S.pc = 0x3df28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df24] = 1

EsoDoom.AotBlocks[0x3df28] = function(S)
        -- 0x0003df28 SW
        S.mem[(S.R15 + (24))] = S.R30
        -- 0x0003df2c LUI
        S.R30 = 0x4c9000
        -- 0x0003df30 ADDI
        S.R30 = BitAnd((S.R30 + (1708)), 0xFFFFFFFF)
        -- 0x0003df34 SW
        S.mem[(S.R15 + (36))] = S.R30
        -- 0x0003df38 LUI
        S.R30 = 0x80000000
        -- 0x0003df3c SW
        S.mem[(S.R15 + (32))] = S.R30
        -- 0x0003df40 LW
        S.R20 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003df44 SUB
        S.R30 = BitAnd((S.R6 - S.R14), 0xFFFFFFFF)
        -- 0x0003df48 SW
        S.mem[(S.R3 + (304))] = S.R30
        -- 0x0003df4c SUB
        S.R31 = BitAnd((S.R16 - S.R14), 0xFFFFFFFF)
        -- 0x0003df50 SW
        S.mem[(S.R3 + (300))] = S.R31
        -- 0x0003df54 LH
        do local a = S.R12 + (10); local m = a % 4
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
        -- 0x0003df58 BEQ
        if S.R7 == S.R20 then S.pc = 0x3e2a8 else S.pc = 0x3df5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df28] = 13

EsoDoom.AotBlocks[0x3df40] = function(S)
        -- 0x0003df40 LW
        S.R20 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003df44 SUB
        S.R30 = BitAnd((S.R6 - S.R14), 0xFFFFFFFF)
        -- 0x0003df48 SW
        S.mem[(S.R3 + (304))] = S.R30
        -- 0x0003df4c SUB
        S.R31 = BitAnd((S.R16 - S.R14), 0xFFFFFFFF)
        -- 0x0003df50 SW
        S.mem[(S.R3 + (300))] = S.R31
        -- 0x0003df54 LH
        do local a = S.R12 + (10); local m = a % 4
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
        -- 0x0003df58 BEQ
        if S.R7 == S.R20 then S.pc = 0x3e2a8 else S.pc = 0x3df5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df40] = 7

EsoDoom.AotBlocks[0x3df5c] = function(S)
        -- 0x0003df5c BEQ
        if S.R13 == S.R16 then S.pc = 0x3e2dc else S.pc = 0x3df60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df5c] = 1

EsoDoom.AotBlocks[0x3df60] = function(S)
        -- 0x0003df60 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003df64 SW
        S.mem[(S.R3 + (384))] = S.R21
        -- 0x0003df68 BEQ
        if S.R30 == S.R11 then S.pc = 0x3e320 else S.pc = 0x3df6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df60] = 3

EsoDoom.AotBlocks[0x3df64] = function(S)
        -- 0x0003df64 SW
        S.mem[(S.R3 + (384))] = S.R21
        -- 0x0003df68 BEQ
        if S.R30 == S.R11 then S.pc = 0x3e320 else S.pc = 0x3df6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df64] = 2

EsoDoom.AotBlocks[0x3df6c] = function(S)
        -- 0x0003df6c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003df70 SW
        S.mem[(S.R3 + (380))] = S.R17
        -- 0x0003df74 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3df7c else S.pc = 0x3df78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df6c] = 3

EsoDoom.AotBlocks[0x3df70] = function(S)
        -- 0x0003df70 SW
        S.mem[(S.R3 + (380))] = S.R17
        -- 0x0003df74 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3df7c else S.pc = 0x3df78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df70] = 2

EsoDoom.AotBlocks[0x3df78] = function(S)
        -- 0x0003df78 BLT
        do local a = S.R16; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3df88 else S.pc = 0x3df7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df78] = 1

EsoDoom.AotBlocks[0x3df7c] = function(S)
        -- 0x0003df7c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003df80 SW
        S.mem[(S.R3 + (384))] = S.R17
        -- 0x0003df84 SW
        S.mem[(S.R3 + (380))] = S.R17
        -- 0x0003df88 BLT
        do local a = S.R30; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e460 else S.pc = 0x3df8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df7c] = 4

EsoDoom.AotBlocks[0x3df88] = function(S)
        -- 0x0003df88 BLT
        do local a = S.R30; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e460 else S.pc = 0x3df8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df88] = 1

EsoDoom.AotBlocks[0x3df8c] = function(S)
        -- 0x0003df8c LW
        S.R6 = S.mem[(S.R3 + (320))] or 0
        -- 0x0003df90 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003df94 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e430 else S.pc = 0x3df98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df8c] = 3

EsoDoom.AotBlocks[0x3df94] = function(S)
        -- 0x0003df94 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e430 else S.pc = 0x3df98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df94] = 1

EsoDoom.AotBlocks[0x3df98] = function(S)
        -- 0x0003df98 LW
        S.R31 = S.mem[(S.R3 + (316))] or 0
        -- 0x0003df9c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003dfa0 LW
        S.R28 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003dfa4 ADD
        S.R6 = BitAnd((S.R28 + S.R6), 0xFFFFFFFF)
        -- 0x0003dfa8 SW
        S.mem[(S.R3 + (320))] = S.R6
        -- 0x0003dfac LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003dfb0 ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x0003dfb4 SW
        S.mem[(S.R3 + (316))] = S.R28
        -- 0x0003dfb8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x3e3ec else S.pc = 0x3dfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3df98] = 9

EsoDoom.AotBlocks[0x3dfa0] = function(S)
        -- 0x0003dfa0 LW
        S.R28 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003dfa4 ADD
        S.R6 = BitAnd((S.R28 + S.R6), 0xFFFFFFFF)
        -- 0x0003dfa8 SW
        S.mem[(S.R3 + (320))] = S.R6
        -- 0x0003dfac LW
        S.R6 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003dfb0 ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x0003dfb4 SW
        S.mem[(S.R3 + (316))] = S.R28
        -- 0x0003dfb8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x3e3ec else S.pc = 0x3dfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfa0] = 7

EsoDoom.AotBlocks[0x3dfbc] = function(S)
        -- 0x0003dfbc OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R17, S.R16), 0xFFFFFFFF)
        -- 0x0003dfc0 SW
        S.mem[(S.R3 + (388))] = S.R16
        -- 0x0003dfc4 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3e1fc else S.pc = 0x3dfc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfbc] = 3

EsoDoom.AotBlocks[0x3dfc8] = function(S)
        -- 0x0003dfc8 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3dfd0 else S.pc = 0x3dfcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfc8] = 1

EsoDoom.AotBlocks[0x3dfcc] = function(S)
        -- 0x0003dfcc SW
        S.mem[(S.R3 + (384))] = S.R0
        -- 0x0003dfd0 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3dfe4 else S.pc = 0x3dfd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfcc] = 2

EsoDoom.AotBlocks[0x3dfd0] = function(S)
        -- 0x0003dfd0 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3dfe4 else S.pc = 0x3dfd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfd0] = 1

EsoDoom.AotBlocks[0x3dfd4] = function(S)
        -- 0x0003dfd4 LH
        do local a = S.R12 + (10); local m = a % 4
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
        -- 0x0003dfd8 LW
        S.R15 = S.mem[(S.R3 + (400))] or 0
        -- 0x0003dfdc BEQ
        if S.R14 == S.R15 then S.pc = 0x3dfe4 else S.pc = 0x3dfe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfd4] = 3

EsoDoom.AotBlocks[0x3dfe0] = function(S)
        -- 0x0003dfe0 SW
        S.mem[(S.R3 + (380))] = S.R0
        -- 0x0003dfe4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003dfe8 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003dfec SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x0003dff0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003dff4 SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003dff8 SW
        S.mem[(S.R3 + (308))] = S.R15
        -- 0x0003dffc JAL
        S.R1 = 0x3e000
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfe0] = 8

EsoDoom.AotBlocks[0x3dfe4] = function(S)
        -- 0x0003dfe4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003dfe8 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003dfec SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x0003dff0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003dff4 SW
        S.mem[(S.R3 + (312))] = S.R11
        -- 0x0003dff8 SW
        S.mem[(S.R3 + (308))] = S.R15
        -- 0x0003dffc JAL
        S.R1 = 0x3e000
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3dfe4] = 7

EsoDoom.AotBlocks[0x3e000] = function(S)
        -- 0x0003e000 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e004 SW
        S.mem[(S.R3 + (276))] = S.R10
        -- 0x0003e008 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e00c LW
        S.R25 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003e010 LW
        S.R10 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003e014 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 4), 0xFFFFFFFF)
        -- 0x0003e018 JAL
        S.R1 = 0x3e01c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e000] = 7

EsoDoom.AotBlocks[0x3e01c] = function(S)
        -- 0x0003e01c SUB
        S.R25 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x0003e020 LW
        S.R11 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e024 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003e028 SW
        S.mem[(S.R3 + (280))] = S.R25
        -- 0x0003e02c JAL
        S.R1 = 0x3e030
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e01c] = 5

EsoDoom.AotBlocks[0x3e030] = function(S)
        -- 0x0003e030 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e034 SW
        S.mem[(S.R3 + (268))] = S.R10
        -- 0x0003e038 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e03c LW
        S.R10 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e040 LW
        S.R25 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003e044 JAL
        S.R1 = 0x3e048
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e030] = 6

EsoDoom.AotBlocks[0x3e048] = function(S)
        -- 0x0003e048 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 4), 0xFFFFFFFF)
        -- 0x0003e04c LW
        S.R15 = S.mem[(S.R3 + (-96))] or 0
        -- 0x0003e050 SUB
        S.R25 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x0003e054 SW
        S.mem[(S.R3 + (272))] = S.R25
        -- 0x0003e058 BEQ
        if S.R15 == S.R0 then S.pc = 0x3e084 else S.pc = 0x3e05c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e048] = 5

EsoDoom.AotBlocks[0x3e05c] = function(S)
        -- 0x0003e05c LW
        S.R10 = S.mem[(S.R3 + (304))] or 0
        -- 0x0003e060 LW
        S.R15 = S.mem[(S.R3 + (300))] or 0
        -- 0x0003e064 LW
        S.R13 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003e068 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 4), 0xFFFFFFFF)
        -- 0x0003e06c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003e070 SW
        S.mem[(S.R3 + (304))] = S.R10
        -- 0x0003e074 SW
        S.mem[(S.R3 + (300))] = S.R15
        -- 0x0003e078 BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e500 else S.pc = 0x3e07c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e05c] = 8

EsoDoom.AotBlocks[0x3e07c] = function(S)
        -- 0x0003e07c LW
        S.R13 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e080 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e4cc else S.pc = 0x3e084 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e07c] = 2

EsoDoom.AotBlocks[0x3e084] = function(S)
        -- 0x0003e084 LW
        S.R15 = S.mem[(S.R3 + (380))] or 0
        -- 0x0003e088 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3e4b0 else S.pc = 0x3e08c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e084] = 2

EsoDoom.AotBlocks[0x3e08c] = function(S)
        -- 0x0003e08c LW
        S.R15 = S.mem[(S.R3 + (384))] or 0
        -- 0x0003e090 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3e494 else S.pc = 0x3e094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e08c] = 2

EsoDoom.AotBlocks[0x3e094] = function(S)
        -- 0x0003e094 JAL
        S.R1 = 0x3e098
        S.pc = 0x3d994
        return
end
EsoDoom.AotBlockInsnCounts[0x3e094] = 1

EsoDoom.AotBlocks[0x3e098] = function(S)
        -- 0x0003e098 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e09c LW
        S.R12 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003e0a0 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x0003e0a4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x0003e0a8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0003e0ac BNE
        if S.R13 ~= S.R0 then S.pc = 0x3e340 else S.pc = 0x3e0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e098] = 6

EsoDoom.AotBlocks[0x3e0b0] = function(S)
        -- 0x0003e0b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e0b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x3e0c0 else S.pc = 0x3e0b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e0b0] = 2

EsoDoom.AotBlocks[0x3e0b8] = function(S)
        -- 0x0003e0b8 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x0003e0bc BEQ
        if S.R14 == S.R0 then S.pc = 0x3e39c else S.pc = 0x3e0c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e0b8] = 2

EsoDoom.AotBlocks[0x3e0c0] = function(S)
        -- 0x0003e0c0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003e0c4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003e0c8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003e0cc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003e0d0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003e0d4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003e0d8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003e0dc LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003e0e0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003e0e4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003e0e8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e0ec ADDI
        S.R15 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0003e0f0 SW
        S.mem[(S.R3 + (-100))] = S.R15
        -- 0x0003e0f4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003e0f8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003e0fc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003e100 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e0c0] = 17

EsoDoom.AotBlocks[0x3e0f4] = function(S)
        -- 0x0003e0f4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003e0f8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003e0fc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0003e100 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e0f4] = 4

EsoDoom.AotBlocks[0x3e104] = function(S)
        -- 0x0003e104 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e108 JAL
        S.pc = 0x3ddec
        return
end
EsoDoom.AotBlockInsnCounts[0x3e104] = 2

EsoDoom.AotBlocks[0x3e10c] = function(S)
        -- 0x0003e10c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003e110 LUI
        S.R13 = 0x40000000
        -- 0x0003e114 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e104 else S.pc = 0x3e118 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e10c] = 3

EsoDoom.AotBlocks[0x3e118] = function(S)
        -- 0x0003e118 JAL
        S.pc = 0x3dde4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e118] = 1

EsoDoom.AotBlocks[0x3e11c] = function(S)
        -- 0x0003e11c BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e2fc else S.pc = 0x3e120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e11c] = 1

EsoDoom.AotBlocks[0x3e120] = function(S)
        -- 0x0003e120 LUI
        S.R6 = 0x80000000
        -- 0x0003e124 ADDI
        S.R6 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0003e128 SW
        S.mem[(S.R15 + (28))] = S.R6
        -- 0x0003e12c ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e130 SW
        S.mem[(S.R15 + (24))] = S.R6
        -- 0x0003e134 JAL
        S.pc = 0x3dee8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e120] = 6

EsoDoom.AotBlocks[0x3e138] = function(S)
        -- 0x0003e138 SLLI
        S.R14 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0003e13c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003e140 ADD
        S.R18 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003e144 LW
        S.R14 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003e148 LW
        S.R10 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003e14c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003e150 JAL
        S.R1 = 0x3e154
        S.pc = 0x3c430
        return
end
EsoDoom.AotBlockInsnCounts[0x3e138] = 7

EsoDoom.AotBlocks[0x3e154] = function(S)
        -- 0x0003e154 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003e158 LW
        S.R13 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e15c SUB
        S.R11 = BitAnd((S.R20 - S.R8), 0xFFFFFFFF)
        -- 0x0003e160 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0003e164 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e168 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0003e16c SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003e170 DIV
        do local a = S.R14; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x0003e174 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0003e178 SW
        S.mem[(S.R3 + (328))] = S.R14
        -- 0x0003e17c JAL
        S.pc = 0x3de7c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e154] = 11

EsoDoom.AotBlocks[0x3e180] = function(S)
        -- 0x0003e180 LW
        S.R17 = S.mem[(S.R3 + (-88))] or 0
        -- 0x0003e184 LW
        S.R29 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e188 LW
        S.R16 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003e18c LHU
        do local a = S.R17 + (16); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x0003e190 SLLI
        S.R30 = BitAnd((S.R29 * 4), 0xFFFFFFFF)
        -- 0x0003e194 ADD
        S.R16 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0003e198 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003e19c ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e1a0 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x10)
        -- 0x0003e1a4 SW
        S.mem[(S.R3 + (364))] = S.R16
        -- 0x0003e1a8 SW
        S.mem[(S.R3 + (380))] = S.R29
        -- 0x0003e1ac SW
        S.mem[(S.R3 + (384))] = S.R29
        -- 0x0003e1b0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x3e328 else S.pc = 0x3e1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e180] = 13

EsoDoom.AotBlocks[0x3e1b4] = function(S)
        -- 0x0003e1b4 ADDI
        S.R29 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e1b8 LW
        S.R6 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003e1bc LUI
        S.R17 = 0x4c9000
        -- 0x0003e1c0 ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x0003e1c4 ADDI
        S.R17 = BitAnd((S.R17 + (1708)), 0xFFFFFFFF)
        -- 0x0003e1c8 SW
        S.mem[(S.R3 + (324))] = S.R6
        -- 0x0003e1cc LUI
        S.R6 = 0x4ca000
        -- 0x0003e1d0 ADDI
        S.R6 = BitAnd((S.R6 + (-1748)), 0xFFFFFFFF)
        -- 0x0003e1d4 SW
        S.mem[(S.R15 + (36))] = S.R17
        -- 0x0003e1d8 LUI
        S.R17 = 0x80000000
        -- 0x0003e1dc SW
        S.mem[(S.R15 + (40))] = S.R6
        -- 0x0003e1e0 SW
        S.mem[(S.R15 + (32))] = S.R17
        -- 0x0003e1e4 ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0003e1e8 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003e1ec SW
        S.mem[(S.R15 + (28))] = S.R6
        -- 0x0003e1f0 SW
        S.mem[(S.R15 + (24))] = S.R17
        -- 0x0003e1f4 SW
        S.mem[(S.R3 + (388))] = S.R16
        -- 0x0003e1f8 BEQ
        if S.R16 == S.R0 then S.pc = 0x3dfc8 else S.pc = 0x3e1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1b4] = 18

EsoDoom.AotBlocks[0x3e1b8] = function(S)
        -- 0x0003e1b8 LW
        S.R6 = S.mem[(S.R28 + (4))] or 0
        -- 0x0003e1bc LUI
        S.R17 = 0x4c9000
        -- 0x0003e1c0 ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x0003e1c4 ADDI
        S.R17 = BitAnd((S.R17 + (1708)), 0xFFFFFFFF)
        -- 0x0003e1c8 SW
        S.mem[(S.R3 + (324))] = S.R6
        -- 0x0003e1cc LUI
        S.R6 = 0x4ca000
        -- 0x0003e1d0 ADDI
        S.R6 = BitAnd((S.R6 + (-1748)), 0xFFFFFFFF)
        -- 0x0003e1d4 SW
        S.mem[(S.R15 + (36))] = S.R17
        -- 0x0003e1d8 LUI
        S.R17 = 0x80000000
        -- 0x0003e1dc SW
        S.mem[(S.R15 + (40))] = S.R6
        -- 0x0003e1e0 SW
        S.mem[(S.R15 + (32))] = S.R17
        -- 0x0003e1e4 ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0003e1e8 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003e1ec SW
        S.mem[(S.R15 + (28))] = S.R6
        -- 0x0003e1f0 SW
        S.mem[(S.R15 + (24))] = S.R17
        -- 0x0003e1f4 SW
        S.mem[(S.R3 + (388))] = S.R16
        -- 0x0003e1f8 BEQ
        if S.R16 == S.R0 then S.pc = 0x3dfc8 else S.pc = 0x3e1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1b8] = 17

EsoDoom.AotBlocks[0x3e1fc] = function(S)
        -- 0x0003e1fc LW
        S.R14 = S.mem[(S.R3 + (360))] or 0
        -- 0x0003e200 LW
        S.R13 = S.mem[(S.R3 + (356))] or 0
        -- 0x0003e204 LUI
        S.R12 = 0x80000000
        -- 0x0003e208 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003e20c BGEU
        if S.R12 >= S.R15 then S.pc = 0x3e214 else S.pc = 0x3e210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e1fc] = 5

EsoDoom.AotBlocks[0x3e210] = function(S)
        -- 0x0003e210 SUB
        S.R15 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0003e214 LUI
        S.R14 = 0x40000000
        -- 0x0003e218 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3e220 else S.pc = 0x3e21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e210] = 3

EsoDoom.AotBlocks[0x3e214] = function(S)
        -- 0x0003e214 LUI
        S.R14 = 0x40000000
        -- 0x0003e218 BGEU
        if S.R14 >= S.R15 then S.pc = 0x3e220 else S.pc = 0x3e21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e214] = 2

EsoDoom.AotBlocks[0x3e21c] = function(S)
        -- 0x0003e21c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003e220 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e224 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003e228 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e22c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e230 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e234 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e238 JAL
        S.R1 = 0x3e23c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e21c] = 8

EsoDoom.AotBlocks[0x3e220] = function(S)
        -- 0x0003e220 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e224 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0003e228 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e22c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e230 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e234 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e238 JAL
        S.R1 = 0x3e23c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e220] = 7

EsoDoom.AotBlocks[0x3e23c] = function(S)
        -- 0x0003e23c LW
        S.R13 = S.mem[(S.R3 + (360))] or 0
        -- 0x0003e240 LW
        S.R15 = S.mem[(S.R3 + (356))] or 0
        -- 0x0003e244 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0003e248 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e250 else S.pc = 0x3e24c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e23c] = 4

EsoDoom.AotBlocks[0x3e24c] = function(S)
        -- 0x0003e24c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e250 LW
        S.R14 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003e254 LW
        S.R11 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003e258 LW
        S.R15 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003e25c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003e260 LW
        S.R17 = S.mem[(S.R11 + (8))] or 0
        -- 0x0003e264 LUI
        S.R16 = 0x40000000
        -- 0x0003e268 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003e26c ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003e270 LW
        S.R16 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003e274 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003e278 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003e27c SW
        S.mem[(S.R3 + (340))] = S.R10
        -- 0x0003e280 SW
        S.mem[(S.R3 + (344))] = S.R15
        -- 0x0003e284 LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003e288 BEQ
        if S.R16 == S.R0 then S.pc = 0x3e558 else S.pc = 0x3e28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e24c] = 16

EsoDoom.AotBlocks[0x3e250] = function(S)
        -- 0x0003e250 LW
        S.R14 = S.mem[(S.R3 + (-84))] or 0
        -- 0x0003e254 LW
        S.R11 = S.mem[(S.R3 + (-80))] or 0
        -- 0x0003e258 LW
        S.R15 = S.mem[(S.R3 + (176))] or 0
        -- 0x0003e25c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003e260 LW
        S.R17 = S.mem[(S.R11 + (8))] or 0
        -- 0x0003e264 LUI
        S.R16 = 0x40000000
        -- 0x0003e268 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003e26c ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003e270 LW
        S.R16 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003e274 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003e278 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003e27c SW
        S.mem[(S.R3 + (340))] = S.R10
        -- 0x0003e280 SW
        S.mem[(S.R3 + (344))] = S.R15
        -- 0x0003e284 LW
        S.R12 = S.mem[(S.R3 + (-92))] or 0
        -- 0x0003e288 BEQ
        if S.R16 == S.R0 then S.pc = 0x3e558 else S.pc = 0x3e28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e250] = 15

EsoDoom.AotBlocks[0x3e28c] = function(S)
        -- 0x0003e28c LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003e290 LW
        S.R15 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e294 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003e298 LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003e29c LW
        S.R11 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003e2a0 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003e2a4 JAL
        S.pc = 0x3dfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e28c] = 7

EsoDoom.AotBlocks[0x3e2a8] = function(S)
        -- 0x0003e2a8 LH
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
        -- 0x0003e2ac BNE
        if S.R7 ~= S.R21 then S.pc = 0x3df5c else S.pc = 0x3e2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2a8] = 2

EsoDoom.AotBlocks[0x3e2b0] = function(S)
        -- 0x0003e2b0 SW
        S.mem[(S.R3 + (312))] = S.R30
        -- 0x0003e2b4 BEQ
        if S.R13 == S.R16 then S.pc = 0x3e644 else S.pc = 0x3e2b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2b0] = 2

EsoDoom.AotBlocks[0x3e2b8] = function(S)
        -- 0x0003e2b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e2bc SW
        S.mem[(S.R3 + (384))] = S.R11
        -- 0x0003e2c0 ADDI
        S.R11 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0003e2c4 BNE
        if S.R21 ~= S.R7 then S.pc = 0x3df6c else S.pc = 0x3e2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2b8] = 4

EsoDoom.AotBlocks[0x3e2c4] = function(S)
        -- 0x0003e2c4 BNE
        if S.R21 ~= S.R7 then S.pc = 0x3df6c else S.pc = 0x3e2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2c4] = 1

EsoDoom.AotBlocks[0x3e2c8] = function(S)
        -- 0x0003e2c8 LH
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
        -- 0x0003e2cc LH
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
        -- 0x0003e2d0 SUB
        S.R17 = BitAnd((S.R17 - S.R7), 0xFFFFFFFF)
        -- 0x0003e2d4 SLTU
        S.R17 = (S.R0 < S.R17) and 1 or 0
        -- 0x0003e2d8 JAL
        S.pc = 0x3df70
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2c8] = 5

EsoDoom.AotBlocks[0x3e2dc] = function(S)
        -- 0x0003e2dc LH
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
        -- 0x0003e2e0 LH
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
        -- 0x0003e2e4 BNE
        if S.R21 ~= S.R20 then S.pc = 0x3df60 else S.pc = 0x3e2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2dc] = 3

EsoDoom.AotBlocks[0x3e2e8] = function(S)
        -- 0x0003e2e8 LH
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
        -- 0x0003e2ec LH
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
        -- 0x0003e2f0 SUB
        S.R21 = BitAnd((S.R21 - S.R20), 0xFFFFFFFF)
        -- 0x0003e2f4 SLTU
        S.R21 = (S.R0 < S.R21) and 1 or 0
        -- 0x0003e2f8 JAL
        S.pc = 0x3df64
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2e8] = 5

EsoDoom.AotBlocks[0x3e2fc] = function(S)
        -- 0x0003e2fc LW
        S.R6 = S.mem[(S.R17 + (4))] or 0
        -- 0x0003e300 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003e304 BLT
        do local a = S.R10; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3def4 else S.pc = 0x3e308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e2fc] = 3

EsoDoom.AotBlocks[0x3e308] = function(S)
        -- 0x0003e308 BGE
        do local a = S.R6; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e534 else S.pc = 0x3e30c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e308] = 1

EsoDoom.AotBlocks[0x3e30c] = function(S)
        -- 0x0003e30c LUI
        S.R31 = 0x80000000
        -- 0x0003e310 SW
        S.mem[(S.R15 + (32))] = S.R31
        -- 0x0003e314 SW
        S.mem[(S.R15 + (24))] = S.R30
        -- 0x0003e318 ADDI
        S.R31 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003e31c JAL
        S.pc = 0x3df00
        return
end
EsoDoom.AotBlockInsnCounts[0x3e30c] = 5

EsoDoom.AotBlocks[0x3e320] = function(S)
        -- 0x0003e320 LH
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
        -- 0x0003e324 JAL
        S.pc = 0x3e2c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e320] = 2

EsoDoom.AotBlocks[0x3e328] = function(S)
        -- 0x0003e328 LW
        S.R17 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003e32c ADD
        S.R17 = BitAnd((S.R17 + S.R30), 0xFFFFFFFF)
        -- 0x0003e330 LW
        S.R29 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003e334 ADD
        S.R29 = BitAnd((S.R13 + S.R29), 0xFFFFFFFF)
        -- 0x0003e338 SUB
        S.R29 = BitAnd((S.R29 - S.R14), 0xFFFFFFFF)
        -- 0x0003e33c JAL
        S.pc = 0x3e1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e328] = 6

EsoDoom.AotBlocks[0x3e340] = function(S)
        -- 0x0003e340 LW
        S.R13 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003e344 BEQ
        if S.R13 == S.R0 then S.pc = 0x3e5a0 else S.pc = 0x3e348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e340] = 2

EsoDoom.AotBlocks[0x3e348] = function(S)
        -- 0x0003e348 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e34c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0003e350 BEQ
        if S.R14 == S.R0 then S.pc = 0x3e0c0 else S.pc = 0x3e354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e348] = 3

EsoDoom.AotBlocks[0x3e354] = function(S)
        -- 0x0003e354 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x0003e358 BEQ
        if S.R14 == S.R0 then S.pc = 0x3e39c else S.pc = 0x3e35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e354] = 2

EsoDoom.AotBlocks[0x3e35c] = function(S)
        -- 0x0003e35c BEQ
        if S.R12 == S.R0 then S.pc = 0x3e0c0 else S.pc = 0x3e360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e35c] = 1

EsoDoom.AotBlocks[0x3e360] = function(S)
        -- 0x0003e360 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x0003e364 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x0003e368 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3e37c else S.pc = 0x3e36c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e360] = 3

EsoDoom.AotBlocks[0x3e36c] = function(S)
        -- 0x0003e36c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x0003e370 LUI
        S.R13 = 0x80000000
        -- 0x0003e374 SW
        S.mem[(S.R15 + (24))] = S.R14
        -- 0x0003e378 SW
        S.mem[(S.R15 + (32))] = S.R13
        -- 0x0003e37c ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e380 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3e0c0 else S.pc = 0x3e384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e36c] = 6

EsoDoom.AotBlocks[0x3e37c] = function(S)
        -- 0x0003e37c ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0003e380 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3e0c0 else S.pc = 0x3e384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e37c] = 2

EsoDoom.AotBlocks[0x3e384] = function(S)
        -- 0x0003e384 LUI
        S.R13 = 0x80000000
        -- 0x0003e388 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0003e38c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0003e390 SW
        S.mem[(S.R15 + (24))] = S.R14
        -- 0x0003e394 SW
        S.mem[(S.R15 + (28))] = S.R13
        -- 0x0003e398 JAL
        S.pc = 0x3e0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e384] = 6

EsoDoom.AotBlocks[0x3e39c] = function(S)
        -- 0x0003e39c LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e3a0 LW
        S.R10 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e3a4 LUI
        S.R11 = 0x4a8000
        -- 0x0003e3a8 SLLI
        S.R19 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0003e3ac SUB
        S.R12 = BitAnd((S.R12 - S.R8), 0xFFFFFFFF)
        -- 0x0003e3b0 ADDI
        S.R11 = BitAnd((S.R11 + (392)), 0xFFFFFFFF)
        -- 0x0003e3b4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003e3b8 ADD
        S.R11 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0003e3bc JAL
        S.R1 = 0x3e3c0
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e39c] = 9

EsoDoom.AotBlocks[0x3e3c0] = function(S)
        -- 0x0003e3c0 LW
        S.R14 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e3c4 LW
        S.R13 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e3c8 LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e3cc SUB
        S.R14 = BitAnd((S.R14 - S.R8), 0xFFFFFFFF)
        -- 0x0003e3d0 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003e3d4 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003e3d8 SUB
        S.R13 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x0003e3dc LW
        S.R12 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003e3e0 SW
        S.mem[(S.R3 + (244))] = S.R14
        -- 0x0003e3e4 SW
        S.mem[(S.R15 + (40))] = S.R13
        -- 0x0003e3e8 JAL
        S.pc = 0x3e35c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3c0] = 11

EsoDoom.AotBlocks[0x3e3ec] = function(S)
        -- 0x0003e3ec LW
        S.R13 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003e3f0 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R16), 0xFFFFFFFF)
        -- 0x0003e3f4 LW
        S.R14 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e3f8 ORI
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, 0x1), 0xFFFFFFFF)
        -- 0x0003e3fc SW
        S.mem[(S.R3 + (388))] = S.R17
        -- 0x0003e400 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0003e404 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e408 LW
        S.R13 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e40c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003e410 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003e414 SW
        S.mem[(S.R3 + (244))] = S.R14
        -- 0x0003e418 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003e41c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e420 SW
        S.mem[(S.R15 + (44))] = S.R13
        -- 0x0003e424 SW
        S.mem[(S.R3 + (260))] = S.R13
        -- 0x0003e428 SW
        S.mem[(S.R3 + (376))] = S.R14
        -- 0x0003e42c JAL
        S.pc = 0x3e1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e3ec] = 17

EsoDoom.AotBlocks[0x3e430] = function(S)
        -- 0x0003e430 LH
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
        -- 0x0003e434 LW
        S.R5 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003e438 LW
        S.R29 = S.mem[(S.R3 + (-88))] or 0
        -- 0x0003e43c SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003e440 ADD
        S.R16 = BitAnd((S.R5 + S.R16), 0xFFFFFFFF)
        -- 0x0003e444 LHU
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
        -- 0x0003e448 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003e44c ANDI
        S.R29 = EsoDoom.BitAnd(S.R29, 0x10)
        -- 0x0003e450 SW
        S.mem[(S.R3 + (368))] = S.R16
        -- 0x0003e454 BEQ
        if S.R29 == S.R0 then S.pc = 0x3e45c else S.pc = 0x3e458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e430] = 10

EsoDoom.AotBlocks[0x3e458] = function(S)
        -- 0x0003e458 ADDI
        S.R31 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e45c JAL
        S.pc = 0x3dfa0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e458] = 2

EsoDoom.AotBlocks[0x3e45c] = function(S)
        -- 0x0003e45c JAL
        S.pc = 0x3dfa0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e45c] = 1

EsoDoom.AotBlocks[0x3e460] = function(S)
        -- 0x0003e460 LH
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
        -- 0x0003e464 LW
        S.R17 = S.mem[(S.R3 + (-48))] or 0
        -- 0x0003e468 LW
        S.R30 = S.mem[(S.R3 + (-88))] or 0
        -- 0x0003e46c SLLI
        S.R7 = BitAnd((S.R7 * 4), 0xFFFFFFFF)
        -- 0x0003e470 ADD
        S.R17 = BitAnd((S.R17 + S.R7), 0xFFFFFFFF)
        -- 0x0003e474 LW
        S.R17 = S.mem[(S.R17 + (0))] or 0
        -- 0x0003e478 LHU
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
        -- 0x0003e47c SW
        S.mem[(S.R3 + (372))] = S.R17
        -- 0x0003e480 ANDI
        S.R30 = EsoDoom.BitAnd(S.R30, 0x8)
        -- 0x0003e484 BEQ
        if S.R30 == S.R0 then S.pc = 0x3e53c else S.pc = 0x3e488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e460] = 10

EsoDoom.AotBlocks[0x3e488] = function(S)
        -- 0x0003e488 SW
        S.mem[(S.R3 + (320))] = S.R11
        -- 0x0003e48c ADDI
        S.R6 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e490 JAL
        S.pc = 0x3df94
        return
end
EsoDoom.AotBlockInsnCounts[0x3e488] = 3

EsoDoom.AotBlocks[0x3e494] = function(S)
        -- 0x0003e494 LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e498 LW
        S.R11 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003e49c LW
        S.R10 = S.mem[(S.R3 + (252))] or 0
        -- 0x0003e4a0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003e4a4 JAL
        S.R1 = 0x3e4a8
        S.pc = 0x3d2c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e494] = 5

EsoDoom.AotBlocks[0x3e4a8] = function(S)
        -- 0x0003e4a8 SW
        S.mem[(S.R3 + (252))] = S.R10
        -- 0x0003e4ac JAL
        S.pc = 0x3e094
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4a8] = 2

EsoDoom.AotBlocks[0x3e4b0] = function(S)
        -- 0x0003e4b0 LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e4b4 LW
        S.R10 = S.mem[(S.R3 + (248))] or 0
        -- 0x0003e4b8 LW
        S.R11 = S.mem[(S.R3 + (352))] or 0
        -- 0x0003e4bc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003e4c0 JAL
        S.R1 = 0x3e4c4
        S.pc = 0x3d2c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4b0] = 5

EsoDoom.AotBlocks[0x3e4c4] = function(S)
        -- 0x0003e4c4 SW
        S.mem[(S.R3 + (248))] = S.R10
        -- 0x0003e4c8 JAL
        S.pc = 0x3e08c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4c4] = 2

EsoDoom.AotBlocks[0x3e4cc] = function(S)
        -- 0x0003e4cc LW
        S.R13 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003e4d0 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e4d4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003e4d8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 4), 0xFFFFFFFF)
        -- 0x0003e4dc JAL
        S.R1 = 0x3e4e0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4cc] = 5

EsoDoom.AotBlocks[0x3e4e0] = function(S)
        -- 0x0003e4e0 SUB
        S.R13 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0003e4e4 LW
        S.R11 = S.mem[(S.R3 + (300))] or 0
        -- 0x0003e4e8 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003e4ec SW
        S.mem[(S.R3 + (292))] = S.R13
        -- 0x0003e4f0 JAL
        S.R1 = 0x3e4f4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4e0] = 5

EsoDoom.AotBlocks[0x3e4f4] = function(S)
        -- 0x0003e4f4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e4f8 SW
        S.mem[(S.R3 + (284))] = S.R10
        -- 0x0003e4fc JAL
        S.pc = 0x3e084
        return
end
EsoDoom.AotBlockInsnCounts[0x3e4f4] = 3

EsoDoom.AotBlocks[0x3e500] = function(S)
        -- 0x0003e500 LW
        S.R15 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003e504 LW
        S.R11 = S.mem[(S.R3 + (332))] or 0
        -- 0x0003e508 SRAI
        S.R26 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003e50c JAL
        S.R1 = 0x3e510
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e500] = 4

EsoDoom.AotBlocks[0x3e510] = function(S)
        -- 0x0003e510 SUB
        S.R15 = BitAnd((S.R26 - S.R10), 0xFFFFFFFF)
        -- 0x0003e514 LW
        S.R11 = S.mem[(S.R3 + (304))] or 0
        -- 0x0003e518 LW
        S.R10 = S.mem[(S.R3 + (328))] or 0
        -- 0x0003e51c SW
        S.mem[(S.R3 + (296))] = S.R15
        -- 0x0003e520 JAL
        S.R1 = 0x3e524
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e510] = 5

EsoDoom.AotBlocks[0x3e524] = function(S)
        -- 0x0003e524 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003e528 LW
        S.R15 = S.mem[(S.R3 + (300))] or 0
        -- 0x0003e52c SW
        S.mem[(S.R3 + (288))] = S.R10
        -- 0x0003e530 JAL
        S.pc = 0x3e07c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e524] = 4

EsoDoom.AotBlocks[0x3e534] = function(S)
        -- 0x0003e534 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e538 JAL
        S.pc = 0x3df00
        return
end
EsoDoom.AotBlockInsnCounts[0x3e534] = 2

EsoDoom.AotBlocks[0x3e53c] = function(S)
        -- 0x0003e53c LW
        S.R5 = S.mem[(S.R3 + (-24))] or 0
        -- 0x0003e540 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003e544 LW
        S.R5 = S.mem[(S.R5 + (0))] or 0
        -- 0x0003e548 ADD
        S.R6 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x0003e54c SUB
        S.R6 = BitAnd((S.R6 - S.R14), 0xFFFFFFFF)
        -- 0x0003e550 SW
        S.mem[(S.R3 + (320))] = S.R6
        -- 0x0003e554 JAL
        S.pc = 0x3df94
        return
end
EsoDoom.AotBlockInsnCounts[0x3e53c] = 7

EsoDoom.AotBlocks[0x3e558] = function(S)
        -- 0x0003e558 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003e55c LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x0003e560 LH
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
        -- 0x0003e564 LW
        S.R11 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003e568 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003e56c LW
        S.R10 = S.mem[(S.R13 + (4))] or 0
        -- 0x0003e570 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003e574 LW
        S.R11 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003e578 BEQ
        if S.R10 == S.R11 then S.pc = 0x3e658 else S.pc = 0x3e57c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e558] = 9

EsoDoom.AotBlocks[0x3e57c] = function(S)
        -- 0x0003e57c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e580 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003e584 BEQ
        if S.R13 == S.R14 then S.pc = 0x3e63c else S.pc = 0x3e588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e57c] = 3

EsoDoom.AotBlocks[0x3e588] = function(S)
        -- 0x0003e588 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e5f4 else S.pc = 0x3e58c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e588] = 1

EsoDoom.AotBlocks[0x3e58c] = function(S)
        -- 0x0003e58c ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003e590 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e604 else S.pc = 0x3e594 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e58c] = 2

EsoDoom.AotBlocks[0x3e594] = function(S)
        -- 0x0003e594 LUI
        S.R15 = 0x4a2000
        -- 0x0003e598 ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x0003e59c JAL
        S.pc = 0x3e5fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3e594] = 3

EsoDoom.AotBlocks[0x3e5a0] = function(S)
        -- 0x0003e5a0 LW
        S.R12 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e5a4 LW
        S.R10 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e5a8 LUI
        S.R11 = 0x4a8000
        -- 0x0003e5ac SLLI
        S.R18 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0003e5b0 SUB
        S.R12 = BitAnd((S.R12 - S.R8), 0xFFFFFFFF)
        -- 0x0003e5b4 ADDI
        S.R11 = BitAnd((S.R11 + (-248)), 0xFFFFFFFF)
        -- 0x0003e5b8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003e5bc ADD
        S.R11 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0003e5c0 JAL
        S.R1 = 0x3e5c4
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5a0] = 9

EsoDoom.AotBlocks[0x3e5c4] = function(S)
        -- 0x0003e5c4 LW
        S.R13 = S.mem[(S.R3 + (348))] or 0
        -- 0x0003e5c8 LW
        S.R11 = S.mem[(S.R3 + (244))] or 0
        -- 0x0003e5cc LW
        S.R15 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003e5d0 SUB
        S.R13 = BitAnd((S.R13 - S.R8), 0xFFFFFFFF)
        -- 0x0003e5d4 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e5d8 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0003e5dc SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x0003e5e0 LW
        S.R14 = S.mem[(S.R15 + (24))] or 0
        -- 0x0003e5e4 LW
        S.R12 = S.mem[(S.R3 + (376))] or 0
        -- 0x0003e5e8 SW
        S.mem[(S.R3 + (244))] = S.R13
        -- 0x0003e5ec SW
        S.mem[(S.R15 + (36))] = S.R11
        -- 0x0003e5f0 JAL
        S.pc = 0x3e348
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5c4] = 12

EsoDoom.AotBlocks[0x3e5f4] = function(S)
        -- 0x0003e5f4 LUI
        S.R15 = 0x4a1000
        -- 0x0003e5f8 ADDI
        S.R15 = BitAnd((S.R15 + (1604)), 0xFFFFFFFF)
        -- 0x0003e5fc SW
        S.mem[(S.R3 + (264))] = S.R15
        -- 0x0003e600 JAL
        S.pc = 0x3e28c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5f4] = 4

EsoDoom.AotBlocks[0x3e5fc] = function(S)
        -- 0x0003e5fc SW
        S.mem[(S.R3 + (264))] = S.R15
        -- 0x0003e600 JAL
        S.pc = 0x3e28c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e5fc] = 2

EsoDoom.AotBlocks[0x3e604] = function(S)
        -- 0x0003e604 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003e608 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e60c LUI
        S.R13 = 0x4a1000
        -- 0x0003e610 ADDI
        S.R13 = BitAnd((S.R13 + (1604)), 0xFFFFFFFF)
        -- 0x0003e614 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003e618 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0003e61c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003e620 SW
        S.mem[(S.R3 + (264))] = S.R15
        -- 0x0003e624 LW
        S.R15 = S.mem[(S.R3 + (308))] or 0
        -- 0x0003e628 LW
        S.R14 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003e62c LW
        S.R10 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003e630 LW
        S.R11 = S.mem[(S.R3 + (312))] or 0
        -- 0x0003e634 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0003e638 JAL
        S.pc = 0x3dfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e604] = 14

EsoDoom.AotBlocks[0x3e63c] = function(S)
        -- 0x0003e63c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003e640 JAL
        S.pc = 0x3e588
        return
end
EsoDoom.AotBlockInsnCounts[0x3e63c] = 2

EsoDoom.AotBlocks[0x3e644] = function(S)
        -- 0x0003e644 LH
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
        -- 0x0003e648 LH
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
        -- 0x0003e64c BNE
        if S.R20 ~= S.R11 then S.pc = 0x3e2b8 else S.pc = 0x3e650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e644] = 3

EsoDoom.AotBlocks[0x3e650] = function(S)
        -- 0x0003e650 ADDI
        S.R11 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0003e654 JAL
        S.pc = 0x3e2e8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e650] = 2

EsoDoom.AotBlocks[0x3e658] = function(S)
        -- 0x0003e658 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003e65c JAL
        S.pc = 0x3e588
        return
end
EsoDoom.AotBlockInsnCounts[0x3e658] = 2

EsoDoom.AotBlocks[0x3e660] = function(S)
        -- 0x0003e660 LUI
        S.R14 = 0x640000
        -- 0x0003e664 SW
        S.mem[(S.R3 + (392))] = S.R14
        -- 0x0003e668 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e660] = 3

EsoDoom.AotBlocks[0x3e66c] = function(S)
        -- 0x0003e66c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003e670 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003e674 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003e678 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003e67c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003e680 ADDI
        S.R15 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0003e684 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003e688 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e68c ADDI
        S.R16 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003e690 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003e694 BLTU
        if S.R15 < S.R11 then S.pc = 0x3e760 else S.pc = 0x3e698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e66c] = 11

EsoDoom.AotBlocks[0x3e698] = function(S)
        -- 0x0003e698 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003e69c BGEU
        if S.R15 >= S.R12 then S.pc = 0x3e778 else S.pc = 0x3e6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e698] = 2

EsoDoom.AotBlocks[0x3e6a0] = function(S)
        -- 0x0003e6a0 LUI
        S.R10 = 0x6a000
        -- 0x0003e6a4 ADDI
        S.R10 = BitAnd((S.R10 + (-648)), 0xFFFFFFFF)
        -- 0x0003e6a8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e6ac SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0003e6b0 JAL
        S.R1 = 0x3e6b4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6a0] = 5

EsoDoom.AotBlocks[0x3e6b4] = function(S)
        -- 0x0003e6b4 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e6b8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e6bc BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e6c4 else S.pc = 0x3e6c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6b4] = 3

EsoDoom.AotBlocks[0x3e6c0] = function(S)
        -- 0x0003e6c0 SW
        S.mem[(S.R3 + (428))] = S.R9
        -- 0x0003e6c4 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0003e6c8 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e6cc LUI
        S.R14 = 0x4c9000
        -- 0x0003e6d0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e6d4 ADDI
        S.R14 = BitAnd((S.R14 + (896)), 0xFFFFFFFF)
        -- 0x0003e6d8 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e6dc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e6e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3e860 else S.pc = 0x3e6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6c0] = 9

EsoDoom.AotBlocks[0x3e6c4] = function(S)
        -- 0x0003e6c4 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0003e6c8 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e6cc LUI
        S.R14 = 0x4c9000
        -- 0x0003e6d0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e6d4 ADDI
        S.R14 = BitAnd((S.R14 + (896)), 0xFFFFFFFF)
        -- 0x0003e6d8 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e6dc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e6e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3e860 else S.pc = 0x3e6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6c4] = 8

EsoDoom.AotBlocks[0x3e6e4] = function(S)
        -- 0x0003e6e4 SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e6e8 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e6ec ADDI
        S.R17 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0003e6f0 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x0003e6f4 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003e6f8 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003e6fc SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e700 LH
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
        -- 0x0003e704 ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e708 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e70c SW
        S.mem[(S.R13 + (0))] = S.R11
        -- 0x0003e710 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e714 BNE
        if S.R12 ~= S.R13 then S.pc = 0x3e82c else S.pc = 0x3e718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e6e4] = 13

EsoDoom.AotBlocks[0x3e718] = function(S)
        -- 0x0003e718 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e71c LW
        S.R12 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003e720 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003e724 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e728 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e72c ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003e730 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0003e734 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0003e738 SB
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
        -- 0x0003e73c SUB
        S.R8 = BitAnd((S.R8 - S.R12), 0xFFFFFFFF)
        -- 0x0003e740 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e744 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e748 SH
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
        -- 0x0003e74c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003e750 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003e754 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003e758 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003e75c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e718] = 18

EsoDoom.AotBlocks[0x3e760] = function(S)
        -- 0x0003e760 LUI
        S.R10 = 0x6a000
        -- 0x0003e764 ADDI
        S.R10 = BitAnd((S.R10 + (-648)), 0xFFFFFFFF)
        -- 0x0003e768 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e76c SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0003e770 JAL
        S.R1 = 0x3e774
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e760] = 5

EsoDoom.AotBlocks[0x3e774] = function(S)
        -- 0x0003e774 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e778 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e77c BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e784 else S.pc = 0x3e780 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e774] = 3

EsoDoom.AotBlocks[0x3e778] = function(S)
        -- 0x0003e778 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003e77c BGE
        do local a = S.R14; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3e784 else S.pc = 0x3e780 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e778] = 2

EsoDoom.AotBlocks[0x3e780] = function(S)
        -- 0x0003e780 SW
        S.mem[(S.R3 + (428))] = S.R9
        -- 0x0003e784 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3e6c4 else S.pc = 0x3e788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e780] = 2

EsoDoom.AotBlocks[0x3e784] = function(S)
        -- 0x0003e784 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3e6c4 else S.pc = 0x3e788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e784] = 1

EsoDoom.AotBlocks[0x3e788] = function(S)
        -- 0x0003e788 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0003e78c SUB
        S.R13 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e790 LUI
        S.R14 = 0x4c9000
        -- 0x0003e794 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003e798 ADDI
        S.R14 = BitAnd((S.R14 + (896)), 0xFFFFFFFF)
        -- 0x0003e79c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003e7a0 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e7a4 BEQ
        if S.R12 == S.R0 then S.pc = 0x3e890 else S.pc = 0x3e7a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e788] = 8

EsoDoom.AotBlocks[0x3e7a8] = function(S)
        -- 0x0003e7a8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e7ac BEQ
        if S.R12 == S.R13 then S.pc = 0x3e8c4 else S.pc = 0x3e7b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e7a8] = 2

EsoDoom.AotBlocks[0x3e7b0] = function(S)
        -- 0x0003e7b0 LW
        S.R12 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003e7b4 ANDI
        S.R16 = EsoDoom.BitAnd(S.R18, 0xff)
        -- 0x0003e7b8 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0003e7bc SUB
        S.R12 = BitAnd((S.R8 - S.R12), 0xFFFFFFFF)
        -- 0x0003e7c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003e7c4 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0003e7c8 SLLI
        S.R13 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0003e7cc SLLI
        S.R10 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0003e7d0 ADD
        S.R17 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e7d4 ADDI
        S.R12 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003e7d8 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003e7dc SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0003e7e0 SW
        S.mem[(S.R17 + (0))] = S.R0
        -- 0x0003e7e4 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0003e7e8 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0003e7ec ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0003e7f0 SLLI
        S.R10 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0003e7f4 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0003e7f8 SW
        S.mem[(S.R12 + (4))] = S.R11
        -- 0x0003e7fc SW
        S.mem[(S.R12 + (8))] = S.R11
        -- 0x0003e800 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0003e804 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003e808 ADD
        S.R14 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003e80c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0003e810 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0003e814 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e818 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003e81c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003e820 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003e824 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003e828 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e7b0] = 31

EsoDoom.AotBlocks[0x3e82c] = function(S)
        -- 0x0003e82c LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e830 LUI
        S.R10 = 0x6a000
        -- 0x0003e834 ADDI
        S.R13 = BitAnd((S.R16 + (48)), 0xFFFFFFFF)
        -- 0x0003e838 ADDI
        S.R10 = BitAnd((S.R10 + (-468)), 0xFFFFFFFF)
        -- 0x0003e83c ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e840 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003e844 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003e848 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0003e84c JAL
        S.R1 = 0x3e850
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e82c] = 9

EsoDoom.AotBlocks[0x3e850] = function(S)
        -- 0x0003e850 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e854 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e858 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e85c JAL
        S.pc = 0x3e718
        return
end
EsoDoom.AotBlockInsnCounts[0x3e850] = 4

EsoDoom.AotBlocks[0x3e860] = function(S)
        -- 0x0003e860 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e864 LUI
        S.R10 = 0x6a000
        -- 0x0003e868 ADDI
        S.R10 = BitAnd((S.R10 + (-536)), 0xFFFFFFFF)
        -- 0x0003e86c ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e870 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0003e874 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003e878 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e87c JAL
        S.R1 = 0x3e880
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e860] = 8

EsoDoom.AotBlocks[0x3e880] = function(S)
        -- 0x0003e880 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e884 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e888 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e88c JAL
        S.pc = 0x3e6e4
        return
end
EsoDoom.AotBlockInsnCounts[0x3e880] = 4

EsoDoom.AotBlocks[0x3e890] = function(S)
        -- 0x0003e890 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e894 LUI
        S.R10 = 0x6a000
        -- 0x0003e898 ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e89c ADDI
        S.R10 = BitAnd((S.R10 + (-592)), 0xFFFFFFFF)
        -- 0x0003e8a0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003e8a4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0003e8a8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0003e8ac JAL
        S.R1 = 0x3e8b0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e890] = 8

EsoDoom.AotBlocks[0x3e8b0] = function(S)
        -- 0x0003e8b0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e8b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003e8b8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e8bc LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003e8c0 JAL
        S.pc = 0x3e7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8b0] = 5

EsoDoom.AotBlocks[0x3e8c4] = function(S)
        -- 0x0003e8c4 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003e8c8 LUI
        S.R10 = 0x6a000
        -- 0x0003e8cc ADDI
        S.R10 = BitAnd((S.R10 + (-536)), 0xFFFFFFFF)
        -- 0x0003e8d0 ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e8d4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003e8d8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e8dc JAL
        S.R1 = 0x3e8e0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8c4] = 7

EsoDoom.AotBlocks[0x3e8d0] = function(S)
        -- 0x0003e8d0 ADDI
        S.R12 = BitAnd((S.R9 + (65)), 0xFFFFFFFF)
        -- 0x0003e8d4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003e8d8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e8dc JAL
        S.R1 = 0x3e8e0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8d0] = 4

EsoDoom.AotBlocks[0x3e8e0] = function(S)
        -- 0x0003e8e0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003e8e4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e8e8 JAL
        S.pc = 0x3e7b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8e0] = 3

EsoDoom.AotBlocks[0x3e8ec] = function(S)
        -- 0x0003e8ec LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003e8f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x3eca4 else S.pc = 0x3e8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8ec] = 2

EsoDoom.AotBlocks[0x3e8f4] = function(S)
        -- 0x0003e8f4 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0003e8f8 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0003e8fc SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0003e900 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e904 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003e908 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003e90c BNE
        if S.R14 ~= S.R0 then S.pc = 0x3e904 else S.pc = 0x3e910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e8f4] = 7

EsoDoom.AotBlocks[0x3e904] = function(S)
        -- 0x0003e904 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003e908 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003e90c BNE
        if S.R14 ~= S.R0 then S.pc = 0x3e904 else S.pc = 0x3e910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e904] = 3

EsoDoom.AotBlocks[0x3e910] = function(S)
        -- 0x0003e910 SUB
        S.R14 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0003e914 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0003e918 SW
        S.mem[(S.R3 + (432))] = S.R13
        -- 0x0003e91c BEQ
        if S.R10 == S.R15 then S.pc = 0x3ebdc else S.pc = 0x3e920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e910] = 4

EsoDoom.AotBlocks[0x3e920] = function(S)
        -- 0x0003e920 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0003e924 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e928 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003e92c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e930 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003e934 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0003e938 JAL
        S.R1 = 0x3e93c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3e920] = 7

EsoDoom.AotBlocks[0x3e93c] = function(S)
        -- 0x0003e93c LW
        S.R8 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003e940 SW
        S.mem[(S.R3 + (436))] = S.R10
        -- 0x0003e944 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ecac else S.pc = 0x3e948 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e93c] = 3

EsoDoom.AotBlocks[0x3e948] = function(S)
        -- 0x0003e948 LW
        S.R12 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003e94c SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0003e950 SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0003e954 LW
        S.R21 = S.mem[(S.R3 + (0))] or 0
        -- 0x0003e958 LUI
        S.R14 = 0x6a000
        -- 0x0003e95c LUI
        S.R15 = 0x6a000
        -- 0x0003e960 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003e964 ADDI
        S.R14 = BitAnd((S.R14 + (-348)), 0xFFFFFFFF)
        -- 0x0003e968 ADDI
        S.R15 = BitAnd((S.R15 + (-404)), 0xFFFFFFFF)
        -- 0x0003e96c SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0003e970 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0003e974 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0003e978 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0003e97c SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0003e980 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0003e984 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0003e988 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0003e98c SW
        S.mem[(S.R2 + (24))] = S.R12
        -- 0x0003e990 SW
        S.mem[(S.R2 + (0))] = S.R24
        -- 0x0003e994 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0003e998 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0003e99c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003e9a0 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e9a4 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0003e9a8 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e9ac ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003e9b0 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003e9b4 ADDI
        S.R12 = BitAnd((S.R0 + (812)), 0xFFFFFFFF)
        -- 0x0003e9b8 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e9bc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e9c0 LUI
        S.R15 = 0x4c9000
        -- 0x0003e9c4 ADDI
        S.R10 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003e9c8 SW
        S.mem[(S.R3 + (424))] = S.R14
        -- 0x0003e9cc SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e9d0 JAL
        S.R1 = 0x3e9d4
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e948] = 35

EsoDoom.AotBlocks[0x3e9b0] = function(S)
        -- 0x0003e9b0 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003e9b4 ADDI
        S.R12 = BitAnd((S.R0 + (812)), 0xFFFFFFFF)
        -- 0x0003e9b8 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003e9bc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003e9c0 LUI
        S.R15 = 0x4c9000
        -- 0x0003e9c4 ADDI
        S.R10 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003e9c8 SW
        S.mem[(S.R3 + (424))] = S.R14
        -- 0x0003e9cc SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003e9d0 JAL
        S.R1 = 0x3e9d4
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9b0] = 9

EsoDoom.AotBlocks[0x3e9d4] = function(S)
        -- 0x0003e9d4 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003e9d8 SW
        S.mem[(S.R3 + (428))] = S.R18
        -- 0x0003e9dc BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ebf0 else S.pc = 0x3e9e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9d4] = 3

EsoDoom.AotBlocks[0x3e9e0] = function(S)
        -- 0x0003e9e0 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003e9e4 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003e9e8 SLLI
        S.R9 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003e9ec LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003e9f0 JAL
        S.pc = 0x3ea20
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9e0] = 5

EsoDoom.AotBlocks[0x3e9f4] = function(S)
        -- 0x0003e9f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003e9f8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003e9fc JAL
        S.R1 = 0x3ea00
        S.pc = 0x3e66c
        return
end
EsoDoom.AotBlockInsnCounts[0x3e9f4] = 3

EsoDoom.AotBlocks[0x3ea00] = function(S)
        -- 0x0003ea00 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003ea04 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003ea08 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ea0c BNE
        if S.R11 ~= S.R0 then S.pc = 0x3ea84 else S.pc = 0x3ea10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea00] = 4

EsoDoom.AotBlocks[0x3ea10] = function(S)
        -- 0x0003ea10 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003ea14 BLT
        do local a = S.R21; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3eaa4 else S.pc = 0x3ea18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea10] = 2

EsoDoom.AotBlocks[0x3ea18] = function(S)
        -- 0x0003ea18 LW
        S.R14 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ea1c ADDI
        S.R9 = BitAnd((S.R9 + (28)), 0xFFFFFFFF)
        -- 0x0003ea20 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003ea24 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003ea28 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0003ea2c ADD
        S.R24 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003ea30 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003ea34 JAL
        S.R1 = 0x3ea38
        S.pc = 0x54180
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea18] = 8

EsoDoom.AotBlocks[0x3ea20] = function(S)
        -- 0x0003ea20 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003ea24 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003ea28 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0003ea2c ADD
        S.R24 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003ea30 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003ea34 JAL
        S.R1 = 0x3ea38
        S.pc = 0x54180
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea20] = 6

EsoDoom.AotBlocks[0x3ea38] = function(S)
        -- 0x0003ea38 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3ea10 else S.pc = 0x3ea3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea38] = 1

EsoDoom.AotBlocks[0x3ea3c] = function(S)
        -- 0x0003ea3c LBU
        do local a = S.R24 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ea40 LBU
        do local a = S.R24 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ea44 LW
        S.R14 = S.mem[(S.R3 + (-1164))] or 0
        -- 0x0003ea48 ADDI
        S.R11 = BitAnd((S.R11 + (-65)), 0xFFFFFFFF)
        -- 0x0003ea4c ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0003ea50 BEQ
        if S.R14 == S.R0 then S.pc = 0x3e9f4 else S.pc = 0x3ea54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea3c] = 6

EsoDoom.AotBlocks[0x3ea54] = function(S)
        -- 0x0003ea54 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0003ea58 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0003ea5c SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x0003ea60 JAL
        S.R1 = 0x3ea64
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea54] = 4

EsoDoom.AotBlocks[0x3ea64] = function(S)
        -- 0x0003ea64 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003ea68 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ea6c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003ea70 JAL
        S.R1 = 0x3ea74
        S.pc = 0x3e66c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea64] = 4

EsoDoom.AotBlocks[0x3ea74] = function(S)
        -- 0x0003ea74 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0003ea78 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0003ea7c LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ea80 BEQ
        if S.R11 == S.R0 then S.pc = 0x3ea10 else S.pc = 0x3ea84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea74] = 4

EsoDoom.AotBlocks[0x3ea84] = function(S)
        -- 0x0003ea84 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ea88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ea8c ADDI
        S.R11 = BitAnd((S.R11 + (-65)), 0xFFFFFFFF)
        -- 0x0003ea90 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003ea94 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0003ea98 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003ea9c JAL
        S.R1 = 0x3eaa0
        S.pc = 0x3e66c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ea84] = 7

EsoDoom.AotBlocks[0x3eaa0] = function(S)
        -- 0x0003eaa0 BGE
        do local a = S.R21; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3ea18 else S.pc = 0x3eaa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaa0] = 1

EsoDoom.AotBlocks[0x3eaa4] = function(S)
        -- 0x0003eaa4 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003eaa8 BEQ
        if S.R14 == S.R18 then S.pc = 0x3ebec else S.pc = 0x3eaac end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaa4] = 2

EsoDoom.AotBlocks[0x3eaac] = function(S)
        -- 0x0003eaac ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003eab0 SW
        S.mem[(S.R3 + (428))] = S.R14
        -- 0x0003eab4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3eb3c else S.pc = 0x3eab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaac] = 3

EsoDoom.AotBlocks[0x3eab8] = function(S)
        -- 0x0003eab8 LUI
        S.R15 = 0x4c9000
        -- 0x0003eabc ADDI
        S.R8 = BitAnd((S.R15 + (896)), 0xFFFFFFFF)
        -- 0x0003eac0 ADDI
        S.R9 = BitAnd((S.R0 + (65)), 0xFFFFFFFF)
        -- 0x0003eac4 JAL
        S.pc = 0x3eb20
        return
end
EsoDoom.AotBlockInsnCounts[0x3eab8] = 4

EsoDoom.AotBlocks[0x3eac8] = function(S)
        -- 0x0003eac8 BNE
        if S.R15 ~= S.R26 then S.pc = 0x3eb10 else S.pc = 0x3eacc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eac8] = 1

EsoDoom.AotBlocks[0x3eacc] = function(S)
        -- 0x0003eacc LH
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
        -- 0x0003ead0 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec90 else S.pc = 0x3ead4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eacc] = 2

EsoDoom.AotBlocks[0x3ead4] = function(S)
        -- 0x0003ead4 LH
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
        -- 0x0003ead8 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec7c else S.pc = 0x3eadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ead4] = 2

EsoDoom.AotBlocks[0x3eadc] = function(S)
        -- 0x0003eadc LH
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
        -- 0x0003eae0 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec68 else S.pc = 0x3eae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eadc] = 2

EsoDoom.AotBlocks[0x3eae4] = function(S)
        -- 0x0003eae4 LH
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
        -- 0x0003eae8 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec54 else S.pc = 0x3eaec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eae4] = 2

EsoDoom.AotBlocks[0x3eaec] = function(S)
        -- 0x0003eaec LH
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
        -- 0x0003eaf0 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec40 else S.pc = 0x3eaf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaec] = 2

EsoDoom.AotBlocks[0x3eaf4] = function(S)
        -- 0x0003eaf4 LH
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
        -- 0x0003eaf8 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec2c else S.pc = 0x3eafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eaf4] = 2

EsoDoom.AotBlocks[0x3eafc] = function(S)
        -- 0x0003eafc LH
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
        -- 0x0003eb00 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec18 else S.pc = 0x3eb04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eafc] = 2

EsoDoom.AotBlocks[0x3eb04] = function(S)
        -- 0x0003eb04 LH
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
        -- 0x0003eb08 BEQ
        if S.R15 == S.R18 then S.pc = 0x3ec00 else S.pc = 0x3eb0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb04] = 2

EsoDoom.AotBlocks[0x3eb0c] = function(S)
        -- 0x0003eb0c LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003eb10 ADDI
        S.R15 = BitAnd((S.R9 + (-64)), 0xFFFFFFFF)
        -- 0x0003eb14 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003eb18 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3eb3c else S.pc = 0x3eb1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb0c] = 4

EsoDoom.AotBlocks[0x3eb10] = function(S)
        -- 0x0003eb10 ADDI
        S.R15 = BitAnd((S.R9 + (-64)), 0xFFFFFFFF)
        -- 0x0003eb14 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0003eb18 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3eb3c else S.pc = 0x3eb1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb10] = 3

EsoDoom.AotBlocks[0x3eb1c] = function(S)
        -- 0x0003eb1c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0003eb20 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003eb24 BNE
        if S.R15 ~= S.R18 then S.pc = 0x3eac8 else S.pc = 0x3eb28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb1c] = 3

EsoDoom.AotBlocks[0x3eb20] = function(S)
        -- 0x0003eb20 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003eb24 BNE
        if S.R15 ~= S.R18 then S.pc = 0x3eac8 else S.pc = 0x3eb28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb20] = 2

EsoDoom.AotBlocks[0x3eb28] = function(S)
        -- 0x0003eb28 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003eb2c LW
        S.R10 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003eb30 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003eb34 JAL
        S.R1 = 0x3eb38
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb28] = 4

EsoDoom.AotBlocks[0x3eb38] = function(S)
        -- 0x0003eb38 JAL
        S.pc = 0x3eb0c
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb38] = 1

EsoDoom.AotBlocks[0x3eb3c] = function(S)
        -- 0x0003eb3c LW
        S.R8 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003eb40 SLLI
        S.R10 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0003eb44 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0003eb48 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x0003eb4c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0003eb50 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003eb54 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003eb58 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0003eb5c JAL
        S.R1 = 0x3eb60
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb3c] = 9

EsoDoom.AotBlocks[0x3eb60] = function(S)
        -- 0x0003eb60 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003eb64 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003eb68 SW
        S.mem[(S.R8 + (4))] = S.R10
        -- 0x0003eb6c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0003eb70 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003eb74 SLLI
        S.R12 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0003eb78 LUI
        S.R13 = 0x4c9000
        -- 0x0003eb7c SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x0003eb80 ADDI
        S.R11 = BitAnd((S.R13 + (896)), 0xFFFFFFFF)
        -- 0x0003eb84 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003eb88 JAL
        S.R1 = 0x3eb8c
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb60] = 11

EsoDoom.AotBlocks[0x3eb8c] = function(S)
        -- 0x0003eb8c LW
        S.R8 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003eb90 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003eb94 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003eb98 ADDI
        S.R25 = BitAnd((S.R25 + (8)), 0xFFFFFFFF)
        -- 0x0003eb9c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003eba0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003eba4 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0003eba8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0003ebac BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e9b0 else S.pc = 0x3ebb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb8c] = 9

EsoDoom.AotBlocks[0x3eb90] = function(S)
        -- 0x0003eb90 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003eb94 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003eb98 ADDI
        S.R25 = BitAnd((S.R25 + (8)), 0xFFFFFFFF)
        -- 0x0003eb9c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003eba0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0003eba4 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0003eba8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0003ebac BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3e9b0 else S.pc = 0x3ebb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eb90] = 8

EsoDoom.AotBlocks[0x3ebb0] = function(S)
        -- 0x0003ebb0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003ebb4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0003ebb8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0003ebbc LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0003ebc0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0003ebc4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0003ebc8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003ebcc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003ebd0 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003ebd4 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003ebd8 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ebdc LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003ebe0 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003ebe4 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003ebe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebb0] = 15

EsoDoom.AotBlocks[0x3ebdc] = function(S)
        -- 0x0003ebdc LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003ebe0 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003ebe4 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0003ebe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebdc] = 4

EsoDoom.AotBlocks[0x3ebec] = function(S)
        -- 0x0003ebec LW
        S.R8 = S.mem[(S.R3 + (432))] or 0
        -- 0x0003ebf0 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003ebf4 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0003ebf8 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003ebfc JAL
        S.pc = 0x3eb90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebec] = 5

EsoDoom.AotBlocks[0x3ebf0] = function(S)
        -- 0x0003ebf0 LW
        S.R15 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003ebf4 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0003ebf8 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003ebfc JAL
        S.pc = 0x3eb90
        return
end
EsoDoom.AotBlockInsnCounts[0x3ebf0] = 4

EsoDoom.AotBlocks[0x3ec00] = function(S)
        -- 0x0003ec00 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec04 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec08 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec0c JAL
        S.R1 = 0x3ec10
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec00] = 4

EsoDoom.AotBlocks[0x3ec10] = function(S)
        -- 0x0003ec10 LW
        S.R14 = S.mem[(S.R3 + (428))] or 0
        -- 0x0003ec14 JAL
        S.pc = 0x3eb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec10] = 2

EsoDoom.AotBlocks[0x3ec18] = function(S)
        -- 0x0003ec18 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec1c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec20 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec24 JAL
        S.R1 = 0x3ec28
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec18] = 4

EsoDoom.AotBlocks[0x3ec28] = function(S)
        -- 0x0003ec28 JAL
        S.pc = 0x3eb04
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec28] = 1

EsoDoom.AotBlocks[0x3ec2c] = function(S)
        -- 0x0003ec2c LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec30 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec34 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec38 JAL
        S.R1 = 0x3ec3c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec2c] = 4

EsoDoom.AotBlocks[0x3ec3c] = function(S)
        -- 0x0003ec3c JAL
        S.pc = 0x3eafc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec3c] = 1

EsoDoom.AotBlocks[0x3ec40] = function(S)
        -- 0x0003ec40 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec44 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec48 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec4c JAL
        S.R1 = 0x3ec50
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec40] = 4

EsoDoom.AotBlocks[0x3ec50] = function(S)
        -- 0x0003ec50 JAL
        S.pc = 0x3eaf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec50] = 1

EsoDoom.AotBlocks[0x3ec54] = function(S)
        -- 0x0003ec54 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec58 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec5c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec60 JAL
        S.R1 = 0x3ec64
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec54] = 4

EsoDoom.AotBlocks[0x3ec64] = function(S)
        -- 0x0003ec64 JAL
        S.pc = 0x3eaec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec64] = 1

EsoDoom.AotBlocks[0x3ec68] = function(S)
        -- 0x0003ec68 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec6c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec70 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec74 JAL
        S.R1 = 0x3ec78
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec68] = 4

EsoDoom.AotBlocks[0x3ec78] = function(S)
        -- 0x0003ec78 JAL
        S.pc = 0x3eae4
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec78] = 1

EsoDoom.AotBlocks[0x3ec7c] = function(S)
        -- 0x0003ec7c LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec80 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec84 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec88 JAL
        S.R1 = 0x3ec8c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec7c] = 4

EsoDoom.AotBlocks[0x3ec8c] = function(S)
        -- 0x0003ec8c JAL
        S.pc = 0x3eadc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec8c] = 1

EsoDoom.AotBlocks[0x3ec90] = function(S)
        -- 0x0003ec90 LW
        S.R11 = S.mem[(S.R3 + (424))] or 0
        -- 0x0003ec94 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ec98 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003ec9c JAL
        S.R1 = 0x3eca0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x3ec90] = 4

EsoDoom.AotBlocks[0x3eca0] = function(S)
        -- 0x0003eca0 JAL
        S.pc = 0x3ead4
        return
end
EsoDoom.AotBlockInsnCounts[0x3eca0] = 1

EsoDoom.AotBlocks[0x3eca4] = function(S)
        -- 0x0003eca4 SW
        S.mem[(S.R3 + (432))] = S.R0
        -- 0x0003eca8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eca4] = 2

EsoDoom.AotBlocks[0x3ecac] = function(S)
        -- 0x0003ecac LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003ecb0 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ecb4 JAL
        S.pc = 0x3ebdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecac] = 3

EsoDoom.AotBlocks[0x3ecb8] = function(S)
        -- 0x0003ecb8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003ecbc LUI
        S.R15 = 0x4ca000
        -- 0x0003ecc0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003ecc4 ADDI
        S.R12 = BitAnd((S.R0 + (640)), 0xFFFFFFFF)
        -- 0x0003ecc8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003eccc ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003ecd0 ADDI
        S.R10 = BitAnd((S.R15 + (-1748)), 0xFFFFFFFF)
        -- 0x0003ecd4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003ecd8 JAL
        S.R1 = 0x3ecdc
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecb8] = 9

EsoDoom.AotBlocks[0x3ecdc] = function(S)
        -- 0x0003ecdc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003ece0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ece4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ece8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003ecec JAL
        S.pc = 0x3e8ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecdc] = 5

EsoDoom.AotBlocks[0x3ecf0] = function(S)
        -- 0x0003ecf0 LUI
        S.R15 = 0x4c7000
        -- 0x0003ecf4 ADDI
        S.R15 = BitAnd((S.R15 + (1408)), 0xFFFFFFFF)
        -- 0x0003ecf8 SW
        S.mem[(S.R3 + (420))] = S.R15
        -- 0x0003ecfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ecf0] = 4

EsoDoom.AotBlocks[0x3ed00] = function(S)
        -- 0x0003ed00 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003ed04 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0003ed08 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0003ed0c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0003ed10 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ed14 ADDI
        S.R23 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0003ed18 LW
        S.R22 = S.mem[(S.R3 + (72))] or 0
        -- 0x0003ed1c BEQ
        if S.R14 == S.R23 then S.pc = 0x3ee20 else S.pc = 0x3ed20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed00] = 8

EsoDoom.AotBlocks[0x3ed20] = function(S)
        -- 0x0003ed20 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0003ed24 LUI
        S.R21 = 0x10000
        -- 0x0003ed28 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0003ed2c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0003ed30 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0003ed34 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0003ed38 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0003ed3c SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0003ed40 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0003ed44 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0003ed48 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0003ed4c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ed50 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0003ed54 LW
        S.R6 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003ed58 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ed5c LW
        S.R30 = S.mem[(S.R3 + (404))] or 0
        -- 0x0003ed60 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ed64 ADDI
        S.R28 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003ed68 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003ed6c SUB
        S.R13 = BitAnd((S.R22 - S.R14), 0xFFFFFFFF)
        -- 0x0003ed70 LW
        S.R14 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003ed74 LW
        S.R29 = S.mem[(S.R3 + (416))] or 0
        -- 0x0003ed78 LW
        S.R11 = S.mem[(S.R3 + (412))] or 0
        -- 0x0003ed7c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003ed80 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x0003ed84 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003ed88 MUL
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ed8c ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003ed90 LH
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
        -- 0x0003ed94 ADD
        S.R14 = BitAnd((S.R12 + S.R21), 0xFFFFFFFF)
        -- 0x0003ed98 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ed9c SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003eda0 ADDI
        S.R10 = BitAnd((S.R8 + (3)), 0xFFFFFFFF)
        -- 0x0003eda4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003eda8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003edac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003edb0 SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003edb4 BLT
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3edc0 else S.pc = 0x3edb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed20] = 38

EsoDoom.AotBlocks[0x3ed54] = function(S)
        -- 0x0003ed54 LW
        S.R6 = S.mem[(S.R3 + (408))] or 0
        -- 0x0003ed58 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ed5c LW
        S.R30 = S.mem[(S.R3 + (404))] or 0
        -- 0x0003ed60 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ed64 ADDI
        S.R28 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003ed68 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003ed6c SUB
        S.R13 = BitAnd((S.R22 - S.R14), 0xFFFFFFFF)
        -- 0x0003ed70 LW
        S.R14 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003ed74 LW
        S.R29 = S.mem[(S.R3 + (416))] or 0
        -- 0x0003ed78 LW
        S.R11 = S.mem[(S.R3 + (412))] or 0
        -- 0x0003ed7c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003ed80 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x0003ed84 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0003ed88 MUL
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003ed8c ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0003ed90 LH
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
        -- 0x0003ed94 ADD
        S.R14 = BitAnd((S.R12 + S.R21), 0xFFFFFFFF)
        -- 0x0003ed98 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0003ed9c SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003eda0 ADDI
        S.R10 = BitAnd((S.R8 + (3)), 0xFFFFFFFF)
        -- 0x0003eda4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0003eda8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003edac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003edb0 SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003edb4 BLT
        do local a = S.R15; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3edc0 else S.pc = 0x3edb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ed54] = 25

EsoDoom.AotBlocks[0x3edb8] = function(S)
        -- 0x0003edb8 ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0003edbc SW
        S.mem[(S.R3 + (80))] = S.R15
        -- 0x0003edc0 LH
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
        -- 0x0003edc4 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3edd0 else S.pc = 0x3edc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edb8] = 4

EsoDoom.AotBlocks[0x3edc0] = function(S)
        -- 0x0003edc0 LH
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
        -- 0x0003edc4 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3edd0 else S.pc = 0x3edc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edc0] = 2

EsoDoom.AotBlocks[0x3edc8] = function(S)
        -- 0x0003edc8 ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0003edcc SW
        S.mem[(S.R3 + (84))] = S.R14
        -- 0x0003edd0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ee38 else S.pc = 0x3edd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edc8] = 3

EsoDoom.AotBlocks[0x3edd0] = function(S)
        -- 0x0003edd0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ee38 else S.pc = 0x3edd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edd0] = 1

EsoDoom.AotBlocks[0x3edd4] = function(S)
        -- 0x0003edd4 SW
        S.mem[(S.R3 + (68))] = S.R10
        -- 0x0003edd8 LW
        S.R15 = S.mem[(S.R3 + (148))] or 0
        -- 0x0003eddc SW
        S.mem[(S.R3 + (72))] = S.R13
        -- 0x0003ede0 JALR
        do local t = S.R15 + (0); S.R1 = 0x3ede4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edd4] = 4

EsoDoom.AotBlocks[0x3edf8] = function(S)
        -- 0x0003edf8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0003edfc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003ee00 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003ee04 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ee08 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ee0c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003ee10 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003ee14 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ee18 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003ee1c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ee20 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003ee24 SW
        S.mem[(S.R3 + (72))] = S.R22
        -- 0x0003ee28 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ee2c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003ee30 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003ee34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3edf8] = 16

EsoDoom.AotBlocks[0x3ee20] = function(S)
        -- 0x0003ee20 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0003ee24 SW
        S.mem[(S.R3 + (72))] = S.R22
        -- 0x0003ee28 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ee2c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003ee30 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003ee34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee20] = 6

EsoDoom.AotBlocks[0x3ee38] = function(S)
        -- 0x0003ee38 ADD
        S.R8 = BitAnd((S.R8 + S.R28), 0xFFFFFFFF)
        -- 0x0003ee3c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ee40 BNE
        if S.R14 ~= S.R23 then S.pc = 0x3ed54 else S.pc = 0x3ee44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee38] = 3

EsoDoom.AotBlocks[0x3ee44] = function(S)
        -- 0x0003ee44 JAL
        S.pc = 0x3edf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee44] = 1

EsoDoom.AotBlocks[0x3ee48] = function(S)
        -- 0x0003ee48 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0003ee4c LW
        S.R15 = S.mem[(S.R3 + (4))] or 0
        -- 0x0003ee50 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0003ee54 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ee58 LW
        S.R10 = S.mem[(S.R10 + (48))] or 0
        -- 0x0003ee5c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003ee60 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003ee64 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003ee68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003ee6c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0003ee70 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0003ee74 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0003ee78 JAL
        S.R1 = 0x3ee7c
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee48] = 13

EsoDoom.AotBlocks[0x3ee7c] = function(S)
        -- 0x0003ee7c LW
        S.R15 = S.mem[(S.R18 + (52))] or 0
        -- 0x0003ee80 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003ee84 SW
        S.mem[(S.R3 + (92))] = S.R15
        -- 0x0003ee88 BEQ
        if S.R15 == S.R0 then S.pc = 0x3ef8c else S.pc = 0x3ee8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee7c] = 4

EsoDoom.AotBlocks[0x3ee8c] = function(S)
        -- 0x0003ee8c LW
        S.R15 = S.mem[(S.R18 + (56))] or 0
        -- 0x0003ee90 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 26), 0xFFFFFFFF)
        -- 0x0003ee94 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x0003ee98 BNE
        if S.R14 ~= S.R0 then S.pc = 0x3ef68 else S.pc = 0x3ee9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee8c] = 4

EsoDoom.AotBlocks[0x3ee9c] = function(S)
        -- 0x0003ee9c LW
        S.R15 = S.mem[(S.R18 + (40))] or 0
        -- 0x0003eea0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3eea8 else S.pc = 0x3eea4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ee9c] = 2

EsoDoom.AotBlocks[0x3eea4] = function(S)
        -- 0x0003eea4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0003eea8 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003eeac LW
        S.R10 = S.mem[(S.R18 + (44))] or 0
        -- 0x0003eeb0 LW
        S.R11 = S.mem[(S.R18 + (36))] or 0
        -- 0x0003eeb4 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0003eeb8 LW
        S.R20 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003eebc SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003eec0 SW
        S.mem[(S.R3 + (408))] = S.R11
        -- 0x0003eec4 LW
        S.R19 = S.mem[(S.R18 + (32))] or 0
        -- 0x0003eec8 SW
        S.mem[(S.R3 + (72))] = S.R10
        -- 0x0003eecc JAL
        S.R1 = 0x3eed0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3eea4] = 11

EsoDoom.AotBlocks[0x3eea8] = function(S)
        -- 0x0003eea8 LW
        S.R14 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003eeac LW
        S.R10 = S.mem[(S.R18 + (44))] or 0
        -- 0x0003eeb0 LW
        S.R11 = S.mem[(S.R18 + (36))] or 0
        -- 0x0003eeb4 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0003eeb8 LW
        S.R20 = S.mem[(S.R3 + (204))] or 0
        -- 0x0003eebc SW
        S.mem[(S.R3 + (76))] = S.R15
        -- 0x0003eec0 SW
        S.mem[(S.R3 + (408))] = S.R11
        -- 0x0003eec4 LW
        S.R19 = S.mem[(S.R18 + (32))] or 0
        -- 0x0003eec8 SW
        S.mem[(S.R3 + (72))] = S.R10
        -- 0x0003eecc JAL
        S.R1 = 0x3eed0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3eea8] = 10

EsoDoom.AotBlocks[0x3eed0] = function(S)
        -- 0x0003eed0 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x0003eed4 LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003eed8 SUB
        S.R10 = BitAnd((S.R20 - S.R10), 0xFFFFFFFF)
        -- 0x0003eedc SW
        S.mem[(S.R3 + (404))] = S.R10
        -- 0x0003eee0 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003eee4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3ef40 else S.pc = 0x3eee8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eed0] = 6

EsoDoom.AotBlocks[0x3eee8] = function(S)
        -- 0x0003eee8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x0003eeec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003eef0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003eef4 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003eef8 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003eefc LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ef00 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003ef04 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0003ef08 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0003ef0c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0003ef10 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0003ef14 SLLI
        S.R10 = BitAnd((S.R10 * 16777216), 0xFFFFFFFF)
        -- 0x0003ef18 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0003ef1c ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003ef20 JAL
        S.R1 = 0x3ef24
        S.pc = 0x3ed00
        return
end
EsoDoom.AotBlockInsnCounts[0x3eee8] = 15

EsoDoom.AotBlocks[0x3ef24] = function(S)
        -- 0x0003ef24 LW
        S.R15 = S.mem[(S.R3 + (88))] or 0
        -- 0x0003ef28 LW
        S.R13 = S.mem[(S.R18 + (40))] or 0
        -- 0x0003ef2c LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003ef30 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003ef34 SW
        S.mem[(S.R3 + (88))] = S.R15
        -- 0x0003ef38 ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x0003ef3c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3eee8 else S.pc = 0x3ef40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef24] = 7

EsoDoom.AotBlocks[0x3ef40] = function(S)
        -- 0x0003ef40 LW
        S.R15 = S.mem[(S.R3 + (144))] or 0
        -- 0x0003ef44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003ef48 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003ef4c SW
        S.mem[(S.R3 + (148))] = S.R15
        -- 0x0003ef50 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003ef54 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003ef58 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003ef5c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003ef60 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0003ef64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef40] = 10

EsoDoom.AotBlocks[0x3ef68] = function(S)
        -- 0x0003ef68 LW
        S.R14 = S.mem[(S.R3 + (56))] or 0
        -- 0x0003ef6c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 18), 0xFFFFFFFF)
        -- 0x0003ef70 LW
        S.R13 = S.mem[(S.R3 + (136))] or 0
        -- 0x0003ef74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x300)
        -- 0x0003ef78 ADDI
        S.R15 = BitAnd((S.R15 + (-256)), 0xFFFFFFFF)
        -- 0x0003ef7c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003ef80 SW
        S.mem[(S.R3 + (60))] = S.R15
        -- 0x0003ef84 SW
        S.mem[(S.R3 + (148))] = S.R13
        -- 0x0003ef88 JAL
        S.pc = 0x3ee9c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef68] = 9

EsoDoom.AotBlocks[0x3ef8c] = function(S)
        -- 0x0003ef8c LW
        S.R15 = S.mem[(S.R3 + (140))] or 0
        -- 0x0003ef90 SW
        S.mem[(S.R3 + (148))] = S.R15
        -- 0x0003ef94 JAL
        S.pc = 0x3ee9c
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef8c] = 3

EsoDoom.AotBlocks[0x3ef98] = function(S)
        -- 0x0003ef98 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003ef9c LW
        S.R14 = S.mem[(S.R3 + (188))] or 0
        -- 0x0003efa0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003efa4 LW
        S.R18 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003efa8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003efac LW
        S.R15 = S.mem[(S.R3 + (184))] or 0
        -- 0x0003efb0 LW
        S.R11 = S.mem[(S.R3 + (172))] or 0
        -- 0x0003efb4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003efb8 LW
        S.R9 = S.mem[(S.R10 + (16))] or 0
        -- 0x0003efbc SUB
        S.R18 = BitAnd((S.R18 - S.R14), 0xFFFFFFFF)
        -- 0x0003efc0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003efc4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003efc8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003efcc SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0003efd0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003efd4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003efd8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0003efdc JAL
        S.R1 = 0x3efe0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3ef98] = 18

EsoDoom.AotBlocks[0x3efe0] = function(S)
        -- 0x0003efe0 LW
        S.R11 = S.mem[(S.R3 + (168))] or 0
        -- 0x0003efe4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003efe8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003efec JAL
        S.R1 = 0x3eff0
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3efe0] = 4

EsoDoom.AotBlocks[0x3eff0] = function(S)
        -- 0x0003eff0 ADD
        S.R15 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0003eff4 LUI
        S.R14 = 0x40000
        -- 0x0003eff8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f020 else S.pc = 0x3effc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3eff0] = 3

EsoDoom.AotBlocks[0x3effc] = function(S)
        -- 0x0003effc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003f000 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003f004 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003f008 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003f00c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003f010 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003f014 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003f018 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003f01c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3effc] = 9

EsoDoom.AotBlocks[0x3f020] = function(S)
        -- 0x0003f020 LW
        S.R10 = S.mem[(S.R3 + (200))] or 0
        -- 0x0003f024 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f028 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003f02c JAL
        S.R1 = 0x3f030
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f020] = 4

EsoDoom.AotBlocks[0x3f030] = function(S)
        -- 0x0003f030 LW
        S.R11 = S.mem[(S.R3 + (168))] or 0
        -- 0x0003f034 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f038 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003f03c JAL
        S.R1 = 0x3f040
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f030] = 4

EsoDoom.AotBlocks[0x3f040] = function(S)
        -- 0x0003f040 LW
        S.R11 = S.mem[(S.R3 + (172))] or 0
        -- 0x0003f044 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f048 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003f04c JAL
        S.R1 = 0x3f050
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f040] = 4

EsoDoom.AotBlocks[0x3f050] = function(S)
        -- 0x0003f050 SUB
        S.R9 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0003f054 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f058 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003f05c BGE
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f064 else S.pc = 0x3f060 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f050] = 4

EsoDoom.AotBlocks[0x3f060] = function(S)
        -- 0x0003f060 SUB
        S.R14 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x0003f064 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f068 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3effc else S.pc = 0x3f06c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f060] = 3

EsoDoom.AotBlocks[0x3f064] = function(S)
        -- 0x0003f064 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f068 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3effc else S.pc = 0x3f06c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f064] = 2

EsoDoom.AotBlocks[0x3f06c] = function(S)
        -- 0x0003f06c LW
        S.R13 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003f070 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f074 LW
        S.R14 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003f078 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0003f07c SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x0003f080 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003f084 LW
        S.R18 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003f088 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0003f08c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0003f090 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003f094 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f098 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f09c LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003f0a0 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003f0a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f200 else S.pc = 0x3f0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f06c] = 15

EsoDoom.AotBlocks[0x3f080] = function(S)
        -- 0x0003f080 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003f084 LW
        S.R18 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003f088 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0003f08c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0003f090 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003f094 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f098 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f09c LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003f0a0 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003f0a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f200 else S.pc = 0x3f0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f080] = 10

EsoDoom.AotBlocks[0x3f0a8] = function(S)
        -- 0x0003f0a8 LBU
        do local a = S.R18 + (20); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003f0ac LH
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
        -- 0x0003f0b0 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f0b4 LW
        S.R15 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003f0b8 SLLI
        S.R20 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003f0bc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f0c0 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003f0c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f0c8 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0003f0cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003f0d0 JAL
        S.R1 = 0x3f0d4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0a8] = 11

EsoDoom.AotBlocks[0x3f0b4] = function(S)
        -- 0x0003f0b4 LW
        S.R15 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003f0b8 SLLI
        S.R20 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0003f0bc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f0c0 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003f0c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f0c8 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0003f0cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003f0d0 JAL
        S.R1 = 0x3f0d4
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0b4] = 8

EsoDoom.AotBlocks[0x3f0d4] = function(S)
        -- 0x0003f0d4 LW
        S.R12 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f0d8 LW
        S.R13 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f0dc ADD
        S.R18 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0003f0e0 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x0003f0e4 BGE
        do local a = S.R13; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f0f0 else S.pc = 0x3f0e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0d4] = 5

EsoDoom.AotBlocks[0x3f0e8] = function(S)
        -- 0x0003f0e8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f0ec JAL
        S.pc = 0x3effc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0e8] = 2

EsoDoom.AotBlocks[0x3f0f0] = function(S)
        -- 0x0003f0f0 LW
        S.R13 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f0f4 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f0f8 ADD
        S.R13 = BitAnd((S.R13 + S.R20), 0xFFFFFFFF)
        -- 0x0003f0fc LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x0003f100 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0003f104 JAL
        S.R1 = 0x3f108
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f0f0] = 6

EsoDoom.AotBlocks[0x3f108] = function(S)
        -- 0x0003f108 LW
        S.R15 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f10c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003f110 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003f114 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003f118 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f0e8 else S.pc = 0x3f11c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f108] = 5

EsoDoom.AotBlocks[0x3f11c] = function(S)
        -- 0x0003f11c LW
        S.R9 = S.mem[(S.R3 + (420))] or 0
        -- 0x0003f120 LUI
        S.R13 = 0x4c9000
        -- 0x0003f124 ADDI
        S.R13 = BitAnd((S.R13 + (896)), 0xFFFFFFFF)
        -- 0x0003f128 BEQ
        if S.R9 == S.R13 then S.pc = 0x3f26c else S.pc = 0x3f12c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f11c] = 4

EsoDoom.AotBlocks[0x3f12c] = function(S)
        -- 0x0003f12c ADDI
        S.R13 = BitAnd((S.R9 + (60)), 0xFFFFFFFF)
        -- 0x0003f130 SW
        S.mem[(S.R3 + (420))] = S.R13
        -- 0x0003f134 LW
        S.R13 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f138 LW
        S.R11 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f13c SLL
        S.R13 = BitAnd((S.R21 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f140 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x0003f144 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f148 LW
        S.R12 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003f14c SW
        S.mem[(S.R9 + (56))] = S.R11
        -- 0x0003f150 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f154 SW
        S.mem[(S.R9 + (16))] = S.R13
        -- 0x0003f158 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x0003f15c ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x0003f160 SW
        S.mem[(S.R9 + (20))] = S.R11
        -- 0x0003f164 SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x0003f168 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f16c LW
        S.R12 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003f170 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003f174 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x0003f178 SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003f17c SW
        S.mem[(S.R9 + (44))] = S.R12
        -- 0x0003f180 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003f184 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f18c else S.pc = 0x3f188 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f12c] = 23

EsoDoom.AotBlocks[0x3f134] = function(S)
        -- 0x0003f134 LW
        S.R13 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f138 LW
        S.R11 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f13c SLL
        S.R13 = BitAnd((S.R21 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f140 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x0003f144 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f148 LW
        S.R12 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003f14c SW
        S.mem[(S.R9 + (56))] = S.R11
        -- 0x0003f150 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f154 SW
        S.mem[(S.R9 + (16))] = S.R13
        -- 0x0003f158 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x0003f15c ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x0003f160 SW
        S.mem[(S.R9 + (20))] = S.R11
        -- 0x0003f164 SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x0003f168 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f16c LW
        S.R12 = S.mem[(S.R3 + (180))] or 0
        -- 0x0003f170 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003f174 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x0003f178 SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0003f17c SW
        S.mem[(S.R9 + (44))] = S.R12
        -- 0x0003f180 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0003f184 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f18c else S.pc = 0x3f188 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f134] = 21

EsoDoom.AotBlocks[0x3f188] = function(S)
        -- 0x0003f188 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f18c LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f190 SW
        S.mem[(S.R9 + (8))] = S.R11
        -- 0x0003f194 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f19c else S.pc = 0x3f198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f188] = 4

EsoDoom.AotBlocks[0x3f18c] = function(S)
        -- 0x0003f18c LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f190 SW
        S.mem[(S.R9 + (8))] = S.R11
        -- 0x0003f194 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f19c else S.pc = 0x3f198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f18c] = 3

EsoDoom.AotBlocks[0x3f198] = function(S)
        -- 0x0003f198 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f19c SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0003f1a0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f1a4 LUI
        S.R10 = 0x10000
        -- 0x0003f1a8 JAL
        S.R1 = 0x3f1ac
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f198] = 5

EsoDoom.AotBlocks[0x3f19c] = function(S)
        -- 0x0003f19c SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0003f1a0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f1a4 LUI
        S.R10 = 0x10000
        -- 0x0003f1a8 JAL
        S.R1 = 0x3f1ac
        S.pc = 0x1cbf4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f19c] = 4

EsoDoom.AotBlocks[0x3f1ac] = function(S)
        -- 0x0003f1ac BEQ
        if S.R22 == S.R0 then S.pc = 0x3f23c else S.pc = 0x3f1b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1ac] = 1

EsoDoom.AotBlocks[0x3f1b0] = function(S)
        -- 0x0003f1b0 LW
        S.R15 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f1b4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0003f1b8 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0003f1bc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f1c0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f1c4 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f1c8 SW
        S.mem[(S.R9 + (40))] = S.R10
        -- 0x0003f1cc SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x0003f1d0 BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f1e4 else S.pc = 0x3f1d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1b0] = 9

EsoDoom.AotBlocks[0x3f1c4] = function(S)
        -- 0x0003f1c4 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f1c8 SW
        S.mem[(S.R9 + (40))] = S.R10
        -- 0x0003f1cc SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x0003f1d0 BGE
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f1e4 else S.pc = 0x3f1d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1c4] = 4

EsoDoom.AotBlocks[0x3f1d4] = function(S)
        -- 0x0003f1d4 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0003f1d8 MUL
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003f1dc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f1e0 SW
        S.mem[(S.R9 + (32))] = S.R15
        -- 0x0003f1e4 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f1e8 SW
        S.mem[(S.R9 + (48))] = S.R19
        -- 0x0003f1ec SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x0003f1f0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f244 else S.pc = 0x3f1f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1d4] = 8

EsoDoom.AotBlocks[0x3f1e4] = function(S)
        -- 0x0003f1e4 LW
        S.R15 = S.mem[(S.R8 + (104))] or 0
        -- 0x0003f1e8 SW
        S.mem[(S.R9 + (48))] = S.R19
        -- 0x0003f1ec SLLI
        S.R14 = BitAnd((S.R15 * 8192), 0xFFFFFFFF)
        -- 0x0003f1f0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f244 else S.pc = 0x3f1f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1e4] = 4

EsoDoom.AotBlocks[0x3f1f4] = function(S)
        -- 0x0003f1f4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f1f8 SW
        S.mem[(S.R9 + (52))] = S.R0
        -- 0x0003f1fc JAL
        S.pc = 0x3effc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f1f4] = 3

EsoDoom.AotBlocks[0x3f200] = function(S)
        -- 0x0003f200 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f204 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f208 JAL
        S.R1 = 0x3f20c
        S.pc = 0x3bfc0
        return
end
EsoDoom.AotBlockInsnCounts[0x3f200] = 3

EsoDoom.AotBlocks[0x3f20c] = function(S)
        -- 0x0003f20c LW
        S.R14 = S.mem[(S.R8 + (32))] or 0
        -- 0x0003f210 LUI
        S.R15 = 0x90000000
        -- 0x0003f214 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0003f218 ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0003f21c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 29), 0xFFFFFFFF)
        -- 0x0003f220 SLLI
        S.R15 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0003f224 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f228 ADD
        S.R18 = BitAnd((S.R18 + S.R10), 0xFFFFFFFF)
        -- 0x0003f22c LH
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
        -- 0x0003f230 LBU
        do local a = S.R18 + (20); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003f234 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f238 JAL
        S.pc = 0x3f0b4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f20c] = 12

EsoDoom.AotBlocks[0x3f23c] = function(S)
        -- 0x0003f23c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f240 JAL
        S.pc = 0x3f1c4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f23c] = 2

EsoDoom.AotBlocks[0x3f244] = function(S)
        -- 0x0003f244 LW
        S.R15 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003f248 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f258 else S.pc = 0x3f24c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f244] = 2

EsoDoom.AotBlocks[0x3f24c] = function(S)
        -- 0x0003f24c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f250 SW
        S.mem[(S.R9 + (52))] = S.R15
        -- 0x0003f254 JAL
        S.pc = 0x3effc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f24c] = 3

EsoDoom.AotBlocks[0x3f258] = function(S)
        -- 0x0003f258 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f25c SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003f260 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f278 else S.pc = 0x3f264 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f258] = 3

EsoDoom.AotBlocks[0x3f264] = function(S)
        -- 0x0003f264 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003f268 JAL
        S.pc = 0x3f24c
        return
end
EsoDoom.AotBlockInsnCounts[0x3f264] = 2

EsoDoom.AotBlocks[0x3f26c] = function(S)
        -- 0x0003f26c LUI
        S.R9 = 0x4c7000
        -- 0x0003f270 ADDI
        S.R9 = BitAnd((S.R9 + (1348)), 0xFFFFFFFF)
        -- 0x0003f274 JAL
        S.pc = 0x3f134
        return
end
EsoDoom.AotBlockInsnCounts[0x3f26c] = 3

EsoDoom.AotBlocks[0x3f278] = function(S)
        -- 0x0003f278 LW
        S.R13 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f27c ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0003f280 ADDI
        S.R14 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003f284 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003f288 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x0003f28c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f294 else S.pc = 0x3f290 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f278] = 6

EsoDoom.AotBlocks[0x3f290] = function(S)
        -- 0x0003f290 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003f294 LW
        S.R14 = S.mem[(S.R3 + (440))] or 0
        -- 0x0003f298 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f29c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f2a0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f2a4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f2a8 SW
        S.mem[(S.R9 + (52))] = S.R15
        -- 0x0003f2ac JAL
        S.pc = 0x3effc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f290] = 8

EsoDoom.AotBlocks[0x3f294] = function(S)
        -- 0x0003f294 LW
        S.R14 = S.mem[(S.R3 + (440))] or 0
        -- 0x0003f298 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f29c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003f2a0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f2a4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f2a8 SW
        S.mem[(S.R9 + (52))] = S.R15
        -- 0x0003f2ac JAL
        S.pc = 0x3effc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f294] = 7

EsoDoom.AotBlocks[0x3f2b0] = function(S)
        -- 0x0003f2b0 LW
        S.R14 = S.mem[(S.R10 + (68))] or 0
        -- 0x0003f2b4 LW
        S.R15 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x0003f2b8 BEQ
        if S.R14 == S.R15 then S.pc = 0x3f344 else S.pc = 0x3f2bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f2b0] = 3

EsoDoom.AotBlocks[0x3f2bc] = function(S)
        -- 0x0003f2bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003f2c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003f2c4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003f2c8 SW
        S.mem[(S.R10 + (68))] = S.R15
        -- 0x0003f2cc LH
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
        -- 0x0003f2d0 LW
        S.R14 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003f2d4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003f2d8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f2dc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f32c else S.pc = 0x3f2e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f2bc] = 9

EsoDoom.AotBlocks[0x3f2e0] = function(S)
        -- 0x0003f2e0 ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003f2e4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f338 else S.pc = 0x3f2e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f2e0] = 2

EsoDoom.AotBlocks[0x3f2e8] = function(S)
        -- 0x0003f2e8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f2ec ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f2f0 LUI
        S.R14 = 0x4a1000
        -- 0x0003f2f4 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003f2f8 ADDI
        S.R14 = BitAnd((S.R14 + (1604)), 0xFFFFFFFF)
        -- 0x0003f2fc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003f300 LW
        S.R8 = S.mem[(S.R10 + (72))] or 0
        -- 0x0003f304 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003f308 BEQ
        if S.R8 == S.R0 then S.pc = 0x3f31c else S.pc = 0x3f30c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f2e8] = 9

EsoDoom.AotBlocks[0x3f300] = function(S)
        -- 0x0003f300 LW
        S.R8 = S.mem[(S.R10 + (72))] or 0
        -- 0x0003f304 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003f308 BEQ
        if S.R8 == S.R0 then S.pc = 0x3f31c else S.pc = 0x3f30c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f300] = 3

EsoDoom.AotBlocks[0x3f30c] = function(S)
        -- 0x0003f30c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f310 JAL
        S.R1 = 0x3f314
        S.pc = 0x3ef98
        return
end
EsoDoom.AotBlockInsnCounts[0x3f30c] = 2

EsoDoom.AotBlocks[0x3f314] = function(S)
        -- 0x0003f314 LW
        S.R8 = S.mem[(S.R8 + (24))] or 0
        -- 0x0003f318 BNE
        if S.R8 ~= S.R0 then S.pc = 0x3f30c else S.pc = 0x3f31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f314] = 2

EsoDoom.AotBlocks[0x3f31c] = function(S)
        -- 0x0003f31c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f320 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f324 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003f328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f31c] = 4

EsoDoom.AotBlocks[0x3f32c] = function(S)
        -- 0x0003f32c LUI
        S.R15 = 0x4a1000
        -- 0x0003f330 ADDI
        S.R15 = BitAnd((S.R15 + (1604)), 0xFFFFFFFF)
        -- 0x0003f334 JAL
        S.pc = 0x3f300
        return
end
EsoDoom.AotBlockInsnCounts[0x3f32c] = 3

EsoDoom.AotBlocks[0x3f338] = function(S)
        -- 0x0003f338 LUI
        S.R15 = 0x4a2000
        -- 0x0003f33c ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x0003f340 JAL
        S.pc = 0x3f300
        return
end
EsoDoom.AotBlockInsnCounts[0x3f338] = 3

EsoDoom.AotBlocks[0x3f344] = function(S)
        -- 0x0003f344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f344] = 1

EsoDoom.AotBlocks[0x3f348] = function(S)
        -- 0x0003f348 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003f34c LW
        S.R14 = S.mem[(S.R3 + (436))] or 0
        -- 0x0003f350 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003f354 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f358 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0003f35c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0003f360 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003f364 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x0003f368 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x0003f36c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0003f370 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x0003f374 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0003f378 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003f37c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003f380 SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x0003f384 LH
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
        -- 0x0003f388 LW
        S.R14 = S.mem[(S.R3 + (-56))] or 0
        -- 0x0003f38c SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x0003f390 SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0003f394 SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x0003f398 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x0003f39c LW
        S.R8 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003f3a0 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003f3a4 SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x0003f3a8 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x0003f3ac SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x0003f3b0 LUI
        S.R13 = 0xff600000
        -- 0x0003f3b4 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x0003f3b8 LBU
        do local a = S.R15 + (20); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003f3bc ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0003f3c0 LW
        S.R11 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f3c4 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x0003f3c8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f3cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f3d0 ADDI
        S.R21 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f3d4 JAL
        S.R1 = 0x3f3d8
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f348] = 36

EsoDoom.AotBlocks[0x3f3d8] = function(S)
        -- 0x0003f3d8 LW
        S.R15 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f3dc LW
        S.R12 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f3e0 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0003f3e4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003f3e8 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f410 else S.pc = 0x3f3ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3d8] = 5

EsoDoom.AotBlocks[0x3f3ec] = function(S)
        -- 0x0003f3ec LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0003f3f0 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x0003f3f4 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x0003f3f8 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x0003f3fc LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x0003f400 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x0003f404 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x0003f408 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x0003f40c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f3ec] = 9

EsoDoom.AotBlocks[0x3f410] = function(S)
        -- 0x0003f410 LW
        S.R12 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f414 LW
        S.R11 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f418 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003f41c ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x0003f420 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f424 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0003f428 JAL
        S.R1 = 0x3f42c
        S.pc = 0x1cbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x3f410] = 7

EsoDoom.AotBlocks[0x3f42c] = function(S)
        -- 0x0003f42c LW
        S.R14 = S.mem[(S.R3 + (208))] or 0
        -- 0x0003f430 ADD
        S.R12 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003f434 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0003f438 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0003f43c BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f3ec else S.pc = 0x3f440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f42c] = 5

EsoDoom.AotBlocks[0x3f440] = function(S)
        -- 0x0003f440 LW
        S.R11 = S.mem[(S.R3 + (-60))] or 0
        -- 0x0003f444 LW
        S.R10 = S.mem[(S.R18 + (12))] or 0
        -- 0x0003f448 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f44c ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x0003f450 LW
        S.R17 = S.mem[(S.R11 + (0))] or 0
        -- 0x0003f454 LUI
        S.R14 = 0x648000
        -- 0x0003f458 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x0003f45c SUB
        S.R10 = BitAnd((S.R10 - S.R17), 0xFFFFFFFF)
        -- 0x0003f460 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0003f464 SW
        S.mem[(S.R2 + (64))] = S.R14
        -- 0x0003f468 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f46c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f474 else S.pc = 0x3f470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f440] = 12

EsoDoom.AotBlocks[0x3f470] = function(S)
        -- 0x0003f470 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f474 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f478 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x0003f47c BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f484 else S.pc = 0x3f480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f470] = 4

EsoDoom.AotBlocks[0x3f474] = function(S)
        -- 0x0003f474 LW
        S.R14 = S.mem[(S.R3 + (116))] or 0
        -- 0x0003f478 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x0003f47c BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f484 else S.pc = 0x3f480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f474] = 3

EsoDoom.AotBlocks[0x3f480] = function(S)
        -- 0x0003f480 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f484 LW
        S.R10 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f488 LW
        S.R14 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f48c SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x0003f490 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f494 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0003f498 LW
        S.R13 = S.mem[(S.R3 + (444))] or 0
        -- 0x0003f49c ADDI
        S.R14 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f4a0 BNE
        if S.R21 ~= S.R0 then S.pc = 0x3f508 else S.pc = 0x3f4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f480] = 9

EsoDoom.AotBlocks[0x3f484] = function(S)
        -- 0x0003f484 LW
        S.R10 = S.mem[(S.R3 + (160))] or 0
        -- 0x0003f488 LW
        S.R14 = S.mem[(S.R3 + (448))] or 0
        -- 0x0003f48c SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x0003f490 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0003f494 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0003f498 LW
        S.R13 = S.mem[(S.R3 + (444))] or 0
        -- 0x0003f49c ADDI
        S.R14 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0003f4a0 BNE
        if S.R21 ~= S.R0 then S.pc = 0x3f508 else S.pc = 0x3f4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f484] = 8

EsoDoom.AotBlocks[0x3f4a4] = function(S)
        -- 0x0003f4a4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f4b0 else S.pc = 0x3f4a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4a4] = 1

EsoDoom.AotBlocks[0x3f4a8] = function(S)
        -- 0x0003f4a8 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003f4ac SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0003f4b0 LW
        S.R15 = S.mem[(S.R3 + (164))] or 0
        -- 0x0003f4b4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003f4b8 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0003f4bc LW
        S.R15 = S.mem[(S.R15 + (60))] or 0
        -- 0x0003f4c0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f4e0 else S.pc = 0x3f4c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4a8] = 7

EsoDoom.AotBlocks[0x3f4b0] = function(S)
        -- 0x0003f4b0 LW
        S.R15 = S.mem[(S.R3 + (164))] or 0
        -- 0x0003f4b4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0003f4b8 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0003f4bc LW
        S.R15 = S.mem[(S.R15 + (60))] or 0
        -- 0x0003f4c0 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f4e0 else S.pc = 0x3f4c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4b0] = 5

EsoDoom.AotBlocks[0x3f4c4] = function(S)
        -- 0x0003f4c4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f4c8 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003f4cc SW
        S.mem[(S.R2 + (72))] = S.R15
        -- 0x0003f4d0 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0003f4d4 SW
        S.mem[(S.R2 + (60))] = S.R13
        -- 0x0003f4d8 JAL
        S.R1 = 0x3f4dc
        S.pc = 0x3ee48
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4c4] = 6

EsoDoom.AotBlocks[0x3f4c8] = function(S)
        -- 0x0003f4c8 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0003f4cc SW
        S.mem[(S.R2 + (72))] = S.R15
        -- 0x0003f4d0 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0003f4d4 SW
        S.mem[(S.R2 + (60))] = S.R13
        -- 0x0003f4d8 JAL
        S.R1 = 0x3f4dc
        S.pc = 0x3ee48
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4c8] = 5

EsoDoom.AotBlocks[0x3f4dc] = function(S)
        -- 0x0003f4dc JAL
        S.pc = 0x3f3ec
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4dc] = 1

EsoDoom.AotBlocks[0x3f4e0] = function(S)
        -- 0x0003f4e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0003f4e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f4c4 else S.pc = 0x3f4e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4e0] = 2

EsoDoom.AotBlocks[0x3f4e8] = function(S)
        -- 0x0003f4e8 LW
        S.R15 = S.mem[(S.R3 + (220))] or 0
        -- 0x0003f4ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x3f4c8 else S.pc = 0x3f4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4e8] = 2

EsoDoom.AotBlocks[0x3f4f0] = function(S)
        -- 0x0003f4f0 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x0003f4f4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f4f8 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0003f4fc BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f520 else S.pc = 0x3f500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f4f0] = 4

EsoDoom.AotBlocks[0x3f500] = function(S)
        -- 0x0003f500 LW
        S.R15 = S.mem[(S.R3 + (-64))] or 0
        -- 0x0003f504 JAL
        S.pc = 0x3f4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f500] = 2

EsoDoom.AotBlocks[0x3f508] = function(S)
        -- 0x0003f508 LW
        S.R14 = S.mem[(S.R3 + (-52))] or 0
        -- 0x0003f50c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x0003f510 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x0003f514 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003f518 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003f51c JAL
        S.pc = 0x3f4a4
        return
end
EsoDoom.AotBlockInsnCounts[0x3f508] = 6

EsoDoom.AotBlocks[0x3f520] = function(S)
        -- 0x0003f520 LW
        S.R15 = S.mem[(S.R3 + (440))] or 0
        -- 0x0003f524 LW
        S.R15 = S.mem[(S.R15 + (188))] or 0
        -- 0x0003f528 JAL
        S.pc = 0x3f4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f520] = 3

EsoDoom.AotBlocks[0x3f52c] = function(S)
        -- 0x0003f52c LW
        S.R14 = S.mem[(S.R3 + (420))] or 0
        -- 0x0003f530 LUI
        S.R10 = 0x4c7000
        -- 0x0003f534 ADDI
        S.R10 = BitAnd((S.R10 + (1408)), 0xFFFFFFFF)
        -- 0x0003f538 BEQ
        if S.R14 == S.R10 then S.pc = 0x3f608 else S.pc = 0x3f53c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f52c] = 4

EsoDoom.AotBlocks[0x3f53c] = function(S)
        -- 0x0003f53c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0003f540 SUB
        S.R12 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0003f544 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f548 BGEU
        if S.R10 >= S.R14 then S.pc = 0x3f560 else S.pc = 0x3f54c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f53c] = 4

EsoDoom.AotBlocks[0x3f54c] = function(S)
        -- 0x0003f54c ADDI
        S.R15 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x0003f550 ADDI
        S.R13 = BitAnd((S.R15 + (-120)), 0xFFFFFFFF)
        -- 0x0003f554 SW
        S.mem[(S.R15 + (-56))] = S.R15
        -- 0x0003f558 SW
        S.mem[(S.R15 + (-60))] = S.R13
        -- 0x0003f55c BLTU
        if S.R15 < S.R14 then S.pc = 0x3f54c else S.pc = 0x3f560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f54c] = 5

EsoDoom.AotBlocks[0x3f560] = function(S)
        -- 0x0003f560 ADDI
        S.R11 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0003f564 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0003f568 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0003f56c LUI
        S.R10 = 0x4c7000
        -- 0x0003f570 SW
        S.mem[(S.R14 + (-56))] = S.R11
        -- 0x0003f574 ADDI
        S.R10 = BitAnd((S.R10 + (1288)), 0xFFFFFFFF)
        -- 0x0003f578 ADDI
        S.R14 = BitAnd((S.R14 + (-60)), 0xFFFFFFFF)
        -- 0x0003f57c SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0003f580 SW
        S.mem[(S.R10 + (0))] = S.R10
        -- 0x0003f584 SW
        S.mem[(S.R10 + (4))] = S.R10
        -- 0x0003f588 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f5f8 else S.pc = 0x3f58c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f560] = 11

EsoDoom.AotBlocks[0x3f58c] = function(S)
        -- 0x0003f58c LUI
        S.R15 = 0xeeeef000
        -- 0x0003f590 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x0003f594 ADDI
        S.R15 = BitAnd((S.R15 + (-273)), 0xFFFFFFFF)
        -- 0x0003f598 MUL
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003f59c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003f5a0 LUI
        S.R6 = 0x80000000
        -- 0x0003f5a4 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f5a8 BEQ
        if S.R12 == S.R11 then S.pc = 0x3f600 else S.pc = 0x3f5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f58c] = 8

EsoDoom.AotBlocks[0x3f5a4] = function(S)
        -- 0x0003f5a4 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f5a8 BEQ
        if S.R12 == S.R11 then S.pc = 0x3f600 else S.pc = 0x3f5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5a4] = 2

EsoDoom.AotBlocks[0x3f5ac] = function(S)
        -- 0x0003f5ac ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003f5b0 ADDI
        S.R13 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0003f5b4 LW
        S.R14 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003f5b8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f5c4 else S.pc = 0x3f5bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5ac] = 4

EsoDoom.AotBlocks[0x3f5b4] = function(S)
        -- 0x0003f5b4 LW
        S.R14 = S.mem[(S.R15 + (36))] or 0
        -- 0x0003f5b8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f5c4 else S.pc = 0x3f5bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5b4] = 2

EsoDoom.AotBlocks[0x3f5bc] = function(S)
        -- 0x0003f5bc ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003f5c0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f5c4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f5c8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3f5b4 else S.pc = 0x3f5cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5bc] = 4

EsoDoom.AotBlocks[0x3f5c4] = function(S)
        -- 0x0003f5c4 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003f5c8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x3f5b4 else S.pc = 0x3f5cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5c4] = 2

EsoDoom.AotBlocks[0x3f5cc] = function(S)
        -- 0x0003f5cc LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0003f5d0 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f5d4 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0003f5d8 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x0003f5dc LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003f5e0 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0003f5e4 SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0003f5e8 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0003f5ec SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0003f5f0 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0003f5f4 BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f5a4 else S.pc = 0x3f5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5cc] = 11

EsoDoom.AotBlocks[0x3f5d0] = function(S)
        -- 0x0003f5d0 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003f5d4 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0003f5d8 SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x0003f5dc LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003f5e0 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0003f5e4 SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0003f5e8 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0003f5ec SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0003f5f0 SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0003f5f4 BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f5a4 else S.pc = 0x3f5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5d0] = 10

EsoDoom.AotBlocks[0x3f5f8] = function(S)
        -- 0x0003f5f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0003f5fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f5f8] = 2

EsoDoom.AotBlocks[0x3f600] = function(S)
        -- 0x0003f600 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003f604 JAL
        S.pc = 0x3f5d0
        return
end
EsoDoom.AotBlockInsnCounts[0x3f600] = 2

EsoDoom.AotBlocks[0x3f608] = function(S)
        -- 0x0003f608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f608] = 1

EsoDoom.AotBlocks[0x3f60c] = function(S)
        -- 0x0003f60c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0003f610 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0003f614 LW
        S.R11 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003f618 LW
        S.R8 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003f61c LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x0003f620 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003f624 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0003f628 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0003f62c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0003f630 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0003f634 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f638 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f63c BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f984 else S.pc = 0x3f640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f60c] = 13

EsoDoom.AotBlocks[0x3f640] = function(S)
        -- 0x0003f640 LUI
        S.R18 = 0x4c7000
        -- 0x0003f644 SUB
        S.R17 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0003f648 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003f64c LUI
        S.R19 = 0x4c7000
        -- 0x0003f650 ADDI
        S.R18 = BitAnd((S.R18 + (648)), 0xFFFFFFFF)
        -- 0x0003f654 BGEU
        if S.R15 >= S.R17 then S.pc = 0x3f94c else S.pc = 0x3f658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f640] = 6

EsoDoom.AotBlocks[0x3f658] = function(S)
        -- 0x0003f658 SLLI
        S.R14 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003f65c ADDI
        S.R19 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0003f660 ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f664 ADD
        S.R15 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f668 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x0003f66c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0003f670 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3f954 else S.pc = 0x3f674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f658] = 7

EsoDoom.AotBlocks[0x3f674] = function(S)
        -- 0x0003f674 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0003f678 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x0003f67c SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0003f680 LUI
        S.R10 = 0xffff0000
        -- 0x0003f684 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0003f688 ADDI
        S.R10 = BitAnd((S.R10 + (-2)), 0xFFFFFFFF)
        -- 0x0003f68c SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003f690 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x0003f694 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003f698 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003f69c BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f68c else S.pc = 0x3f6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f674] = 11

EsoDoom.AotBlocks[0x3f68c] = function(S)
        -- 0x0003f68c SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0003f690 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x0003f694 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003f698 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0003f69c BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f68c else S.pc = 0x3f6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f68c] = 5

EsoDoom.AotBlocks[0x3f6a0] = function(S)
        -- 0x0003f6a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0x1)
        -- 0x0003f6a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f6c8 else S.pc = 0x3f6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6a0] = 2

EsoDoom.AotBlocks[0x3f6a8] = function(S)
        -- 0x0003f6a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0xfffffffe)
        -- 0x0003f6ac ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003f6b0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f6b4 ADD
        S.R10 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f6b8 ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f6bc ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f6c0 SH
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
        -- 0x0003f6c4 SH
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
        -- 0x0003f6c8 LUI
        S.R20 = 0x49a000
        -- 0x0003f6cc ADDI
        S.R20 = BitAnd((S.R20 + (1796)), 0xFFFFFFFF)
        -- 0x0003f6d0 BLTU
        if S.R8 < S.R20 then S.pc = 0x3f750 else S.pc = 0x3f6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6a8] = 11

EsoDoom.AotBlocks[0x3f6c8] = function(S)
        -- 0x0003f6c8 LUI
        S.R20 = 0x49a000
        -- 0x0003f6cc ADDI
        S.R20 = BitAnd((S.R20 + (1796)), 0xFFFFFFFF)
        -- 0x0003f6d0 BLTU
        if S.R8 < S.R20 then S.pc = 0x3f750 else S.pc = 0x3f6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6c8] = 3

EsoDoom.AotBlocks[0x3f6d4] = function(S)
        -- 0x0003f6d4 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003f6d8 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f740 else S.pc = 0x3f6dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6d4] = 2

EsoDoom.AotBlocks[0x3f6dc] = function(S)
        -- 0x0003f6dc LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003f6e0 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f740 else S.pc = 0x3f6e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6dc] = 2

EsoDoom.AotBlocks[0x3f6e4] = function(S)
        -- 0x0003f6e4 LW
        S.R16 = S.mem[(S.R8 + (24))] or 0
        -- 0x0003f6e8 BNE
        if S.R16 ~= S.R0 then S.pc = 0x3f6f4 else S.pc = 0x3f6ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6e4] = 2

EsoDoom.AotBlocks[0x3f6ec] = function(S)
        -- 0x0003f6ec LW
        S.R13 = S.mem[(S.R8 + (44))] or 0
        -- 0x0003f6f0 BEQ
        if S.R13 == S.R0 then S.pc = 0x3f740 else S.pc = 0x3f6f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6ec] = 2

EsoDoom.AotBlocks[0x3f6f4] = function(S)
        -- 0x0003f6f4 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f6fc else S.pc = 0x3f6f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6f4] = 1

EsoDoom.AotBlocks[0x3f6f8] = function(S)
        -- 0x0003f6f8 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003f6fc BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f704 else S.pc = 0x3f700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6f8] = 2

EsoDoom.AotBlocks[0x3f6fc] = function(S)
        -- 0x0003f6fc BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f704 else S.pc = 0x3f700 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f6fc] = 1

EsoDoom.AotBlocks[0x3f700] = function(S)
        -- 0x0003f700 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0003f704 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f708 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f70c BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f71c else S.pc = 0x3f710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f700] = 4

EsoDoom.AotBlocks[0x3f704] = function(S)
        -- 0x0003f704 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0003f708 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0003f70c BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f71c else S.pc = 0x3f710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f704] = 3

EsoDoom.AotBlocks[0x3f710] = function(S)
        -- 0x0003f710 ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003f714 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003f718 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0003f71c LW
        S.R17 = S.mem[(S.R9 + (36))] or 0
        -- 0x0003f720 BLT
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f7e4 else S.pc = 0x3f724 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f710] = 5

EsoDoom.AotBlocks[0x3f71c] = function(S)
        -- 0x0003f71c LW
        S.R17 = S.mem[(S.R9 + (36))] or 0
        -- 0x0003f720 BLT
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f7e4 else S.pc = 0x3f724 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f71c] = 2

EsoDoom.AotBlocks[0x3f724] = function(S)
        -- 0x0003f724 BLT
        do local a = S.R10; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f7c0 else S.pc = 0x3f728 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f724] = 1

EsoDoom.AotBlocks[0x3f728] = function(S)
        -- 0x0003f728 LW
        S.R10 = S.mem[(S.R9 + (24))] or 0
        -- 0x0003f72c LW
        S.R13 = S.mem[(S.R8 + (28))] or 0
        -- 0x0003f730 LW
        S.R6 = S.mem[(S.R9 + (28))] or 0
        -- 0x0003f734 LW
        S.R17 = S.mem[(S.R8 + (32))] or 0
        -- 0x0003f738 BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f810 else S.pc = 0x3f73c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f728] = 5

EsoDoom.AotBlocks[0x3f73c] = function(S)
        -- 0x0003f73c BLT
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f8e8 else S.pc = 0x3f740 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f73c] = 1

EsoDoom.AotBlocks[0x3f740] = function(S)
        -- 0x0003f740 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f744 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f6d4 else S.pc = 0x3f748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f740] = 2

EsoDoom.AotBlocks[0x3f748] = function(S)
        -- 0x0003f748 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f794 else S.pc = 0x3f74c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f748] = 1

EsoDoom.AotBlocks[0x3f74c] = function(S)
        -- 0x0003f74c SLLI
        S.R14 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003f750 LW
        S.R6 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003f754 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f758 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003f75c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f760 ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f764 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f768 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003f76c ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f770 LH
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
        -- 0x0003f774 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f77c else S.pc = 0x3f778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f74c] = 11

EsoDoom.AotBlocks[0x3f750] = function(S)
        -- 0x0003f750 LW
        S.R6 = S.mem[(S.R3 + (108))] or 0
        -- 0x0003f754 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f758 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003f75c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f760 ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f764 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f768 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003f76c ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f770 LH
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
        -- 0x0003f774 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f77c else S.pc = 0x3f778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f750] = 10

EsoDoom.AotBlocks[0x3f754] = function(S)
        -- 0x0003f754 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f758 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0003f75c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f760 ADDI
        S.R13 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f764 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f768 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003f76c ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f770 LH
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
        -- 0x0003f774 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f77c else S.pc = 0x3f778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f754] = 9

EsoDoom.AotBlocks[0x3f770] = function(S)
        -- 0x0003f770 LH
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
        -- 0x0003f774 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f77c else S.pc = 0x3f778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f770] = 2

EsoDoom.AotBlocks[0x3f778] = function(S)
        -- 0x0003f778 SH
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
        -- 0x0003f77c LH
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
        -- 0x0003f780 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f784 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f78c else S.pc = 0x3f788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f778] = 4

EsoDoom.AotBlocks[0x3f77c] = function(S)
        -- 0x0003f77c LH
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
        -- 0x0003f780 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f784 BNE
        if S.R10 ~= S.R13 then S.pc = 0x3f78c else S.pc = 0x3f788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f77c] = 3

EsoDoom.AotBlocks[0x3f788] = function(S)
        -- 0x0003f788 SH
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
        -- 0x0003f78c ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f790 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f770 else S.pc = 0x3f794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f788] = 3

EsoDoom.AotBlocks[0x3f78c] = function(S)
        -- 0x0003f78c ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f790 BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f770 else S.pc = 0x3f794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f78c] = 2

EsoDoom.AotBlocks[0x3f794] = function(S)
        -- 0x0003f794 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003f798 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003f79c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003f7a0 SW
        S.mem[(S.R3 + (416))] = S.R18
        -- 0x0003f7a4 SW
        S.mem[(S.R3 + (412))] = S.R19
        -- 0x0003f7a8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003f7ac LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003f7b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0003f7b4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003f7b8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003f7bc JAL
        S.pc = 0x3ee48
        return
end
EsoDoom.AotBlockInsnCounts[0x3f794] = 11

EsoDoom.AotBlocks[0x3f7c0] = function(S)
        -- 0x0003f7c0 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003f7c4 LW
        S.R11 = S.mem[(S.R9 + (20))] or 0
        -- 0x0003f7c8 LW
        S.R10 = S.mem[(S.R9 + (16))] or 0
        -- 0x0003f7cc SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0003f7d0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0003f7d4 JAL
        S.R1 = 0x3f7d8
        S.pc = 0x3bf08
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7c0] = 6

EsoDoom.AotBlocks[0x3f7d8] = function(S)
        -- 0x0003f7d8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003f7dc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003f7e0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x3f93c else S.pc = 0x3f7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7d8] = 3

EsoDoom.AotBlocks[0x3f7e4] = function(S)
        -- 0x0003f7e4 LW
        S.R13 = S.mem[(S.R8 + (44))] or 0
        -- 0x0003f7e8 BEQ
        if S.R13 == S.R0 then S.pc = 0x3f7fc else S.pc = 0x3f7ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7e4] = 2

EsoDoom.AotBlocks[0x3f7ec] = function(S)
        -- 0x0003f7ec ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003f7f0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003f7f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f7f8 JAL
        S.R1 = 0x3f7fc
        S.pc = 0x3d6e8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7ec] = 4

EsoDoom.AotBlocks[0x3f7fc] = function(S)
        -- 0x0003f7fc ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f800 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f804 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003f808 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f6d4 else S.pc = 0x3f80c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f7fc] = 4

EsoDoom.AotBlocks[0x3f80c] = function(S)
        -- 0x0003f80c JAL
        S.pc = 0x3f748
        return
end
EsoDoom.AotBlockInsnCounts[0x3f80c] = 1

EsoDoom.AotBlocks[0x3f810] = function(S)
        -- 0x0003f810 BGE
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3f894 else S.pc = 0x3f814 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f810] = 1

EsoDoom.AotBlocks[0x3f814] = function(S)
        -- 0x0003f814 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003f818 BEQ
        if S.R16 == S.R13 then S.pc = 0x3f8a0 else S.pc = 0x3f81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f814] = 2

EsoDoom.AotBlocks[0x3f81c] = function(S)
        -- 0x0003f81c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003f820 BEQ
        if S.R16 == S.R13 then S.pc = 0x3f8f4 else S.pc = 0x3f824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f81c] = 2

EsoDoom.AotBlocks[0x3f824] = function(S)
        -- 0x0003f824 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003f828 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3f740 else S.pc = 0x3f82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f824] = 2

EsoDoom.AotBlocks[0x3f82c] = function(S)
        -- 0x0003f82c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f740 else S.pc = 0x3f830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f82c] = 1

EsoDoom.AotBlocks[0x3f830] = function(S)
        -- 0x0003f830 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f834 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003f838 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f83c ADD
        S.R10 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f840 ADD
        S.R13 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f844 ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f848 LH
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
        -- 0x0003f84c BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f860 else S.pc = 0x3f850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f830] = 8

EsoDoom.AotBlocks[0x3f848] = function(S)
        -- 0x0003f848 LH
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
        -- 0x0003f84c BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f860 else S.pc = 0x3f850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f848] = 2

EsoDoom.AotBlocks[0x3f850] = function(S)
        -- 0x0003f850 LW
        S.R17 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f854 ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0003f858 LH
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
        -- 0x0003f85c SH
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
        -- 0x0003f860 LH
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
        -- 0x0003f864 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0003f868 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f87c else S.pc = 0x3f86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f850] = 7

EsoDoom.AotBlocks[0x3f860] = function(S)
        -- 0x0003f860 LH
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
        -- 0x0003f864 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x0003f868 BNE
        if S.R17 ~= S.R16 then S.pc = 0x3f87c else S.pc = 0x3f86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f860] = 3

EsoDoom.AotBlocks[0x3f86c] = function(S)
        -- 0x0003f86c LW
        S.R17 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003f870 ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0003f874 LH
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
        -- 0x0003f878 SH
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
        -- 0x0003f87c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f880 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f884 BNE
        if S.R15 ~= S.R14 then S.pc = 0x3f848 else S.pc = 0x3f888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f86c] = 7

EsoDoom.AotBlocks[0x3f87c] = function(S)
        -- 0x0003f87c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f880 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f884 BNE
        if S.R15 ~= S.R14 then S.pc = 0x3f848 else S.pc = 0x3f888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f87c] = 3

EsoDoom.AotBlocks[0x3f888] = function(S)
        -- 0x0003f888 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f88c BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f6d4 else S.pc = 0x3f890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f888] = 2

EsoDoom.AotBlocks[0x3f890] = function(S)
        -- 0x0003f890 JAL
        S.pc = 0x3f748
        return
end
EsoDoom.AotBlockInsnCounts[0x3f890] = 1

EsoDoom.AotBlocks[0x3f894] = function(S)
        -- 0x0003f894 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xfffffffd)
        -- 0x0003f898 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003f89c BNE
        if S.R16 ~= S.R13 then S.pc = 0x3f740 else S.pc = 0x3f8a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f894] = 3

EsoDoom.AotBlocks[0x3f8a0] = function(S)
        -- 0x0003f8a0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f740 else S.pc = 0x3f8a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8a0] = 1

EsoDoom.AotBlocks[0x3f8a4] = function(S)
        -- 0x0003f8a4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003f8a8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f8ac SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f8b0 ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f8b4 ADD
        S.R14 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003f8b8 LH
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
        -- 0x0003f8bc BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f8d0 else S.pc = 0x3f8c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8a4] = 7

EsoDoom.AotBlocks[0x3f8b8] = function(S)
        -- 0x0003f8b8 LH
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
        -- 0x0003f8bc BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f8d0 else S.pc = 0x3f8c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8b8] = 2

EsoDoom.AotBlocks[0x3f8c0] = function(S)
        -- 0x0003f8c0 LW
        S.R13 = S.mem[(S.R8 + (40))] or 0
        -- 0x0003f8c4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003f8c8 LH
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
        -- 0x0003f8cc SH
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
        -- 0x0003f8d0 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f8d4 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f8d8 BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f8b8 else S.pc = 0x3f8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8c0] = 7

EsoDoom.AotBlocks[0x3f8d0] = function(S)
        -- 0x0003f8d0 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f8d4 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f8d8 BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f8b8 else S.pc = 0x3f8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8d0] = 3

EsoDoom.AotBlocks[0x3f8dc] = function(S)
        -- 0x0003f8dc ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f8e0 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f6d4 else S.pc = 0x3f8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8dc] = 2

EsoDoom.AotBlocks[0x3f8e4] = function(S)
        -- 0x0003f8e4 JAL
        S.pc = 0x3f748
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8e4] = 1

EsoDoom.AotBlocks[0x3f8e8] = function(S)
        -- 0x0003f8e8 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xfffffffe)
        -- 0x0003f8ec ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003f8f0 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3f740 else S.pc = 0x3f8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8e8] = 3

EsoDoom.AotBlocks[0x3f8f4] = function(S)
        -- 0x0003f8f4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3f740 else S.pc = 0x3f8f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8f4] = 1

EsoDoom.AotBlocks[0x3f8f8] = function(S)
        -- 0x0003f8f8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0003f8fc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003f900 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0003f904 ADDI
        S.R16 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f908 ADD
        S.R14 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0003f90c LH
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
        -- 0x0003f910 BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f924 else S.pc = 0x3f914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f8f8] = 7

EsoDoom.AotBlocks[0x3f90c] = function(S)
        -- 0x0003f90c LH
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
        -- 0x0003f910 BNE
        if S.R13 ~= S.R16 then S.pc = 0x3f924 else S.pc = 0x3f914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f90c] = 2

EsoDoom.AotBlocks[0x3f914] = function(S)
        -- 0x0003f914 LW
        S.R13 = S.mem[(S.R8 + (36))] or 0
        -- 0x0003f918 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0003f91c LH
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
        -- 0x0003f920 SH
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
        -- 0x0003f924 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f928 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f92c BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f90c else S.pc = 0x3f930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f914] = 7

EsoDoom.AotBlocks[0x3f924] = function(S)
        -- 0x0003f924 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f928 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0003f92c BNE
        if S.R15 ~= S.R10 then S.pc = 0x3f90c else S.pc = 0x3f930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f924] = 3

EsoDoom.AotBlocks[0x3f930] = function(S)
        -- 0x0003f930 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f934 BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f6d4 else S.pc = 0x3f938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f930] = 2

EsoDoom.AotBlocks[0x3f938] = function(S)
        -- 0x0003f938 JAL
        S.pc = 0x3f748
        return
end
EsoDoom.AotBlockInsnCounts[0x3f938] = 1

EsoDoom.AotBlocks[0x3f93c] = function(S)
        -- 0x0003f93c LW
        S.R16 = S.mem[(S.R8 + (24))] or 0
        -- 0x0003f940 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x0003f944 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x0003f948 JAL
        S.pc = 0x3f728
        return
end
EsoDoom.AotBlockInsnCounts[0x3f93c] = 4

EsoDoom.AotBlocks[0x3f94c] = function(S)
        -- 0x0003f94c ADDI
        S.R19 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0003f950 SLLI
        S.R14 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003f954 ADDI
        S.R15 = BitAnd((S.R19 + (2)), 0xFFFFFFFF)
        -- 0x0003f958 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f95c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f960 ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f964 ADD
        S.R15 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f968 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f96c SH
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
        -- 0x0003f970 SH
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
        -- 0x0003f974 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f978 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f97c BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f96c else S.pc = 0x3f980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f94c] = 13

EsoDoom.AotBlocks[0x3f954] = function(S)
        -- 0x0003f954 ADDI
        S.R15 = BitAnd((S.R19 + (2)), 0xFFFFFFFF)
        -- 0x0003f958 SLLI
        S.R16 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0003f95c ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003f960 ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0003f964 ADD
        S.R15 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0003f968 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0003f96c SH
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
        -- 0x0003f970 SH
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
        -- 0x0003f974 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f978 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f97c BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f96c else S.pc = 0x3f980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f954] = 11

EsoDoom.AotBlocks[0x3f96c] = function(S)
        -- 0x0003f96c SH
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
        -- 0x0003f970 SH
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
        -- 0x0003f974 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0003f978 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0003f97c BNE
        if S.R15 ~= S.R16 then S.pc = 0x3f96c else S.pc = 0x3f980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f96c] = 5

EsoDoom.AotBlocks[0x3f980] = function(S)
        -- 0x0003f980 JAL
        S.pc = 0x3f6c8
        return
end
EsoDoom.AotBlockInsnCounts[0x3f980] = 1

EsoDoom.AotBlocks[0x3f984] = function(S)
        -- 0x0003f984 LUI
        S.R20 = 0x49a000
        -- 0x0003f988 LUI
        S.R18 = 0x4c7000
        -- 0x0003f98c LUI
        S.R19 = 0x4c7000
        -- 0x0003f990 ADDI
        S.R20 = BitAnd((S.R20 + (1796)), 0xFFFFFFFF)
        -- 0x0003f994 ADDI
        S.R18 = BitAnd((S.R18 + (648)), 0xFFFFFFFF)
        -- 0x0003f998 ADDI
        S.R19 = BitAnd((S.R19 + (8)), 0xFFFFFFFF)
        -- 0x0003f99c BGEU
        if S.R8 >= S.R20 then S.pc = 0x3f6d4 else S.pc = 0x3f9a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f984] = 7

EsoDoom.AotBlocks[0x3f9a0] = function(S)
        -- 0x0003f9a0 JAL
        S.pc = 0x3f794
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9a0] = 1

EsoDoom.AotBlocks[0x3f9a4] = function(S)
        -- 0x0003f9a4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0003f9a8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0003f9ac SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0003f9b0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0003f9b4 JAL
        S.R1 = 0x3f9b8
        S.pc = 0x3f52c
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9a4] = 5

EsoDoom.AotBlocks[0x3f9b8] = function(S)
        -- 0x0003f9b8 LW
        S.R14 = S.mem[(S.R3 + (420))] or 0
        -- 0x0003f9bc LUI
        S.R15 = 0x4c7000
        -- 0x0003f9c0 ADDI
        S.R15 = BitAnd((S.R15 + (1408)), 0xFFFFFFFF)
        -- 0x0003f9c4 BGEU
        if S.R15 >= S.R14 then S.pc = 0x3f9e8 else S.pc = 0x3f9c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9b8] = 4

EsoDoom.AotBlocks[0x3f9c8] = function(S)
        -- 0x0003f9c8 LUI
        S.R9 = 0x4c7000
        -- 0x0003f9cc ADDI
        S.R9 = BitAnd((S.R9 + (1288)), 0xFFFFFFFF)
        -- 0x0003f9d0 LW
        S.R8 = S.mem[(S.R9 + (4))] or 0
        -- 0x0003f9d4 BEQ
        if S.R8 == S.R9 then S.pc = 0x3f9e8 else S.pc = 0x3f9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9c8] = 4

EsoDoom.AotBlocks[0x3f9d8] = function(S)
        -- 0x0003f9d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003f9dc JAL
        S.R1 = 0x3f9e0
        S.pc = 0x3f60c
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9d8] = 2

EsoDoom.AotBlocks[0x3f9e0] = function(S)
        -- 0x0003f9e0 LW
        S.R8 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003f9e4 BNE
        if S.R8 ~= S.R9 then S.pc = 0x3f9d8 else S.pc = 0x3f9e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9e0] = 2

EsoDoom.AotBlocks[0x3f9e8] = function(S)
        -- 0x0003f9e8 LW
        S.R8 = S.mem[(S.R3 + (-100))] or 0
        -- 0x0003f9ec LUI
        S.R9 = 0x49a000
        -- 0x0003f9f0 ADDI
        S.R9 = BitAnd((S.R9 + (1796)), 0xFFFFFFFF)
        -- 0x0003f9f4 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f9f8 BLTU
        if S.R8 < S.R9 then S.pc = 0x3fa1c else S.pc = 0x3f9fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9e8] = 5

EsoDoom.AotBlocks[0x3f9f4] = function(S)
        -- 0x0003f9f4 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003f9f8 BLTU
        if S.R8 < S.R9 then S.pc = 0x3fa1c else S.pc = 0x3f9fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9f4] = 2

EsoDoom.AotBlocks[0x3f9fc] = function(S)
        -- 0x0003f9fc LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x0003fa00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003fa04 BEQ
        if S.R15 == S.R0 then S.pc = 0x3f9f4 else S.pc = 0x3fa08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3f9fc] = 3

EsoDoom.AotBlocks[0x3fa08] = function(S)
        -- 0x0003fa08 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0003fa0c LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0003fa10 ADDI
        S.R8 = BitAnd((S.R8 + (-48)), 0xFFFFFFFF)
        -- 0x0003fa14 JAL
        S.R1 = 0x3fa18
        S.pc = 0x3d6e8
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa08] = 4

EsoDoom.AotBlocks[0x3fa18] = function(S)
        -- 0x0003fa18 BGEU
        if S.R8 >= S.R9 then S.pc = 0x3f9fc else S.pc = 0x3fa1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa18] = 1

EsoDoom.AotBlocks[0x3fa1c] = function(S)
        -- 0x0003fa1c LW
        S.R15 = S.mem[(S.R3 + (224))] or 0
        -- 0x0003fa20 BEQ
        if S.R15 == S.R0 then S.pc = 0x3fa38 else S.pc = 0x3fa24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa1c] = 2

EsoDoom.AotBlocks[0x3fa24] = function(S)
        -- 0x0003fa24 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003fa28 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003fa2c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003fa30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003fa34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa24] = 5

EsoDoom.AotBlocks[0x3fa38] = function(S)
        -- 0x0003fa38 LW
        S.R8 = S.mem[(S.R3 + (164))] or 0
        -- 0x0003fa3c LW
        S.R14 = S.mem[(S.R3 + (152))] or 0
        -- 0x0003fa40 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003fa44 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x0003fa48 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003fa4c LH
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
        -- 0x0003fa50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0003fa54 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003fa58 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3fac8 else S.pc = 0x3fa5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa38] = 9

EsoDoom.AotBlocks[0x3fa5c] = function(S)
        -- 0x0003fa5c ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0003fa60 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3fad4 else S.pc = 0x3fa64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa5c] = 2

EsoDoom.AotBlocks[0x3fa64] = function(S)
        -- 0x0003fa64 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0003fa68 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003fa6c LUI
        S.R14 = 0x4a1000
        -- 0x0003fa70 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0003fa74 ADDI
        S.R14 = BitAnd((S.R14 + (1604)), 0xFFFFFFFF)
        -- 0x0003fa78 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0003fa7c LUI
        S.R13 = 0x4c9000
        -- 0x0003fa80 LUI
        S.R14 = 0x4ca000
        -- 0x0003fa84 LW
        S.R12 = S.mem[(S.R8 + (252))] or 0
        -- 0x0003fa88 ADDI
        S.R13 = BitAnd((S.R13 + (1708)), 0xFFFFFFFF)
        -- 0x0003fa8c ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x0003fa90 SW
        S.mem[(S.R3 + (416))] = S.R13
        -- 0x0003fa94 SW
        S.mem[(S.R3 + (412))] = S.R14
        -- 0x0003fa98 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003fa9c BEQ
        if S.R12 == S.R0 then S.pc = 0x3faa8 else S.pc = 0x3faa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa64] = 15

EsoDoom.AotBlocks[0x3fa7c] = function(S)
        -- 0x0003fa7c LUI
        S.R13 = 0x4c9000
        -- 0x0003fa80 LUI
        S.R14 = 0x4ca000
        -- 0x0003fa84 LW
        S.R12 = S.mem[(S.R8 + (252))] or 0
        -- 0x0003fa88 ADDI
        S.R13 = BitAnd((S.R13 + (1708)), 0xFFFFFFFF)
        -- 0x0003fa8c ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x0003fa90 SW
        S.mem[(S.R3 + (416))] = S.R13
        -- 0x0003fa94 SW
        S.mem[(S.R3 + (412))] = S.R14
        -- 0x0003fa98 SW
        S.mem[(S.R3 + (440))] = S.R15
        -- 0x0003fa9c BEQ
        if S.R12 == S.R0 then S.pc = 0x3faa8 else S.pc = 0x3faa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fa7c] = 9

EsoDoom.AotBlocks[0x3faa0] = function(S)
        -- 0x0003faa0 ADDI
        S.R10 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0003faa4 JAL
        S.R1 = 0x3faa8
        S.pc = 0x3f348
        return
end
EsoDoom.AotBlockInsnCounts[0x3faa0] = 2

EsoDoom.AotBlocks[0x3faa8] = function(S)
        -- 0x0003faa8 LW
        S.R15 = S.mem[(S.R8 + (268))] or 0
        -- 0x0003faac BEQ
        if S.R15 == S.R0 then S.pc = 0x3fa24 else S.pc = 0x3fab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3faa8] = 2

EsoDoom.AotBlocks[0x3fab0] = function(S)
        -- 0x0003fab0 ADDI
        S.R10 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0003fab4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003fab8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003fabc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003fac0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0003fac4 JAL
        S.pc = 0x3f348
        return
end
EsoDoom.AotBlockInsnCounts[0x3fab0] = 6

EsoDoom.AotBlocks[0x3fac8] = function(S)
        -- 0x0003fac8 LUI
        S.R15 = 0x4a1000
        -- 0x0003facc ADDI
        S.R15 = BitAnd((S.R15 + (1604)), 0xFFFFFFFF)
        -- 0x0003fad0 JAL
        S.pc = 0x3fa7c
        return
end
EsoDoom.AotBlockInsnCounts[0x3fac8] = 3

EsoDoom.AotBlocks[0x3fad4] = function(S)
        -- 0x0003fad4 LUI
        S.R15 = 0x4a2000
        -- 0x0003fad8 ADDI
        S.R15 = BitAnd((S.R15 + (388)), 0xFFFFFFFF)
        -- 0x0003fadc JAL
        S.pc = 0x3fa7c
        return
end
EsoDoom.AotBlockInsnCounts[0x3fad4] = 3

EsoDoom.AotBlocks[0x3fae0] = function(S)
        -- 0x0003fae0 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0003fae4 SW
        S.mem[(S.R2 + (108))] = S.R8
        -- 0x0003fae8 SW
        S.mem[(S.R2 + (104))] = S.R9
        -- 0x0003faec SW
        S.mem[(S.R2 + (100))] = S.R18
        -- 0x0003faf0 SW
        S.mem[(S.R2 + (96))] = S.R19
        -- 0x0003faf4 SW
        S.mem[(S.R2 + (92))] = S.R20
        -- 0x0003faf8 SW
        S.mem[(S.R2 + (88))] = S.R21
        -- 0x0003fafc SW
        S.mem[(S.R2 + (84))] = S.R22
        -- 0x0003fb00 SW
        S.mem[(S.R2 + (80))] = S.R23
        -- 0x0003fb04 SW
        S.mem[(S.R2 + (76))] = S.R24
        -- 0x0003fb08 SW
        S.mem[(S.R2 + (72))] = S.R25
        -- 0x0003fb0c SW
        S.mem[(S.R2 + (68))] = S.R26
        -- 0x0003fb10 SW
        S.mem[(S.R2 + (64))] = S.R27
        -- 0x0003fb14 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb18 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb1c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb20 SB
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
        -- 0x0003fb24 SB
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
        -- 0x0003fb28 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb2c LBU
        do local a = S.R11 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb30 SB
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
        -- 0x0003fb34 LBU
        do local a = S.R11 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb38 SB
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
        -- 0x0003fb3c SB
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
        -- 0x0003fb40 LBU
        do local a = S.R11 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb44 LBU
        do local a = S.R11 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb48 SB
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
        -- 0x0003fb4c LBU
        do local a = S.R11 + (8); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb50 SB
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
        -- 0x0003fb54 SB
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
        -- 0x0003fb58 LBU
        do local a = S.R11 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb5c SB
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
        -- 0x0003fb60 LBU
        do local a = S.R11 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb64 LBU
        do local a = S.R11 + (11); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb68 SB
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
        -- 0x0003fb6c SB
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
        -- 0x0003fb70 LBU
        do local a = S.R11 + (12); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb74 SB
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
        -- 0x0003fb78 LBU
        do local a = S.R11 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb7c LBU
        do local a = S.R11 + (14); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb80 SB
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
        -- 0x0003fb84 LBU
        do local a = S.R11 + (15); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb88 SB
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
        -- 0x0003fb8c LBU
        do local a = S.R11 + (16); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb90 SB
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
        -- 0x0003fb94 SB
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
        -- 0x0003fb98 LBU
        do local a = S.R11 + (17); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fb9c LBU
        do local a = S.R11 + (18); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fba0 SB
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
        -- 0x0003fba4 LBU
        do local a = S.R11 + (19); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fba8 SB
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
        -- 0x0003fbac SB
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
        -- 0x0003fbb0 LBU
        do local a = S.R11 + (20); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbb4 LBU
        do local a = S.R11 + (21); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbb8 SB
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
        -- 0x0003fbbc LBU
        do local a = S.R11 + (22); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbc0 SB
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
        -- 0x0003fbc4 SB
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
        -- 0x0003fbc8 LBU
        do local a = S.R11 + (23); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbcc LBU
        do local a = S.R11 + (24); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbd0 SB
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
        -- 0x0003fbd4 LW
        S.R26 = S.mem[(S.R10 + (8))] or 0
        -- 0x0003fbd8 LW
        S.R24 = S.mem[(S.R10 + (0))] or 0
        -- 0x0003fbdc LBU
        do local a = S.R11 + (25); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbe0 SB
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
        -- 0x0003fbe4 SB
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
        -- 0x0003fbe8 LBU
        do local a = S.R11 + (27); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbec LBU
        do local a = S.R11 + (26); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbf0 LBU
        do local a = S.R11 + (30); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbf4 SB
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
        -- 0x0003fbf8 LBU
        do local a = S.R11 + (29); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fbfc SB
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
        -- 0x0003fc00 LBU
        do local a = S.R11 + (31); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc04 SB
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
        -- 0x0003fc08 SB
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
        -- 0x0003fc0c LBU
        do local a = S.R11 + (32); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc10 LBU
        do local a = S.R11 + (33); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc14 SB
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
        -- 0x0003fc18 LBU
        do local a = S.R11 + (34); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc1c SB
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
        -- 0x0003fc20 SB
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
        -- 0x0003fc24 LBU
        do local a = S.R11 + (35); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc28 LBU
        do local a = S.R11 + (36); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc2c SB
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
        -- 0x0003fc30 LBU
        do local a = S.R11 + (37); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc34 SB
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
        -- 0x0003fc38 SB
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
        -- 0x0003fc3c LBU
        do local a = S.R11 + (28); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc40 LBU
        do local a = S.R11 + (38); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc44 SB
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
        -- 0x0003fc48 LBU
        do local a = S.R11 + (39); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc4c SB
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
        -- 0x0003fc50 LBU
        do local a = S.R11 + (40); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc54 SB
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
        -- 0x0003fc58 SB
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
        -- 0x0003fc5c SB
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
        -- 0x0003fc60 LBU
        do local a = S.R11 + (41); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc64 SB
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
        -- 0x0003fc68 LBU
        do local a = S.R11 + (43); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc6c LBU
        do local a = S.R11 + (42); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc70 SB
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
        -- 0x0003fc74 SB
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
        -- 0x0003fc78 LBU
        do local a = S.R11 + (44); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc7c LBU
        do local a = S.R11 + (45); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc80 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003fc84 SB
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
        -- 0x0003fc88 SB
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
        -- 0x0003fc8c LBU
        do local a = S.R11 + (46); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fc90 SLLI
        S.R14 = BitAnd((S.R24 * 32), 0xFFFFFFFF)
        -- 0x0003fc94 SB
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
        -- 0x0003fc98 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R24, 27), 0xFFFFFFFF)
        -- 0x0003fc9c LBU
        do local a = S.R11 + (47); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fca0 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0003fca4 LBU
        do local a = S.R11 + (48); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fca8 SB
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
        -- 0x0003fcac SB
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
        -- 0x0003fcb0 LBU
        do local a = S.R11 + (49); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fcb4 LBU
        do local a = S.R11 + (50); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fcb8 SB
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
        -- 0x0003fcbc LBU
        do local a = S.R11 + (51); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fcc0 SB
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
        -- 0x0003fcc4 SB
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
        -- 0x0003fcc8 LBU
        do local a = S.R11 + (52); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fccc LBU
        do local a = S.R11 + (53); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fcd0 SB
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
        -- 0x0003fcd4 LBU
        do local a = S.R11 + (54); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fcd8 SB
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
        -- 0x0003fcdc SB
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
        -- 0x0003fce0 LBU
        do local a = S.R11 + (55); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fce4 LBU
        do local a = S.R11 + (56); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fce8 SB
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
        -- 0x0003fcec LBU
        do local a = S.R11 + (57); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fcf0 SB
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
        -- 0x0003fcf4 SB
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
        -- 0x0003fcf8 SB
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
        -- 0x0003fcfc LBU
        do local a = S.R11 + (59); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fd00 LW
        S.R16 = S.mem[(S.R23 + (4))] or 0
        -- 0x0003fd04 LW
        S.R31 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003fd08 SB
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
        -- 0x0003fd0c LBU
        do local a = S.R11 + (61); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fd10 LBU
        do local a = S.R11 + (60); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fd14 SLLI
        S.R17 = BitAnd((S.R16 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fd18 SB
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
        -- 0x0003fd1c LBU
        do local a = S.R11 + (62); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fd20 LW
        S.R16 = S.mem[(S.R23 + (16))] or 0
        -- 0x0003fd24 LUI
        S.R15 = 0x5a828000
        -- 0x0003fd28 ADDI
        S.R15 = BitAnd((S.R15 + (-1639)), 0xFFFFFFFF)
        -- 0x0003fd2c SB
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
        -- 0x0003fd30 ADD
        S.R13 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x0003fd34 SB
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
        -- 0x0003fd38 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003fd3c LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0003fd40 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003fd44 LW
        S.R10 = S.mem[(S.R23 + (4))] or 0
        -- 0x0003fd48 LBU
        do local a = S.R11 + (58); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003fd4c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R26, S.R14), 0xFFFFFFFF)
        -- 0x0003fd50 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x0003fd54 LW
        S.R10 = S.mem[(S.R23 + (12))] or 0
        -- 0x0003fd58 SB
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
        -- 0x0003fd5c LW
        S.R12 = S.mem[(S.R23 + (4))] or 0
        -- 0x0003fd60 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x0003fd64 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003fd68 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R24, 2), 0xFFFFFFFF)
        -- 0x0003fd6c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x0003fd70 SLLI
        S.R5 = BitAnd((S.R24 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fd74 ADD
        S.R17 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x0003fd78 ADD
        S.R5 = BitAnd((S.R5 + S.R16), 0xFFFFFFFF)
        -- 0x0003fd7c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0003fd80 SLLI
        S.R16 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0003fd84 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x0003fd88 ADD
        S.R28 = BitAnd((S.R28 + S.R16), 0xFFFFFFFF)
        -- 0x0003fd8c LW
        S.R16 = S.mem[(S.R23 + (12))] or 0
        -- 0x0003fd90 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R26, S.R17), 0xFFFFFFFF)
        -- 0x0003fd94 ADD
        S.R10 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0003fd98 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R24)
        -- 0x0003fd9c LW
        S.R30 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003fda0 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x0003fda4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R26), 0xFFFFFFFF)
        -- 0x0003fda8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003fdac ADD
        S.R28 = BitAnd((S.R28 + S.R13), 0xFFFFFFFF)
        -- 0x0003fdb0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0003fdb4 LW
        S.R29 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003fdb8 ADD
        S.R16 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0003fdbc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0003fdc0 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R14)
        -- 0x0003fdc4 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fdc8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003fdcc SLLI
        S.R6 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0003fdd0 ADD
        S.R16 = BitAnd((S.R16 + S.R26), 0xFFFFFFFF)
        -- 0x0003fdd4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x0003fdd8 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x0003fddc ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003fde0 ADD
        S.R10 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x0003fde4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R5, S.R14), 0xFFFFFFFF)
        -- 0x0003fde8 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0003fdec AND
        S.R16 = EsoDoom.BitAnd(S.R16, S.R28)
        -- 0x0003fdf0 ADD
        S.R13 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x0003fdf4 LW
        S.R6 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003fdf8 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003fdfc XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x0003fe00 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x0003fe04 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fe08 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0003fe0c ADD
        S.R16 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x0003fe10 SLLI
        S.R17 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x0003fe14 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0003fe18 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003fe1c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003fe20 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0003fe24 AND
        S.R17 = EsoDoom.BitAnd(S.R17, S.R10)
        -- 0x0003fe28 ADD
        S.R16 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0003fe2c ADD
        S.R5 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x0003fe30 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0003fe34 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0003fe38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x0003fe3c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fe40 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe44 ADD
        S.R17 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x0003fe48 SLLI
        S.R7 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0003fe4c SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x0003fe50 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe54 ADD
        S.R5 = BitAnd((S.R5 + S.R17), 0xFFFFFFFF)
        -- 0x0003fe58 ADD
        S.R7 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0003fe5c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x0003fe60 ADD
        S.R7 = BitAnd((S.R7 + S.R14), 0xFFFFFFFF)
        -- 0x0003fe64 AND
        S.R14 = EsoDoom.BitAnd(S.R17, S.R13)
        -- 0x0003fe68 LW
        S.R27 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003fe6c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0003fe70 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003fe74 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fe78 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0003fe7c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe80 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x0003fe84 SLLI
        S.R7 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0003fe88 ADD
        S.R17 = BitAnd((S.R17 + S.R7), 0xFFFFFFFF)
        -- 0x0003fe8c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x0003fe90 ADD
        S.R7 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0003fe94 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x0003fe98 ADD
        S.R7 = BitAnd((S.R7 + S.R28), 0xFFFFFFFF)
        -- 0x0003fe9c AND
        S.R28 = EsoDoom.BitAnd(S.R14, S.R5)
        -- 0x0003fea0 LW
        S.R20 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003fea4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x0003fea8 SLLI
        S.R14 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0003feac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x0003feb0 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003feb4 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x0003feb8 SLLI
        S.R7 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x0003febc ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0003fec0 ADD
        S.R28 = BitAnd((S.R28 + S.R7), 0xFFFFFFFF)
        -- 0x0003fec4 ADD
        S.R28 = BitAnd((S.R28 + S.R5), 0xFFFFFFFF)
        -- 0x0003fec8 ADD
        S.R7 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0003fecc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0003fed0 ADD
        S.R7 = BitAnd((S.R7 + S.R10), 0xFFFFFFFF)
        -- 0x0003fed4 AND
        S.R10 = EsoDoom.BitAnd(S.R5, S.R17)
        -- 0x0003fed8 LW
        S.R25 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003fedc SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0003fee0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x0003fee4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fee8 ADD
        S.R17 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x0003feec ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0003fef0 SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x0003fef4 SLLI
        S.R7 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0003fef8 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x0003fefc ADD
        S.R5 = BitAnd((S.R5 + S.R10), 0xFFFFFFFF)
        -- 0x0003ff00 ADD
        S.R7 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0003ff04 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0003ff08 LW
        S.R8 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003ff0c ADD
        S.R7 = BitAnd((S.R7 + S.R13), 0xFFFFFFFF)
        -- 0x0003ff10 AND
        S.R13 = EsoDoom.BitAnd(S.R10, S.R28)
        -- 0x0003ff14 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x0003ff18 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ff1c ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0003ff20 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0003ff24 SLLI
        S.R10 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0003ff28 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x0003ff2c ADD
        S.R13 = BitAnd((S.R13 + S.R7), 0xFFFFFFFF)
        -- 0x0003ff30 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0003ff34 ADD
        S.R9 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0003ff38 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R17, S.R28), 0xFFFFFFFF)
        -- 0x0003ff3c ADD
        S.R13 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0003ff40 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003ff44 AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R5)
        -- 0x0003ff48 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0003ff4c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x0003ff50 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ff54 LW
        S.R7 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003ff58 ADD
        S.R5 = BitAnd((S.R5 + S.R10), 0xFFFFFFFF)
        -- 0x0003ff5c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003ff60 SLLI
        S.R10 = BitAnd((S.R9 * 32), 0xFFFFFFFF)
        -- 0x0003ff64 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 27), 0xFFFFFFFF)
        -- 0x0003ff68 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0003ff6c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003ff70 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R5), 0xFFFFFFFF)
        -- 0x0003ff74 ADD
        S.R10 = BitAnd((S.R7 + S.R15), 0xFFFFFFFF)
        -- 0x0003ff78 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x0003ff7c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0003ff80 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0003ff84 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R9, 2), 0xFFFFFFFF)
        -- 0x0003ff88 SLLI
        S.R9 = BitAnd((S.R9 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ff8c LW
        S.R22 = S.mem[(S.R2 + (44))] or 0
        -- 0x0003ff90 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x0003ff94 ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003ff98 SLLI
        S.R17 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0003ff9c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x0003ffa0 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003ffa4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0003ffa8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R9), 0xFFFFFFFF)
        -- 0x0003ffac ADD
        S.R17 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0003ffb0 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R13)
        -- 0x0003ffb4 ADD
        S.R17 = BitAnd((S.R17 + S.R28), 0xFFFFFFFF)
        -- 0x0003ffb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R5), 0xFFFFFFFF)
        -- 0x0003ffbc SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0003ffc0 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0003ffc4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0003ffc8 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x0003ffcc ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0003ffd0 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x0003ffd4 SLLI
        S.R17 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0003ffd8 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0003ffdc ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0003ffe0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R9, S.R13), 0xFFFFFFFF)
        -- 0x0003ffe4 ADD
        S.R17 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0003ffe8 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R14)
        -- 0x0003ffec SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0003fff0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R9), 0xFFFFFFFF)
        -- 0x0003fff4 ADD
        S.R17 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x0003fff8 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x0003fffc LW
        S.R5 = S.mem[(S.R2 + (52))] or 0
        -- 0x00040000 ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040004 ADD
        S.R17 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040008 SLLI
        S.R19 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004000c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040010 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040014 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00040018 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0004001c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040020 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040024 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00040028 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0004002c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00040030 SB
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
        -- 0x00040034 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00040038 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004003c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00040040 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040044 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040048 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0004004c ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x00040050 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040054 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040060 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x00040064 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00040068 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004006c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00040070 SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040078 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004007c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00040080 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x000400e8 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x000400f0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400f8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000400fc SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004010c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00040110 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040114 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040118 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004011c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040120 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040124 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040128 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040134 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x00040140 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040148 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004014c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040154 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040158 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004015c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040164 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040168 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004016c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040170 ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040174 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0004017c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040180 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040190 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x00040194 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000401a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000401a8 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000401ac ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000401c8 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000401cc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000401d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000401d8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401dc SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000401e0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x000401e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x000401e8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000401f0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401f4 LUI
        S.R9 = 0x6ed9f000
        -- 0x000401f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000401fc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040200 ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0004020c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040214 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040220 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040228 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x0004022c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00040230 SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040234 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040238 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x0004023c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040240 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040254 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040258 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0004025c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x00040260 ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040264 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040268 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040270 ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x0004027c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040280 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040284 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x00040288 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0004028c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040290 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040294 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00040298 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004029c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000402a4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000402a8 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000402b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000402bc XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000402c0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000402c8 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000402cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000402e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000402e4 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000402f0 ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x000402f4 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x000402f8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040300 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040304 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x0004030c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040310 SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040314 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040318 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0004032c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040330 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040338 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004033c ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x00040340 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040348 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x0004034c ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040354 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040358 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x0004035c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x00040360 ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040374 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040378 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00040384 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x00040388 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x00040390 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x00040394 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x00040398 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000403a0 SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000403a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000403b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000403bc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000403cc ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000403d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000403dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x000403e4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x000403e8 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000403ec XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000403f0 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040404 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040408 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00040410 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040418 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x00040420 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040424 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040428 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004042c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040430 SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040434 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x0004043c ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x00040440 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040444 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x0004044c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040450 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0004045c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x00040460 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040468 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040470 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040478 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0004047c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040490 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040494 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040498 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000404a4 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000404a8 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000404b0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000404b4 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000404b8 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000404bc SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000404c0 SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000404c4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000404cc ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000404d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000404d4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000404dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000404e0 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x000404ec ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000404f0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x000404f8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x000404fc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x00040500 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040508 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x0004050c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x00040520 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040524 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040528 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040530 ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040538 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040548 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x0004054c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040550 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040554 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040568 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004056c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040570 ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x00040580 ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x00040588 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x0004058c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040590 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x00040598 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x0004059c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000405b0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000405b4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000405b8 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000405c0 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000405c8 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000405d0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000405d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000405d8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000405e0 SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000405e4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x000405f8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000405fc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040604 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040608 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040618 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x0004061c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040628 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00040630 ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040634 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040638 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0004063c ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x00040640 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040644 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x0004064c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040650 ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040654 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040658 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040660 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040668 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040670 SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040674 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x00040688 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x0004068c SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x00040694 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040698 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x0004069c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000406a4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000406a8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000406b0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000406b8 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000406bc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000406c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000406c8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000406cc ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000406d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000406dc ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000406e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x000406ec XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000406f0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x000406f4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000406f8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x000406fc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040700 SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040704 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040708 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040714 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040718 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0004071c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040720 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040730 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040734 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040738 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x0004073c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040740 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040744 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004074c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040750 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040754 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040758 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x0004076c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x00040770 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040778 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004077c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040784 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040788 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004078c SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040790 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040794 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x00040798 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0004079c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000407a0 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000407a4 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407a8 LUI
        S.R9 = 0x8f1bc000
        -- 0x000407ac ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000407b0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000407b4 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000407bc ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407c0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407cc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000407d0 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000407d4 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000407d8 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000407dc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000407e0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x000407e4 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x000407e8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x000407ec OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x000407f0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000407f4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000407f8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000407fc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040800 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040804 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040818 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x0004081c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040820 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040824 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040828 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004082c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040830 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040834 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040838 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004083c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040840 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040844 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040848 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040854 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040858 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x0004085c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040868 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004086c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040874 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040878 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0004087c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040880 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040884 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040888 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004088c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040890 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040894 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004089c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000408a0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000408a4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000408b8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000408bc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000408c0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000408c4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000408c8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000408cc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000408d0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000408d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000408d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000408dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000408e0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000408e4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000408e8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000408f4 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000408f8 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x000408fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040908 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0004090c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040914 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040918 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x0004091c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040920 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040924 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040928 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004092c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040930 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040934 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040938 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0004093c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040940 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040944 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040958 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x0004095c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040960 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040964 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040968 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004096c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x00040970 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040974 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040978 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x0004097c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040980 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040984 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00040988 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00040994 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040998 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0004099c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000409a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000409ac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000409b4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000409b8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000409bc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000409c0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000409c4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000409c8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000409cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000409d0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409d4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000409d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000409dc SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000409e0 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x000409e4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409ec OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x000409f0 ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x000409f8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x000409fc AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040a00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040a04 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040a08 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040a10 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a14 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040a1c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040a20 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040a24 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040a28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040a34 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040a38 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a3c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a48 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040a4c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040a54 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040a58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040a5c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040a60 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040a64 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040a68 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040a6c OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040a70 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a74 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040a78 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040a7c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040a80 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a84 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040a8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040a90 ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040a98 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x00040a9c AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040aa0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040aa4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x00040aa8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040aac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040ab0 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040ab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040ab8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00040abc ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040ac0 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040ac4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040ac8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040ad4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040ad8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040adc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040ae8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040aec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040af4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040af8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040afc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b00 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040b04 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040b08 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040b0c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040b10 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040b14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040b18 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040b1c SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040b20 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b24 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040b2c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040b30 ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040b38 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040b3c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040b40 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040b44 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040b48 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b4c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040b50 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040b54 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040b58 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040b5c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040b60 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040b64 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040b68 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040b74 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040b78 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b7c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b88 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040b8c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040b94 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040b98 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040b9c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040ba0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ba4 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ba8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040bac OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040bb0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040bb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040bb8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3fae0] = 1606

