-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x5ee5c] = function(S)
        -- 0x0005ee5c ADDI
        S.R27 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ee60 JAL
        S.pc = 0x5ed68
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee5c] = 2

EsoDoom.AotBlocks[0x5ee88] = function(S)
        -- 0x0005ee88 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005ee8c AUIPC
        S.R16 = 0x490e8c
        -- 0x0005ee90 ADDI
        S.R16 = BitAnd((S.R16 + (852)), 0xFFFFFFFF)
        -- 0x0005ee94 JAL
        S.pc = 0x5ed08
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee88] = 4

EsoDoom.AotBlocks[0x5ee98] = function(S)
        -- 0x0005ee98 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ee9c JAL
        S.pc = 0x5eea0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee98] = 2

EsoDoom.AotBlocks[0x5eea0] = function(S)
        -- 0x0005eea0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005eea4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005eea8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005eeac JAL
        S.R1 = 0x5eeb0
        S.pc = 0x5f168
        return
end
EsoDoom.AotBlockInsnCounts[0x5eea0] = 4

EsoDoom.AotBlocks[0x5eeb0] = function(S)
        -- 0x0005eeb0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005eeb4 JAL
        S.R1 = 0x5eeb8
        S.pc = 0x61148
        return
end
EsoDoom.AotBlockInsnCounts[0x5eeb0] = 2

EsoDoom.AotBlocks[0x5eeb8] = function(S)
        -- 0x0005eeb8 ADDI
        S.R10 = BitAnd((S.R10 + (-26)), 0xFFFFFFFF)
        -- 0x0005eebc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005eec0 BLTU
        if S.R15 < S.R10 then S.pc = 0x5eed8 else S.pc = 0x5eec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eeb8] = 3

EsoDoom.AotBlocks[0x5eec4] = function(S)
        -- 0x0005eec4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005eec8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005eecc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005eed0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005eed4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eec4] = 5

EsoDoom.AotBlocks[0x5eed8] = function(S)
        -- 0x0005eed8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005eedc ADDI
        S.R10 = BitAnd((S.R8 + (-9)), 0xFFFFFFFF)
        -- 0x0005eee0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005eee4 SLTIU
        S.R10 = (S.R10 < 0x5) and 1 or 0
        -- 0x0005eee8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005eeec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eed8] = 6

EsoDoom.AotBlocks[0x5eedc] = function(S)
        -- 0x0005eedc ADDI
        S.R10 = BitAnd((S.R8 + (-9)), 0xFFFFFFFF)
        -- 0x0005eee0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005eee4 SLTIU
        S.R10 = (S.R10 < 0x5) and 1 or 0
        -- 0x0005eee8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005eeec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eedc] = 5

EsoDoom.AotBlocks[0x5eef0] = function(S)
        -- 0x0005eef0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x0005eef4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005eef8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005eefc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005ef00 ANDI
        S.R14 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x0005ef04 BEQ
        if S.R11 == S.R12 then S.pc = 0x5ef88 else S.pc = 0x5ef08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eef0] = 6

EsoDoom.AotBlocks[0x5ef08] = function(S)
        -- 0x0005ef08 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005ef0c BEQ
        if S.R11 == S.R12 then S.pc = 0x5ef18 else S.pc = 0x5ef10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef08] = 2

EsoDoom.AotBlocks[0x5ef10] = function(S)
        -- 0x0005ef10 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005ef14 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x80), 0xFFFFFFFF)
        -- 0x0005ef18 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005ef1c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005ef20 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005ef24 BGEU
        if S.R11 >= S.R12 then S.pc = 0x5ef4c else S.pc = 0x5ef28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef10] = 6

EsoDoom.AotBlocks[0x5ef18] = function(S)
        -- 0x0005ef18 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005ef1c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005ef20 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005ef24 BGEU
        if S.R11 >= S.R12 then S.pc = 0x5ef4c else S.pc = 0x5ef28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef18] = 4

EsoDoom.AotBlocks[0x5ef28] = function(S)
        -- 0x0005ef28 ADDI
        S.R12 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0005ef2c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005ef30 ADDI
        S.R11 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0005ef34 BLTU
        if S.R11 < S.R12 then S.pc = 0x5f02c else S.pc = 0x5ef38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef28] = 4

EsoDoom.AotBlocks[0x5ef38] = function(S)
        -- 0x0005ef38 LUI
        S.R12 = 0xf000
        -- 0x0005ef3c ADDI
        S.R12 = BitAnd((S.R12 + (1190)), 0xFFFFFFFF)
        -- 0x0005ef40 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef44 BGEU
        if S.R12 >= S.R13 then S.pc = 0x5f000 else S.pc = 0x5ef48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef38] = 4

EsoDoom.AotBlocks[0x5ef48] = function(S)
        -- 0x0005ef48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef48] = 1

EsoDoom.AotBlocks[0x5ef4c] = function(S)
        -- 0x0005ef4c LUI
        S.R12 = 0xd000
        -- 0x0005ef50 ADDI
        S.R12 = BitAnd((S.R12 + (-45)), 0xFFFFFFFF)
        -- 0x0005ef54 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef58 BLTU
        if S.R12 < S.R13 then S.pc = 0x5ef48 else S.pc = 0x5ef5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef4c] = 4

EsoDoom.AotBlocks[0x5ef5c] = function(S)
        -- 0x0005ef5c ADDI
        S.R15 = BitAnd((S.R15 + (-176)), 0xFFFFFFFF)
        -- 0x0005ef60 SLLI
        S.R13 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0005ef64 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005ef68 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005ef6c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005ef70 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005ef74 AUIPC
        S.R14 = 0x47ef74
        -- 0x0005ef78 ADDI
        S.R14 = BitAnd((S.R14 + (-1356)), 0xFFFFFFFF)
        -- 0x0005ef7c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005ef80 LHU
        do local a = S.R15 + (-322); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0005ef84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef5c] = 11

EsoDoom.AotBlocks[0x5ef88] = function(S)
        -- 0x0005ef88 ADDI
        S.R12 = BitAnd((S.R0 + (158)), 0xFFFFFFFF)
        -- 0x0005ef8c BGEU
        if S.R12 >= S.R14 then S.pc = 0x5efc8 else S.pc = 0x5ef90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef88] = 2

EsoDoom.AotBlocks[0x5ef90] = function(S)
        -- 0x0005ef90 ADDI
        S.R14 = BitAnd((S.R14 + (35)), 0xFFFFFFFF)
        -- 0x0005ef94 ADDI
        S.R11 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0005ef98 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005ef9c ADDI
        S.R12 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005efa0 BLTU
        if S.R11 < S.R15 then S.pc = 0x5efdc else S.pc = 0x5efa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef90] = 5

EsoDoom.AotBlocks[0x5efa4] = function(S)
        -- 0x0005efa4 ADDI
        S.R15 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0005efa8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005efac ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005efb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005efb4 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005efb8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005efbc ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005efc0 BLTU
        if S.R11 < S.R12 then S.pc = 0x5ef28 else S.pc = 0x5efc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efa4] = 8

EsoDoom.AotBlocks[0x5efc4] = function(S)
        -- 0x0005efc4 JAL
        S.pc = 0x5ef4c
        return
end
EsoDoom.AotBlockInsnCounts[0x5efc4] = 1

EsoDoom.AotBlocks[0x5efc8] = function(S)
        -- 0x0005efc8 ADDI
        S.R14 = BitAnd((S.R14 + (-126)), 0xFFFFFFFF)
        -- 0x0005efcc ADDI
        S.R11 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0005efd0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005efd4 ADDI
        S.R12 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0005efd8 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5efa4 else S.pc = 0x5efdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efc8] = 5

EsoDoom.AotBlocks[0x5efdc] = function(S)
        -- 0x0005efdc ADDI
        S.R15 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005efe0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005efe4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005efe8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005efec ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005eff0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005eff4 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005eff8 BLTU
        if S.R11 < S.R12 then S.pc = 0x5ef28 else S.pc = 0x5effc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efdc] = 8

EsoDoom.AotBlocks[0x5effc] = function(S)
        -- 0x0005effc JAL
        S.pc = 0x5ef4c
        return
end
EsoDoom.AotBlockInsnCounts[0x5effc] = 1

EsoDoom.AotBlocks[0x5f000] = function(S)
        -- 0x0005f000 ADDI
        S.R15 = BitAnd((S.R15 + (-208)), 0xFFFFFFFF)
        -- 0x0005f004 SLLI
        S.R13 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0005f008 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005f00c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f010 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005f014 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f018 AUIPC
        S.R14 = 0x47d018
        -- 0x0005f01c ADDI
        S.R14 = BitAnd((S.R14 + (-108)), 0xFFFFFFFF)
        -- 0x0005f020 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005f024 LHU
        do local a = S.R15 + (-322); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0005f028 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f000] = 11

EsoDoom.AotBlocks[0x5f02c] = function(S)
        -- 0x0005f02c ADDI
        S.R15 = BitAnd((S.R15 + (95)), 0xFFFFFFFF)
        -- 0x0005f030 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005f034 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f038 BLTU
        if S.R13 < S.R15 then S.pc = 0x5f07c else S.pc = 0x5f03c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f02c] = 4

EsoDoom.AotBlocks[0x5f03c] = function(S)
        -- 0x0005f03c AUIPC
        S.R13 = 0x47d03c
        -- 0x0005f040 ADDI
        S.R13 = BitAnd((S.R13 + (-176)), 0xFFFFFFFF)
        -- 0x0005f044 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005f048 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005f04c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005f050 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005f054 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f03c] = 7

EsoDoom.AotBlocks[0x5f07c] = function(S)
        -- 0x0005f07c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f080 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f07c] = 2

EsoDoom.AotBlocks[0x5f0e0] = function(S)
        -- 0x0005f0e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0e0] = 1

EsoDoom.AotBlocks[0x5f168] = function(S)
        -- 0x0005f168 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005f16c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005f170 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0005f174 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005f178 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f17c ADDI
        S.R8 = BitAnd((S.R11 + (298)), 0xFFFFFFFF)
        -- 0x0005f180 BEQ
        if S.R11 == S.R0 then S.pc = 0x5f1e4 else S.pc = 0x5f184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f168] = 7

EsoDoom.AotBlocks[0x5f184] = function(S)
        -- 0x0005f184 AUIPC
        S.R11 = 0x6b184
        -- 0x0005f188 ADDI
        S.R11 = BitAnd((S.R11 + (-1812)), 0xFFFFFFFF)
        -- 0x0005f18c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f190 JAL
        S.R1 = 0x5f194
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x5f184] = 4

EsoDoom.AotBlocks[0x5f194] = function(S)
        -- 0x0005f194 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f1b4 else S.pc = 0x5f198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f194] = 1

EsoDoom.AotBlocks[0x5f198] = function(S)
        -- 0x0005f198 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f19c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f1a0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f1a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f1a8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f1ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f1b0 JAL
        S.pc = 0x5eef0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f198] = 7

EsoDoom.AotBlocks[0x5f1a0] = function(S)
        -- 0x0005f1a0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f1a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f1a8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f1ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f1b0 JAL
        S.pc = 0x5eef0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f1a0] = 5

EsoDoom.AotBlocks[0x5f1b4] = function(S)
        -- 0x0005f1b4 AUIPC
        S.R11 = 0x6b1b4
        -- 0x0005f1b8 ADDI
        S.R11 = BitAnd((S.R11 + (-1856)), 0xFFFFFFFF)
        -- 0x0005f1bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f1c0 JAL
        S.R1 = 0x5f1c4
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x5f1b4] = 4

EsoDoom.AotBlocks[0x5f1c4] = function(S)
        -- 0x0005f1c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f1f0 else S.pc = 0x5f1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f1c4] = 1

EsoDoom.AotBlocks[0x5f1c8] = function(S)
        -- 0x0005f1c8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f1cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f1d0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f1d4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f1d8 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005f1dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f1e0 JAL
        S.pc = 0x5eef0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f1c8] = 7

EsoDoom.AotBlocks[0x5f1e4] = function(S)
        -- 0x0005f1e4 AUIPC
        S.R8 = 0x4911e4
        -- 0x0005f1e8 ADDI
        S.R8 = BitAnd((S.R8 + (294)), 0xFFFFFFFF)
        -- 0x0005f1ec JAL
        S.pc = 0x5f184
        return
end
EsoDoom.AotBlockInsnCounts[0x5f1e4] = 3

EsoDoom.AotBlocks[0x5f1f0] = function(S)
        -- 0x0005f1f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f1f4 AUIPC
        S.R11 = 0x6b1f4
        -- 0x0005f1f8 ADDI
        S.R11 = BitAnd((S.R11 + (-1912)), 0xFFFFFFFF)
        -- 0x0005f1fc JAL
        S.R1 = 0x5f200
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x5f1f0] = 4

EsoDoom.AotBlocks[0x5f200] = function(S)
        -- 0x0005f200 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f210 else S.pc = 0x5f204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f200] = 1

EsoDoom.AotBlocks[0x5f204] = function(S)
        -- 0x0005f204 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f208 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005f20c JAL
        S.pc = 0x5f1a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f204] = 3

EsoDoom.AotBlocks[0x5f210] = function(S)
        -- 0x0005f210 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f214 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f218 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f21c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f220 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f224 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f210] = 6

EsoDoom.AotBlocks[0x5f228] = function(S)
        -- 0x0005f228 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005f22c ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f230 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005f234 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x0005f238 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f23c SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x0005f240 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x0005f244 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f248 ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005f24c ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005f250 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f254 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x0005f258 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0005f25c SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x0005f260 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x0005f264 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005f268 JAL
        S.R1 = 0x5f26c
        S.pc = 0x5f598
        return
end
EsoDoom.AotBlockInsnCounts[0x5f228] = 17

EsoDoom.AotBlocks[0x5f26c] = function(S)
        -- 0x0005f26c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f270 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005f274 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f26c] = 3

EsoDoom.AotBlocks[0x5f278] = function(S)
        -- 0x0005f278 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f27c BEQ
        if S.R11 == S.R15 then S.pc = 0x5f384 else S.pc = 0x5f280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f278] = 2

EsoDoom.AotBlocks[0x5f280] = function(S)
        -- 0x0005f280 LHU
        do local a = S.R12 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005f284 LW
        S.R16 = S.mem[(S.R12 + (48))] or 0
        -- 0x0005f288 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f28c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0005f290 SH
        do local a = S.R12 + (12)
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
        -- 0x0005f294 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005f298 BEQ
        if S.R16 == S.R0 then S.pc = 0x5f324 else S.pc = 0x5f29c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f280] = 7

EsoDoom.AotBlocks[0x5f29c] = function(S)
        -- 0x0005f29c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f2a0 LW
        S.R11 = S.mem[(S.R12 + (52))] or 0
        -- 0x0005f2a4 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f2cc else S.pc = 0x5f2a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f29c] = 3

EsoDoom.AotBlocks[0x5f2a8] = function(S)
        -- 0x0005f2a8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f2ac ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f2b0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005f2b4 SB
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
        -- 0x0005f2b8 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f2bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005f2c0 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0005f2c4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f2c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2a8] = 9

EsoDoom.AotBlocks[0x5f2c4] = function(S)
        -- 0x0005f2c4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f2c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2c4] = 2

EsoDoom.AotBlocks[0x5f2cc] = function(S)
        -- 0x0005f2cc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005f2d0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f2d4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005f2d8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005f2dc SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005f2e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f2e4 JAL
        S.R1 = 0x5f2e8
        S.pc = 0x61064
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2cc] = 7

EsoDoom.AotBlocks[0x5f2e8] = function(S)
        -- 0x0005f2e8 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f2ec LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f2f0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f2f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f38c else S.pc = 0x5f2f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2e8] = 4

EsoDoom.AotBlocks[0x5f2f8] = function(S)
        -- 0x0005f2f8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f2fc ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f300 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005f304 SB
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
        -- 0x0005f308 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f30c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005f310 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0005f314 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f318 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f31c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f320 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2f8] = 11

EsoDoom.AotBlocks[0x5f314] = function(S)
        -- 0x0005f314 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f318 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f31c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f320 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f314] = 4

EsoDoom.AotBlocks[0x5f324] = function(S)
        -- 0x0005f324 LW
        S.R10 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005f328 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f32c BEQ
        if S.R10 == S.R0 then S.pc = 0x5f33c else S.pc = 0x5f330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f324] = 3

EsoDoom.AotBlocks[0x5f330] = function(S)
        -- 0x0005f330 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5f33c else S.pc = 0x5f334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f330] = 1

EsoDoom.AotBlocks[0x5f334] = function(S)
        -- 0x0005f334 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005f338 BEQ
        if S.R10 == S.R14 then S.pc = 0x5f370 else S.pc = 0x5f33c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f334] = 2

EsoDoom.AotBlocks[0x5f33c] = function(S)
        -- 0x0005f33c ADDI
        S.R6 = BitAnd((S.R12 + (64)), 0xFFFFFFFF)
        -- 0x0005f340 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005f344 ADDI
        S.R16 = BitAnd((S.R12 + (66)), 0xFFFFFFFF)
        -- 0x0005f348 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f34c SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0005f350 SW
        S.mem[(S.R12 + (60))] = S.R13
        -- 0x0005f354 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0005f358 SB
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
        -- 0x0005f35c SW
        S.mem[(S.R12 + (48))] = S.R6
        -- 0x0005f360 SW
        S.mem[(S.R12 + (52))] = S.R17
        -- 0x0005f364 SW
        S.mem[(S.R12 + (0))] = S.R16
        -- 0x0005f368 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f36c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f33c] = 13

EsoDoom.AotBlocks[0x5f370] = function(S)
        -- 0x0005f370 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005f374 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005f378 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005f37c SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x0005f380 JAL
        S.pc = 0x5f2c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f370] = 5

EsoDoom.AotBlocks[0x5f384] = function(S)
        -- 0x0005f384 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f388 JAL
        S.pc = 0x5f2c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f384] = 2

EsoDoom.AotBlocks[0x5f38c] = function(S)
        -- 0x0005f38c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f390 JAL
        S.pc = 0x5f314
        return
end
EsoDoom.AotBlockInsnCounts[0x5f38c] = 2

EsoDoom.AotBlocks[0x5f394] = function(S)
        -- 0x0005f394 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f398 LW
        S.R11 = S.mem[(S.R11 + (48))] or 0
        -- 0x0005f39c BEQ
        if S.R11 == S.R0 then S.pc = 0x5f420 else S.pc = 0x5f3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f394] = 3

EsoDoom.AotBlocks[0x5f3a0] = function(S)
        -- 0x0005f3a0 ADDI
        S.R14 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x0005f3a4 BEQ
        if S.R11 == S.R14 then S.pc = 0x5f3e4 else S.pc = 0x5f3a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3a0] = 2

EsoDoom.AotBlocks[0x5f3a8] = function(S)
        -- 0x0005f3a8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005f3ac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005f3b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f3b4 JAL
        S.R1 = 0x5f3b8
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3a8] = 4

EsoDoom.AotBlocks[0x5f3b8] = function(S)
        -- 0x0005f3b8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f3bc LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x0005f3c0 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x0005f3c4 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0005f3c8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f404 else S.pc = 0x5f3cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3b8] = 5

EsoDoom.AotBlocks[0x5f3cc] = function(S)
        -- 0x0005f3cc LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0005f3d0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f3d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f3d8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f3dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f3e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3cc] = 6

EsoDoom.AotBlocks[0x5f3d4] = function(S)
        -- 0x0005f3d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f3d8 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f3dc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f3e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3d4] = 4

EsoDoom.AotBlocks[0x5f3e4] = function(S)
        -- 0x0005f3e4 LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x0005f3e8 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x0005f3ec SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0005f3f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f420 else S.pc = 0x5f3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3e4] = 4

EsoDoom.AotBlocks[0x5f3f4] = function(S)
        -- 0x0005f3f4 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0005f3f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f3fc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f400 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3f4] = 4

EsoDoom.AotBlocks[0x5f3fc] = function(S)
        -- 0x0005f3fc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f400 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3fc] = 2

EsoDoom.AotBlocks[0x5f404] = function(S)
        -- 0x0005f404 LHU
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
        -- 0x0005f408 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005f40c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005f410 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x20), 0xFFFFFFFF)
        -- 0x0005f414 SH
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
        -- 0x0005f418 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f41c JAL
        S.pc = 0x5f3d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f404] = 7

EsoDoom.AotBlocks[0x5f420] = function(S)
        -- 0x0005f420 LHU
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
        -- 0x0005f424 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005f428 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005f42c ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x20), 0xFFFFFFFF)
        -- 0x0005f430 SH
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
        -- 0x0005f434 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f438 JAL
        S.pc = 0x5f3fc
        return
end
EsoDoom.AotBlockInsnCounts[0x5f420] = 7

EsoDoom.AotBlocks[0x5f43c] = function(S)
        -- 0x0005f43c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0005f440 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005f444 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0005f448 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f44c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f450 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f454 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f458 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005f45c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0005f460 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0005f464 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0005f468 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0005f46c ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f470 ADDI
        S.R23 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f474 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f478 JAL
        S.R1 = 0x5f47c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5f43c] = 16

EsoDoom.AotBlocks[0x5f47c] = function(S)
        -- 0x0005f47c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f480 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f534 else S.pc = 0x5f484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f47c] = 2

EsoDoom.AotBlocks[0x5f484] = function(S)
        -- 0x0005f484 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0005f488 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005f48c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0005f490 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005f494 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f498 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f49c ADDI
        S.R21 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0005f4a0 BGEU
        if S.R9 >= S.R10 then S.pc = 0x5f500 else S.pc = 0x5f4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f484] = 8

EsoDoom.AotBlocks[0x5f4a4] = function(S)
        -- 0x0005f4a4 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f4a8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005f4ac JAL
        S.R1 = 0x5f4b0
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4a4] = 3

EsoDoom.AotBlocks[0x5f4b0] = function(S)
        -- 0x0005f4b0 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f4b4 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x0005f4b8 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005f4bc ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0005f4c0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005f4c4 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f4c8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f4cc BEQ
        if S.R14 == S.R0 then S.pc = 0x5f55c else S.pc = 0x5f4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4b0] = 8

EsoDoom.AotBlocks[0x5f4d0] = function(S)
        -- 0x0005f4d0 BEQ
        if S.R14 == S.R21 then S.pc = 0x5f4d8 else S.pc = 0x5f4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4d0] = 1

EsoDoom.AotBlocks[0x5f4d4] = function(S)
        -- 0x0005f4d4 JAL
        S.R1 = 0x5f4d8
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4d4] = 1

EsoDoom.AotBlocks[0x5f4d8] = function(S)
        -- 0x0005f4d8 LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x0005f4dc SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x0005f4e0 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005f4e4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005f4e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f55c else S.pc = 0x5f4ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4d8] = 5

EsoDoom.AotBlocks[0x5f4ec] = function(S)
        -- 0x0005f4ec LW
        S.R11 = S.mem[(S.R8 + (56))] or 0
        -- 0x0005f4f0 SUB
        S.R22 = BitAnd((S.R22 - S.R9), 0xFFFFFFFF)
        -- 0x0005f4f4 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005f4f8 SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0005f4fc BLTU
        if S.R15 < S.R22 then S.pc = 0x5f4a4 else S.pc = 0x5f500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4ec] = 5

EsoDoom.AotBlocks[0x5f500] = function(S)
        -- 0x0005f500 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f504 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005f508 JAL
        S.R1 = 0x5f50c
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f500] = 3

EsoDoom.AotBlocks[0x5f50c] = function(S)
        -- 0x0005f50c LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005f510 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f514 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005f518 SUB
        S.R14 = BitAnd((S.R14 - S.R22), 0xFFFFFFFF)
        -- 0x0005f51c ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0005f520 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f524 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f528 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005f52c SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0005f530 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005f534 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005f538 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005f53c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005f540 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005f544 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f548 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f54c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005f550 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f554 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0005f558 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f50c] = 20

EsoDoom.AotBlocks[0x5f534] = function(S)
        -- 0x0005f534 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005f538 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005f53c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005f540 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005f544 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f548 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f54c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005f550 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f554 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0005f558 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f534] = 10

EsoDoom.AotBlocks[0x5f55c] = function(S)
        -- 0x0005f55c LHU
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
        -- 0x0005f560 LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005f564 ADD
        S.R10 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x0005f568 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x20), 0xFFFFFFFF)
        -- 0x0005f56c SUB
        S.R10 = BitAnd((S.R10 - S.R22), 0xFFFFFFFF)
        -- 0x0005f570 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005f574 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005f578 SH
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
        -- 0x0005f57c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0005f580 JAL
        S.R1 = 0x5f584
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x5f55c] = 10

EsoDoom.AotBlocks[0x5f584] = function(S)
        -- 0x0005f584 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f588 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005f58c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f590 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f594 JAL
        S.pc = 0x5f534
        return
end
EsoDoom.AotBlockInsnCounts[0x5f584] = 5

EsoDoom.AotBlocks[0x5f598] = function(S)
        -- 0x0005f598 ADDI
        S.R2 = BitAnd((S.R2 + (-336)), 0xFFFFFFFF)
        -- 0x0005f59c SW
        S.mem[(S.R2 + (328))] = S.R8
        -- 0x0005f5a0 SW
        S.mem[(S.R2 + (312))] = S.R20
        -- 0x0005f5a4 SW
        S.mem[(S.R2 + (304))] = S.R22
        -- 0x0005f5a8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f5ac ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f5b0 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f5b4 ADDI
        S.R10 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005f5b8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005f5bc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f5c0 SW
        S.mem[(S.R2 + (288))] = S.R26
        -- 0x0005f5c4 SW
        S.mem[(S.R2 + (332))] = S.R1
        -- 0x0005f5c8 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f5cc JAL
        S.R1 = 0x5f5d0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f598] = 14

EsoDoom.AotBlocks[0x5f5d0] = function(S)
        -- 0x0005f5d0 BEQ
        if S.R8 == S.R0 then S.pc = 0x5f5e0 else S.pc = 0x5f5d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5d0] = 1

EsoDoom.AotBlocks[0x5f5d4] = function(S)
        -- 0x0005f5d4 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0005f5d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5f5e0 else S.pc = 0x5f5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5d4] = 2

EsoDoom.AotBlocks[0x5f5dc] = function(S)
        -- 0x0005f5dc JAL
        S.pc = 0x60ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5dc] = 1

EsoDoom.AotBlocks[0x5f5e0] = function(S)
        -- 0x0005f5e0 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005f5e4 LH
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
        -- 0x0005f5e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005f5ec BEQ
        if S.R13 == S.R0 then S.pc = 0x5f9bc else S.pc = 0x5f5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5e0] = 4

EsoDoom.AotBlocks[0x5f5f0] = function(S)
        -- 0x0005f5f0 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005f5f4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60580 else S.pc = 0x5f5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5f0] = 2

EsoDoom.AotBlocks[0x5f5f8] = function(S)
        -- 0x0005f5f8 LUI
        S.R13 = 0xffffe000
        -- 0x0005f5fc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f600 LUI
        S.R12 = 0x2000
        -- 0x0005f604 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0005f608 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0005f60c SW
        S.mem[(S.R20 + (100))] = S.R14
        -- 0x0005f610 SH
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
        -- 0x0005f614 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f618 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f620 else S.pc = 0x5f61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5f8] = 9

EsoDoom.AotBlocks[0x5f614] = function(S)
        -- 0x0005f614 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f618 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f620 else S.pc = 0x5f61c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f614] = 2

EsoDoom.AotBlocks[0x5f61c] = function(S)
        -- 0x0005f61c JAL
        S.pc = 0x60d90
        return
end
EsoDoom.AotBlockInsnCounts[0x5f61c] = 1

EsoDoom.AotBlocks[0x5f620] = function(S)
        -- 0x0005f620 LH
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
        -- 0x0005f624 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005f628 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f88c else S.pc = 0x5f62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f620] = 3

EsoDoom.AotBlocks[0x5f624] = function(S)
        -- 0x0005f624 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005f628 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f88c else S.pc = 0x5f62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f624] = 2

EsoDoom.AotBlocks[0x5f62c] = function(S)
        -- 0x0005f62c LW
        S.R14 = S.mem[(S.R20 + (16))] or 0
        -- 0x0005f630 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f88c else S.pc = 0x5f634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f62c] = 2

EsoDoom.AotBlocks[0x5f634] = function(S)
        -- 0x0005f634 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0005f638 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005f63c BEQ
        if S.R14 == S.R13 then S.pc = 0x5f8b0 else S.pc = 0x5f640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f634] = 3

EsoDoom.AotBlocks[0x5f640] = function(S)
        -- 0x0005f640 SW
        S.mem[(S.R2 + (308))] = S.R21
        -- 0x0005f644 ADDI
        S.R21 = BitAnd((S.R2 + (108)), 0xFFFFFFFF)
        -- 0x0005f648 SW
        S.mem[(S.R2 + (324))] = S.R9
        -- 0x0005f64c SW
        S.mem[(S.R2 + (320))] = S.R18
        -- 0x0005f650 SW
        S.mem[(S.R2 + (316))] = S.R19
        -- 0x0005f654 SW
        S.mem[(S.R2 + (300))] = S.R23
        -- 0x0005f658 SW
        S.mem[(S.R2 + (284))] = S.R27
        -- 0x0005f65c SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x0005f660 SW
        S.mem[(S.R2 + (296))] = S.R24
        -- 0x0005f664 SW
        S.mem[(S.R2 + (292))] = S.R25
        -- 0x0005f668 SW
        S.mem[(S.R2 + (104))] = S.R0
        -- 0x0005f66c SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f670 SW
        S.mem[(S.R2 + (96))] = S.R21
        -- 0x0005f674 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005f678 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005f67c SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x0005f680 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x0005f684 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005f688 AUIPC
        S.R9 = 0x491688
        -- 0x0005f68c ADDI
        S.R9 = BitAnd((S.R9 + (-1192)), 0xFFFFFFFF)
        -- 0x0005f690 ADDI
        S.R19 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0005f694 AUIPC
        S.R23 = 0x480694
        -- 0x0005f698 ADDI
        S.R23 = BitAnd((S.R23 + (-536)), 0xFFFFFFFF)
        -- 0x0005f69c ADDI
        S.R18 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005f6a0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f6a4 ADDI
        S.R25 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f6a8 LW
        S.R22 = S.mem[(S.R9 + (228))] or 0
        -- 0x0005f6ac JAL
        S.R1 = 0x5f6b0
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x5f640] = 28

EsoDoom.AotBlocks[0x5f6a4] = function(S)
        -- 0x0005f6a4 ADDI
        S.R25 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f6a8 LW
        S.R22 = S.mem[(S.R9 + (228))] or 0
        -- 0x0005f6ac JAL
        S.R1 = 0x5f6b0
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6a4] = 3

EsoDoom.AotBlocks[0x5f6b0] = function(S)
        -- 0x0005f6b0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f6b4 ADDI
        S.R14 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005f6b8 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f6bc ADDI
        S.R11 = BitAnd((S.R2 + (72)), 0xFFFFFFFF)
        -- 0x0005f6c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f6c4 JALR
        do local t = S.R22 + (0); S.R1 = 0x5f6c8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6b0] = 6

EsoDoom.AotBlocks[0x5f708] = function(S)
        -- 0x0005f708 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0005f70c ADDI
        S.R15 = BitAnd((S.R12 + (-32)), 0xFFFFFFFF)
        -- 0x0005f710 BLTU
        if S.R24 < S.R15 then S.pc = 0x5f75c else S.pc = 0x5f714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f708] = 3

EsoDoom.AotBlocks[0x5f714] = function(S)
        -- 0x0005f714 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005f718 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x0005f71c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005f720 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x0005f724 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f714] = 5

EsoDoom.AotBlocks[0x5f75c] = function(S)
        -- 0x0005f75c ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f760 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f764 BEQ
        if S.R12 == S.R0 then S.pc = 0x5f980 else S.pc = 0x5f768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f75c] = 3

EsoDoom.AotBlocks[0x5f768] = function(S)
        -- 0x0005f768 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f76c SB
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
        -- 0x0005f770 SB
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
        -- 0x0005f774 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f778 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005f77c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f780 ADDI
        S.R28 = BitAnd((S.R2 + (172)), 0xFFFFFFFF)
        -- 0x0005f784 LW
        S.R10 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f788 LW
        S.R11 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005f78c ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005f790 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f794 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f798 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5f810 else S.pc = 0x5f79c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f768] = 13

EsoDoom.AotBlocks[0x5f784] = function(S)
        -- 0x0005f784 LW
        S.R10 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f788 LW
        S.R11 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005f78c ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005f790 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f794 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f798 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5f810 else S.pc = 0x5f79c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f784] = 6

EsoDoom.AotBlocks[0x5f79c] = function(S)
        -- 0x0005f79c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x0005f7a0 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60440 else S.pc = 0x5f7a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f79c] = 2

