-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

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

EsoDoom.AotBlocks[0x3ffac] = function(S)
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
EsoDoom.AotBlockInsnCounts[0x3ffac] = 1299