EsoDoom.AotBlocks[0x5f7a4] = function(S)
        -- 0x0005f7a4 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005f7a8 BEQ
        if S.R11 == S.R0 then S.pc = 0x5f818 else S.pc = 0x5f7ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7a4] = 2

EsoDoom.AotBlocks[0x5f7ac] = function(S)
        -- 0x0005f7ac ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f7b0 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f7b4 ADDI
        S.R11 = BitAnd((S.R2 + (67)), 0xFFFFFFFF)
        -- 0x0005f7b8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005f7bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f7c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f7c4 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f7c8 SW
        S.mem[(S.R27 + (4))] = S.R15
        -- 0x0005f7cc SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f7d0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f7d4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f7d8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f7dc BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f9f0 else S.pc = 0x5f7e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7ac] = 13

EsoDoom.AotBlocks[0x5f7b4] = function(S)
        -- 0x0005f7b4 ADDI
        S.R11 = BitAnd((S.R2 + (67)), 0xFFFFFFFF)
        -- 0x0005f7b8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005f7bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f7c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f7c4 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f7c8 SW
        S.mem[(S.R27 + (4))] = S.R15
        -- 0x0005f7cc SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f7d0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f7d4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f7d8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f7dc BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f9f0 else S.pc = 0x5f7e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7b4] = 11

EsoDoom.AotBlocks[0x5f7e0] = function(S)
        -- 0x0005f7e0 BEQ
        if S.R30 == S.R0 then S.pc = 0x5f810 else S.pc = 0x5f7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7e0] = 1

EsoDoom.AotBlocks[0x5f7e4] = function(S)
        -- 0x0005f7e4 ADDI
        S.R11 = BitAnd((S.R2 + (68)), 0xFFFFFFFF)
        -- 0x0005f7e8 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f7ec ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005f7f0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005f7f4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f7f8 SW
        S.mem[(S.R27 + (4))] = S.R11
        -- 0x0005f7fc SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f800 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f804 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f808 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f80c BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60394 else S.pc = 0x5f810 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7e4] = 11

EsoDoom.AotBlocks[0x5f810] = function(S)
        -- 0x0005f810 ADDI
        S.R11 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005f814 BEQ
        if S.R31 == S.R11 then S.pc = 0x60080 else S.pc = 0x5f818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f810] = 2

EsoDoom.AotBlocks[0x5f818] = function(S)
        -- 0x0005f818 SUB
        S.R22 = BitAnd((S.R13 - S.R29), 0xFFFFFFFF)
        -- 0x0005f81c BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x601bc else S.pc = 0x5f820 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f818] = 2

EsoDoom.AotBlocks[0x5f820] = function(S)
        -- 0x0005f820 ADD
        S.R12 = BitAnd((S.R29 + S.R12), 0xFFFFFFFF)
        -- 0x0005f824 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f828 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f82c SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f830 SW
        S.mem[(S.R27 + (0))] = S.R28
        -- 0x0005f834 SW
        S.mem[(S.R27 + (4))] = S.R29
        -- 0x0005f838 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f83c ADDI
        S.R15 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f840 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x602d8 else S.pc = 0x5f844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f820] = 9

EsoDoom.AotBlocks[0x5f844] = function(S)
        -- 0x0005f844 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0005f848 BEQ
        if S.R6 == S.R0 then S.pc = 0x5f854 else S.pc = 0x5f84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f844] = 2

EsoDoom.AotBlocks[0x5f84c] = function(S)
        -- 0x0005f84c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x0005f850 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fa4c else S.pc = 0x5f854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f84c] = 2

EsoDoom.AotBlocks[0x5f854] = function(S)
        -- 0x0005f854 BGE
        do local a = S.R17; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f85c else S.pc = 0x5f858 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f854] = 1

EsoDoom.AotBlocks[0x5f858] = function(S)
        -- 0x0005f858 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f85c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f860 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0005f864 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005f868 BNE
        if S.R12 ~= S.R0 then S.pc = 0x60308 else S.pc = 0x5f86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f858] = 5

EsoDoom.AotBlocks[0x5f85c] = function(S)
        -- 0x0005f85c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f860 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0005f864 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005f868 BNE
        if S.R12 ~= S.R0 then S.pc = 0x60308 else S.pc = 0x5f86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f85c] = 4

EsoDoom.AotBlocks[0x5f86c] = function(S)
        -- 0x0005f86c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f870 SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f874 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f884 else S.pc = 0x5f878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f86c] = 3

EsoDoom.AotBlocks[0x5f878] = function(S)
        -- 0x0005f878 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f87c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f880 JAL
        S.R1 = 0x5f884
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f878] = 3

EsoDoom.AotBlocks[0x5f884] = function(S)
        -- 0x0005f884 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005f888 JAL
        S.pc = 0x5f6a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f884] = 2

EsoDoom.AotBlocks[0x5f88c] = function(S)
        -- 0x0005f88c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f890 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f894 JAL
        S.R1 = 0x5f898
        S.pc = 0x53654
        return
end
EsoDoom.AotBlockInsnCounts[0x5f88c] = 3

EsoDoom.AotBlocks[0x5f898] = function(S)
        -- 0x0005f898 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f8a0 else S.pc = 0x5f89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f898] = 1

EsoDoom.AotBlocks[0x5f89c] = function(S)
        -- 0x0005f89c JAL
        S.pc = 0x60dac
        return
end
EsoDoom.AotBlockInsnCounts[0x5f89c] = 1

EsoDoom.AotBlocks[0x5f8a0] = function(S)
        -- 0x0005f8a0 LH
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
        -- 0x0005f8a4 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005f8a8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0005f8ac BNE
        if S.R14 ~= S.R13 then S.pc = 0x5f640 else S.pc = 0x5f8b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8a0] = 4

EsoDoom.AotBlocks[0x5f8b0] = function(S)
        -- 0x0005f8b0 LH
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
        -- 0x0005f8b4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f640 else S.pc = 0x5f8b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8b0] = 2

EsoDoom.AotBlocks[0x5f8b8] = function(S)
        -- 0x0005f8b8 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005f8bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005f8c0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5f8d0 else S.pc = 0x5f8c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8b8] = 3

EsoDoom.AotBlocks[0x5f8c4] = function(S)
        -- 0x0005f8c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005f8c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5f8d0 else S.pc = 0x5f8cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8c4] = 2

EsoDoom.AotBlocks[0x5f8cc] = function(S)
        -- 0x0005f8cc JAL
        S.pc = 0x60c68
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8cc] = 1

EsoDoom.AotBlocks[0x5f8d0] = function(S)
        -- 0x0005f8d0 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005f8d4 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f8d8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f8dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f8e0 JAL
        S.R1 = 0x5f8e4
        S.pc = 0x60df8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8d0] = 5

EsoDoom.AotBlocks[0x5f8e4] = function(S)
        -- 0x0005f8e4 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x0005f8e8 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0005f8ec SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005f8f0 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f8f4 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x0005f8f8 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x0005f8fc LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0005f900 ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x0005f904 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8e4] = 9

EsoDoom.AotBlocks[0x5f980] = function(S)
        -- 0x0005f980 LW
        S.R15 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f984 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f988 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f990 else S.pc = 0x5f98c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f980] = 3

EsoDoom.AotBlocks[0x5f98c] = function(S)
        -- 0x0005f98c JAL
        S.pc = 0x60d0c
        return
end
EsoDoom.AotBlockInsnCounts[0x5f98c] = 1

EsoDoom.AotBlocks[0x5f990] = function(S)
        -- 0x0005f990 LH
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
        -- 0x0005f994 SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f998 JAL
        S.pc = 0x60338
        return
end
EsoDoom.AotBlockInsnCounts[0x5f990] = 3

EsoDoom.AotBlocks[0x5f9bc] = function(S)
        -- 0x0005f9bc ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005f9c0 BEQ
        if S.R13 == S.R0 then S.pc = 0x5fccc else S.pc = 0x5f9c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9bc] = 2

EsoDoom.AotBlocks[0x5f9c4] = function(S)
        -- 0x0005f9c4 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005f9c8 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f5f8 else S.pc = 0x5f9cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9c4] = 2

EsoDoom.AotBlocks[0x5f9cc] = function(S)
        -- 0x0005f9cc SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f9d0 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f624 else S.pc = 0x5f9d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9cc] = 2

EsoDoom.AotBlocks[0x5f9d4] = function(S)
        -- 0x0005f9d4 LHU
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
        -- 0x0005f9d8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005f9dc BEQ
        if S.R15 == S.R0 then S.pc = 0x5f9e4 else S.pc = 0x5f9e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9d4] = 3

EsoDoom.AotBlocks[0x5f9e0] = function(S)
        -- 0x0005f9e0 JAL
        S.pc = 0x60d48
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9e0] = 1

EsoDoom.AotBlocks[0x5f9e4] = function(S)
        -- 0x0005f9e4 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x0005f9e8 JAL
        S.R1 = 0x5f9ec
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9e4] = 2

EsoDoom.AotBlocks[0x5f9ec] = function(S)
        -- 0x0005f9ec JAL
        S.pc = 0x60d48
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9ec] = 1

EsoDoom.AotBlocks[0x5f9f0] = function(S)
        -- 0x0005f9f0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f9f4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005f9f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f9fc SW
        S.mem[(S.R2 + (60))] = S.R29
        -- 0x0005fa00 SW
        S.mem[(S.R2 + (56))] = S.R13
        -- 0x0005fa04 SW
        S.mem[(S.R2 + (52))] = S.R6
        -- 0x0005fa08 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005fa0c SW
        S.mem[(S.R2 + (32))] = S.R31
        -- 0x0005fa10 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x0005fa14 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fa18 JAL
        S.R1 = 0x5fa1c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f9f0] = 11

EsoDoom.AotBlocks[0x5fa1c] = function(S)
        -- 0x0005fa1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x5fa20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa1c] = 1

EsoDoom.AotBlocks[0x5fa20] = function(S)
        -- 0x0005fa20 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fa24 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fa28 LW
        S.R29 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005fa2c LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005fa30 LW
        S.R6 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005fa34 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005fa38 LW
        S.R31 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005fa3c LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005fa40 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fa44 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005fa48 JAL
        S.pc = 0x5f7e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa20] = 11

EsoDoom.AotBlocks[0x5fa4c] = function(S)
        -- 0x0005fa4c ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005fa50 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fa54 AUIPC
        S.R31 = 0x480a54
        -- 0x0005fa58 ADDI
        S.R31 = BitAnd((S.R31 + (-1116)), 0xFFFFFFFF)
        -- 0x0005fa5c BGE
        do local a = S.R13; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fae0 else S.pc = 0x5fa60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa4c] = 5

EsoDoom.AotBlocks[0x5fa60] = function(S)
        -- 0x0005fa60 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005fa64 ADDI
        S.R27 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fa68 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005fa6c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fa70 AUIPC
        S.R20 = 0x480a70
        -- 0x0005fa74 ADDI
        S.R20 = BitAnd((S.R20 + (-1144)), 0xFFFFFFFF)
        -- 0x0005fa78 JAL
        S.pc = 0x5fa84
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa60] = 7

EsoDoom.AotBlocks[0x5fa7c] = function(S)
        -- 0x0005fa7c ADDI
        S.R24 = BitAnd((S.R24 + (-16)), 0xFFFFFFFF)
        -- 0x0005fa80 BGE
        do local a = S.R13; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fad0 else S.pc = 0x5fa84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa7c] = 2

EsoDoom.AotBlocks[0x5fa84] = function(S)
        -- 0x0005fa84 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005fa88 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fa8c SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x0005fa90 SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x0005fa94 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fa98 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fa9c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005faa0 BGE
        do local a = S.R27; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fa7c else S.pc = 0x5faa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa84] = 8

EsoDoom.AotBlocks[0x5faa4] = function(S)
        -- 0x0005faa4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005faa8 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005faac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005fab0 JAL
        S.R1 = 0x5fab4
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5faa4] = 4

EsoDoom.AotBlocks[0x5fab4] = function(S)
        -- 0x0005fab4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x5fab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fab4] = 1

EsoDoom.AotBlocks[0x5fab8] = function(S)
        -- 0x0005fab8 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005fabc ADDI
        S.R24 = BitAnd((S.R24 + (-16)), 0xFFFFFFFF)
        -- 0x0005fac0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fac4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fac8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005facc BLT
        do local a = S.R13; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fa84 else S.pc = 0x5fad0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fab8] = 6

EsoDoom.AotBlocks[0x5fad0] = function(S)
        -- 0x0005fad0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fad4 ADDI
        S.R31 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005fad8 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005fadc ADDI
        S.R22 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005fae0 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x0005fae4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fae8 SW
        S.mem[(S.R15 + (0))] = S.R31
        -- 0x0005faec SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005faf0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005faf4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005faf8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fafc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f854 else S.pc = 0x5fb00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fad0] = 12

EsoDoom.AotBlocks[0x5fae0] = function(S)
        -- 0x0005fae0 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x0005fae4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fae8 SW
        S.mem[(S.R15 + (0))] = S.R31
        -- 0x0005faec SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005faf0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005faf4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005faf8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fafc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f854 else S.pc = 0x5fb00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fae0] = 8

EsoDoom.AotBlocks[0x5fb00] = function(S)
        -- 0x0005fb00 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fb04 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005fb08 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005fb0c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fb10 JAL
        S.R1 = 0x5fb14
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb00] = 5

EsoDoom.AotBlocks[0x5fb14] = function(S)
        -- 0x0005fb14 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x5fb18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb14] = 1

EsoDoom.AotBlocks[0x5fb18] = function(S)
        -- 0x0005fb18 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fb1c LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fb20 JAL
        S.pc = 0x5f854
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb18] = 3

EsoDoom.AotBlocks[0x5fb98] = function(S)
        -- 0x0005fb98 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fb9c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fba0 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005fba4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005fba8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005fbac BEQ
        if S.R31 == S.R0 then S.pc = 0x5f79c else S.pc = 0x5fbb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb98] = 6

EsoDoom.AotBlocks[0x5fbb0] = function(S)
        -- 0x0005fbb0 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fbb4 JAL
        S.pc = 0x5f7b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbb0] = 2

EsoDoom.AotBlocks[0x5fccc] = function(S)
        -- 0x0005fccc LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x0005fcd0 JAL
        S.R1 = 0x5fcd4
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5fccc] = 2

EsoDoom.AotBlocks[0x5fcd4] = function(S)
        -- 0x0005fcd4 LH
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
        -- 0x0005fcd8 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005fcdc SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005fce0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f614 else S.pc = 0x5fce4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fcd4] = 4

EsoDoom.AotBlocks[0x5fce4] = function(S)
        -- 0x0005fce4 JAL
        S.pc = 0x5f5f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5fce4] = 1

EsoDoom.AotBlocks[0x5fd5c] = function(S)
        -- 0x0005fd5c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fd60 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005fd64 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0005fd68 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x5fd5c] = 4

EsoDoom.AotBlocks[0x5fdac] = function(S)
        -- 0x0005fdac ADDI
        S.R12 = BitAnd((S.R26 + (7)), 0xFFFFFFFF)
        -- 0x0005fdb0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffff8)
        -- 0x0005fdb4 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005fdb8 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005fdbc ADDI
        S.R26 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x0005fdc0 SB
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
        -- 0x0005fdc4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffbff)
        -- 0x0005fdc8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x603e8 else S.pc = 0x5fdcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdac] = 8

EsoDoom.AotBlocks[0x5fdc0] = function(S)
        -- 0x0005fdc0 SB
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
        -- 0x0005fdc4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffbff)
        -- 0x0005fdc8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x603e8 else S.pc = 0x5fdcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdc0] = 3

EsoDoom.AotBlocks[0x5fdcc] = function(S)
        -- 0x0005fdcc OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0005fdd0 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffb7f)
        -- 0x0005fdd4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x603e8 else S.pc = 0x5fdd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdcc] = 3

EsoDoom.AotBlocks[0x5fdd8] = function(S)
        -- 0x0005fdd8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x603e8 else S.pc = 0x5fddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdd8] = 1

EsoDoom.AotBlocks[0x5fddc] = function(S)
        -- 0x0005fddc ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x1)
        -- 0x0005fde0 BEQ
        if S.R25 == S.R0 then S.pc = 0x60558 else S.pc = 0x5fde4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fddc] = 2

EsoDoom.AotBlocks[0x5fde4] = function(S)
        -- 0x0005fde4 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005fde8 SB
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
        -- 0x0005fdec ADDI
        S.R29 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005fdf0 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fdf4 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0005fdf8 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x5fde4] = 6

EsoDoom.AotBlocks[0x5ffc8] = function(S)
        -- 0x0005ffc8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x60d9c else S.pc = 0x5ffcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffc8] = 1

EsoDoom.AotBlocks[0x5ffcc] = function(S)
        -- 0x0005ffcc LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005ffd0 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005ffd4 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ffd8 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005ffdc ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0005ffe0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ffe4 ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x0005ffe8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ffec ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005fff0 BEQ
        if S.R31 == S.R0 then S.pc = 0x606ac else S.pc = 0x5fff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffcc] = 10

EsoDoom.AotBlocks[0x5fff4] = function(S)
        -- 0x0005fff4 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fff8 JAL
        S.pc = 0x5f7e4
        return
end
EsoDoom.AotBlockInsnCounts[0x5fff4] = 2

EsoDoom.AotBlocks[0x5fff8] = function(S)
        -- 0x0005fff8 JAL
        S.pc = 0x5f7e4
        return
end
EsoDoom.AotBlockInsnCounts[0x5fff8] = 1

EsoDoom.AotBlocks[0x60000] = function(S)
        -- 0x00060000 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060004 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5fdac else S.pc = 0x60008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60000] = 2

EsoDoom.AotBlocks[0x60004] = function(S)
        -- 0x00060004 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5fdac else S.pc = 0x60008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60004] = 1

EsoDoom.AotBlocks[0x60008] = function(S)
        -- 0x00060008 ANDI
        S.R11 = EsoDoom.BitAnd(S.R25, 0x10)
        -- 0x0006000c LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060010 ADDI
        S.R12 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060014 BNE
        if S.R11 ~= S.R0 then S.pc = 0x605d0 else S.pc = 0x60018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60008] = 4

EsoDoom.AotBlocks[0x6000c] = function(S)
        -- 0x0006000c LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x00060010 ADDI
        S.R12 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060014 BNE
        if S.R11 ~= S.R0 then S.pc = 0x605d0 else S.pc = 0x60018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6000c] = 3

EsoDoom.AotBlocks[0x60010] = function(S)
        -- 0x00060010 ADDI
        S.R12 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060014 BNE
        if S.R11 ~= S.R0 then S.pc = 0x605d0 else S.pc = 0x60018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60010] = 2

EsoDoom.AotBlocks[0x60018] = function(S)
        -- 0x00060018 ANDI
        S.R11 = EsoDoom.BitAnd(S.R25, 0x40)
        -- 0x0006001c BEQ
        if S.R11 == S.R0 then S.pc = 0x60b10 else S.pc = 0x60020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60018] = 2

EsoDoom.AotBlocks[0x60020] = function(S)
        -- 0x00060020 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00060024 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00060028 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006002c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060030 JAL
        S.pc = 0x5fdc0
        return
end
EsoDoom.AotBlockInsnCounts[0x60020] = 5

EsoDoom.AotBlocks[0x60024] = function(S)
        -- 0x00060024 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00060028 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006002c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060030 JAL
        S.pc = 0x5fdc0
        return
end
EsoDoom.AotBlockInsnCounts[0x60024] = 4

EsoDoom.AotBlocks[0x60058] = function(S)
        -- 0x00060058 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x0006005c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060060 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060064 SB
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
        -- 0x00060068 JAL
        S.pc = 0x5f6a4
        return
end
EsoDoom.AotBlockInsnCounts[0x60058] = 5

EsoDoom.AotBlocks[0x60068] = function(S)
        -- 0x00060068 JAL
        S.pc = 0x5f6a4
        return
end
EsoDoom.AotBlockInsnCounts[0x60068] = 1

EsoDoom.AotBlocks[0x6006c] = function(S)
        -- 0x0006006c LBU
        do local a = S.R20 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060070 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00060074 BEQ
        if S.R12 == S.R15 then S.pc = 0x606e4 else S.pc = 0x60078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6006c] = 3

EsoDoom.AotBlocks[0x60078] = function(S)
        -- 0x00060078 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x10), 0xFFFFFFFF)
        -- 0x0006007c JAL
        S.pc = 0x5f708
        return
end
EsoDoom.AotBlockInsnCounts[0x60078] = 2

EsoDoom.AotBlocks[0x60080] = function(S)
        -- 0x00060080 SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x00060084 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f818 else S.pc = 0x60088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60080] = 2

EsoDoom.AotBlocks[0x60088] = function(S)
        -- 0x00060088 ADDI
        S.R31 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006008c AUIPC
        S.R24 = 0x48008c
        -- 0x00060090 ADDI
        S.R24 = BitAnd((S.R24 + (1372)), 0xFFFFFFFF)
        -- 0x00060094 BGE
        do local a = S.R31; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6014c else S.pc = 0x60098 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60088] = 4

EsoDoom.AotBlocks[0x60098] = function(S)
        -- 0x00060098 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006009c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000600a0 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000600a4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000600a8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000600ac SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000600b0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000600b4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000600b8 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x000600bc AUIPC
        S.R22 = 0x4800bc
        -- 0x000600c0 ADDI
        S.R22 = BitAnd((S.R22 + (1324)), 0xFFFFFFFF)
        -- 0x000600c4 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000600c8 JAL
        S.pc = 0x600d4
        return
end
EsoDoom.AotBlockInsnCounts[0x60098] = 13

EsoDoom.AotBlocks[0x6009c] = function(S)
        -- 0x0006009c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000600a0 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000600a4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000600a8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000600ac SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000600b0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000600b4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000600b8 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x000600bc AUIPC
        S.R22 = 0x4800bc
        -- 0x000600c0 ADDI
        S.R22 = BitAnd((S.R22 + (1324)), 0xFFFFFFFF)
        -- 0x000600c4 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000600c8 JAL
        S.pc = 0x600d4
        return
end
EsoDoom.AotBlockInsnCounts[0x6009c] = 12

EsoDoom.AotBlocks[0x600a0] = function(S)
        -- 0x000600a0 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000600a4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000600a8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000600ac SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000600b0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000600b4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000600b8 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x000600bc AUIPC
        S.R22 = 0x4800bc
        -- 0x000600c0 ADDI
        S.R22 = BitAnd((S.R22 + (1324)), 0xFFFFFFFF)
        -- 0x000600c4 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000600c8 JAL
        S.pc = 0x600d4
        return
end
EsoDoom.AotBlockInsnCounts[0x600a0] = 11

EsoDoom.AotBlocks[0x600cc] = function(S)
        -- 0x000600cc ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000600d0 BGE
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60124 else S.pc = 0x600d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x600cc] = 2

EsoDoom.AotBlocks[0x600d4] = function(S)
        -- 0x000600d4 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000600d8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000600dc SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x000600e0 SW
        S.mem[(S.R15 + (4))] = S.R31
        -- 0x000600e4 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000600e8 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000600ec ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000600f0 BGE
        do local a = S.R5; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x600cc else S.pc = 0x600f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x600d4] = 8

EsoDoom.AotBlocks[0x600f4] = function(S)
        -- 0x000600f4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000600f8 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000600fc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060100 JAL
        S.R1 = 0x60104
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x600f4] = 4

EsoDoom.AotBlocks[0x60100] = function(S)
        -- 0x00060100 JAL
        S.R1 = 0x60104
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60100] = 1

EsoDoom.AotBlocks[0x60104] = function(S)
        -- 0x00060104 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x60108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60104] = 1

EsoDoom.AotBlocks[0x60108] = function(S)
        -- 0x00060108 ADDI
        S.R31 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006010c ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060110 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060114 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060118 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0006011c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060120 BLT
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x600d4 else S.pc = 0x60124 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60108] = 7

EsoDoom.AotBlocks[0x6011c] = function(S)
        -- 0x0006011c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060120 BLT
        do local a = S.R31; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x600d4 else S.pc = 0x60124 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6011c] = 2

EsoDoom.AotBlocks[0x60124] = function(S)
        -- 0x00060124 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060128 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006012c LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060130 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060134 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060138 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006013c ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060140 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060144 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060148 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006014c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060150 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060154 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060158 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006015c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060160 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060164 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060168 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006016c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f818 else S.pc = 0x60170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60124] = 19

EsoDoom.AotBlocks[0x60148] = function(S)
        -- 0x00060148 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006014c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060150 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060154 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060158 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006015c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060160 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060164 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060168 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006016c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f818 else S.pc = 0x60170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60148] = 10

EsoDoom.AotBlocks[0x6014c] = function(S)
        -- 0x0006014c ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060150 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060154 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x00060158 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006015c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060160 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060164 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060168 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006016c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f818 else S.pc = 0x60170 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6014c] = 9

EsoDoom.AotBlocks[0x60170] = function(S)
        -- 0x00060170 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060174 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060178 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0006017c SW
        S.mem[(S.R2 + (52))] = S.R29
        -- 0x00060180 SW
        S.mem[(S.R2 + (48))] = S.R13
        -- 0x00060184 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00060188 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0006018c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060190 JAL
        S.R1 = 0x60194
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60170] = 9

EsoDoom.AotBlocks[0x60194] = function(S)
        -- 0x00060194 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x60198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60194] = 1

EsoDoom.AotBlocks[0x60198] = function(S)
        -- 0x00060198 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006019c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000601a0 LW
        S.R29 = S.mem[(S.R2 + (52))] or 0
        -- 0x000601a4 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x000601a8 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x000601ac LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x000601b0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000601b4 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000601b8 JAL
        S.pc = 0x5f818
        return
end
EsoDoom.AotBlockInsnCounts[0x60198] = 9

EsoDoom.AotBlocks[0x6019c] = function(S)
        -- 0x0006019c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000601a0 LW
        S.R29 = S.mem[(S.R2 + (52))] or 0
        -- 0x000601a4 LW
        S.R13 = S.mem[(S.R2 + (48))] or 0
        -- 0x000601a8 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x000601ac LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x000601b0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000601b4 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000601b8 JAL
        S.pc = 0x5f818
        return
end
EsoDoom.AotBlockInsnCounts[0x6019c] = 8

EsoDoom.AotBlocks[0x601bc] = function(S)
        -- 0x000601bc AUIPC
        S.R24 = 0x4801bc
        -- 0x000601c0 ADDI
        S.R24 = BitAnd((S.R24 + (1068)), 0xFFFFFFFF)
        -- 0x000601c4 BGE
        do local a = S.R18; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60270 else S.pc = 0x601c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601bc] = 3

EsoDoom.AotBlocks[0x601c8] = function(S)
        -- 0x000601c8 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000601cc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000601d0 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000601d4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000601d8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000601dc SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000601e0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000601e4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000601e8 AUIPC
        S.R22 = 0x4801e8
        -- 0x000601ec ADDI
        S.R22 = BitAnd((S.R22 + (1024)), 0xFFFFFFFF)
        -- 0x000601f0 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000601f4 JAL
        S.pc = 0x60200
        return
end
EsoDoom.AotBlockInsnCounts[0x601c8] = 12

EsoDoom.AotBlocks[0x601d4] = function(S)
        -- 0x000601d4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000601d8 ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000601dc SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000601e0 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000601e4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000601e8 AUIPC
        S.R22 = 0x4801e8
        -- 0x000601ec ADDI
        S.R22 = BitAnd((S.R22 + (1024)), 0xFFFFFFFF)
        -- 0x000601f0 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000601f4 JAL
        S.pc = 0x60200
        return
end
EsoDoom.AotBlockInsnCounts[0x601d4] = 9

EsoDoom.AotBlocks[0x601e8] = function(S)
        -- 0x000601e8 AUIPC
        S.R22 = 0x4801e8
        -- 0x000601ec ADDI
        S.R22 = BitAnd((S.R22 + (1024)), 0xFFFFFFFF)
        -- 0x000601f0 ADDI
        S.R24 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000601f4 JAL
        S.pc = 0x60200
        return
end
EsoDoom.AotBlockInsnCounts[0x601e8] = 4

EsoDoom.AotBlocks[0x601f8] = function(S)
        -- 0x000601f8 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000601fc BGE
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6024c else S.pc = 0x60200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x601f8] = 2

EsoDoom.AotBlocks[0x60200] = function(S)
        -- 0x00060200 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00060204 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060208 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R15 + (4))] = S.R18
        -- 0x00060210 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060214 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060218 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x601f8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60200] = 8

EsoDoom.AotBlocks[0x60208] = function(S)
        -- 0x00060208 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x0006020c SW
        S.mem[(S.R15 + (4))] = S.R18
        -- 0x00060210 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060214 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060218 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0006021c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x601f8 else S.pc = 0x60220 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60208] = 6

EsoDoom.AotBlocks[0x60220] = function(S)
        -- 0x00060220 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060224 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060228 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0006022c JAL
        S.R1 = 0x60230
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60220] = 4

EsoDoom.AotBlocks[0x60230] = function(S)
        -- 0x00060230 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x60234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60230] = 1

EsoDoom.AotBlocks[0x60234] = function(S)
        -- 0x00060234 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060238 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0006023c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060240 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060244 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060248 BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60200 else S.pc = 0x6024c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60234] = 6

EsoDoom.AotBlocks[0x6024c] = function(S)
        -- 0x0006024c LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060250 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060254 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060258 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0006025c ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060260 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060264 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060268 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006026c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060270 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060274 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060278 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006027c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060280 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060284 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060288 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006028c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060290 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f820 else S.pc = 0x60294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6024c] = 18

EsoDoom.AotBlocks[0x60254] = function(S)
        -- 0x00060254 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060258 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0006025c ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060260 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060264 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060268 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006026c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060270 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060274 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060278 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006027c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060280 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060284 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060288 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006028c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060290 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f820 else S.pc = 0x60294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60254] = 16

EsoDoom.AotBlocks[0x60258] = function(S)
        -- 0x00060258 ADDI
        S.R29 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0006025c ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060260 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060264 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060268 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0006026c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060270 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060274 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060278 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006027c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060280 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060284 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060288 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006028c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060290 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f820 else S.pc = 0x60294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60258] = 15

EsoDoom.AotBlocks[0x60270] = function(S)
        -- 0x00060270 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00060274 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00060278 SW
        S.mem[(S.R27 + (0))] = S.R24
        -- 0x0006027c SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x00060280 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060284 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060288 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0006028c ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x00060290 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f820 else S.pc = 0x60294 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60270] = 9

EsoDoom.AotBlocks[0x60294] = function(S)
        -- 0x00060294 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060298 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006029c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000602a0 SW
        S.mem[(S.R2 + (48))] = S.R29
        -- 0x000602a4 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x000602a8 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x000602ac SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000602b0 JAL
        S.R1 = 0x602b4
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60294] = 8

EsoDoom.AotBlocks[0x602b4] = function(S)
        -- 0x000602b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x602b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x602b4] = 1

EsoDoom.AotBlocks[0x602b8] = function(S)
        -- 0x000602b8 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000602bc LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000602c0 LW
        S.R29 = S.mem[(S.R2 + (48))] or 0
        -- 0x000602c4 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x000602c8 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x000602cc LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000602d0 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000602d4 JAL
        S.pc = 0x5f820
        return
end
EsoDoom.AotBlockInsnCounts[0x602b8] = 8

EsoDoom.AotBlocks[0x602d8] = function(S)
        -- 0x000602d8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000602dc ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000602e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000602e4 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x000602e8 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000602ec JAL
        S.R1 = 0x602f0
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x602d8] = 6

EsoDoom.AotBlocks[0x602f0] = function(S)
        -- 0x000602f0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x602f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x602f0] = 1

EsoDoom.AotBlocks[0x602f4] = function(S)
        -- 0x000602f4 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000602f8 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x000602fc LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060300 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060304 JAL
        S.pc = 0x5f844
        return
end
EsoDoom.AotBlockInsnCounts[0x602f4] = 5

EsoDoom.AotBlocks[0x60308] = function(S)
        -- 0x00060308 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006030c ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060310 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060314 JAL
        S.R1 = 0x60318
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60308] = 4

EsoDoom.AotBlocks[0x60318] = function(S)
        -- 0x00060318 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f86c else S.pc = 0x6031c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60318] = 1

EsoDoom.AotBlocks[0x6031c] = function(S)
        -- 0x0006031c LW
        S.R24 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060320 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060324 BEQ
        if S.R24 == S.R0 then S.pc = 0x60334 else S.pc = 0x60328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6031c] = 3

EsoDoom.AotBlocks[0x60324] = function(S)
        -- 0x00060324 BEQ
        if S.R24 == S.R0 then S.pc = 0x60334 else S.pc = 0x60328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60324] = 1

EsoDoom.AotBlocks[0x60328] = function(S)
        -- 0x00060328 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0006032c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060330 JAL
        S.R1 = 0x60334
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x60328] = 3

EsoDoom.AotBlocks[0x60334] = function(S)
        -- 0x00060334 LH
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
        -- 0x00060338 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0006033c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060340 BNE
        if S.R14 ~= S.R0 then S.pc = 0x6034c else S.pc = 0x60344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60334] = 4

EsoDoom.AotBlocks[0x60338] = function(S)
        -- 0x00060338 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0006033c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060340 BNE
        if S.R14 ~= S.R0 then S.pc = 0x6034c else S.pc = 0x60344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60338] = 3

EsoDoom.AotBlocks[0x60344] = function(S)
        -- 0x00060344 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00060348 BEQ
        if S.R14 == S.R0 then S.pc = 0x60ac0 else S.pc = 0x6034c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60344] = 2

EsoDoom.AotBlocks[0x6034c] = function(S)
        -- 0x0006034c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00060350 BNE
        if S.R15 ~= S.R0 then S.pc = 0x60d28 else S.pc = 0x60354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6034c] = 2

EsoDoom.AotBlocks[0x60354] = function(S)
        -- 0x00060354 LW
        S.R9 = S.mem[(S.R2 + (324))] or 0
        -- 0x00060358 LW
        S.R18 = S.mem[(S.R2 + (320))] or 0
        -- 0x0006035c LW
        S.R19 = S.mem[(S.R2 + (316))] or 0
        -- 0x00060360 LW
        S.R21 = S.mem[(S.R2 + (308))] or 0
        -- 0x00060364 LW
        S.R23 = S.mem[(S.R2 + (300))] or 0
        -- 0x00060368 LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x0006036c LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060370 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060374 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060378 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006037c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060380 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060384 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060388 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006038c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60354] = 16

EsoDoom.AotBlocks[0x60368] = function(S)
        -- 0x00060368 LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x0006036c LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060370 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060374 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060378 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006037c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060380 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060384 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060388 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006038c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60368] = 11

EsoDoom.AotBlocks[0x60374] = function(S)
        -- 0x00060374 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x00060378 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0006037c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060380 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x00060384 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x00060388 LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0006038c ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x00060390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60374] = 8

EsoDoom.AotBlocks[0x60394] = function(S)
        -- 0x00060394 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060398 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0006039c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000603a0 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x000603a4 SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x000603a8 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x000603ac SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x000603b0 SW
        S.mem[(S.R2 + (28))] = S.R31
        -- 0x000603b4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x000603b8 JAL
        S.R1 = 0x603bc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60394] = 10

EsoDoom.AotBlocks[0x603bc] = function(S)
        -- 0x000603bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x603c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603bc] = 1

EsoDoom.AotBlocks[0x603c0] = function(S)
        -- 0x000603c0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000603c4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000603c8 LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x000603cc LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x000603d0 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x000603d4 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x000603d8 LW
        S.R31 = S.mem[(S.R2 + (28))] or 0
        -- 0x000603dc LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000603e0 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000603e4 JAL
        S.pc = 0x5f810
        return
end
EsoDoom.AotBlockInsnCounts[0x603c0] = 10

EsoDoom.AotBlocks[0x603e8] = function(S)
        -- 0x000603e8 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x000603ec SLLI
        S.R15 = BitAnd((S.R11 * 536870912), 0xFFFFFFFF)
        -- 0x000603f0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x7)
        -- 0x000603f4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000603f8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000603fc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00060400 ADDI
        S.R12 = BitAnd((S.R12 + (48)), 0xFFFFFFFF)
        -- 0x00060404 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x00060408 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0006040c SB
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
        -- 0x00060410 ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060414 BNE
        if S.R15 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603e8] = 12

EsoDoom.AotBlocks[0x603ec] = function(S)
        -- 0x000603ec SLLI
        S.R15 = BitAnd((S.R11 * 536870912), 0xFFFFFFFF)
        -- 0x000603f0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x7)
        -- 0x000603f4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000603f8 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000603fc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00060400 ADDI
        S.R12 = BitAnd((S.R12 + (48)), 0xFFFFFFFF)
        -- 0x00060404 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 3), 0xFFFFFFFF)
        -- 0x00060408 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0006040c SB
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
        -- 0x00060410 ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060414 BNE
        if S.R15 ~= S.R0 then S.pc = 0x603ec else S.pc = 0x60418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x603ec] = 11

EsoDoom.AotBlocks[0x60418] = function(S)
        -- 0x00060418 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006041c BEQ
        if S.R12 == S.R0 then S.pc = 0x60428 else S.pc = 0x60420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60418] = 2

EsoDoom.AotBlocks[0x60420] = function(S)
        -- 0x00060420 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00060424 BNE
        if S.R14 ~= S.R0 then S.pc = 0x605f8 else S.pc = 0x60428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60420] = 2

EsoDoom.AotBlocks[0x60428] = function(S)
        -- 0x00060428 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006042c SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060430 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060434 BLT
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x605c4 else S.pc = 0x60438 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60428] = 4

EsoDoom.AotBlocks[0x60438] = function(S)
        -- 0x00060438 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006043c JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x60438] = 2

EsoDoom.AotBlocks[0x60440] = function(S)
        -- 0x00060440 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060444 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00060448 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006044c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060450 AUIPC
        S.R31 = 0x480450
        -- 0x00060454 ADDI
        S.R31 = BitAnd((S.R31 + (424)), 0xFFFFFFFF)
        -- 0x00060458 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60514 else S.pc = 0x6045c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60440] = 7

EsoDoom.AotBlocks[0x60444] = function(S)
        -- 0x00060444 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00060448 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006044c ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060450 AUIPC
        S.R31 = 0x480450
        -- 0x00060454 ADDI
        S.R31 = BitAnd((S.R31 + (424)), 0xFFFFFFFF)
        -- 0x00060458 BGE
        do local a = S.R5; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60514 else S.pc = 0x6045c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60444] = 6

EsoDoom.AotBlocks[0x6045c] = function(S)
        -- 0x0006045c ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060460 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060464 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00060468 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0006046c ADDI
        S.R26 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060470 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x00060474 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060478 SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x0006047c SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060480 SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060484 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060488 AUIPC
        S.R22 = 0x480488
        -- 0x0006048c ADDI
        S.R22 = BitAnd((S.R22 + (368)), 0xFFFFFFFF)
        -- 0x00060490 JAL
        S.pc = 0x6049c
        return
end
EsoDoom.AotBlockInsnCounts[0x6045c] = 14

EsoDoom.AotBlocks[0x60490] = function(S)
        -- 0x00060490 JAL
        S.pc = 0x6049c
        return
end
EsoDoom.AotBlockInsnCounts[0x60490] = 1

EsoDoom.AotBlocks[0x60494] = function(S)
        -- 0x00060494 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x00060498 BGE
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x604e8 else S.pc = 0x6049c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60494] = 2

EsoDoom.AotBlocks[0x6049c] = function(S)
        -- 0x0006049c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000604a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000604a4 SW
        S.mem[(S.R15 + (0))] = S.R22
        -- 0x000604a8 SW
        S.mem[(S.R15 + (4))] = S.R5
        -- 0x000604ac SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x000604b0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x000604b4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000604b8 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60494 else S.pc = 0x604bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6049c] = 8

EsoDoom.AotBlocks[0x604bc] = function(S)
        -- 0x000604bc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000604c0 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000604c4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000604c8 JAL
        S.R1 = 0x604cc
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x604bc] = 4

EsoDoom.AotBlocks[0x604cc] = function(S)
        -- 0x000604cc BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x604d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x604cc] = 1

EsoDoom.AotBlocks[0x604d0] = function(S)
        -- 0x000604d0 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000604d4 ADDI
        S.R20 = BitAnd((S.R20 + (-16)), 0xFFFFFFFF)
        -- 0x000604d8 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x000604dc LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x000604e0 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000604e4 BLT
        do local a = S.R5; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6049c else S.pc = 0x604e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x604d0] = 6

EsoDoom.AotBlocks[0x604e8] = function(S)
        -- 0x000604e8 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x000604ec LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x000604f0 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x000604f4 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x000604f8 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x000604fc LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x00060500 ADDI
        S.R31 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060504 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060508 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0006050c ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060510 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060514 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x00060518 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0006051c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060520 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060524 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x00060528 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006052c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060530 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60a0c else S.pc = 0x60534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x604e8] = 19

EsoDoom.AotBlocks[0x60500] = function(S)
        -- 0x00060500 ADDI
        S.R31 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00060504 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060508 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0006050c ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060510 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060514 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x00060518 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0006051c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060520 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060524 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x00060528 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006052c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060530 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60a0c else S.pc = 0x60534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60500] = 13

EsoDoom.AotBlocks[0x60508] = function(S)
        -- 0x00060508 ADDI
        S.R20 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0006050c ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00060510 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060514 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x00060518 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0006051c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060520 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060524 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x00060528 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006052c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060530 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60a0c else S.pc = 0x60534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60508] = 11

EsoDoom.AotBlocks[0x60514] = function(S)
        -- 0x00060514 ADD
        S.R12 = BitAnd((S.R22 + S.R12), 0xFFFFFFFF)
        -- 0x00060518 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0006051c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x00060520 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x00060524 SW
        S.mem[(S.R27 + (0))] = S.R31
        -- 0x00060528 SW
        S.mem[(S.R27 + (4))] = S.R22
        -- 0x0006052c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00060530 BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60a0c else S.pc = 0x60534 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60514] = 8

EsoDoom.AotBlocks[0x60534] = function(S)
        -- 0x00060534 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060538 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0006053c BNE
        if S.R11 ~= S.R0 then S.pc = 0x6058c else S.pc = 0x60540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60534] = 3

EsoDoom.AotBlocks[0x60540] = function(S)
        -- 0x00060540 BEQ
        if S.R30 == S.R0 then S.pc = 0x5f818 else S.pc = 0x60544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60540] = 1

EsoDoom.AotBlocks[0x60544] = function(S)
        -- 0x00060544 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060548 JAL
        S.pc = 0x5f7e4
        return
end
EsoDoom.AotBlockInsnCounts[0x60544] = 2

EsoDoom.AotBlocks[0x60558] = function(S)
        -- 0x00060558 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006055c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060560 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060564 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060568 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x60558] = 5

EsoDoom.AotBlocks[0x60568] = function(S)
        -- 0x00060568 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x60568] = 1

EsoDoom.AotBlocks[0x6056c] = function(S)
        -- 0x0006056c ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00060570 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060574 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00060578 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0006057c JAL
        S.pc = 0x5fb98
        return
end
EsoDoom.AotBlockInsnCounts[0x6056c] = 5

EsoDoom.AotBlocks[0x60580] = function(S)
        -- 0x00060580 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00060584 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f624 else S.pc = 0x60588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60580] = 2

EsoDoom.AotBlocks[0x60588] = function(S)
        -- 0x00060588 JAL
        S.pc = 0x60d48
        return
end
EsoDoom.AotBlockInsnCounts[0x60588] = 1

EsoDoom.AotBlocks[0x6058c] = function(S)
        -- 0x0006058c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060590 JAL
        S.pc = 0x5f7b4
        return
end
EsoDoom.AotBlockInsnCounts[0x6058c] = 2

EsoDoom.AotBlocks[0x605c4] = function(S)
        -- 0x000605c4 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000605c8 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000605cc JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x605c4] = 3

EsoDoom.AotBlocks[0x605d0] = function(S)
        -- 0x000605d0 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x000605d4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000605d8 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000605dc JAL
        S.pc = 0x5fdc0
        return
end
EsoDoom.AotBlockInsnCounts[0x605d0] = 4

EsoDoom.AotBlocks[0x605f8] = function(S)
        -- 0x000605f8 ADDI
        S.R14 = BitAnd((S.R29 + (-2)), 0xFFFFFFFF)
        -- 0x000605fc ADDI
        S.R12 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00060600 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060604 SUB
        S.R29 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00060608 SB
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
        -- 0x0006060c ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060610 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60618 else S.pc = 0x60614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x605f8] = 7

EsoDoom.AotBlocks[0x60600] = function(S)
        -- 0x00060600 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060604 SUB
        S.R29 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00060608 SB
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
        -- 0x0006060c ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060610 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60618 else S.pc = 0x60614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60600] = 5

EsoDoom.AotBlocks[0x60608] = function(S)
        -- 0x00060608 SB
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
        -- 0x0006060c ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060610 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60618 else S.pc = 0x60614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60608] = 3

EsoDoom.AotBlocks[0x60610] = function(S)
        -- 0x00060610 BGE
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60618 else S.pc = 0x60614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60610] = 1

EsoDoom.AotBlocks[0x60614] = function(S)
        -- 0x00060614 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060618 ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006061c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060620 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x60614] = 4

EsoDoom.AotBlocks[0x60618] = function(S)
        -- 0x00060618 ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006061c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060620 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x60618] = 3

EsoDoom.AotBlocks[0x6062c] = function(S)
        -- 0x0006062c BEQ
        if S.R14 == S.R0 then S.pc = 0x5fd5c else S.pc = 0x60630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6062c] = 1

EsoDoom.AotBlocks[0x60630] = function(S)
        -- 0x00060630 JAL
        S.pc = 0x6056c
        return
end
EsoDoom.AotBlockInsnCounts[0x60630] = 1

EsoDoom.AotBlocks[0x60648] = function(S)
        -- 0x00060648 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006064c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060650 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060654 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060658 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006065c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060660 SB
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
        -- 0x00060664 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060668 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006066c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060670 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060674 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6064c else S.pc = 0x60678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60648] = 12

EsoDoom.AotBlocks[0x6064c] = function(S)
        -- 0x0006064c ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00060650 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00060654 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060658 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006065c ADDI
        S.R28 = BitAnd((S.R28 + (-1)), 0xFFFFFFFF)
        -- 0x00060660 SB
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
        -- 0x00060664 SLLI
        S.R15 = BitAnd((S.R11 * 268435456), 0xFFFFFFFF)
        -- 0x00060668 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006066c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060670 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060674 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6064c else S.pc = 0x60678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6064c] = 11

EsoDoom.AotBlocks[0x6066c] = function(S)
        -- 0x0006066c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 4), 0xFFFFFFFF)
        -- 0x00060670 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060674 BNE
        if S.R15 ~= S.R0 then S.pc = 0x6064c else S.pc = 0x60678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6066c] = 3

EsoDoom.AotBlocks[0x60678] = function(S)
        -- 0x00060678 ADDI
        S.R15 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0006067c SUB
        S.R29 = BitAnd((S.R15 - S.R28), 0xFFFFFFFF)
        -- 0x00060680 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060684 BGE
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6068c else S.pc = 0x60688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60678] = 4

EsoDoom.AotBlocks[0x60680] = function(S)
        -- 0x00060680 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00060684 BGE
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6068c else S.pc = 0x60688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60680] = 2

EsoDoom.AotBlocks[0x60688] = function(S)
        -- 0x00060688 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006068c BEQ
        if S.R30 == S.R0 then S.pc = 0x6075c else S.pc = 0x60690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60688] = 2

EsoDoom.AotBlocks[0x6068c] = function(S)
        -- 0x0006068c BEQ
        if S.R30 == S.R0 then S.pc = 0x6075c else S.pc = 0x60690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6068c] = 1

EsoDoom.AotBlocks[0x60690] = function(S)
        -- 0x00060690 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060694 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060698 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0006069c ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x000606a0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000606a4 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000606a8 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5fff4 else S.pc = 0x606ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x60690] = 7

EsoDoom.AotBlocks[0x606ac] = function(S)
        -- 0x000606ac SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x000606b0 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000606b4 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f7e4 else S.pc = 0x606b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x606ac] = 3

EsoDoom.AotBlocks[0x606b8] = function(S)
        -- 0x000606b8 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000606bc JAL
        S.pc = 0x60444
        return
end
EsoDoom.AotBlockInsnCounts[0x606b8] = 2

EsoDoom.AotBlocks[0x606e4] = function(S)
        -- 0x000606e4 LBU
        do local a = S.R20 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000606e8 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x20), 0xFFFFFFFF)
        -- 0x000606ec ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000606f0 JAL
        S.pc = 0x5f708
        return
end
EsoDoom.AotBlockInsnCounts[0x606e4] = 4

EsoDoom.AotBlocks[0x60708] = function(S)
        -- 0x00060708 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0006070c AUIPC
        S.R10 = 0x6a70c
        -- 0x00060710 ADDI
        S.R10 = BitAnd((S.R10 + (92)), 0xFFFFFFFF)
        -- 0x00060714 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x20)
        -- 0x00060718 BEQ
        if S.R14 == S.R0 then S.pc = 0x609c8 else S.pc = 0x6071c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60708] = 5

EsoDoom.AotBlocks[0x6071c] = function(S)
        -- 0x0006071c ADDI
        S.R11 = BitAnd((S.R26 + (7)), 0xFFFFFFFF)
        -- 0x00060720 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffff8)
        -- 0x00060724 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x00060728 ADDI
        S.R26 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0006072c LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x00060730 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00060734 OR
        S.R29 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060738 BEQ
        if S.R28 == S.R0 then S.pc = 0x60740 else S.pc = 0x6073c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6071c] = 8

EsoDoom.AotBlocks[0x60730] = function(S)
        -- 0x00060730 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00060734 OR
        S.R29 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00060738 BEQ
        if S.R28 == S.R0 then S.pc = 0x60740 else S.pc = 0x6073c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60730] = 3

EsoDoom.AotBlocks[0x6073c] = function(S)
        -- 0x0006073c BNE
        if S.R29 ~= S.R0 then S.pc = 0x60a78 else S.pc = 0x60740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6073c] = 1

EsoDoom.AotBlocks[0x60740] = function(S)
        -- 0x00060740 SB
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
        -- 0x00060744 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60a00 else S.pc = 0x60748 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60740] = 2

EsoDoom.AotBlocks[0x60748] = function(S)
        -- 0x00060748 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x0006074c BNE
        if S.R13 ~= S.R0 then S.pc = 0x60d88 else S.pc = 0x60750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60748] = 2

EsoDoom.AotBlocks[0x60750] = function(S)
        -- 0x00060750 BNE
        if S.R29 ~= S.R0 then S.pc = 0x60d88 else S.pc = 0x60754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60750] = 1

EsoDoom.AotBlocks[0x60754] = function(S)
        -- 0x00060754 ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060758 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006075c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060760 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060764 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060768 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006076c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060770 BEQ
        if S.R31 == S.R0 then S.pc = 0x60dd8 else S.pc = 0x60774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60754] = 8

EsoDoom.AotBlocks[0x6075c] = function(S)
        -- 0x0006075c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060760 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060764 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x00060768 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006076c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00060770 BEQ
        if S.R31 == S.R0 then S.pc = 0x60dd8 else S.pc = 0x60774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6075c] = 6

EsoDoom.AotBlocks[0x60774] = function(S)
        -- 0x00060774 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060778 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0006077c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060780 BEQ
        if S.R11 == S.R0 then S.pc = 0x60788 else S.pc = 0x60784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60774] = 4

EsoDoom.AotBlocks[0x60784] = function(S)
        -- 0x00060784 JAL
        S.pc = 0x5f7b4
        return
end
EsoDoom.AotBlockInsnCounts[0x60784] = 1

EsoDoom.AotBlocks[0x60788] = function(S)
        -- 0x00060788 JAL
        S.pc = 0x5f810
        return
end
EsoDoom.AotBlockInsnCounts[0x60788] = 1

EsoDoom.AotBlocks[0x607d8] = function(S)
        -- 0x000607d8 ADDI
        S.R25 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000607dc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000607e0 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000607e4 JAL
        S.pc = 0x60810
        return
end
EsoDoom.AotBlockInsnCounts[0x607d8] = 4

EsoDoom.AotBlocks[0x607dc] = function(S)
        -- 0x000607dc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000607e0 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000607e4 JAL
        S.pc = 0x60810
        return
end
EsoDoom.AotBlockInsnCounts[0x607dc] = 3

EsoDoom.AotBlocks[0x607e8] = function(S)
        -- 0x000607e8 ADDI
        S.R13 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x000607ec ADDI
        S.R11 = BitAnd((S.R2 + (172)), 0xFFFFFFFF)
        -- 0x000607f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000607f4 JAL
        S.R1 = 0x607f8
        S.pc = 0x58844
        return
end
EsoDoom.AotBlockInsnCounts[0x607e8] = 4

EsoDoom.AotBlocks[0x607f8] = function(S)
        -- 0x000607f8 BEQ
        if S.R10 == S.R25 then S.pc = 0x60a9c else S.pc = 0x607fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x607f8] = 1

EsoDoom.AotBlocks[0x607fc] = function(S)
        -- 0x000607fc ADD
        S.R15 = BitAnd((S.R20 + S.R10), 0xFFFFFFFF)
        -- 0x00060800 BLT
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60820 else S.pc = 0x60804 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x607fc] = 2

EsoDoom.AotBlocks[0x60800] = function(S)
        -- 0x00060800 BLT
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60820 else S.pc = 0x60804 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60800] = 1

EsoDoom.AotBlocks[0x60804] = function(S)
        -- 0x00060804 ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x00060808 BEQ
        if S.R15 == S.R24 then S.pc = 0x60d54 else S.pc = 0x6080c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60804] = 2

EsoDoom.AotBlocks[0x60808] = function(S)
        -- 0x00060808 BEQ
        if S.R15 == S.R24 then S.pc = 0x60d54 else S.pc = 0x6080c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60808] = 1

EsoDoom.AotBlocks[0x6080c] = function(S)
        -- 0x0006080c ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060810 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x00060814 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00060818 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0006081c BNE
        if S.R12 ~= S.R0 then S.pc = 0x607e8 else S.pc = 0x60820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6080c] = 5

EsoDoom.AotBlocks[0x60810] = function(S)
        -- 0x00060810 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x00060814 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00060818 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0006081c BNE
        if S.R12 ~= S.R0 then S.pc = 0x607e8 else S.pc = 0x60820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60810] = 4

EsoDoom.AotBlocks[0x60820] = function(S)
        -- 0x00060820 ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060824 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060828 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006082c LW
        S.R20 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060830 BEQ
        if S.R13 == S.R0 then S.pc = 0x60b94 else S.pc = 0x60834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60820] = 5

EsoDoom.AotBlocks[0x60830] = function(S)
        -- 0x00060830 BEQ
        if S.R13 == S.R0 then S.pc = 0x60b94 else S.pc = 0x60834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60830] = 1

EsoDoom.AotBlocks[0x60834] = function(S)
        -- 0x00060834 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00060838 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60c34 else S.pc = 0x6083c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60834] = 2

EsoDoom.AotBlocks[0x6083c] = function(S)
        -- 0x0006083c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060840 ADDI
        S.R28 = BitAnd((S.R2 + (172)), 0xFFFFFFFF)
        -- 0x00060844 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00060848 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006084c ADDI
        S.R10 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x00060850 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060854 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x00060858 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0006085c SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x00060860 JAL
        S.R1 = 0x60864
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x6083c] = 10

EsoDoom.AotBlocks[0x60844] = function(S)
        -- 0x00060844 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00060848 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006084c ADDI
        S.R10 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x00060850 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060854 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x00060858 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0006085c SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x00060860 JAL
        S.R1 = 0x60864
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x60844] = 8

EsoDoom.AotBlocks[0x60864] = function(S)
        -- 0x00060864 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060868 LW
        S.R11 = S.mem[(S.R2 + (24))] or 0
        -- 0x0006086c ADDI
        S.R14 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x00060870 ADDI
        S.R12 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x00060874 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060878 JAL
        S.R1 = 0x6087c
        S.pc = 0x588d8
        return
end
EsoDoom.AotBlockInsnCounts[0x60864] = 6

EsoDoom.AotBlocks[0x6087c] = function(S)
        -- 0x0006087c LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060880 LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060884 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060888 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006088c BNE
        if S.R13 ~= S.R10 then S.pc = 0x60de0 else S.pc = 0x60890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6087c] = 5

EsoDoom.AotBlocks[0x60890] = function(S)
        -- 0x00060890 ADD
        S.R14 = BitAnd((S.R28 + S.R13), 0xFFFFFFFF)
        -- 0x00060894 SB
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
        -- 0x00060898 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006089c XORI
        S.R25 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x000608a0 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x000608a4 AND
        S.R25 = EsoDoom.BitAnd(S.R13, S.R25)
        -- 0x000608a8 ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000608ac BEQ
        if S.R14 == S.R0 then S.pc = 0x60cf4 else S.pc = 0x608b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60890] = 8

EsoDoom.AotBlocks[0x608b0] = function(S)
        -- 0x000608b0 ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x000608b4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000608b8 JAL
        S.pc = 0x5fb98
        return
end
EsoDoom.AotBlockInsnCounts[0x608b0] = 3

EsoDoom.AotBlocks[0x609c8] = function(S)
        -- 0x000609c8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R6, 0x10)
        -- 0x000609cc LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x000609d0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x000609d4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x609f8 else S.pc = 0x609d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x609c8] = 4

EsoDoom.AotBlocks[0x609d8] = function(S)
        -- 0x000609d8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R6, 0x40)
        -- 0x000609dc BEQ
        if S.R11 == S.R0 then S.pc = 0x609f0 else S.pc = 0x609e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x609d8] = 2

EsoDoom.AotBlocks[0x609e0] = function(S)
        -- 0x000609e0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000609e4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000609e8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609ec JAL
        S.pc = 0x60730
        return
end
EsoDoom.AotBlockInsnCounts[0x609e0] = 4

EsoDoom.AotBlocks[0x609f0] = function(S)
        -- 0x000609f0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R6, 0x200)
        -- 0x000609f4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x60bd4 else S.pc = 0x609f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x609f0] = 2

EsoDoom.AotBlocks[0x609f8] = function(S)
        -- 0x000609f8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000609fc JAL
        S.pc = 0x60730
        return
end
EsoDoom.AotBlockInsnCounts[0x609f8] = 2

EsoDoom.AotBlocks[0x60a00] = function(S)
        -- 0x00060a00 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00060a04 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060a08 JAL
        S.pc = 0x60648
        return
end
EsoDoom.AotBlockInsnCounts[0x60a00] = 3

EsoDoom.AotBlocks[0x60a0c] = function(S)
        -- 0x00060a0c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060a10 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060a14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060a18 SW
        S.mem[(S.R2 + (56))] = S.R29
        -- 0x00060a1c SW
        S.mem[(S.R2 + (52))] = S.R13
        -- 0x00060a20 SW
        S.mem[(S.R2 + (48))] = S.R6
        -- 0x00060a24 SW
        S.mem[(S.R2 + (32))] = S.R28
        -- 0x00060a28 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x00060a2c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060a30 JAL
        S.R1 = 0x60a34
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60a0c] = 10

EsoDoom.AotBlocks[0x60a34] = function(S)
        -- 0x00060a34 ADDI
        S.R31 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060a38 BNE
        if S.R10 ~= S.R0 then S.pc = 0x6031c else S.pc = 0x60a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a34] = 2

EsoDoom.AotBlocks[0x60a3c] = function(S)
        -- 0x00060a3c LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060a40 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060a44 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060a48 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060a4c LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060a50 LW
        S.R28 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060a54 LW
        S.R6 = S.mem[(S.R2 + (48))] or 0
        -- 0x00060a58 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x00060a5c LW
        S.R29 = S.mem[(S.R2 + (56))] or 0
        -- 0x00060a60 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00060a64 BEQ
        if S.R15 == S.R0 then S.pc = 0x60a6c else S.pc = 0x60a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a3c] = 11

EsoDoom.AotBlocks[0x60a68] = function(S)
        -- 0x00060a68 JAL
        S.pc = 0x5f7b4
        return
end
EsoDoom.AotBlockInsnCounts[0x60a68] = 1

EsoDoom.AotBlocks[0x60a6c] = function(S)
        -- 0x00060a6c BEQ
        if S.R30 == S.R0 then S.pc = 0x60a74 else S.pc = 0x60a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a6c] = 1

EsoDoom.AotBlocks[0x60a70] = function(S)
        -- 0x00060a70 JAL
        S.pc = 0x5f7e4
        return
end
EsoDoom.AotBlockInsnCounts[0x60a70] = 1

EsoDoom.AotBlocks[0x60a74] = function(S)
        -- 0x00060a74 JAL
        S.pc = 0x5f818
        return
end
EsoDoom.AotBlockInsnCounts[0x60a74] = 1

EsoDoom.AotBlocks[0x60a78] = function(S)
        -- 0x00060a78 SB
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
        -- 0x00060a7c ADDI
        S.R12 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00060a80 SB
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
        -- 0x00060a84 SB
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
        -- 0x00060a88 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60b84 else S.pc = 0x60a8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a78] = 5

EsoDoom.AotBlocks[0x60a8c] = function(S)
        -- 0x00060a8c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffb7f)
        -- 0x00060a90 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060a94 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060a98 JAL
        S.pc = 0x60648
        return
end
EsoDoom.AotBlockInsnCounts[0x60a8c] = 4

EsoDoom.AotBlocks[0x60a9c] = function(S)
        -- 0x00060a9c LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060aa0 LH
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
        -- 0x00060aa4 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x00060aa8 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00060aac SH
        do local a = S.R20 + (12)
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
        -- 0x00060ab0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060ab4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60d28 else S.pc = 0x60ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60a9c] = 7

EsoDoom.AotBlocks[0x60ab8] = function(S)
        -- 0x00060ab8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00060abc BNE
        if S.R15 ~= S.R0 then S.pc = 0x60d28 else S.pc = 0x60ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ab8] = 2

EsoDoom.AotBlocks[0x60ac0] = function(S)
        -- 0x00060ac0 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x00060ac4 JAL
        S.R1 = 0x60ac8
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60ac0] = 2

EsoDoom.AotBlocks[0x60ac8] = function(S)
        -- 0x00060ac8 LH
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
        -- 0x00060acc JAL
        S.pc = 0x6034c
        return
end
EsoDoom.AotBlockInsnCounts[0x60ac8] = 2

EsoDoom.AotBlocks[0x60ad0] = function(S)
        -- 0x00060ad0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060ad4 JAL
        S.R1 = 0x60ad8
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x60ad0] = 2

EsoDoom.AotBlocks[0x60ad8] = function(S)
        -- 0x00060ad8 JAL
        S.pc = 0x5f5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x60ad8] = 1

EsoDoom.AotBlocks[0x60b10] = function(S)
        -- 0x00060b10 ANDI
        S.R11 = EsoDoom.BitAnd(S.R25, 0x200)
        -- 0x00060b14 BEQ
        if S.R11 == S.R0 then S.pc = 0x60bf0 else S.pc = 0x60b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60b10] = 2

EsoDoom.AotBlocks[0x60b18] = function(S)
        -- 0x00060b18 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00060b1c ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060b20 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060b24 JAL
        S.pc = 0x5fdc0
        return
end
EsoDoom.AotBlockInsnCounts[0x60b18] = 4

EsoDoom.AotBlocks[0x60b84] = function(S)
        -- 0x00060b84 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00060b88 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060b8c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060b90 JAL
        S.pc = 0x60648
        return
end
EsoDoom.AotBlockInsnCounts[0x60b84] = 4

EsoDoom.AotBlocks[0x60b94] = function(S)
        -- 0x00060b94 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R25 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060b98 LW
        S.R28 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060b9c ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060ba0 SLTU
        S.R25 = (S.R0 < S.R25) and 1 or 0
        -- 0x00060ba4 JAL
        S.pc = 0x6075c
        return
end
EsoDoom.AotBlockInsnCounts[0x60b94] = 5

EsoDoom.AotBlocks[0x60bbc] = function(S)
        -- 0x00060bbc SH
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
        -- 0x00060bc0 JAL
        S.pc = 0x5f6a4
        return
end
EsoDoom.AotBlockInsnCounts[0x60bbc] = 2

EsoDoom.AotBlocks[0x60bd4] = function(S)
        -- 0x00060bd4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x00060bd8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060bdc JAL
        S.pc = 0x60730
        return
end
EsoDoom.AotBlockInsnCounts[0x60bd4] = 3

EsoDoom.AotBlocks[0x60bf0] = function(S)
        -- 0x00060bf0 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060bf4 JAL
        S.pc = 0x5fdc0
        return
end
EsoDoom.AotBlockInsnCounts[0x60bf0] = 2

EsoDoom.AotBlocks[0x60c34] = function(S)
        -- 0x00060c34 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00060c38 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060c3c SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x00060c40 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x00060c44 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x00060c48 JAL
        S.R1 = 0x60c4c
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x60c34] = 6

EsoDoom.AotBlocks[0x60c4c] = function(S)
        -- 0x00060c4c LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060c50 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060c54 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060c58 ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060c5c BEQ
        if S.R10 == S.R0 then S.pc = 0x60a9c else S.pc = 0x60c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60c4c] = 5

EsoDoom.AotBlocks[0x60c60] = function(S)
        -- 0x00060c60 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00060c64 JAL
        S.pc = 0x60844
        return
end
EsoDoom.AotBlockInsnCounts[0x60c60] = 2

EsoDoom.AotBlocks[0x60c68] = function(S)
        -- 0x00060c68 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x00060c6c JAL
        S.R1 = 0x60c70
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60c68] = 2

EsoDoom.AotBlocks[0x60c70] = function(S)
        -- 0x00060c70 JAL
        S.pc = 0x5f8d0
        return
end
EsoDoom.AotBlockInsnCounts[0x60c70] = 1

EsoDoom.AotBlocks[0x60cf4] = function(S)
        -- 0x00060cf4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060cf8 JAL
        S.pc = 0x5f784
        return
end
EsoDoom.AotBlockInsnCounts[0x60cf4] = 2

EsoDoom.AotBlocks[0x60d0c] = function(S)
        -- 0x00060d0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00060d10 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00060d14 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00060d18 JAL
        S.R1 = 0x60d1c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60d0c] = 4

EsoDoom.AotBlocks[0x60d1c] = function(S)
        -- 0x00060d1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x60d24 else S.pc = 0x60d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60d1c] = 1

EsoDoom.AotBlocks[0x60d20] = function(S)
        -- 0x00060d20 JAL
        S.pc = 0x5f990
        return
end
EsoDoom.AotBlockInsnCounts[0x60d20] = 1

EsoDoom.AotBlocks[0x60d24] = function(S)
        -- 0x00060d24 JAL
        S.pc = 0x60334
        return
end
EsoDoom.AotBlockInsnCounts[0x60d24] = 1

EsoDoom.AotBlocks[0x60d28] = function(S)
        -- 0x00060d28 LW
        S.R9 = S.mem[(S.R2 + (324))] or 0
        -- 0x00060d2c LW
        S.R18 = S.mem[(S.R2 + (320))] or 0
        -- 0x00060d30 LW
        S.R19 = S.mem[(S.R2 + (316))] or 0
        -- 0x00060d34 LW
        S.R21 = S.mem[(S.R2 + (308))] or 0
        -- 0x00060d38 LW
        S.R23 = S.mem[(S.R2 + (300))] or 0
        -- 0x00060d3c LW
        S.R24 = S.mem[(S.R2 + (296))] or 0
        -- 0x00060d40 LW
        S.R25 = S.mem[(S.R2 + (292))] or 0
        -- 0x00060d44 LW
        S.R27 = S.mem[(S.R2 + (284))] or 0
        -- 0x00060d48 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060d4c SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00060d50 JAL
        S.pc = 0x60374
        return
end
EsoDoom.AotBlockInsnCounts[0x60d28] = 11

EsoDoom.AotBlocks[0x60d48] = function(S)
        -- 0x00060d48 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060d4c SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00060d50 JAL
        S.pc = 0x60374
        return
end
EsoDoom.AotBlockInsnCounts[0x60d48] = 3

EsoDoom.AotBlocks[0x60d54] = function(S)
        -- 0x00060d54 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060d58 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060d5c LW
        S.R20 = S.mem[(S.R2 + (32))] or 0
        -- 0x00060d60 ADDI
        S.R13 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00060d64 JAL
        S.pc = 0x60830
        return
end
EsoDoom.AotBlockInsnCounts[0x60d54] = 5

EsoDoom.AotBlocks[0x60d88] = function(S)
        -- 0x00060d88 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060d8c JAL
        S.pc = 0x60648
        return
end
EsoDoom.AotBlockInsnCounts[0x60d88] = 2

EsoDoom.AotBlocks[0x60d90] = function(S)
        -- 0x00060d90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00060d94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60d48 else S.pc = 0x60d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60d90] = 2

EsoDoom.AotBlocks[0x60d98] = function(S)
        -- 0x00060d98 JAL
        S.pc = 0x5f9d4
        return
end
EsoDoom.AotBlockInsnCounts[0x60d98] = 1

EsoDoom.AotBlocks[0x60d9c] = function(S)
        -- 0x00060d9c ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00060da0 AUIPC
        S.R10 = 0x6ada0
        -- 0x00060da4 ADDI
        S.R10 = BitAnd((S.R10 + (-1612)), 0xFFFFFFFF)
        -- 0x00060da8 JAL
        S.pc = 0x60648
        return
end
EsoDoom.AotBlockInsnCounts[0x60d9c] = 4

EsoDoom.AotBlocks[0x60dac] = function(S)
        -- 0x00060dac LW
        S.R15 = S.mem[(S.R20 + (100))] or 0
        -- 0x00060db0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00060db4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x60d48 else S.pc = 0x60db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60dac] = 3

EsoDoom.AotBlocks[0x60db8] = function(S)
        -- 0x00060db8 JAL
        S.pc = 0x5f9d4
        return
end
EsoDoom.AotBlockInsnCounts[0x60db8] = 1

EsoDoom.AotBlocks[0x60dd8] = function(S)
        -- 0x00060dd8 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x00060ddc JAL
        S.pc = 0x5f79c
        return
end
EsoDoom.AotBlockInsnCounts[0x60dd8] = 2

EsoDoom.AotBlocks[0x60de0] = function(S)
        -- 0x00060de0 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060de4 LW
        S.R24 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060de8 LHU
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
        -- 0x00060dec ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00060df0 SH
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
        -- 0x00060df4 JAL
        S.pc = 0x60324
        return
end
EsoDoom.AotBlockInsnCounts[0x60de0] = 6

EsoDoom.AotBlocks[0x60df8] = function(S)
        -- 0x00060df8 LHU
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
        -- 0x00060dfc LW
        S.R28 = S.mem[(S.R11 + (100))] or 0
        -- 0x00060e00 LHU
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
        -- 0x00060e04 LW
        S.R17 = S.mem[(S.R11 + (28))] or 0
        -- 0x00060e08 LW
        S.R16 = S.mem[(S.R11 + (36))] or 0
        -- 0x00060e0c ADDI
        S.R2 = BitAnd((S.R2 + (-1168)), 0xFFFFFFFF)
        -- 0x00060e10 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00060e14 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00060e18 SW
        S.mem[(S.R2 + (1160))] = S.R8
        -- 0x00060e1c SW
        S.mem[(S.R2 + (1152))] = S.R18
        -- 0x00060e20 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060e24 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060e28 ADDI
        S.R11 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00060e2c ADDI
        S.R10 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00060e30 SW
        S.mem[(S.R2 + (1164))] = S.R1
        -- 0x00060e34 SW
        S.mem[(S.R2 + (1156))] = S.R9
        -- 0x00060e38 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00060e3c ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060e40 SH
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
        -- 0x00060e44 SW
        S.mem[(S.R2 + (124))] = S.R28
        -- 0x00060e48 SH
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
        -- 0x00060e4c SW
        S.mem[(S.R2 + (52))] = S.R17
        -- 0x00060e50 SW
        S.mem[(S.R2 + (60))] = S.R16
        -- 0x00060e54 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00060e58 SW
        S.mem[(S.R2 + (40))] = S.R11
        -- 0x00060e5c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00060e60 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00060e64 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00060e68 JAL
        S.R1 = 0x60e6c
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x60df8] = 29

EsoDoom.AotBlocks[0x60e6c] = function(S)
        -- 0x00060e6c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060e70 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060e74 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00060e78 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060e7c JAL
        S.R1 = 0x60e80
        S.pc = 0x5f598
        return
end
EsoDoom.AotBlockInsnCounts[0x60e6c] = 5

EsoDoom.AotBlocks[0x60e80] = function(S)
        -- 0x00060e80 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060e84 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x60ec4 else S.pc = 0x60e88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e80] = 2

EsoDoom.AotBlocks[0x60e88] = function(S)
        -- 0x00060e88 LHU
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
        -- 0x00060e8c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00060e90 BEQ
        if S.R15 == S.R0 then S.pc = 0x60ea0 else S.pc = 0x60e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60e88] = 3

EsoDoom.AotBlocks[0x60e94] = function(S)
        -- 0x00060e94 LHU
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
        -- 0x00060e98 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00060e9c SH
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
        -- 0x00060ea0 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00060ea4 JAL
        S.R1 = 0x60ea8
        S.pc = 0x546b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60e94] = 5

EsoDoom.AotBlocks[0x60ea0] = function(S)
        -- 0x00060ea0 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00060ea4 JAL
        S.R1 = 0x60ea8
        S.pc = 0x546b0
        return
end
EsoDoom.AotBlockInsnCounts[0x60ea0] = 2

EsoDoom.AotBlocks[0x60ea8] = function(S)
        -- 0x00060ea8 LW
        S.R1 = S.mem[(S.R2 + (1164))] or 0
        -- 0x00060eac LW
        S.R8 = S.mem[(S.R2 + (1160))] or 0
        -- 0x00060eb0 LW
        S.R18 = S.mem[(S.R2 + (1152))] or 0
        -- 0x00060eb4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060eb8 LW
        S.R9 = S.mem[(S.R2 + (1156))] or 0
        -- 0x00060ebc ADDI
        S.R2 = BitAnd((S.R2 + (1168)), 0xFFFFFFFF)
        -- 0x00060ec0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ea8] = 7

EsoDoom.AotBlocks[0x60ec4] = function(S)
        -- 0x00060ec4 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00060ec8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060ecc JAL
        S.R1 = 0x60ed0
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x60ec4] = 3

EsoDoom.AotBlocks[0x60ed0] = function(S)
        -- 0x00060ed0 BEQ
        if S.R10 == S.R0 then S.pc = 0x60e88 else S.pc = 0x60ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60ed0] = 1

EsoDoom.AotBlocks[0x60ed4] = function(S)
        -- 0x00060ed4 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00060ed8 JAL
        S.pc = 0x60e88
        return
end
EsoDoom.AotBlockInsnCounts[0x60ed4] = 2

EsoDoom.AotBlocks[0x60edc] = function(S)
        -- 0x00060edc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00060ee0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00060ee4 LW
        S.R18 = S.mem[(S.R11 + (8))] or 0
        -- 0x00060ee8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00060eec SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00060ef0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00060ef4 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00060ef8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00060efc LW
        S.R10 = S.mem[(S.R11 + (0))] or 0
        -- 0x00060f00 ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060f04 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060f08 BLTU
        if S.R13 < S.R18 then S.pc = 0x60ff4 else S.pc = 0x60f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60edc] = 12

EsoDoom.AotBlocks[0x60f0c] = function(S)
        -- 0x00060f0c LH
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
        -- 0x00060f10 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x480)
        -- 0x00060f14 BNE
        if S.R13 ~= S.R0 then S.pc = 0x60f5c else S.pc = 0x60f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f0c] = 3

EsoDoom.AotBlocks[0x60f18] = function(S)
        -- 0x00060f18 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060f1c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060f20 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060f24 JAL
        S.R1 = 0x60f28
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x60f18] = 4

EsoDoom.AotBlocks[0x60f1c] = function(S)
        -- 0x00060f1c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00060f20 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00060f24 JAL
        S.R1 = 0x60f28
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x60f1c] = 3

EsoDoom.AotBlocks[0x60f28] = function(S)
        -- 0x00060f28 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00060f2c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00060f30 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060f34 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00060f38 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00060f3c SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00060f40 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00060f44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060f48 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060f4c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060f50 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060f54 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00060f58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f28] = 13

EsoDoom.AotBlocks[0x60f44] = function(S)
        -- 0x00060f44 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00060f48 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00060f4c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00060f50 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060f54 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00060f58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f44] = 6

EsoDoom.AotBlocks[0x60f5c] = function(S)
        -- 0x00060f5c LW
        S.R16 = S.mem[(S.R11 + (20))] or 0
        -- 0x00060f60 LW
        S.R11 = S.mem[(S.R11 + (16))] or 0
        -- 0x00060f64 ADDI
        S.R13 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00060f68 SLLI
        S.R12 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00060f6c ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00060f70 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00060f74 ADD
        S.R18 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x00060f78 SUB
        S.R16 = BitAnd((S.R10 - S.R11), 0xFFFFFFFF)
        -- 0x00060f7c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00060f80 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00060f84 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00060f88 BGEU
        if S.R18 >= S.R13 then S.pc = 0x60f94 else S.pc = 0x60f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f5c] = 12

EsoDoom.AotBlocks[0x60f8c] = function(S)
        -- 0x00060f8c ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060f90 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060f94 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00060f98 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00060f9c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00060fa0 BEQ
        if S.R14 == S.R0 then S.pc = 0x60ffc else S.pc = 0x60fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f8c] = 6

EsoDoom.AotBlocks[0x60f94] = function(S)
        -- 0x00060f94 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00060f98 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00060f9c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00060fa0 BEQ
        if S.R14 == S.R0 then S.pc = 0x60ffc else S.pc = 0x60fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60f94] = 4

EsoDoom.AotBlocks[0x60fa4] = function(S)
        -- 0x00060fa4 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00060fa8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060fac SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x00060fb0 JAL
        S.R1 = 0x60fb4
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x60fa4] = 4

EsoDoom.AotBlocks[0x60fb4] = function(S)
        -- 0x00060fb4 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00060fb8 BEQ
        if S.R10 == S.R0 then S.pc = 0x61048 else S.pc = 0x60fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x60fb4] = 2

EsoDoom.AotBlocks[0x60fbc] = function(S)
        -- 0x00060fbc LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00060fc0 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00060fc4 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00060fc8 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00060fcc SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00060fd0 JAL
        S.R1 = 0x60fd4
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x60fbc] = 6

EsoDoom.AotBlocks[0x60fd4] = function(S)
        -- 0x00060fd4 LHU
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
        -- 0x00060fd8 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00060fdc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00060fe0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffb7f)
        -- 0x00060fe4 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x00060fe8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00060fec SH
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
        -- 0x00060ff0 JAL
        S.pc = 0x61018
        return
end
EsoDoom.AotBlockInsnCounts[0x60fd4] = 8

EsoDoom.AotBlocks[0x60ff4] = function(S)
        -- 0x00060ff4 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060ff8 JAL
        S.pc = 0x60f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x60ff4] = 2

EsoDoom.AotBlocks[0x60ffc] = function(S)
        -- 0x00060ffc ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00061000 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x00061004 JAL
        S.R1 = 0x61008
        S.pc = 0x4c4dc
        return
end
EsoDoom.AotBlockInsnCounts[0x60ffc] = 3

EsoDoom.AotBlocks[0x61008] = function(S)
        -- 0x00061008 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006100c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061010 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061014 BEQ
        if S.R10 == S.R0 then S.pc = 0x61038 else S.pc = 0x61018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61008] = 4

EsoDoom.AotBlocks[0x61018] = function(S)
        -- 0x00061018 ADD
        S.R10 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0006101c SUB
        S.R16 = BitAnd((S.R18 - S.R16), 0xFFFFFFFF)
        -- 0x00061020 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00061024 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00061028 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x0006102c SW
        S.mem[(S.R8 + (8))] = S.R16
        -- 0x00061030 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00061034 JAL
        S.pc = 0x60f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x61018] = 8

EsoDoom.AotBlocks[0x61038] = function(S)
        -- 0x00061038 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0006103c LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061040 JAL
        S.R1 = 0x61044
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x61038] = 3

EsoDoom.AotBlocks[0x61044] = function(S)
        -- 0x00061044 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061048 LHU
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
        -- 0x0006104c ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00061050 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x00061054 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00061058 SH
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
        -- 0x0006105c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061060 JAL
        S.pc = 0x60f44
        return
end
EsoDoom.AotBlockInsnCounts[0x61044] = 8

EsoDoom.AotBlocks[0x61048] = function(S)
        -- 0x00061048 LHU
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
        -- 0x0006104c ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00061050 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x00061054 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00061058 SH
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
        -- 0x0006105c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061060 JAL
        S.pc = 0x60f44
        return
end
EsoDoom.AotBlockInsnCounts[0x61048] = 7

EsoDoom.AotBlocks[0x61064] = function(S)
        -- 0x00061064 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00061068 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0006106c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061070 LW
        S.R11 = S.mem[(S.R11 + (48))] or 0
        -- 0x00061074 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00061078 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0006107c BEQ
        if S.R11 == S.R15 then S.pc = 0x610e8 else S.pc = 0x61080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61064] = 7

EsoDoom.AotBlocks[0x61080] = function(S)
        -- 0x00061080 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00061084 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00061088 SLLI
        S.R9 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0006108c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00061090 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061094 JAL
        S.R1 = 0x61098
        S.pc = 0x4c4dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61080] = 6

EsoDoom.AotBlocks[0x61098] = function(S)
        -- 0x00061098 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006109c BEQ
        if S.R10 == S.R0 then S.pc = 0x61124 else S.pc = 0x610a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61098] = 2

EsoDoom.AotBlocks[0x610a0] = function(S)
        -- 0x000610a0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000610a4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000610a8 ADD
        S.R14 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000610ac ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000610b0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000610b4 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000610b8 JAL
        S.R1 = 0x610bc
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x610a0] = 7

EsoDoom.AotBlocks[0x610bc] = function(S)
        -- 0x000610bc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000610c0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000610c4 SW
        S.mem[(S.R8 + (52))] = S.R9
        -- 0x000610c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000610cc SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000610d0 SW
        S.mem[(S.R8 + (48))] = S.R11
        -- 0x000610d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000610d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000610dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000610e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000610e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x610bc] = 11

EsoDoom.AotBlocks[0x610d4] = function(S)
        -- 0x000610d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000610d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000610dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000610e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000610e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x610d4] = 5

EsoDoom.AotBlocks[0x610d8] = function(S)
        -- 0x000610d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000610dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000610e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000610e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x610d8] = 4

EsoDoom.AotBlocks[0x610e8] = function(S)
        -- 0x000610e8 ADDI
        S.R11 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000610ec JAL
        S.R1 = 0x610f0
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x610e8] = 2

EsoDoom.AotBlocks[0x610f0] = function(S)
        -- 0x000610f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x61128 else S.pc = 0x610f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x610f0] = 1

EsoDoom.AotBlocks[0x610f4] = function(S)
        -- 0x000610f4 LBU
        do local a = S.R8 + (66); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000610f8 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000610fc SW
        S.mem[(S.R8 + (52))] = S.R14
        -- 0x00061100 SW
        S.mem[(S.R8 + (48))] = S.R10
        -- 0x00061104 SB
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
        -- 0x00061108 LBU
        do local a = S.R8 + (65); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006110c ADDI
        S.R15 = BitAnd((S.R10 + (1021)), 0xFFFFFFFF)
        -- 0x00061110 SB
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
        -- 0x00061114 LBU
        do local a = S.R8 + (64); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061118 SB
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
        -- 0x0006111c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00061120 JAL
        S.pc = 0x610d4
        return
end
EsoDoom.AotBlockInsnCounts[0x610f4] = 12

EsoDoom.AotBlocks[0x61124] = function(S)
        -- 0x00061124 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061128 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0006112c JAL
        S.pc = 0x610d8
        return
end
EsoDoom.AotBlockInsnCounts[0x61124] = 3

EsoDoom.AotBlocks[0x61128] = function(S)
        -- 0x00061128 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0006112c JAL
        S.pc = 0x610d8
        return
end
EsoDoom.AotBlockInsnCounts[0x61128] = 2

EsoDoom.AotBlocks[0x61130] = function(S)
        -- 0x00061130 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00061134 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00061138 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0006113c JAL
        S.R1 = 0x61140
        S.pc = 0x611d0
        return
end
EsoDoom.AotBlockInsnCounts[0x61130] = 4

EsoDoom.AotBlocks[0x61140] = function(S)
        -- 0x00061140 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00061144 JAL
        S.R1 = 0x61148
        S.pc = 0x6350c
        return
end
EsoDoom.AotBlockInsnCounts[0x61140] = 2

EsoDoom.AotBlocks[0x61148] = function(S)
        -- 0x00061148 LUI
        S.R15 = 0xe0000
        -- 0x0006114c ADDI
        S.R15 = BitAnd((S.R15 + (495)), 0xFFFFFFFF)
        -- 0x00061150 BLTU
        if S.R15 < S.R10 then S.pc = 0x611b0 else S.pc = 0x61154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61148] = 3

EsoDoom.AotBlocks[0x61154] = function(S)
        -- 0x00061154 LUI
        S.R16 = 0x1000
        -- 0x00061158 ADDI
        S.R16 = BitAnd((S.R16 + (-1799)), 0xFFFFFFFF)
        -- 0x0006115c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061160 AUIPC
        S.R6 = 0x480160
        -- 0x00061164 ADDI
        S.R6 = BitAnd((S.R6 + (1192)), 0xFFFFFFFF)
        -- 0x00061168 ADD
        S.R14 = BitAnd((S.R17 + S.R16), 0xFFFFFFFF)
        -- 0x0006116c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00061170 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00061174 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00061178 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0006117c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061180 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00061184 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00061188 LHU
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
        -- 0x0006118c LHU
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
        -- 0x00061190 LHU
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
        -- 0x00061194 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00061198 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0006119c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000611a0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000611a4 BGEU
        if S.R13 >= S.R10 then S.pc = 0x611b8 else S.pc = 0x611a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61154] = 21

EsoDoom.AotBlocks[0x61168] = function(S)
        -- 0x00061168 ADD
        S.R14 = BitAnd((S.R17 + S.R16), 0xFFFFFFFF)
        -- 0x0006116c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00061170 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00061174 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00061178 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffe)
        -- 0x0006117c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061180 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00061184 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00061188 LHU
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
        -- 0x0006118c LHU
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
        -- 0x00061190 LHU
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
        -- 0x00061194 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x00061198 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0006119c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000611a0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000611a4 BGEU
        if S.R13 >= S.R10 then S.pc = 0x611b8 else S.pc = 0x611a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61168] = 16

EsoDoom.AotBlocks[0x611a8] = function(S)
        -- 0x000611a8 ADDI
        S.R17 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000611ac BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x61168 else S.pc = 0x611b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x611a8] = 2

EsoDoom.AotBlocks[0x611b0] = function(S)
        -- 0x000611b0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000611b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611b0] = 2

EsoDoom.AotBlocks[0x611b8] = function(S)
        -- 0x000611b8 BGEU
        if S.R10 >= S.R14 then S.pc = 0x611c8 else S.pc = 0x611bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x611b8] = 1

EsoDoom.AotBlocks[0x611bc] = function(S)
        -- 0x000611bc ADDI
        S.R16 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000611c0 BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x61168 else S.pc = 0x611c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x611bc] = 2

EsoDoom.AotBlocks[0x611c4] = function(S)
        -- 0x000611c4 JAL
        S.pc = 0x611b0
        return
end
EsoDoom.AotBlockInsnCounts[0x611c4] = 1

EsoDoom.AotBlocks[0x611c8] = function(S)
        -- 0x000611c8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000611cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611c8] = 2

EsoDoom.AotBlocks[0x611d0] = function(S)
        -- 0x000611d0 ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x000611d4 LW
        S.R16 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000611d8 BLTU
        if S.R15 < S.R10 then S.pc = 0x61268 else S.pc = 0x611dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x611d0] = 3

EsoDoom.AotBlocks[0x611dc] = function(S)
        -- 0x000611dc LW
        S.R15 = S.mem[(S.R16 + (312))] or 0
        -- 0x000611e0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000611e4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000611e8 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000611ec BEQ
        if S.R15 == S.R0 then S.pc = 0x61228 else S.pc = 0x611f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611dc] = 5

EsoDoom.AotBlocks[0x611f0] = function(S)
        -- 0x000611f0 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000611f4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000611f8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000611fc BEQ
        if S.R14 == S.R0 then S.pc = 0x61228 else S.pc = 0x61200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611f0] = 4

EsoDoom.AotBlocks[0x611f4] = function(S)
        -- 0x000611f4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000611f8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000611fc BEQ
        if S.R14 == S.R0 then S.pc = 0x61228 else S.pc = 0x61200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x611f4] = 3

EsoDoom.AotBlocks[0x61200] = function(S)
        -- 0x00061200 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00061204 BEQ
        if S.R14 == S.R13 then S.pc = 0x61218 else S.pc = 0x61208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61200] = 2

EsoDoom.AotBlocks[0x61208] = function(S)
        -- 0x00061208 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0006120c BEQ
        if S.R14 == S.R12 then S.pc = 0x61250 else S.pc = 0x61210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61208] = 2

EsoDoom.AotBlocks[0x61210] = function(S)
        -- 0x00061210 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00061214 JALR
        do local t = S.R14 + (0); S.R1 = 0x61218; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61210] = 2

EsoDoom.AotBlocks[0x61218] = function(S)
        -- 0x00061218 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0006121c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061220 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061224 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61218] = 4

EsoDoom.AotBlocks[0x61228] = function(S)
        -- 0x00061228 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006122c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00061230 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061234 JAL
        S.R1 = 0x61238
        S.pc = 0x612d0
        return
end
EsoDoom.AotBlockInsnCounts[0x61228] = 4

EsoDoom.AotBlocks[0x61238] = function(S)
        -- 0x00061238 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006123c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061240 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061244 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061248 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006124c JAL
        S.pc = 0x61278
        return
end
EsoDoom.AotBlockInsnCounts[0x61238] = 6

EsoDoom.AotBlocks[0x61250] = function(S)
        -- 0x00061250 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061254 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00061258 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x0006125c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00061264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61250] = 6

EsoDoom.AotBlocks[0x61268] = function(S)
        -- 0x00061268 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0006126c SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x00061270 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061274 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61268] = 4

EsoDoom.AotBlocks[0x61278] = function(S)
        -- 0x00061278 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006127c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00061280 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00061284 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061288 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006128c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061290 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00061294 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00061298 JAL
        S.R1 = 0x6129c
        S.pc = 0x6365c
        return
end
EsoDoom.AotBlockInsnCounts[0x61278] = 9

EsoDoom.AotBlocks[0x6129c] = function(S)
        -- 0x0006129c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000612a0 BEQ
        if S.R10 == S.R15 then S.pc = 0x612b4 else S.pc = 0x612a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6129c] = 2

EsoDoom.AotBlocks[0x612a4] = function(S)
        -- 0x000612a4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000612a8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000612ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000612b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612a4] = 4

EsoDoom.AotBlocks[0x612b4] = function(S)
        -- 0x000612b4 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000612b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x612a4 else S.pc = 0x612bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x612b4] = 2

EsoDoom.AotBlocks[0x612bc] = function(S)
        -- 0x000612bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000612c0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000612c4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000612c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000612cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612bc] = 5

EsoDoom.AotBlocks[0x612d0] = function(S)
        -- 0x000612d0 JAL
        S.pc = 0x6359c
        return
end
EsoDoom.AotBlockInsnCounts[0x612d0] = 1

EsoDoom.AotBlocks[0x612d4] = function(S)
        -- 0x000612d4 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000612d8 OP_FP
        S.fpu.op_fp(15, 1, 10, 15, 81)
        -- 0x000612dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x612e4 else S.pc = 0x612e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612d4] = 3

EsoDoom.AotBlocks[0x612e0] = function(S)
        -- 0x000612e0 JAL
        S.pc = 0x61310
        return
end
EsoDoom.AotBlockInsnCounts[0x612e0] = 1

EsoDoom.AotBlocks[0x612e4] = function(S)
        -- 0x000612e4 OP_FP
        S.fpu.op_fp(10, 1, 10, 10, 17)
        -- 0x000612e8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000612ec SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000612f0 JAL
        S.R1 = 0x612f4
        S.pc = 0x61310
        return
end
EsoDoom.AotBlockInsnCounts[0x612e4] = 4

EsoDoom.AotBlocks[0x612f4] = function(S)
        -- 0x000612f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000612f8 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x000612fc SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00061300 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00061304 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00061308 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006130c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x612f4] = 7

EsoDoom.AotBlocks[0x61310] = function(S)
        -- 0x00061310 AUIPC
        S.R15 = 0x491310
        -- 0x00061314 FLD
        S.fpu.fld(15, S.R15 + (584))
        -- 0x00061318 AUIPC
        S.R15 = 0x491318
        -- 0x0006131c FLD
        S.fpu.fld(14, S.R15 + (584))
        -- 0x00061320 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x00061324 OP_FP
        S.fpu.op_fp(11, 1, 15, 1, 97)
        -- 0x00061328 OP_FP
        S.fpu.op_fp(15, 0, 11, 1, 105)
        -- 0x0006132c FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 10)
        -- 0x00061330 OP_FP
        S.fpu.op_fp(10, 1, 15, 1, 97)
        -- 0x00061334 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61310] = 10

EsoDoom.AotBlocks[0x61338] = function(S)
        -- 0x00061338 OP_FP
        S.fpu.op_fp(10, 0, 11, 0, 105)
        -- 0x0006133c OP_FP
        S.fpu.op_fp(15, 0, 10, 1, 105)
        -- 0x00061340 AUIPC
        S.R15 = 0x491340
        -- 0x00061344 FLD
        S.fpu.fld(14, S.R15 + (544))
        -- 0x00061348 FMADD
        S.fpu.fmadd(10, 7, 10, 14, 1, 15)
        -- 0x0006134c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61338] = 6

EsoDoom.AotBlocks[0x61350] = function(S)
        -- 0x00061350 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00061354 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00061358 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0006135c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00061360 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00061364 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061368 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006136c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061370 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6151c else S.pc = 0x61374 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61350] = 9

EsoDoom.AotBlocks[0x61374] = function(S)
        -- 0x00061374 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6138c else S.pc = 0x61378 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x61374] = 1

EsoDoom.AotBlocks[0x61378] = function(S)
        -- 0x00061378 SLTU
        S.R14 = (S.R0 < S.R12) and 1 or 0
        -- 0x0006137c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00061380 XORI
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, 0xffffffff), 0xFFFFFFFF)
        -- 0x00061384 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061388 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0006138c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061390 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061394 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061398 BNE
        if S.R13 ~= S.R0 then S.pc = 0x614e0 else S.pc = 0x6139c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61378] = 9

EsoDoom.AotBlocks[0x6138c] = function(S)
        -- 0x0006138c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061390 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061394 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061398 BNE
        if S.R13 ~= S.R0 then S.pc = 0x614e0 else S.pc = 0x6139c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6138c] = 4

EsoDoom.AotBlocks[0x6139c] = function(S)
        -- 0x0006139c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000613a0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000613a4 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000613a8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x61740 else S.pc = 0x613ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x6139c] = 4

EsoDoom.AotBlocks[0x613ac] = function(S)
        -- 0x000613ac LUI
        S.R13 = 0x10000
        -- 0x000613b0 BLTU
        if S.R12 < S.R13 then S.pc = 0x61954 else S.pc = 0x613b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613ac] = 2

EsoDoom.AotBlocks[0x613b4] = function(S)
        -- 0x000613b4 LUI
        S.R13 = 0x1000000
        -- 0x000613b8 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000613bc BGEU
        if S.R12 >= S.R13 then S.pc = 0x613c4 else S.pc = 0x613c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613b4] = 3

EsoDoom.AotBlocks[0x613c0] = function(S)
        -- 0x000613c0 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000613c4 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x000613c8 AUIPC
        S.R13 = 0x4843c8
        -- 0x000613cc ADDI
        S.R13 = BitAnd((S.R13 + (-2020)), 0xFFFFFFFF)
        -- 0x000613d0 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000613d4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000613d8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000613dc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000613e0 BEQ
        if S.R13 == S.R11 then S.pc = 0x613fc else S.pc = 0x613e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613c0] = 9

EsoDoom.AotBlocks[0x613c4] = function(S)
        -- 0x000613c4 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x000613c8 AUIPC
        S.R13 = 0x4843c8
        -- 0x000613cc ADDI
        S.R13 = BitAnd((S.R13 + (-2020)), 0xFFFFFFFF)
        -- 0x000613d0 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000613d4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000613d8 ADDI
        S.R11 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000613dc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000613e0 BEQ
        if S.R13 == S.R11 then S.pc = 0x613fc else S.pc = 0x613e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x613c4] = 8

EsoDoom.AotBlocks[0x613e4] = function(S)
        -- 0x000613e4 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x000613e8 SLL
        S.R14 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000613ec SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R16, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000613f0 SLL
        S.R18 = BitAnd((S.R12 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000613f4 SLL
        S.R9 = BitAnd((S.R16 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000613f8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x000613fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00061400 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061404 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061408 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x0006140c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061410 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061414 JAL
        S.R1 = 0x61418
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x613e4] = 13

EsoDoom.AotBlocks[0x613fc] = function(S)
        -- 0x000613fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00061400 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061404 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061408 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x0006140c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061410 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061414 JAL
        S.R1 = 0x61418
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x613fc] = 7

EsoDoom.AotBlocks[0x61418] = function(S)
        -- 0x00061418 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006141c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061420 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061424 JAL
        S.R1 = 0x61428
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61418] = 4

EsoDoom.AotBlocks[0x61428] = function(S)
        -- 0x00061428 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006142c LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061430 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061434 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00061438 JAL
        S.R1 = 0x6143c
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61428] = 5

EsoDoom.AotBlocks[0x6143c] = function(S)
        -- 0x0006143c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061440 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061444 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061448 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006144c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61464 else S.pc = 0x61450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6143c] = 5

EsoDoom.AotBlocks[0x61450] = function(S)
        -- 0x00061450 ADD
        S.R13 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00061454 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061458 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61460 else S.pc = 0x6145c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61450] = 3

EsoDoom.AotBlocks[0x6145c] = function(S)
        -- 0x0006145c BGEU
        if S.R13 >= S.R18 then S.pc = 0x619ec else S.pc = 0x61460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6145c] = 1

EsoDoom.AotBlocks[0x61460] = function(S)
        -- 0x00061460 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061464 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061468 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006146c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061470 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061474 JAL
        S.R1 = 0x61478
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61460] = 6

EsoDoom.AotBlocks[0x61464] = function(S)
        -- 0x00061464 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061468 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006146c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061470 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00061474 JAL
        S.R1 = 0x61478
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61464] = 5

EsoDoom.AotBlocks[0x61478] = function(S)
        -- 0x00061478 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006147c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061480 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061484 JAL
        S.R1 = 0x61488
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61478] = 4

EsoDoom.AotBlocks[0x61488] = function(S)
        -- 0x00061488 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0006148c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061490 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061494 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061498 JAL
        S.R1 = 0x6149c
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61488] = 5

EsoDoom.AotBlocks[0x6149c] = function(S)
        -- 0x0006149c LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x000614a0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000614a4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000614a8 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x000614ac LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000614b0 BGEU
        if S.R9 >= S.R12 then S.pc = 0x614c4 else S.pc = 0x614b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6149c] = 6

EsoDoom.AotBlocks[0x614b4] = function(S)
        -- 0x000614b4 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x000614b8 BGEU
        if S.R9 >= S.R12 then S.pc = 0x614c0 else S.pc = 0x614bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x614b4] = 2

EsoDoom.AotBlocks[0x614bc] = function(S)
        -- 0x000614bc BGEU
        if S.R9 >= S.R18 then S.pc = 0x619e4 else S.pc = 0x614c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x614bc] = 1

EsoDoom.AotBlocks[0x614c0] = function(S)
        -- 0x000614c0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000614c4 SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000614c8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000614cc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000614d0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000614d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000614d8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000614dc JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x614c0] = 8

EsoDoom.AotBlocks[0x614c4] = function(S)
        -- 0x000614c4 SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000614c8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000614cc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000614d0 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000614d4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000614d8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000614dc JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x614c4] = 7

EsoDoom.AotBlocks[0x614e0] = function(S)
        -- 0x000614e0 BGEU
        if S.R15 >= S.R13 then S.pc = 0x61534 else S.pc = 0x614e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x614e0] = 1

EsoDoom.AotBlocks[0x614e4] = function(S)
        -- 0x000614e4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000614e8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000614ec ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000614f0 BEQ
        if S.R8 == S.R0 then S.pc = 0x61504 else S.pc = 0x614f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x614e4] = 4

EsoDoom.AotBlocks[0x614ec] = function(S)
        -- 0x000614ec ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000614f0 BEQ
        if S.R8 == S.R0 then S.pc = 0x61504 else S.pc = 0x614f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x614ec] = 2

EsoDoom.AotBlocks[0x614f4] = function(S)
        -- 0x000614f4 SUB
        S.R11 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000614f8 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x000614fc SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00061500 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00061504 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00061508 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0006150c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00061510 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00061514 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00061518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x614f4] = 10

EsoDoom.AotBlocks[0x61504] = function(S)
        -- 0x00061504 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00061508 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0006150c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00061510 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00061514 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00061518 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61504] = 6

EsoDoom.AotBlocks[0x6151c] = function(S)
        -- 0x0006151c SUB
        S.R15 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00061520 SLTU
        S.R14 = (S.R0 < S.R10) and 1 or 0
        -- 0x00061524 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061528 SUB
        S.R16 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0006152c ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00061530 JAL
        S.pc = 0x61374
        return
end
EsoDoom.AotBlockInsnCounts[0x6151c] = 6

EsoDoom.AotBlocks[0x61534] = function(S)
        -- 0x00061534 LUI
        S.R14 = 0x10000
        -- 0x00061538 BLTU
        if S.R13 < S.R14 then S.pc = 0x61970 else S.pc = 0x6153c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61534] = 2

EsoDoom.AotBlocks[0x6153c] = function(S)
        -- 0x0006153c LUI
        S.R14 = 0x1000000
        -- 0x00061540 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061544 BGEU
        if S.R13 >= S.R14 then S.pc = 0x6154c else S.pc = 0x61548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6153c] = 3

EsoDoom.AotBlocks[0x61548] = function(S)
        -- 0x00061548 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006154c AUIPC
        S.R14 = 0x48354c
        -- 0x00061550 ADDI
        S.R14 = BitAnd((S.R14 + (1688)), 0xFFFFFFFF)
        -- 0x00061554 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061558 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006155c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061560 ADDI
        S.R17 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061564 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00061568 BEQ
        if S.R14 == S.R17 then S.pc = 0x61980 else S.pc = 0x6156c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61548] = 9

EsoDoom.AotBlocks[0x6154c] = function(S)
        -- 0x0006154c AUIPC
        S.R14 = 0x48354c
        -- 0x00061550 ADDI
        S.R14 = BitAnd((S.R14 + (1688)), 0xFFFFFFFF)
        -- 0x00061554 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061558 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006155c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061560 ADDI
        S.R17 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061564 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00061568 BEQ
        if S.R14 == S.R17 then S.pc = 0x61980 else S.pc = 0x6156c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6154c] = 8

EsoDoom.AotBlocks[0x6156c] = function(S)
        -- 0x0006156c SUB
        S.R9 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00061570 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061574 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061578 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0006157c SRL
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061580 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00061584 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061588 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x0006158c SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00061590 SLLI
        S.R18 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061594 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061598 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006159c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000615a0 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000615a4 SW
        S.mem[(S.R2 + (4))] = S.R6
        -- 0x000615a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000615ac SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000615b0 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000615b4 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000615b8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000615bc SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000615c0 SLL
        S.R22 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x000615c4 JAL
        S.R1 = 0x615c8
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x6156c] = 23

EsoDoom.AotBlocks[0x615c8] = function(S)
        -- 0x000615c8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000615cc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000615d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000615d4 JAL
        S.R1 = 0x615d8
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x615c8] = 4

EsoDoom.AotBlocks[0x615d8] = function(S)
        -- 0x000615d8 ADDI
        S.R23 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000615dc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000615e0 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x000615e4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000615e8 JAL
        S.R1 = 0x615ec
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x615d8] = 5

EsoDoom.AotBlocks[0x615ec] = function(S)
        -- 0x000615ec SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000615f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000615f4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000615f8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000615fc LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061600 BGEU
        if S.R15 >= S.R18 then S.pc = 0x61618 else S.pc = 0x61604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x615ec] = 6

EsoDoom.AotBlocks[0x61604] = function(S)
        -- 0x00061604 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061608 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006160c BGEU
        if S.R14 >= S.R18 then S.pc = 0x61614 else S.pc = 0x61610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61604] = 3

EsoDoom.AotBlocks[0x61610] = function(S)
        -- 0x00061610 BGEU
        if S.R14 >= S.R13 then S.pc = 0x61a24 else S.pc = 0x61614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61610] = 1

EsoDoom.AotBlocks[0x61614] = function(S)
        -- 0x00061614 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061618 SUB
        S.R18 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0006161c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061620 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061624 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061628 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0006162c JAL
        S.R1 = 0x61630
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61614] = 7

EsoDoom.AotBlocks[0x61618] = function(S)
        -- 0x00061618 SUB
        S.R18 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x0006161c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061620 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061624 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00061628 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0006162c JAL
        S.R1 = 0x61630
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61618] = 6

EsoDoom.AotBlocks[0x61630] = function(S)
        -- 0x00061630 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061634 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061638 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0006163c JAL
        S.R1 = 0x61640
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61630] = 4

EsoDoom.AotBlocks[0x61640] = function(S)
        -- 0x00061640 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061644 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061648 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0006164c JAL
        S.R1 = 0x61650
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61640] = 4

EsoDoom.AotBlocks[0x61650] = function(S)
        -- 0x00061650 SLLI
        S.R14 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061654 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061658 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0006165c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061660 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061664 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061668 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006166c BGEU
        if S.R14 >= S.R15 then S.pc = 0x61688 else S.pc = 0x61670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61650] = 8

EsoDoom.AotBlocks[0x61670] = function(S)
        -- 0x00061670 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061674 ADD
        S.R11 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00061678 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006167c BGEU
        if S.R11 >= S.R15 then S.pc = 0x61684 else S.pc = 0x61680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61670] = 4

EsoDoom.AotBlocks[0x61680] = function(S)
        -- 0x00061680 BGEU
        if S.R11 >= S.R13 then S.pc = 0x61a0c else S.pc = 0x61684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61680] = 1

EsoDoom.AotBlocks[0x61684] = function(S)
        -- 0x00061684 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061688 SLLI
        S.R28 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006168c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061690 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061694 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061698 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0006169c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000616a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000616a4 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000616a8 JAL
        S.R1 = 0x616ac
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61684] = 10

EsoDoom.AotBlocks[0x61688] = function(S)
        -- 0x00061688 SLLI
        S.R28 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006168c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061690 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061694 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00061698 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0006169c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000616a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000616a4 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000616a8 JAL
        S.R1 = 0x616ac
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61688] = 9

EsoDoom.AotBlocks[0x616ac] = function(S)
        -- 0x000616ac ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000616b0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x000616b4 ADDI
        S.R10 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000616b8 JAL
        S.R1 = 0x616bc
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x616ac] = 4

EsoDoom.AotBlocks[0x616bc] = function(S)
        -- 0x000616bc SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x000616c0 ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000616c4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000616c8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000616cc JAL
        S.R1 = 0x616d0
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x616bc] = 5

EsoDoom.AotBlocks[0x616d0] = function(S)
        -- 0x000616d0 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000616d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x000616d8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000616dc JAL
        S.R1 = 0x616e0
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x616d0] = 4

EsoDoom.AotBlocks[0x616e0] = function(S)
        -- 0x000616e0 ADD
        S.R28 = BitAnd((S.R28 + S.R30), 0xFFFFFFFF)
        -- 0x000616e4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x000616e8 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x000616ec BGEU
        if S.R13 >= S.R30 then S.pc = 0x616f8 else S.pc = 0x616f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616e0] = 4

EsoDoom.AotBlocks[0x616f0] = function(S)
        -- 0x000616f0 LUI
        S.R12 = 0x10000
        -- 0x000616f4 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000616f8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000616fc ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061700 BLTU
        if S.R14 < S.R12 then S.pc = 0x61720 else S.pc = 0x61704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616f0] = 5

EsoDoom.AotBlocks[0x616f8] = function(S)
        -- 0x000616f8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000616fc ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061700 BLTU
        if S.R14 < S.R12 then S.pc = 0x61720 else S.pc = 0x61704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x616f8] = 3

EsoDoom.AotBlocks[0x61704] = function(S)
        -- 0x00061704 SLLI
        S.R29 = BitAnd((S.R29 * 65536), 0xFFFFFFFF)
        -- 0x00061708 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x0006170c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061710 SLL
        S.R10 = BitAnd((S.R16 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061714 ADD
        S.R13 = BitAnd((S.R13 + S.R29), 0xFFFFFFFF)
        -- 0x00061718 BGEU
        if S.R10 >= S.R13 then S.pc = 0x619f8 else S.pc = 0x6171c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61704] = 6

EsoDoom.AotBlocks[0x6171c] = function(S)
        -- 0x0006171c BNE
        if S.R14 ~= S.R12 then S.pc = 0x619f8 else S.pc = 0x61720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6171c] = 1

EsoDoom.AotBlocks[0x61720] = function(S)
        -- 0x00061720 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00061724 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061728 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0006172c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061730 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061734 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061738 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006173c JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x61720] = 8

EsoDoom.AotBlocks[0x61724] = function(S)
        -- 0x00061724 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061728 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0006172c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061730 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061734 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061738 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006173c JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x61724] = 7

EsoDoom.AotBlocks[0x61740] = function(S)
        -- 0x00061740 BEQ
        if S.R12 == S.R0 then S.pc = 0x61964 else S.pc = 0x61744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61740] = 1

EsoDoom.AotBlocks[0x61744] = function(S)
        -- 0x00061744 LUI
        S.R14 = 0x10000
        -- 0x00061748 BGEU
        if S.R12 >= S.R14 then S.pc = 0x619b0 else S.pc = 0x6174c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61744] = 2

EsoDoom.AotBlocks[0x6174c] = function(S)
        -- 0x0006174c SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061750 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061754 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061758 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x0006175c AUIPC
        S.R14 = 0x48375c
        -- 0x00061760 ADDI
        S.R14 = BitAnd((S.R14 + (1160)), 0xFFFFFFFF)
        -- 0x00061764 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061768 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006176c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061770 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061774 BEQ
        if S.R13 == S.R14 then S.pc = 0x61998 else S.pc = 0x61778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6174c] = 11

EsoDoom.AotBlocks[0x6175c] = function(S)
        -- 0x0006175c AUIPC
        S.R14 = 0x48375c
        -- 0x00061760 ADDI
        S.R14 = BitAnd((S.R14 + (1160)), 0xFFFFFFFF)
        -- 0x00061764 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061768 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0006176c ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061770 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061774 BEQ
        if S.R13 == S.R14 then S.pc = 0x61998 else S.pc = 0x61778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6175c] = 7

EsoDoom.AotBlocks[0x61778] = function(S)
        -- 0x00061778 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0006177c SLL
        S.R18 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061780 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00061784 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061788 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006178c SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00061790 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R16, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061794 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061798 SLLI
        S.R20 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x0006179c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R13, S.R15), 0xFFFFFFFF)
        -- 0x000617a0 SLL
        S.R9 = BitAnd((S.R16 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x000617a4 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x000617a8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000617ac SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000617b0 JAL
        S.R1 = 0x617b4
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61778] = 15

EsoDoom.AotBlocks[0x617b4] = function(S)
        -- 0x000617b4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000617b8 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000617bc ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000617c0 JAL
        S.R1 = 0x617c4
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x617b4] = 4

EsoDoom.AotBlocks[0x617c4] = function(S)
        -- 0x000617c4 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x000617c8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000617cc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000617d0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000617d4 JAL
        S.R1 = 0x617d8
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x617c4] = 5

EsoDoom.AotBlocks[0x617d8] = function(S)
        -- 0x000617d8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000617dc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000617e0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000617e4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x000617e8 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61800 else S.pc = 0x617ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x617d8] = 5

EsoDoom.AotBlocks[0x617ec] = function(S)
        -- 0x000617ec ADD
        S.R13 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000617f0 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000617f4 BGEU
        if S.R13 >= S.R15 then S.pc = 0x617fc else S.pc = 0x617f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x617ec] = 3

EsoDoom.AotBlocks[0x617f8] = function(S)
        -- 0x000617f8 BGEU
        if S.R13 >= S.R18 then S.pc = 0x61a00 else S.pc = 0x617fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x617f8] = 1

EsoDoom.AotBlocks[0x617fc] = function(S)
        -- 0x000617fc ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00061800 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061804 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061808 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006180c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00061810 JAL
        S.R1 = 0x61814
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x617fc] = 6

EsoDoom.AotBlocks[0x61800] = function(S)
        -- 0x00061800 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061804 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061808 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006180c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00061810 JAL
        S.R1 = 0x61814
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61800] = 5

EsoDoom.AotBlocks[0x61814] = function(S)
        -- 0x00061814 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061818 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006181c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061820 JAL
        S.R1 = 0x61824
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61814] = 4

EsoDoom.AotBlocks[0x61824] = function(S)
        -- 0x00061824 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061828 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006182c SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061830 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00061834 JAL
        S.R1 = 0x61838
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61824] = 5

EsoDoom.AotBlocks[0x61838] = function(S)
        -- 0x00061838 SLLI
        S.R13 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x0006183c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061840 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061844 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061848 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x0006184c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061850 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61868 else S.pc = 0x61854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61838] = 7

EsoDoom.AotBlocks[0x61854] = function(S)
        -- 0x00061854 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00061858 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006185c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61864 else S.pc = 0x61860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61854] = 3

EsoDoom.AotBlocks[0x61860] = function(S)
        -- 0x00061860 BGEU
        if S.R15 >= S.R18 then S.pc = 0x61a18 else S.pc = 0x61864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61860] = 1

EsoDoom.AotBlocks[0x61864] = function(S)
        -- 0x00061864 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061868 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0006186c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061870 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061874 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061878 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006187c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061880 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061884 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061888 JAL
        S.R1 = 0x6188c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61864] = 10

EsoDoom.AotBlocks[0x61868] = function(S)
        -- 0x00061868 SLLI
        S.R11 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x0006186c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061870 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061874 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00061878 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006187c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061880 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061884 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061888 JAL
        S.R1 = 0x6188c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61868] = 9

EsoDoom.AotBlocks[0x61878] = function(S)
        -- 0x00061878 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0006187c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061880 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00061884 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061888 JAL
        S.R1 = 0x6188c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61878] = 5

EsoDoom.AotBlocks[0x6188c] = function(S)
        -- 0x0006188c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00061890 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061894 JAL
        S.R1 = 0x61898
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x6188c] = 3

EsoDoom.AotBlocks[0x61898] = function(S)
        -- 0x00061898 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0006189c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618a0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000618a4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000618a8 JAL
        S.R1 = 0x618ac
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61898] = 5

EsoDoom.AotBlocks[0x618ac] = function(S)
        -- 0x000618ac LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000618b0 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000618b4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000618b8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000618bc LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000618c0 BGEU
        if S.R13 >= S.R14 then S.pc = 0x618d8 else S.pc = 0x618c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x618ac] = 6

EsoDoom.AotBlocks[0x618c4] = function(S)
        -- 0x000618c4 ADD
        S.R12 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000618c8 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000618cc BGEU
        if S.R12 >= S.R14 then S.pc = 0x618d4 else S.pc = 0x618d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x618c4] = 3

EsoDoom.AotBlocks[0x618d0] = function(S)
        -- 0x000618d0 BGEU
        if S.R12 >= S.R18 then S.pc = 0x619d8 else S.pc = 0x618d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x618d0] = 1

EsoDoom.AotBlocks[0x618d4] = function(S)
        -- 0x000618d4 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x000618d8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000618dc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000618e0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618e4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000618e8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000618ec JAL
        S.R1 = 0x618f0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x618d4] = 7

EsoDoom.AotBlocks[0x618d8] = function(S)
        -- 0x000618d8 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000618dc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000618e0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000618e4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000618e8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000618ec JAL
        S.R1 = 0x618f0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x618d8] = 6

EsoDoom.AotBlocks[0x618f0] = function(S)
        -- 0x000618f0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000618f4 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000618f8 JAL
        S.R1 = 0x618fc
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x618f0] = 3

EsoDoom.AotBlocks[0x618fc] = function(S)
        -- 0x000618fc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061900 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061904 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061908 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0006190c JAL
        S.R1 = 0x61910
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x618fc] = 5

EsoDoom.AotBlocks[0x61910] = function(S)
        -- 0x00061910 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061914 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061918 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0006191c OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00061920 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061924 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061928 BGEU
        if S.R9 >= S.R16 then S.pc = 0x6193c else S.pc = 0x6192c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61910] = 7

EsoDoom.AotBlocks[0x6192c] = function(S)
        -- 0x0006192c ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x00061930 BGEU
        if S.R9 >= S.R16 then S.pc = 0x61938 else S.pc = 0x61934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6192c] = 2

EsoDoom.AotBlocks[0x61934] = function(S)
        -- 0x00061934 BGEU
        if S.R9 >= S.R18 then S.pc = 0x619d0 else S.pc = 0x61938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61934] = 1

EsoDoom.AotBlocks[0x61938] = function(S)
        -- 0x00061938 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0006193c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061940 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061944 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061948 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0006194c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061950 JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x61938] = 7

EsoDoom.AotBlocks[0x6193c] = function(S)
        -- 0x0006193c SLLI
        S.R10 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061940 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061944 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061948 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0006194c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061950 JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x6193c] = 6

EsoDoom.AotBlocks[0x61954] = function(S)
        -- 0x00061954 SLTIU
        S.R10 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061958 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x0006195c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00061960 JAL
        S.pc = 0x613c4
        return
end
EsoDoom.AotBlockInsnCounts[0x61954] = 4

EsoDoom.AotBlocks[0x61964] = function(S)
        -- 0x00061964 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061968 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006196c JAL
        S.pc = 0x6175c
        return
end
EsoDoom.AotBlockInsnCounts[0x61964] = 3

EsoDoom.AotBlocks[0x61970] = function(S)
        -- 0x00061970 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x00061974 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061978 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0006197c JAL
        S.pc = 0x6154c
        return
end
EsoDoom.AotBlockInsnCounts[0x61970] = 4

EsoDoom.AotBlocks[0x61980] = function(S)
        -- 0x00061980 SLTU
        S.R12 = (S.R16 < S.R12) and 1 or 0
        -- 0x00061984 SLTU
        S.R11 = (S.R13 < S.R15) and 1 or 0
        -- 0x00061988 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x0006198c OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R11, S.R12), 0xFFFFFFFF)
        -- 0x00061990 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061994 JAL
        S.pc = 0x614ec
        return
end
EsoDoom.AotBlockInsnCounts[0x61980] = 6

EsoDoom.AotBlocks[0x61998] = function(S)
        -- 0x00061998 SLLI
        S.R20 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0006199c SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000619a0 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000619a4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000619a8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000619ac JAL
        S.pc = 0x61878
        return
end
EsoDoom.AotBlockInsnCounts[0x61998] = 6

EsoDoom.AotBlocks[0x619b0] = function(S)
        -- 0x000619b0 LUI
        S.R14 = 0x1000000
        -- 0x000619b4 BGEU
        if S.R12 >= S.R14 then S.pc = 0x619c4 else S.pc = 0x619b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x619b0] = 2

EsoDoom.AotBlocks[0x619b8] = function(S)
        -- 0x000619b8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000619bc ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000619c0 JAL
        S.pc = 0x6175c
        return
end
EsoDoom.AotBlockInsnCounts[0x619b8] = 3

EsoDoom.AotBlocks[0x619c4] = function(S)
        -- 0x000619c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x000619c8 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000619cc JAL
        S.pc = 0x6175c
        return
end
EsoDoom.AotBlockInsnCounts[0x619c4] = 3

EsoDoom.AotBlocks[0x619d0] = function(S)
        -- 0x000619d0 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x000619d4 JAL
        S.pc = 0x6193c
        return
end
EsoDoom.AotBlockInsnCounts[0x619d0] = 2

EsoDoom.AotBlocks[0x619d8] = function(S)
        -- 0x000619d8 ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x000619dc ADD
        S.R13 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x000619e0 JAL
        S.pc = 0x618d8
        return
end
EsoDoom.AotBlockInsnCounts[0x619d8] = 3

EsoDoom.AotBlocks[0x619e4] = function(S)
        -- 0x000619e4 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x000619e8 JAL
        S.pc = 0x614c4
        return
end
EsoDoom.AotBlockInsnCounts[0x619e4] = 2

EsoDoom.AotBlocks[0x619ec] = function(S)
        -- 0x000619ec ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x000619f0 ADD
        S.R15 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x000619f4 JAL
        S.pc = 0x61464
        return
end
EsoDoom.AotBlockInsnCounts[0x619ec] = 3

EsoDoom.AotBlocks[0x619f8] = function(S)
        -- 0x000619f8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000619fc JAL
        S.pc = 0x61724
        return
end
EsoDoom.AotBlockInsnCounts[0x619f8] = 2

EsoDoom.AotBlocks[0x61a00] = function(S)
        -- 0x00061a00 ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x00061a04 ADD
        S.R14 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00061a08 JAL
        S.pc = 0x61800
        return
end
EsoDoom.AotBlockInsnCounts[0x61a00] = 3

EsoDoom.AotBlocks[0x61a0c] = function(S)
        -- 0x00061a0c ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061a10 ADD
        S.R14 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00061a14 JAL
        S.pc = 0x61688
        return
end
EsoDoom.AotBlockInsnCounts[0x61a0c] = 3

EsoDoom.AotBlocks[0x61a18] = function(S)
        -- 0x00061a18 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00061a1c ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00061a20 JAL
        S.pc = 0x61868
        return
end
EsoDoom.AotBlockInsnCounts[0x61a18] = 3

EsoDoom.AotBlocks[0x61a24] = function(S)
        -- 0x00061a24 ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x00061a28 ADD
        S.R15 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00061a2c JAL
        S.pc = 0x61618
        return
end
EsoDoom.AotBlockInsnCounts[0x61a24] = 3

EsoDoom.AotBlocks[0x61a30] = function(S)
        -- 0x00061a30 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00061a34 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00061a38 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061a3c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061a40 BNE
        if S.R13 ~= S.R0 then S.pc = 0x61bb0 else S.pc = 0x61a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a30] = 5

EsoDoom.AotBlocks[0x61a44] = function(S)
        -- 0x00061a44 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00061a48 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00061a4c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00061a50 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00061a54 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061a58 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061a5c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061a60 BGEU
        if S.R11 >= S.R12 then S.pc = 0x61df4 else S.pc = 0x61a64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a44] = 8

EsoDoom.AotBlocks[0x61a64] = function(S)
        -- 0x00061a64 LUI
        S.R15 = 0x10000
        -- 0x00061a68 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061a6c BLTU
        if S.R12 < S.R15 then S.pc = 0x61ffc else S.pc = 0x61a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a64] = 3

EsoDoom.AotBlocks[0x61a70] = function(S)
        -- 0x00061a70 LUI
        S.R15 = 0x1000000
        -- 0x00061a74 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061a78 BGEU
        if S.R12 >= S.R15 then S.pc = 0x61a80 else S.pc = 0x61a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a70] = 3

EsoDoom.AotBlocks[0x61a7c] = function(S)
        -- 0x00061a7c ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061a80 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061a84 AUIPC
        S.R15 = 0x483a84
        -- 0x00061a88 ADDI
        S.R15 = BitAnd((S.R15 + (352)), 0xFFFFFFFF)
        -- 0x00061a8c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061a90 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061a94 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061a98 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061a9c BEQ
        if S.R15 == S.R13 then S.pc = 0x61ab8 else S.pc = 0x61aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a7c] = 9

EsoDoom.AotBlocks[0x61a80] = function(S)
        -- 0x00061a80 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061a84 AUIPC
        S.R15 = 0x483a84
        -- 0x00061a88 ADDI
        S.R15 = BitAnd((S.R15 + (352)), 0xFFFFFFFF)
        -- 0x00061a8c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061a90 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061a94 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061a98 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061a9c BEQ
        if S.R15 == S.R13 then S.pc = 0x61ab8 else S.pc = 0x61aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61a80] = 8

EsoDoom.AotBlocks[0x61aa0] = function(S)
        -- 0x00061aa0 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00061aa4 SLL
        S.R16 = BitAnd((S.R10 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061aa8 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061aac SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061ab0 SLL
        S.R8 = BitAnd((S.R14 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00061ab4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00061ab8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061abc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ac0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061ac4 SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061ac8 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00061acc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061ad0 JAL
        S.R1 = 0x61ad4
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61aa0] = 13

EsoDoom.AotBlocks[0x61ab8] = function(S)
        -- 0x00061ab8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061abc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ac0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061ac4 SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061ac8 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x00061acc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061ad0 JAL
        S.R1 = 0x61ad4
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61ab8] = 7

EsoDoom.AotBlocks[0x61ad4] = function(S)
        -- 0x00061ad4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061ad8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061adc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061ae0 JAL
        S.R1 = 0x61ae4
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61ad4] = 4

EsoDoom.AotBlocks[0x61ae4] = function(S)
        -- 0x00061ae4 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061ae8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061aec SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061af0 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061af4 JAL
        S.R1 = 0x61af8
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61ae4] = 5

EsoDoom.AotBlocks[0x61af8] = function(S)
        -- 0x00061af8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061afc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061b00 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061b04 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061b08 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61b20 else S.pc = 0x61b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61af8] = 5

EsoDoom.AotBlocks[0x61b0c] = function(S)
        -- 0x00061b0c ADD
        S.R13 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061b10 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061b14 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61b1c else S.pc = 0x61b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b0c] = 3

EsoDoom.AotBlocks[0x61b14] = function(S)
        -- 0x00061b14 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61b1c else S.pc = 0x61b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b14] = 1

EsoDoom.AotBlocks[0x61b18] = function(S)
        -- 0x00061b18 BGEU
        if S.R13 >= S.R9 then S.pc = 0x62098 else S.pc = 0x61b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b18] = 1

EsoDoom.AotBlocks[0x61b1c] = function(S)
        -- 0x00061b1c ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061b20 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061b24 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061b28 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b2c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061b30 JAL
        S.R1 = 0x61b34
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61b1c] = 6

EsoDoom.AotBlocks[0x61b20] = function(S)
        -- 0x00061b20 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061b24 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061b28 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b2c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061b30 JAL
        S.R1 = 0x61b34
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61b20] = 5

EsoDoom.AotBlocks[0x61b34] = function(S)
        -- 0x00061b34 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061b38 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061b3c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061b40 JAL
        S.R1 = 0x61b44
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61b34] = 4

EsoDoom.AotBlocks[0x61b44] = function(S)
        -- 0x00061b44 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061b48 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061b4c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061b50 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00061b54 JAL
        S.R1 = 0x61b58
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61b44] = 5

EsoDoom.AotBlocks[0x61b58] = function(S)
        -- 0x00061b58 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061b5c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061b60 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061b64 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R10), 0xFFFFFFFF)
        -- 0x00061b68 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061b6c BGEU
        if S.R8 >= S.R13 then S.pc = 0x61b80 else S.pc = 0x61b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b58] = 6

EsoDoom.AotBlocks[0x61b70] = function(S)
        -- 0x00061b70 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00061b74 BGEU
        if S.R8 >= S.R13 then S.pc = 0x61b7c else S.pc = 0x61b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b70] = 2

EsoDoom.AotBlocks[0x61b78] = function(S)
        -- 0x00061b78 BGEU
        if S.R8 >= S.R9 then S.pc = 0x62090 else S.pc = 0x61b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b78] = 1

EsoDoom.AotBlocks[0x61b7c] = function(S)
        -- 0x00061b7c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061b80 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061b84 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061b88 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061b8c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061b90 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061b94 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061b98 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061b9c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061ba0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061ba4 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ba8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061bac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b7c] = 13

EsoDoom.AotBlocks[0x61b80] = function(S)
        -- 0x00061b80 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061b84 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061b88 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061b8c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061b90 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061b94 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061b98 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061b9c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061ba0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061ba4 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ba8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061bac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b80] = 12

EsoDoom.AotBlocks[0x61b8c] = function(S)
        -- 0x00061b8c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061b90 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061b94 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061b98 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061b9c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061ba0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061ba4 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061ba8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061bac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61b8c] = 9

EsoDoom.AotBlocks[0x61bb0] = function(S)
        -- 0x00061bb0 BGEU
        if S.R11 >= S.R13 then S.pc = 0x61bcc else S.pc = 0x61bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bb0] = 1

EsoDoom.AotBlocks[0x61bb4] = function(S)
        -- 0x00061bb4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061bb8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061bbc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061bc0 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061bc4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061bc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bb4] = 6

EsoDoom.AotBlocks[0x61bbc] = function(S)
        -- 0x00061bbc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061bc0 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061bc4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061bc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bbc] = 4

EsoDoom.AotBlocks[0x61bcc] = function(S)
        -- 0x00061bcc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00061bd0 LUI
        S.R15 = 0x10000
        -- 0x00061bd4 BLTU
        if S.R13 < S.R15 then S.pc = 0x62018 else S.pc = 0x61bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bcc] = 3

EsoDoom.AotBlocks[0x61bd8] = function(S)
        -- 0x00061bd8 LUI
        S.R15 = 0x1000000
        -- 0x00061bdc ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00061be0 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61be8 else S.pc = 0x61be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61bd8] = 3

EsoDoom.AotBlocks[0x61be4] = function(S)
        -- 0x00061be4 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00061be8 AUIPC
        S.R15 = 0x483be8
        -- 0x00061bec ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00061bf0 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061bf4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00061bf8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061bfc ADDI
        S.R9 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061c00 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061c04 BEQ
        if S.R15 == S.R9 then S.pc = 0x62028 else S.pc = 0x61c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61be4] = 9

EsoDoom.AotBlocks[0x61be8] = function(S)
        -- 0x00061be8 AUIPC
        S.R15 = 0x483be8
        -- 0x00061bec ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00061bf0 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061bf4 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00061bf8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061bfc ADDI
        S.R9 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061c00 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00061c04 BEQ
        if S.R15 == S.R9 then S.pc = 0x62028 else S.pc = 0x61c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61be8] = 8

EsoDoom.AotBlocks[0x61c08] = function(S)
        -- 0x00061c08 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00061c0c SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061c10 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061c14 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00061c18 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061c1c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00061c20 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00061c24 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061c28 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061c2c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00061c30 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00061c34 SLLI
        S.R8 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061c38 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061c3c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061c40 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c44 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061c48 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061c4c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061c50 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061c54 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061c58 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061c5c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00061c60 SLL
        S.R21 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061c64 JAL
        S.R1 = 0x61c68
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61c08] = 24

EsoDoom.AotBlocks[0x61c40] = function(S)
        -- 0x00061c40 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061c44 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061c48 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00061c4c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061c50 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061c54 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00061c58 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061c5c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00061c60 SLL
        S.R21 = BitAnd((S.R12 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061c64 JAL
        S.R1 = 0x61c68
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61c40] = 10

EsoDoom.AotBlocks[0x61c68] = function(S)
        -- 0x00061c68 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061c6c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061c70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061c74 JAL
        S.R1 = 0x61c78
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61c68] = 4

EsoDoom.AotBlocks[0x61c78] = function(S)
        -- 0x00061c78 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061c7c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061c80 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061c84 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061c88 JAL
        S.R1 = 0x61c8c
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61c78] = 5

EsoDoom.AotBlocks[0x61c8c] = function(S)
        -- 0x00061c8c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061c90 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061c94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061c98 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061c9c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061ca0 BGEU
        if S.R15 >= S.R8 then S.pc = 0x61cb8 else S.pc = 0x61ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61c8c] = 6

EsoDoom.AotBlocks[0x61ca4] = function(S)
        -- 0x00061ca4 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061ca8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061cac BGEU
        if S.R12 >= S.R8 then S.pc = 0x61cb4 else S.pc = 0x61cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ca4] = 3

EsoDoom.AotBlocks[0x61cb0] = function(S)
        -- 0x00061cb0 BGEU
        if S.R12 >= S.R13 then S.pc = 0x620d0 else S.pc = 0x61cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61cb0] = 1

EsoDoom.AotBlocks[0x61cb4] = function(S)
        -- 0x00061cb4 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061cb8 SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00061cbc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061cc0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061cc4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061cc8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00061ccc JAL
        S.R1 = 0x61cd0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61cb4] = 7

EsoDoom.AotBlocks[0x61cb8] = function(S)
        -- 0x00061cb8 SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00061cbc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061cc0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061cc4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061cc8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00061ccc JAL
        S.R1 = 0x61cd0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61cb8] = 6

EsoDoom.AotBlocks[0x61cd0] = function(S)
        -- 0x00061cd0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061cd4 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061cd8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00061cdc JAL
        S.R1 = 0x61ce0
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61cd0] = 4

EsoDoom.AotBlocks[0x61ce0] = function(S)
        -- 0x00061ce0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061ce4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061ce8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00061cec JAL
        S.R1 = 0x61cf0
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61ce0] = 4

EsoDoom.AotBlocks[0x61cf0] = function(S)
        -- 0x00061cf0 SLLI
        S.R15 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x00061cf4 LW
        S.R17 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061cf8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061cfc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061d00 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061d04 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061d08 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061d0c BGEU
        if S.R15 >= S.R17 then S.pc = 0x61d28 else S.pc = 0x61d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61cf0] = 8

EsoDoom.AotBlocks[0x61d10] = function(S)
        -- 0x00061d10 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061d14 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061d18 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061d1c BGEU
        if S.R11 >= S.R17 then S.pc = 0x61d24 else S.pc = 0x61d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d10] = 4

EsoDoom.AotBlocks[0x61d14] = function(S)
        -- 0x00061d14 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00061d18 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00061d1c BGEU
        if S.R11 >= S.R17 then S.pc = 0x61d24 else S.pc = 0x61d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d14] = 3

EsoDoom.AotBlocks[0x61d20] = function(S)
        -- 0x00061d20 BGEU
        if S.R11 >= S.R13 then S.pc = 0x620b8 else S.pc = 0x61d24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d20] = 1

EsoDoom.AotBlocks[0x61d24] = function(S)
        -- 0x00061d24 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061d28 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061d2c SLLI
        S.R10 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061d30 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00061d34 SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061d38 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00061d3c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061d40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061d44 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061d48 JAL
        S.R1 = 0x61d4c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61d24] = 10

EsoDoom.AotBlocks[0x61d28] = function(S)
        -- 0x00061d28 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00061d2c SLLI
        S.R10 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061d30 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00061d34 SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061d38 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00061d3c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061d40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00061d44 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061d48 JAL
        S.R1 = 0x61d4c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61d28] = 9

EsoDoom.AotBlocks[0x61d4c] = function(S)
        -- 0x00061d4c ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d50 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061d54 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00061d58 JAL
        S.R1 = 0x61d5c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61d4c] = 4

EsoDoom.AotBlocks[0x61d5c] = function(S)
        -- 0x00061d5c SLLI
        S.R11 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061d60 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d64 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00061d68 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061d6c JAL
        S.R1 = 0x61d70
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61d5c] = 5

EsoDoom.AotBlocks[0x61d70] = function(S)
        -- 0x00061d70 ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061d74 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00061d78 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00061d7c JAL
        S.R1 = 0x61d80
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61d70] = 4

EsoDoom.AotBlocks[0x61d80] = function(S)
        -- 0x00061d80 ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00061d84 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061d88 ADD
        S.R13 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x00061d8c BGEU
        if S.R13 >= S.R29 then S.pc = 0x61d98 else S.pc = 0x61d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d80] = 4

EsoDoom.AotBlocks[0x61d90] = function(S)
        -- 0x00061d90 LUI
        S.R12 = 0x10000
        -- 0x00061d94 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00061d98 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061d9c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061da0 BLTU
        if S.R17 < S.R12 then S.pc = 0x61dc0 else S.pc = 0x61da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d90] = 5

EsoDoom.AotBlocks[0x61d98] = function(S)
        -- 0x00061d98 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00061d9c ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x00061da0 BLTU
        if S.R17 < S.R12 then S.pc = 0x61dc0 else S.pc = 0x61da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61d98] = 3

EsoDoom.AotBlocks[0x61da4] = function(S)
        -- 0x00061da4 SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00061da8 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00061dac SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00061db0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00061db4 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00061db8 BGEU
        if S.R14 >= S.R13 then S.pc = 0x620a4 else S.pc = 0x61dbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x61da4] = 6

EsoDoom.AotBlocks[0x61dbc] = function(S)
        -- 0x00061dbc BNE
        if S.R17 ~= S.R12 then S.pc = 0x620a4 else S.pc = 0x61dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61dbc] = 1

EsoDoom.AotBlocks[0x61dc0] = function(S)
        -- 0x00061dc0 ADDI
        S.R10 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00061dc4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061dc8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061dcc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061dd0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061dd4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061dd8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061ddc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061de0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061de4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061de8 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061dec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061df0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61dc0] = 13

EsoDoom.AotBlocks[0x61dc4] = function(S)
        -- 0x00061dc4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00061dc8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00061dcc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00061dd0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00061dd4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00061dd8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00061ddc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00061de0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061de4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00061de8 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00061dec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00061df0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61dc4] = 12

EsoDoom.AotBlocks[0x61df4] = function(S)
        -- 0x00061df4 BEQ
        if S.R12 == S.R0 then S.pc = 0x6200c else S.pc = 0x61df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61df4] = 1

EsoDoom.AotBlocks[0x61df8] = function(S)
        -- 0x00061df8 LUI
        S.R15 = 0x10000
        -- 0x00061dfc BGEU
        if S.R12 >= S.R15 then S.pc = 0x6205c else S.pc = 0x61e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61df8] = 2

EsoDoom.AotBlocks[0x61e00] = function(S)
        -- 0x00061e00 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00061e04 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00061e08 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00061e0c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00061e10 AUIPC
        S.R15 = 0x483e10
        -- 0x00061e14 ADDI
        S.R15 = BitAnd((S.R15 + (-556)), 0xFFFFFFFF)
        -- 0x00061e18 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061e1c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061e20 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061e24 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061e28 BEQ
        if S.R13 == S.R15 then S.pc = 0x62044 else S.pc = 0x61e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e00] = 11

EsoDoom.AotBlocks[0x61e10] = function(S)
        -- 0x00061e10 AUIPC
        S.R15 = 0x483e10
        -- 0x00061e14 ADDI
        S.R15 = BitAnd((S.R15 + (-556)), 0xFFFFFFFF)
        -- 0x00061e18 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00061e1c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00061e20 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00061e24 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00061e28 BEQ
        if S.R13 == S.R15 then S.pc = 0x62044 else S.pc = 0x61e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e10] = 7

EsoDoom.AotBlocks[0x61e2c] = function(S)
        -- 0x00061e2c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00061e30 SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061e34 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00061e38 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R10, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061e3c SLL
        S.R16 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061e40 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00061e44 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061e48 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061e4c SLLI
        S.R19 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00061e50 SLL
        S.R8 = BitAnd((S.R14 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00061e54 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00061e58 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x00061e5c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00061e60 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00061e64 JAL
        S.R1 = 0x61e68
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61e2c] = 15

EsoDoom.AotBlocks[0x61e68] = function(S)
        -- 0x00061e68 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e6c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061e70 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061e74 JAL
        S.R1 = 0x61e78
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61e68] = 4

EsoDoom.AotBlocks[0x61e78] = function(S)
        -- 0x00061e78 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061e7c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061e80 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061e84 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061e88 JAL
        S.R1 = 0x61e8c
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61e78] = 5

EsoDoom.AotBlocks[0x61e8c] = function(S)
        -- 0x00061e8c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061e90 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061e94 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00061e98 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00061e9c BGEU
        if S.R15 >= S.R14 then S.pc = 0x61eb4 else S.pc = 0x61ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61e8c] = 5

EsoDoom.AotBlocks[0x61ea0] = function(S)
        -- 0x00061ea0 ADD
        S.R13 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00061ea4 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061ea8 BGEU
        if S.R13 >= S.R14 then S.pc = 0x61eb0 else S.pc = 0x61eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x61ea0] = 3

EsoDoom.AotBlocks[0x61eac] = function(S)
        -- 0x00061eac BGEU
        if S.R13 >= S.R9 then S.pc = 0x620ac else S.pc = 0x61eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61eac] = 1

EsoDoom.AotBlocks[0x61eb0] = function(S)
        -- 0x00061eb0 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00061eb4 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061eb8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061ebc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061ec0 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061ec4 JAL
        S.R1 = 0x61ec8
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61eb0] = 6

EsoDoom.AotBlocks[0x61eb4] = function(S)
        -- 0x00061eb4 SUB
        S.R14 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00061eb8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061ebc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061ec0 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061ec4 JAL
        S.R1 = 0x61ec8
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61eb4] = 5

EsoDoom.AotBlocks[0x61ec8] = function(S)
        -- 0x00061ec8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061ecc SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061ed0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061ed4 JAL
        S.R1 = 0x61ed8
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61ec8] = 4

EsoDoom.AotBlocks[0x61ed8] = function(S)
        -- 0x00061ed8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061edc ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061ee0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061ee4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061ee8 JAL
        S.R1 = 0x61eec
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61ed8] = 5

EsoDoom.AotBlocks[0x61eec] = function(S)
        -- 0x00061eec SLLI
        S.R14 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061ef0 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061ef4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00061ef8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061efc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061f00 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061f04 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61f1c else S.pc = 0x61f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61eec] = 7

EsoDoom.AotBlocks[0x61f08] = function(S)
        -- 0x00061f08 ADD
        S.R12 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061f0c ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00061f10 BGEU
        if S.R12 >= S.R15 then S.pc = 0x61f18 else S.pc = 0x61f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f08] = 3

EsoDoom.AotBlocks[0x61f14] = function(S)
        -- 0x00061f14 BGEU
        if S.R12 >= S.R9 then S.pc = 0x620c4 else S.pc = 0x61f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f14] = 1

EsoDoom.AotBlocks[0x61f18] = function(S)
        -- 0x00061f18 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00061f1c SLLI
        S.R16 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061f20 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061f24 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00061f28 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061f2c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f30 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f34 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061f38 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f3c JAL
        S.R1 = 0x61f40
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61f18] = 10

EsoDoom.AotBlocks[0x61f1c] = function(S)
        -- 0x00061f1c SLLI
        S.R16 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00061f20 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00061f24 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00061f28 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061f2c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f30 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f34 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061f38 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f3c JAL
        S.R1 = 0x61f40
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61f1c] = 9

EsoDoom.AotBlocks[0x61f2c] = function(S)
        -- 0x00061f2c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f30 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f34 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00061f38 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00061f3c JAL
        S.R1 = 0x61f40
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61f2c] = 5

EsoDoom.AotBlocks[0x61f40] = function(S)
        -- 0x00061f40 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061f44 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00061f48 JAL
        S.R1 = 0x61f4c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61f40] = 3

EsoDoom.AotBlocks[0x61f4c] = function(S)
        -- 0x00061f4c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f50 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f54 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061f58 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f5c JAL
        S.R1 = 0x61f60
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61f4c] = 5

EsoDoom.AotBlocks[0x61f60] = function(S)
        -- 0x00061f60 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061f64 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061f68 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061f6c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00061f70 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061f74 BGEU
        if S.R14 >= S.R15 then S.pc = 0x61f8c else S.pc = 0x61f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f60] = 6

EsoDoom.AotBlocks[0x61f78] = function(S)
        -- 0x00061f78 ADD
        S.R13 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00061f7c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00061f80 BGEU
        if S.R13 >= S.R15 then S.pc = 0x61f88 else S.pc = 0x61f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f78] = 3

EsoDoom.AotBlocks[0x61f84] = function(S)
        -- 0x00061f84 BGEU
        if S.R13 >= S.R9 then S.pc = 0x62084 else S.pc = 0x61f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61f84] = 1

EsoDoom.AotBlocks[0x61f88] = function(S)
        -- 0x00061f88 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00061f8c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061f90 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f94 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f98 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00061f9c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061fa0 JAL
        S.R1 = 0x61fa4
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61f88] = 7

EsoDoom.AotBlocks[0x61f8c] = function(S)
        -- 0x00061f8c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00061f90 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00061f94 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061f98 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00061f9c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00061fa0 JAL
        S.R1 = 0x61fa4
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x61f8c] = 6

EsoDoom.AotBlocks[0x61fa4] = function(S)
        -- 0x00061fa4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00061fa8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00061fac JAL
        S.R1 = 0x61fb0
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x61fa4] = 3

EsoDoom.AotBlocks[0x61fb0] = function(S)
        -- 0x00061fb0 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x00061fb4 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00061fb8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00061fbc SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00061fc0 JAL
        S.R1 = 0x61fc4
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x61fb0] = 5

EsoDoom.AotBlocks[0x61fc4] = function(S)
        -- 0x00061fc4 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00061fc8 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00061fcc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00061fd0 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R10), 0xFFFFFFFF)
        -- 0x00061fd4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00061fd8 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00061fdc BGEU
        if S.R8 >= S.R13 then S.pc = 0x61ff0 else S.pc = 0x61fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fc4] = 7

EsoDoom.AotBlocks[0x61fe0] = function(S)
        -- 0x00061fe0 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00061fe4 BGEU
        if S.R8 >= S.R13 then S.pc = 0x61fec else S.pc = 0x61fe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fe0] = 2

EsoDoom.AotBlocks[0x61fe8] = function(S)
        -- 0x00061fe8 BGEU
        if S.R8 >= S.R9 then S.pc = 0x6207c else S.pc = 0x61fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x61fe8] = 1

EsoDoom.AotBlocks[0x61fec] = function(S)
        -- 0x00061fec ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00061ff0 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061ff4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061ff8 JAL
        S.pc = 0x61b8c
        return
end
EsoDoom.AotBlockInsnCounts[0x61fec] = 4

EsoDoom.AotBlocks[0x61ff0] = function(S)
        -- 0x00061ff0 SLLI
        S.R13 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00061ff4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00061ff8 JAL
        S.pc = 0x61b8c
        return
end
EsoDoom.AotBlockInsnCounts[0x61ff0] = 3

EsoDoom.AotBlocks[0x61ffc] = function(S)
        -- 0x00061ffc SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00062000 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00062004 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00062008 JAL
        S.pc = 0x61a80
        return
end
EsoDoom.AotBlockInsnCounts[0x61ffc] = 4

EsoDoom.AotBlocks[0x6200c] = function(S)
        -- 0x0006200c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062010 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062014 JAL
        S.pc = 0x61e10
        return
end
EsoDoom.AotBlockInsnCounts[0x6200c] = 3

EsoDoom.AotBlocks[0x62018] = function(S)
        -- 0x00062018 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x0006201c SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00062020 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00062024 JAL
        S.pc = 0x61be8
        return
end
EsoDoom.AotBlockInsnCounts[0x62018] = 4

EsoDoom.AotBlocks[0x62028] = function(S)
        -- 0x00062028 SLTU
        S.R12 = (S.R14 < S.R12) and 1 or 0
        -- 0x0006202c SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062030 SLTU
        S.R13 = (S.R13 < S.R10) and 1 or 0
        -- 0x00062034 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062038 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0006203c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062040 JAL
        S.pc = 0x61bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x62028] = 7

EsoDoom.AotBlocks[0x62044] = function(S)
        -- 0x00062044 SLLI
        S.R19 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00062048 SUB
        S.R14 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x0006204c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062050 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00062054 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062058 JAL
        S.pc = 0x61f2c
        return
end
EsoDoom.AotBlockInsnCounts[0x62044] = 6

EsoDoom.AotBlocks[0x6205c] = function(S)
        -- 0x0006205c LUI
        S.R15 = 0x1000000
        -- 0x00062060 BGEU
        if S.R12 >= S.R15 then S.pc = 0x62070 else S.pc = 0x62064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6205c] = 2

EsoDoom.AotBlocks[0x62064] = function(S)
        -- 0x00062064 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00062068 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006206c JAL
        S.pc = 0x61e10
        return
end
EsoDoom.AotBlockInsnCounts[0x62064] = 3

EsoDoom.AotBlocks[0x62070] = function(S)
        -- 0x00062070 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x00062074 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00062078 JAL
        S.pc = 0x61e10
        return
end
EsoDoom.AotBlockInsnCounts[0x62070] = 3

EsoDoom.AotBlocks[0x6207c] = function(S)
        -- 0x0006207c ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00062080 JAL
        S.pc = 0x61ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x6207c] = 2

EsoDoom.AotBlocks[0x62084] = function(S)
        -- 0x00062084 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x00062088 ADD
        S.R14 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0006208c JAL
        S.pc = 0x61f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x62084] = 3

EsoDoom.AotBlocks[0x62090] = function(S)
        -- 0x00062090 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x00062094 JAL
        S.pc = 0x61b80
        return
end
EsoDoom.AotBlockInsnCounts[0x62090] = 2

EsoDoom.AotBlocks[0x62098] = function(S)
        -- 0x00062098 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x0006209c ADD
        S.R14 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000620a0 JAL
        S.pc = 0x61b20
        return
end
EsoDoom.AotBlockInsnCounts[0x62098] = 3

EsoDoom.AotBlocks[0x620a4] = function(S)
        -- 0x000620a4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000620a8 JAL
        S.pc = 0x61dc4
        return
end
EsoDoom.AotBlockInsnCounts[0x620a4] = 2

EsoDoom.AotBlocks[0x620ac] = function(S)
        -- 0x000620ac ADDI
        S.R21 = BitAnd((S.R21 + (-2)), 0xFFFFFFFF)
        -- 0x000620b0 ADD
        S.R15 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000620b4 JAL
        S.pc = 0x61eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x620ac] = 3

EsoDoom.AotBlocks[0x620b8] = function(S)
        -- 0x000620b8 ADDI
        S.R12 = BitAnd((S.R12 + (-2)), 0xFFFFFFFF)
        -- 0x000620bc ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000620c0 JAL
        S.pc = 0x61d28
        return
end
EsoDoom.AotBlockInsnCounts[0x620b8] = 3

EsoDoom.AotBlocks[0x620c4] = function(S)
        -- 0x000620c4 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x000620c8 ADD
        S.R14 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000620cc JAL
        S.pc = 0x61f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x620c4] = 3

EsoDoom.AotBlocks[0x620d0] = function(S)
        -- 0x000620d0 ADDI
        S.R20 = BitAnd((S.R20 + (-2)), 0xFFFFFFFF)
        -- 0x000620d4 ADD
        S.R15 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000620d8 JAL
        S.pc = 0x61cb8
        return
end
EsoDoom.AotBlockInsnCounts[0x620d0] = 3

EsoDoom.AotBlocks[0x620dc] = function(S)
        -- 0x000620dc ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000620e0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000620e4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000620e8 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000620ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x6225c else S.pc = 0x620f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x620dc] = 5

EsoDoom.AotBlocks[0x620f0] = function(S)
        -- 0x000620f0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000620f4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000620f8 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000620fc SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00062100 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00062104 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00062108 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006210c BGEU
        if S.R11 >= S.R12 then S.pc = 0x624b4 else S.pc = 0x62110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x620f0] = 8

EsoDoom.AotBlocks[0x62110] = function(S)
        -- 0x00062110 LUI
        S.R13 = 0x10000
        -- 0x00062114 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062118 BLTU
        if S.R12 < S.R13 then S.pc = 0x62684 else S.pc = 0x6211c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62110] = 3

EsoDoom.AotBlocks[0x6211c] = function(S)
        -- 0x0006211c LUI
        S.R13 = 0x1000000
        -- 0x00062120 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00062124 BGEU
        if S.R12 >= S.R13 then S.pc = 0x6212c else S.pc = 0x62128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6211c] = 3

EsoDoom.AotBlocks[0x62128] = function(S)
        -- 0x00062128 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0006212c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062130 AUIPC
        S.R13 = 0x484130
        -- 0x00062134 ADDI
        S.R13 = BitAnd((S.R13 + (-1356)), 0xFFFFFFFF)
        -- 0x00062138 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0006213c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062140 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062144 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00062148 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0006214c BEQ
        if S.R13 == S.R10 then S.pc = 0x62164 else S.pc = 0x62150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62128] = 10

EsoDoom.AotBlocks[0x6212c] = function(S)
        -- 0x0006212c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062130 AUIPC
        S.R13 = 0x484130
        -- 0x00062134 ADDI
        S.R13 = BitAnd((S.R13 + (-1356)), 0xFFFFFFFF)
        -- 0x00062138 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0006213c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062140 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062144 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00062148 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0006214c BEQ
        if S.R13 == S.R10 then S.pc = 0x62164 else S.pc = 0x62150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6212c] = 9

EsoDoom.AotBlocks[0x62150] = function(S)
        -- 0x00062150 SLL
        S.R16 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062154 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00062158 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x0006215c SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062160 SLL
        S.R18 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062164 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00062168 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006216c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062170 SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062174 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00062178 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0006217c JAL
        S.R1 = 0x62180
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x62150] = 12

EsoDoom.AotBlocks[0x62164] = function(S)
        -- 0x00062164 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00062168 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0006216c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062170 SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062174 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00062178 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0006217c JAL
        S.R1 = 0x62180
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x62164] = 7

EsoDoom.AotBlocks[0x62180] = function(S)
        -- 0x00062180 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062184 JAL
        S.R1 = 0x62188
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62180] = 2

EsoDoom.AotBlocks[0x62188] = function(S)
        -- 0x00062188 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006218c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062190 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062194 JAL
        S.R1 = 0x62198
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62188] = 4

EsoDoom.AotBlocks[0x62198] = function(S)
        -- 0x00062198 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0006219c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000621a0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000621a4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000621a8 BGEU
        if S.R15 >= S.R13 then S.pc = 0x621cc else S.pc = 0x621ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x62198] = 5

EsoDoom.AotBlocks[0x621ac] = function(S)
        -- 0x000621ac ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000621b0 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x000621b4 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x000621b8 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x000621bc AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x000621c0 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000621c4 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x000621c8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000621cc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000621d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000621d4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000621d8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000621dc JAL
        S.R1 = 0x621e0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x621ac] = 13

EsoDoom.AotBlocks[0x621cc] = function(S)
        -- 0x000621cc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000621d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000621d4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000621d8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000621dc JAL
        S.R1 = 0x621e0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x621cc] = 5

EsoDoom.AotBlocks[0x621e0] = function(S)
        -- 0x000621e0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000621e4 JAL
        S.R1 = 0x621e8
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x621e0] = 2

EsoDoom.AotBlocks[0x621e8] = function(S)
        -- 0x000621e8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000621ec LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000621f0 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000621f4 JAL
        S.R1 = 0x621f8
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x621e8] = 4

EsoDoom.AotBlocks[0x621f8] = function(S)
        -- 0x000621f8 SLLI
        S.R15 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000621fc LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062200 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062204 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062208 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006220c BGEU
        if S.R10 >= S.R14 then S.pc = 0x62230 else S.pc = 0x62210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x621f8] = 6

EsoDoom.AotBlocks[0x62210] = function(S)
        -- 0x00062210 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00062214 SLTU
        S.R13 = (S.R10 < S.R9) and 1 or 0
        -- 0x00062218 SLTU
        S.R15 = (S.R10 < S.R14) and 1 or 0
        -- 0x0006221c SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x00062220 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00062224 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00062228 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R9)
        -- 0x0006222c ADD
        S.R10 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00062230 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00062234 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062238 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006223c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062240 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062244 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062248 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0006224c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062250 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062254 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062258 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62210] = 19

EsoDoom.AotBlocks[0x62230] = function(S)
        -- 0x00062230 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00062234 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062238 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0006223c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062240 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062244 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062248 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0006224c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062250 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062254 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062258 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62230] = 11

EsoDoom.AotBlocks[0x62250] = function(S)
        -- 0x00062250 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062254 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062258 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62250] = 3

EsoDoom.AotBlocks[0x6225c] = function(S)
        -- 0x0006225c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062260 BLTU
        if S.R11 < S.R13 then S.pc = 0x62250 else S.pc = 0x62264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6225c] = 2

EsoDoom.AotBlocks[0x62264] = function(S)
        -- 0x00062264 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062268 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0006226c LUI
        S.R11 = 0x10000
        -- 0x00062270 BLTU
        if S.R13 < S.R11 then S.pc = 0x626a0 else S.pc = 0x62274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62264] = 4

EsoDoom.AotBlocks[0x62274] = function(S)
        -- 0x00062274 LUI
        S.R10 = 0x1000000
        -- 0x00062278 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006227c BGEU
        if S.R13 >= S.R10 then S.pc = 0x62284 else S.pc = 0x62280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62274] = 3

EsoDoom.AotBlocks[0x62280] = function(S)
        -- 0x00062280 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00062284 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062288 AUIPC
        S.R10 = 0x484288
        -- 0x0006228c ADDI
        S.R10 = BitAnd((S.R10 + (-1700)), 0xFFFFFFFF)
        -- 0x00062290 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00062294 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062298 ADDI
        S.R16 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006229c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x000622a0 BEQ
        if S.R9 == S.R16 then S.pc = 0x626b0 else S.pc = 0x622a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62280] = 9

EsoDoom.AotBlocks[0x62284] = function(S)
        -- 0x00062284 SRL
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00062288 AUIPC
        S.R10 = 0x484288
        -- 0x0006228c ADDI
        S.R10 = BitAnd((S.R10 + (-1700)), 0xFFFFFFFF)
        -- 0x00062290 ADD
        S.R10 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00062294 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00062298 ADDI
        S.R16 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006229c ADD
        S.R9 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x000622a0 BEQ
        if S.R9 == S.R16 then S.pc = 0x626b0 else S.pc = 0x622a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62284] = 8

EsoDoom.AotBlocks[0x622a4] = function(S)
        -- 0x000622a4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000622a8 SUB
        S.R8 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x000622ac SRL
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R12, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x000622b0 SLL
        S.R13 = BitAnd((S.R13 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000622b4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000622b8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x000622bc SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x000622c0 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, S.R9 % 0x20), 0xFFFFFFFF)
        -- 0x000622c4 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000622c8 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000622cc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x000622d0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000622d4 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000622d8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000622dc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000622e0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000622e4 SLLI
        S.R21 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x000622e8 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x000622ec SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000622f0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000622f4 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x000622f8 SLL
        S.R23 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000622fc SLL
        S.R24 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062300 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x00062304 JAL
        S.R1 = 0x62308
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x622a4] = 25

EsoDoom.AotBlocks[0x62308] = function(S)
        -- 0x00062308 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006230c ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062310 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00062314 JAL
        S.R1 = 0x62318
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62308] = 4

EsoDoom.AotBlocks[0x62318] = function(S)
        -- 0x00062318 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0006231c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062320 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00062324 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062328 JAL
        S.R1 = 0x6232c
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62318] = 5

EsoDoom.AotBlocks[0x6232c] = function(S)
        -- 0x0006232c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062330 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062334 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00062338 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006233c BGEU
        if S.R15 >= S.R14 then S.pc = 0x62354 else S.pc = 0x62340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6232c] = 5

EsoDoom.AotBlocks[0x62340] = function(S)
        -- 0x00062340 ADD
        S.R13 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00062344 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062348 BGEU
        if S.R13 >= S.R14 then S.pc = 0x62350 else S.pc = 0x6234c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62340] = 3

EsoDoom.AotBlocks[0x6234c] = function(S)
        -- 0x0006234c BGEU
        if S.R13 >= S.R18 then S.pc = 0x6271c else S.pc = 0x62350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6234c] = 1

EsoDoom.AotBlocks[0x62350] = function(S)
        -- 0x00062350 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00062354 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00062358 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006235c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062360 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00062364 JAL
        S.R1 = 0x62368
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x62350] = 6

EsoDoom.AotBlocks[0x62354] = function(S)
        -- 0x00062354 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00062358 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006235c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062360 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00062364 JAL
        S.R1 = 0x62368
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x62354] = 5

EsoDoom.AotBlocks[0x62368] = function(S)
        -- 0x00062368 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006236c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062370 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00062374 JAL
        S.R1 = 0x62378
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62368] = 4

EsoDoom.AotBlocks[0x62378] = function(S)
        -- 0x00062378 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006237c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00062380 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062384 JAL
        S.R1 = 0x62388
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62378] = 4

EsoDoom.AotBlocks[0x62388] = function(S)
        -- 0x00062388 SLLI
        S.R15 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x0006238c LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062390 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00062394 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062398 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x0006239c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000623a0 BGEU
        if S.R15 >= S.R17 then S.pc = 0x623b8 else S.pc = 0x623a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62388] = 7

EsoDoom.AotBlocks[0x623a4] = function(S)
        -- 0x000623a4 ADD
        S.R12 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000623a8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000623ac BGEU
        if S.R12 >= S.R17 then S.pc = 0x623b4 else S.pc = 0x623b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x623a4] = 3

EsoDoom.AotBlocks[0x623b0] = function(S)
        -- 0x000623b0 BGEU
        if S.R12 >= S.R18 then S.pc = 0x62710 else S.pc = 0x623b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x623b0] = 1

EsoDoom.AotBlocks[0x623b4] = function(S)
        -- 0x000623b4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000623b8 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x000623bc SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000623c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000623c4 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x000623c8 SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x000623cc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000623d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000623d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000623d8 JAL
        S.R1 = 0x623dc
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x623b4] = 10

EsoDoom.AotBlocks[0x623b8] = function(S)
        -- 0x000623b8 SUB
        S.R17 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x000623bc SLLI
        S.R15 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000623c0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000623c4 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x000623c8 SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x000623cc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000623d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000623d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000623d8 JAL
        S.R1 = 0x623dc
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x623b8] = 9

EsoDoom.AotBlocks[0x623d0] = function(S)
        -- 0x000623d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000623d4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000623d8 JAL
        S.R1 = 0x623dc
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x623d0] = 3

EsoDoom.AotBlocks[0x623dc] = function(S)
        -- 0x000623dc ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000623e0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R23, 16), 0xFFFFFFFF)
        -- 0x000623e4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000623e8 JAL
        S.R1 = 0x623ec
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x623dc] = 4

EsoDoom.AotBlocks[0x623ec] = function(S)
        -- 0x000623ec SLLI
        S.R11 = BitAnd((S.R23 * 65536), 0xFFFFFFFF)
        -- 0x000623f0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000623f4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000623f8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000623fc JAL
        S.R1 = 0x62400
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x623ec] = 5

EsoDoom.AotBlocks[0x62400] = function(S)
        -- 0x00062400 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062404 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R23, 16), 0xFFFFFFFF)
        -- 0x00062408 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0006240c JAL
        S.R1 = 0x62410
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62400] = 4

EsoDoom.AotBlocks[0x62410] = function(S)
        -- 0x00062410 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062414 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00062418 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0006241c BGEU
        if S.R15 >= S.R30 then S.pc = 0x62428 else S.pc = 0x62420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62410] = 4

EsoDoom.AotBlocks[0x62420] = function(S)
        -- 0x00062420 LUI
        S.R14 = 0x10000
        -- 0x00062424 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00062428 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006242c SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00062430 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00062434 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00062438 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006243c ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00062440 BLTU
        if S.R17 < S.R14 then S.pc = 0x62450 else S.pc = 0x62444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62420] = 9

EsoDoom.AotBlocks[0x62428] = function(S)
        -- 0x00062428 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0006242c SLLI
        S.R28 = BitAnd((S.R28 * 65536), 0xFFFFFFFF)
        -- 0x00062430 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x00062434 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00062438 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0006243c ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00062440 BLTU
        if S.R17 < S.R14 then S.pc = 0x62450 else S.pc = 0x62444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62428] = 7

EsoDoom.AotBlocks[0x62444] = function(S)
        -- 0x00062444 SUB
        S.R11 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00062448 BNE
        if S.R17 ~= S.R14 then S.pc = 0x62468 else S.pc = 0x6244c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62444] = 2

EsoDoom.AotBlocks[0x6244c] = function(S)
        -- 0x0006244c BGEU
        if S.R24 >= S.R15 then S.pc = 0x62468 else S.pc = 0x62450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6244c] = 1

EsoDoom.AotBlocks[0x62450] = function(S)
        -- 0x00062450 SUB
        S.R12 = BitAnd((S.R15 - S.R23), 0xFFFFFFFF)
        -- 0x00062454 SLTU
        S.R15 = (S.R15 < S.R12) and 1 or 0
        -- 0x00062458 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0006245c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00062460 SUB
        S.R11 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00062464 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00062468 SUB
        S.R15 = BitAnd((S.R24 - S.R15), 0xFFFFFFFF)
        -- 0x0006246c SLTU
        S.R18 = (S.R24 < S.R15) and 1 or 0
        -- 0x00062470 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00062474 SLL
        S.R9 = BitAnd((S.R11 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00062478 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006247c SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062480 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062484 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062488 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006248c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062490 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062494 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062498 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006249c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000624a0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000624a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R9, S.R15), 0xFFFFFFFF)
        -- 0x000624a8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000624ac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000624b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62450] = 25

EsoDoom.AotBlocks[0x62468] = function(S)
        -- 0x00062468 SUB
        S.R15 = BitAnd((S.R24 - S.R15), 0xFFFFFFFF)
        -- 0x0006246c SLTU
        S.R18 = (S.R24 < S.R15) and 1 or 0
        -- 0x00062470 SUB
        S.R11 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00062474 SLL
        S.R9 = BitAnd((S.R11 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x00062478 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006247c SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062480 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R8 % 0x20), 0xFFFFFFFF)
        -- 0x00062484 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062488 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0006248c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062490 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062494 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062498 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0006249c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000624a0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000624a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R9, S.R15), 0xFFFFFFFF)
        -- 0x000624a8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000624ac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000624b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62468] = 19

EsoDoom.AotBlocks[0x624b4] = function(S)
        -- 0x000624b4 BEQ
        if S.R12 == S.R0 then S.pc = 0x62694 else S.pc = 0x624b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624b4] = 1

EsoDoom.AotBlocks[0x624b8] = function(S)
        -- 0x000624b8 LUI
        S.R13 = 0x10000
        -- 0x000624bc BGEU
        if S.R12 >= S.R13 then S.pc = 0x626dc else S.pc = 0x624c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624b8] = 2

EsoDoom.AotBlocks[0x624c0] = function(S)
        -- 0x000624c0 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x000624c4 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000624c8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000624cc SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000624d0 AUIPC
        S.R13 = 0x4834d0
        -- 0x000624d4 ADDI
        S.R13 = BitAnd((S.R13 + (1812)), 0xFFFFFFFF)
        -- 0x000624d8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000624dc LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000624e0 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000624e4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000624e8 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000624ec BEQ
        if S.R13 == S.R10 then S.pc = 0x626c8 else S.pc = 0x624f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624c0] = 12

EsoDoom.AotBlocks[0x624d0] = function(S)
        -- 0x000624d0 AUIPC
        S.R13 = 0x4834d0
        -- 0x000624d4 ADDI
        S.R13 = BitAnd((S.R13 + (1812)), 0xFFFFFFFF)
        -- 0x000624d8 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000624dc LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000624e0 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000624e4 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000624e8 SUB
        S.R8 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x000624ec BEQ
        if S.R13 == S.R10 then S.pc = 0x626c8 else S.pc = 0x624f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x624d0] = 8

EsoDoom.AotBlocks[0x624f0] = function(S)
        -- 0x000624f0 SLL
        S.R9 = BitAnd((S.R12 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x000624f4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000624f8 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000624fc ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00062500 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x00062504 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062508 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006250c SLLI
        S.R20 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00062510 SLL
        S.R18 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00062514 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062518 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0006251c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00062520 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00062524 JAL
        S.R1 = 0x62528
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x624f0] = 14

EsoDoom.AotBlocks[0x62528] = function(S)
        -- 0x00062528 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006252c JAL
        S.R1 = 0x62530
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62528] = 2

EsoDoom.AotBlocks[0x62530] = function(S)
        -- 0x00062530 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00062534 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062538 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006253c JAL
        S.R1 = 0x62540
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62530] = 4

EsoDoom.AotBlocks[0x62540] = function(S)
        -- 0x00062540 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062544 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062548 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x0006254c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062550 BGEU
        if S.R15 >= S.R13 then S.pc = 0x62574 else S.pc = 0x62554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62540] = 5

EsoDoom.AotBlocks[0x62554] = function(S)
        -- 0x00062554 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00062558 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x0006255c SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062560 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x00062564 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062568 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0006256c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062570 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00062574 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062578 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006257c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062580 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062584 JAL
        S.R1 = 0x62588
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x62554] = 13

EsoDoom.AotBlocks[0x62574] = function(S)
        -- 0x00062574 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062578 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0006257c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062580 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062584 JAL
        S.R1 = 0x62588
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x62574] = 5

EsoDoom.AotBlocks[0x62588] = function(S)
        -- 0x00062588 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0006258c JAL
        S.R1 = 0x62590
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62588] = 2

EsoDoom.AotBlocks[0x62590] = function(S)
        -- 0x00062590 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00062594 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062598 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0006259c JAL
        S.R1 = 0x625a0
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62590] = 4

EsoDoom.AotBlocks[0x625a0] = function(S)
        -- 0x000625a0 SLLI
        S.R15 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000625a4 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x000625a8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000625ac SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000625b0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000625b4 BGEU
        if S.R15 >= S.R13 then S.pc = 0x625d8 else S.pc = 0x625b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x625a0] = 6

EsoDoom.AotBlocks[0x625b8] = function(S)
        -- 0x000625b8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000625bc SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x000625c0 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x000625c4 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x000625c8 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x000625cc SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x000625d0 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x000625d4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000625d8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000625dc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000625e0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000625e4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000625e8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000625ec JAL
        S.R1 = 0x625f0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x625b8] = 14

EsoDoom.AotBlocks[0x625d8] = function(S)
        -- 0x000625d8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000625dc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000625e0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000625e4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000625e8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000625ec JAL
        S.R1 = 0x625f0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x625d8] = 6

EsoDoom.AotBlocks[0x625e0] = function(S)
        -- 0x000625e0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000625e4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000625e8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000625ec JAL
        S.R1 = 0x625f0
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x625e0] = 4

EsoDoom.AotBlocks[0x625f0] = function(S)
        -- 0x000625f0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000625f4 JAL
        S.R1 = 0x625f8
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x625f0] = 2

EsoDoom.AotBlocks[0x625f8] = function(S)
        -- 0x000625f8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000625fc LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062600 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062604 JAL
        S.R1 = 0x62608
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x625f8] = 4

EsoDoom.AotBlocks[0x62608] = function(S)
        -- 0x00062608 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0006260c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062610 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062614 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062618 BGEU
        if S.R15 >= S.R13 then S.pc = 0x6263c else S.pc = 0x6261c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62608] = 5

EsoDoom.AotBlocks[0x6261c] = function(S)
        -- 0x0006261c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00062620 SLTU
        S.R12 = (S.R15 < S.R9) and 1 or 0
        -- 0x00062624 SLTU
        S.R14 = (S.R15 < S.R13) and 1 or 0
        -- 0x00062628 SLTIU
        S.R12 = (S.R12 < 0x1) and 1 or 0
        -- 0x0006262c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R12)
        -- 0x00062630 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00062634 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R9)
        -- 0x00062638 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0006263c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062640 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062644 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062648 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006264c JAL
        S.R1 = 0x62650
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x6261c] = 13

EsoDoom.AotBlocks[0x6263c] = function(S)
        -- 0x0006263c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00062640 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062644 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062648 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0006264c JAL
        S.R1 = 0x62650
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x6263c] = 5

EsoDoom.AotBlocks[0x62650] = function(S)
        -- 0x00062650 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00062654 JAL
        S.R1 = 0x62658
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x62650] = 2

EsoDoom.AotBlocks[0x62658] = function(S)
        -- 0x00062658 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0006265c LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062660 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00062664 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00062668 JAL
        S.R1 = 0x6266c
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x62658] = 5

EsoDoom.AotBlocks[0x6266c] = function(S)
        -- 0x0006266c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00062670 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00062674 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00062678 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R18, S.R10), 0xFFFFFFFF)
        -- 0x0006267c BGEU
        if S.R10 >= S.R14 then S.pc = 0x62230 else S.pc = 0x62680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6266c] = 5

EsoDoom.AotBlocks[0x62680] = function(S)
        -- 0x00062680 JAL
        S.pc = 0x62210
        return
end
EsoDoom.AotBlockInsnCounts[0x62680] = 1

EsoDoom.AotBlocks[0x62684] = function(S)
        -- 0x00062684 SLTIU
        S.R11 = (S.R12 < 0x100) and 1 or 0
        -- 0x00062688 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x0006268c SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00062690 JAL
        S.pc = 0x6212c
        return
end
EsoDoom.AotBlockInsnCounts[0x62684] = 4

EsoDoom.AotBlocks[0x62694] = function(S)
        -- 0x00062694 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062698 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006269c JAL
        S.pc = 0x624d0
        return
end
EsoDoom.AotBlockInsnCounts[0x62694] = 3

EsoDoom.AotBlocks[0x626a0] = function(S)
        -- 0x000626a0 SLTIU
        S.R11 = (S.R13 < 0x100) and 1 or 0
        -- 0x000626a4 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x000626a8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000626ac JAL
        S.pc = 0x62284
        return
end
EsoDoom.AotBlockInsnCounts[0x626a0] = 4

EsoDoom.AotBlocks[0x626b0] = function(S)
        -- 0x000626b0 BLTU
        if S.R13 < S.R14 then S.pc = 0x626fc else S.pc = 0x626b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x626b0] = 1

EsoDoom.AotBlocks[0x626b4] = function(S)
        -- 0x000626b4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x626fc else S.pc = 0x626b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x626b4] = 1

EsoDoom.AotBlocks[0x626b8] = function(S)
        -- 0x000626b8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000626bc ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000626c0 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000626c4 JAL
        S.pc = 0x62250
        return
end
EsoDoom.AotBlockInsnCounts[0x626b8] = 4

EsoDoom.AotBlocks[0x626c8] = function(S)
        -- 0x000626c8 SLLI
        S.R20 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x000626cc SUB
        S.R15 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x000626d0 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000626d4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x000626d8 JAL
        S.pc = 0x625e0
        return
end
EsoDoom.AotBlockInsnCounts[0x626c8] = 5

EsoDoom.AotBlocks[0x626dc] = function(S)
        -- 0x000626dc LUI
        S.R13 = 0x1000000
        -- 0x000626e0 BGEU
        if S.R12 >= S.R13 then S.pc = 0x626f0 else S.pc = 0x626e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x626dc] = 2

EsoDoom.AotBlocks[0x626e4] = function(S)
        -- 0x000626e4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000626e8 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000626ec JAL
        S.pc = 0x624d0
        return
end
EsoDoom.AotBlockInsnCounts[0x626e4] = 3

EsoDoom.AotBlocks[0x626f0] = function(S)
        -- 0x000626f0 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x000626f4 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x000626f8 JAL
        S.pc = 0x624d0
        return
end
EsoDoom.AotBlockInsnCounts[0x626f0] = 3

EsoDoom.AotBlocks[0x626fc] = function(S)
        -- 0x000626fc SUB
        S.R6 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062700 SLTU
        S.R17 = (S.R15 < S.R6) and 1 or 0
        -- 0x00062704 SUB
        S.R13 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00062708 SUB
        S.R17 = BitAnd((S.R13 - S.R17), 0xFFFFFFFF)
        -- 0x0006270c JAL
        S.pc = 0x626b8
        return
end
EsoDoom.AotBlockInsnCounts[0x626fc] = 5

EsoDoom.AotBlocks[0x62710] = function(S)
        -- 0x00062710 ADDI
        S.R13 = BitAnd((S.R13 + (-2)), 0xFFFFFFFF)
        -- 0x00062714 ADD
        S.R15 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00062718 JAL
        S.pc = 0x623b8
        return
end
EsoDoom.AotBlockInsnCounts[0x62710] = 3

EsoDoom.AotBlocks[0x6271c] = function(S)
        -- 0x0006271c ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x00062720 ADD
        S.R15 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00062724 JAL
        S.pc = 0x62354
        return
end
EsoDoom.AotBlockInsnCounts[0x6271c] = 3

EsoDoom.AotBlocks[0x62728] = function(S)
        -- 0x00062728 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0006272c FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00062730 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00062734 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00062738 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006273c LW
        S.R9 = S.mem[(S.R2 + (12))] or 0
        -- 0x00062740 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00062744 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00062748 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(2)
          S.bootState.CPU:WriteCSR(2, EsoDoom.BitOr(csr, S.R0))
          S.R15 = csr
        end
        -- 0x0006274c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 20), 0xFFFFFFFF)
        -- 0x00062750 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7ff)
        -- 0x00062754 SLLI
        S.R14 = BitAnd((S.R9 * 4096), 0xFFFFFFFF)
        -- 0x00062758 ADDI
        S.R10 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0006275c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x00062760 SW
        S.mem[(S.R2 + (48))] = S.R8
        -- 0x00062764 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00062768 SW
        S.mem[(S.R2 + (56))] = S.R0
        -- 0x0006276c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7fe)
        -- 0x00062770 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x00062774 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00062778 BEQ
        if S.R10 == S.R0 then S.pc = 0x627e8 else S.pc = 0x6277c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62728] = 21

EsoDoom.AotBlocks[0x6277c] = function(S)
        -- 0x0006277c LUI
        S.R10 = 0x4000
        -- 0x00062780 ADDI
        S.R10 = BitAnd((S.R10 + (-1024)), 0xFFFFFFFF)
        -- 0x00062784 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00062788 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R8, 4), 0xFFFFFFFF)
        -- 0x0006278c SLLI
        S.R10 = BitAnd((S.R14 * 268435456), 0xFFFFFFFF)
        -- 0x00062790 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00062794 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00062798 SLLI
        S.R12 = BitAnd((S.R8 * 268435456), 0xFFFFFFFF)
        -- 0x0006279c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000627a0 SH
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
        -- 0x000627a4 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x000627a8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000627ac SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000627b0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000627b4 SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x000627b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000627bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000627c0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000627c4 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000627c8 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x000627cc SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x000627d0 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x000627d4 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x000627d8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000627dc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000627e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000627e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6277c] = 27

EsoDoom.AotBlocks[0x627a0] = function(S)
        -- 0x000627a0 SH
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
        -- 0x000627a4 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x000627a8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000627ac SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000627b0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000627b4 SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x000627b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000627bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000627c0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000627c4 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000627c8 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x000627cc SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x000627d0 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x000627d4 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x000627d8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000627dc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000627e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000627e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x627a0] = 18

EsoDoom.AotBlocks[0x627c0] = function(S)
        -- 0x000627c0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000627c4 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000627c8 SW
        S.mem[(S.R11 + (8))] = S.R10
        -- 0x000627cc SW
        S.mem[(S.R11 + (0))] = S.R16
        -- 0x000627d0 SW
        S.mem[(S.R11 + (4))] = S.R12
        -- 0x000627d4 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x000627d8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000627dc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000627e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000627e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x627c0] = 10

EsoDoom.AotBlocks[0x627e8] = function(S)
        -- 0x000627e8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000627ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x62870 else S.pc = 0x627f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x627e8] = 2

EsoDoom.AotBlocks[0x627f0] = function(S)
        -- 0x000627f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x628c4 else S.pc = 0x627f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x627f0] = 1

EsoDoom.AotBlocks[0x627f4] = function(S)
        -- 0x000627f4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000627f8 SW
        S.mem[(S.R2 + (28))] = S.R9
        -- 0x000627fc SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x00062800 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00062804 BEQ
        if S.R14 == S.R0 then S.pc = 0x628f0 else S.pc = 0x62808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x627f4] = 5

EsoDoom.AotBlocks[0x62808] = function(S)
        -- 0x00062808 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006280c JAL
        S.R1 = 0x62810
        S.pc = 0x63444
        return
end
EsoDoom.AotBlockInsnCounts[0x62808] = 2

EsoDoom.AotBlocks[0x62810] = function(S)
        -- 0x00062810 ADDI
        S.R6 = BitAnd((S.R10 + (49)), 0xFFFFFFFF)
        -- 0x00062814 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1f)
        -- 0x00062818 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0006281c LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x00062820 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 5), 0xFFFFFFFF)
        -- 0x00062824 BEQ
        if S.R28 == S.R0 then S.pc = 0x629b4 else S.pc = 0x62828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62810] = 6

EsoDoom.AotBlocks[0x62828] = function(S)
        -- 0x00062828 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0006282c ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062830 SLLI
        S.R30 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062834 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062838 SUB
        S.R5 = BitAnd((S.R5 - S.R28), 0xFFFFFFFF)
        -- 0x0006283c SUB
        S.R15 = BitAnd((S.R15 - S.R30), 0xFFFFFFFF)
        -- 0x00062840 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062844 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062848 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0006284c ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062850 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062854 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062858 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006285c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062860 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062864 BNE
        if S.R16 ~= S.R15 then S.pc = 0x62844 else S.pc = 0x62868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62828] = 16

EsoDoom.AotBlocks[0x6282c] = function(S)
        -- 0x0006282c ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062830 SLLI
        S.R30 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062834 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x00062838 SUB
        S.R5 = BitAnd((S.R5 - S.R28), 0xFFFFFFFF)
        -- 0x0006283c SUB
        S.R15 = BitAnd((S.R15 - S.R30), 0xFFFFFFFF)
        -- 0x00062840 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062844 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062848 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0006284c ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062850 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062854 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062858 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006285c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062860 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062864 BNE
        if S.R16 ~= S.R15 then S.pc = 0x62844 else S.pc = 0x62868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6282c] = 15

EsoDoom.AotBlocks[0x62844] = function(S)
        -- 0x00062844 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00062848 LW
        S.R29 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0006284c ADD
        S.R31 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00062850 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062854 SRL
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R29, S.R5 % 0x20), 0xFFFFFFFF)
        -- 0x00062858 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0006285c SW
        S.mem[(S.R31 + (0))] = S.R14
        -- 0x00062860 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062864 BNE
        if S.R16 ~= S.R15 then S.pc = 0x62844 else S.pc = 0x62868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62844] = 9

EsoDoom.AotBlocks[0x62868] = function(S)
        -- 0x00062868 ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0006286c JAL
        S.pc = 0x62920
        return
end
EsoDoom.AotBlockInsnCounts[0x62868] = 2

EsoDoom.AotBlocks[0x62870] = function(S)
        -- 0x00062870 BEQ
        if S.R10 == S.R0 then S.pc = 0x628d8 else S.pc = 0x62874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62870] = 1

EsoDoom.AotBlocks[0x62874] = function(S)
        -- 0x00062874 LUI
        S.R13 = 0x8000
        -- 0x00062878 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x0006287c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062880 SH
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
        -- 0x00062884 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062888 LUI
        S.R10 = 0x7fff0000
        -- 0x0006288c SLLI
        S.R13 = BitAnd((S.R17 * 2147483648), 0xFFFFFFFF)
        -- 0x00062890 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00062894 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062898 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0006289c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R8, 4), 0xFFFFFFFF)
        -- 0x000628a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000628a4 SLLI
        S.R10 = BitAnd((S.R14 * 268435456), 0xFFFFFFFF)
        -- 0x000628a8 LUI
        S.R13 = 0x80000
        -- 0x000628ac OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x000628b0 SLLI
        S.R12 = BitAnd((S.R8 * 268435456), 0xFFFFFFFF)
        -- 0x000628b4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628b8 BGEU
        if S.R14 >= S.R13 then S.pc = 0x627c0 else S.pc = 0x628bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62874] = 18

EsoDoom.AotBlocks[0x628bc] = function(S)
        -- 0x000628bc CSRRSI
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, 16))
        end
        -- 0x000628c0 JAL
        S.pc = 0x627c0
        return
end
EsoDoom.AotBlockInsnCounts[0x628bc] = 2

EsoDoom.AotBlocks[0x628c4] = function(S)
        -- 0x000628c4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628c8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628cc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628d0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628d4 JAL
        S.pc = 0x627a0
        return
end
EsoDoom.AotBlockInsnCounts[0x628c4] = 5

EsoDoom.AotBlocks[0x628d8] = function(S)
        -- 0x000628d8 LUI
        S.R15 = 0x8000
        -- 0x000628dc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000628e0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628e4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628e8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000628ec JAL
        S.pc = 0x627a0
        return
end
EsoDoom.AotBlockInsnCounts[0x628d8] = 6

EsoDoom.AotBlocks[0x628f0] = function(S)
        -- 0x000628f0 JAL
        S.R1 = 0x628f4
        S.pc = 0x63444
        return
end
EsoDoom.AotBlockInsnCounts[0x628f0] = 1

EsoDoom.AotBlocks[0x628f4] = function(S)
        -- 0x000628f4 ADDI
        S.R6 = BitAnd((S.R10 + (81)), 0xFFFFFFFF)
        -- 0x000628f8 ANDI
        S.R28 = EsoDoom.BitAnd(S.R6, 0x1f)
        -- 0x000628fc LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00062900 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x00062904 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 5), 0xFFFFFFFF)
        -- 0x00062908 BEQ
        if S.R28 == S.R0 then S.pc = 0x62980 else S.pc = 0x6290c end
        return
end
EsoDoom.AotBlockInsnCounts[0x628f4] = 6

EsoDoom.AotBlocks[0x6290c] = function(S)
        -- 0x0006290c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062910 ADDI
        S.R10 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x00062914 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062918 ADDI
        S.R30 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0006291c BEQ
        if S.R6 == S.R15 then S.pc = 0x6282c else S.pc = 0x62920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6290c] = 5

EsoDoom.AotBlocks[0x62920] = function(S)
        -- 0x00062920 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x00062924 SLL
        S.R28 = BitAnd((S.R8 * 2^(S.R28 % 0x20)), 0xFFFFFFFF)
        -- 0x00062928 SW
        S.mem[(S.R30 + (0))] = S.R28
        -- 0x0006292c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00062930 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00062934 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062938 BLTU
        if S.R15 < S.R14 then S.pc = 0x6294c else S.pc = 0x6293c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62920] = 7

EsoDoom.AotBlocks[0x6292c] = function(S)
        -- 0x0006292c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00062930 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00062934 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062938 BLTU
        if S.R15 < S.R14 then S.pc = 0x6294c else S.pc = 0x6293c end
        return
end
EsoDoom.AotBlockInsnCounts[0x6292c] = 4

EsoDoom.AotBlocks[0x6293c] = function(S)
        -- 0x0006293c SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00062940 SW
        S.mem[(S.R16 + (4))] = S.R0
        -- 0x00062944 ADDI
        S.R15 = BitAnd((S.R15 + (-8)), 0xFFFFFFFF)
        -- 0x00062948 ADDI
        S.R16 = BitAnd((S.R2 + (56)), 0xFFFFFFFF)
        -- 0x0006294c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062950 BLTU
        if S.R15 < S.R14 then S.pc = 0x62958 else S.pc = 0x62954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6293c] = 6

EsoDoom.AotBlocks[0x6294c] = function(S)
        -- 0x0006294c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062950 BLTU
        if S.R15 < S.R14 then S.pc = 0x62958 else S.pc = 0x62954 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6294c] = 2

EsoDoom.AotBlocks[0x62954] = function(S)
        -- 0x00062954 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x00062958 LUI
        S.R15 = 0x4000
        -- 0x0006295c ADDI
        S.R15 = BitAnd((S.R15 + (-1012)), 0xFFFFFFFF)
        -- 0x00062960 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00062964 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062968 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006296c LW
        S.R10 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062970 LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x00062974 LW
        S.R16 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062978 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0006297c JAL
        S.pc = 0x627a0
        return
end
EsoDoom.AotBlockInsnCounts[0x62954] = 11

EsoDoom.AotBlocks[0x62958] = function(S)
        -- 0x00062958 LUI
        S.R15 = 0x4000
        -- 0x0006295c ADDI
        S.R15 = BitAnd((S.R15 + (-1012)), 0xFFFFFFFF)
        -- 0x00062960 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00062964 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00062968 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0006296c LW
        S.R10 = S.mem[(S.R2 + (56))] or 0
        -- 0x00062970 LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x00062974 LW
        S.R16 = S.mem[(S.R2 + (48))] or 0
        -- 0x00062978 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x0006297c JAL
        S.pc = 0x627a0
        return
end
EsoDoom.AotBlockInsnCounts[0x62958] = 10

EsoDoom.AotBlocks[0x62980] = function(S)
        -- 0x00062980 ADDI
        S.R10 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x00062984 SLLI
        S.R12 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062988 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0006298c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062990 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062994 ADDI
        S.R28 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062998 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0006299c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000629a0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000629a4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x000629a8 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62998 else S.pc = 0x629ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x62980] = 11

EsoDoom.AotBlocks[0x62984] = function(S)
        -- 0x00062984 SLLI
        S.R12 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x00062988 ADDI
        S.R15 = BitAnd((S.R2 + (60)), 0xFFFFFFFF)
        -- 0x0006298c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062990 ADDI
        S.R16 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00062994 ADDI
        S.R28 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062998 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0006299c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000629a0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000629a4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x000629a8 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62998 else S.pc = 0x629ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x62984] = 10

EsoDoom.AotBlocks[0x62998] = function(S)
        -- 0x00062998 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0006299c ADD
        S.R14 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000629a0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000629a4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x000629a8 BNE
        if S.R28 ~= S.R15 then S.pc = 0x62998 else S.pc = 0x629ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x62998] = 5

EsoDoom.AotBlocks[0x629ac] = function(S)
        -- 0x000629ac ADDI
        S.R15 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x000629b0 JAL
        S.pc = 0x6292c
        return
end
EsoDoom.AotBlockInsnCounts[0x629ac] = 2

EsoDoom.AotBlocks[0x629b4] = function(S)
        -- 0x000629b4 ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000629b8 JAL
        S.pc = 0x62984
        return
end
EsoDoom.AotBlockInsnCounts[0x629b4] = 2

EsoDoom.AotBlocks[0x629bc] = function(S)
        -- 0x000629bc ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000629c0 LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x000629c4 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x000629c8 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x000629cc LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x000629d0 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(2)
          S.bootState.CPU:WriteCSR(2, EsoDoom.BitOr(csr, S.R0))
          S.R6 = csr
        end
        -- 0x000629d4 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000629d8 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000629dc SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000629e0 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x000629e4 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x000629e8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000629ec SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000629f0 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x000629f4 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x000629f8 SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x000629fc SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x00062a00 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x00062a04 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 17), 0xFFFFFFFF)
        -- 0x00062a08 ADDI
        S.R28 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00062a0c ADDI
        S.R17 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00062a10 ADDI
        S.R15 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x00062a14 SLLI
        S.R11 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00062a18 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00062a1c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a20 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 29), 0xFFFFFFFF)
        -- 0x00062a24 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00062a28 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00062a2c BNE
        if S.R17 ~= S.R15 then S.pc = 0x62a14 else S.pc = 0x62a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x629bc] = 29

EsoDoom.AotBlocks[0x62a14] = function(S)
        -- 0x00062a14 SLLI
        S.R11 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00062a18 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00062a1c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00062a20 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 29), 0xFFFFFFFF)
        -- 0x00062a24 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00062a28 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00062a2c BNE
        if S.R17 ~= S.R15 then S.pc = 0x62a14 else S.pc = 0x62a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a14] = 7

EsoDoom.AotBlocks[0x62a30] = function(S)
        -- 0x00062a30 LUI
        S.R14 = 0x8000
        -- 0x00062a34 SLLI
        S.R12 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00062a38 ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x00062a3c ADDI
        S.R11 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00062a40 SW
        S.mem[(S.R2 + (32))] = S.R12
        -- 0x00062a44 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00062a48 LUI
        S.R13 = 0x8000
        -- 0x00062a4c BEQ
        if S.R11 == S.R0 then S.pc = 0x62a98 else S.pc = 0x62a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a30] = 8

EsoDoom.AotBlocks[0x62a50] = function(S)
        -- 0x00062a50 LUI
        S.R14 = 0xffffc000
        -- 0x00062a54 ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00062a58 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00062a5c ADDI
        S.R13 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x00062a60 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62b78 else S.pc = 0x62a64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a50] = 5

EsoDoom.AotBlocks[0x62a64] = function(S)
        -- 0x00062a64 BEQ
        if S.R6 == S.R0 then S.pc = 0x62ea0 else S.pc = 0x62a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a64] = 1

EsoDoom.AotBlocks[0x62a68] = function(S)
        -- 0x00062a68 ADDI
        S.R15 = BitAnd((S.R6 + (-3)), 0xFFFFFFFF)
        -- 0x00062a6c BNE
        if S.R15 ~= S.R0 then S.pc = 0x62e04 else S.pc = 0x62a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a68] = 2

EsoDoom.AotBlocks[0x62a70] = function(S)
        -- 0x00062a70 BNE
        if S.R16 ~= S.R0 then S.pc = 0x62e04 else S.pc = 0x62a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a70] = 1

EsoDoom.AotBlocks[0x62a74] = function(S)
        -- 0x00062a74 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062a78 LUI
        S.R13 = 0x7ff00000
        -- 0x00062a7c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062a80 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062a84 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062a88 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062a8c CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062a90 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a74] = 9

EsoDoom.AotBlocks[0x62a90] = function(S)
        -- 0x00062a90 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a90] = 2

EsoDoom.AotBlocks[0x62a98] = function(S)
        -- 0x00062a98 LW
        S.R28 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062a9c LW
        S.R17 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062aa0 LW
        S.R14 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062aa4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R17, S.R28), 0xFFFFFFFF)
        -- 0x00062aa8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062aac OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062ab0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x62adc else S.pc = 0x62ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62a98] = 7

EsoDoom.AotBlocks[0x62ab4] = function(S)
        -- 0x00062ab4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x62bf0 else S.pc = 0x62ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ab4] = 1

EsoDoom.AotBlocks[0x62ab8] = function(S)
        -- 0x00062ab8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062abc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062ac0 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062ac4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00062ac8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062acc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062ad0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ad4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062ad8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ab8] = 9

EsoDoom.AotBlocks[0x62ac0] = function(S)
        -- 0x00062ac0 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062ac4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00062ac8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00062acc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062ad0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ad4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062ad8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ac0] = 7

EsoDoom.AotBlocks[0x62ad4] = function(S)
        -- 0x00062ad4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00062ad8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ad4] = 2

EsoDoom.AotBlocks[0x62adc] = function(S)
        -- 0x00062adc BEQ
        if S.R15 == S.R0 then S.pc = 0x62e80 else S.pc = 0x62ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62adc] = 1

EsoDoom.AotBlocks[0x62ae0] = function(S)
        -- 0x00062ae0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062ae4 BNE
        if S.R10 ~= S.R13 then S.pc = 0x62af8 else S.pc = 0x62ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ae0] = 2

EsoDoom.AotBlocks[0x62ae8] = function(S)
        -- 0x00062ae8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R14, 18), 0xFFFFFFFF)
        -- 0x00062aec ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x00062af0 XORI
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x00062af4 SLLI
        S.R11 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x00062af8 SLLI
        S.R15 = BitAnd((S.R14 * 16), 0xFFFFFFFF)
        -- 0x00062afc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 28), 0xFFFFFFFF)
        -- 0x00062b00 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062b04 LUI
        S.R10 = 0x800000
        -- 0x00062b08 AND
        S.R10 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x00062b0c BEQ
        if S.R10 == S.R0 then S.pc = 0x62e30 else S.pc = 0x62b10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ae8] = 10

EsoDoom.AotBlocks[0x62af8] = function(S)
        -- 0x00062af8 SLLI
        S.R15 = BitAnd((S.R14 * 16), 0xFFFFFFFF)
        -- 0x00062afc SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 28), 0xFFFFFFFF)
        -- 0x00062b00 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062b04 LUI
        S.R10 = 0x800000
        -- 0x00062b08 AND
        S.R10 = EsoDoom.BitAnd(S.R14, S.R10)
        -- 0x00062b0c BEQ
        if S.R10 == S.R0 then S.pc = 0x62e30 else S.pc = 0x62b10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62af8] = 6

EsoDoom.AotBlocks[0x62b10] = function(S)
        -- 0x00062b10 LUI
        S.R13 = 0xff800000
        -- 0x00062b14 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062b18 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R28, 28), 0xFFFFFFFF)
        -- 0x00062b1c SLLI
        S.R17 = BitAnd((S.R17 * 16), 0xFFFFFFFF)
        -- 0x00062b20 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x00062b24 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R17), 0xFFFFFFFF)
        -- 0x00062b28 LUI
        S.R13 = 0x400000
        -- 0x00062b2c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00062b30 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x00062b34 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062b38 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062b3c SLLI
        S.R10 = BitAnd((S.R13 * 536870912), 0xFFFFFFFF)
        -- 0x00062b40 SLLI
        S.R12 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x00062b44 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00062b48 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 12), 0xFFFFFFFF)
        -- 0x00062b4c SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062b50 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062b54 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b58 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062b5c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062b60 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b64 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b68 BEQ
        if S.R11 == S.R0 then S.pc = 0x62ad4 else S.pc = 0x62b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b10] = 23

EsoDoom.AotBlocks[0x62b38] = function(S)
        -- 0x00062b38 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062b3c SLLI
        S.R10 = BitAnd((S.R13 * 536870912), 0xFFFFFFFF)
        -- 0x00062b40 SLLI
        S.R12 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x00062b44 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00062b48 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R12, 12), 0xFFFFFFFF)
        -- 0x00062b4c SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062b50 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062b54 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b58 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062b5c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062b60 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b64 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b68 BEQ
        if S.R11 == S.R0 then S.pc = 0x62ad4 else S.pc = 0x62b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b38] = 13

EsoDoom.AotBlocks[0x62b4c] = function(S)
        -- 0x00062b4c SLLI
        S.R14 = BitAnd((S.R14 * 1048576), 0xFFFFFFFF)
        -- 0x00062b50 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062b54 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062b58 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00062b5c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00062b60 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062b64 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062b68 BEQ
        if S.R11 == S.R0 then S.pc = 0x62ad4 else S.pc = 0x62b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b4c] = 8

EsoDoom.AotBlocks[0x62b6c] = function(S)
        -- 0x00062b6c ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062b70 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062b74 JAL
        S.pc = 0x62a90
        return
end
EsoDoom.AotBlockInsnCounts[0x62b6c] = 3

EsoDoom.AotBlocks[0x62b78] = function(S)
        -- 0x00062b78 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62c4c else S.pc = 0x62b7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b78] = 1

EsoDoom.AotBlocks[0x62b7c] = function(S)
        -- 0x00062b7c LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062b80 LW
        S.R11 = S.mem[(S.R2 + (40))] or 0
        -- 0x00062b84 LW
        S.R17 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062b88 SLLI
        S.R15 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x00062b8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062b90 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 28), 0xFFFFFFFF)
        -- 0x00062b94 SLLI
        S.R12 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x00062b98 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00062b9c SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00062ba0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00062ba4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 28), 0xFFFFFFFF)
        -- 0x00062ba8 SLLI
        S.R12 = BitAnd((S.R17 * 16), 0xFFFFFFFF)
        -- 0x00062bac ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00062bb0 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00062bb4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x62d8c else S.pc = 0x62bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62b7c] = 15

EsoDoom.AotBlocks[0x62bb8] = function(S)
        -- 0x00062bb8 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062bbc BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630f0 else S.pc = 0x62bc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bb8] = 2

EsoDoom.AotBlocks[0x62bc0] = function(S)
        -- 0x00062bc0 LUI
        S.R28 = 0xffffc000
        -- 0x00062bc4 ADDI
        S.R28 = BitAnd((S.R28 + (1025)), 0xFFFFFFFF)
        -- 0x00062bc8 ADD
        S.R28 = BitAnd((S.R10 + S.R28), 0xFFFFFFFF)
        -- 0x00062bcc ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062bd0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062bd4 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62d78 else S.pc = 0x62bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bc0] = 6

EsoDoom.AotBlocks[0x62bd8] = function(S)
        -- 0x00062bd8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62de8 else S.pc = 0x62bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bd8] = 1

EsoDoom.AotBlocks[0x62bdc] = function(S)
        -- 0x00062bdc ADDI
        S.R15 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062be0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062be4 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062be8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062bec JAL
        S.pc = 0x62c28
        return
end
EsoDoom.AotBlockInsnCounts[0x62bdc] = 5

EsoDoom.AotBlocks[0x62bf0] = function(S)
        -- 0x00062bf0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062bf4 BEQ
        if S.R6 == S.R15 then S.pc = 0x6300c else S.pc = 0x62bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bf0] = 2

EsoDoom.AotBlocks[0x62bf8] = function(S)
        -- 0x00062bf8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062bfc BEQ
        if S.R6 == S.R15 then S.pc = 0x62ffc else S.pc = 0x62c00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62bf8] = 2

EsoDoom.AotBlocks[0x62c00] = function(S)
        -- 0x00062c00 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062c04 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c08 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62f94 else S.pc = 0x62c0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c00] = 3

EsoDoom.AotBlocks[0x62c0c] = function(S)
        -- 0x00062c0c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062c10 SLLI
        S.R14 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00062c14 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00062c18 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00062c1c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00062c20 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062c24 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c28 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00062c2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062c30 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c34 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00062c38 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062c3c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c40 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c44 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062c48 JAL
        S.pc = 0x62a90
        return
end
EsoDoom.AotBlockInsnCounts[0x62c0c] = 16

EsoDoom.AotBlocks[0x62c28] = function(S)
        -- 0x00062c28 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00062c2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062c30 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062c34 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00062c38 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00062c3c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062c40 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062c44 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062c48 JAL
        S.pc = 0x62a90
        return
end
EsoDoom.AotBlockInsnCounts[0x62c28] = 9

EsoDoom.AotBlocks[0x62c4c] = function(S)
        -- 0x00062c4c ADDI
        S.R13 = BitAnd((S.R0 + (-52)), 0xFFFFFFFF)
        -- 0x00062c50 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62e40 else S.pc = 0x62c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c4c] = 2

EsoDoom.AotBlocks[0x62c54] = function(S)
        -- 0x00062c54 ADDI
        S.R13 = BitAnd((S.R0 + (61)), 0xFFFFFFFF)
        -- 0x00062c58 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00062c5c LW
        S.R31 = S.mem[(S.R2 + (44))] or 0
        -- 0x00062c60 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00062c64 LUI
        S.R13 = 0x80000
        -- 0x00062c68 SLLI
        S.R5 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062c6c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R13), 0xFFFFFFFF)
        -- 0x00062c70 ADD
        S.R11 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00062c74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1f)
        -- 0x00062c78 ADDI
        S.R29 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00062c7c SW
        S.mem[(S.R2 + (44))] = S.R31
        -- 0x00062c80 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00062c84 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062c88 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00062c8c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00062c90 OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R10), 0xFFFFFFFF)
        -- 0x00062c94 BNE
        if S.R11 ~= S.R13 then S.pc = 0x62c88 else S.pc = 0x62c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c54] = 17

EsoDoom.AotBlocks[0x62c88] = function(S)
        -- 0x00062c88 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00062c8c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00062c90 OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R10), 0xFFFFFFFF)
        -- 0x00062c94 BNE
        if S.R11 ~= S.R13 then S.pc = 0x62c88 else S.pc = 0x62c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c88] = 4

EsoDoom.AotBlocks[0x62c98] = function(S)
        -- 0x00062c98 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062c9c SUB
        S.R13 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00062ca0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x62ec8 else S.pc = 0x62ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62c98] = 3

EsoDoom.AotBlocks[0x62ca4] = function(S)
        -- 0x00062ca4 LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00062ca8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062cac ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062cb0 SW
        S.mem[(S.R15 + (-4))] = S.R11
        -- 0x00062cb4 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62cd0 else S.pc = 0x62cb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ca4] = 5

EsoDoom.AotBlocks[0x62cb8] = function(S)
        -- 0x00062cb8 ADD
        S.R11 = BitAnd((S.R15 + S.R5), 0xFFFFFFFF)
        -- 0x00062cbc LW
        S.R11 = S.mem[(S.R11 + (0))] or 0
        -- 0x00062cc0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062cc4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062cc8 SW
        S.mem[(S.R15 + (-4))] = S.R11
        -- 0x00062ccc BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62cb8 else S.pc = 0x62cd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cb8] = 6

EsoDoom.AotBlocks[0x62cd0] = function(S)
        -- 0x00062cd0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062cd4 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062cd8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062cdc SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062ce0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00062ce4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062ce8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062cec ADD
        S.R15 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00062cf0 BLTU
        if S.R14 < S.R13 then S.pc = 0x62d04 else S.pc = 0x62cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cd0] = 9

EsoDoom.AotBlocks[0x62cd8] = function(S)
        -- 0x00062cd8 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062cdc SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00062ce0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00062ce4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00062ce8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00062cec ADD
        S.R15 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00062cf0 BLTU
        if S.R14 < S.R13 then S.pc = 0x62d04 else S.pc = 0x62cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cd8] = 7

EsoDoom.AotBlocks[0x62cf4] = function(S)
        -- 0x00062cf4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00062cf8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00062cfc ADDI
        S.R14 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x00062d00 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00062d04 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062d08 BLTU
        if S.R14 < S.R13 then S.pc = 0x62d10 else S.pc = 0x62d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62cf4] = 6

EsoDoom.AotBlocks[0x62d04] = function(S)
        -- 0x00062d04 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062d08 BLTU
        if S.R14 < S.R13 then S.pc = 0x62d10 else S.pc = 0x62d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d04] = 2

EsoDoom.AotBlocks[0x62d0c] = function(S)
        -- 0x00062d0c SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00062d10 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00062d14 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062d18 SLTU
        S.R15 = (S.R0 < S.R30) and 1 or 0
        -- 0x00062d1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062d20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062d24 BEQ
        if S.R14 == S.R0 then S.pc = 0x62ab8 else S.pc = 0x62d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d0c] = 7

EsoDoom.AotBlocks[0x62d10] = function(S)
        -- 0x00062d10 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00062d14 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x00062d18 SLTU
        S.R15 = (S.R0 < S.R30) and 1 or 0
        -- 0x00062d1c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062d20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00062d24 BEQ
        if S.R14 == S.R0 then S.pc = 0x62ab8 else S.pc = 0x62d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d10] = 6

EsoDoom.AotBlocks[0x62d28] = function(S)
        -- 0x00062d28 SLLI
        S.R11 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00062d2c SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00062d30 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00062d34 ANDI
        S.R10 = EsoDoom.BitAnd(S.R11, 0x7)
        -- 0x00062d38 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00062d3c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00062d40 BNE
        if S.R10 ~= S.R0 then S.pc = 0x62e54 else S.pc = 0x62d44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d28] = 7

EsoDoom.AotBlocks[0x62d44] = function(S)
        -- 0x00062d44 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00062d48 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62fbc else S.pc = 0x62d4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d44] = 2

EsoDoom.AotBlocks[0x62d4c] = function(S)
        -- 0x00062d4c BEQ
        if S.R13 == S.R0 then S.pc = 0x62f9c else S.pc = 0x62d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d4c] = 1

EsoDoom.AotBlocks[0x62d50] = function(S)
        -- 0x00062d50 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062d54 BEQ
        if S.R6 == S.R14 then S.pc = 0x63130 else S.pc = 0x62d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d50] = 2

EsoDoom.AotBlocks[0x62d58] = function(S)
        -- 0x00062d58 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62d68 else S.pc = 0x62d5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d58] = 1

EsoDoom.AotBlocks[0x62d5c] = function(S)
        -- 0x00062d5c BEQ
        if S.R6 == S.R0 then S.pc = 0x63110 else S.pc = 0x62d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d5c] = 1

EsoDoom.AotBlocks[0x62d60] = function(S)
        -- 0x00062d60 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062d64 BEQ
        if S.R6 == S.R14 then S.pc = 0x630f8 else S.pc = 0x62d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d60] = 2

EsoDoom.AotBlocks[0x62d68] = function(S)
        -- 0x00062d68 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062d6c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062d70 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062d74 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62c0c else S.pc = 0x62d78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d68] = 4

EsoDoom.AotBlocks[0x62d78] = function(S)
        -- 0x00062d78 LUI
        S.R13 = 0xff800000
        -- 0x00062d7c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062d80 ANDI
        S.R14 = EsoDoom.BitAnd(S.R28, 0x7ff)
        -- 0x00062d84 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00062d88 JAL
        S.pc = 0x62b38
        return
end
EsoDoom.AotBlockInsnCounts[0x62d78] = 5

EsoDoom.AotBlocks[0x62d8c] = function(S)
        -- 0x00062d8c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062d90 BEQ
        if S.R6 == S.R13 then S.pc = 0x63028 else S.pc = 0x62d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d8c] = 2

EsoDoom.AotBlocks[0x62d94] = function(S)
        -- 0x00062d94 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062d98 BEQ
        if S.R6 == S.R13 then S.pc = 0x62dcc else S.pc = 0x62d9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d94] = 2

EsoDoom.AotBlocks[0x62d9c] = function(S)
        -- 0x00062d9c BEQ
        if S.R6 == S.R0 then S.pc = 0x62f38 else S.pc = 0x62da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62d9c] = 1

EsoDoom.AotBlocks[0x62da0] = function(S)
        -- 0x00062da0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062da4 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062da8 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63048 else S.pc = 0x62dac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62da0] = 3

EsoDoom.AotBlocks[0x62da4] = function(S)
        -- 0x00062da4 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062da8 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63048 else S.pc = 0x62dac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62da4] = 2

EsoDoom.AotBlocks[0x62dac] = function(S)
        -- 0x00062dac ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062db0 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062db4 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62d78 else S.pc = 0x62db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dac] = 3

EsoDoom.AotBlocks[0x62db8] = function(S)
        -- 0x00062db8 LUI
        S.R15 = 0x7ff00000
        -- 0x00062dbc SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062dc0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00062dc4 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00062dc8 JAL
        S.pc = 0x62eac
        return
end
EsoDoom.AotBlockInsnCounts[0x62db8] = 5

EsoDoom.AotBlocks[0x62dcc] = function(S)
        -- 0x00062dcc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062dd0 BEQ
        if S.R16 == S.R0 then S.pc = 0x63030 else S.pc = 0x62dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dcc] = 2

EsoDoom.AotBlocks[0x62dd0] = function(S)
        -- 0x00062dd0 BEQ
        if S.R16 == S.R0 then S.pc = 0x63030 else S.pc = 0x62dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dd0] = 1

EsoDoom.AotBlocks[0x62dd4] = function(S)
        -- 0x00062dd4 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062dd8 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63048 else S.pc = 0x62ddc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dd4] = 2

EsoDoom.AotBlocks[0x62ddc] = function(S)
        -- 0x00062ddc ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062de0 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062de4 BNE
        if S.R28 ~= S.R14 then S.pc = 0x62d78 else S.pc = 0x62de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ddc] = 3

EsoDoom.AotBlocks[0x62de8] = function(S)
        -- 0x00062de8 ADDI
        S.R15 = BitAnd((S.R6 + (-3)), 0xFFFFFFFF)
        -- 0x00062dec BNE
        if S.R15 ~= S.R0 then S.pc = 0x62df4 else S.pc = 0x62df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62de8] = 2

EsoDoom.AotBlocks[0x62df0] = function(S)
        -- 0x00062df0 BEQ
        if S.R16 == S.R0 then S.pc = 0x62bdc else S.pc = 0x62df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62df0] = 1

EsoDoom.AotBlocks[0x62df4] = function(S)
        -- 0x00062df4 ADDI
        S.R6 = BitAnd((S.R6 + (-2)), 0xFFFFFFFF)
        -- 0x00062df8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x62db8 else S.pc = 0x62dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x62df4] = 2

EsoDoom.AotBlocks[0x62dfc] = function(S)
        -- 0x00062dfc BNE
        if S.R16 ~= S.R0 then S.pc = 0x62bdc else S.pc = 0x62e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62dfc] = 1

EsoDoom.AotBlocks[0x62e00] = function(S)
        -- 0x00062e00 JAL
        S.pc = 0x62db8
        return
end
EsoDoom.AotBlockInsnCounts[0x62e00] = 1

EsoDoom.AotBlocks[0x62e04] = function(S)
        -- 0x00062e04 ADDI
        S.R15 = BitAnd((S.R6 + (-2)), 0xFFFFFFFF)
        -- 0x00062e08 BNE
        if S.R15 ~= S.R0 then S.pc = 0x62f70 else S.pc = 0x62e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e04] = 2

EsoDoom.AotBlocks[0x62e0c] = function(S)
        -- 0x00062e0c BEQ
        if S.R16 == S.R0 then S.pc = 0x62f70 else S.pc = 0x62e10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e0c] = 1

EsoDoom.AotBlocks[0x62e10] = function(S)
        -- 0x00062e10 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062e14 LUI
        S.R13 = 0xfff00000
        -- 0x00062e18 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062e1c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062e20 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062e24 ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062e28 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062e2c JAL
        S.pc = 0x62a90
        return
end
EsoDoom.AotBlockInsnCounts[0x62e10] = 8

EsoDoom.AotBlocks[0x62e30] = function(S)
        -- 0x00062e30 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062e34 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062e38 LUI
        S.R15 = 0x80000
        -- 0x00062e3c JAL
        S.pc = 0x62b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x62e30] = 4

EsoDoom.AotBlocks[0x62e40] = function(S)
        -- 0x00062e40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e44 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00062e48 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062e4c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e50 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062e54 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e58 BEQ
        if S.R6 == S.R10 then S.pc = 0x63148 else S.pc = 0x62e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e40] = 7

EsoDoom.AotBlocks[0x62e54] = function(S)
        -- 0x00062e54 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062e58 BEQ
        if S.R6 == S.R10 then S.pc = 0x63148 else S.pc = 0x62e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e54] = 2

EsoDoom.AotBlocks[0x62e5c] = function(S)
        -- 0x00062e5c ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062e60 BEQ
        if S.R6 == S.R10 then S.pc = 0x631d0 else S.pc = 0x62e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e5c] = 2

EsoDoom.AotBlocks[0x62e64] = function(S)
        -- 0x00062e64 BEQ
        if S.R6 == S.R0 then S.pc = 0x63190 else S.pc = 0x62e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e64] = 1

EsoDoom.AotBlocks[0x62e68] = function(S)
        -- 0x00062e68 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00062e6c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6316c else S.pc = 0x62e70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e68] = 2

EsoDoom.AotBlocks[0x62e70] = function(S)
        -- 0x00062e70 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062e74 BEQ
        if S.R13 == S.R0 then S.pc = 0x62fc8 else S.pc = 0x62e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62e70] = 2

EsoDoom.AotBlocks[0x62e78] = function(S)
        -- 0x00062e78 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062e7c JAL
        S.pc = 0x62da0
        return
end
EsoDoom.AotBlockInsnCounts[0x62e78] = 2

EsoDoom.AotBlocks[0x62e80] = function(S)
        -- 0x00062e80 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062e84 LUI
        S.R15 = 0x7ff00000
        -- 0x00062e88 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062e8c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062e90 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062e94 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062e98 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062e9c JAL
        S.pc = 0x62ad4
        return
end
EsoDoom.AotBlockInsnCounts[0x62e80] = 8

EsoDoom.AotBlocks[0x62ea0] = function(S)
        -- 0x00062ea0 SLLI
        S.R16 = BitAnd((S.R16 * 2147483648), 0xFFFFFFFF)
        -- 0x00062ea4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062ea8 LUI
        S.R15 = 0x7ff00000
        -- 0x00062eac OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062eb0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062eb4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062eb8 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ebc ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062ec0 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062ec4 JAL
        S.pc = 0x62a90
        return
end
EsoDoom.AotBlockInsnCounts[0x62ea0] = 10

EsoDoom.AotBlocks[0x62eac] = function(S)
        -- 0x00062eac OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R16, S.R15), 0xFFFFFFFF)
        -- 0x00062eb0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00062eb4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00062eb8 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00062ebc ADDI
        S.R28 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062ec0 CSRRS
        do local csr = S.bootState.CPU:ReadCSR(1)
          S.bootState.CPU:WriteCSR(1, EsoDoom.BitOr(csr, S.R28))
        end
        -- 0x00062ec4 JAL
        S.pc = 0x62a90
        return
end
EsoDoom.AotBlockInsnCounts[0x62eac] = 7

EsoDoom.AotBlocks[0x62ec8] = function(S)
        -- 0x00062ec8 ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00062ecc LW
        S.R11 = S.mem[(S.R5 + (0))] or 0
        -- 0x00062ed0 ADDI
        S.R5 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00062ed4 SUB
        S.R5 = BitAnd((S.R5 - S.R14), 0xFFFFFFFF)
        -- 0x00062ed8 SLL
        S.R11 = BitAnd((S.R11 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062edc OR
        S.R30 = BitAnd(EsoDoom.BitOr(S.R30, S.R11), 0xFFFFFFFF)
        -- 0x00062ee0 BEQ
        if S.R12 == S.R10 then S.pc = 0x63080 else S.pc = 0x62ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ec8] = 7

EsoDoom.AotBlocks[0x62ee4] = function(S)
        -- 0x00062ee4 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x00062ee8 ADDI
        S.R7 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062eec LW
        S.R11 = S.mem[(S.R29 + (0))] or 0
        -- 0x00062ef0 LW
        S.R10 = S.mem[(S.R29 + (4))] or 0
        -- 0x00062ef4 ADDI
        S.R8 = BitAnd((S.R7 + (1)), 0xFFFFFFFF)
        -- 0x00062ef8 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062efc SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062f00 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00062f04 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x00062f08 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00062f0c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062f10 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f14 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62eec else S.pc = 0x62f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ee4] = 13

EsoDoom.AotBlocks[0x62eec] = function(S)
        -- 0x00062eec LW
        S.R11 = S.mem[(S.R29 + (0))] or 0
        -- 0x00062ef0 LW
        S.R10 = S.mem[(S.R29 + (4))] or 0
        -- 0x00062ef4 ADDI
        S.R8 = BitAnd((S.R7 + (1)), 0xFFFFFFFF)
        -- 0x00062ef8 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062efc SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R5 % 0x20)), 0xFFFFFFFF)
        -- 0x00062f00 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00062f04 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x00062f08 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00062f0c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00062f10 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f14 BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62eec else S.pc = 0x62f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62eec] = 11

EsoDoom.AotBlocks[0x62f18] = function(S)
        -- 0x00062f18 LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x00062f1c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062f20 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00062f24 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00062f28 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00062f2c SRL
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R31, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062f30 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00062f34 JAL
        S.pc = 0x62cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x62f18] = 8

EsoDoom.AotBlocks[0x62f24] = function(S)
        -- 0x00062f24 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00062f28 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00062f2c SRL
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R31, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00062f30 SW
        S.mem[(S.R13 + (0))] = S.R31
        -- 0x00062f34 JAL
        S.pc = 0x62cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x62f24] = 5

EsoDoom.AotBlocks[0x62f38] = function(S)
        -- 0x00062f38 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00062f3c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00062f40 BEQ
        if S.R13 == S.R11 then S.pc = 0x63138 else S.pc = 0x62f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f38] = 3

EsoDoom.AotBlocks[0x62f44] = function(S)
        -- 0x00062f44 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00062f48 SLTU
        S.R15 = (S.R13 < S.R15) and 1 or 0
        -- 0x00062f4c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00062f50 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00062f54 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062f58 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x630c0 else S.pc = 0x62f5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f44] = 6

EsoDoom.AotBlocks[0x62f5c] = function(S)
        -- 0x00062f5c ADDI
        S.R28 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00062f60 ADDI
        S.R14 = BitAnd((S.R0 + (2047)), 0xFFFFFFFF)
        -- 0x00062f64 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f68 BEQ
        if S.R28 == S.R14 then S.pc = 0x62bdc else S.pc = 0x62f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f5c] = 4

EsoDoom.AotBlocks[0x62f6c] = function(S)
        -- 0x00062f6c JAL
        S.pc = 0x62d78
        return
end
EsoDoom.AotBlockInsnCounts[0x62f6c] = 1

EsoDoom.AotBlocks[0x62f70] = function(S)
        -- 0x00062f70 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00062f74 BEQ
        if S.R6 == S.R15 then S.pc = 0x630d8 else S.pc = 0x62f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f70] = 2

EsoDoom.AotBlocks[0x62f78] = function(S)
        -- 0x00062f78 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00062f7c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00062f80 BEQ
        if S.R6 == S.R15 then S.pc = 0x630c8 else S.pc = 0x62f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f78] = 3

EsoDoom.AotBlocks[0x62f84] = function(S)
        -- 0x00062f84 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00062f88 ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x00062f8c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00062f90 JAL
        S.pc = 0x62da4
        return
end
EsoDoom.AotBlockInsnCounts[0x62f84] = 4

EsoDoom.AotBlocks[0x62f94] = function(S)
        -- 0x00062f94 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062f98 JAL
        S.pc = 0x62c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x62f94] = 2

EsoDoom.AotBlocks[0x62f9c] = function(S)
        -- 0x00062f9c SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062fa0 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x62fe4 else S.pc = 0x62fa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62f9c] = 2

EsoDoom.AotBlocks[0x62fa4] = function(S)
        -- 0x00062fa4 LUI
        S.R13 = 0xff800000
        -- 0x00062fa8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062fac AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00062fb0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062fb4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062fb8 JAL
        S.pc = 0x62b38
        return
end
EsoDoom.AotBlockInsnCounts[0x62fa4] = 6

EsoDoom.AotBlocks[0x62fbc] = function(S)
        -- 0x00062fbc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062fc0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x62d8c else S.pc = 0x62fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62fbc] = 2

EsoDoom.AotBlocks[0x62fc4] = function(S)
        -- 0x00062fc4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00062fc8 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062fcc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63064 else S.pc = 0x62fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62fc4] = 3

EsoDoom.AotBlocks[0x62fc8] = function(S)
        -- 0x00062fc8 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00062fcc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x63064 else S.pc = 0x62fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x62fc8] = 2

EsoDoom.AotBlocks[0x62fd0] = function(S)
        -- 0x00062fd0 LUI
        S.R13 = 0xff800000
        -- 0x00062fd4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00062fd8 AND
        S.R13 = EsoDoom.BitAnd(S.R12, S.R13)
        -- 0x00062fdc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00062fe0 JAL
        S.pc = 0x62b38
        return
end
EsoDoom.AotBlockInsnCounts[0x62fd0] = 5

EsoDoom.AotBlocks[0x62fe4] = function(S)
        -- 0x00062fe4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00062fe8 SLLI
        S.R13 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00062fec SLLI
        S.R15 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00062ff0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00062ff4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00062ff8 JAL
        S.pc = 0x62ac0
        return
end
EsoDoom.AotBlockInsnCounts[0x62fe4] = 6

EsoDoom.AotBlocks[0x62ffc] = function(S)
        -- 0x00062ffc BEQ
        if S.R16 == S.R0 then S.pc = 0x6301c else S.pc = 0x63000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x62ffc] = 1

EsoDoom.AotBlocks[0x63000] = function(S)
        -- 0x00063000 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063004 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063008 JAL
        S.pc = 0x62d68
        return
end
EsoDoom.AotBlockInsnCounts[0x63000] = 3

EsoDoom.AotBlocks[0x6300c] = function(S)
        -- 0x0006300c BNE
        if S.R16 ~= S.R0 then S.pc = 0x6301c else S.pc = 0x63010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6300c] = 1

EsoDoom.AotBlocks[0x63010] = function(S)
        -- 0x00063010 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063014 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063018 JAL
        S.pc = 0x62c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x63010] = 3

EsoDoom.AotBlocks[0x6301c] = function(S)
        -- 0x0006301c ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00063020 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063024 JAL
        S.pc = 0x62c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x6301c] = 3

EsoDoom.AotBlocks[0x63028] = function(S)
        -- 0x00063028 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0006302c BEQ
        if S.R16 == S.R0 then S.pc = 0x62dd4 else S.pc = 0x63030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63028] = 2

EsoDoom.AotBlocks[0x63030] = function(S)
        -- 0x00063030 ADDI
        S.R13 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00063034 SLTU
        S.R15 = (S.R13 < S.R15) and 1 or 0
        -- 0x00063038 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0006303c ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00063040 SLLI
        S.R13 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00063044 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x62ddc else S.pc = 0x63048 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63030] = 6

EsoDoom.AotBlocks[0x63048] = function(S)
        -- 0x00063048 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x0006304c SLLI
        S.R10 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063050 SLLI
        S.R13 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x00063054 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00063058 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0006305c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00063060 JAL
        S.pc = 0x62b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x63048] = 7

EsoDoom.AotBlocks[0x63064] = function(S)
        -- 0x00063064 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00063068 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0006306c SLLI
        S.R10 = BitAnd((S.R12 * 536870912), 0xFFFFFFFF)
        -- 0x00063070 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00063074 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x00063078 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0006307c JAL
        S.pc = 0x62b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x63064] = 7

EsoDoom.AotBlocks[0x63080] = function(S)
        -- 0x00063080 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063084 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063088 JAL
        S.pc = 0x62f24
        return
end
EsoDoom.AotBlockInsnCounts[0x63080] = 3

EsoDoom.AotBlocks[0x6308c] = function(S)
        -- 0x0006308c SLTIU
        S.R11 = (S.R11 < 0xfffffff8) and 1 or 0
        -- 0x00063090 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00063094 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00063098 SLLI
        S.R11 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0006309c BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x6328c else S.pc = 0x630a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x6308c] = 5

EsoDoom.AotBlocks[0x630a0] = function(S)
        -- 0x000630a0 BEQ
        if S.R13 == S.R0 then S.pc = 0x6324c else S.pc = 0x630a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x630a0] = 1

EsoDoom.AotBlocks[0x630a4] = function(S)
        -- 0x000630a4 ADDI
        S.R14 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000630a8 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x000630ac ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000630b0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000630b4 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000630b8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63254 else S.pc = 0x630bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x630a4] = 6

EsoDoom.AotBlocks[0x630b4] = function(S)
        -- 0x000630b4 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x000630b8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63254 else S.pc = 0x630bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x630b4] = 2

EsoDoom.AotBlocks[0x630bc] = function(S)
        -- 0x000630bc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630c4 JAL
        S.pc = 0x63048
        return
end
EsoDoom.AotBlockInsnCounts[0x630bc] = 3

EsoDoom.AotBlocks[0x630c0] = function(S)
        -- 0x000630c0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000630c4 JAL
        S.pc = 0x63048
        return
end
EsoDoom.AotBlockInsnCounts[0x630c0] = 2

EsoDoom.AotBlocks[0x630c8] = function(S)
        -- 0x000630c8 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000630cc ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x000630d0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000630d4 JAL
        S.pc = 0x62dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x630c8] = 4

EsoDoom.AotBlocks[0x630d8] = function(S)
        -- 0x000630d8 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000630dc ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000630e0 ADDI
        S.R14 = BitAnd((S.R0 + (2046)), 0xFFFFFFFF)
        -- 0x000630e4 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000630e8 BEQ
        if S.R16 == S.R0 then S.pc = 0x62dd4 else S.pc = 0x630ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x630d8] = 5

EsoDoom.AotBlocks[0x630ec] = function(S)
        -- 0x000630ec JAL
        S.pc = 0x63030
        return
end
EsoDoom.AotBlockInsnCounts[0x630ec] = 1

EsoDoom.AotBlocks[0x630f0] = function(S)
        -- 0x000630f0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000630f4 JAL
        S.pc = 0x63048
        return
end
EsoDoom.AotBlockInsnCounts[0x630f0] = 2

EsoDoom.AotBlocks[0x630f8] = function(S)
        -- 0x000630f8 BEQ
        if S.R16 == S.R0 then S.pc = 0x62d68 else S.pc = 0x630fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x630f8] = 1

EsoDoom.AotBlocks[0x630fc] = function(S)
        -- 0x000630fc ADDI
        S.R14 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00063100 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x00063104 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063108 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006310c JAL
        S.pc = 0x62d68
        return
end
EsoDoom.AotBlockInsnCounts[0x630fc] = 5

EsoDoom.AotBlocks[0x63110] = function(S)
        -- 0x00063110 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00063114 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00063118 BEQ
        if S.R14 == S.R13 then S.pc = 0x62d68 else S.pc = 0x6311c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63110] = 3

EsoDoom.AotBlocks[0x6311c] = function(S)
        -- 0x0006311c ADD
        S.R14 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00063120 SLTU
        S.R15 = (S.R14 < S.R15) and 1 or 0
        -- 0x00063124 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00063128 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006312c JAL
        S.pc = 0x62d68
        return
end
EsoDoom.AotBlockInsnCounts[0x6311c] = 5

EsoDoom.AotBlocks[0x63130] = function(S)
        -- 0x00063130 BNE
        if S.R16 ~= S.R0 then S.pc = 0x62d68 else S.pc = 0x63134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63130] = 1

