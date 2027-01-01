-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x170e0] = function(S)
        -- 0x000170e0 ADD
        S.R6 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x000170e4 SLLI
        S.R5 = BitAnd((S.R6 * 32), 0xFFFFFFFF)
        -- 0x000170e8 LUI
        S.R10 = 0x6b000
        -- 0x000170ec LUI
        S.R29 = 0x38e39000
        -- 0x000170f0 LW
        S.R7 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000170f4 ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x000170f8 SLLI
        S.R6 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x000170fc ADDI
        S.R10 = BitAnd((S.R10 + (-456)), 0xFFFFFFFF)
        -- 0x00017100 ADDI
        S.R29 = BitAnd((S.R29 + (-455)), 0xFFFFFFFF)
        -- 0x00017104 ADDI
        S.R30 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00017108 ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001710c JAL
        S.pc = 0x1715c
        return
end
EsoDoom.AotBlockInsnCounts[0x170e0] = 12

EsoDoom.AotBlocks[0x17110] = function(S)
        -- 0x00017110 ADD
        S.R8 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x00017114 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x00017118 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001711c ADD
        S.R8 = BitAnd((S.R17 + S.R8), 0xFFFFFFFF)
        -- 0x00017120 LW
        S.R8 = S.mem[(S.R8 + (0))] or 0
        -- 0x00017124 BEQ
        if S.R8 == S.R0 then S.pc = 0x1713c else S.pc = 0x17128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17110] = 6

EsoDoom.AotBlocks[0x17128] = function(S)
        -- 0x00017128 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x1712c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17128] = 1

EsoDoom.AotBlocks[0x1712c] = function(S)
        -- 0x0001712c LW
        S.R13 = S.mem[(S.R5 + (156))] or 0
        -- 0x00017130 BEQ
        if S.R13 == S.R0 then S.pc = 0x16fbc else S.pc = 0x17134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1712c] = 2

EsoDoom.AotBlocks[0x17134] = function(S)
        -- 0x00017134 LW
        S.R13 = S.mem[(S.R5 + (56))] or 0
        -- 0x00017138 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x1713c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17134] = 2

EsoDoom.AotBlocks[0x1713c] = function(S)
        -- 0x0001713c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00017140 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00017144 MULHU
        S.R13 = math.floor((S.R15 * S.R29) / 0x100000000)
        -- 0x00017148 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0001714c SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00017150 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00017154 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00017158 BEQ
        if S.R15 == S.R16 then S.pc = 0x17194 else S.pc = 0x1715c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1713c] = 8

EsoDoom.AotBlocks[0x1715c] = function(S)
        -- 0x0001715c SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00017160 ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00017164 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017168 BEQ
        if S.R13 == S.R30 then S.pc = 0x1713c else S.pc = 0x1716c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1715c] = 4

EsoDoom.AotBlocks[0x1716c] = function(S)
        -- 0x0001716c ADDI
        S.R8 = BitAnd((S.R13 + (-5)), 0xFFFFFFFF)
        -- 0x00017170 BLTU
        if S.R31 < S.R8 then S.pc = 0x17110 else S.pc = 0x17174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1716c] = 2

EsoDoom.AotBlocks[0x17174] = function(S)
        -- 0x00017174 BNE
        if S.R28 ~= S.R0 then S.pc = 0x1717c else S.pc = 0x17178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17174] = 1

EsoDoom.AotBlocks[0x17178] = function(S)
        -- 0x00017178 BEQ
        if S.R7 == S.R0 then S.pc = 0x1713c else S.pc = 0x1717c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17178] = 1

EsoDoom.AotBlocks[0x1717c] = function(S)
        -- 0x0001717c ADD
        S.R13 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x00017180 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00017184 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00017188 LW
        S.R13 = S.mem[(S.R13 + (128))] or 0
        -- 0x0001718c BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x17190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1717c] = 5

EsoDoom.AotBlocks[0x17190] = function(S)
        -- 0x00017190 JAL
        S.pc = 0x1713c
        return
end
EsoDoom.AotBlockInsnCounts[0x17190] = 1

EsoDoom.AotBlocks[0x17194] = function(S)
        -- 0x00017194 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00017198 JAL
        S.pc = 0x16fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x17194] = 2

EsoDoom.AotBlocks[0x1719c] = function(S)
        -- 0x0001719c ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000171a0 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x1719c] = 2

EsoDoom.AotBlocks[0x171a4] = function(S)
        -- 0x000171a4 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000171a8 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171a4] = 2

EsoDoom.AotBlocks[0x171ac] = function(S)
        -- 0x000171ac ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000171b0 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171ac] = 2

EsoDoom.AotBlocks[0x171b4] = function(S)
        -- 0x000171b4 ADDI
        S.R16 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000171b8 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171b4] = 2

EsoDoom.AotBlocks[0x171bc] = function(S)
        -- 0x000171bc ADDI
        S.R16 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000171c0 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171bc] = 2

EsoDoom.AotBlocks[0x171c4] = function(S)
        -- 0x000171c4 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000171c8 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171c4] = 2

EsoDoom.AotBlocks[0x171c8] = function(S)
        -- 0x000171c8 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171c8] = 1

EsoDoom.AotBlocks[0x171cc] = function(S)
        -- 0x000171cc ADDI
        S.R16 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000171d0 JAL
        S.pc = 0x17054
        return
end
EsoDoom.AotBlockInsnCounts[0x171cc] = 2

EsoDoom.AotBlocks[0x171d4] = function(S)
        -- 0x000171d4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000171d8 JAL
        S.pc = 0x168a0
        return
end
EsoDoom.AotBlockInsnCounts[0x171d4] = 2

EsoDoom.AotBlocks[0x171dc] = function(S)
        -- 0x000171dc LUI
        S.R10 = 0x67000
        -- 0x000171e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000171e4 ADDI
        S.R10 = BitAnd((S.R10 + (-1688)), 0xFFFFFFFF)
        -- 0x000171e8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000171ec SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000171f0 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000171f4 JAL
        S.R1 = 0x171f8
        S.pc = 0x3ad94
        return
end
EsoDoom.AotBlockInsnCounts[0x171dc] = 7

EsoDoom.AotBlocks[0x171f8] = function(S)
        -- 0x000171f8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000171fc SW
        S.mem[(S.R3 + (400))] = S.R10
        -- 0x00017200 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017204 BEQ
        if S.R14 == S.R15 then S.pc = 0x17358 else S.pc = 0x17208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x171f8] = 4

EsoDoom.AotBlocks[0x17208] = function(S)
        -- 0x00017208 LW
        S.R12 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001720c LW
        S.R14 = S.mem[(S.R3 + (-1764))] or 0
        -- 0x00017210 SW
        S.mem[(S.R3 + (-784))] = S.R12
        -- 0x00017214 BNE
        if S.R14 ~= S.R0 then S.pc = 0x17220 else S.pc = 0x17218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17208] = 4

EsoDoom.AotBlocks[0x17218] = function(S)
        -- 0x00017218 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001721c SW
        S.mem[(S.R3 + (-1764))] = S.R14
        -- 0x00017220 LUI
        S.R14 = 0x498000
        -- 0x00017224 LUI
        S.R8 = 0x498000
        -- 0x00017228 ADDI
        S.R14 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x0001722c ADDI
        S.R8 = BitAnd((S.R8 + (-172)), 0xFFFFFFFF)
        -- 0x00017230 LUI
        S.R13 = 0x498000
        -- 0x00017234 SW
        S.mem[(S.R3 + (-712))] = S.R0
        -- 0x00017238 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0001723c ADDI
        S.R15 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x00017240 ADDI
        S.R13 = BitAnd((S.R13 + (980)), 0xFFFFFFFF)
        -- 0x00017244 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017248 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001724c SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00017250 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00017254 BEQ
        if S.R12 == S.R0 then S.pc = 0x17268 else S.pc = 0x17258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17218] = 16

EsoDoom.AotBlocks[0x17220] = function(S)
        -- 0x00017220 LUI
        S.R14 = 0x498000
        -- 0x00017224 LUI
        S.R8 = 0x498000
        -- 0x00017228 ADDI
        S.R14 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x0001722c ADDI
        S.R8 = BitAnd((S.R8 + (-172)), 0xFFFFFFFF)
        -- 0x00017230 LUI
        S.R13 = 0x498000
        -- 0x00017234 SW
        S.mem[(S.R3 + (-712))] = S.R0
        -- 0x00017238 ADDI
        S.R11 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x0001723c ADDI
        S.R15 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x00017240 ADDI
        S.R13 = BitAnd((S.R13 + (980)), 0xFFFFFFFF)
        -- 0x00017244 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017248 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001724c SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00017250 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00017254 BEQ
        if S.R12 == S.R0 then S.pc = 0x17268 else S.pc = 0x17258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17220] = 14

EsoDoom.AotBlocks[0x17248] = function(S)
        -- 0x00017248 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001724c SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00017250 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00017254 BEQ
        if S.R12 == S.R0 then S.pc = 0x17268 else S.pc = 0x17258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17248] = 4

EsoDoom.AotBlocks[0x17258] = function(S)
        -- 0x00017258 LW
        S.R12 = S.mem[(S.R15 + (-100))] or 0
        -- 0x0001725c BNE
        if S.R12 ~= S.R10 then S.pc = 0x17268 else S.pc = 0x17260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17258] = 2

EsoDoom.AotBlocks[0x17260] = function(S)
        -- 0x00017260 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017264 SW
        S.mem[(S.R15 + (-100))] = S.R12
        -- 0x00017268 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0001726c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00017270 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00017274 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00017278 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0001727c ADDI
        S.R15 = BitAnd((S.R15 + (288)), 0xFFFFFFFF)
        -- 0x00017280 BNE
        if S.R14 ~= S.R11 then S.pc = 0x17248 else S.pc = 0x17284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17260] = 9

EsoDoom.AotBlocks[0x17268] = function(S)
        -- 0x00017268 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0001726c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00017270 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00017274 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00017278 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0001727c ADDI
        S.R15 = BitAnd((S.R15 + (288)), 0xFFFFFFFF)
        -- 0x00017280 BNE
        if S.R14 ~= S.R11 then S.pc = 0x17248 else S.pc = 0x17284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17268] = 7

EsoDoom.AotBlocks[0x17284] = function(S)
        -- 0x00017284 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00017288 LW
        S.R11 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001728c LW
        S.R10 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00017290 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017294 JAL
        S.R1 = 0x17298
        S.pc = 0x34b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x17284] = 5

EsoDoom.AotBlocks[0x17298] = function(S)
        -- 0x00017298 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001729c SW
        S.mem[(S.R3 + (-780))] = S.R14
        -- 0x000172a0 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000172a4 JAL
        S.R1 = 0x172a8
        S.pc = 0x4b244
        return
end
EsoDoom.AotBlockInsnCounts[0x17298] = 4

EsoDoom.AotBlocks[0x172a4] = function(S)
        -- 0x000172a4 JAL
        S.R1 = 0x172a8
        S.pc = 0x4b244
        return
end
EsoDoom.AotBlockInsnCounts[0x172a4] = 1

EsoDoom.AotBlocks[0x172a8] = function(S)
        -- 0x000172a8 LUI
        S.R10 = 0x498000
        -- 0x000172ac ADDI
        S.R12 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000172b0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000172b4 ADDI
        S.R10 = BitAnd((S.R10 + (-1924)), 0xFFFFFFFF)
        -- 0x000172b8 JAL
        S.R1 = 0x172bc
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x172a8] = 5

EsoDoom.AotBlocks[0x172bc] = function(S)
        -- 0x000172bc LUI
        S.R15 = 0x498000
        -- 0x000172c0 LUI
        S.R10 = 0x498000
        -- 0x000172c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x000172c8 ADDI
        S.R10 = BitAnd((S.R10 + (-2044)), 0xFFFFFFFF)
        -- 0x000172cc ADDI
        S.R12 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x000172d0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000172d4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000172d8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000172dc SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000172e0 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x000172e4 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x000172e8 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x000172ec SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x000172f0 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000172f4 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x000172f8 SW
        S.mem[(S.R3 + (-896))] = S.R0
        -- 0x000172fc SW
        S.mem[(S.R3 + (-892))] = S.R0
        -- 0x00017300 SW
        S.mem[(S.R3 + (-888))] = S.R0
        -- 0x00017304 SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00017308 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x0001730c SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00017310 SW
        S.mem[(S.R3 + (-744))] = S.R0
        -- 0x00017314 SW
        S.mem[(S.R3 + (-740))] = S.R0
        -- 0x00017318 JAL
        S.R1 = 0x1731c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x172bc] = 24

EsoDoom.AotBlocks[0x172fc] = function(S)
        -- 0x000172fc SW
        S.mem[(S.R3 + (-892))] = S.R0
        -- 0x00017300 SW
        S.mem[(S.R3 + (-888))] = S.R0
        -- 0x00017304 SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00017308 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x0001730c SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00017310 SW
        S.mem[(S.R3 + (-744))] = S.R0
        -- 0x00017314 SW
        S.mem[(S.R3 + (-740))] = S.R0
        -- 0x00017318 JAL
        S.R1 = 0x1731c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x172fc] = 8

EsoDoom.AotBlocks[0x1731c] = function(S)
        -- 0x0001731c LW
        S.R15 = S.mem[(S.R3 + (-840))] or 0
        -- 0x00017320 BEQ
        if S.R15 == S.R0 then S.pc = 0x17344 else S.pc = 0x17324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1731c] = 2

EsoDoom.AotBlocks[0x17324] = function(S)
        -- 0x00017324 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00017328 LUI
        S.R14 = 0x67000
        -- 0x0001732c ADDI
        S.R14 = BitAnd((S.R14 + (-1680)), 0xFFFFFFFF)
        -- 0x00017330 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00017334 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017338 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0001733c ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00017340 SW
        S.mem[(S.R8 + (224))] = S.R14
        -- 0x00017344 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017348 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001734c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00017350 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00017354 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17324] = 13

EsoDoom.AotBlocks[0x17344] = function(S)
        -- 0x00017344 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017348 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001734c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00017350 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00017354 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17344] = 5

EsoDoom.AotBlocks[0x17358] = function(S)
        -- 0x00017358 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001735c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017360 ADDI
        S.R15 = BitAnd((S.R15 + (-8)), 0xFFFFFFFF)
        -- 0x00017364 BLTU
        if S.R14 < S.R15 then S.pc = 0x17208 else S.pc = 0x17368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17358] = 4

EsoDoom.AotBlocks[0x17368] = function(S)
        -- 0x00017368 LW
        S.R15 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001736c ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00017370 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17388 else S.pc = 0x17374 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17368] = 3

EsoDoom.AotBlocks[0x17374] = function(S)
        -- 0x00017374 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017378 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1739c else S.pc = 0x1737c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17374] = 2

EsoDoom.AotBlocks[0x1737c] = function(S)
        -- 0x0001737c LUI
        S.R10 = 0x67000
        -- 0x00017380 ADDI
        S.R10 = BitAnd((S.R10 + (-1704)), 0xFFFFFFFF)
        -- 0x00017384 JAL
        S.pc = 0x17390
        return
end
EsoDoom.AotBlockInsnCounts[0x1737c] = 3

EsoDoom.AotBlocks[0x17388] = function(S)
        -- 0x00017388 LUI
        S.R10 = 0x67000
        -- 0x0001738c ADDI
        S.R10 = BitAnd((S.R10 + (-1712)), 0xFFFFFFFF)
        -- 0x00017390 JAL
        S.R1 = 0x17394
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x17388] = 3

EsoDoom.AotBlocks[0x17390] = function(S)
        -- 0x00017390 JAL
        S.R1 = 0x17394
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x17390] = 1

EsoDoom.AotBlocks[0x17394] = function(S)
        -- 0x00017394 SW
        S.mem[(S.R3 + (396))] = S.R10
        -- 0x00017398 JAL
        S.pc = 0x17208
        return
end
EsoDoom.AotBlockInsnCounts[0x17394] = 2

EsoDoom.AotBlocks[0x1739c] = function(S)
        -- 0x0001739c LUI
        S.R10 = 0x67000
        -- 0x000173a0 ADDI
        S.R10 = BitAnd((S.R10 + (-1696)), 0xFFFFFFFF)
        -- 0x000173a4 JAL
        S.pc = 0x17390
        return
end
EsoDoom.AotBlockInsnCounts[0x1739c] = 3

EsoDoom.AotBlocks[0x173a8] = function(S)
        -- 0x000173a8 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000173ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000173b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000173b4 LW
        S.R15 = S.mem[(S.R3 + (-836))] or 0
        -- 0x000173b8 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000173bc BNE
        if S.R14 ~= S.R0 then S.pc = 0x173fc else S.pc = 0x173c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173a8] = 6

EsoDoom.AotBlocks[0x173c0] = function(S)
        -- 0x000173c0 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000173c4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x174b8 else S.pc = 0x173c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173c0] = 2

EsoDoom.AotBlocks[0x173c8] = function(S)
        -- 0x000173c8 LW
        S.R14 = S.mem[(S.R3 + (-1500))] or 0
        -- 0x000173cc LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x000173d0 BEQ
        if S.R12 == S.R14 then S.pc = 0x174e8 else S.pc = 0x173d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173c8] = 3

EsoDoom.AotBlocks[0x173d4] = function(S)
        -- 0x000173d4 LW
        S.R14 = S.mem[(S.R3 + (-708))] or 0
        -- 0x000173d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000173dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x174fc else S.pc = 0x173e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173d4] = 3

EsoDoom.AotBlocks[0x173e0] = function(S)
        -- 0x000173e0 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000173e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x174fc else S.pc = 0x173e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173e0] = 2

EsoDoom.AotBlocks[0x173e8] = function(S)
        -- 0x000173e8 JAL
        S.R1 = 0x173ec
        S.pc = 0x1ecdc
        return
end
EsoDoom.AotBlockInsnCounts[0x173e8] = 1

EsoDoom.AotBlocks[0x173ec] = function(S)
        -- 0x000173ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000173f0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000173f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000173f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173ec] = 4

EsoDoom.AotBlocks[0x173fc] = function(S)
        -- 0x000173fc LW
        S.R13 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00017400 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00017404 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17418 else S.pc = 0x17408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x173fc] = 3

EsoDoom.AotBlocks[0x17408] = function(S)
        -- 0x00017408 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x0001740c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1773c else S.pc = 0x17410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17408] = 2

EsoDoom.AotBlocks[0x17410] = function(S)
        -- 0x00017410 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017414 BEQ
        if S.R14 == S.R15 then S.pc = 0x1773c else S.pc = 0x17418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17410] = 2

EsoDoom.AotBlocks[0x17418] = function(S)
        -- 0x00017418 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001741c BEQ
        if S.R14 == S.R15 then S.pc = 0x17548 else S.pc = 0x17420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17418] = 2

EsoDoom.AotBlocks[0x17420] = function(S)
        -- 0x00017420 LW
        S.R14 = S.mem[(S.R3 + (-840))] or 0
        -- 0x00017424 LW
        S.R15 = S.mem[(S.R16 + (0))] or 0
        -- 0x00017428 BEQ
        if S.R14 == S.R0 then S.pc = 0x17474 else S.pc = 0x1742c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17420] = 3

EsoDoom.AotBlocks[0x1742c] = function(S)
        -- 0x0001742c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017430 BEQ
        if S.R15 == S.R14 then S.pc = 0x1756c else S.pc = 0x17434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1742c] = 2

EsoDoom.AotBlocks[0x17434] = function(S)
        -- 0x00017434 BEQ
        if S.R15 == S.R0 then S.pc = 0x17478 else S.pc = 0x17438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17434] = 1

EsoDoom.AotBlocks[0x17438] = function(S)
        -- 0x00017438 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001743c BEQ
        if S.R15 == S.R14 then S.pc = 0x17748 else S.pc = 0x17440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17438] = 2

EsoDoom.AotBlocks[0x17440] = function(S)
        -- 0x00017440 BLTU
        if S.R14 < S.R15 then S.pc = 0x17464 else S.pc = 0x17444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17440] = 1

EsoDoom.AotBlocks[0x17444] = function(S)
        -- 0x00017444 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017448 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0001744c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17464 else S.pc = 0x17450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17444] = 3

EsoDoom.AotBlocks[0x17450] = function(S)
        -- 0x00017450 LUI
        S.R14 = 0x498000
        -- 0x00017454 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017458 ADDI
        S.R14 = BitAnd((S.R14 + (-1924)), 0xFFFFFFFF)
        -- 0x0001745c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00017460 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00017464 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017468 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001746c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017470 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17450] = 9

EsoDoom.AotBlocks[0x17464] = function(S)
        -- 0x00017464 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017468 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001746c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017470 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17464] = 4

EsoDoom.AotBlocks[0x17468] = function(S)
        -- 0x00017468 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001746c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017470 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17468] = 3

EsoDoom.AotBlocks[0x17474] = function(S)
        -- 0x00017474 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17530 else S.pc = 0x17478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17474] = 1

EsoDoom.AotBlocks[0x17478] = function(S)
        -- 0x00017478 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x0001747c LW
        S.R14 = S.mem[(S.R3 + (-588))] or 0
        -- 0x00017480 BEQ
        if S.R15 == S.R14 then S.pc = 0x17560 else S.pc = 0x17484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17478] = 3

EsoDoom.AotBlocks[0x17484] = function(S)
        -- 0x00017484 LW
        S.R14 = S.mem[(S.R3 + (-592))] or 0
        -- 0x00017488 BEQ
        if S.R15 == S.R14 then S.pc = 0x17730 else S.pc = 0x1748c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17484] = 2

EsoDoom.AotBlocks[0x1748c] = function(S)
        -- 0x0001748c LW
        S.R14 = S.mem[(S.R3 + (-1492))] or 0
        -- 0x00017490 BEQ
        if S.R15 == S.R14 then S.pc = 0x17844 else S.pc = 0x17494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1748c] = 2

EsoDoom.AotBlocks[0x17494] = function(S)
        -- 0x00017494 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00017498 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x173ec else S.pc = 0x1749c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17494] = 2

EsoDoom.AotBlocks[0x1749c] = function(S)
        -- 0x0001749c LUI
        S.R14 = 0x498000
        -- 0x000174a0 ADDI
        S.R14 = BitAnd((S.R14 + (-1924)), 0xFFFFFFFF)
        -- 0x000174a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000174a8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000174ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000174b0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x000174b4 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1749c] = 7

EsoDoom.AotBlocks[0x174a4] = function(S)
        -- 0x000174a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000174a8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000174ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000174b0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x000174b4 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x174a4] = 5

EsoDoom.AotBlocks[0x174b8] = function(S)
        -- 0x000174b8 LW
        S.R12 = S.mem[(S.R3 + (-708))] or 0
        -- 0x000174bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x000174c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x174fc else S.pc = 0x174c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174b8] = 3

EsoDoom.AotBlocks[0x174c4] = function(S)
        -- 0x000174c4 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000174c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x174fc else S.pc = 0x174cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x174c4] = 2

EsoDoom.AotBlocks[0x174cc] = function(S)
        -- 0x000174cc ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x000174d0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000174d4 BLTU
        if S.R15 < S.R14 then S.pc = 0x17464 else S.pc = 0x174d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174cc] = 3

EsoDoom.AotBlocks[0x174d4] = function(S)
        -- 0x000174d4 BLTU
        if S.R15 < S.R14 then S.pc = 0x17464 else S.pc = 0x174d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174d4] = 1

EsoDoom.AotBlocks[0x174d8] = function(S)
        -- 0x000174d8 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x000174dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x173e8 else S.pc = 0x174e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174d8] = 2

EsoDoom.AotBlocks[0x174e0] = function(S)
        -- 0x000174e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000174e4 JAL
        S.pc = 0x17468
        return
end
EsoDoom.AotBlockInsnCounts[0x174e0] = 2

EsoDoom.AotBlocks[0x174e8] = function(S)
        -- 0x000174e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x177ec else S.pc = 0x174ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x174e8] = 1

EsoDoom.AotBlocks[0x174ec] = function(S)
        -- 0x000174ec LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x000174f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x177ec else S.pc = 0x174f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x174ec] = 2

EsoDoom.AotBlocks[0x174f4] = function(S)
        -- 0x000174f4 LW
        S.R15 = S.mem[(S.R3 + (-708))] or 0
        -- 0x000174f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x173e0 else S.pc = 0x174fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x174f4] = 2

EsoDoom.AotBlocks[0x174fc] = function(S)
        -- 0x000174fc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00017500 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00017504 JAL
        S.R1 = 0x17508
        S.pc = 0x1b258
        return
end
EsoDoom.AotBlockInsnCounts[0x174fc] = 3

EsoDoom.AotBlocks[0x17508] = function(S)
        -- 0x00017508 BNE
        if S.R10 ~= S.R0 then S.pc = 0x173ec else S.pc = 0x1750c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17508] = 1

EsoDoom.AotBlocks[0x1750c] = function(S)
        -- 0x0001750c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017510 JAL
        S.R1 = 0x17514
        S.pc = 0x42448
        return
end
EsoDoom.AotBlockInsnCounts[0x1750c] = 2

EsoDoom.AotBlocks[0x17514] = function(S)
        -- 0x00017514 BNE
        if S.R10 ~= S.R0 then S.pc = 0x173ec else S.pc = 0x17518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17514] = 1

EsoDoom.AotBlocks[0x17518] = function(S)
        -- 0x00017518 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001751c JAL
        S.R1 = 0x17520
        S.pc = 0x10b40
        return
end
EsoDoom.AotBlockInsnCounts[0x17518] = 2

EsoDoom.AotBlocks[0x17520] = function(S)
        -- 0x00017520 BNE
        if S.R10 ~= S.R0 then S.pc = 0x173ec else S.pc = 0x17524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17520] = 1

EsoDoom.AotBlocks[0x17524] = function(S)
        -- 0x00017524 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00017528 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001752c JAL
        S.pc = 0x17418
        return
end
EsoDoom.AotBlockInsnCounts[0x17524] = 3

EsoDoom.AotBlocks[0x17530] = function(S)
        -- 0x00017530 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017534 BEQ
        if S.R15 == S.R14 then S.pc = 0x17748 else S.pc = 0x17538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17530] = 2

EsoDoom.AotBlocks[0x17538] = function(S)
        -- 0x00017538 BLTU
        if S.R14 < S.R15 then S.pc = 0x17464 else S.pc = 0x1753c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17538] = 1

EsoDoom.AotBlocks[0x1753c] = function(S)
        -- 0x0001753c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017540 BNE
        if S.R15 ~= S.R14 then S.pc = 0x1757c else S.pc = 0x17544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1753c] = 2

EsoDoom.AotBlocks[0x17544] = function(S)
        -- 0x00017544 JAL
        S.pc = 0x17444
        return
end
EsoDoom.AotBlockInsnCounts[0x17544] = 1

EsoDoom.AotBlocks[0x17548] = function(S)
        -- 0x00017548 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0001754c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00017550 JAL
        S.R1 = 0x17554
        S.pc = 0x153d0
        return
end
EsoDoom.AotBlockInsnCounts[0x17548] = 3

EsoDoom.AotBlocks[0x17554] = function(S)
        -- 0x00017554 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017558 BEQ
        if S.R10 == S.R0 then S.pc = 0x17420 else S.pc = 0x1755c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17554] = 2

EsoDoom.AotBlocks[0x1755c] = function(S)
        -- 0x0001755c JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1755c] = 1

EsoDoom.AotBlocks[0x17560] = function(S)
        -- 0x00017560 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017564 SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x00017568 JAL
        S.pc = 0x1748c
        return
end
EsoDoom.AotBlockInsnCounts[0x17560] = 3

EsoDoom.AotBlocks[0x1756c] = function(S)
        -- 0x0001756c LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x00017570 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17578 else S.pc = 0x17574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1756c] = 2

EsoDoom.AotBlocks[0x17574] = function(S)
        -- 0x00017574 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00017578 SW
        S.mem[(S.R3 + (-844))] = S.R15
        -- 0x0001757c LUI
        S.R15 = 0x498000
        -- 0x00017580 ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x00017584 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017588 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001758c LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x00017590 LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x00017594 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00017598 BNE
        if S.R10 ~= S.R0 then S.pc = 0x175b0 else S.pc = 0x1759c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17574] = 10

EsoDoom.AotBlocks[0x17578] = function(S)
        -- 0x00017578 SW
        S.mem[(S.R3 + (-844))] = S.R15
        -- 0x0001757c LUI
        S.R15 = 0x498000
        -- 0x00017580 ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x00017584 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017588 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001758c LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x00017590 LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x00017594 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00017598 BNE
        if S.R10 ~= S.R0 then S.pc = 0x175b0 else S.pc = 0x1759c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17578] = 9

EsoDoom.AotBlocks[0x1757c] = function(S)
        -- 0x0001757c LUI
        S.R15 = 0x498000
        -- 0x00017580 ADDI
        S.R15 = BitAnd((S.R15 + (-1960)), 0xFFFFFFFF)
        -- 0x00017584 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017588 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001758c LW
        S.R13 = S.mem[(S.R3 + (-1480))] or 0
        -- 0x00017590 LW
        S.R11 = S.mem[(S.R3 + (-1484))] or 0
        -- 0x00017594 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00017598 BNE
        if S.R10 ~= S.R0 then S.pc = 0x175b0 else S.pc = 0x1759c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1757c] = 8

EsoDoom.AotBlocks[0x1759c] = function(S)
        -- 0x0001759c BEQ
        if S.R12 == S.R0 then S.pc = 0x175b0 else S.pc = 0x175a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1759c] = 1

EsoDoom.AotBlocks[0x175a0] = function(S)
        -- 0x000175a0 BEQ
        if S.R13 == S.R0 then S.pc = 0x1785c else S.pc = 0x175a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175a0] = 1

EsoDoom.AotBlocks[0x175a4] = function(S)
        -- 0x000175a4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x175b0 else S.pc = 0x175a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175a4] = 1

EsoDoom.AotBlocks[0x175a8] = function(S)
        -- 0x000175a8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000175ac SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000175b0 LW
        S.R17 = S.mem[(S.R15 + (8))] or 0
        -- 0x000175b4 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000175b8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000175bc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000175c0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x175d8 else S.pc = 0x175c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175a8] = 7

EsoDoom.AotBlocks[0x175b0] = function(S)
        -- 0x000175b0 LW
        S.R17 = S.mem[(S.R15 + (8))] or 0
        -- 0x000175b4 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000175b8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000175bc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000175c0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x175d8 else S.pc = 0x175c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175b0] = 5

EsoDoom.AotBlocks[0x175c4] = function(S)
        -- 0x000175c4 BEQ
        if S.R12 == S.R0 then S.pc = 0x175d8 else S.pc = 0x175c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175c4] = 1

EsoDoom.AotBlocks[0x175c8] = function(S)
        -- 0x000175c8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000175cc BEQ
        if S.R13 == S.R12 then S.pc = 0x17880 else S.pc = 0x175d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175c8] = 2

EsoDoom.AotBlocks[0x175d0] = function(S)
        -- 0x000175d0 BNE
        if S.R11 ~= S.R12 then S.pc = 0x175d8 else S.pc = 0x175d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175d0] = 1

EsoDoom.AotBlocks[0x175d4] = function(S)
        -- 0x000175d4 SW
        S.mem[(S.R3 + (-848))] = S.R11
        -- 0x000175d8 LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x000175dc SW
        S.mem[(S.R15 + (8))] = S.R10
        -- 0x000175e0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000175e4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x000175e8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x17604 else S.pc = 0x175ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x175d4] = 6

EsoDoom.AotBlocks[0x175d8] = function(S)
        -- 0x000175d8 LW
        S.R17 = S.mem[(S.R15 + (12))] or 0
        -- 0x000175dc SW
        S.mem[(S.R15 + (8))] = S.R10
        -- 0x000175e0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000175e4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x000175e8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x17604 else S.pc = 0x175ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x175d8] = 5

EsoDoom.AotBlocks[0x175ec] = function(S)
        -- 0x000175ec BEQ
        if S.R12 == S.R0 then S.pc = 0x17604 else S.pc = 0x175f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175ec] = 1

EsoDoom.AotBlocks[0x175f0] = function(S)
        -- 0x000175f0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000175f4 BEQ
        if S.R13 == S.R12 then S.pc = 0x17874 else S.pc = 0x175f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175f0] = 2

EsoDoom.AotBlocks[0x175f8] = function(S)
        -- 0x000175f8 BNE
        if S.R11 ~= S.R12 then S.pc = 0x17604 else S.pc = 0x175fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x175f8] = 1

EsoDoom.AotBlocks[0x175fc] = function(S)
        -- 0x000175fc ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017600 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017604 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00017608 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0001760c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00017610 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 3), 0xFFFFFFFF)
        -- 0x00017614 BNE
        if S.R17 ~= S.R0 then S.pc = 0x17630 else S.pc = 0x17618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x175fc] = 7

EsoDoom.AotBlocks[0x17604] = function(S)
        -- 0x00017604 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00017608 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0001760c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00017610 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 3), 0xFFFFFFFF)
        -- 0x00017614 BNE
        if S.R17 ~= S.R0 then S.pc = 0x17630 else S.pc = 0x17618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17604] = 5

EsoDoom.AotBlocks[0x17618] = function(S)
        -- 0x00017618 BEQ
        if S.R12 == S.R0 then S.pc = 0x17630 else S.pc = 0x1761c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17618] = 1

EsoDoom.AotBlocks[0x1761c] = function(S)
        -- 0x0001761c ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017620 BEQ
        if S.R13 == S.R12 then S.pc = 0x17898 else S.pc = 0x17624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1761c] = 2

EsoDoom.AotBlocks[0x17624] = function(S)
        -- 0x00017624 BNE
        if S.R11 ~= S.R12 then S.pc = 0x17630 else S.pc = 0x17628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17624] = 1

EsoDoom.AotBlocks[0x17628] = function(S)
        -- 0x00017628 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001762c SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017630 LW
        S.R17 = S.mem[(S.R15 + (20))] or 0
        -- 0x00017634 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x00017638 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x0001763c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00017640 BNE
        if S.R17 ~= S.R0 then S.pc = 0x1765c else S.pc = 0x17644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17628] = 7

EsoDoom.AotBlocks[0x17630] = function(S)
        -- 0x00017630 LW
        S.R17 = S.mem[(S.R15 + (20))] or 0
        -- 0x00017634 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x00017638 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x0001763c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00017640 BNE
        if S.R17 ~= S.R0 then S.pc = 0x1765c else S.pc = 0x17644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17630] = 5

EsoDoom.AotBlocks[0x17644] = function(S)
        -- 0x00017644 BEQ
        if S.R12 == S.R0 then S.pc = 0x1765c else S.pc = 0x17648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17644] = 1

EsoDoom.AotBlocks[0x17648] = function(S)
        -- 0x00017648 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001764c BEQ
        if S.R13 == S.R12 then S.pc = 0x178b0 else S.pc = 0x17650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17648] = 2

EsoDoom.AotBlocks[0x17650] = function(S)
        -- 0x00017650 BNE
        if S.R11 ~= S.R12 then S.pc = 0x1765c else S.pc = 0x17654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17650] = 1

EsoDoom.AotBlocks[0x17654] = function(S)
        -- 0x00017654 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017658 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x0001765c LW
        S.R17 = S.mem[(S.R15 + (24))] or 0
        -- 0x00017660 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00017664 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x00017668 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x0001766c BNE
        if S.R17 ~= S.R0 then S.pc = 0x17688 else S.pc = 0x17670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17654] = 7

EsoDoom.AotBlocks[0x1765c] = function(S)
        -- 0x0001765c LW
        S.R17 = S.mem[(S.R15 + (24))] or 0
        -- 0x00017660 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00017664 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x00017668 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x0001766c BNE
        if S.R17 ~= S.R0 then S.pc = 0x17688 else S.pc = 0x17670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1765c] = 5

EsoDoom.AotBlocks[0x17670] = function(S)
        -- 0x00017670 BEQ
        if S.R12 == S.R0 then S.pc = 0x17688 else S.pc = 0x17674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17670] = 1

EsoDoom.AotBlocks[0x17674] = function(S)
        -- 0x00017674 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00017678 BEQ
        if S.R13 == S.R12 then S.pc = 0x17868 else S.pc = 0x1767c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17674] = 2

EsoDoom.AotBlocks[0x1767c] = function(S)
        -- 0x0001767c BNE
        if S.R11 ~= S.R12 then S.pc = 0x17688 else S.pc = 0x17680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1767c] = 1

EsoDoom.AotBlocks[0x17680] = function(S)
        -- 0x00017680 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017684 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017688 LW
        S.R17 = S.mem[(S.R15 + (28))] or 0
        -- 0x0001768c SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x00017690 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x40)
        -- 0x00017694 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 6), 0xFFFFFFFF)
        -- 0x00017698 BNE
        if S.R17 ~= S.R0 then S.pc = 0x176b4 else S.pc = 0x1769c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17680] = 7

EsoDoom.AotBlocks[0x17688] = function(S)
        -- 0x00017688 LW
        S.R17 = S.mem[(S.R15 + (28))] or 0
        -- 0x0001768c SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x00017690 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x40)
        -- 0x00017694 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R12, 6), 0xFFFFFFFF)
        -- 0x00017698 BNE
        if S.R17 ~= S.R0 then S.pc = 0x176b4 else S.pc = 0x1769c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17688] = 5

EsoDoom.AotBlocks[0x1769c] = function(S)
        -- 0x0001769c BEQ
        if S.R12 == S.R0 then S.pc = 0x176b4 else S.pc = 0x176a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1769c] = 1

EsoDoom.AotBlocks[0x176a0] = function(S)
        -- 0x000176a0 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000176a4 BEQ
        if S.R13 == S.R12 then S.pc = 0x178a4 else S.pc = 0x176a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176a0] = 2

EsoDoom.AotBlocks[0x176a8] = function(S)
        -- 0x000176a8 BNE
        if S.R11 ~= S.R12 then S.pc = 0x176b4 else S.pc = 0x176ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x176a8] = 1

EsoDoom.AotBlocks[0x176ac] = function(S)
        -- 0x000176ac ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000176b0 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000176b4 SW
        S.mem[(S.R15 + (28))] = S.R10
        -- 0x000176b8 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x000176bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000176c0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 7), 0xFFFFFFFF)
        -- 0x000176c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x176e0 else S.pc = 0x176c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176ac] = 7

EsoDoom.AotBlocks[0x176b0] = function(S)
        -- 0x000176b0 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000176b4 SW
        S.mem[(S.R15 + (28))] = S.R10
        -- 0x000176b8 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x000176bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000176c0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 7), 0xFFFFFFFF)
        -- 0x000176c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x176e0 else S.pc = 0x176c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176b0] = 6

EsoDoom.AotBlocks[0x176b4] = function(S)
        -- 0x000176b4 SW
        S.mem[(S.R15 + (28))] = S.R10
        -- 0x000176b8 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x000176bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x000176c0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 7), 0xFFFFFFFF)
        -- 0x000176c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x176e0 else S.pc = 0x176c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176b4] = 5

EsoDoom.AotBlocks[0x176c8] = function(S)
        -- 0x000176c8 BEQ
        if S.R14 == S.R0 then S.pc = 0x176e0 else S.pc = 0x176cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x176c8] = 1

EsoDoom.AotBlocks[0x176cc] = function(S)
        -- 0x000176cc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000176d0 BEQ
        if S.R13 == S.R14 then S.pc = 0x1788c else S.pc = 0x176d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176cc] = 2

EsoDoom.AotBlocks[0x176d4] = function(S)
        -- 0x000176d4 BNE
        if S.R11 ~= S.R14 then S.pc = 0x176e0 else S.pc = 0x176d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x176d4] = 1

EsoDoom.AotBlocks[0x176d8] = function(S)
        -- 0x000176d8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000176dc SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x000176e0 SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x000176e4 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x000176e8 LW
        S.R11 = S.mem[(S.R16 + (12))] or 0
        -- 0x000176ec LW
        S.R14 = S.mem[(S.R16 + (8))] or 0
        -- 0x000176f0 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x000176f4 LUI
        S.R13 = 0x66666000
        -- 0x000176f8 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000176fc ADDI
        S.R13 = BitAnd((S.R13 + (1639)), 0xFFFFFFFF)
        -- 0x00017700 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017704 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00017708 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0001770c MULH
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00017710 MULH
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00017714 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00017718 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0001771c SW
        S.mem[(S.R3 + (-856))] = S.R14
        -- 0x00017720 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00017724 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00017728 SW
        S.mem[(S.R3 + (-860))] = S.R15
        -- 0x0001772c JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x176d8] = 22

EsoDoom.AotBlocks[0x176e0] = function(S)
        -- 0x000176e0 SW
        S.mem[(S.R15 + (32))] = S.R12
        -- 0x000176e4 LW
        S.R15 = S.mem[(S.R3 + (-1396))] or 0
        -- 0x000176e8 LW
        S.R11 = S.mem[(S.R16 + (12))] or 0
        -- 0x000176ec LW
        S.R14 = S.mem[(S.R16 + (8))] or 0
        -- 0x000176f0 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x000176f4 LUI
        S.R13 = 0x66666000
        -- 0x000176f8 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000176fc ADDI
        S.R13 = BitAnd((S.R13 + (1639)), 0xFFFFFFFF)
        -- 0x00017700 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017704 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00017708 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0001770c MULH
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00017710 MULH
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00017714 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00017718 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0001771c SW
        S.mem[(S.R3 + (-856))] = S.R14
        -- 0x00017720 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00017724 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00017728 SW
        S.mem[(S.R3 + (-860))] = S.R15
        -- 0x0001772c JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x176e0] = 20

EsoDoom.AotBlocks[0x17730] = function(S)
        -- 0x00017730 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017734 SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x00017738 JAL
        S.pc = 0x1748c
        return
end
EsoDoom.AotBlockInsnCounts[0x17730] = 3

EsoDoom.AotBlocks[0x1773c] = function(S)
        -- 0x0001773c LW
        S.R14 = S.mem[(S.R16 + (0))] or 0
        -- 0x00017740 BNE
        if S.R14 ~= S.R0 then S.pc = 0x174cc else S.pc = 0x17744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1773c] = 2

EsoDoom.AotBlocks[0x17744] = function(S)
        -- 0x00017744 JAL
        S.pc = 0x173e8
        return
end
EsoDoom.AotBlockInsnCounts[0x17744] = 1

EsoDoom.AotBlocks[0x17748] = function(S)
        -- 0x00017748 LUI
        S.R13 = 0x498000
        -- 0x0001774c LW
        S.R28 = S.mem[(S.R3 + (-1696))] or 0
        -- 0x00017750 LW
        S.R30 = S.mem[(S.R3 + (-1700))] or 0
        -- 0x00017754 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x00017758 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001775c ADDI
        S.R13 = BitAnd((S.R13 + (-2040)), 0xFFFFFFFF)
        -- 0x00017760 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017764 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017768 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001776c ADDI
        S.R10 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017770 JAL
        S.pc = 0x17790
        return
end
EsoDoom.AotBlockInsnCounts[0x17748] = 11

EsoDoom.AotBlocks[0x17774] = function(S)
        -- 0x00017774 BNE
        if S.R30 ~= S.R14 then S.pc = 0x17780 else S.pc = 0x17778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17774] = 1

EsoDoom.AotBlocks[0x17778] = function(S)
        -- 0x00017778 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001777c ADDI
        S.R8 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00017780 SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x00017784 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00017788 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0001778c BEQ
        if S.R14 == S.R10 then S.pc = 0x177c4 else S.pc = 0x17790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17778] = 6

EsoDoom.AotBlocks[0x17780] = function(S)
        -- 0x00017780 SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x00017784 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00017788 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0001778c BEQ
        if S.R14 == S.R10 then S.pc = 0x177c4 else S.pc = 0x17790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17780] = 4

EsoDoom.AotBlocks[0x17790] = function(S)
        -- 0x00017790 LW
        S.R11 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017794 SLL
        S.R15 = BitAnd((S.R17 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00017798 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x0001779c SLTU
        S.R12 = (S.R0 < S.R15) and 1 or 0
        -- 0x000177a0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x17780 else S.pc = 0x177a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17790] = 5

EsoDoom.AotBlocks[0x177a4] = function(S)
        -- 0x000177a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x17780 else S.pc = 0x177a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x177a4] = 1

EsoDoom.AotBlocks[0x177a8] = function(S)
        -- 0x000177a8 BNE
        if S.R28 ~= S.R14 then S.pc = 0x17774 else S.pc = 0x177ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x177a8] = 1

EsoDoom.AotBlocks[0x177ac] = function(S)
        -- 0x000177ac SW
        S.mem[(S.R13 + (0))] = S.R12
        -- 0x000177b0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000177b4 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000177b8 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000177bc ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000177c0 BNE
        if S.R14 ~= S.R10 then S.pc = 0x17790 else S.pc = 0x177c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x177ac] = 6

EsoDoom.AotBlocks[0x177c4] = function(S)
        -- 0x000177c4 BEQ
        if S.R29 == S.R0 then S.pc = 0x177cc else S.pc = 0x177c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x177c4] = 1

EsoDoom.AotBlocks[0x177c8] = function(S)
        -- 0x000177c8 SW
        S.mem[(S.R3 + (-848))] = S.R8
        -- 0x000177cc LW
        S.R10 = S.mem[(S.R16 + (8))] or 0
        -- 0x000177d0 LW
        S.R12 = S.mem[(S.R16 + (12))] or 0
        -- 0x000177d4 LW
        S.R14 = S.mem[(S.R16 + (16))] or 0
        -- 0x000177d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000177dc SW
        S.mem[(S.R3 + (-888))] = S.R10
        -- 0x000177e0 SW
        S.mem[(S.R3 + (-892))] = S.R12
        -- 0x000177e4 SW
        S.mem[(S.R3 + (-896))] = S.R14
        -- 0x000177e8 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x177c8] = 9

EsoDoom.AotBlocks[0x177cc] = function(S)
        -- 0x000177cc LW
        S.R10 = S.mem[(S.R16 + (8))] or 0
        -- 0x000177d0 LW
        S.R12 = S.mem[(S.R16 + (12))] or 0
        -- 0x000177d4 LW
        S.R14 = S.mem[(S.R16 + (16))] or 0
        -- 0x000177d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000177dc SW
        S.mem[(S.R3 + (-888))] = S.R10
        -- 0x000177e0 SW
        S.mem[(S.R3 + (-892))] = S.R12
        -- 0x000177e4 SW
        S.mem[(S.R3 + (-896))] = S.R14
        -- 0x000177e8 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x177cc] = 8

EsoDoom.AotBlocks[0x177ec] = function(S)
        -- 0x000177ec LW
        S.R15 = S.mem[(S.R3 + (-780))] or 0
        -- 0x000177f0 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000177f4 LUI
        S.R13 = 0x498000
        -- 0x000177f8 ADDI
        S.R13 = BitAnd((S.R13 + (980)), 0xFFFFFFFF)
        -- 0x000177fc ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00017800 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017804 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00017808 BNE
        if S.R15 ~= S.R11 then S.pc = 0x17828 else S.pc = 0x1780c end
        return
end
EsoDoom.AotBlockInsnCounts[0x177ec] = 8

EsoDoom.AotBlocks[0x17804] = function(S)
        -- 0x00017804 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00017808 BNE
        if S.R15 ~= S.R11 then S.pc = 0x17828 else S.pc = 0x1780c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17804] = 2

EsoDoom.AotBlocks[0x1780c] = function(S)
        -- 0x0001780c LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x00017810 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017814 BNE
        if S.R14 ~= S.R0 then S.pc = 0x17850 else S.pc = 0x17818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1780c] = 3

EsoDoom.AotBlocks[0x17818] = function(S)
        -- 0x00017818 BEQ
        if S.R12 == S.R0 then S.pc = 0x1783c else S.pc = 0x1781c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17818] = 1

EsoDoom.AotBlocks[0x1781c] = function(S)
        -- 0x0001781c LW
        S.R14 = S.mem[(S.R13 + (4))] or 0
        -- 0x00017820 BNE
        if S.R14 ~= S.R0 then S.pc = 0x178bc else S.pc = 0x17824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1781c] = 2

EsoDoom.AotBlocks[0x17824] = function(S)
        -- 0x00017824 BEQ
        if S.R12 == S.R10 then S.pc = 0x1783c else S.pc = 0x17828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17824] = 1

EsoDoom.AotBlocks[0x17828] = function(S)
        -- 0x00017828 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001782c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00017830 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017834 BNE
        if S.R14 ~= S.R0 then S.pc = 0x17854 else S.pc = 0x17838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17828] = 4

EsoDoom.AotBlocks[0x17838] = function(S)
        -- 0x00017838 BNE
        if S.R12 ~= S.R15 then S.pc = 0x17804 else S.pc = 0x1783c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17838] = 1

EsoDoom.AotBlocks[0x1783c] = function(S)
        -- 0x0001783c SW
        S.mem[(S.R3 + (-780))] = S.R12
        -- 0x00017840 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1783c] = 2

EsoDoom.AotBlocks[0x17844] = function(S)
        -- 0x00017844 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017848 SW
        S.mem[(S.R3 + (-740))] = S.R14
        -- 0x0001784c JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x17844] = 3

EsoDoom.AotBlocks[0x17850] = function(S)
        -- 0x00017850 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017854 SW
        S.mem[(S.R3 + (-780))] = S.R15
        -- 0x00017858 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x17850] = 3

EsoDoom.AotBlocks[0x17854] = function(S)
        -- 0x00017854 SW
        S.mem[(S.R3 + (-780))] = S.R15
        -- 0x00017858 JAL
        S.pc = 0x173ec
        return
end
EsoDoom.AotBlockInsnCounts[0x17854] = 2

EsoDoom.AotBlocks[0x1785c] = function(S)
        -- 0x0001785c ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017860 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017864 JAL
        S.pc = 0x175b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1785c] = 3

EsoDoom.AotBlocks[0x17868] = function(S)
        -- 0x00017868 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001786c SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017870 JAL
        S.pc = 0x17688
        return
end
EsoDoom.AotBlockInsnCounts[0x17868] = 3

EsoDoom.AotBlocks[0x17874] = function(S)
        -- 0x00017874 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017878 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x0001787c JAL
        S.pc = 0x17604
        return
end
EsoDoom.AotBlockInsnCounts[0x17874] = 3

EsoDoom.AotBlocks[0x17880] = function(S)
        -- 0x00017880 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017884 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x00017888 JAL
        S.pc = 0x175d8
        return
end
EsoDoom.AotBlockInsnCounts[0x17880] = 3

EsoDoom.AotBlocks[0x1788c] = function(S)
        -- 0x0001788c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00017890 SW
        S.mem[(S.R3 + (-848))] = S.R13
        -- 0x00017894 JAL
        S.pc = 0x176e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1788c] = 3

EsoDoom.AotBlocks[0x17898] = function(S)
        -- 0x00017898 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001789c SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000178a0 JAL
        S.pc = 0x17630
        return
end
EsoDoom.AotBlockInsnCounts[0x17898] = 3

EsoDoom.AotBlocks[0x178a4] = function(S)
        -- 0x000178a4 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000178a8 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000178ac JAL
        S.pc = 0x176b4
        return
end
EsoDoom.AotBlockInsnCounts[0x178a4] = 3

EsoDoom.AotBlocks[0x178b0] = function(S)
        -- 0x000178b0 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000178b4 SW
        S.mem[(S.R3 + (-848))] = S.R17
        -- 0x000178b8 JAL
        S.pc = 0x1765c
        return
end
EsoDoom.AotBlockInsnCounts[0x178b0] = 3

EsoDoom.AotBlocks[0x178bc] = function(S)
        -- 0x000178bc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000178c0 JAL
        S.pc = 0x17854
        return
end
EsoDoom.AotBlockInsnCounts[0x178bc] = 2

EsoDoom.AotBlocks[0x178c4] = function(S)
        -- 0x000178c4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000178c8 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000178cc SLLI
        S.R8 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000178d0 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x000178d4 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000178d8 SLLI
        S.R8 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000178dc LUI
        S.R19 = 0x498000
        -- 0x000178e0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000178e4 ADDI
        S.R19 = BitAnd((S.R19 + (-172)), 0xFFFFFFFF)
        -- 0x000178e8 ADDI
        S.R20 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x000178ec ADD
        S.R11 = BitAnd((S.R20 + S.R19), 0xFFFFFFFF)
        -- 0x000178f0 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000178f4 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000178f8 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000178fc SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00017900 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00017904 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00017908 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001790c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00017910 ADD
        S.R9 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00017914 JAL
        S.R1 = 0x17918
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x178c4] = 21

EsoDoom.AotBlocks[0x17918] = function(S)
        -- 0x00017918 ADD
        S.R18 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0001791c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017920 ADDI
        S.R12 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00017924 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017928 LW
        S.R23 = S.mem[(S.R18 + (212))] or 0
        -- 0x0001792c LW
        S.R22 = S.mem[(S.R18 + (216))] or 0
        -- 0x00017930 LW
        S.R21 = S.mem[(S.R18 + (220))] or 0
        -- 0x00017934 JAL
        S.R1 = 0x17938
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x17918] = 8

EsoDoom.AotBlocks[0x17938] = function(S)
        -- 0x00017938 ADDI
        S.R11 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x0001793c ADD
        S.R10 = BitAnd((S.R20 + S.R19), 0xFFFFFFFF)
        -- 0x00017940 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00017944 JAL
        S.R1 = 0x17948
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x17938] = 4

EsoDoom.AotBlocks[0x17948] = function(S)
        -- 0x00017948 LUI
        S.R14 = 0x490000
        -- 0x0001794c SW
        S.mem[(S.R18 + (212))] = S.R23
        -- 0x00017950 SW
        S.mem[(S.R18 + (216))] = S.R22
        -- 0x00017954 SW
        S.mem[(S.R18 + (220))] = S.R21
        -- 0x00017958 ADDI
        S.R15 = BitAnd((S.R14 + (-572)), 0xFFFFFFFF)
        -- 0x0001795c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00017960 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00017964 LW
        S.R11 = S.mem[(S.R14 + (-572))] or 0
        -- 0x00017968 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001796c ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00017970 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017974 ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00017978 ADD
        S.R8 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0001797c SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x00017980 SW
        S.mem[(S.R9 + (40))] = S.R16
        -- 0x00017984 SW
        S.mem[(S.R9 + (164))] = S.R10
        -- 0x00017988 SW
        S.mem[(S.R9 + (196))] = S.R15
        -- 0x0001798c SW
        S.mem[(S.R9 + (200))] = S.R15
        -- 0x00017990 SW
        S.mem[(S.R9 + (124))] = S.R15
        -- 0x00017994 SW
        S.mem[(S.R9 + (120))] = S.R15
        -- 0x00017998 SW
        S.mem[(S.R9 + (128))] = S.R15
        -- 0x0001799c SW
        S.mem[(S.R9 + (132))] = S.R15
        -- 0x000179a0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000179a4 SW
        S.mem[(S.R8 + (180))] = S.R11
        -- 0x000179a8 SW
        S.mem[(S.R8 + (184))] = S.R12
        -- 0x000179ac SW
        S.mem[(S.R8 + (188))] = S.R13
        -- 0x000179b0 SW
        S.mem[(S.R8 + (192))] = S.R14
        -- 0x000179b4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000179b8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000179bc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000179c0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000179c4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000179c8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000179cc LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000179d0 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000179d4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000179d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17948] = 37

EsoDoom.AotBlocks[0x179dc] = function(S)
        -- 0x000179dc SLLI
        S.R13 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000179e0 ADD
        S.R14 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000179e4 LUI
        S.R15 = 0x498000
        -- 0x000179e8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000179ec ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x000179f0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000179f4 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000179f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x17bc0 else S.pc = 0x179fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x179dc] = 8

EsoDoom.AotBlocks[0x179fc] = function(S)
        -- 0x000179fc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00017a00 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00017a04 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00017a08 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00017a0c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00017a10 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00017a14 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00017a18 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017a1c LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017a20 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00017a24 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017a28 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017a2c SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x00017a30 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x00017a34 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R11), 0xFFFFFFFF)
        -- 0x00017a38 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R12), 0xFFFFFFFF)
        -- 0x00017a3c SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00017a40 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00017a44 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017a48 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017a4c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00017a50 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017a54 JAL
        S.R1 = 0x17a58
        S.pc = 0x27ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x179fc] = 23

EsoDoom.AotBlocks[0x17a48] = function(S)
        -- 0x00017a48 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017a4c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00017a50 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017a54 JAL
        S.R1 = 0x17a58
        S.pc = 0x27ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x17a48] = 4

EsoDoom.AotBlocks[0x17a58] = function(S)
        -- 0x00017a58 BEQ
        if S.R10 == S.R0 then S.pc = 0x17c28 else S.pc = 0x17a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a58] = 1

EsoDoom.AotBlocks[0x17a5c] = function(S)
        -- 0x00017a5c LW
        S.R12 = S.mem[(S.R3 + (-904))] or 0
        -- 0x00017a60 LUI
        S.R15 = 0x498000
        -- 0x00017a64 ADDI
        S.R14 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00017a68 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017a6c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00017a70 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17d1c else S.pc = 0x17a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a5c] = 6

EsoDoom.AotBlocks[0x17a74] = function(S)
        -- 0x00017a74 LUI
        S.R11 = 0x497000
        -- 0x00017a78 ADDI
        S.R11 = BitAnd((S.R11 + (1892)), 0xFFFFFFFF)
        -- 0x00017a7c LUI
        S.R14 = 0x80000000
        -- 0x00017a80 ADDI
        S.R14 = BitAnd((S.R14 + (31)), 0xFFFFFFFF)
        -- 0x00017a84 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x00017a88 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17a98 else S.pc = 0x17a8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a74] = 6

EsoDoom.AotBlocks[0x17a7c] = function(S)
        -- 0x00017a7c LUI
        S.R14 = 0x80000000
        -- 0x00017a80 ADDI
        S.R14 = BitAnd((S.R14 + (31)), 0xFFFFFFFF)
        -- 0x00017a84 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x00017a88 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17a98 else S.pc = 0x17a8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17a7c] = 4

EsoDoom.AotBlocks[0x17a8c] = function(S)
        -- 0x00017a8c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00017a90 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0xffffffe0), 0xFFFFFFFF)
        -- 0x00017a94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00017a98 ADD
        S.R13 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00017a9c SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00017aa0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017aa4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017aa8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017aac ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00017ab0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00017ab4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017ab8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017abc SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00017ac0 SW
        S.mem[(S.R3 + (-904))] = S.R12
        -- 0x00017ac4 JAL
        S.R1 = 0x17ac8
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x17a8c] = 15

EsoDoom.AotBlocks[0x17a98] = function(S)
        -- 0x00017a98 ADD
        S.R13 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00017a9c SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00017aa0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017aa4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017aa8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017aac ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00017ab0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00017ab4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017ab8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017abc SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00017ac0 SW
        S.mem[(S.R3 + (-904))] = S.R12
        -- 0x00017ac4 JAL
        S.R1 = 0x17ac8
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x17a98] = 12

EsoDoom.AotBlocks[0x17aa4] = function(S)
        -- 0x00017aa4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017aa8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017aac ADD
        S.R15 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00017ab0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00017ab4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017ab8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017abc SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00017ac0 SW
        S.mem[(S.R3 + (-904))] = S.R12
        -- 0x00017ac4 JAL
        S.R1 = 0x17ac8
        S.pc = 0x3cc60
        return
end
EsoDoom.AotBlockInsnCounts[0x17aa4] = 9

EsoDoom.AotBlocks[0x17ac8] = function(S)
        -- 0x00017ac8 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017acc LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017ad0 ADDI
        S.R13 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00017ad4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00017ad8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00017adc SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017ae0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00017ae4 ADDI
        S.R14 = BitAnd((S.R15 + (-225)), 0xFFFFFFFF)
        -- 0x00017ae8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017aec SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017af0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017af4 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17d58 else S.pc = 0x17af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ac8] = 12

EsoDoom.AotBlocks[0x17af8] = function(S)
        -- 0x00017af8 LUI
        S.R11 = 0xb60b6000
        -- 0x00017afc ADDI
        S.R11 = BitAnd((S.R11 + (183)), 0xFFFFFFFF)
        -- 0x00017b00 MULH
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R11 = math.floor(p / 0x100000000) end
        -- 0x00017b04 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00017b08 LUI
        S.R14 = 0x1000
        -- 0x00017b0c ADDI
        S.R14 = BitAnd((S.R14 + (1024)), 0xFFFFFFFF)
        -- 0x00017b10 LUI
        S.R16 = 0x1000
        -- 0x00017b14 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00017b18 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00017b1c SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00017b20 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00017b24 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00017b28 SLLI
        S.R11 = BitAnd((S.R11 * 1024), 0xFFFFFFFF)
        -- 0x00017b2c BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17c48 else S.pc = 0x17b30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17af8] = 14

EsoDoom.AotBlocks[0x17b30] = function(S)
        -- 0x00017b30 ADDI
        S.R14 = BitAnd((S.R15 + (-270)), 0xFFFFFFFF)
        -- 0x00017b34 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017b38 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017b3c BGEU
        if S.R13 >= S.R14 then S.pc = 0x17dbc else S.pc = 0x17b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b30] = 4

EsoDoom.AotBlocks[0x17b40] = function(S)
        -- 0x00017b40 ADDI
        S.R15 = BitAnd((S.R15 + (-315)), 0xFFFFFFFF)
        -- 0x00017b44 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017b48 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00017b4c BLTU
        if S.R13 < S.R15 then S.pc = 0x17c7c else S.pc = 0x17b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17b40] = 4

EsoDoom.AotBlocks[0x17b50] = function(S)
        -- 0x00017b50 LUI
        S.R15 = 0x6e000
        -- 0x00017b54 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x00017b58 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00017b5c LUI
        S.R14 = 0x7b000
        -- 0x00017b60 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017b64 LW
        S.R13 = S.mem[(S.R14 + (-1044))] or 0
        -- 0x00017b68 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00017b6c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00017b70 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00017b74 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017b78 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017b7c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017b80 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00017b84 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00017b88 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00017b8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017b90 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017b94 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017b98 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00017b9c JAL
        S.R1 = 0x17ba0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x17b50] = 20

EsoDoom.AotBlocks[0x17b68] = function(S)
        -- 0x00017b68 SLLI
        S.R14 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00017b6c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00017b70 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00017b74 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017b78 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017b7c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017b80 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00017b84 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00017b88 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00017b8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017b90 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017b94 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017b98 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00017b9c JAL
        S.R1 = 0x17ba0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x17b68] = 14

EsoDoom.AotBlocks[0x17b88] = function(S)
        -- 0x00017b88 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00017b8c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017b90 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017b94 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017b98 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00017b9c JAL
        S.R1 = 0x17ba0
        S.pc = 0x29a38
        return
end
EsoDoom.AotBlockInsnCounts[0x17b88] = 6

EsoDoom.AotBlocks[0x17ba0] = function(S)
        -- 0x00017ba0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00017ba4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00017ba8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00017bac LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00017bb0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017bb4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017bb8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00017bbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ba0] = 8

EsoDoom.AotBlocks[0x17ba4] = function(S)
        -- 0x00017ba4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00017ba8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00017bac LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00017bb0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017bb4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017bb8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00017bbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ba4] = 7

EsoDoom.AotBlocks[0x17bc0] = function(S)
        -- 0x00017bc0 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17c20 else S.pc = 0x17bc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bc0] = 1

EsoDoom.AotBlocks[0x17bc4] = function(S)
        -- 0x00017bc4 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bc8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017bcc LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017bd0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00017bd4 LW
        S.R13 = S.mem[(S.R12 + (12))] or 0
        -- 0x00017bd8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R16), 0xFFFFFFFF)
        -- 0x00017bdc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017be0 BEQ
        if S.R14 == S.R13 then S.pc = 0x17c94 else S.pc = 0x17be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bc4] = 8

EsoDoom.AotBlocks[0x17be4] = function(S)
        -- 0x00017be4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017be8 BEQ
        if S.R10 == S.R13 then S.pc = 0x17c20 else S.pc = 0x17bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x17be4] = 2

EsoDoom.AotBlocks[0x17bec] = function(S)
        -- 0x00017bec LW
        S.R12 = S.mem[(S.R15 + (288))] or 0
        -- 0x00017bf0 LW
        S.R13 = S.mem[(S.R12 + (12))] or 0
        -- 0x00017bf4 BEQ
        if S.R14 == S.R13 then S.pc = 0x17cb8 else S.pc = 0x17bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bec] = 3

EsoDoom.AotBlocks[0x17bf8] = function(S)
        -- 0x00017bf8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00017bfc BEQ
        if S.R10 == S.R13 then S.pc = 0x17c20 else S.pc = 0x17c00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17bf8] = 2

EsoDoom.AotBlocks[0x17c00] = function(S)
        -- 0x00017c00 LW
        S.R12 = S.mem[(S.R15 + (576))] or 0
        -- 0x00017c04 LW
        S.R13 = S.mem[(S.R12 + (12))] or 0
        -- 0x00017c08 BEQ
        if S.R14 == S.R13 then S.pc = 0x17cd8 else S.pc = 0x17c0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c00] = 3

EsoDoom.AotBlocks[0x17c0c] = function(S)
        -- 0x00017c0c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00017c10 BEQ
        if S.R10 == S.R13 then S.pc = 0x17c20 else S.pc = 0x17c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c0c] = 2

EsoDoom.AotBlocks[0x17c14] = function(S)
        -- 0x00017c14 LW
        S.R13 = S.mem[(S.R15 + (864))] or 0
        -- 0x00017c18 LW
        S.R15 = S.mem[(S.R13 + (12))] or 0
        -- 0x00017c1c BEQ
        if S.R15 == S.R14 then S.pc = 0x17cf8 else S.pc = 0x17c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c14] = 3

EsoDoom.AotBlocks[0x17c20] = function(S)
        -- 0x00017c20 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017c24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c20] = 2

EsoDoom.AotBlocks[0x17c28] = function(S)
        -- 0x00017c28 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00017c2c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00017c30 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00017c34 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00017c38 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017c3c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017c40 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00017c44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c28] = 8

EsoDoom.AotBlocks[0x17c48] = function(S)
        -- 0x00017c48 ADDI
        S.R14 = BitAnd((S.R15 + (-180)), 0xFFFFFFFF)
        -- 0x00017c4c SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017c50 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017c54 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17da8 else S.pc = 0x17c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c48] = 4

EsoDoom.AotBlocks[0x17c58] = function(S)
        -- 0x00017c58 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17c7c else S.pc = 0x17c5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c58] = 1

EsoDoom.AotBlocks[0x17c5c] = function(S)
        -- 0x00017c5c ADDI
        S.R14 = BitAnd((S.R15 + (-90)), 0xFFFFFFFF)
        -- 0x00017c60 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00017c64 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00017c68 BGEU
        if S.R13 >= S.R14 then S.pc = 0x17d8c else S.pc = 0x17c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c5c] = 4

EsoDoom.AotBlocks[0x17c6c] = function(S)
        -- 0x00017c6c ADDI
        S.R16 = BitAnd((S.R16 + (-2048)), 0xFFFFFFFF)
        -- 0x00017c70 BLT
        do local a = S.R16; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x17d7c else S.pc = 0x17c74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c6c] = 2

EsoDoom.AotBlocks[0x17c74] = function(S)
        -- 0x00017c74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R11, 0xfffffbff)
        -- 0x00017c78 BEQ
        if S.R15 == S.R0 then S.pc = 0x17d8c else S.pc = 0x17c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c74] = 2

EsoDoom.AotBlocks[0x17c7c] = function(S)
        -- 0x00017c7c LUI
        S.R10 = 0x67000
        -- 0x00017c80 ADDI
        S.R10 = BitAnd((S.R10 + (-1656)), 0xFFFFFFFF)
        -- 0x00017c84 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00017c88 JAL
        S.R1 = 0x17c8c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x17c7c] = 4

EsoDoom.AotBlocks[0x17c8c] = function(S)
        -- 0x00017c8c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017c90 JAL
        S.pc = 0x17b88
        return
end
EsoDoom.AotBlockInsnCounts[0x17c8c] = 2

EsoDoom.AotBlocks[0x17c94] = function(S)
        -- 0x00017c94 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017c98 LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017c9c LW
        S.R12 = S.mem[(S.R12 + (16))] or 0
        -- 0x00017ca0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00017ca4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00017ca8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00017cac BNE
        if S.R13 ~= S.R12 then S.pc = 0x17be4 else S.pc = 0x17cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17c94] = 7

EsoDoom.AotBlocks[0x17cb0] = function(S)
        -- 0x00017cb0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017cb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17cb0] = 2

EsoDoom.AotBlocks[0x17cb8] = function(S)
        -- 0x00017cb8 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017cbc LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017cc0 LW
        S.R12 = S.mem[(S.R12 + (16))] or 0
        -- 0x00017cc4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00017cc8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00017ccc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00017cd0 BNE
        if S.R13 ~= S.R12 then S.pc = 0x17bf8 else S.pc = 0x17cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17cb8] = 7

EsoDoom.AotBlocks[0x17cd4] = function(S)
        -- 0x00017cd4 JAL
        S.pc = 0x17cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x17cd4] = 1

EsoDoom.AotBlocks[0x17cd8] = function(S)
        -- 0x00017cd8 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017cdc LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017ce0 LW
        S.R12 = S.mem[(S.R12 + (16))] or 0
        -- 0x00017ce4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00017ce8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x00017cec SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00017cf0 BNE
        if S.R13 ~= S.R12 then S.pc = 0x17c0c else S.pc = 0x17cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17cd8] = 7

EsoDoom.AotBlocks[0x17cf4] = function(S)
        -- 0x00017cf4 JAL
        S.pc = 0x17cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x17cf4] = 1

EsoDoom.AotBlocks[0x17cf8] = function(S)
        -- 0x00017cf8 LBU
        do local a = S.R11 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017cfc LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017d00 LW
        S.R14 = S.mem[(S.R13 + (16))] or 0
        -- 0x00017d04 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00017d08 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00017d0c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017d10 BEQ
        if S.R14 == S.R15 then S.pc = 0x17cb0 else S.pc = 0x17d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17cf8] = 7

EsoDoom.AotBlocks[0x17d14] = function(S)
        -- 0x00017d14 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017d18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17d14] = 2

EsoDoom.AotBlocks[0x17d1c] = function(S)
        -- 0x00017d1c ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x00017d20 LUI
        S.R11 = 0x497000
        -- 0x00017d24 ADDI
        S.R11 = BitAnd((S.R11 + (1892)), 0xFFFFFFFF)
        -- 0x00017d28 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00017d2c ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00017d30 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017d34 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00017d38 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00017d3c JAL
        S.R1 = 0x17d40
        S.pc = 0x29bcc
        return
end
EsoDoom.AotBlockInsnCounts[0x17d1c] = 9

EsoDoom.AotBlocks[0x17d40] = function(S)
        -- 0x00017d40 LUI
        S.R15 = 0x498000
        -- 0x00017d44 LW
        S.R12 = S.mem[(S.R3 + (-904))] or 0
        -- 0x00017d48 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017d4c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017d50 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00017d54 JAL
        S.pc = 0x17a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x17d40] = 6

EsoDoom.AotBlocks[0x17d58] = function(S)
        -- 0x00017d58 LUI
        S.R15 = 0x78000
        -- 0x00017d5c ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x00017d60 LUI
        S.R14 = 0x3000
        -- 0x00017d64 LUI
        S.R13 = 0x1000
        -- 0x00017d68 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017d6c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00017d70 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017d74 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017d78 JAL
        S.pc = 0x17b68
        return
end
EsoDoom.AotBlockInsnCounts[0x17d58] = 9

EsoDoom.AotBlocks[0x17d70] = function(S)
        -- 0x00017d70 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00017d74 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017d78 JAL
        S.pc = 0x17b68
        return
end
EsoDoom.AotBlockInsnCounts[0x17d70] = 3

EsoDoom.AotBlocks[0x17d7c] = function(S)
        -- 0x00017d7c ADDI
        S.R15 = BitAnd((S.R15 + (-135)), 0xFFFFFFFF)
        -- 0x00017d80 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00017d84 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00017d88 BLTU
        if S.R13 < S.R15 then S.pc = 0x17c7c else S.pc = 0x17d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17d7c] = 4

EsoDoom.AotBlocks[0x17d8c] = function(S)
        -- 0x00017d8c LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00017d90 LUI
        S.R15 = 0x6e000
        -- 0x00017d94 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00017d98 ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x00017d9c ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00017da0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00017da4 JAL
        S.pc = 0x17d70
        return
end
EsoDoom.AotBlockInsnCounts[0x17d8c] = 7

EsoDoom.AotBlocks[0x17da8] = function(S)
        -- 0x00017da8 LUI
        S.R15 = 0x78000
        -- 0x00017dac ADDI
        S.R15 = BitAnd((S.R15 + (-1044)), 0xFFFFFFFF)
        -- 0x00017db0 LUI
        S.R14 = 0x2000
        -- 0x00017db4 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017db8 JAL
        S.pc = 0x17d70
        return
end
EsoDoom.AotBlockInsnCounts[0x17da8] = 5

EsoDoom.AotBlocks[0x17dbc] = function(S)
        -- 0x00017dbc LUI
        S.R14 = 0x6e000
        -- 0x00017dc0 LUI
        S.R15 = 0x7a000
        -- 0x00017dc4 LW
        S.R11 = S.mem[(S.R14 + (-1044))] or 0
        -- 0x00017dc8 LW
        S.R13 = S.mem[(S.R15 + (-1044))] or 0
        -- 0x00017dcc JAL
        S.pc = 0x17b68
        return
end
EsoDoom.AotBlockInsnCounts[0x17dbc] = 5

EsoDoom.AotBlocks[0x17dd0] = function(S)
        -- 0x00017dd0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00017dd4 LW
        S.R15 = S.mem[(S.R3 + (-264))] or 0
        -- 0x00017dd8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00017ddc LUI
        S.R19 = 0x49a000
        -- 0x00017de0 ADDI
        S.R19 = BitAnd((S.R19 + (-204)), 0xFFFFFFFF)
        -- 0x00017de4 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x00017de8 LUI
        S.R14 = 0xccccd000
        -- 0x00017dec SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00017df0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00017df4 ADDI
        S.R14 = BitAnd((S.R14 + (-819)), 0xFFFFFFFF)
        -- 0x00017df8 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00017dfc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00017e00 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00017e04 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00017e08 ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00017e0c MUL
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R20 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017e10 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017e14 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x17e84 else S.pc = 0x17e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17dd0] = 18

EsoDoom.AotBlocks[0x17e18] = function(S)
        -- 0x00017e18 ADDI
        S.R9 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017e1c JAL
        S.pc = 0x17e24
        return
end
EsoDoom.AotBlockInsnCounts[0x17e18] = 2

EsoDoom.AotBlocks[0x17e20] = function(S)
        -- 0x00017e20 BEQ
        if S.R9 == S.R0 then S.pc = 0x17e98 else S.pc = 0x17e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17e20] = 1

EsoDoom.AotBlocks[0x17e24] = function(S)
        -- 0x00017e24 JAL
        S.R1 = 0x17e28
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x17e24] = 1

EsoDoom.AotBlocks[0x17e28] = function(S)
        -- 0x00017e28 REM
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
        -- 0x00017e2c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017e30 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00017e34 SLLI
        S.R8 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017e38 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00017e3c SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x00017e40 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x00017e44 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017e48 JAL
        S.R1 = 0x17e4c
        S.pc = 0x179dc
        return
end
EsoDoom.AotBlockInsnCounts[0x17e28] = 9

EsoDoom.AotBlocks[0x17e4c] = function(S)
        -- 0x00017e4c BEQ
        if S.R10 == S.R0 then S.pc = 0x17e20 else S.pc = 0x17e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17e4c] = 1

EsoDoom.AotBlocks[0x17e50] = function(S)
        -- 0x00017e50 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00017e54 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R18, 8), 0xFFFFFFFF)
        -- 0x00017e58 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017e5c SB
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
        -- 0x00017e60 SB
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
        -- 0x00017e64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017e68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017e6c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017e70 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017e74 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017e78 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017e7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017e80 JAL
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x17e50] = 13

EsoDoom.AotBlocks[0x17e64] = function(S)
        -- 0x00017e64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017e68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017e6c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017e70 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017e74 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017e78 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017e7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017e80 JAL
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x17e64] = 8

EsoDoom.AotBlocks[0x17e84] = function(S)
        -- 0x00017e84 LUI
        S.R10 = 0x67000
        -- 0x00017e88 ADDI
        S.R10 = BitAnd((S.R10 + (-1620)), 0xFFFFFFFF)
        -- 0x00017e8c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00017e90 JAL
        S.R1 = 0x17e94
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x17e84] = 4

EsoDoom.AotBlocks[0x17e94] = function(S)
        -- 0x00017e94 JAL
        S.pc = 0x17e18
        return
end
EsoDoom.AotBlockInsnCounts[0x17e94] = 1

EsoDoom.AotBlocks[0x17e98] = function(S)
        -- 0x00017e98 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00017e9c ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00017ea0 LUI
        S.R10 = 0x49a000
        -- 0x00017ea4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00017ea8 ADDI
        S.R10 = BitAnd((S.R10 + (-244)), 0xFFFFFFFF)
        -- 0x00017eac ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00017eb0 JAL
        S.pc = 0x17e64
        return
end
EsoDoom.AotBlockInsnCounts[0x17e98] = 7

EsoDoom.AotBlocks[0x17eb4] = function(S)
        -- 0x00017eb4 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00017eb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x17ec8 else S.pc = 0x17ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x17eb4] = 2

EsoDoom.AotBlocks[0x17ebc] = function(S)
        -- 0x00017ebc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00017ec0 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00017ec4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ebc] = 3

EsoDoom.AotBlocks[0x17ec8] = function(S)
        -- 0x00017ec8 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00017ecc ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00017ed0 LUI
        S.R15 = 0x498000
        -- 0x00017ed4 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00017ed8 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00017edc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017ee0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00017ee4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017ee8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00017eec LW
        S.R8 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00017ef0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00017ef4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00017ef8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00017efc SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00017f00 SW
        S.mem[(S.R15 + (132))] = S.R0
        -- 0x00017f04 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017f08 BNE
        if S.R8 ~= S.R0 then S.pc = 0x17f80 else S.pc = 0x17f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ec8] = 17

EsoDoom.AotBlocks[0x17ed0] = function(S)
        -- 0x00017ed0 LUI
        S.R15 = 0x498000
        -- 0x00017ed4 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00017ed8 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00017edc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00017ee0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00017ee4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00017ee8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00017eec LW
        S.R8 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00017ef0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00017ef4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00017ef8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00017efc SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00017f00 SW
        S.mem[(S.R15 + (132))] = S.R0
        -- 0x00017f04 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00017f08 BNE
        if S.R8 ~= S.R0 then S.pc = 0x17f80 else S.pc = 0x17f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17ed0] = 15

EsoDoom.AotBlocks[0x17f0c] = function(S)
        -- 0x00017f0c SLLI
        S.R20 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00017f10 ADD
        S.R11 = BitAnd((S.R20 + S.R10), 0xFFFFFFFF)
        -- 0x00017f14 LUI
        S.R19 = 0x49a000
        -- 0x00017f18 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00017f1c ADDI
        S.R19 = BitAnd((S.R19 + (-244)), 0xFFFFFFFF)
        -- 0x00017f20 ADD
        S.R11 = BitAnd((S.R19 + S.R11), 0xFFFFFFFF)
        -- 0x00017f24 JAL
        S.R1 = 0x17f28
        S.pc = 0x179dc
        return
end
EsoDoom.AotBlockInsnCounts[0x17f0c] = 7

EsoDoom.AotBlocks[0x17f28] = function(S)
        -- 0x00017f28 BNE
        if S.R10 ~= S.R0 then S.pc = 0x17f58 else S.pc = 0x17f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17f28] = 1

EsoDoom.AotBlocks[0x17f2c] = function(S)
        -- 0x00017f2c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00017f30 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00017f34 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017f38 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017f3c JAL
        S.R1 = 0x17f40
        S.pc = 0x179dc
        return
end
EsoDoom.AotBlockInsnCounts[0x17f2c] = 5

EsoDoom.AotBlocks[0x17f34] = function(S)
        -- 0x00017f34 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00017f38 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017f3c JAL
        S.R1 = 0x17f40
        S.pc = 0x179dc
        return
end
EsoDoom.AotBlockInsnCounts[0x17f34] = 3

EsoDoom.AotBlocks[0x17f40] = function(S)
        -- 0x00017f40 BNE
        if S.R10 ~= S.R0 then S.pc = 0x18024 else S.pc = 0x17f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17f40] = 1

EsoDoom.AotBlocks[0x17f44] = function(S)
        -- 0x00017f44 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00017f48 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00017f4c ADDI
        S.R18 = BitAnd((S.R18 + (10)), 0xFFFFFFFF)
        -- 0x00017f50 BNE
        if S.R8 ~= S.R15 then S.pc = 0x17f34 else S.pc = 0x17f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17f44] = 4

EsoDoom.AotBlocks[0x17f54] = function(S)
        -- 0x00017f54 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017f58 ADD
        S.R10 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00017f5c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00017f60 ADD
        S.R10 = BitAnd((S.R19 + S.R10), 0xFFFFFFFF)
        -- 0x00017f64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017f68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017f6c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017f70 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017f74 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017f78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017f7c JAL
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x17f54] = 11

EsoDoom.AotBlocks[0x17f58] = function(S)
        -- 0x00017f58 ADD
        S.R10 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00017f5c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00017f60 ADD
        S.R10 = BitAnd((S.R19 + S.R10), 0xFFFFFFFF)
        -- 0x00017f64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017f68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017f6c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017f70 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017f74 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017f78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017f7c JAL
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x17f58] = 10

EsoDoom.AotBlocks[0x17f64] = function(S)
        -- 0x00017f64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00017f68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00017f6c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00017f70 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00017f74 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00017f78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00017f7c JAL
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x17f64] = 7

EsoDoom.AotBlocks[0x17f80] = function(S)
        -- 0x00017f80 LW
        S.R15 = S.mem[(S.R3 + (-264))] or 0
        -- 0x00017f84 LUI
        S.R19 = 0x49a000
        -- 0x00017f88 ADDI
        S.R19 = BitAnd((S.R19 + (-204)), 0xFFFFFFFF)
        -- 0x00017f8c SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x00017f90 LUI
        S.R14 = 0xccccd000
        -- 0x00017f94 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00017f98 ADDI
        S.R14 = BitAnd((S.R14 + (-819)), 0xFFFFFFFF)
        -- 0x00017f9c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00017fa0 ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00017fa4 MUL
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R20 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00017fa8 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18000 else S.pc = 0x17fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x17f80] = 11

EsoDoom.AotBlocks[0x17fac] = function(S)
        -- 0x00017fac ADDI
        S.R18 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00017fb0 JAL
        S.pc = 0x17fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x17fac] = 2

EsoDoom.AotBlocks[0x17fb4] = function(S)
        -- 0x00017fb4 BEQ
        if S.R18 == S.R0 then S.pc = 0x18014 else S.pc = 0x17fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17fb4] = 1

EsoDoom.AotBlocks[0x17fb8] = function(S)
        -- 0x00017fb8 JAL
        S.R1 = 0x17fbc
        S.pc = 0x1f608
        return
end
EsoDoom.AotBlockInsnCounts[0x17fb8] = 1

EsoDoom.AotBlocks[0x17fbc] = function(S)
        -- 0x00017fbc REM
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
        -- 0x00017fc0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00017fc4 ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00017fc8 SLLI
        S.R8 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00017fcc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00017fd0 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x00017fd4 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x00017fd8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017fdc JAL
        S.R1 = 0x17fe0
        S.pc = 0x179dc
        return
end
EsoDoom.AotBlockInsnCounts[0x17fbc] = 9

EsoDoom.AotBlocks[0x17fe0] = function(S)
        -- 0x00017fe0 BEQ
        if S.R10 == S.R0 then S.pc = 0x17fb4 else S.pc = 0x17fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17fe0] = 1

EsoDoom.AotBlocks[0x17fe4] = function(S)
        -- 0x00017fe4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00017fe8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x00017fec LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00017ff0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00017ff4 SB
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
        -- 0x00017ff8 SB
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
        -- 0x00017ffc JAL
        S.pc = 0x17f64
        return
end
EsoDoom.AotBlockInsnCounts[0x17fe4] = 7

EsoDoom.AotBlocks[0x18000] = function(S)
        -- 0x00018000 LUI
        S.R10 = 0x67000
        -- 0x00018004 ADDI
        S.R10 = BitAnd((S.R10 + (-1620)), 0xFFFFFFFF)
        -- 0x00018008 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001800c JAL
        S.R1 = 0x18010
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x18000] = 4

EsoDoom.AotBlocks[0x18010] = function(S)
        -- 0x00018010 JAL
        S.pc = 0x17fac
        return
end
EsoDoom.AotBlockInsnCounts[0x18010] = 1

EsoDoom.AotBlocks[0x18014] = function(S)
        -- 0x00018014 LUI
        S.R19 = 0x49a000
        -- 0x00018018 ADDI
        S.R19 = BitAnd((S.R19 + (-244)), 0xFFFFFFFF)
        -- 0x0001801c SLLI
        S.R20 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00018020 JAL
        S.pc = 0x17f54
        return
end
EsoDoom.AotBlockInsnCounts[0x18014] = 4

EsoDoom.AotBlocks[0x18024] = function(S)
        -- 0x00018024 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00018028 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001802c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00018030 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00018034 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00018038 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001803c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 8), 0xFFFFFFFF)
        -- 0x00018040 SB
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
        -- 0x00018044 SB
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
        -- 0x00018048 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001804c JAL
        S.R1 = 0x18050
        S.pc = 0x2ab9c
        return
end
EsoDoom.AotBlockInsnCounts[0x18024] = 11

EsoDoom.AotBlocks[0x18050] = function(S)
        -- 0x00018050 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018054 SB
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
        -- 0x00018058 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x0001805c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018060 SB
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
        -- 0x00018064 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00018068 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001806c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018070 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00018074 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018078 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18050] = 11

EsoDoom.AotBlocks[0x18054] = function(S)
        -- 0x00018054 SB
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
        -- 0x00018058 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 8), 0xFFFFFFFF)
        -- 0x0001805c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018060 SB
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
        -- 0x00018064 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00018068 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001806c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018070 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00018074 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018078 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18054] = 10

EsoDoom.AotBlocks[0x1807c] = function(S)
        -- 0x0001807c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018080 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00018084 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1807c] = 3

EsoDoom.AotBlocks[0x18088] = function(S)
        -- 0x00018088 SW
        S.mem[(S.R3 + (-908))] = S.R0
        -- 0x0001808c ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00018090 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00018094 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18088] = 4

EsoDoom.AotBlocks[0x18098] = function(S)
        -- 0x00018098 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001809c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000180a0 BEQ
        if S.R14 == S.R15 then S.pc = 0x180b8 else S.pc = 0x180a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18098] = 3

EsoDoom.AotBlocks[0x180a4] = function(S)
        -- 0x000180a4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000180a8 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000180ac SW
        S.mem[(S.R3 + (-908))] = S.R10
        -- 0x000180b0 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000180b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x180a4] = 5

EsoDoom.AotBlocks[0x180b8] = function(S)
        -- 0x000180b8 LUI
        S.R10 = 0x67000
        -- 0x000180bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000180c0 ADDI
        S.R10 = BitAnd((S.R10 + (-1580)), 0xFFFFFFFF)
        -- 0x000180c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000180c8 JAL
        S.R1 = 0x180cc
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x180b8] = 5

EsoDoom.AotBlocks[0x180cc] = function(S)
        -- 0x000180cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000180d0 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x000180d4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000180d8 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000180dc SW
        S.mem[(S.R3 + (-908))] = S.R10
        -- 0x000180e0 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000180e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000180e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x180cc] = 8

EsoDoom.AotBlocks[0x180ec] = function(S)
        -- 0x000180ec ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000180f0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000180f4 LUI
        S.R18 = 0x498000
        -- 0x000180f8 ADDI
        S.R18 = BitAnd((S.R18 + (980)), 0xFFFFFFFF)
        -- 0x000180fc LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018100 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018104 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018108 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001810c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00018110 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00018114 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00018118 BNE
        if S.R15 ~= S.R0 then S.pc = 0x185ec else S.pc = 0x1811c end
        return
end
EsoDoom.AotBlockInsnCounts[0x180ec] = 12

EsoDoom.AotBlocks[0x1811c] = function(S)
        -- 0x0001811c LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00018120 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18578 else S.pc = 0x18124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1811c] = 2

EsoDoom.AotBlocks[0x18124] = function(S)
        -- 0x00018124 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00018128 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18504 else S.pc = 0x1812c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18124] = 2

EsoDoom.AotBlocks[0x1812c] = function(S)
        -- 0x0001812c LW
        S.R15 = S.mem[(S.R18 + (12))] or 0
        -- 0x00018130 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18490 else S.pc = 0x18134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1812c] = 2

EsoDoom.AotBlocks[0x18134] = function(S)
        -- 0x00018134 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00018138 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18488 else S.pc = 0x1813c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18134] = 2

EsoDoom.AotBlocks[0x1813c] = function(S)
        -- 0x0001813c LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018140 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018144 LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018148 BEQ
        if S.R13 == S.R15 then S.pc = 0x183e0 else S.pc = 0x1814c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1813c] = 4

EsoDoom.AotBlocks[0x1814c] = function(S)
        -- 0x0001814c LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018150 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018154 BEQ
        if S.R13 == S.R15 then S.pc = 0x182a4 else S.pc = 0x18158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1814c] = 3

EsoDoom.AotBlocks[0x18158] = function(S)
        -- 0x00018158 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001815c BEQ
        if S.R14 == S.R13 then S.pc = 0x183b8 else S.pc = 0x18160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18158] = 2

EsoDoom.AotBlocks[0x18160] = function(S)
        -- 0x00018160 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00018164 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00018168 BEQ
        if S.R14 == S.R15 then S.pc = 0x18674 else S.pc = 0x1816c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18160] = 3

EsoDoom.AotBlocks[0x1816c] = function(S)
        -- 0x0001816c LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018170 LUI
        S.R9 = 0x498000
        -- 0x00018174 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018178 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001817c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00018180 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00018184 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00018188 LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0001818c LW
        S.R12 = S.mem[(S.R15 + (284))] or 0
        -- 0x00018190 LUI
        S.R19 = 0x498000
        -- 0x00018194 LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x00018198 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x0001819c SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000181a0 ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000181a4 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000181a8 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000181ac SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x000181b0 LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x000181b4 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x000181b8 LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x000181bc BNE
        if S.R17 ~= S.R0 then S.pc = 0x18374 else S.pc = 0x181c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1816c] = 21

EsoDoom.AotBlocks[0x18180] = function(S)
        -- 0x00018180 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00018184 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00018188 LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0001818c LW
        S.R12 = S.mem[(S.R15 + (284))] or 0
        -- 0x00018190 LUI
        S.R19 = 0x498000
        -- 0x00018194 LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x00018198 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x0001819c SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x000181a0 ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000181a4 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000181a8 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000181ac SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x000181b0 LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x000181b4 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x000181b8 LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x000181bc BNE
        if S.R17 ~= S.R0 then S.pc = 0x18374 else S.pc = 0x181c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18180] = 16

EsoDoom.AotBlocks[0x181c0] = function(S)
        -- 0x000181c0 ADDI
        S.R17 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000181c4 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000181c8 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x000181cc SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000181d0 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000181d4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000181d8 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000181dc BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18350 else S.pc = 0x181e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x181c0] = 8

EsoDoom.AotBlocks[0x181e0] = function(S)
        -- 0x000181e0 LUI
        S.R12 = 0x484000
        -- 0x000181e4 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000181e8 ADDI
        S.R14 = BitAnd((S.R12 + (1404)), 0xFFFFFFFF)
        -- 0x000181ec ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000181f0 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x000181f4 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x000181f8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000181fc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018200 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00018204 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00018208 SW
        S.mem[(S.R15 + (36))] = S.R13
        -- 0x0001820c ADDI
        S.R9 = BitAnd((S.R9 + (104)), 0xFFFFFFFF)
        -- 0x00018210 ADDI
        S.R8 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x00018214 ADDI
        S.R22 = BitAnd((S.R15 + (220)), 0xFFFFFFFF)
        -- 0x00018218 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x0001821c LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x00018220 LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018224 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018228 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0001822c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00018230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018234 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018238 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x0001823c SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x00018240 SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018244 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018248 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0001824c ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x00018250 JAL
        S.R1 = 0x18254
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x181e0] = 29

EsoDoom.AotBlocks[0x181f0] = function(S)
        -- 0x000181f0 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x000181f4 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x000181f8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000181fc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018200 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00018204 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00018208 SW
        S.mem[(S.R15 + (36))] = S.R13
        -- 0x0001820c ADDI
        S.R9 = BitAnd((S.R9 + (104)), 0xFFFFFFFF)
        -- 0x00018210 ADDI
        S.R8 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x00018214 ADDI
        S.R22 = BitAnd((S.R15 + (220)), 0xFFFFFFFF)
        -- 0x00018218 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x0001821c LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x00018220 LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018224 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018228 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0001822c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00018230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018234 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018238 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x0001823c SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x00018240 SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018244 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018248 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0001824c ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x00018250 JAL
        S.R1 = 0x18254
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x181f0] = 25

EsoDoom.AotBlocks[0x18204] = function(S)
        -- 0x00018204 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00018208 SW
        S.mem[(S.R15 + (36))] = S.R13
        -- 0x0001820c ADDI
        S.R9 = BitAnd((S.R9 + (104)), 0xFFFFFFFF)
        -- 0x00018210 ADDI
        S.R8 = BitAnd((S.R15 + (60)), 0xFFFFFFFF)
        -- 0x00018214 ADDI
        S.R22 = BitAnd((S.R15 + (220)), 0xFFFFFFFF)
        -- 0x00018218 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x0001821c LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x00018220 LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018224 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018228 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0001822c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00018230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018234 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018238 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x0001823c SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x00018240 SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018244 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018248 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0001824c ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x00018250 JAL
        S.R1 = 0x18254
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x18204] = 20

EsoDoom.AotBlocks[0x18218] = function(S)
        -- 0x00018218 LW
        S.R16 = S.mem[(S.R9 + (108))] or 0
        -- 0x0001821c LW
        S.R13 = S.mem[(S.R9 + (112))] or 0
        -- 0x00018220 LW
        S.R14 = S.mem[(S.R9 + (116))] or 0
        -- 0x00018224 LW
        S.R17 = S.mem[(S.R18 + (0))] or 0
        -- 0x00018228 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0001822c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00018230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018234 SW
        S.mem[(S.R8 + (-20))] = S.R17
        -- 0x00018238 SW
        S.mem[(S.R8 + (-16))] = S.R16
        -- 0x0001823c SW
        S.mem[(S.R8 + (-12))] = S.R13
        -- 0x00018240 SW
        S.mem[(S.R8 + (-8))] = S.R14
        -- 0x00018244 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x00018248 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0001824c ADDI
        S.R8 = BitAnd((S.R8 + (40)), 0xFFFFFFFF)
        -- 0x00018250 JAL
        S.R1 = 0x18254
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x18218] = 15

EsoDoom.AotBlocks[0x18254] = function(S)
        -- 0x00018254 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00018258 ADDI
        S.R9 = BitAnd((S.R9 + (288)), 0xFFFFFFFF)
        -- 0x0001825c BNE
        if S.R22 ~= S.R8 then S.pc = 0x18218 else S.pc = 0x18260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18254] = 3

EsoDoom.AotBlocks[0x18260] = function(S)
        -- 0x00018260 ADDI
        S.R10 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x00018264 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018268 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x0001826c SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x00018270 SW
        S.mem[(S.R3 + (-764))] = S.R0
        -- 0x00018274 JAL
        S.R1 = 0x18278
        S.pc = 0x41a80
        return
end
EsoDoom.AotBlockInsnCounts[0x18260] = 6

EsoDoom.AotBlocks[0x18278] = function(S)
        -- 0x00018278 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001827c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00018280 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00018284 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018288 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001828c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00018290 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00018294 ADDI
        S.R10 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x00018298 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001829c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000182a0 JAL
        S.pc = 0x49bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x18278] = 11

EsoDoom.AotBlocks[0x182a4] = function(S)
        -- 0x000182a4 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000182a8 BEQ
        if S.R14 == S.R15 then S.pc = 0x183b8 else S.pc = 0x182ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x182a4] = 2

EsoDoom.AotBlocks[0x182ac] = function(S)
        -- 0x000182ac ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000182b0 BEQ
        if S.R14 == S.R15 then S.pc = 0x183b8 else S.pc = 0x182b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x182ac] = 2

EsoDoom.AotBlocks[0x182b4] = function(S)
        -- 0x000182b4 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000182b8 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x000182bc BEQ
        if S.R14 == S.R13 then S.pc = 0x18674 else S.pc = 0x182c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x182b4] = 3

EsoDoom.AotBlocks[0x182c0] = function(S)
        -- 0x000182c0 LUI
        S.R9 = 0x498000
        -- 0x000182c4 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x000182c8 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000182cc LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000182d0 LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000182d4 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000182d8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000182dc SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000182e0 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000182e4 LW
        S.R10 = S.mem[(S.R15 + (284))] or 0
        -- 0x000182e8 LUI
        S.R19 = 0x498000
        -- 0x000182ec LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x000182f0 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x000182f4 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x000182f8 ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000182fc SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00018300 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00018304 LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x00018308 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x0001830c LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00018310 BNE
        if S.R17 ~= S.R0 then S.pc = 0x18374 else S.pc = 0x18314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x182c0] = 21

EsoDoom.AotBlocks[0x182cc] = function(S)
        -- 0x000182cc LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000182d0 LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000182d4 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000182d8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000182dc SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000182e0 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000182e4 LW
        S.R10 = S.mem[(S.R15 + (284))] or 0
        -- 0x000182e8 LUI
        S.R19 = 0x498000
        -- 0x000182ec LW
        S.R17 = S.mem[(S.R3 + (-908))] or 0
        -- 0x000182f0 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x000182f4 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x000182f8 ADDI
        S.R12 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000182fc SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00018300 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00018304 LW
        S.R16 = S.mem[(S.R3 + (-788))] or 0
        -- 0x00018308 LW
        S.R10 = S.mem[(S.R3 + (-792))] or 0
        -- 0x0001830c LW
        S.R12 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00018310 BNE
        if S.R17 ~= S.R0 then S.pc = 0x18374 else S.pc = 0x18314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x182cc] = 18

EsoDoom.AotBlocks[0x18314] = function(S)
        -- 0x00018314 ADDI
        S.R17 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018318 BNE
        if S.R14 ~= S.R17 then S.pc = 0x181c0 else S.pc = 0x1831c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18314] = 2

EsoDoom.AotBlocks[0x1831c] = function(S)
        -- 0x0001831c ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018320 BEQ
        if S.R11 == S.R17 then S.pc = 0x186e4 else S.pc = 0x18324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1831c] = 2

EsoDoom.AotBlocks[0x18324] = function(S)
        -- 0x00018324 BLT
        do local a = S.R17; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1869c else S.pc = 0x18328 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18324] = 1

EsoDoom.AotBlocks[0x18328] = function(S)
        -- 0x00018328 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001832c BEQ
        if S.R11 == S.R6 then S.pc = 0x186cc else S.pc = 0x18330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18328] = 2

EsoDoom.AotBlocks[0x18330] = function(S)
        -- 0x00018330 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018334 BNE
        if S.R11 ~= S.R17 then S.pc = 0x186ec else S.pc = 0x18338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18330] = 2

EsoDoom.AotBlocks[0x18338] = function(S)
        -- 0x00018338 ADDI
        S.R17 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001833c SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x00018340 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018344 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018348 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x0001834c SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x00018350 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018354 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018358 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0001835c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018360 LUI
        S.R12 = 0x484000
        -- 0x00018364 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018368 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x0001836c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018370 JAL
        S.pc = 0x181f0
        return
end
EsoDoom.AotBlockInsnCounts[0x18338] = 15

EsoDoom.AotBlocks[0x1833c] = function(S)
        -- 0x0001833c SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x00018340 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018344 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x00018348 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x0001834c SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x00018350 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018354 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018358 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0001835c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018360 LUI
        S.R12 = 0x484000
        -- 0x00018364 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018368 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x0001836c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018370 JAL
        S.pc = 0x181f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1833c] = 14

EsoDoom.AotBlocks[0x1834c] = function(S)
        -- 0x0001834c SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x00018350 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018354 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018358 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0001835c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018360 LUI
        S.R12 = 0x484000
        -- 0x00018364 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018368 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x0001836c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018370 JAL
        S.pc = 0x181f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1834c] = 10

EsoDoom.AotBlocks[0x18350] = function(S)
        -- 0x00018350 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018354 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00018358 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0001835c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018360 LUI
        S.R12 = 0x484000
        -- 0x00018364 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018368 ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x0001836c ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00018370 JAL
        S.pc = 0x181f0
        return
end
EsoDoom.AotBlockInsnCounts[0x18350] = 9

EsoDoom.AotBlocks[0x18374] = function(S)
        -- 0x00018374 ADDI
        S.R17 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00018378 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x0001837c SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x00018380 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x00018384 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018388 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x0001838c ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018390 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x181e0 else S.pc = 0x18394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18374] = 8

EsoDoom.AotBlocks[0x18394] = function(S)
        -- 0x00018394 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00018398 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0001839c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000183a0 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000183a4 LUI
        S.R12 = 0x484000
        -- 0x000183a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000183ac ADDI
        S.R12 = BitAnd((S.R12 + (1532)), 0xFFFFFFFF)
        -- 0x000183b0 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000183b4 JAL
        S.pc = 0x181f0
        return
end
EsoDoom.AotBlockInsnCounts[0x18394] = 9

EsoDoom.AotBlocks[0x183b8] = function(S)
        -- 0x000183b8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000183bc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000183c0 SW
        S.mem[(S.R3 + (-708))] = S.R15
        -- 0x000183c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000183c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000183cc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000183d0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000183d4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x000183d8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000183dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x183b8] = 10

EsoDoom.AotBlocks[0x183e0] = function(S)
        -- 0x000183e0 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x000183e4 LUI
        S.R9 = 0x498000
        -- 0x000183e8 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000183ec ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000183f0 LW
        S.R12 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000183f4 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x000183f8 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000183fc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00018400 LW
        S.R10 = S.mem[(S.R15 + (284))] or 0
        -- 0x00018404 LUI
        S.R19 = 0x498000
        -- 0x00018408 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0001840c SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00018410 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00018414 LW
        S.R11 = S.mem[(S.R3 + (-908))] or 0
        -- 0x00018418 ADDI
        S.R15 = BitAnd((S.R19 + (-388)), 0xFFFFFFFF)
        -- 0x0001841c SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00018420 ADDI
        S.R12 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00018424 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00018428 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0001842c LW
        S.R17 = S.mem[(S.R3 + (-788))] or 0
        -- 0x00018430 LW
        S.R16 = S.mem[(S.R3 + (-792))] or 0
        -- 0x00018434 LW
        S.R10 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00018438 BEQ
        if S.R11 == S.R0 then S.pc = 0x18660 else S.pc = 0x1843c end
        return
end
EsoDoom.AotBlockInsnCounts[0x183e0] = 23

EsoDoom.AotBlocks[0x1843c] = function(S)
        -- 0x0001843c ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00018440 BEQ
        if S.R14 == S.R11 then S.pc = 0x186c0 else S.pc = 0x18444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1843c] = 2

EsoDoom.AotBlocks[0x18444] = function(S)
        -- 0x00018444 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00018448 BNE
        if S.R14 ~= S.R11 then S.pc = 0x18450 else S.pc = 0x1844c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18444] = 2

EsoDoom.AotBlocks[0x1844c] = function(S)
        -- 0x0001844c SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00018450 LUI
        S.R14 = 0x484000
        -- 0x00018454 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00018458 ADDI
        S.R14 = BitAnd((S.R14 + (1404)), 0xFFFFFFFF)
        -- 0x0001845c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018460 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018464 SW
        S.mem[(S.R15 + (16))] = S.R17
        -- 0x00018468 SW
        S.mem[(S.R15 + (20))] = S.R16
        -- 0x0001846c SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00018470 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018474 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018478 SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x0001847c SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018480 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00018484 JAL
        S.pc = 0x18204
        return
end
EsoDoom.AotBlockInsnCounts[0x1844c] = 15

EsoDoom.AotBlocks[0x18450] = function(S)
        -- 0x00018450 LUI
        S.R14 = 0x484000
        -- 0x00018454 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00018458 ADDI
        S.R14 = BitAnd((S.R14 + (1404)), 0xFFFFFFFF)
        -- 0x0001845c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018460 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00018464 SW
        S.mem[(S.R15 + (16))] = S.R17
        -- 0x00018468 SW
        S.mem[(S.R15 + (20))] = S.R16
        -- 0x0001846c SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00018470 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018474 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00018478 SW
        S.mem[(S.R15 + (24))] = S.R10
        -- 0x0001847c SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018480 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00018484 JAL
        S.pc = 0x18204
        return
end
EsoDoom.AotBlockInsnCounts[0x18450] = 14

EsoDoom.AotBlocks[0x18488] = function(S)
        -- 0x00018488 JAL
        S.R1 = 0x1848c
        S.pc = 0x109b4
        return
end
EsoDoom.AotBlockInsnCounts[0x18488] = 1

EsoDoom.AotBlocks[0x1848c] = function(S)
        -- 0x0001848c JAL
        S.pc = 0x1813c
        return
end
EsoDoom.AotBlockInsnCounts[0x1848c] = 1

EsoDoom.AotBlocks[0x18490] = function(S)
        -- 0x00018490 LUI
        S.R9 = 0x498000
        -- 0x00018494 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018498 LUI
        S.R14 = 0x498000
        -- 0x0001849c ADDI
        S.R14 = BitAnd((S.R14 + (744)), 0xFFFFFFFF)
        -- 0x000184a0 LW
        S.R13 = S.mem[(S.R9 + (864))] or 0
        -- 0x000184a4 LUI
        S.R15 = 0x498000
        -- 0x000184a8 SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x000184ac ADDI
        S.R15 = BitAnd((S.R15 + (768)), 0xFFFFFFFF)
        -- 0x000184b0 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x000184b4 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x000184b8 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x000184bc SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x000184c0 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x000184c4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000184c8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000184cc SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000184d0 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x000184d4 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x000184d8 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x000184dc LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x000184e0 LUI
        S.R14 = 0xfffc0000
        -- 0x000184e4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000184e8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000184ec SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x000184f0 SW
        S.mem[(S.R9 + (1104))] = S.R0
        -- 0x000184f4 SW
        S.mem[(S.R9 + (1108))] = S.R0
        -- 0x000184f8 SW
        S.mem[(S.R9 + (1092))] = S.R0
        -- 0x000184fc SW
        S.mem[(S.R9 + (1096))] = S.R0
        -- 0x00018500 JAL
        S.pc = 0x18134
        return
end
EsoDoom.AotBlockInsnCounts[0x18490] = 29

EsoDoom.AotBlocks[0x18504] = function(S)
        -- 0x00018504 LUI
        S.R9 = 0x498000
        -- 0x00018508 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x0001850c LUI
        S.R14 = 0x498000
        -- 0x00018510 ADDI
        S.R14 = BitAnd((S.R14 + (456)), 0xFFFFFFFF)
        -- 0x00018514 LW
        S.R13 = S.mem[(S.R9 + (576))] or 0
        -- 0x00018518 LUI
        S.R15 = 0x498000
        -- 0x0001851c SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x00018520 ADDI
        S.R15 = BitAnd((S.R15 + (480)), 0xFFFFFFFF)
        -- 0x00018524 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x00018528 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x0001852c SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00018530 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00018534 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00018538 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0001853c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00018540 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00018544 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00018548 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x0001854c SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00018550 LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x00018554 LUI
        S.R14 = 0xfffc0000
        -- 0x00018558 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0001855c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00018560 SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x00018564 SW
        S.mem[(S.R9 + (816))] = S.R0
        -- 0x00018568 SW
        S.mem[(S.R9 + (820))] = S.R0
        -- 0x0001856c SW
        S.mem[(S.R9 + (804))] = S.R0
        -- 0x00018570 SW
        S.mem[(S.R9 + (808))] = S.R0
        -- 0x00018574 JAL
        S.pc = 0x1812c
        return
end
EsoDoom.AotBlockInsnCounts[0x18504] = 29

EsoDoom.AotBlocks[0x18578] = function(S)
        -- 0x00018578 LUI
        S.R9 = 0x498000
        -- 0x0001857c ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x00018580 LUI
        S.R14 = 0x498000
        -- 0x00018584 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x00018588 LW
        S.R13 = S.mem[(S.R9 + (288))] or 0
        -- 0x0001858c LUI
        S.R15 = 0x498000
        -- 0x00018590 SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x00018594 ADDI
        S.R15 = BitAnd((S.R15 + (192)), 0xFFFFFFFF)
        -- 0x00018598 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x0001859c SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x000185a0 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x000185a4 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x000185a8 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x000185ac SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000185b0 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000185b4 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000185b8 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x000185bc SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x000185c0 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x000185c4 LW
        S.R15 = S.mem[(S.R13 + (104))] or 0
        -- 0x000185c8 LUI
        S.R14 = 0xfffc0000
        -- 0x000185cc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000185d0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000185d4 SW
        S.mem[(S.R13 + (104))] = S.R15
        -- 0x000185d8 SW
        S.mem[(S.R9 + (528))] = S.R0
        -- 0x000185dc SW
        S.mem[(S.R9 + (532))] = S.R0
        -- 0x000185e0 SW
        S.mem[(S.R9 + (516))] = S.R0
        -- 0x000185e4 SW
        S.mem[(S.R9 + (520))] = S.R0
        -- 0x000185e8 JAL
        S.pc = 0x18124
        return
end
EsoDoom.AotBlockInsnCounts[0x18578] = 29

EsoDoom.AotBlocks[0x185e4] = function(S)
        -- 0x000185e4 SW
        S.mem[(S.R9 + (520))] = S.R0
        -- 0x000185e8 JAL
        S.pc = 0x18124
        return
end
EsoDoom.AotBlockInsnCounts[0x185e4] = 2

EsoDoom.AotBlocks[0x185ec] = function(S)
        -- 0x000185ec LUI
        S.R9 = 0x498000
        -- 0x000185f0 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x000185f4 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x000185f8 LUI
        S.R14 = 0x498000
        -- 0x000185fc ADDI
        S.R14 = BitAnd((S.R14 + (-96)), 0xFFFFFFFF)
        -- 0x00018600 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00018604 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00018608 SW
        S.mem[(S.R14 + (16))] = S.R0
        -- 0x0001860c SW
        S.mem[(S.R14 + (20))] = S.R0
        -- 0x00018610 LW
        S.R13 = S.mem[(S.R12 + (104))] or 0
        -- 0x00018614 LUI
        S.R15 = 0xfffc0000
        -- 0x00018618 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001861c AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00018620 LUI
        S.R15 = 0x498000
        -- 0x00018624 ADDI
        S.R15 = BitAnd((S.R15 + (-120)), 0xFFFFFFFF)
        -- 0x00018628 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0001862c SW
        S.mem[(S.R12 + (104))] = S.R13
        -- 0x00018630 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00018634 SW
        S.mem[(S.R9 + (240))] = S.R0
        -- 0x00018638 SW
        S.mem[(S.R9 + (244))] = S.R0
        -- 0x0001863c SW
        S.mem[(S.R9 + (228))] = S.R0
        -- 0x00018640 SW
        S.mem[(S.R9 + (232))] = S.R0
        -- 0x00018644 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00018648 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0001864c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00018650 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00018654 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00018658 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x0001865c JAL
        S.pc = 0x1811c
        return
end
EsoDoom.AotBlockInsnCounts[0x185ec] = 29

EsoDoom.AotBlocks[0x18660] = function(S)
        -- 0x00018660 ADDI
        S.R11 = BitAnd((S.R14 + (-31)), 0xFFFFFFFF)
        -- 0x00018664 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018668 BLTU
        if S.R6 < S.R11 then S.pc = 0x1844c else S.pc = 0x1866c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18660] = 3

EsoDoom.AotBlocks[0x1866c] = function(S)
        -- 0x0001866c ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00018670 JAL
        S.pc = 0x1844c
        return
end
EsoDoom.AotBlockInsnCounts[0x1866c] = 2

EsoDoom.AotBlocks[0x18674] = function(S)
        -- 0x00018674 LUI
        S.R9 = 0x498000
        -- 0x00018678 ADDI
        S.R9 = BitAnd((S.R9 + (-172)), 0xFFFFFFFF)
        -- 0x0001867c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018680 SW
        S.mem[(S.R9 + (284))] = S.R15
        -- 0x00018684 SW
        S.mem[(S.R9 + (572))] = S.R15
        -- 0x00018688 SW
        S.mem[(S.R9 + (860))] = S.R15
        -- 0x0001868c SW
        S.mem[(S.R9 + (1148))] = S.R15
        -- 0x00018690 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00018694 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018698 JAL
        S.pc = 0x182cc
        return
end
EsoDoom.AotBlockInsnCounts[0x18674] = 10

EsoDoom.AotBlocks[0x1869c] = function(S)
        -- 0x0001869c ADDI
        S.R17 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000186a0 BNE
        if S.R11 ~= S.R17 then S.pc = 0x18700 else S.pc = 0x186a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1869c] = 2

EsoDoom.AotBlocks[0x186a4] = function(S)
        -- 0x000186a4 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000186a8 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000186ac SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000186b0 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000186b4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000186b8 SW
        S.mem[(S.R15 + (12))] = S.R11
        -- 0x000186bc JAL
        S.pc = 0x181e0
        return
end
EsoDoom.AotBlockInsnCounts[0x186a4] = 7

EsoDoom.AotBlocks[0x186c0] = function(S)
        -- 0x000186c0 ADDI
        S.R14 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x000186c4 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x000186c8 JAL
        S.pc = 0x18450
        return
end
EsoDoom.AotBlockInsnCounts[0x186c0] = 3

EsoDoom.AotBlocks[0x186cc] = function(S)
        -- 0x000186cc SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x000186d0 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000186d4 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000186d8 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000186dc SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000186e0 JAL
        S.pc = 0x18350
        return
end
EsoDoom.AotBlockInsnCounts[0x186cc] = 6

EsoDoom.AotBlocks[0x186e4] = function(S)
        -- 0x000186e4 ADDI
        S.R17 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000186e8 JAL
        S.pc = 0x1833c
        return
end
EsoDoom.AotBlockInsnCounts[0x186e4] = 2

EsoDoom.AotBlocks[0x186ec] = function(S)
        -- 0x000186ec SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x000186f0 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x000186f4 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000186f8 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x000186fc JAL
        S.pc = 0x18350
        return
end
EsoDoom.AotBlockInsnCounts[0x186ec] = 5

EsoDoom.AotBlocks[0x18700] = function(S)
        -- 0x00018700 SW
        S.mem[(S.R15 + (16))] = S.R16
        -- 0x00018704 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018708 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x0001870c SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018710 JAL
        S.pc = 0x181e0
        return
end
EsoDoom.AotBlockInsnCounts[0x18700] = 5

EsoDoom.AotBlocks[0x18704] = function(S)
        -- 0x00018704 SW
        S.mem[(S.R15 + (20))] = S.R10
        -- 0x00018708 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x0001870c SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00018710 JAL
        S.pc = 0x181e0
        return
end
EsoDoom.AotBlockInsnCounts[0x18704] = 4

EsoDoom.AotBlocks[0x18714] = function(S)
        -- 0x00018714 LW
        S.R13 = S.mem[(S.R3 + (-908))] or 0
        -- 0x00018718 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001871c SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00018720 BEQ
        if S.R13 == S.R0 then S.pc = 0x18748 else S.pc = 0x18724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18714] = 4

EsoDoom.AotBlocks[0x18724] = function(S)
        -- 0x00018724 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018728 LUI
        S.R15 = 0x498000
        -- 0x0001872c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00018730 SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00018734 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00018738 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0001873c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00018740 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018744 SW
        S.mem[(S.R15 + (284))] = S.R14
        -- 0x00018748 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001874c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018750 BEQ
        if S.R14 == S.R15 then S.pc = 0x18758 else S.pc = 0x18754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18724] = 12

EsoDoom.AotBlocks[0x18748] = function(S)
        -- 0x00018748 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001874c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018750 BEQ
        if S.R14 == S.R15 then S.pc = 0x18758 else S.pc = 0x18754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18748] = 3

EsoDoom.AotBlocks[0x18754] = function(S)
        -- 0x00018754 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18754] = 1

EsoDoom.AotBlocks[0x18758] = function(S)
        -- 0x00018758 LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001875c ADDI
        S.R15 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x00018760 BLTU
        if S.R15 < S.R12 then S.pc = 0x18754 else S.pc = 0x18764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18758] = 3

EsoDoom.AotBlocks[0x18764] = function(S)
        -- 0x00018764 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018768 LUI
        S.R15 = 0x40101000
        -- 0x0001876c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00018770 ADDI
        S.R15 = BitAnd((S.R15 + (-1984)), 0xFFFFFFFF)
        -- 0x00018774 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00018778 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1878c else S.pc = 0x1877c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18764] = 6

EsoDoom.AotBlocks[0x1877c] = function(S)
        -- 0x0001877c LUI
        S.R15 = 0x80008000
        -- 0x00018780 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00018784 BEQ
        if S.R14 == S.R0 then S.pc = 0x18754 else S.pc = 0x18788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1877c] = 3

EsoDoom.AotBlocks[0x18788] = function(S)
        -- 0x00018788 BEQ
        if S.R13 == S.R0 then S.pc = 0x18754 else S.pc = 0x1878c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18788] = 1

EsoDoom.AotBlocks[0x1878c] = function(S)
        -- 0x0001878c JAL
        S.pc = 0x15178
        return
end
EsoDoom.AotBlockInsnCounts[0x1878c] = 1

EsoDoom.AotBlocks[0x18790] = function(S)
        -- 0x00018790 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018794 LUI
        S.R10 = 0x497000
        -- 0x00018798 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001879c ADDI
        S.R10 = BitAnd((S.R10 + (1636)), 0xFFFFFFFF)
        -- 0x000187a0 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x000187a4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000187a8 JAL
        S.R1 = 0x187ac
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x18790] = 7

EsoDoom.AotBlocks[0x187ac] = function(S)
        -- 0x000187ac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000187b0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000187b4 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000187b8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000187bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x187ac] = 5

EsoDoom.AotBlocks[0x187c0] = function(S)
        -- 0x000187c0 LUI
        S.R13 = 0x497000
        -- 0x000187c4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000187c8 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000187cc SW
        S.mem[(S.R3 + (-900))] = S.R10
        -- 0x000187d0 ADDI
        S.R10 = BitAnd((S.R13 + (2020)), 0xFFFFFFFF)
        -- 0x000187d4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000187d8 JAL
        S.R1 = 0x187dc
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x187c0] = 7

EsoDoom.AotBlocks[0x187dc] = function(S)
        -- 0x000187dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000187e0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000187e4 SW
        S.mem[(S.R3 + (-744))] = S.R14
        -- 0x000187e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000187ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x187dc] = 5

EsoDoom.AotBlocks[0x187f0] = function(S)
        -- 0x000187f0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000187f4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000187f8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000187fc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00018800 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00018804 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00018808 JAL
        S.R1 = 0x1880c
        S.pc = 0x2db54
        return
end
EsoDoom.AotBlockInsnCounts[0x187f0] = 7

EsoDoom.AotBlocks[0x1880c] = function(S)
        -- 0x0001880c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018810 LW
        S.R10 = S.mem[(S.R3 + (-900))] or 0
        -- 0x00018814 LUI
        S.R19 = 0x67000
        -- 0x00018818 JAL
        S.R1 = 0x1881c
        S.pc = 0x2db8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1880c] = 4

EsoDoom.AotBlocks[0x1881c] = function(S)
        -- 0x0001881c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018820 ADDI
        S.R11 = BitAnd((S.R19 + (-1572)), 0xFFFFFFFF)
        -- 0x00018824 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018828 JAL
        S.R1 = 0x1882c
        S.pc = 0x52498
        return
end
EsoDoom.AotBlockInsnCounts[0x1881c] = 4

EsoDoom.AotBlocks[0x1882c] = function(S)
        -- 0x0001882c SW
        S.mem[(S.R3 + (-272))] = S.R10
        -- 0x00018830 BEQ
        if S.R10 == S.R0 then S.pc = 0x188f8 else S.pc = 0x18834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1882c] = 2

EsoDoom.AotBlocks[0x18834] = function(S)
        -- 0x00018834 LUI
        S.R19 = 0x497000
        -- 0x00018838 ADDI
        S.R10 = BitAnd((S.R19 + (2020)), 0xFFFFFFFF)
        -- 0x0001883c SW
        S.mem[(S.R3 + (-276))] = S.R0
        -- 0x00018840 JAL
        S.R1 = 0x18844
        S.pc = 0x2dc1c
        return
end
EsoDoom.AotBlockInsnCounts[0x18834] = 4

EsoDoom.AotBlocks[0x18844] = function(S)
        -- 0x00018844 JAL
        S.R1 = 0x18848
        S.pc = 0x2e4fc
        return
end
EsoDoom.AotBlockInsnCounts[0x18844] = 1

EsoDoom.AotBlocks[0x18848] = function(S)
        -- 0x00018848 JAL
        S.R1 = 0x1884c
        S.pc = 0x3007c
        return
end
EsoDoom.AotBlockInsnCounts[0x18848] = 1

EsoDoom.AotBlocks[0x1884c] = function(S)
        -- 0x0001884c JAL
        S.R1 = 0x18850
        S.pc = 0x313f8
        return
end
EsoDoom.AotBlockInsnCounts[0x1884c] = 1

EsoDoom.AotBlocks[0x18850] = function(S)
        -- 0x00018850 JAL
        S.R1 = 0x18854
        S.pc = 0x32230
        return
end
EsoDoom.AotBlockInsnCounts[0x18850] = 1

EsoDoom.AotBlocks[0x18854] = function(S)
        -- 0x00018854 JAL
        S.R1 = 0x18858
        S.pc = 0x2e490
        return
end
EsoDoom.AotBlockInsnCounts[0x18854] = 1

EsoDoom.AotBlocks[0x18858] = function(S)
        -- 0x00018858 LW
        S.R15 = S.mem[(S.R3 + (-1752))] or 0
        -- 0x0001885c BNE
        if S.R15 ~= S.R0 then S.pc = 0x188d8 else S.pc = 0x18860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18858] = 2

EsoDoom.AotBlocks[0x18860] = function(S)
        -- 0x00018860 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018864 JAL
        S.R1 = 0x18868
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x18860] = 2

EsoDoom.AotBlocks[0x18868] = function(S)
        -- 0x00018868 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001886c JAL
        S.R1 = 0x18870
        S.pc = 0x53388
        return
end
EsoDoom.AotBlockInsnCounts[0x18868] = 2

EsoDoom.AotBlocks[0x18870] = function(S)
        -- 0x00018870 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00018874 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018878 JAL
        S.R1 = 0x1887c
        S.pc = 0x533b4
        return
end
EsoDoom.AotBlockInsnCounts[0x18870] = 3

EsoDoom.AotBlocks[0x1887c] = function(S)
        -- 0x0001887c LUI
        S.R11 = 0x66000
        -- 0x00018880 ADDI
        S.R10 = BitAnd((S.R19 + (2020)), 0xFFFFFFFF)
        -- 0x00018884 ADDI
        S.R11 = BitAnd((S.R11 + (-1252)), 0xFFFFFFFF)
        -- 0x00018888 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0001888c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00018890 JAL
        S.R1 = 0x18894
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x1887c] = 6

EsoDoom.AotBlocks[0x18894] = function(S)
        -- 0x00018894 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018898 LUI
        S.R15 = 0x498000
        -- 0x0001889c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000188a0 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000188a4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000188a8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000188ac ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x000188b0 LUI
        S.R13 = 0x67000
        -- 0x000188b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000188b8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000188bc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000188c0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000188c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000188c8 ADDI
        S.R14 = BitAnd((S.R13 + (-1372)), 0xFFFFFFFF)
        -- 0x000188cc SW
        S.mem[(S.R15 + (224))] = S.R14
        -- 0x000188d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000188d4 JAL
        S.pc = 0x3b9f8
        return
end
EsoDoom.AotBlockInsnCounts[0x18894] = 17

EsoDoom.AotBlocks[0x188d8] = function(S)
        -- 0x000188d8 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x000188dc JAL
        S.R1 = 0x188e0
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x188d8] = 2

EsoDoom.AotBlocks[0x188e0] = function(S)
        -- 0x000188e0 LUI
        S.R15 = 0x2c000
        -- 0x000188e4 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18860 else S.pc = 0x188e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x188e0] = 2

EsoDoom.AotBlocks[0x188e8] = function(S)
        -- 0x000188e8 LUI
        S.R10 = 0x67000
        -- 0x000188ec ADDI
        S.R10 = BitAnd((S.R10 + (-1496)), 0xFFFFFFFF)
        -- 0x000188f0 JAL
        S.R1 = 0x188f4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x188e8] = 3

EsoDoom.AotBlocks[0x188f4] = function(S)
        -- 0x000188f4 JAL
        S.pc = 0x18860
        return
end
EsoDoom.AotBlockInsnCounts[0x188f4] = 1

EsoDoom.AotBlocks[0x188f8] = function(S)
        -- 0x000188f8 LUI
        S.R10 = 0x67000
        -- 0x000188fc ADDI
        S.R10 = BitAnd((S.R10 + (-1568)), 0xFFFFFFFF)
        -- 0x00018900 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00018904 JAL
        S.R1 = 0x18908
        S.pc = 0x1f51c
        return
end
EsoDoom.AotBlockInsnCounts[0x188f8] = 4

EsoDoom.AotBlocks[0x18908] = function(S)
        -- 0x00018908 ADDI
        S.R11 = BitAnd((S.R19 + (-1572)), 0xFFFFFFFF)
        -- 0x0001890c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018910 JAL
        S.R1 = 0x18914
        S.pc = 0x52498
        return
end
EsoDoom.AotBlockInsnCounts[0x18908] = 3

EsoDoom.AotBlocks[0x18914] = function(S)
        -- 0x00018914 SW
        S.mem[(S.R3 + (-272))] = S.R10
        -- 0x00018918 BEQ
        if S.R10 == S.R0 then S.pc = 0x18970 else S.pc = 0x1891c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18914] = 2

EsoDoom.AotBlocks[0x1891c] = function(S)
        -- 0x0001891c LUI
        S.R19 = 0x497000
        -- 0x00018920 ADDI
        S.R10 = BitAnd((S.R19 + (2020)), 0xFFFFFFFF)
        -- 0x00018924 SW
        S.mem[(S.R3 + (-276))] = S.R0
        -- 0x00018928 JAL
        S.R1 = 0x1892c
        S.pc = 0x2dc1c
        return
end
EsoDoom.AotBlockInsnCounts[0x1891c] = 4

EsoDoom.AotBlocks[0x1892c] = function(S)
        -- 0x0001892c JAL
        S.R1 = 0x18930
        S.pc = 0x2e4fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1892c] = 1

EsoDoom.AotBlocks[0x18930] = function(S)
        -- 0x00018930 JAL
        S.R1 = 0x18934
        S.pc = 0x3007c
        return
end
EsoDoom.AotBlockInsnCounts[0x18930] = 1

EsoDoom.AotBlocks[0x18934] = function(S)
        -- 0x00018934 JAL
        S.R1 = 0x18938
        S.pc = 0x313f8
        return
end
EsoDoom.AotBlockInsnCounts[0x18934] = 1

EsoDoom.AotBlocks[0x18938] = function(S)
        -- 0x00018938 JAL
        S.R1 = 0x1893c
        S.pc = 0x32230
        return
end
EsoDoom.AotBlockInsnCounts[0x18938] = 1

EsoDoom.AotBlocks[0x1893c] = function(S)
        -- 0x0001893c JAL
        S.R1 = 0x18940
        S.pc = 0x2e490
        return
end
EsoDoom.AotBlockInsnCounts[0x1893c] = 1

EsoDoom.AotBlocks[0x18940] = function(S)
        -- 0x00018940 LW
        S.R15 = S.mem[(S.R3 + (-1752))] or 0
        -- 0x00018944 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18990 else S.pc = 0x18948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18940] = 2

EsoDoom.AotBlocks[0x18948] = function(S)
        -- 0x00018948 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x0001894c JAL
        S.R1 = 0x18950
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x18948] = 2

EsoDoom.AotBlocks[0x18950] = function(S)
        -- 0x00018950 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00018954 BEQ
        if S.R20 == S.R0 then S.pc = 0x18988 else S.pc = 0x18958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18950] = 2

EsoDoom.AotBlocks[0x18958] = function(S)
        -- 0x00018958 LUI
        S.R10 = 0x67000
        -- 0x0001895c ADDI
        S.R10 = BitAnd((S.R10 + (-1472)), 0xFFFFFFFF)
        -- 0x00018960 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018964 JAL
        S.R1 = 0x18968
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x18958] = 4

EsoDoom.AotBlocks[0x18968] = function(S)
        -- 0x00018968 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001896c JAL
        S.pc = 0x18868
        return
end
EsoDoom.AotBlockInsnCounts[0x18968] = 2

EsoDoom.AotBlocks[0x18970] = function(S)
        -- 0x00018970 LUI
        S.R10 = 0x67000
        -- 0x00018974 ADDI
        S.R10 = BitAnd((S.R10 + (-1552)), 0xFFFFFFFF)
        -- 0x00018978 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0001897c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018980 JAL
        S.R1 = 0x18984
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x18970] = 5

EsoDoom.AotBlocks[0x18984] = function(S)
        -- 0x00018984 JAL
        S.pc = 0x1891c
        return
end
EsoDoom.AotBlockInsnCounts[0x18984] = 1

EsoDoom.AotBlocks[0x18988] = function(S)
        -- 0x00018988 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001898c JAL
        S.pc = 0x18868
        return
end
EsoDoom.AotBlockInsnCounts[0x18988] = 2

EsoDoom.AotBlocks[0x18990] = function(S)
        -- 0x00018990 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018994 JAL
        S.R1 = 0x18998
        S.pc = 0x52868
        return
end
EsoDoom.AotBlockInsnCounts[0x18990] = 2

EsoDoom.AotBlocks[0x18998] = function(S)
        -- 0x00018998 LUI
        S.R15 = 0x2c000
        -- 0x0001899c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18948 else S.pc = 0x189a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18998] = 2

EsoDoom.AotBlocks[0x189a0] = function(S)
        -- 0x000189a0 LUI
        S.R10 = 0x67000
        -- 0x000189a4 ADDI
        S.R10 = BitAnd((S.R10 + (-1496)), 0xFFFFFFFF)
        -- 0x000189a8 JAL
        S.R1 = 0x189ac
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x189a0] = 3

EsoDoom.AotBlocks[0x189ac] = function(S)
        -- 0x000189ac JAL
        S.pc = 0x18948
        return
end
EsoDoom.AotBlockInsnCounts[0x189ac] = 1

EsoDoom.AotBlocks[0x189b0] = function(S)
        -- 0x000189b0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000189b4 SW
        S.mem[(S.R3 + (-912))] = S.R10
        -- 0x000189b8 SW
        S.mem[(S.R3 + (-916))] = S.R11
        -- 0x000189bc SW
        S.mem[(S.R3 + (-920))] = S.R12
        -- 0x000189c0 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000189c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x189b0] = 6

EsoDoom.AotBlocks[0x189c8] = function(S)
        -- 0x000189c8 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000189cc SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000189d0 LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x000189d4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000189d8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000189dc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000189e0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000189e4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000189e8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000189ec ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000189f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x189f8 else S.pc = 0x189f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x189c8] = 11

EsoDoom.AotBlocks[0x189d4] = function(S)
        -- 0x000189d4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000189d8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000189dc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000189e0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000189e4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000189e8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000189ec ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000189f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x189f8 else S.pc = 0x189f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x189d4] = 8

EsoDoom.AotBlocks[0x189f4] = function(S)
        -- 0x000189f4 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x000189f8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000189fc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018a00 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18a08 else S.pc = 0x18a04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x189f4] = 4

EsoDoom.AotBlocks[0x189f8] = function(S)
        -- 0x000189f8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000189fc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018a00 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18a08 else S.pc = 0x18a04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x189f8] = 3

EsoDoom.AotBlocks[0x18a04] = function(S)
        -- 0x00018a04 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00018a08 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018a0c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00018a10 BGEU
        if S.R15 >= S.R14 then S.pc = 0x18bc4 else S.pc = 0x18a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a04] = 4

EsoDoom.AotBlocks[0x18a08] = function(S)
        -- 0x00018a08 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018a0c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00018a10 BGEU
        if S.R15 >= S.R14 then S.pc = 0x18bc4 else S.pc = 0x18a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a08] = 3

EsoDoom.AotBlocks[0x18a14] = function(S)
        -- 0x00018a14 BEQ
        if S.R8 == S.R0 then S.pc = 0x18bd8 else S.pc = 0x18a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a14] = 1

EsoDoom.AotBlocks[0x18a18] = function(S)
        -- 0x00018a18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018a1c BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18be4 else S.pc = 0x18a20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a18] = 2

EsoDoom.AotBlocks[0x18a20] = function(S)
        -- 0x00018a20 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018a24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x18a2c else S.pc = 0x18a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a20] = 2

EsoDoom.AotBlocks[0x18a28] = function(S)
        -- 0x00018a28 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018a2c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18be8 else S.pc = 0x18a30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a28] = 2

EsoDoom.AotBlocks[0x18a2c] = function(S)
        -- 0x00018a2c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18be8 else S.pc = 0x18a30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a2c] = 1

EsoDoom.AotBlocks[0x18a30] = function(S)
        -- 0x00018a30 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00018a34 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18a48 else S.pc = 0x18a38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a30] = 2

EsoDoom.AotBlocks[0x18a38] = function(S)
        -- 0x00018a38 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018a3c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018a40 BEQ
        if S.R13 == S.R14 then S.pc = 0x18a48 else S.pc = 0x18a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a38] = 3

EsoDoom.AotBlocks[0x18a44] = function(S)
        -- 0x00018a44 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00018a48 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00018a4c JAL
        S.R1 = 0x18a50
        S.pc = 0x1f650
        return
end
EsoDoom.AotBlockInsnCounts[0x18a44] = 3

EsoDoom.AotBlocks[0x18a48] = function(S)
        -- 0x00018a48 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00018a4c JAL
        S.R1 = 0x18a50
        S.pc = 0x1f650
        return
end
EsoDoom.AotBlockInsnCounts[0x18a48] = 2

EsoDoom.AotBlocks[0x18a50] = function(S)
        -- 0x00018a50 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018a54 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018a58 LW
        S.R14 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018a5c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x18cec else S.pc = 0x18a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a50] = 4

EsoDoom.AotBlocks[0x18a60] = function(S)
        -- 0x00018a60 LW
        S.R15 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018a64 BEQ
        if S.R15 == S.R0 then S.pc = 0x18bf0 else S.pc = 0x18a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a60] = 2

EsoDoom.AotBlocks[0x18a68] = function(S)
        -- 0x00018a68 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018a6c SW
        S.mem[(S.R3 + (-720))] = S.R13
        -- 0x00018a70 BEQ
        if S.R14 == S.R0 then S.pc = 0x18bf8 else S.pc = 0x18a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a68] = 3

EsoDoom.AotBlocks[0x18a74] = function(S)
        -- 0x00018a74 LUI
        S.R15 = 0x48b000
        -- 0x00018a78 ADDI
        S.R15 = BitAnd((S.R15 + (-1456)), 0xFFFFFFFF)
        -- 0x00018a7c LW
        S.R14 = S.mem[(S.R15 + (1076))] or 0
        -- 0x00018a80 LW
        S.R11 = S.mem[(S.R15 + (1104))] or 0
        -- 0x00018a84 LW
        S.R6 = S.mem[(S.R15 + (1132))] or 0
        -- 0x00018a88 LW
        S.R17 = S.mem[(S.R15 + (1160))] or 0
        -- 0x00018a8c LW
        S.R16 = S.mem[(S.R15 + (1188))] or 0
        -- 0x00018a90 LW
        S.R10 = S.mem[(S.R15 + (1216))] or 0
        -- 0x00018a94 LW
        S.R13 = S.mem[(S.R15 + (1244))] or 0
        -- 0x00018a98 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00018a9c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00018aa0 SW
        S.mem[(S.R15 + (1076))] = S.R14
        -- 0x00018aa4 LW
        S.R14 = S.mem[(S.R15 + (1272))] or 0
        -- 0x00018aa8 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 1), 0xFFFFFFFF)
        -- 0x00018aac SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x00018ab0 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00018ab4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00018ab8 SW
        S.mem[(S.R15 + (1104))] = S.R11
        -- 0x00018abc LW
        S.R11 = S.mem[(S.R15 + (1300))] or 0
        -- 0x00018ac0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00018ac4 SW
        S.mem[(S.R15 + (1132))] = S.R6
        -- 0x00018ac8 SW
        S.mem[(S.R15 + (1160))] = S.R17
        -- 0x00018acc LW
        S.R6 = S.mem[(S.R15 + (1328))] or 0
        -- 0x00018ad0 LW
        S.R17 = S.mem[(S.R15 + (1356))] or 0
        -- 0x00018ad4 SW
        S.mem[(S.R15 + (1188))] = S.R16
        -- 0x00018ad8 SW
        S.mem[(S.R15 + (1216))] = S.R10
        -- 0x00018adc LW
        S.R16 = S.mem[(S.R15 + (1384))] or 0
        -- 0x00018ae0 LW
        S.R10 = S.mem[(S.R15 + (1412))] or 0
        -- 0x00018ae4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00018ae8 SW
        S.mem[(S.R15 + (1244))] = S.R13
        -- 0x00018aec LUI
        S.R13 = 0x485000
        -- 0x00018af0 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00018af4 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00018af8 SW
        S.mem[(S.R15 + (1272))] = S.R14
        -- 0x00018afc LUI
        S.R14 = 0x1000
        -- 0x00018b00 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00018b04 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 1), 0xFFFFFFFF)
        -- 0x00018b08 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x00018b0c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00018b10 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00018b14 SW
        S.mem[(S.R15 + (1300))] = S.R11
        -- 0x00018b18 LUI
        S.R11 = 0x140000
        -- 0x00018b1c SW
        S.mem[(S.R15 + (1328))] = S.R6
        -- 0x00018b20 SW
        S.mem[(S.R15 + (1356))] = S.R17
        -- 0x00018b24 SW
        S.mem[(S.R15 + (1384))] = S.R16
        -- 0x00018b28 SW
        S.mem[(S.R15 + (1412))] = S.R10
        -- 0x00018b2c SW
        S.mem[(S.R13 + (1532))] = S.R11
        -- 0x00018b30 SW
        S.mem[(S.R14 + (-1092))] = S.R11
        -- 0x00018b34 SW
        S.mem[(S.R14 + (-1184))] = S.R11
        -- 0x00018b38 LUI
        S.R15 = 0x498000
        -- 0x00018b3c LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018b40 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00018b44 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018b48 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018b4c SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00018b50 SW
        S.mem[(S.R3 + (-716))] = S.R20
        -- 0x00018b54 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00018b58 SW
        S.mem[(S.R15 + (292))] = S.R14
        -- 0x00018b5c SW
        S.mem[(S.R15 + (580))] = S.R14
        -- 0x00018b60 SW
        S.mem[(S.R15 + (868))] = S.R14
        -- 0x00018b64 SW
        S.mem[(S.R3 + (-748))] = S.R13
        -- 0x00018b68 SW
        S.mem[(S.R3 + (-764))] = S.R13
        -- 0x00018b6c SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00018b70 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018b74 SW
        S.mem[(S.R3 + (-724))] = S.R8
        -- 0x00018b78 SW
        S.mem[(S.R3 + (-728))] = S.R9
        -- 0x00018b7c BEQ
        if S.R11 == S.R14 then S.pc = 0x18cd0 else S.pc = 0x18b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18a74] = 67

EsoDoom.AotBlocks[0x18b38] = function(S)
        -- 0x00018b38 LUI
        S.R15 = 0x498000
        -- 0x00018b3c LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00018b40 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00018b44 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018b48 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018b4c SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00018b50 SW
        S.mem[(S.R3 + (-716))] = S.R20
        -- 0x00018b54 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00018b58 SW
        S.mem[(S.R15 + (292))] = S.R14
        -- 0x00018b5c SW
        S.mem[(S.R15 + (580))] = S.R14
        -- 0x00018b60 SW
        S.mem[(S.R15 + (868))] = S.R14
        -- 0x00018b64 SW
        S.mem[(S.R3 + (-748))] = S.R13
        -- 0x00018b68 SW
        S.mem[(S.R3 + (-764))] = S.R13
        -- 0x00018b6c SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00018b70 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00018b74 SW
        S.mem[(S.R3 + (-724))] = S.R8
        -- 0x00018b78 SW
        S.mem[(S.R3 + (-728))] = S.R9
        -- 0x00018b7c BEQ
        if S.R11 == S.R14 then S.pc = 0x18cd0 else S.pc = 0x18b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b38] = 18

EsoDoom.AotBlocks[0x18b80] = function(S)
        -- 0x00018b80 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018b84 BEQ
        if S.R8 == S.R15 then S.pc = 0x18d08 else S.pc = 0x18b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b80] = 2

EsoDoom.AotBlocks[0x18b88] = function(S)
        -- 0x00018b88 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018b8c BEQ
        if S.R8 == S.R15 then S.pc = 0x18d14 else S.pc = 0x18b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b88] = 2

EsoDoom.AotBlocks[0x18b90] = function(S)
        -- 0x00018b90 BEQ
        if S.R8 == S.R14 then S.pc = 0x18ce0 else S.pc = 0x18b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18b90] = 1

EsoDoom.AotBlocks[0x18b94] = function(S)
        -- 0x00018b94 LUI
        S.R10 = 0x67000
        -- 0x00018b98 ADDI
        S.R10 = BitAnd((S.R10 + (-1712)), 0xFFFFFFFF)
        -- 0x00018b9c JAL
        S.R1 = 0x18ba0
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x18b94] = 3

EsoDoom.AotBlocks[0x18b9c] = function(S)
        -- 0x00018b9c JAL
        S.R1 = 0x18ba0
        S.pc = 0x3aea8
        return
end
EsoDoom.AotBlockInsnCounts[0x18b9c] = 1

EsoDoom.AotBlocks[0x18ba0] = function(S)
        -- 0x00018ba0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00018ba4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00018ba8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00018bac LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00018bb0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018bb4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018bb8 SW
        S.mem[(S.R3 + (396))] = S.R10
        -- 0x00018bbc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00018bc0 JAL
        S.pc = 0x171dc
        return
end
EsoDoom.AotBlockInsnCounts[0x18ba0] = 9

EsoDoom.AotBlocks[0x18bc4] = function(S)
        -- 0x00018bc4 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18be0 else S.pc = 0x18bc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18bc4] = 1

EsoDoom.AotBlocks[0x18bc8] = function(S)
        -- 0x00018bc8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018bcc BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18a18 else S.pc = 0x18bd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18bc8] = 2

EsoDoom.AotBlocks[0x18bd0] = function(S)
        -- 0x00018bd0 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00018bd4 JAL
        S.pc = 0x18a20
        return
end
EsoDoom.AotBlockInsnCounts[0x18bd0] = 2

EsoDoom.AotBlocks[0x18bd8] = function(S)
        -- 0x00018bd8 ADDI
        S.R8 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018bdc JAL
        S.pc = 0x18a20
        return
end
EsoDoom.AotBlockInsnCounts[0x18bd8] = 2

EsoDoom.AotBlocks[0x18be0] = function(S)
        -- 0x00018be0 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018be4 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x18a30 else S.pc = 0x18be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18be0] = 2

EsoDoom.AotBlocks[0x18be4] = function(S)
        -- 0x00018be4 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x18a30 else S.pc = 0x18be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18be4] = 1

EsoDoom.AotBlocks[0x18be8] = function(S)
        -- 0x00018be8 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018bec JAL
        S.pc = 0x18a48
        return
end
EsoDoom.AotBlockInsnCounts[0x18be8] = 2

EsoDoom.AotBlocks[0x18bf0] = function(S)
        -- 0x00018bf0 SW
        S.mem[(S.R3 + (-720))] = S.R0
        -- 0x00018bf4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x18a74 else S.pc = 0x18bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18bf0] = 2

EsoDoom.AotBlocks[0x18bf8] = function(S)
        -- 0x00018bf8 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018bfc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018c00 BNE
        if S.R14 ~= S.R15 then S.pc = 0x18b38 else S.pc = 0x18c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18bf8] = 3

EsoDoom.AotBlocks[0x18c04] = function(S)
        -- 0x00018c04 LUI
        S.R15 = 0x48b000
        -- 0x00018c08 ADDI
        S.R15 = BitAnd((S.R15 + (-1456)), 0xFFFFFFFF)
        -- 0x00018c0c LW
        S.R14 = S.mem[(S.R15 + (1076))] or 0
        -- 0x00018c10 LW
        S.R6 = S.mem[(S.R15 + (1104))] or 0
        -- 0x00018c14 LW
        S.R17 = S.mem[(S.R15 + (1132))] or 0
        -- 0x00018c18 LW
        S.R16 = S.mem[(S.R15 + (1160))] or 0
        -- 0x00018c1c LW
        S.R10 = S.mem[(S.R15 + (1188))] or 0
        -- 0x00018c20 LW
        S.R11 = S.mem[(S.R15 + (1216))] or 0
        -- 0x00018c24 LW
        S.R13 = S.mem[(S.R15 + (1244))] or 0
        -- 0x00018c28 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00018c2c SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00018c30 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00018c34 SW
        S.mem[(S.R15 + (1076))] = S.R14
        -- 0x00018c38 LW
        S.R14 = S.mem[(S.R15 + (1272))] or 0
        -- 0x00018c3c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00018c40 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00018c44 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00018c48 SW
        S.mem[(S.R15 + (1104))] = S.R6
        -- 0x00018c4c SW
        S.mem[(S.R15 + (1132))] = S.R17
        -- 0x00018c50 LW
        S.R6 = S.mem[(S.R15 + (1300))] or 0
        -- 0x00018c54 LW
        S.R17 = S.mem[(S.R15 + (1328))] or 0
        -- 0x00018c58 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00018c5c SW
        S.mem[(S.R15 + (1160))] = S.R16
        -- 0x00018c60 SW
        S.mem[(S.R15 + (1188))] = S.R10
        -- 0x00018c64 LW
        S.R16 = S.mem[(S.R15 + (1356))] or 0
        -- 0x00018c68 LW
        S.R10 = S.mem[(S.R15 + (1384))] or 0
        -- 0x00018c6c SW
        S.mem[(S.R15 + (1216))] = S.R11
        -- 0x00018c70 LW
        S.R11 = S.mem[(S.R15 + (1412))] or 0
        -- 0x00018c74 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00018c78 SW
        S.mem[(S.R15 + (1244))] = S.R13
        -- 0x00018c7c LUI
        S.R13 = 0x485000
        -- 0x00018c80 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00018c84 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00018c88 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00018c8c SW
        S.mem[(S.R15 + (1272))] = S.R14
        -- 0x00018c90 LUI
        S.R14 = 0x1000
        -- 0x00018c94 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00018c98 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00018c9c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00018ca0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00018ca4 SW
        S.mem[(S.R15 + (1300))] = S.R6
        -- 0x00018ca8 SW
        S.mem[(S.R15 + (1328))] = S.R17
        -- 0x00018cac LUI
        S.R6 = 0xf0000
        -- 0x00018cb0 LUI
        S.R17 = 0xa0000
        -- 0x00018cb4 SW
        S.mem[(S.R15 + (1356))] = S.R16
        -- 0x00018cb8 SW
        S.mem[(S.R15 + (1384))] = S.R10
        -- 0x00018cbc SW
        S.mem[(S.R15 + (1412))] = S.R11
        -- 0x00018cc0 SW
        S.mem[(S.R13 + (1532))] = S.R6
        -- 0x00018cc4 SW
        S.mem[(S.R14 + (-1092))] = S.R17
        -- 0x00018cc8 SW
        S.mem[(S.R14 + (-1184))] = S.R17
        -- 0x00018ccc JAL
        S.pc = 0x18b38
        return
end
EsoDoom.AotBlockInsnCounts[0x18c04] = 51

EsoDoom.AotBlocks[0x18c7c] = function(S)
        -- 0x00018c7c LUI
        S.R13 = 0x485000
        -- 0x00018c80 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00018c84 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00018c88 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00018c8c SW
        S.mem[(S.R15 + (1272))] = S.R14
        -- 0x00018c90 LUI
        S.R14 = 0x1000
        -- 0x00018c94 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00018c98 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00018c9c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00018ca0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00018ca4 SW
        S.mem[(S.R15 + (1300))] = S.R6
        -- 0x00018ca8 SW
        S.mem[(S.R15 + (1328))] = S.R17
        -- 0x00018cac LUI
        S.R6 = 0xf0000
        -- 0x00018cb0 LUI
        S.R17 = 0xa0000
        -- 0x00018cb4 SW
        S.mem[(S.R15 + (1356))] = S.R16
        -- 0x00018cb8 SW
        S.mem[(S.R15 + (1384))] = S.R10
        -- 0x00018cbc SW
        S.mem[(S.R15 + (1412))] = S.R11
        -- 0x00018cc0 SW
        S.mem[(S.R13 + (1532))] = S.R6
        -- 0x00018cc4 SW
        S.mem[(S.R14 + (-1092))] = S.R17
        -- 0x00018cc8 SW
        S.mem[(S.R14 + (-1184))] = S.R17
        -- 0x00018ccc JAL
        S.pc = 0x18b38
        return
end
EsoDoom.AotBlockInsnCounts[0x18c7c] = 21

EsoDoom.AotBlocks[0x18cd0] = function(S)
        -- 0x00018cd0 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00018cd4 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x18b94 else S.pc = 0x18cd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18cd0] = 2

EsoDoom.AotBlocks[0x18cd8] = function(S)
        -- 0x00018cd8 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00018cdc BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x18d08 else S.pc = 0x18ce0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x18cd8] = 2

EsoDoom.AotBlocks[0x18ce0] = function(S)
        -- 0x00018ce0 LUI
        S.R10 = 0x67000
        -- 0x00018ce4 ADDI
        S.R10 = BitAnd((S.R10 + (-1704)), 0xFFFFFFFF)
        -- 0x00018ce8 JAL
        S.pc = 0x18b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x18ce0] = 3

EsoDoom.AotBlocks[0x18cec] = function(S)
        -- 0x00018cec ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018cf0 SW
        S.mem[(S.R3 + (-720))] = S.R13
        -- 0x00018cf4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x18a74 else S.pc = 0x18cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18cec] = 3

EsoDoom.AotBlocks[0x18cf8] = function(S)
        -- 0x00018cf8 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018cfc ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00018d00 BNE
        if S.R14 ~= S.R15 then S.pc = 0x18a74 else S.pc = 0x18d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18cf8] = 3

EsoDoom.AotBlocks[0x18d04] = function(S)
        -- 0x00018d04 JAL
        S.pc = 0x18b38
        return
end
EsoDoom.AotBlockInsnCounts[0x18d04] = 1

EsoDoom.AotBlocks[0x18d08] = function(S)
        -- 0x00018d08 LUI
        S.R10 = 0x67000
        -- 0x00018d0c ADDI
        S.R10 = BitAnd((S.R10 + (-1696)), 0xFFFFFFFF)
        -- 0x00018d10 JAL
        S.pc = 0x18b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x18d08] = 3

EsoDoom.AotBlocks[0x18d14] = function(S)
        -- 0x00018d14 LUI
        S.R10 = 0x67000
        -- 0x00018d18 ADDI
        S.R10 = BitAnd((S.R10 + (-1360)), 0xFFFFFFFF)
        -- 0x00018d1c JAL
        S.pc = 0x18b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x18d14] = 3

EsoDoom.AotBlocks[0x18d20] = function(S)
        -- 0x00018d20 LUI
        S.R11 = 0x67000
        -- 0x00018d24 LUI
        S.R10 = 0x497000
        -- 0x00018d28 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00018d2c ADDI
        S.R11 = BitAnd((S.R11 + (-1352)), 0xFFFFFFFF)
        -- 0x00018d30 ADDI
        S.R10 = BitAnd((S.R10 + (1636)), 0xFFFFFFFF)
        -- 0x00018d34 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018d38 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018d3c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00018d40 JAL
        S.R1 = 0x18d44
        S.pc = 0x52498
        return
end
EsoDoom.AotBlockInsnCounts[0x18d20] = 9

EsoDoom.AotBlocks[0x18d44] = function(S)
        -- 0x00018d44 SW
        S.mem[(S.R3 + (-272))] = S.R10
        -- 0x00018d48 BEQ
        if S.R10 == S.R0 then S.pc = 0x18dc4 else S.pc = 0x18d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d44] = 2

EsoDoom.AotBlocks[0x18d4c] = function(S)
        -- 0x00018d4c SW
        S.mem[(S.R3 + (-276))] = S.R0
        -- 0x00018d50 JAL
        S.R1 = 0x18d54
        S.pc = 0x2e054
        return
end
EsoDoom.AotBlockInsnCounts[0x18d4c] = 2

EsoDoom.AotBlocks[0x18d54] = function(S)
        -- 0x00018d54 BEQ
        if S.R10 == S.R0 then S.pc = 0x18db0 else S.pc = 0x18d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d54] = 1

EsoDoom.AotBlocks[0x18d58] = function(S)
        -- 0x00018d58 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018d5c LW
        S.R11 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018d60 LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018d64 LW
        S.R14 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00018d68 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00018d6c JAL
        S.R1 = 0x18d70
        S.pc = 0x189c8
        return
end
EsoDoom.AotBlockInsnCounts[0x18d58] = 6

EsoDoom.AotBlocks[0x18d70] = function(S)
        -- 0x00018d70 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018d74 SW
        S.mem[(S.R3 + (-112))] = S.R14
        -- 0x00018d78 JAL
        S.R1 = 0x18d7c
        S.pc = 0x2f28c
        return
end
EsoDoom.AotBlockInsnCounts[0x18d70] = 3

EsoDoom.AotBlocks[0x18d7c] = function(S)
        -- 0x00018d7c JAL
        S.R1 = 0x18d80
        S.pc = 0x30a04
        return
end
EsoDoom.AotBlockInsnCounts[0x18d7c] = 1

EsoDoom.AotBlocks[0x18d80] = function(S)
        -- 0x00018d80 JAL
        S.R1 = 0x18d84
        S.pc = 0x31b24
        return
end
EsoDoom.AotBlockInsnCounts[0x18d80] = 1

EsoDoom.AotBlocks[0x18d84] = function(S)
        -- 0x00018d84 JAL
        S.R1 = 0x18d88
        S.pc = 0x32fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x18d84] = 1

EsoDoom.AotBlocks[0x18d88] = function(S)
        -- 0x00018d88 JAL
        S.R1 = 0x18d8c
        S.pc = 0x2e414
        return
end
EsoDoom.AotBlockInsnCounts[0x18d88] = 1

EsoDoom.AotBlocks[0x18d8c] = function(S)
        -- 0x00018d8c BEQ
        if S.R10 == S.R0 then S.pc = 0x18dd4 else S.pc = 0x18d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d8c] = 1

EsoDoom.AotBlocks[0x18d90] = function(S)
        -- 0x00018d90 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018d94 JAL
        S.R1 = 0x18d98
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x18d90] = 2

EsoDoom.AotBlocks[0x18d98] = function(S)
        -- 0x00018d98 LW
        S.R15 = S.mem[(S.R3 + (128))] or 0
        -- 0x00018d9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x18df0 else S.pc = 0x18da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18d98] = 2

EsoDoom.AotBlocks[0x18da0] = function(S)
        -- 0x00018da0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018da4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018da8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018dac JAL
        S.pc = 0x3b9f8
        return
end
EsoDoom.AotBlockInsnCounts[0x18da0] = 4

EsoDoom.AotBlocks[0x18db0] = function(S)
        -- 0x00018db0 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018db4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018db8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018dbc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018dc0 JAL
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x18db0] = 5

EsoDoom.AotBlocks[0x18dc4] = function(S)
        -- 0x00018dc4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018dc8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018dcc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018dd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18dc4] = 4

EsoDoom.AotBlocks[0x18dd4] = function(S)
        -- 0x00018dd4 LUI
        S.R10 = 0x67000
        -- 0x00018dd8 ADDI
        S.R10 = BitAnd((S.R10 + (-1348)), 0xFFFFFFFF)
        -- 0x00018ddc JAL
        S.R1 = 0x18de0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x18dd4] = 3

EsoDoom.AotBlocks[0x18de0] = function(S)
        -- 0x00018de0 LW
        S.R10 = S.mem[(S.R3 + (-272))] or 0
        -- 0x00018de4 JAL
        S.R1 = 0x18de8
        S.pc = 0x51b28
        return
end
EsoDoom.AotBlockInsnCounts[0x18de0] = 2

EsoDoom.AotBlocks[0x18de8] = function(S)
        -- 0x00018de8 LW
        S.R15 = S.mem[(S.R3 + (128))] or 0
        -- 0x00018dec BEQ
        if S.R15 == S.R0 then S.pc = 0x18da0 else S.pc = 0x18df0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18de8] = 2

EsoDoom.AotBlocks[0x18df0] = function(S)
        -- 0x00018df0 JAL
        S.R1 = 0x18df4
        S.pc = 0x3c740
        return
end
EsoDoom.AotBlockInsnCounts[0x18df0] = 1

EsoDoom.AotBlocks[0x18df4] = function(S)
        -- 0x00018df4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018df8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018dfc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018e00 JAL
        S.pc = 0x3b9f8
        return
end
EsoDoom.AotBlockInsnCounts[0x18df4] = 4

EsoDoom.AotBlocks[0x18e04] = function(S)
        -- 0x00018e04 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00018e08 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00018e0c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00018e10 SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x00018e14 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00018e18 JAL
        S.R1 = 0x18e1c
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x18e04] = 6

EsoDoom.AotBlocks[0x18e1c] = function(S)
        -- 0x00018e1c ADDI
        S.R8 = BitAnd((S.R10 + (5)), 0xFFFFFFFF)
        -- 0x00018e20 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00018e24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018e28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018e2c JAL
        S.R1 = 0x18e30
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x18e1c] = 5

EsoDoom.AotBlocks[0x18e30] = function(S)
        -- 0x00018e30 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018e34 LUI
        S.R12 = 0x67000
        -- 0x00018e38 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018e3c ADDI
        S.R12 = BitAnd((S.R12 + (-1332)), 0xFFFFFFFF)
        -- 0x00018e40 SW
        S.mem[(S.R3 + (-800))] = S.R10
        -- 0x00018e44 JAL
        S.R1 = 0x18e48
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x18e30] = 6

EsoDoom.AotBlocks[0x18e48] = function(S)
        -- 0x00018e48 LUI
        S.R10 = 0x67000
        -- 0x00018e4c ADDI
        S.R10 = BitAnd((S.R10 + (-1324)), 0xFFFFFFFF)
        -- 0x00018e50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018e54 JAL
        S.R1 = 0x18e58
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x18e48] = 4

EsoDoom.AotBlocks[0x18e58] = function(S)
        -- 0x00018e58 BNE
        if S.R10 ~= S.R0 then S.pc = 0x18e94 else S.pc = 0x18e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e58] = 1

EsoDoom.AotBlocks[0x18e5c] = function(S)
        -- 0x00018e5c LUI
        S.R8 = 0x20000
        -- 0x00018e60 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00018e64 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00018e68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018e6c JAL
        S.R1 = 0x18e70
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x18e5c] = 5

EsoDoom.AotBlocks[0x18e64] = function(S)
        -- 0x00018e64 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00018e68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018e6c JAL
        S.R1 = 0x18e70
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x18e64] = 3

EsoDoom.AotBlocks[0x18e70] = function(S)
        -- 0x00018e70 ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x00018e74 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00018e78 SW
        S.mem[(S.R3 + (-832))] = S.R8
        -- 0x00018e7c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00018e80 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00018e84 SW
        S.mem[(S.R3 + (-824))] = S.R10
        -- 0x00018e88 SW
        S.mem[(S.R3 + (-804))] = S.R14
        -- 0x00018e8c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00018e90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18e70] = 9

EsoDoom.AotBlocks[0x18e94] = function(S)
        -- 0x00018e94 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00018e98 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00018e9c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00018ea0 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00018ea4 JAL
        S.R1 = 0x18ea8
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x18e94] = 5

EsoDoom.AotBlocks[0x18ea8] = function(S)
        -- 0x00018ea8 SLLI
        S.R10 = BitAnd((S.R10 * 1024), 0xFFFFFFFF)
        -- 0x00018eac ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00018eb0 JAL
        S.pc = 0x18e64
        return
end
EsoDoom.AotBlockInsnCounts[0x18ea8] = 3

EsoDoom.AotBlocks[0x18eb4] = function(S)
        -- 0x00018eb4 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00018eb8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00018ebc BEQ
        if S.R15 == S.R14 then S.pc = 0x18ee0 else S.pc = 0x18ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18eb4] = 3

EsoDoom.AotBlocks[0x18ec0] = function(S)
        -- 0x00018ec0 BLTU
        if S.R14 < S.R15 then S.pc = 0x18ed0 else S.pc = 0x18ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ec0] = 1

EsoDoom.AotBlocks[0x18ec4] = function(S)
        -- 0x00018ec4 BEQ
        if S.R15 == S.R0 then S.pc = 0x18ee8 else S.pc = 0x18ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ec4] = 1

EsoDoom.AotBlocks[0x18ec8] = function(S)
        -- 0x00018ec8 ADDI
        S.R10 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00018ecc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ec8] = 2

EsoDoom.AotBlocks[0x18ed0] = function(S)
        -- 0x00018ed0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00018ed4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x18f0c else S.pc = 0x18ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ed0] = 2

EsoDoom.AotBlocks[0x18ed8] = function(S)
        -- 0x00018ed8 ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00018edc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ed8] = 2

EsoDoom.AotBlocks[0x18ee0] = function(S)
        -- 0x00018ee0 ADDI
        S.R10 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x00018ee4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18ee0] = 2

EsoDoom.AotBlocks[0x18ee8] = function(S)
        -- 0x00018ee8 LUI
        S.R10 = 0x67000
        -- 0x00018eec ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00018ef0 ADDI
        S.R10 = BitAnd((S.R10 + (-1312)), 0xFFFFFFFF)
        -- 0x00018ef4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00018ef8 JAL
        S.R1 = 0x18efc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x18ee8] = 5

EsoDoom.AotBlocks[0x18efc] = function(S)
        -- 0x00018efc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00018f00 ADDI
        S.R10 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00018f04 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018f08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18efc] = 4

EsoDoom.AotBlocks[0x18f00] = function(S)
        -- 0x00018f00 ADDI
        S.R10 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00018f04 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00018f08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f00] = 3

EsoDoom.AotBlocks[0x18f0c] = function(S)
        -- 0x00018f0c ADDI
        S.R10 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00018f10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f0c] = 2

EsoDoom.AotBlocks[0x18f14] = function(S)
        -- 0x00018f14 LUI
        S.R10 = 0x65000
        -- 0x00018f18 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00018f1c ADDI
        S.R10 = BitAnd((S.R10 + (-1844)), 0xFFFFFFFF)
        -- 0x00018f20 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00018f24 JAL
        S.R1 = 0x18f28
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x18f14] = 5

EsoDoom.AotBlocks[0x18f28] = function(S)
        -- 0x00018f28 LW
        S.R14 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00018f2c SLTU
        S.R16 = (S.R0 < S.R10) and 1 or 0
        -- 0x00018f30 SLTIU
        S.R12 = (S.R10 < 0x1) and 1 or 0
        -- 0x00018f34 SW
        S.mem[(S.R3 + (-808))] = S.R16
        -- 0x00018f38 SW
        S.mem[(S.R3 + (-812))] = S.R12
        -- 0x00018f3c SW
        S.mem[(S.R3 + (-828))] = S.R14
        -- 0x00018f40 BEQ
        if S.R10 == S.R0 then S.pc = 0x19058 else S.pc = 0x18f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f28] = 7

EsoDoom.AotBlocks[0x18f44] = function(S)
        -- 0x00018f44 ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f48 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00018f4c ADDI
        S.R13 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x00018f50 SB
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
        -- 0x00018f54 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f58 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018f5c ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f60 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f64 SB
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
        -- 0x00018f68 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f6c LW
        S.R13 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018f70 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f74 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f78 SB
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
        -- 0x00018f7c LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f80 LW
        S.R13 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018f84 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f88 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f8c SB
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
        -- 0x00018f90 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f94 LW
        S.R13 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00018f98 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f9c SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fa0 SB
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
        -- 0x00018fa4 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fa8 LW
        S.R13 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018fac ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fb0 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fb4 SB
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
        -- 0x00018fb8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fbc LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018fc0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fc4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fc8 SB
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
        -- 0x00018fcc LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fd0 LW
        S.R13 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00018fd4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fdc SB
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
        -- 0x00018fe0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fe4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018fe8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fec SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ff0 SB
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
        -- 0x00018ff4 LUI
        S.R14 = 0x498000
        -- 0x00018ff8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018ffc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019000 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019004 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019008 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x0001900c SB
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
        -- 0x00019010 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019014 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00019018 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001901c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019020 SB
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
        -- 0x00019024 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019028 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001902c ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019030 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019034 SB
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
        -- 0x00019038 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001903c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00019040 ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019044 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00019048 SB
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
        -- 0x0001904c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019050 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00019054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f44] = 69

EsoDoom.AotBlocks[0x18f54] = function(S)
        -- 0x00018f54 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f58 LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00018f5c ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f60 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f64 SB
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
        -- 0x00018f68 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f6c LW
        S.R13 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00018f70 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f74 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f78 SB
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
        -- 0x00018f7c LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f80 LW
        S.R13 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00018f84 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f88 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018f8c SB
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
        -- 0x00018f90 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f94 LW
        S.R13 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00018f98 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f9c SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fa0 SB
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
        -- 0x00018fa4 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fa8 LW
        S.R13 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018fac ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fb0 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fb4 SB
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
        -- 0x00018fb8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fbc LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018fc0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fc4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fc8 SB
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
        -- 0x00018fcc LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fd0 LW
        S.R13 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00018fd4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fdc SB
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
        -- 0x00018fe0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fe4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018fe8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fec SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ff0 SB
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
        -- 0x00018ff4 LUI
        S.R14 = 0x498000
        -- 0x00018ff8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018ffc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019000 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019004 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019008 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x0001900c SB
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
        -- 0x00019010 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019014 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00019018 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001901c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019020 SB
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
        -- 0x00019024 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019028 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001902c ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019030 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019034 SB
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
        -- 0x00019038 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001903c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00019040 ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019044 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00019048 SB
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
        -- 0x0001904c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019050 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00019054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f54] = 65

EsoDoom.AotBlocks[0x18f8c] = function(S)
        -- 0x00018f8c SB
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
        -- 0x00018f90 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018f94 LW
        S.R13 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00018f98 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018f9c SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fa0 SB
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
        -- 0x00018fa4 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fa8 LW
        S.R13 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018fac ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fb0 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fb4 SB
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
        -- 0x00018fb8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fbc LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018fc0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fc4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fc8 SB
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
        -- 0x00018fcc LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fd0 LW
        S.R13 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00018fd4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fdc SB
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
        -- 0x00018fe0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fe4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018fe8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fec SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ff0 SB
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
        -- 0x00018ff4 LUI
        S.R14 = 0x498000
        -- 0x00018ff8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018ffc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019000 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019004 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019008 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x0001900c SB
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
        -- 0x00019010 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019014 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00019018 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001901c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019020 SB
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
        -- 0x00019024 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019028 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001902c ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019030 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019034 SB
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
        -- 0x00019038 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001903c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00019040 ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019044 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00019048 SB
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
        -- 0x0001904c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019050 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00019054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f8c] = 51

EsoDoom.AotBlocks[0x18f9c] = function(S)
        -- 0x00018f9c SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fa0 SB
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
        -- 0x00018fa4 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fa8 LW
        S.R13 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00018fac ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fb0 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fb4 SB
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
        -- 0x00018fb8 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fbc LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00018fc0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fc4 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fc8 SB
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
        -- 0x00018fcc LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fd0 LW
        S.R13 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00018fd4 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fdc SB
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
        -- 0x00018fe0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fe4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018fe8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fec SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ff0 SB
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
        -- 0x00018ff4 LUI
        S.R14 = 0x498000
        -- 0x00018ff8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018ffc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019000 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019004 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019008 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x0001900c SB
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
        -- 0x00019010 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019014 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00019018 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001901c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019020 SB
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
        -- 0x00019024 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019028 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001902c ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019030 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019034 SB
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
        -- 0x00019038 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001903c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00019040 ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019044 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00019048 SB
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
        -- 0x0001904c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019050 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00019054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18f9c] = 47

EsoDoom.AotBlocks[0x18fd8] = function(S)
        -- 0x00018fd8 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018fdc SB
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
        -- 0x00018fe0 LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00018fe4 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00018fe8 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00018fec SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00018ff0 SB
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
        -- 0x00018ff4 LUI
        S.R14 = 0x498000
        -- 0x00018ff8 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x00018ffc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019000 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019004 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019008 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x0001900c SB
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
        -- 0x00019010 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019014 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x00019018 ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001901c SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019020 SB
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
        -- 0x00019024 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019028 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x0001902c ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019030 SW
        S.mem[(S.R3 + (-828))] = S.R11
        -- 0x00019034 SB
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
        -- 0x00019038 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001903c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00019040 ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019044 SW
        S.mem[(S.R3 + (-828))] = S.R12
        -- 0x00019048 SB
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
        -- 0x0001904c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019050 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00019054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x18fd8] = 32

EsoDoom.AotBlocks[0x19058] = function(S)
        -- 0x00019058 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001905c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019060 BEQ
        if S.R13 == S.R12 then S.pc = 0x190a4 else S.pc = 0x19064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19058] = 3

EsoDoom.AotBlocks[0x19064] = function(S)
        -- 0x00019064 BLTU
        if S.R12 < S.R13 then S.pc = 0x19080 else S.pc = 0x19068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19064] = 1

EsoDoom.AotBlocks[0x19068] = function(S)
        -- 0x00019068 BEQ
        if S.R13 == S.R0 then S.pc = 0x19090 else S.pc = 0x1906c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19068] = 1

EsoDoom.AotBlocks[0x1906c] = function(S)
        -- 0x0001906c ADDI
        S.R12 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00019070 ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00019074 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019078 SB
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
        -- 0x0001907c JAL
        S.pc = 0x18f54
        return
end
EsoDoom.AotBlockInsnCounts[0x1906c] = 5

EsoDoom.AotBlocks[0x19070] = function(S)
        -- 0x00019070 ADDI
        S.R13 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00019074 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019078 SB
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
        -- 0x0001907c JAL
        S.pc = 0x18f54
        return
end
EsoDoom.AotBlockInsnCounts[0x19070] = 4

EsoDoom.AotBlocks[0x19080] = function(S)
        -- 0x00019080 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019084 BNE
        if S.R13 ~= S.R12 then S.pc = 0x190ac else S.pc = 0x19088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19080] = 2

EsoDoom.AotBlocks[0x19088] = function(S)
        -- 0x00019088 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001908c JAL
        S.pc = 0x19070
        return
end
EsoDoom.AotBlockInsnCounts[0x19088] = 2

EsoDoom.AotBlocks[0x19090] = function(S)
        -- 0x00019090 LUI
        S.R10 = 0x67000
        -- 0x00019094 ADDI
        S.R10 = BitAnd((S.R10 + (-1312)), 0xFFFFFFFF)
        -- 0x00019098 JAL
        S.R1 = 0x1909c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x19090] = 3

EsoDoom.AotBlocks[0x1909c] = function(S)
        -- 0x0001909c LW
        S.R14 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000190a0 JAL
        S.pc = 0x1906c
        return
end
EsoDoom.AotBlockInsnCounts[0x1909c] = 2

EsoDoom.AotBlocks[0x190a4] = function(S)
        -- 0x000190a4 ADDI
        S.R12 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x000190a8 JAL
        S.pc = 0x19070
        return
end
EsoDoom.AotBlockInsnCounts[0x190a4] = 2

EsoDoom.AotBlocks[0x190ac] = function(S)
        -- 0x000190ac ADDI
        S.R12 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x000190b0 JAL
        S.pc = 0x19070
        return
end
EsoDoom.AotBlockInsnCounts[0x190ac] = 2

EsoDoom.AotBlocks[0x190b4] = function(S)
        -- 0x000190b4 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000190b8 SW
        S.mem[(S.R3 + (-924))] = S.R10
        -- 0x000190bc SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x000190c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x190b4] = 4

EsoDoom.AotBlocks[0x190c4] = function(S)
        -- 0x000190c4 LW
        S.R10 = S.mem[(S.R3 + (-924))] or 0
        -- 0x000190c8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000190cc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000190d0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000190d4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000190d8 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000190dc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000190e0 JAL
        S.R1 = 0x190e4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x190c4] = 8

EsoDoom.AotBlocks[0x190e4] = function(S)
        -- 0x000190e4 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x000190e8 SW
        S.mem[(S.R3 + (-824))] = S.R10
        -- 0x000190ec ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000190f0 SW
        S.mem[(S.R3 + (-828))] = S.R14
        -- 0x000190f4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000190f8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000190fc BEQ
        if S.R15 == S.R14 then S.pc = 0x1926c else S.pc = 0x19100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x190e4] = 7

EsoDoom.AotBlocks[0x19100] = function(S)
        -- 0x00019100 BLTU
        if S.R14 < S.R15 then S.pc = 0x1925c else S.pc = 0x19104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19100] = 1

EsoDoom.AotBlocks[0x19104] = function(S)
        -- 0x00019104 BEQ
        if S.R15 == S.R0 then S.pc = 0x191f4 else S.pc = 0x19108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19104] = 1

EsoDoom.AotBlocks[0x19108] = function(S)
        -- 0x00019108 ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0001910c BEQ
        if S.R9 == S.R15 then S.pc = 0x19208 else S.pc = 0x19110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19108] = 2

EsoDoom.AotBlocks[0x1910c] = function(S)
        -- 0x0001910c BEQ
        if S.R9 == S.R15 then S.pc = 0x19208 else S.pc = 0x19110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1910c] = 1

EsoDoom.AotBlocks[0x19110] = function(S)
        -- 0x00019110 ADDI
        S.R15 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x00019114 BNE
        if S.R9 ~= S.R15 then S.pc = 0x19240 else S.pc = 0x19118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19110] = 2

EsoDoom.AotBlocks[0x19118] = function(S)
        -- 0x00019118 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001911c SW
        S.mem[(S.R3 + (-808))] = S.R14
        -- 0x00019120 LW
        S.R15 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019124 LUI
        S.R14 = 0x498000
        -- 0x00019128 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001912c ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00019130 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019134 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00019138 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001913c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019140 ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019144 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019148 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001914c ADDI
        S.R13 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00019150 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019154 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019158 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001915c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019160 LBU
        do local a = S.R15 + (4); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019164 LBU
        do local a = S.R15 + (5); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019168 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001916c LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019170 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019174 SW
        S.mem[(S.R3 + (-768))] = S.R10
        -- 0x00019178 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001917c SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x00019180 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019184 SW
        S.mem[(S.R3 + (-1020))] = S.R6
        -- 0x00019188 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x0001918c SW
        S.mem[(S.R14 + (0))] = S.R29
        -- 0x00019190 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x00019194 SW
        S.mem[(S.R3 + (-1024))] = S.R30
        -- 0x00019198 SW
        S.mem[(S.R3 + (-1016))] = S.R28
        -- 0x0001919c SW
        S.mem[(S.R3 + (-776))] = S.R17
        -- 0x000191a0 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000191a4 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x000191a8 BEQ
        if S.R13 == S.R0 then S.pc = 0x19210 else S.pc = 0x191ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x19118] = 37

EsoDoom.AotBlocks[0x19120] = function(S)
        -- 0x00019120 LW
        S.R15 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019124 LUI
        S.R14 = 0x498000
        -- 0x00019128 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0001912c ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00019130 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019134 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00019138 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001913c SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019140 ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019144 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019148 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x0001914c ADDI
        S.R13 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00019150 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019154 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019158 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001915c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019160 LBU
        do local a = S.R15 + (4); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019164 LBU
        do local a = S.R15 + (5); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019168 LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001916c LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019170 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019174 SW
        S.mem[(S.R3 + (-768))] = S.R10
        -- 0x00019178 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001917c SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x00019180 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019184 SW
        S.mem[(S.R3 + (-1020))] = S.R6
        -- 0x00019188 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x0001918c SW
        S.mem[(S.R14 + (0))] = S.R29
        -- 0x00019190 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x00019194 SW
        S.mem[(S.R3 + (-1024))] = S.R30
        -- 0x00019198 SW
        S.mem[(S.R3 + (-1016))] = S.R28
        -- 0x0001919c SW
        S.mem[(S.R3 + (-776))] = S.R17
        -- 0x000191a0 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000191a4 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x000191a8 BEQ
        if S.R13 == S.R0 then S.pc = 0x19210 else S.pc = 0x191ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x19120] = 35

EsoDoom.AotBlocks[0x191ac] = function(S)
        -- 0x000191ac ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000191b0 SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x000191b4 SW
        S.mem[(S.R3 + (-820))] = S.R15
        -- 0x000191b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000191bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000191c0 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000191c4 SW
        S.mem[(S.R3 + (-1732))] = S.R0
        -- 0x000191c8 JAL
        S.R1 = 0x191cc
        S.pc = 0x189c8
        return
end
EsoDoom.AotBlockInsnCounts[0x191ac] = 8

EsoDoom.AotBlocks[0x191b8] = function(S)
        -- 0x000191b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000191bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000191c0 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000191c4 SW
        S.mem[(S.R3 + (-1732))] = S.R0
        -- 0x000191c8 JAL
        S.R1 = 0x191cc
        S.pc = 0x189c8
        return
end
EsoDoom.AotBlockInsnCounts[0x191b8] = 5

EsoDoom.AotBlocks[0x191cc] = function(S)
        -- 0x000191cc SW
        S.mem[(S.R3 + (-1732))] = S.R8
        -- 0x000191d0 JAL
        S.R1 = 0x191d4
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x191cc] = 2

EsoDoom.AotBlocks[0x191d4] = function(S)
        -- 0x000191d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000191d8 SW
        S.mem[(S.R3 + (-816))] = S.R8
        -- 0x000191dc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000191e0 SW
        S.mem[(S.R3 + (-760))] = S.R10
        -- 0x000191e4 SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x000191e8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000191ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000191f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x191d4] = 8

EsoDoom.AotBlocks[0x191e0] = function(S)
        -- 0x000191e0 SW
        S.mem[(S.R3 + (-760))] = S.R10
        -- 0x000191e4 SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x000191e8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000191ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000191f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x191e0] = 5

EsoDoom.AotBlocks[0x191f4] = function(S)
        -- 0x000191f4 LUI
        S.R10 = 0x67000
        -- 0x000191f8 ADDI
        S.R10 = BitAnd((S.R10 + (-1312)), 0xFFFFFFFF)
        -- 0x000191fc JAL
        S.R1 = 0x19200
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x191f4] = 3

EsoDoom.AotBlocks[0x19200] = function(S)
        -- 0x00019200 ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00019204 JAL
        S.pc = 0x1910c
        return
end
EsoDoom.AotBlockInsnCounts[0x19200] = 2

EsoDoom.AotBlocks[0x19208] = function(S)
        -- 0x00019208 SW
        S.mem[(S.R3 + (-808))] = S.R0
        -- 0x0001920c JAL
        S.pc = 0x19120
        return
end
EsoDoom.AotBlockInsnCounts[0x19208] = 2

EsoDoom.AotBlocks[0x19210] = function(S)
        -- 0x00019210 LUI
        S.R10 = 0x65000
        -- 0x00019214 ADDI
        S.R10 = BitAnd((S.R10 + (-1832)), 0xFFFFFFFF)
        -- 0x00019218 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0001921c JAL
        S.R1 = 0x19220
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x19210] = 4

EsoDoom.AotBlocks[0x19220] = function(S)
        -- 0x00019220 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019224 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x191ac else S.pc = 0x19228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19220] = 2

EsoDoom.AotBlocks[0x19228] = function(S)
        -- 0x00019228 LUI
        S.R10 = 0x67000
        -- 0x0001922c ADDI
        S.R10 = BitAnd((S.R10 + (-1020)), 0xFFFFFFFF)
        -- 0x00019230 JAL
        S.R1 = 0x19234
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x19228] = 3

EsoDoom.AotBlocks[0x19234] = function(S)
        -- 0x00019234 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019238 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x191ac else S.pc = 0x1923c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19234] = 2

EsoDoom.AotBlocks[0x1923c] = function(S)
        -- 0x0001923c JAL
        S.pc = 0x191b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1923c] = 1

EsoDoom.AotBlocks[0x19240] = function(S)
        -- 0x00019240 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00019244 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019248 BEQ
        if S.R15 == S.R14 then S.pc = 0x192e8 else S.pc = 0x1924c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19240] = 3

EsoDoom.AotBlocks[0x1924c] = function(S)
        -- 0x0001924c BLTU
        if S.R14 < S.R15 then S.pc = 0x1927c else S.pc = 0x19250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1924c] = 1

EsoDoom.AotBlocks[0x19250] = function(S)
        -- 0x00019250 BEQ
        if S.R15 == S.R0 then S.pc = 0x192c0 else S.pc = 0x19254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19250] = 1

EsoDoom.AotBlocks[0x19254] = function(S)
        -- 0x00019254 ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x00019258 JAL
        S.pc = 0x19288
        return
end
EsoDoom.AotBlockInsnCounts[0x19254] = 2

EsoDoom.AotBlocks[0x1925c] = function(S)
        -- 0x0001925c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019260 BNE
        if S.R15 ~= S.R14 then S.pc = 0x19274 else S.pc = 0x19264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1925c] = 2

EsoDoom.AotBlocks[0x19264] = function(S)
        -- 0x00019264 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00019268 JAL
        S.pc = 0x1910c
        return
end
EsoDoom.AotBlockInsnCounts[0x19264] = 2

EsoDoom.AotBlocks[0x1926c] = function(S)
        -- 0x0001926c ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x00019270 JAL
        S.pc = 0x1910c
        return
end
EsoDoom.AotBlockInsnCounts[0x1926c] = 2

EsoDoom.AotBlocks[0x19274] = function(S)
        -- 0x00019274 ADDI
        S.R15 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00019278 JAL
        S.pc = 0x1910c
        return
end
EsoDoom.AotBlockInsnCounts[0x19274] = 2

EsoDoom.AotBlocks[0x1927c] = function(S)
        -- 0x0001927c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019280 BNE
        if S.R15 ~= S.R14 then S.pc = 0x19334 else S.pc = 0x19284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1927c] = 2

EsoDoom.AotBlocks[0x19284] = function(S)
        -- 0x00019284 ADDI
        S.R17 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00019288 ADDI
        S.R15 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x0001928c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00019290 BLTU
        if S.R14 < S.R15 then S.pc = 0x192d4 else S.pc = 0x19294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19284] = 4

EsoDoom.AotBlocks[0x19288] = function(S)
        -- 0x00019288 ADDI
        S.R15 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x0001928c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00019290 BLTU
        if S.R14 < S.R15 then S.pc = 0x192d4 else S.pc = 0x19294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19288] = 3

EsoDoom.AotBlocks[0x19294] = function(S)
        -- 0x00019294 LUI
        S.R14 = 0x6b000
        -- 0x00019298 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001929c ADDI
        S.R14 = BitAnd((S.R14 + (-480)), 0xFFFFFFFF)
        -- 0x000192a0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000192a4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000192a8 LUI
        S.R10 = 0x67000
        -- 0x000192ac ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000192b0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000192b4 ADDI
        S.R10 = BitAnd((S.R10 + (-1240)), 0xFFFFFFFF)
        -- 0x000192b8 JAL
        S.R1 = 0x192bc
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x19294] = 10

EsoDoom.AotBlocks[0x192a8] = function(S)
        -- 0x000192a8 LUI
        S.R10 = 0x67000
        -- 0x000192ac ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000192b0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000192b4 ADDI
        S.R10 = BitAnd((S.R10 + (-1240)), 0xFFFFFFFF)
        -- 0x000192b8 JAL
        S.R1 = 0x192bc
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x192a8] = 5

EsoDoom.AotBlocks[0x192bc] = function(S)
        -- 0x000192bc JAL
        S.pc = 0x19120
        return
end
EsoDoom.AotBlockInsnCounts[0x192bc] = 1

EsoDoom.AotBlocks[0x192c0] = function(S)
        -- 0x000192c0 LUI
        S.R10 = 0x67000
        -- 0x000192c4 ADDI
        S.R10 = BitAnd((S.R10 + (-1312)), 0xFFFFFFFF)
        -- 0x000192c8 JAL
        S.R1 = 0x192cc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x192c0] = 3

EsoDoom.AotBlocks[0x192cc] = function(S)
        -- 0x000192cc ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x000192d0 JAL
        S.pc = 0x19288
        return
end
EsoDoom.AotBlockInsnCounts[0x192cc] = 2

EsoDoom.AotBlocks[0x192d4] = function(S)
        -- 0x000192d4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000192d8 BLTU
        if S.R15 < S.R9 then S.pc = 0x192f0 else S.pc = 0x192dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x192d4] = 2

EsoDoom.AotBlocks[0x192dc] = function(S)
        -- 0x000192dc LUI
        S.R13 = 0x67000
        -- 0x000192e0 ADDI
        S.R13 = BitAnd((S.R13 + (-1272)), 0xFFFFFFFF)
        -- 0x000192e4 JAL
        S.pc = 0x192a8
        return
end
EsoDoom.AotBlockInsnCounts[0x192dc] = 3

EsoDoom.AotBlocks[0x192e8] = function(S)
        -- 0x000192e8 ADDI
        S.R17 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x000192ec JAL
        S.pc = 0x19288
        return
end
EsoDoom.AotBlockInsnCounts[0x192e8] = 2

EsoDoom.AotBlocks[0x192f0] = function(S)
        -- 0x000192f0 LUI
        S.R13 = 0x51eb8000
        -- 0x000192f4 ADDI
        S.R13 = BitAnd((S.R13 + (1311)), 0xFFFFFFFF)
        -- 0x000192f8 MULHU
        S.R13 = math.floor((S.R9 * S.R13) / 0x100000000)
        -- 0x000192fc ADDI
        S.R14 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00019300 LUI
        S.R8 = 0x497000
        -- 0x00019304 LUI
        S.R12 = 0x67000
        -- 0x00019308 ADDI
        S.R12 = BitAnd((S.R12 + (-1256)), 0xFFFFFFFF)
        -- 0x0001930c ADDI
        S.R10 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x00019310 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00019314 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00019318 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x0001931c MUL
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00019320 SUB
        S.R14 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x00019324 JAL
        S.R1 = 0x19328
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x192f0] = 14

EsoDoom.AotBlocks[0x19328] = function(S)
        -- 0x00019328 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001932c ADDI
        S.R13 = BitAnd((S.R8 + (1540)), 0xFFFFFFFF)
        -- 0x00019330 JAL
        S.pc = 0x192a8
        return
end
EsoDoom.AotBlockInsnCounts[0x19328] = 3

EsoDoom.AotBlocks[0x19334] = function(S)
        -- 0x00019334 ADDI
        S.R17 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x00019338 JAL
        S.pc = 0x19288
        return
end
EsoDoom.AotBlockInsnCounts[0x19334] = 2

EsoDoom.AotBlocks[0x1933c] = function(S)
        -- 0x0001933c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00019340 LUI
        S.R15 = 0x67000
        -- 0x00019344 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00019348 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001934c ADDI
        S.R10 = BitAnd((S.R15 + (-1008)), 0xFFFFFFFF)
        -- 0x00019350 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00019354 JAL
        S.R1 = 0x19358
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x1933c] = 7

EsoDoom.AotBlocks[0x19358] = function(S)
        -- 0x00019358 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001935c SW
        S.mem[(S.R3 + (-924))] = S.R8
        -- 0x00019360 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019364 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019368 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001936c SW
        S.mem[(S.R3 + (-756))] = S.R10
        -- 0x00019370 SW
        S.mem[(S.R3 + (-752))] = S.R15
        -- 0x00019374 SW
        S.mem[(S.R3 + (-1108))] = S.R15
        -- 0x00019378 SW
        S.mem[(S.R3 + (-708))] = S.R13
        -- 0x0001937c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00019380 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19358] = 11

EsoDoom.AotBlocks[0x19384] = function(S)
        -- 0x00019384 LW
        S.R14 = S.mem[(S.R3 + (-752))] or 0
        -- 0x00019388 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001938c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00019390 BNE
        if S.R14 ~= S.R0 then S.pc = 0x193b4 else S.pc = 0x19394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19384] = 4

EsoDoom.AotBlocks[0x19394] = function(S)
        -- 0x00019394 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00019398 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1940c else S.pc = 0x1939c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19394] = 2

EsoDoom.AotBlocks[0x1939c] = function(S)
        -- 0x0001939c LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x000193a0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19470 else S.pc = 0x193a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1939c] = 2

EsoDoom.AotBlocks[0x193a4] = function(S)
        -- 0x000193a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000193a8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000193ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000193b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x193a4] = 4

EsoDoom.AotBlocks[0x193b4] = function(S)
        -- 0x000193b4 JAL
        S.R1 = 0x193b8
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x193b4] = 1

EsoDoom.AotBlocks[0x193b8] = function(S)
        -- 0x000193b8 SW
        S.mem[(S.R3 + (-752))] = S.R0
        -- 0x000193bc LW
        S.R11 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000193c0 FLW
        S.fpu.flw(14, S.R3 + (-1832))
        -- 0x000193c4 OP_FP
        S.fpu.op_fp(15, 7, 11, 0, 104)
        -- 0x000193c8 LW
        S.R14 = S.mem[(S.R3 + (-760))] or 0
        -- 0x000193cc OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 8)
        -- 0x000193d0 LUI
        S.R15 = 0x67000
        -- 0x000193d4 SUB
        S.R12 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000193d8 OP_FP
        S.fpu.op_fp(14, 7, 12, 0, 104)
        -- 0x000193dc ADDI
        S.R10 = BitAnd((S.R15 + (-1000)), 0xFFFFFFFF)
        -- 0x000193e0 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 12)
        -- 0x000193e4 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x000193e8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000193ec OP_FP
        S.fpu.op_fp(15, 0, 15, 0, 33)
        -- 0x000193f0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x000193f4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000193f8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000193fc JAL
        S.R1 = 0x19400
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x193b8] = 18

EsoDoom.AotBlocks[0x193ec] = function(S)
        -- 0x000193ec OP_FP
        S.fpu.op_fp(15, 0, 15, 0, 33)
        -- 0x000193f0 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x000193f4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000193f8 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000193fc JAL
        S.R1 = 0x19400
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x193ec] = 5

EsoDoom.AotBlocks[0x19400] = function(S)
        -- 0x00019400 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019404 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00019408 BEQ
        if S.R15 == S.R0 then S.pc = 0x1939c else S.pc = 0x1940c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19400] = 3

EsoDoom.AotBlocks[0x19408] = function(S)
        -- 0x00019408 BEQ
        if S.R15 == S.R0 then S.pc = 0x1939c else S.pc = 0x1940c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19408] = 1

EsoDoom.AotBlocks[0x1940c] = function(S)
        -- 0x0001940c LW
        S.R10 = S.mem[(S.R3 + (-924))] or 0
        -- 0x00019410 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00019414 JAL
        S.R1 = 0x19418
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x1940c] = 3

EsoDoom.AotBlocks[0x19418] = function(S)
        -- 0x00019418 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001941c LUI
        S.R15 = 0x498000
        -- 0x00019420 LW
        S.R14 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00019424 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00019428 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x0001942c SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00019430 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00019434 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00019438 SW
        S.mem[(S.R3 + (-820))] = S.R0
        -- 0x0001943c SW
        S.mem[(S.R3 + (-772))] = S.R0
        -- 0x00019440 SW
        S.mem[(S.R3 + (-768))] = S.R0
        -- 0x00019444 SW
        S.mem[(S.R3 + (-1020))] = S.R0
        -- 0x00019448 SW
        S.mem[(S.R3 + (-1024))] = S.R0
        -- 0x0001944c SW
        S.mem[(S.R3 + (-1016))] = S.R0
        -- 0x00019450 SW
        S.mem[(S.R3 + (-776))] = S.R0
        -- 0x00019454 BEQ
        if S.R14 == S.R0 then S.pc = 0x194cc else S.pc = 0x19458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19418] = 16

EsoDoom.AotBlocks[0x19458] = function(S)
        -- 0x00019458 JAL
        S.R1 = 0x1945c
        S.pc = 0x1bb40
        return
end
EsoDoom.AotBlockInsnCounts[0x19458] = 1

EsoDoom.AotBlocks[0x1945c] = function(S)
        -- 0x0001945c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019460 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019464 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00019468 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001946c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1945c] = 5

EsoDoom.AotBlocks[0x19460] = function(S)
        -- 0x00019460 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019464 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00019468 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001946c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19460] = 4

EsoDoom.AotBlocks[0x19470] = function(S)
        -- 0x00019470 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019474 ADDI
        S.R11 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x00019478 ADDI
        S.R10 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001947c SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x00019480 SB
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
        -- 0x00019484 LW
        S.R11 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00019488 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001948c LW
        S.R10 = S.mem[(S.R3 + (-800))] or 0
        -- 0x00019490 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00019494 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00019498 JAL
        S.R1 = 0x1949c
        S.pc = 0x1f258
        return
end
EsoDoom.AotBlockInsnCounts[0x19470] = 11

EsoDoom.AotBlocks[0x1948c] = function(S)
        -- 0x0001948c LW
        S.R10 = S.mem[(S.R3 + (-800))] or 0
        -- 0x00019490 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00019494 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00019498 JAL
        S.R1 = 0x1949c
        S.pc = 0x1f258
        return
end
EsoDoom.AotBlockInsnCounts[0x1948c] = 4

EsoDoom.AotBlocks[0x1949c] = function(S)
        -- 0x0001949c LW
        S.R10 = S.mem[(S.R3 + (-824))] or 0
        -- 0x000194a0 JAL
        S.R1 = 0x194a4
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x1949c] = 2

EsoDoom.AotBlocks[0x194a4] = function(S)
        -- 0x000194a4 LW
        S.R11 = S.mem[(S.R3 + (-800))] or 0
        -- 0x000194a8 LUI
        S.R10 = 0x67000
        -- 0x000194ac ADDI
        S.R10 = BitAnd((S.R10 + (-956)), 0xFFFFFFFF)
        -- 0x000194b0 SW
        S.mem[(S.R3 + (-804))] = S.R0
        -- 0x000194b4 JAL
        S.R1 = 0x194b8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x194a4] = 5

EsoDoom.AotBlocks[0x194b8] = function(S)
        -- 0x000194b8 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000194bc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000194c0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000194c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000194c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x194b8] = 5

EsoDoom.AotBlocks[0x194cc] = function(S)
        -- 0x000194cc JAL
        S.R1 = 0x194d0
        S.pc = 0x13b04
        return
end
EsoDoom.AotBlockInsnCounts[0x194cc] = 1

EsoDoom.AotBlocks[0x194d0] = function(S)
        -- 0x000194d0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000194d4 JAL
        S.pc = 0x19460
        return
end
EsoDoom.AotBlockInsnCounts[0x194d0] = 2

EsoDoom.AotBlocks[0x194d8] = function(S)
        -- 0x000194d8 LW
        S.R15 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000194dc ADDI
        S.R13 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x000194e0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000194e4 BEQ
        if S.R12 == S.R13 then S.pc = 0x1956c else S.pc = 0x194e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x194d8] = 4

EsoDoom.AotBlocks[0x194e8] = function(S)
        -- 0x000194e8 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000194ec SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x000194f0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000194f4 ADDI
        S.R13 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000194f8 SB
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
        -- 0x000194fc SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019500 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019504 ADDI
        S.R13 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00019508 SB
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
        -- 0x0001950c LW
        S.R12 = S.mem[(S.R3 + (-808))] or 0
        -- 0x00019510 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019514 BNE
        if S.R12 ~= S.R0 then S.pc = 0x19538 else S.pc = 0x19518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x194e8] = 12

EsoDoom.AotBlocks[0x19518] = function(S)
        -- 0x00019518 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001951c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019520 SH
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
        -- 0x00019524 ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019528 SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x0001952c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019530 SB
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
        -- 0x00019534 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19518] = 8

EsoDoom.AotBlocks[0x19538] = function(S)
        -- 0x00019538 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001953c ADDI
        S.R13 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00019540 SH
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
        -- 0x00019544 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019548 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001954c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019550 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00019554 SH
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
        -- 0x00019558 ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001955c SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x00019560 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019564 SB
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
        -- 0x00019568 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19538] = 13

EsoDoom.AotBlocks[0x1954c] = function(S)
        -- 0x0001954c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019550 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00019554 SH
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
        -- 0x00019558 ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001955c SW
        S.mem[(S.R3 + (-828))] = S.R15
        -- 0x00019560 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019564 SB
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
        -- 0x00019568 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1954c] = 8

EsoDoom.AotBlocks[0x1956c] = function(S)
        -- 0x0001956c JAL
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x1956c] = 1

EsoDoom.AotBlocks[0x19570] = function(S)
        -- 0x00019570 LW
        S.R14 = S.mem[(S.R3 + (-1496))] or 0
        -- 0x00019574 LUI
        S.R15 = 0x498000
        -- 0x00019578 ADDI
        S.R15 = BitAnd((S.R15 + (-1924)), 0xFFFFFFFF)
        -- 0x0001957c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00019580 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00019584 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00019588 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001958c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00019590 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019594 BNE
        if S.R15 ~= S.R0 then S.pc = 0x196b4 else S.pc = 0x19598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19570] = 10

EsoDoom.AotBlocks[0x19598] = function(S)
        -- 0x00019598 LW
        S.R13 = S.mem[(S.R3 + (-828))] or 0
        -- 0x0001959c LB
        do local a = S.R14 + (0); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R12 = v end
        -- 0x000195a0 ADDI
        S.R10 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000195a4 SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x000195a8 SB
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
        -- 0x000195ac LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000195b0 LB
        do local a = S.R14 + (1); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R10 = v end
        -- 0x000195b4 ADDI
        S.R16 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000195b8 SW
        S.mem[(S.R3 + (-828))] = S.R16
        -- 0x000195bc SB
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
        -- 0x000195c0 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000195c4 LW
        S.R16 = S.mem[(S.R3 + (-808))] or 0
        -- 0x000195c8 LH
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
        -- 0x000195cc ADDI
        S.R10 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000195d0 SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x000195d4 BEQ
        if S.R16 == S.R0 then S.pc = 0x1969c else S.pc = 0x195d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19598] = 16

EsoDoom.AotBlocks[0x195d8] = function(S)
        -- 0x000195d8 SB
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
        -- 0x000195dc LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000195e0 LB
        do local a = S.R14 + (3); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R11 = v end
        -- 0x000195e4 ADDI
        S.R10 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000195e8 SW
        S.mem[(S.R3 + (-828))] = S.R10
        -- 0x000195ec SB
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
        -- 0x000195f0 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000195f4 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000195f8 SB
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
        -- 0x000195fc LW
        S.R10 = S.mem[(S.R3 + (-832))] or 0
        -- 0x00019600 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019604 ADDI
        S.R12 = BitAnd((S.R10 + (-16)), 0xFFFFFFFF)
        -- 0x00019608 BGEU
        if S.R12 >= S.R13 then S.pc = 0x1968c else S.pc = 0x1960c end
        return
end
EsoDoom.AotBlockInsnCounts[0x195d8] = 13

EsoDoom.AotBlocks[0x195f0] = function(S)
        -- 0x000195f0 LW
        S.R12 = S.mem[(S.R3 + (-828))] or 0
        -- 0x000195f4 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000195f8 SB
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
        -- 0x000195fc LW
        S.R10 = S.mem[(S.R3 + (-832))] or 0
        -- 0x00019600 SW
        S.mem[(S.R3 + (-828))] = S.R13
        -- 0x00019604 ADDI
        S.R12 = BitAnd((S.R10 + (-16)), 0xFFFFFFFF)
        -- 0x00019608 BGEU
        if S.R12 >= S.R13 then S.pc = 0x1968c else S.pc = 0x1960c end
        return
end
EsoDoom.AotBlockInsnCounts[0x195f0] = 7

EsoDoom.AotBlocks[0x1960c] = function(S)
        -- 0x0001960c LW
        S.R13 = S.mem[(S.R3 + (-1756))] or 0
        -- 0x00019610 BNE
        if S.R13 ~= S.R0 then S.pc = 0x196a8 else S.pc = 0x19614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1960c] = 2

EsoDoom.AotBlocks[0x19614] = function(S)
        -- 0x00019614 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00019618 LW
        S.R13 = S.mem[(S.R3 + (-824))] or 0
        -- 0x0001961c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019620 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019624 SUB
        S.R13 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00019628 SLLI
        S.R6 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0001962c ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00019630 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00019634 SW
        S.mem[(S.R2 + (8))] = S.R6
        -- 0x00019638 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0001963c JAL
        S.R1 = 0x19640
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x19614] = 11

EsoDoom.AotBlocks[0x19640] = function(S)
        -- 0x00019640 LW
        S.R11 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00019644 LW
        S.R16 = S.mem[(S.R3 + (-828))] or 0
        -- 0x00019648 LW
        S.R12 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001964c SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x00019650 SUB
        S.R16 = BitAnd((S.R16 - S.R11), 0xFFFFFFFF)
        -- 0x00019654 ADD
        S.R16 = BitAnd((S.R10 + S.R16), 0xFFFFFFFF)
        -- 0x00019658 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0001965c JAL
        S.R1 = 0x19660
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x19640] = 8

EsoDoom.AotBlocks[0x19660] = function(S)
        -- 0x00019660 LW
        S.R10 = S.mem[(S.R3 + (-824))] or 0
        -- 0x00019664 JAL
        S.R1 = 0x19668
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x19660] = 2

EsoDoom.AotBlocks[0x19668] = function(S)
        -- 0x00019668 LW
        S.R28 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001966c LW
        S.R6 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019670 LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x00019674 SW
        S.mem[(S.R3 + (-824))] = S.R28
        -- 0x00019678 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001967c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019680 ADD
        S.R6 = BitAnd((S.R28 + S.R6), 0xFFFFFFFF)
        -- 0x00019684 SW
        S.mem[(S.R3 + (-832))] = S.R6
        -- 0x00019688 SW
        S.mem[(S.R3 + (-828))] = S.R16
        -- 0x0001968c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019690 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00019694 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019698 JAL
        S.pc = 0x194d8
        return
end
EsoDoom.AotBlockInsnCounts[0x19668] = 13

EsoDoom.AotBlocks[0x1968c] = function(S)
        -- 0x0001968c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019690 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00019694 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00019698 JAL
        S.pc = 0x194d8
        return
end
EsoDoom.AotBlockInsnCounts[0x1968c] = 4

EsoDoom.AotBlocks[0x1969c] = function(S)
        -- 0x0001969c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x000196a0 SB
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
        -- 0x000196a4 JAL
        S.pc = 0x195f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1969c] = 3

EsoDoom.AotBlocks[0x196a8] = function(S)
        -- 0x000196a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000196ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000196b0 JAL
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x196a8] = 3

EsoDoom.AotBlocks[0x196b4] = function(S)
        -- 0x000196b4 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000196b8 JAL
        S.R1 = 0x196bc
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x196b4] = 2

EsoDoom.AotBlocks[0x196bc] = function(S)
        -- 0x000196bc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000196c0 JAL
        S.pc = 0x19598
        return
end
EsoDoom.AotBlockInsnCounts[0x196bc] = 2

EsoDoom.AotBlocks[0x196c4] = function(S)
        -- 0x000196c4 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000196c8 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000196cc LUI
        S.R21 = 0x498000
        -- 0x000196d0 ADDI
        S.R21 = BitAnd((S.R21 + (980)), 0xFFFFFFFF)
        -- 0x000196d4 LW
        S.R15 = S.mem[(S.R21 + (0))] or 0
        -- 0x000196d8 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000196dc SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000196e0 LUI
        S.R22 = 0x498000
        -- 0x000196e4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000196e8 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000196ec SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000196f0 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000196f4 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000196f8 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000196fc SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00019700 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00019704 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00019708 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001970c ADDI
        S.R22 = BitAnd((S.R22 + (-172)), 0xFFFFFFFF)
        -- 0x00019710 BEQ
        if S.R15 == S.R0 then S.pc = 0x19720 else S.pc = 0x19714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x196c4] = 20

EsoDoom.AotBlocks[0x19714] = function(S)
        -- 0x00019714 LW
        S.R14 = S.mem[(S.R22 + (4))] or 0
        -- 0x00019718 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001971c BEQ
        if S.R14 == S.R15 then S.pc = 0x19cc4 else S.pc = 0x19720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19714] = 3

EsoDoom.AotBlocks[0x19720] = function(S)
        -- 0x00019720 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x00019724 BEQ
        if S.R15 == S.R0 then S.pc = 0x19734 else S.pc = 0x19728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19720] = 2

EsoDoom.AotBlocks[0x19728] = function(S)
        -- 0x00019728 LW
        S.R14 = S.mem[(S.R22 + (292))] or 0
        -- 0x0001972c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019730 BEQ
        if S.R14 == S.R15 then S.pc = 0x19ca4 else S.pc = 0x19734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19728] = 3

EsoDoom.AotBlocks[0x19734] = function(S)
        -- 0x00019734 LW
        S.R15 = S.mem[(S.R21 + (8))] or 0
        -- 0x00019738 BEQ
        if S.R15 == S.R0 then S.pc = 0x19748 else S.pc = 0x1973c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19734] = 2

EsoDoom.AotBlocks[0x1973c] = function(S)
        -- 0x0001973c LW
        S.R10 = S.mem[(S.R22 + (580))] or 0
        -- 0x00019740 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019744 BEQ
        if S.R10 == S.R15 then S.pc = 0x19cb0 else S.pc = 0x19748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1973c] = 3

EsoDoom.AotBlocks[0x19748] = function(S)
        -- 0x00019748 LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x0001974c BEQ
        if S.R15 == S.R0 then S.pc = 0x1975c else S.pc = 0x19750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19748] = 2

EsoDoom.AotBlocks[0x19750] = function(S)
        -- 0x00019750 LW
        S.R14 = S.mem[(S.R22 + (868))] or 0
        -- 0x00019754 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019758 BEQ
        if S.R14 == S.R15 then S.pc = 0x19cb8 else S.pc = 0x1975c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19750] = 3

EsoDoom.AotBlocks[0x1975c] = function(S)
        -- 0x0001975c LW
        S.R15 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00019760 BEQ
        if S.R15 == S.R0 then S.pc = 0x19908 else S.pc = 0x19764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1975c] = 2

EsoDoom.AotBlocks[0x19764] = function(S)
        -- 0x00019764 LUI
        S.R18 = 0x6b000
        -- 0x00019768 ADDI
        S.R18 = BitAnd((S.R18 + (-516)), 0xFFFFFFFF)
        -- 0x0001976c ADDI
        S.R9 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00019770 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019774 ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00019778 BEQ
        if S.R15 == S.R9 then S.pc = 0x19970 else S.pc = 0x1977c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19764] = 6

EsoDoom.AotBlocks[0x19778] = function(S)
        -- 0x00019778 BEQ
        if S.R15 == S.R9 then S.pc = 0x19970 else S.pc = 0x1977c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19778] = 1

EsoDoom.AotBlocks[0x1977c] = function(S)
        -- 0x0001977c BEQ
        if S.R15 == S.R19 then S.pc = 0x19984 else S.pc = 0x19780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1977c] = 1

EsoDoom.AotBlocks[0x19780] = function(S)
        -- 0x00019780 BLTU
        if S.R20 < S.R15 then S.pc = 0x19d8c else S.pc = 0x19784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19780] = 1

EsoDoom.AotBlocks[0x19784] = function(S)
        -- 0x00019784 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00019788 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0001978c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00019790 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19784] = 4

EsoDoom.AotBlocks[0x19794] = function(S)
        -- 0x00019794 LUI
        S.R15 = 0x498000
        -- 0x00019798 LW
        S.R15 = S.mem[(S.R15 + (-376))] or 0
        -- 0x0001979c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000197a0 SW
        S.mem[(S.R3 + (-728))] = S.R15
        -- 0x000197a4 SW
        S.mem[(S.R3 + (-712))] = S.R0
        -- 0x000197a8 JAL
        S.R1 = 0x197ac
        S.pc = 0x171dc
        return
end
EsoDoom.AotBlockInsnCounts[0x19794] = 6

EsoDoom.AotBlocks[0x197ac] = function(S)
        -- 0x000197ac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000197b0 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000197b4 SW
        S.mem[(S.R3 + (-764))] = S.R14
        -- 0x000197b8 LW
        S.R14 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000197bc LW
        S.R18 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000197c0 LUI
        S.R15 = 0x80000000
        -- 0x000197c4 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x000197c8 DIV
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
        -- 0x000197cc ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000197d0 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R15)
        -- 0x000197d4 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x197e4 else S.pc = 0x197d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x197ac] = 11

EsoDoom.AotBlocks[0x197b8] = function(S)
        -- 0x000197b8 LW
        S.R14 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000197bc LW
        S.R18 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000197c0 LUI
        S.R15 = 0x80000000
        -- 0x000197c4 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x000197c8 DIV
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
        -- 0x000197cc ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000197d0 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R15)
        -- 0x000197d4 BGE
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x197e4 else S.pc = 0x197d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x197b8] = 8

EsoDoom.AotBlocks[0x197d8] = function(S)
        -- 0x000197d8 ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x000197dc ORI
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, 0xffffff80), 0xFFFFFFFF)
        -- 0x000197e0 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000197e4 LUI
        S.R15 = 0x498000
        -- 0x000197e8 ADDI
        S.R15 = BitAnd((S.R15 + (-900)), 0xFFFFFFFF)
        -- 0x000197ec LUI
        S.R16 = 0x485000
        -- 0x000197f0 LUI
        S.R14 = 0x498000
        -- 0x000197f4 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000197f8 ADDI
        S.R25 = BitAnd((S.R16 + (-1828)), 0xFFFFFFFF)
        -- 0x000197fc ADDI
        S.R24 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x00019800 ADDI
        S.R20 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x00019804 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019808 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001980c LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x00019810 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1998c else S.pc = 0x19814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x197d8] = 15

EsoDoom.AotBlocks[0x197e4] = function(S)
        -- 0x000197e4 LUI
        S.R15 = 0x498000
        -- 0x000197e8 ADDI
        S.R15 = BitAnd((S.R15 + (-900)), 0xFFFFFFFF)
        -- 0x000197ec LUI
        S.R16 = 0x485000
        -- 0x000197f0 LUI
        S.R14 = 0x498000
        -- 0x000197f4 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000197f8 ADDI
        S.R25 = BitAnd((S.R16 + (-1828)), 0xFFFFFFFF)
        -- 0x000197fc ADDI
        S.R24 = BitAnd((S.R14 + (-188)), 0xFFFFFFFF)
        -- 0x00019800 ADDI
        S.R20 = BitAnd((S.R22 + (8)), 0xFFFFFFFF)
        -- 0x00019804 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019808 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001980c LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x00019810 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1998c else S.pc = 0x19814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x197e4] = 12

EsoDoom.AotBlocks[0x1980c] = function(S)
        -- 0x0001980c LW
        S.R13 = S.mem[(S.R26 + (0))] or 0
        -- 0x00019810 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1998c else S.pc = 0x19814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1980c] = 2

EsoDoom.AotBlocks[0x19814] = function(S)
        -- 0x00019814 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00019818 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x0001981c ADDI
        S.R18 = BitAnd((S.R18 + (128)), 0xFFFFFFFF)
        -- 0x00019820 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00019824 ADDI
        S.R24 = BitAnd((S.R24 + (4)), 0xFFFFFFFF)
        -- 0x00019828 ADDI
        S.R20 = BitAnd((S.R20 + (288)), 0xFFFFFFFF)
        -- 0x0001982c BNE
        if S.R19 ~= S.R23 then S.pc = 0x1980c else S.pc = 0x19830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19814] = 7

EsoDoom.AotBlocks[0x19830] = function(S)
        -- 0x00019830 LW
        S.R15 = S.mem[(S.R21 + (0))] or 0
        -- 0x00019834 BEQ
        if S.R15 == S.R0 then S.pc = 0x19848 else S.pc = 0x19838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19830] = 2

EsoDoom.AotBlocks[0x19838] = function(S)
        -- 0x00019838 LBU
        do local a = S.R22 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001983c SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x00019840 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00019844 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19b88 else S.pc = 0x19848 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19838] = 4

EsoDoom.AotBlocks[0x19848] = function(S)
        -- 0x00019848 LW
        S.R15 = S.mem[(S.R21 + (4))] or 0
        -- 0x0001984c BEQ
        if S.R15 == S.R0 then S.pc = 0x19860 else S.pc = 0x19850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19848] = 2

EsoDoom.AotBlocks[0x19850] = function(S)
        -- 0x00019850 LBU
        do local a = S.R22 + (301); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019854 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x00019858 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x0001985c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19b4c else S.pc = 0x19860 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19850] = 4

EsoDoom.AotBlocks[0x19860] = function(S)
        -- 0x00019860 LW
        S.R15 = S.mem[(S.R21 + (8))] or 0
        -- 0x00019864 BEQ
        if S.R15 == S.R0 then S.pc = 0x19878 else S.pc = 0x19868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19860] = 2

EsoDoom.AotBlocks[0x19868] = function(S)
        -- 0x00019868 LBU
        do local a = S.R22 + (589); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001986c SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x00019870 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00019874 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19b10 else S.pc = 0x19878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19868] = 4

EsoDoom.AotBlocks[0x19878] = function(S)
        -- 0x00019878 LW
        S.R15 = S.mem[(S.R21 + (12))] or 0
        -- 0x0001987c BEQ
        if S.R15 == S.R0 then S.pc = 0x19890 else S.pc = 0x19880 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19878] = 2

EsoDoom.AotBlocks[0x19880] = function(S)
        -- 0x00019880 LBU
        do local a = S.R22 + (877); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019884 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x00019888 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x0001988c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19ad4 else S.pc = 0x19890 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19880] = 4

EsoDoom.AotBlocks[0x19890] = function(S)
        -- 0x00019890 LW
        S.R15 = S.mem[(S.R3 + (-704))] or 0
        -- 0x00019894 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019898 BEQ
        if S.R15 == S.R14 then S.pc = 0x19be0 else S.pc = 0x1989c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19890] = 3

EsoDoom.AotBlocks[0x1989c] = function(S)
        -- 0x0001989c LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000198a0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000198a4 SW
        S.mem[(S.R3 + (-704))] = S.R15
        -- 0x000198a8 BEQ
        if S.R15 == S.R14 then S.pc = 0x19c60 else S.pc = 0x198ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1989c] = 4

EsoDoom.AotBlocks[0x198ac] = function(S)
        -- 0x000198ac BLTU
        if S.R14 < S.R15 then S.pc = 0x19a34 else S.pc = 0x198b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x198ac] = 1

EsoDoom.AotBlocks[0x198b0] = function(S)
        -- 0x000198b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x19be8 else S.pc = 0x198b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x198b0] = 1

EsoDoom.AotBlocks[0x198b4] = function(S)
        -- 0x000198b4 JAL
        S.R1 = 0x198b8
        S.pc = 0x39040
        return
end
EsoDoom.AotBlockInsnCounts[0x198b4] = 1

EsoDoom.AotBlocks[0x198b8] = function(S)
        -- 0x000198b8 JAL
        S.R1 = 0x198bc
        S.pc = 0x430ec
        return
end
EsoDoom.AotBlockInsnCounts[0x198b8] = 1

EsoDoom.AotBlocks[0x198bc] = function(S)
        -- 0x000198bc JAL
        S.R1 = 0x198c0
        S.pc = 0x110d4
        return
end
EsoDoom.AotBlockInsnCounts[0x198bc] = 1

EsoDoom.AotBlocks[0x198c0] = function(S)
        -- 0x000198c0 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000198c4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000198c8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000198cc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000198d0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000198d4 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000198d8 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000198dc LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x000198e0 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x000198e4 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x000198e8 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x000198ec LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x000198f0 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x000198f4 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000198f8 JAL
        S.pc = 0x1ada0
        return
end
EsoDoom.AotBlockInsnCounts[0x198c0] = 15

EsoDoom.AotBlocks[0x198fc] = function(S)
        -- 0x000198fc JAL
        S.R1 = 0x19900
        S.pc = 0x15178
        return
end
EsoDoom.AotBlockInsnCounts[0x198fc] = 1

EsoDoom.AotBlocks[0x19900] = function(S)
        -- 0x00019900 LW
        S.R15 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00019904 BNE
        if S.R15 ~= S.R0 then S.pc = 0x19778 else S.pc = 0x19908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19900] = 2

EsoDoom.AotBlocks[0x19908] = function(S)
        -- 0x00019908 JAL
        S.pc = 0x197b8
        return
end
EsoDoom.AotBlockInsnCounts[0x19908] = 1

EsoDoom.AotBlocks[0x1990c] = function(S)
        -- 0x0001990c JAL
        S.R1 = 0x19910
        S.pc = 0x180ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1990c] = 1

EsoDoom.AotBlocks[0x19910] = function(S)
        -- 0x00019910 JAL
        S.pc = 0x19900
        return
end
EsoDoom.AotBlockInsnCounts[0x19910] = 1

EsoDoom.AotBlocks[0x19914] = function(S)
        -- 0x00019914 JAL
        S.R1 = 0x19918
        S.pc = 0x190c4
        return
end
EsoDoom.AotBlockInsnCounts[0x19914] = 1

EsoDoom.AotBlocks[0x19918] = function(S)
        -- 0x00019918 JAL
        S.pc = 0x19900
        return
end
EsoDoom.AotBlockInsnCounts[0x19918] = 1

EsoDoom.AotBlocks[0x1991c] = function(S)
        -- 0x0001991c JAL
        S.R1 = 0x19920
        S.pc = 0x187f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1991c] = 1

EsoDoom.AotBlocks[0x19920] = function(S)
        -- 0x00019920 JAL
        S.pc = 0x19900
        return
end
EsoDoom.AotBlockInsnCounts[0x19920] = 1

EsoDoom.AotBlocks[0x19924] = function(S)
        -- 0x00019924 JAL
        S.R1 = 0x19928
        S.pc = 0x18d20
        return
end
EsoDoom.AotBlockInsnCounts[0x19924] = 1

EsoDoom.AotBlocks[0x19928] = function(S)
        -- 0x00019928 JAL
        S.pc = 0x19900
        return
end
EsoDoom.AotBlockInsnCounts[0x19928] = 1

EsoDoom.AotBlocks[0x1992c] = function(S)
        -- 0x0001992c LW
        S.R12 = S.mem[(S.R3 + (-920))] or 0
        -- 0x00019930 LW
        S.R11 = S.mem[(S.R3 + (-916))] or 0
        -- 0x00019934 LW
        S.R10 = S.mem[(S.R3 + (-912))] or 0
        -- 0x00019938 SW
        S.mem[(S.R21 + (12))] = S.R0
        -- 0x0001993c SW
        S.mem[(S.R21 + (8))] = S.R0
        -- 0x00019940 SW
        S.mem[(S.R21 + (4))] = S.R0
        -- 0x00019944 SW
        S.mem[(S.R3 + (-816))] = S.R0
        -- 0x00019948 SW
        S.mem[(S.R3 + (-820))] = S.R0
        -- 0x0001994c SW
        S.mem[(S.R3 + (-772))] = S.R0
        -- 0x00019950 SW
        S.mem[(S.R3 + (-768))] = S.R0
        -- 0x00019954 SW
        S.mem[(S.R3 + (-1020))] = S.R0
        -- 0x00019958 SW
        S.mem[(S.R3 + (-1024))] = S.R0
        -- 0x0001995c SW
        S.mem[(S.R3 + (-1016))] = S.R0
        -- 0x00019960 SW
        S.mem[(S.R3 + (-776))] = S.R0
        -- 0x00019964 JAL
        S.R1 = 0x19968
        S.pc = 0x189c8
        return
end
EsoDoom.AotBlockInsnCounts[0x1992c] = 15

EsoDoom.AotBlocks[0x19968] = function(S)
        -- 0x00019968 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x0001996c JAL
        S.pc = 0x197b8
        return
end
EsoDoom.AotBlockInsnCounts[0x19968] = 2

EsoDoom.AotBlocks[0x19970] = function(S)
        -- 0x00019970 LUI
        S.R10 = 0x67000
        -- 0x00019974 ADDI
        S.R10 = BitAnd((S.R10 + (-936)), 0xFFFFFFFF)
        -- 0x00019978 JAL
        S.R1 = 0x1997c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x19970] = 3

EsoDoom.AotBlocks[0x1997c] = function(S)
        -- 0x0001997c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00019980 JAL
        S.pc = 0x197b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1997c] = 2

EsoDoom.AotBlocks[0x19984] = function(S)
        -- 0x00019984 JAL
        S.R1 = 0x19988
        S.pc = 0x171dc
        return
end
EsoDoom.AotBlockInsnCounts[0x19984] = 1

EsoDoom.AotBlocks[0x19988] = function(S)
        -- 0x00019988 JAL
        S.pc = 0x19900
        return
end
EsoDoom.AotBlockInsnCounts[0x19988] = 1

EsoDoom.AotBlocks[0x1998c] = function(S)
        -- 0x0001998c LW
        S.R13 = S.mem[(S.R3 + (-1000))] or 0
        -- 0x00019990 SLLI
        S.R11 = BitAnd((S.R19 * 16), 0xFFFFFFFF)
        -- 0x00019994 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00019998 ADD
        S.R11 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0001999c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000199a0 JAL
        S.R1 = 0x199a4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1998c] = 6

EsoDoom.AotBlocks[0x19994] = function(S)
        -- 0x00019994 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00019998 ADD
        S.R11 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0001999c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000199a0 JAL
        S.R1 = 0x199a4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x19994] = 4

EsoDoom.AotBlocks[0x199a4] = function(S)
        -- 0x000199a4 LW
        S.R13 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000199a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19bc4 else S.pc = 0x199ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x199a4] = 2

EsoDoom.AotBlocks[0x199ac] = function(S)
        -- 0x000199ac LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x000199b0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19bd4 else S.pc = 0x199b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x199ac] = 2

EsoDoom.AotBlocks[0x199b4] = function(S)
        -- 0x000199b4 LB
        do local a = S.R20 + (0); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x000199b8 ADDI
        S.R15 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000199bc BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x199c8 else S.pc = 0x199c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x199b4] = 3

EsoDoom.AotBlocks[0x199c0] = function(S)
        -- 0x000199c0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000199c4 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x000199c8 LW
        S.R13 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000199cc ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1f)
        -- 0x000199d0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x199ec else S.pc = 0x199d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x199c0] = 5

EsoDoom.AotBlocks[0x199c8] = function(S)
        -- 0x000199c8 LW
        S.R13 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000199cc ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1f)
        -- 0x000199d0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x199ec else S.pc = 0x199d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x199c8] = 3

EsoDoom.AotBlocks[0x199d4] = function(S)
        -- 0x000199d4 LUI
        S.R12 = 0x80000000
        -- 0x000199d8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x000199dc ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000199e0 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R12)
        -- 0x000199e4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19a78 else S.pc = 0x199e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x199d4] = 5

EsoDoom.AotBlocks[0x199e8] = function(S)
        -- 0x000199e8 BEQ
        if S.R13 == S.R19 then S.pc = 0x19a88 else S.pc = 0x199ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x199e8] = 1

EsoDoom.AotBlocks[0x199ec] = function(S)
        -- 0x000199ec LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000199f0 BEQ
        if S.R13 == S.R0 then S.pc = 0x19814 else S.pc = 0x199f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x199ec] = 2

EsoDoom.AotBlocks[0x199f4] = function(S)
        -- 0x000199f4 LW
        S.R13 = S.mem[(S.R3 + (-820))] or 0
        -- 0x000199f8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19814 else S.pc = 0x199fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x199f4] = 2

EsoDoom.AotBlocks[0x199fc] = function(S)
        -- 0x000199fc LW
        S.R12 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00019a00 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00019a04 REM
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
        -- 0x00019a08 BNE
        if S.R13 ~= S.R0 then S.pc = 0x19814 else S.pc = 0x19a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x199fc] = 4

EsoDoom.AotBlocks[0x19a0c] = function(S)
        -- 0x00019a0c ADDI
        S.R13 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00019a10 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19a20 else S.pc = 0x19a14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a0c] = 2

EsoDoom.AotBlocks[0x19a14] = function(S)
        -- 0x00019a14 LBU
        do local a = S.R18 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019a18 LBU
        do local a = S.R20 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019a1c BNE
        if S.R12 ~= S.R11 then S.pc = 0x19d10 else S.pc = 0x19a20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a14] = 3

EsoDoom.AotBlocks[0x19a20] = function(S)
        -- 0x00019a20 LW
        S.R13 = S.mem[(S.R20 + (-8))] or 0
        -- 0x00019a24 BEQ
        if S.R13 == S.R0 then S.pc = 0x19d80 else S.pc = 0x19a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a20] = 2

EsoDoom.AotBlocks[0x19a28] = function(S)
        -- 0x00019a28 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x00019a2c SB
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
        -- 0x00019a30 JAL
        S.pc = 0x19814
        return
end
EsoDoom.AotBlockInsnCounts[0x19a28] = 3

EsoDoom.AotBlocks[0x19a34] = function(S)
        -- 0x00019a34 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019a38 BNE
        if S.R15 ~= S.R14 then S.pc = 0x19c24 else S.pc = 0x19a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a34] = 2

EsoDoom.AotBlocks[0x19a3c] = function(S)
        -- 0x00019a3c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019a40 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019a44 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019a48 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019a4c LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019a50 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019a54 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019a58 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019a5c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019a60 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019a64 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019a68 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019a6c LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019a70 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019a74 JAL
        S.pc = 0x13ae4
        return
end
EsoDoom.AotBlockInsnCounts[0x19a3c] = 15

EsoDoom.AotBlocks[0x19a78] = function(S)
        -- 0x00019a78 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00019a7c ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0xfffffffc), 0xFFFFFFFF)
        -- 0x00019a80 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00019a84 BNE
        if S.R13 ~= S.R19 then S.pc = 0x199ec else S.pc = 0x19a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a78] = 4

EsoDoom.AotBlocks[0x19a88] = function(S)
        -- 0x00019a88 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x00019a8c BEQ
        if S.R13 == S.R0 then S.pc = 0x199ec else S.pc = 0x19a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19a88] = 2

EsoDoom.AotBlocks[0x19a90] = function(S)
        -- 0x00019a90 LW
        S.R13 = S.mem[(S.R25 + (0))] or 0
        -- 0x00019a94 LUI
        S.R29 = 0x497000
        -- 0x00019a98 LUI
        S.R12 = 0x67000
        -- 0x00019a9c ADDI
        S.R12 = BitAnd((S.R12 + (-924)), 0xFFFFFFFF)
        -- 0x00019aa0 ADDI
        S.R10 = BitAnd((S.R29 + (1556)), 0xFFFFFFFF)
        -- 0x00019aa4 ADDI
        S.R11 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00019aa8 JAL
        S.R1 = 0x19aac
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x19a90] = 7

EsoDoom.AotBlocks[0x19aac] = function(S)
        -- 0x00019aac LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00019ab0 LUI
        S.R29 = 0x497000
        -- 0x00019ab4 ADDI
        S.R29 = BitAnd((S.R29 + (1556)), 0xFFFFFFFF)
        -- 0x00019ab8 SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00019abc ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00019ac0 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00019ac4 ADD
        S.R13 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00019ac8 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00019acc SW
        S.mem[(S.R13 + (224))] = S.R29
        -- 0x00019ad0 JAL
        S.pc = 0x199ec
        return
end
EsoDoom.AotBlockInsnCounts[0x19aac] = 10

EsoDoom.AotBlocks[0x19ad4] = function(S)
        -- 0x00019ad4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019ad8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019adc BEQ
        if S.R14 == S.R13 then S.pc = 0x19d00 else S.pc = 0x19ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ad4] = 3

EsoDoom.AotBlocks[0x19adc] = function(S)
        -- 0x00019adc BEQ
        if S.R14 == S.R13 then S.pc = 0x19d00 else S.pc = 0x19ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19adc] = 1

EsoDoom.AotBlocks[0x19ae0] = function(S)
        -- 0x00019ae0 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019ae4 BNE
        if S.R14 ~= S.R13 then S.pc = 0x19890 else S.pc = 0x19ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ae0] = 2

EsoDoom.AotBlocks[0x19ae8] = function(S)
        -- 0x00019ae8 LUI
        S.R10 = 0x497000
        -- 0x00019aec ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019af0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019af4 BEQ
        if S.R14 == S.R0 then S.pc = 0x19d50 else S.pc = 0x19af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ae8] = 4

EsoDoom.AotBlocks[0x19af8] = function(S)
        -- 0x00019af8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019afc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019b00 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019b04 SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019b08 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019b0c JAL
        S.pc = 0x19890
        return
end
EsoDoom.AotBlockInsnCounts[0x19af8] = 6

EsoDoom.AotBlocks[0x19b10] = function(S)
        -- 0x00019b10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019b14 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019b18 BEQ
        if S.R14 == S.R13 then S.pc = 0x19cf0 else S.pc = 0x19b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b10] = 3

EsoDoom.AotBlocks[0x19b1c] = function(S)
        -- 0x00019b1c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019b20 BNE
        if S.R14 ~= S.R13 then S.pc = 0x19878 else S.pc = 0x19b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b1c] = 2

EsoDoom.AotBlocks[0x19b24] = function(S)
        -- 0x00019b24 LUI
        S.R10 = 0x497000
        -- 0x00019b28 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019b2c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019b30 BEQ
        if S.R14 == S.R0 then S.pc = 0x19d20 else S.pc = 0x19b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b24] = 4

EsoDoom.AotBlocks[0x19b34] = function(S)
        -- 0x00019b34 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019b38 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019b3c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019b40 SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019b44 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019b48 JAL
        S.pc = 0x19878
        return
end
EsoDoom.AotBlockInsnCounts[0x19b34] = 6

EsoDoom.AotBlocks[0x19b4c] = function(S)
        -- 0x00019b4c ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019b50 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019b54 BEQ
        if S.R14 == S.R13 then S.pc = 0x19ce0 else S.pc = 0x19b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b4c] = 3

EsoDoom.AotBlocks[0x19b58] = function(S)
        -- 0x00019b58 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019b5c BNE
        if S.R14 ~= S.R13 then S.pc = 0x19860 else S.pc = 0x19b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b58] = 2

EsoDoom.AotBlocks[0x19b60] = function(S)
        -- 0x00019b60 LUI
        S.R10 = 0x497000
        -- 0x00019b64 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019b68 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019b6c BEQ
        if S.R14 == S.R0 then S.pc = 0x19d38 else S.pc = 0x19b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b60] = 4

EsoDoom.AotBlocks[0x19b70] = function(S)
        -- 0x00019b70 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019b74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019b78 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019b7c SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019b80 SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019b84 JAL
        S.pc = 0x19860
        return
end
EsoDoom.AotBlockInsnCounts[0x19b70] = 6

EsoDoom.AotBlocks[0x19b88] = function(S)
        -- 0x00019b88 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00019b8c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019b90 BEQ
        if S.R14 == S.R13 then S.pc = 0x19cd0 else S.pc = 0x19b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b88] = 3

EsoDoom.AotBlocks[0x19b8c] = function(S)
        -- 0x00019b8c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019b90 BEQ
        if S.R14 == S.R13 then S.pc = 0x19cd0 else S.pc = 0x19b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b8c] = 2

EsoDoom.AotBlocks[0x19b90] = function(S)
        -- 0x00019b90 BEQ
        if S.R14 == S.R13 then S.pc = 0x19cd0 else S.pc = 0x19b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b90] = 1

EsoDoom.AotBlocks[0x19b94] = function(S)
        -- 0x00019b94 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019b98 BNE
        if S.R14 ~= S.R13 then S.pc = 0x19848 else S.pc = 0x19b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b94] = 2

EsoDoom.AotBlocks[0x19b9c] = function(S)
        -- 0x00019b9c LUI
        S.R10 = 0x497000
        -- 0x00019ba0 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x00019ba4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019ba8 BEQ
        if S.R14 == S.R0 then S.pc = 0x19d68 else S.pc = 0x19bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x19b9c] = 4

EsoDoom.AotBlocks[0x19bac] = function(S)
        -- 0x00019bac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00019bb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00019bb4 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019bb8 SW
        S.mem[(S.R3 + (-900))] = S.R15
        -- 0x00019bbc SW
        S.mem[(S.R3 + (-708))] = S.R14
        -- 0x00019bc0 JAL
        S.pc = 0x19848
        return
end
EsoDoom.AotBlockInsnCounts[0x19bac] = 6

EsoDoom.AotBlocks[0x19bc4] = function(S)
        -- 0x00019bc4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00019bc8 JAL
        S.R1 = 0x19bcc
        S.pc = 0x194d8
        return
end
EsoDoom.AotBlockInsnCounts[0x19bc4] = 2

EsoDoom.AotBlocks[0x19bcc] = function(S)
        -- 0x00019bcc LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00019bd0 BEQ
        if S.R13 == S.R0 then S.pc = 0x199b4 else S.pc = 0x19bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19bcc] = 2

EsoDoom.AotBlocks[0x19bd4] = function(S)
        -- 0x00019bd4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00019bd8 JAL
        S.R1 = 0x19bdc
        S.pc = 0x19570
        return
end
EsoDoom.AotBlockInsnCounts[0x19bd4] = 2

EsoDoom.AotBlocks[0x19bdc] = function(S)
        -- 0x00019bdc JAL
        S.pc = 0x199b4
        return
end
EsoDoom.AotBlockInsnCounts[0x19bdc] = 1

EsoDoom.AotBlocks[0x19be0] = function(S)
        -- 0x00019be0 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00019be4 BNE
        if S.R14 ~= S.R15 then S.pc = 0x19c9c else S.pc = 0x19be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19be0] = 2

EsoDoom.AotBlocks[0x19be8] = function(S)
        -- 0x00019be8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019bec LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019bf0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019bf4 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019bf8 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019bfc LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019c00 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019c04 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019c08 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019c0c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019c10 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019c14 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019c18 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019c1c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019c20 JAL
        S.pc = 0x49910
        return
end
EsoDoom.AotBlockInsnCounts[0x19be8] = 15

EsoDoom.AotBlocks[0x19c08] = function(S)
        -- 0x00019c08 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019c0c LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019c10 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019c14 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019c18 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019c1c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019c20 JAL
        S.pc = 0x49910
        return
end
EsoDoom.AotBlockInsnCounts[0x19c08] = 7

EsoDoom.AotBlocks[0x19c24] = function(S)
        -- 0x00019c24 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019c28 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019c2c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019c30 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019c34 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019c38 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019c3c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019c40 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019c44 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019c48 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019c4c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019c50 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019c54 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019c58 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19c24] = 15

EsoDoom.AotBlocks[0x19c44] = function(S)
        -- 0x00019c44 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019c48 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019c4c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019c50 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019c54 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019c58 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19c44] = 7

EsoDoom.AotBlocks[0x19c60] = function(S)
        -- 0x00019c60 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00019c64 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00019c68 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00019c6c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00019c70 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019c74 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019c78 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019c7c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019c80 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019c84 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019c88 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019c8c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019c90 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019c94 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00019c98 JAL
        S.pc = 0x15460
        return
end
EsoDoom.AotBlockInsnCounts[0x19c60] = 15

EsoDoom.AotBlocks[0x19c98] = function(S)
        -- 0x00019c98 JAL
        S.pc = 0x15460
        return
end
EsoDoom.AotBlockInsnCounts[0x19c98] = 1

EsoDoom.AotBlocks[0x19c9c] = function(S)
        -- 0x00019c9c JAL
        S.R1 = 0x19ca0
        S.pc = 0x45a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x19c9c] = 1

EsoDoom.AotBlocks[0x19ca0] = function(S)
        -- 0x00019ca0 JAL
        S.pc = 0x1989c
        return
end
EsoDoom.AotBlockInsnCounts[0x19ca0] = 1

EsoDoom.AotBlocks[0x19ca4] = function(S)
        -- 0x00019ca4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019ca8 JAL
        S.R1 = 0x19cac
        S.pc = 0x17eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x19ca4] = 2

EsoDoom.AotBlocks[0x19cac] = function(S)
        -- 0x00019cac JAL
        S.pc = 0x19734
        return
end
EsoDoom.AotBlockInsnCounts[0x19cac] = 1

EsoDoom.AotBlocks[0x19cb0] = function(S)
        -- 0x00019cb0 JAL
        S.R1 = 0x19cb4
        S.pc = 0x17eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x19cb0] = 1

EsoDoom.AotBlocks[0x19cb4] = function(S)
        -- 0x00019cb4 JAL
        S.pc = 0x19748
        return
end
EsoDoom.AotBlockInsnCounts[0x19cb4] = 1

EsoDoom.AotBlocks[0x19cb8] = function(S)
        -- 0x00019cb8 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00019cbc JAL
        S.R1 = 0x19cc0
        S.pc = 0x17eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x19cb8] = 2

EsoDoom.AotBlocks[0x19cc0] = function(S)
        -- 0x00019cc0 JAL
        S.pc = 0x1975c
        return
end
EsoDoom.AotBlockInsnCounts[0x19cc0] = 1

EsoDoom.AotBlocks[0x19cc4] = function(S)
        -- 0x00019cc4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019cc8 JAL
        S.R1 = 0x19ccc
        S.pc = 0x17eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x19cc4] = 2

EsoDoom.AotBlocks[0x19ccc] = function(S)
        -- 0x00019ccc JAL
        S.pc = 0x19720
        return
end
EsoDoom.AotBlockInsnCounts[0x19ccc] = 1

EsoDoom.AotBlocks[0x19cd0] = function(S)
        -- 0x00019cd0 LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019cd4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019cd8 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019cdc JAL
        S.pc = 0x19848
        return
end
EsoDoom.AotBlockInsnCounts[0x19cd0] = 4

EsoDoom.AotBlocks[0x19ce0] = function(S)
        -- 0x00019ce0 LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019ce4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019ce8 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019cec JAL
        S.pc = 0x19860
        return
end
EsoDoom.AotBlockInsnCounts[0x19ce0] = 4

EsoDoom.AotBlocks[0x19cf0] = function(S)
        -- 0x00019cf0 LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019cf4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019cf8 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019cfc JAL
        S.pc = 0x19878
        return
end
EsoDoom.AotBlockInsnCounts[0x19cf0] = 4

EsoDoom.AotBlocks[0x19d00] = function(S)
        -- 0x00019d00 LW
        S.R15 = S.mem[(S.R3 + (-736))] or 0
        -- 0x00019d04 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00019d08 SW
        S.mem[(S.R3 + (-736))] = S.R15
        -- 0x00019d0c JAL
        S.pc = 0x19890
        return
end
EsoDoom.AotBlockInsnCounts[0x19d00] = 4

EsoDoom.AotBlocks[0x19d10] = function(S)
        -- 0x00019d10 LUI
        S.R10 = 0x67000
        -- 0x00019d14 ADDI
        S.R10 = BitAnd((S.R10 + (-908)), 0xFFFFFFFF)
        -- 0x00019d18 JAL
        S.R1 = 0x19d1c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x19d10] = 3

EsoDoom.AotBlocks[0x19d1c] = function(S)
        -- 0x00019d1c JAL
        S.pc = 0x19a20
        return
end
EsoDoom.AotBlockInsnCounts[0x19d1c] = 1

EsoDoom.AotBlocks[0x19d20] = function(S)
        -- 0x00019d20 LUI
        S.R11 = 0x67000
        -- 0x00019d24 ADDI
        S.R11 = BitAnd((S.R11 + (-868)), 0xFFFFFFFF)
        -- 0x00019d28 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019d2c JAL
        S.R1 = 0x19d30
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x19d20] = 4

EsoDoom.AotBlocks[0x19d30] = function(S)
        -- 0x00019d30 LBU
        do local a = S.R22 + (589); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019d34 JAL
        S.pc = 0x19b34
        return
end
EsoDoom.AotBlockInsnCounts[0x19d30] = 2

EsoDoom.AotBlocks[0x19d38] = function(S)
        -- 0x00019d38 LUI
        S.R11 = 0x67000
        -- 0x00019d3c ADDI
        S.R11 = BitAnd((S.R11 + (-868)), 0xFFFFFFFF)
        -- 0x00019d40 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019d44 JAL
        S.R1 = 0x19d48
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x19d38] = 4

EsoDoom.AotBlocks[0x19d48] = function(S)
        -- 0x00019d48 LBU
        do local a = S.R22 + (301); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019d4c JAL
        S.pc = 0x19b70
        return
end
EsoDoom.AotBlockInsnCounts[0x19d48] = 2

EsoDoom.AotBlocks[0x19d50] = function(S)
        -- 0x00019d50 LUI
        S.R11 = 0x67000
        -- 0x00019d54 ADDI
        S.R11 = BitAnd((S.R11 + (-868)), 0xFFFFFFFF)
        -- 0x00019d58 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019d5c JAL
        S.R1 = 0x19d60
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x19d50] = 4

EsoDoom.AotBlocks[0x19d60] = function(S)
        -- 0x00019d60 LBU
        do local a = S.R22 + (877); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019d64 JAL
        S.pc = 0x19af8
        return
end
EsoDoom.AotBlockInsnCounts[0x19d60] = 2

EsoDoom.AotBlocks[0x19d68] = function(S)
        -- 0x00019d68 LUI
        S.R11 = 0x67000
        -- 0x00019d6c ADDI
        S.R11 = BitAnd((S.R11 + (-868)), 0xFFFFFFFF)
        -- 0x00019d70 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019d74 JAL
        S.R1 = 0x19d78
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x19d68] = 4

EsoDoom.AotBlocks[0x19d78] = function(S)
        -- 0x00019d78 LBU
        do local a = S.R22 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019d7c JAL
        S.pc = 0x19bac
        return
end
EsoDoom.AotBlockInsnCounts[0x19d78] = 2

EsoDoom.AotBlocks[0x19d80] = function(S)
        -- 0x00019d80 LW
        S.R13 = S.mem[(S.R3 + (-480))] or 0
        -- 0x00019d84 SB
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
        -- 0x00019d88 JAL
        S.pc = 0x19814
        return
end
EsoDoom.AotBlockInsnCounts[0x19d80] = 3

EsoDoom.AotBlocks[0x19d8c] = function(S)
        -- 0x00019d8c JAL
        S.pc = 0x19d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x19d8c] = 1

EsoDoom.AotBlocks[0x19d90] = function(S)
        -- 0x00019d90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019d94 SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x00019d98 SB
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
        -- 0x00019d9c SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00019da0 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00019da4 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x00019da8 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00019dac SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00019db0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19d90] = 9

EsoDoom.AotBlocks[0x19db4] = function(S)
        -- 0x00019db4 LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x00019db8 ADDI
        S.R14 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00019dbc BEQ
        if S.R15 == S.R14 then S.pc = 0x19de8 else S.pc = 0x19dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19db4] = 3

EsoDoom.AotBlocks[0x19dc0] = function(S)
        -- 0x00019dc0 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00019dc4 SW
        S.mem[(S.R10 + (100))] = S.R14
        -- 0x00019dc8 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00019dcc SB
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
        -- 0x00019dd0 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00019dd4 SB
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
        -- 0x00019dd8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00019ddc SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00019de0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00019de4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19dc0] = 10

EsoDoom.AotBlocks[0x19de8] = function(S)
        -- 0x00019de8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019dec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19de8] = 2

EsoDoom.AotBlocks[0x19df0] = function(S)
        -- 0x00019df0 LW
        S.R12 = S.mem[(S.R10 + (100))] or 0
        -- 0x00019df4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00019df8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00019dfc SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00019e00 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00019e04 LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x00019e08 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019e0c ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00019e10 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19f08 else S.pc = 0x19e14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19df0] = 9

EsoDoom.AotBlocks[0x19e00] = function(S)
        -- 0x00019e00 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00019e04 LW
        S.R16 = S.mem[(S.R10 + (0))] or 0
        -- 0x00019e08 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019e0c ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00019e10 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19f08 else S.pc = 0x19e14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e00] = 5

EsoDoom.AotBlocks[0x19e14] = function(S)
        -- 0x00019e14 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00019e18 LUI
        S.R20 = 0x47c000
        -- 0x00019e1c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00019e20 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00019e24 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00019e28 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00019e2c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00019e30 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00019e34 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00019e38 ADDI
        S.R20 = BitAnd((S.R20 + (1657)), 0xFFFFFFFF)
        -- 0x00019e3c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019e40 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00019e44 ADDI
        S.R21 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00019e48 ADDI
        S.R23 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00019e4c ADDI
        S.R24 = BitAnd((S.R0 + (95)), 0xFFFFFFFF)
        -- 0x00019e50 ADDI
        S.R18 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00019e54 JAL
        S.pc = 0x19eb4
        return
end
EsoDoom.AotBlockInsnCounts[0x19e14] = 17

EsoDoom.AotBlocks[0x19e58] = function(S)
        -- 0x00019e58 LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00019e5c BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19ee0 else S.pc = 0x19e60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e58] = 2

EsoDoom.AotBlocks[0x19e60] = function(S)
        -- 0x00019e60 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00019e64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00019e68 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019e6c BLTU
        if S.R24 < S.R14 then S.pc = 0x19ee0 else S.pc = 0x19e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e60] = 4

EsoDoom.AotBlocks[0x19e64] = function(S)
        -- 0x00019e64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00019e68 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019e6c BLTU
        if S.R24 < S.R14 then S.pc = 0x19ee0 else S.pc = 0x19e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e64] = 3

EsoDoom.AotBlocks[0x19e68] = function(S)
        -- 0x00019e68 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019e6c BLTU
        if S.R24 < S.R14 then S.pc = 0x19ee0 else S.pc = 0x19e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e68] = 2

EsoDoom.AotBlocks[0x19e70] = function(S)
        -- 0x00019e70 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00019e74 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00019e78 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00019e7c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019e80 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019e84 SLLI
        S.R19 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019e88 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R14), 0xFFFFFFFF)
        -- 0x00019e8c SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x00019e90 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00019e94 ADD
        S.R19 = BitAnd((S.R19 + S.R16), 0xFFFFFFFF)
        -- 0x00019e98 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19ee8 else S.pc = 0x19e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e70] = 11

EsoDoom.AotBlocks[0x19e84] = function(S)
        -- 0x00019e84 SLLI
        S.R19 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019e88 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R14), 0xFFFFFFFF)
        -- 0x00019e8c SLLI
        S.R19 = BitAnd((S.R19 * 65536), 0xFFFFFFFF)
        -- 0x00019e90 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 16), 0xFFFFFFFF)
        -- 0x00019e94 ADD
        S.R19 = BitAnd((S.R19 + S.R16), 0xFFFFFFFF)
        -- 0x00019e98 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19ee8 else S.pc = 0x19e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e84] = 6

EsoDoom.AotBlocks[0x19e94] = function(S)
        -- 0x00019e94 ADD
        S.R19 = BitAnd((S.R19 + S.R16), 0xFFFFFFFF)
        -- 0x00019e98 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19ee8 else S.pc = 0x19e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19e94] = 2

EsoDoom.AotBlocks[0x19e9c] = function(S)
        -- 0x00019e9c LW
        S.R11 = S.mem[(S.R9 + (4))] or 0
        -- 0x00019ea0 JAL
        S.R1 = 0x19ea4
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x19e9c] = 2

EsoDoom.AotBlocks[0x19ea4] = function(S)
        -- 0x00019ea4 LW
        S.R12 = S.mem[(S.R9 + (100))] or 0
        -- 0x00019ea8 ADDI
        S.R16 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00019eac ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00019eb0 BGE
        do local a = S.R8; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19ee8 else S.pc = 0x19eb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ea4] = 4

EsoDoom.AotBlocks[0x19eac] = function(S)
        -- 0x00019eac ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00019eb0 BGE
        do local a = S.R8; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19ee8 else S.pc = 0x19eb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19eac] = 2

EsoDoom.AotBlocks[0x19eb4] = function(S)
        -- 0x00019eb4 ADD
        S.R15 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00019eb8 LBU
        do local a = S.R15 + (16); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019ebc ADD
        S.R15 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00019ec0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019ec4 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00019ec8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x00019ecc BNE
        if S.R13 ~= S.R22 then S.pc = 0x19ed8 else S.pc = 0x19ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19eb4] = 7

EsoDoom.AotBlocks[0x19ed0] = function(S)
        -- 0x00019ed0 ADDI
        S.R15 = BitAnd((S.R14 + (-32)), 0xFFFFFFFF)
        -- 0x00019ed4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00019ed8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00019edc BNE
        if S.R14 ~= S.R21 then S.pc = 0x19e58 else S.pc = 0x19ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ed0] = 4

EsoDoom.AotBlocks[0x19ed8] = function(S)
        -- 0x00019ed8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00019edc BNE
        if S.R14 ~= S.R21 then S.pc = 0x19e58 else S.pc = 0x19ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ed8] = 2

EsoDoom.AotBlocks[0x19ee0] = function(S)
        -- 0x00019ee0 ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00019ee4 BGE
        do local a = S.R23; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19eac else S.pc = 0x19ee8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ee0] = 2

EsoDoom.AotBlocks[0x19ee8] = function(S)
        -- 0x00019ee8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00019eec LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00019ef0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00019ef4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00019ef8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00019efc LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00019f00 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00019f04 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00019f08 BEQ
        if S.R25 == S.R0 then S.pc = 0x19f4c else S.pc = 0x19f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ee8] = 9

EsoDoom.AotBlocks[0x19f08] = function(S)
        -- 0x00019f08 BEQ
        if S.R25 == S.R0 then S.pc = 0x19f4c else S.pc = 0x19f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f08] = 1

EsoDoom.AotBlocks[0x19f0c] = function(S)
        -- 0x00019f0c LW
        S.R13 = S.mem[(S.R9 + (12))] or 0
        -- 0x00019f10 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00019f14 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00019f18 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00019f1c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00019f20 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00019f24 LW
        S.R12 = S.mem[(S.R15 + (380))] or 0
        -- 0x00019f28 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00019f2c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019f30 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019f34 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00019f38 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00019f3c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00019f40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00019f44 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00019f48 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19f60 else S.pc = 0x19f4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f0c] = 16

EsoDoom.AotBlocks[0x19f4c] = function(S)
        -- 0x00019f4c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019f50 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019f54 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019f58 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00019f5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f4c] = 5

EsoDoom.AotBlocks[0x19f60] = function(S)
        -- 0x00019f60 LW
        S.R11 = S.mem[(S.R9 + (4))] or 0
        -- 0x00019f64 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00019f68 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00019f6c LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00019f70 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00019f74 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00019f78 JAL
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x19f60] = 7

EsoDoom.AotBlocks[0x19f7c] = function(S)
        -- 0x00019f7c LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00019f80 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00019f84 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00019f88 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00019f8c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019f90 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a068 else S.pc = 0x19f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f7c] = 6

EsoDoom.AotBlocks[0x19f80] = function(S)
        -- 0x00019f80 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00019f84 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00019f88 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00019f8c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00019f90 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a068 else S.pc = 0x19f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f80] = 5

EsoDoom.AotBlocks[0x19f94] = function(S)
        -- 0x00019f94 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00019f98 LW
        S.R15 = S.mem[(S.R3 + (104))] or 0
        -- 0x00019f9c BEQ
        if S.R15 == S.R0 then S.pc = 0x1a088 else S.pc = 0x19fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19f94] = 3

EsoDoom.AotBlocks[0x19fa0] = function(S)
        -- 0x00019fa0 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00019fa4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a098 else S.pc = 0x19fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x19fa0] = 2

EsoDoom.AotBlocks[0x19fa8] = function(S)
        -- 0x00019fa8 LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00019fac SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00019fb0 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00019fb4 LBU
        do local a = S.R13 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019fb8 LBU
        do local a = S.R13 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00019fbc SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00019fc0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00019fc4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00019fc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00019fcc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00019fd0 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00019fd4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a0ac else S.pc = 0x19fd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19fa8] = 12

EsoDoom.AotBlocks[0x19fd8] = function(S)
        -- 0x00019fd8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00019fdc LW
        S.R8 = S.mem[(S.R10 + (4))] or 0
        -- 0x00019fe0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00019fe4 SLLI
        S.R9 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00019fe8 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00019fec SLLI
        S.R9 = BitAnd((S.R9 * 64), 0xFFFFFFFF)
        -- 0x00019ff0 JAL
        S.pc = 0x1a00c
        return
end
EsoDoom.AotBlockInsnCounts[0x19fd8] = 7

EsoDoom.AotBlocks[0x19ff4] = function(S)
        -- 0x00019ff4 JAL
        S.R1 = 0x19ff8
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x19ff4] = 1

EsoDoom.AotBlocks[0x19ff8] = function(S)
        -- 0x00019ff8 LW
        S.R15 = S.mem[(S.R19 + (4))] or 0
        -- 0x00019ffc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a000 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x0001a004 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a008 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a058 else S.pc = 0x1a00c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x19ff8] = 5

EsoDoom.AotBlocks[0x1a000] = function(S)
        -- 0x0001a000 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x0001a004 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a008 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a058 else S.pc = 0x1a00c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a000] = 3

EsoDoom.AotBlocks[0x1a00c] = function(S)
        -- 0x0001a00c LW
        S.R15 = S.mem[(S.R3 + (100))] or 0
        -- 0x0001a010 ADDI
        S.R11 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001a014 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001a018 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x19ff4 else S.pc = 0x1a01c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a00c] = 4

EsoDoom.AotBlocks[0x1a01c] = function(S)
        -- 0x0001a01c LW
        S.R14 = S.mem[(S.R3 + (108))] or 0
        -- 0x0001a020 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a024 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x19ff4 else S.pc = 0x1a028 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a01c] = 3

EsoDoom.AotBlocks[0x1a028] = function(S)
        -- 0x0001a028 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a02c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a030 JAL
        S.R1 = 0x1a034
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a028] = 3

EsoDoom.AotBlocks[0x1a034] = function(S)
        -- 0x0001a034 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a038 LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0001a03c ADD
        S.R10 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x0001a040 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x0001a044 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a048 JAL
        S.R1 = 0x1a04c
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a034] = 6

EsoDoom.AotBlocks[0x1a04c] = function(S)
        -- 0x0001a04c LW
        S.R15 = S.mem[(S.R19 + (4))] or 0
        -- 0x0001a050 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001a054 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a00c else S.pc = 0x1a058 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a04c] = 3

EsoDoom.AotBlocks[0x1a058] = function(S)
        -- 0x0001a058 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001a05c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001a060 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a064 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001a068 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x0001a06c BEQ
        if S.R15 == S.R0 then S.pc = 0x1a078 else S.pc = 0x1a070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a058] = 6

EsoDoom.AotBlocks[0x1a068] = function(S)
        -- 0x0001a068 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x0001a06c BEQ
        if S.R15 == S.R0 then S.pc = 0x1a078 else S.pc = 0x1a070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a068] = 2

EsoDoom.AotBlocks[0x1a070] = function(S)
        -- 0x0001a070 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a074 SW
        S.mem[(S.R19 + (104))] = S.R15
        -- 0x0001a078 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a07c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a080 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a084 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a070] = 6

EsoDoom.AotBlocks[0x1a078] = function(S)
        -- 0x0001a078 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a07c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a080 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a084 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a078] = 4

EsoDoom.AotBlocks[0x1a088] = function(S)
        -- 0x0001a088 LW
        S.R15 = S.mem[(S.R19 + (104))] or 0
        -- 0x0001a08c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a090 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a070 else S.pc = 0x1a094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a088] = 3

EsoDoom.AotBlocks[0x1a094] = function(S)
        -- 0x0001a094 JAL
        S.pc = 0x1a078
        return
end
EsoDoom.AotBlockInsnCounts[0x1a094] = 1

EsoDoom.AotBlocks[0x1a098] = function(S)
        -- 0x0001a098 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001a09c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a0a0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a0a4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001a0a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a098] = 5

EsoDoom.AotBlocks[0x1a0ac] = function(S)
        -- 0x0001a0ac LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001a0b0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001a0b4 JAL
        S.pc = 0x1a070
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0ac] = 3

EsoDoom.AotBlocks[0x1a0b8] = function(S)
        -- 0x0001a0b8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a0bc SW
        S.mem[(S.R10 + (436))] = S.R0
        -- 0x0001a0c0 SW
        S.mem[(S.R10 + (432))] = S.R13
        -- 0x0001a0c4 SW
        S.mem[(S.R10 + (440))] = S.R16
        -- 0x0001a0c8 SW
        S.mem[(S.R10 + (444))] = S.R17
        -- 0x0001a0cc BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a1cc else S.pc = 0x1a0d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0b8] = 6

EsoDoom.AotBlocks[0x1a0d0] = function(S)
        -- 0x0001a0d0 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0001a0d4 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0001a0d8 SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0001a0dc SW
        S.mem[(S.R10 + (12))] = S.R15
        -- 0x0001a0e0 SW
        S.mem[(S.R10 + (100))] = S.R0
        -- 0x0001a0e4 SB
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
        -- 0x0001a0e8 SW
        S.mem[(S.R10 + (104))] = S.R17
        -- 0x0001a0ec BEQ
        if S.R13 == S.R17 then S.pc = 0x1a1cc else S.pc = 0x1a0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0d0] = 8

EsoDoom.AotBlocks[0x1a0f0] = function(S)
        -- 0x0001a0f0 LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a0f4 ADDI
        S.R28 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001a0f8 LBU
        do local a = S.R6 + (3); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a0fc LBU
        do local a = S.R6 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a100 SW
        S.mem[(S.R10 + (108))] = S.R11
        -- 0x0001a104 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0001a108 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R6), 0xFFFFFFFF)
        -- 0x0001a10c SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0001a110 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0001a114 ADD
        S.R16 = BitAnd((S.R16 + S.R17), 0xFFFFFFFF)
        -- 0x0001a118 SUB
        S.R16 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x0001a11c SW
        S.mem[(S.R10 + (116))] = S.R14
        -- 0x0001a120 SW
        S.mem[(S.R10 + (120))] = S.R15
        -- 0x0001a124 SW
        S.mem[(S.R10 + (112))] = S.R16
        -- 0x0001a128 SW
        S.mem[(S.R10 + (208))] = S.R0
        -- 0x0001a12c SB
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
        -- 0x0001a130 SW
        S.mem[(S.R10 + (212))] = S.R17
        -- 0x0001a134 BEQ
        if S.R13 == S.R28 then S.pc = 0x1a1cc else S.pc = 0x1a138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a0f0] = 18

EsoDoom.AotBlocks[0x1a138] = function(S)
        -- 0x0001a138 LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a13c ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a140 LBU
        do local a = S.R6 + (3); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a144 LBU
        do local a = S.R6 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a148 SW
        S.mem[(S.R10 + (216))] = S.R11
        -- 0x0001a14c SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0001a150 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R6), 0xFFFFFFFF)
        -- 0x0001a154 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0001a158 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0001a15c ADD
        S.R16 = BitAnd((S.R16 + S.R17), 0xFFFFFFFF)
        -- 0x0001a160 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x0001a164 SUB
        S.R16 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x0001a168 SW
        S.mem[(S.R10 + (224))] = S.R14
        -- 0x0001a16c SW
        S.mem[(S.R10 + (228))] = S.R15
        -- 0x0001a170 SW
        S.mem[(S.R10 + (220))] = S.R16
        -- 0x0001a174 SW
        S.mem[(S.R10 + (316))] = S.R0
        -- 0x0001a178 SB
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
        -- 0x0001a17c SW
        S.mem[(S.R10 + (320))] = S.R17
        -- 0x0001a180 BEQ
        if S.R13 == S.R28 then S.pc = 0x1a1cc else S.pc = 0x1a184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a138] = 19

EsoDoom.AotBlocks[0x1a140] = function(S)
        -- 0x0001a140 LBU
        do local a = S.R6 + (3); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a144 LBU
        do local a = S.R6 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a148 SW
        S.mem[(S.R10 + (216))] = S.R11
        -- 0x0001a14c SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x0001a150 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R6), 0xFFFFFFFF)
        -- 0x0001a154 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x0001a158 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0001a15c ADD
        S.R16 = BitAnd((S.R16 + S.R17), 0xFFFFFFFF)
        -- 0x0001a160 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x0001a164 SUB
        S.R16 = BitAnd((S.R12 - S.R16), 0xFFFFFFFF)
        -- 0x0001a168 SW
        S.mem[(S.R10 + (224))] = S.R14
        -- 0x0001a16c SW
        S.mem[(S.R10 + (228))] = S.R15
        -- 0x0001a170 SW
        S.mem[(S.R10 + (220))] = S.R16
        -- 0x0001a174 SW
        S.mem[(S.R10 + (316))] = S.R0
        -- 0x0001a178 SB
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
        -- 0x0001a17c SW
        S.mem[(S.R10 + (320))] = S.R17
        -- 0x0001a180 BEQ
        if S.R13 == S.R28 then S.pc = 0x1a1cc else S.pc = 0x1a184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a140] = 17

EsoDoom.AotBlocks[0x1a184] = function(S)
        -- 0x0001a184 LW
        S.R16 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a188 LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a18c LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a190 SW
        S.mem[(S.R10 + (336))] = S.R15
        -- 0x0001a194 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0001a198 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R16), 0xFFFFFFFF)
        -- 0x0001a19c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0001a1a0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0001a1a4 ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0001a1a8 SW
        S.mem[(S.R10 + (332))] = S.R14
        -- 0x0001a1ac SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0001a1b0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001a1b4 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0001a1b8 SW
        S.mem[(S.R10 + (324))] = S.R11
        -- 0x0001a1bc SW
        S.mem[(S.R10 + (424))] = S.R0
        -- 0x0001a1c0 SB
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
        -- 0x0001a1c4 SW
        S.mem[(S.R10 + (428))] = S.R17
        -- 0x0001a1c8 SW
        S.mem[(S.R10 + (328))] = S.R12
        -- 0x0001a1cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a184] = 19

EsoDoom.AotBlocks[0x1a1cc] = function(S)
        -- 0x0001a1cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1cc] = 1

EsoDoom.AotBlocks[0x1a1d0] = function(S)
        -- 0x0001a1d0 LW
        S.R17 = S.mem[(S.R10 + (436))] or 0
        -- 0x0001a1d4 LW
        S.R14 = S.mem[(S.R10 + (432))] or 0
        -- 0x0001a1d8 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0001a1dc BNE
        if S.R17 ~= S.R14 then S.pc = 0x1a1e4 else S.pc = 0x1a1e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1d0] = 4

EsoDoom.AotBlocks[0x1a1e0] = function(S)
        -- 0x0001a1e0 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a1e4 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a1e8 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a1ec SW
        S.mem[(S.R10 + (436))] = S.R17
        -- 0x0001a1f0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a1f4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a1f8 SW
        S.mem[(S.R15 + (100))] = S.R0
        -- 0x0001a1fc SB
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
        -- 0x0001a200 SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x0001a204 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a230 else S.pc = 0x1a208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1e0] = 10

EsoDoom.AotBlocks[0x1a1e4] = function(S)
        -- 0x0001a1e4 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a1e8 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a1ec SW
        S.mem[(S.R10 + (436))] = S.R17
        -- 0x0001a1f0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001a1f4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a1f8 SW
        S.mem[(S.R15 + (100))] = S.R0
        -- 0x0001a1fc SB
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
        -- 0x0001a200 SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x0001a204 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a230 else S.pc = 0x1a208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1e4] = 9

EsoDoom.AotBlocks[0x1a1f8] = function(S)
        -- 0x0001a1f8 SW
        S.mem[(S.R15 + (100))] = S.R0
        -- 0x0001a1fc SB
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
        -- 0x0001a200 SW
        S.mem[(S.R15 + (104))] = S.R13
        -- 0x0001a204 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a230 else S.pc = 0x1a208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a1f8] = 4

EsoDoom.AotBlocks[0x1a208] = function(S)
        -- 0x0001a208 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a20c SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x0001a210 BEQ
        if S.R14 == S.R13 then S.pc = 0x1a230 else S.pc = 0x1a214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a208] = 3

EsoDoom.AotBlocks[0x1a214] = function(S)
        -- 0x0001a214 SW
        S.mem[(S.R10 + (212))] = S.R15
        -- 0x0001a218 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001a21c BEQ
        if S.R14 == S.R13 then S.pc = 0x1a230 else S.pc = 0x1a220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a214] = 3

EsoDoom.AotBlocks[0x1a220] = function(S)
        -- 0x0001a220 SW
        S.mem[(S.R10 + (320))] = S.R15
        -- 0x0001a224 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a228 BEQ
        if S.R14 == S.R13 then S.pc = 0x1a230 else S.pc = 0x1a22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a220] = 3

EsoDoom.AotBlocks[0x1a22c] = function(S)
        -- 0x0001a22c SW
        S.mem[(S.R10 + (428))] = S.R15
        -- 0x0001a230 BEQ
        if S.R11 == S.R0 then S.pc = 0x1a298 else S.pc = 0x1a234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a22c] = 2

EsoDoom.AotBlocks[0x1a230] = function(S)
        -- 0x0001a230 BEQ
        if S.R11 == S.R0 then S.pc = 0x1a298 else S.pc = 0x1a234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a230] = 1

EsoDoom.AotBlocks[0x1a234] = function(S)
        -- 0x0001a234 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a238 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a298 else S.pc = 0x1a23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a234] = 2

EsoDoom.AotBlocks[0x1a23c] = function(S)
        -- 0x0001a23c ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a240 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a244 ADDI
        S.R30 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001a248 ADDI
        S.R29 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a24c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a250 JAL
        S.pc = 0x1a26c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a23c] = 6

EsoDoom.AotBlocks[0x1a254] = function(S)
        -- 0x0001a254 SW
        S.mem[(S.R15 + (100))] = S.R16
        -- 0x0001a258 SB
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
        -- 0x0001a25c SB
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
        -- 0x0001a260 SW
        S.mem[(S.R15 + (104))] = S.R29
        -- 0x0001a264 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a268 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a298 else S.pc = 0x1a26c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a254] = 6

EsoDoom.AotBlocks[0x1a26c] = function(S)
        -- 0x0001a26c LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x0001a270 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001a274 ADDI
        S.R16 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0001a278 ADD
        S.R28 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a27c ADD
        S.R6 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0001a280 BNE
        if S.R14 ~= S.R30 then S.pc = 0x1a254 else S.pc = 0x1a284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a26c] = 6

EsoDoom.AotBlocks[0x1a284] = function(S)
        -- 0x0001a284 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a288 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a300 else S.pc = 0x1a28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a284] = 2

EsoDoom.AotBlocks[0x1a28c] = function(S)
        -- 0x0001a28c LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a290 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001a294 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a28c else S.pc = 0x1a298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a28c] = 3

EsoDoom.AotBlocks[0x1a298] = function(S)
        -- 0x0001a298 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a29c BEQ
        if S.R14 == S.R0 then S.pc = 0x1a30c else S.pc = 0x1a2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a298] = 2

EsoDoom.AotBlocks[0x1a2a0] = function(S)
        -- 0x0001a2a0 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a2a4 MUL
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a2a8 ADDI
        S.R28 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x0001a2ac ADDI
        S.R6 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a2b0 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0001a2b4 JAL
        S.pc = 0x1a2d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2a0] = 6

EsoDoom.AotBlocks[0x1a2b0] = function(S)
        -- 0x0001a2b0 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x0001a2b4 JAL
        S.pc = 0x1a2d0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2b0] = 2

EsoDoom.AotBlocks[0x1a2b8] = function(S)
        -- 0x0001a2b8 SW
        S.mem[(S.R10 + (100))] = S.R13
        -- 0x0001a2bc SB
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
        -- 0x0001a2c0 SB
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
        -- 0x0001a2c4 SW
        S.mem[(S.R10 + (104))] = S.R6
        -- 0x0001a2c8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a2cc BEQ
        if S.R14 == S.R0 then S.pc = 0x1a310 else S.pc = 0x1a2d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2b8] = 6

EsoDoom.AotBlocks[0x1a2d0] = function(S)
        -- 0x0001a2d0 LW
        S.R15 = S.mem[(S.R10 + (100))] or 0
        -- 0x0001a2d4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001a2d8 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001a2dc ADD
        S.R16 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a2e0 ADD
        S.R11 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0001a2e4 BNE
        if S.R15 ~= S.R28 then S.pc = 0x1a2b8 else S.pc = 0x1a2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2d0] = 6

EsoDoom.AotBlocks[0x1a2e8] = function(S)
        -- 0x0001a2e8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a2ec BEQ
        if S.R15 == S.R0 then S.pc = 0x1a314 else S.pc = 0x1a2f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2e8] = 2

EsoDoom.AotBlocks[0x1a2f0] = function(S)
        -- 0x0001a2f0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a2f4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001a2f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a2f0 else S.pc = 0x1a2fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2f0] = 3

EsoDoom.AotBlocks[0x1a2fc] = function(S)
        -- 0x0001a2fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a2fc] = 1

EsoDoom.AotBlocks[0x1a300] = function(S)
        -- 0x0001a300 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a304 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001a308 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a2e8 else S.pc = 0x1a30c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a300] = 3

EsoDoom.AotBlocks[0x1a30c] = function(S)
        -- 0x0001a30c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a30c] = 1

EsoDoom.AotBlocks[0x1a310] = function(S)
        -- 0x0001a310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a310] = 1

EsoDoom.AotBlocks[0x1a314] = function(S)
        -- 0x0001a314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a314] = 1

EsoDoom.AotBlocks[0x1a318] = function(S)
        -- 0x0001a318 LW
        S.R15 = S.mem[(S.R10 + (440))] or 0
        -- 0x0001a31c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001a320 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a390 else S.pc = 0x1a324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a318] = 3

EsoDoom.AotBlocks[0x1a324] = function(S)
        -- 0x0001a324 LW
        S.R15 = S.mem[(S.R10 + (432))] or 0
        -- 0x0001a328 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a390 else S.pc = 0x1a32c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a324] = 2

EsoDoom.AotBlocks[0x1a32c] = function(S)
        -- 0x0001a32c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001a330 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0001a334 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001a338 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001a33c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001a340 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001a344 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a348 ADDI
        S.R18 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a34c LW
        S.R10 = S.mem[(S.R9 + (436))] or 0
        -- 0x0001a350 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a354 SUB
        S.R10 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x0001a358 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a360 else S.pc = 0x1a35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a32c] = 12

EsoDoom.AotBlocks[0x1a34c] = function(S)
        -- 0x0001a34c LW
        S.R10 = S.mem[(S.R9 + (436))] or 0
        -- 0x0001a350 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a354 SUB
        S.R10 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x0001a358 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a360 else S.pc = 0x1a35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a34c] = 4

EsoDoom.AotBlocks[0x1a35c] = function(S)
        -- 0x0001a35c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a360 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a364 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a368 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0001a36c JAL
        S.R1 = 0x1a370
        S.pc = 0x19df0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a35c] = 5

EsoDoom.AotBlocks[0x1a360] = function(S)
        -- 0x0001a360 MUL
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a364 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a368 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0001a36c JAL
        S.R1 = 0x1a370
        S.pc = 0x19df0
        return
end
EsoDoom.AotBlockInsnCounts[0x1a360] = 4

EsoDoom.AotBlocks[0x1a370] = function(S)
        -- 0x0001a370 LW
        S.R15 = S.mem[(S.R9 + (432))] or 0
        -- 0x0001a374 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a34c else S.pc = 0x1a378 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a370] = 2

EsoDoom.AotBlocks[0x1a378] = function(S)
        -- 0x0001a378 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001a37c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001a380 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001a384 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001a388 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001a38c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a378] = 6

EsoDoom.AotBlocks[0x1a390] = function(S)
        -- 0x0001a390 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a390] = 1

EsoDoom.AotBlocks[0x1a394] = function(S)
        -- 0x0001a394 LW
        S.R14 = S.mem[(S.R10 + (432))] or 0
        -- 0x0001a398 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0001a39c SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001a3a0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0001a3a4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001a3a8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a6ac else S.pc = 0x1a3ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a394] = 6

EsoDoom.AotBlocks[0x1a3ac] = function(S)
        -- 0x0001a3ac LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a3b0 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0001a3b4 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0001a3b8 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0001a3bc SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0001a3c0 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001a3c4 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0001a3c8 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x0001a3cc SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0001a3d0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0001a3d4 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0001a3d8 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0001a3dc ADDI
        S.R26 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x0001a3e0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001a3e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a4cc else S.pc = 0x1a3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3ac] = 15

EsoDoom.AotBlocks[0x1a3e8] = function(S)
        -- 0x0001a3e8 LW
        S.R13 = S.mem[(S.R27 + (440))] or 0
        -- 0x0001a3ec LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a3f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a4cc else S.pc = 0x1a3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3e8] = 3

EsoDoom.AotBlocks[0x1a3f4] = function(S)
        -- 0x0001a3f4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a3f8 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a3fc LW
        S.R14 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001a400 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1a694 else S.pc = 0x1a404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a3f4] = 4

EsoDoom.AotBlocks[0x1a404] = function(S)
        -- 0x0001a404 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a408 BEQ
        if S.R14 == S.R0 then S.pc = 0x1a6c8 else S.pc = 0x1a40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a404] = 2

EsoDoom.AotBlocks[0x1a40c] = function(S)
        -- 0x0001a40c LW
        S.R14 = S.mem[(S.R26 + (4))] or 0
        -- 0x0001a410 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001a414 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R9 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a418 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001a41c SLLI
        S.R9 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x0001a420 OR
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, S.R14), 0xFFFFFFFF)
        -- 0x0001a424 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x0001a428 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x0001a42c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001a430 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a5a4 else S.pc = 0x1a434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a40c] = 10

EsoDoom.AotBlocks[0x1a434] = function(S)
        -- 0x0001a434 LW
        S.R8 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001a438 SLLI
        S.R25 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001a43c ADD
        S.R25 = BitAnd((S.R25 + S.R8), 0xFFFFFFFF)
        -- 0x0001a440 SLLI
        S.R25 = BitAnd((S.R25 * 64), 0xFFFFFFFF)
        -- 0x0001a444 JAL
        S.pc = 0x1a460
        return
end
EsoDoom.AotBlockInsnCounts[0x1a434] = 5

EsoDoom.AotBlocks[0x1a448] = function(S)
        -- 0x0001a448 JAL
        S.R1 = 0x1a44c
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a448] = 1

EsoDoom.AotBlocks[0x1a44c] = function(S)
        -- 0x0001a44c LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001a450 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a454 ADDI
        S.R25 = BitAnd((S.R25 + (320)), 0xFFFFFFFF)
        -- 0x0001a458 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001a45c BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a4ac else S.pc = 0x1a460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a44c] = 5

EsoDoom.AotBlocks[0x1a460] = function(S)
        -- 0x0001a460 LW
        S.R15 = S.mem[(S.R3 + (100))] or 0
        -- 0x0001a464 ADDI
        S.R11 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001a468 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001a46c BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a448 else S.pc = 0x1a470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a460] = 4

EsoDoom.AotBlocks[0x1a470] = function(S)
        -- 0x0001a470 LW
        S.R14 = S.mem[(S.R3 + (108))] or 0
        -- 0x0001a474 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001a478 BGE
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a448 else S.pc = 0x1a47c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a470] = 3

EsoDoom.AotBlocks[0x1a47c] = function(S)
        -- 0x0001a47c LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a480 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001a484 JAL
        S.R1 = 0x1a488
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a47c] = 3

EsoDoom.AotBlocks[0x1a488] = function(S)
        -- 0x0001a488 LW
        S.R11 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a48c LW
        S.R15 = S.mem[(S.R3 + (116))] or 0
        -- 0x0001a490 ADD
        S.R10 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x0001a494 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001a498 JAL
        S.R1 = 0x1a49c
        S.pc = 0x3bd04
        return
end
EsoDoom.AotBlockInsnCounts[0x1a488] = 5

EsoDoom.AotBlocks[0x1a49c] = function(S)
        -- 0x0001a49c LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x0001a4a0 ADDI
        S.R25 = BitAnd((S.R25 + (320)), 0xFFFFFFFF)
        -- 0x0001a4a4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0001a4a8 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a460 else S.pc = 0x1a4ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a49c] = 4

EsoDoom.AotBlocks[0x1a4ac] = function(S)
        -- 0x0001a4ac LW
        S.R15 = S.mem[(S.R26 + (100))] or 0
        -- 0x0001a4b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a5a4 else S.pc = 0x1a4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4ac] = 2

EsoDoom.AotBlocks[0x1a4b0] = function(S)
        -- 0x0001a4b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a5a4 else S.pc = 0x1a4b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4b0] = 1

EsoDoom.AotBlocks[0x1a4b4] = function(S)
        -- 0x0001a4b4 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a4b8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4bc BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a64c else S.pc = 0x1a4c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4b4] = 3

EsoDoom.AotBlocks[0x1a4b8] = function(S)
        -- 0x0001a4b8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4bc BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a64c else S.pc = 0x1a4c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4b8] = 2

EsoDoom.AotBlocks[0x1a4c0] = function(S)
        -- 0x0001a4c0 ADDI
        S.R26 = BitAnd((S.R26 + (108)), 0xFFFFFFFF)
        -- 0x0001a4c4 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a4c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a3e8 else S.pc = 0x1a4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4c0] = 3

EsoDoom.AotBlocks[0x1a4c4] = function(S)
        -- 0x0001a4c4 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a4c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a3e8 else S.pc = 0x1a4cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4c4] = 2

EsoDoom.AotBlocks[0x1a4cc] = function(S)
        -- 0x0001a4cc LW
        S.R13 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001a4d0 LW
        S.R15 = S.mem[(S.R26 + (100))] or 0
        -- 0x0001a4d4 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a58c else S.pc = 0x1a4d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4cc] = 3

EsoDoom.AotBlocks[0x1a4d8] = function(S)
        -- 0x0001a4d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a4e8 else S.pc = 0x1a4dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4d8] = 1

EsoDoom.AotBlocks[0x1a4dc] = function(S)
        -- 0x0001a4dc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a4e0 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a4e4 LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a4e8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4ec BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a64c else S.pc = 0x1a4f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4dc] = 5

EsoDoom.AotBlocks[0x1a4e8] = function(S)
        -- 0x0001a4e8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a4ec BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a64c else S.pc = 0x1a4f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4e8] = 2

EsoDoom.AotBlocks[0x1a4f0] = function(S)
        -- 0x0001a4f0 LW
        S.R13 = S.mem[(S.R27 + (440))] or 0
        -- 0x0001a4f4 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a4f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a5b4 else S.pc = 0x1a4fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4f0] = 3

EsoDoom.AotBlocks[0x1a4f4] = function(S)
        -- 0x0001a4f4 LW
        S.R15 = S.mem[(S.R27 + (444))] or 0
        -- 0x0001a4f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a5b4 else S.pc = 0x1a4fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4f4] = 2

EsoDoom.AotBlocks[0x1a4fc] = function(S)
        -- 0x0001a4fc LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a500 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a6e4 else S.pc = 0x1a504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a4fc] = 2

EsoDoom.AotBlocks[0x1a504] = function(S)
        -- 0x0001a504 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a508 MUL
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a50c ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a510 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a514 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a750 else S.pc = 0x1a518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a504] = 5

EsoDoom.AotBlocks[0x1a518] = function(S)
        -- 0x0001a518 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a51c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a520 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a518] = 2

EsoDoom.AotBlocks[0x1a520] = function(S)
        -- 0x0001a520 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a524 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1a704 else S.pc = 0x1a528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a520] = 2

EsoDoom.AotBlocks[0x1a528] = function(S)
        -- 0x0001a528 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a52c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a530 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a534 ADDI
        S.R12 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a538 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a53c SW
        S.mem[(S.R15 + (104))] = S.R11
        -- 0x0001a540 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a528] = 7

EsoDoom.AotBlocks[0x1a544] = function(S)
        -- 0x0001a544 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a548 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a724 else S.pc = 0x1a54c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a544] = 2

EsoDoom.AotBlocks[0x1a54c] = function(S)
        -- 0x0001a54c ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a550 MUL
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a554 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001a558 ADD
        S.R18 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x0001a55c ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a560 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a564 BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a568 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a54c] = 7

EsoDoom.AotBlocks[0x1a568] = function(S)
        -- 0x0001a568 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001a56c BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a620 else S.pc = 0x1a570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a568] = 2

EsoDoom.AotBlocks[0x1a570] = function(S)
        -- 0x0001a570 ADDI
        S.R14 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a574 MUL
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a578 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001a57c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001a580 ADD
        S.R14 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x0001a584 SW
        S.mem[(S.R14 + (104))] = S.R12
        -- 0x0001a588 JAL
        S.pc = 0x1a634
        return
end
EsoDoom.AotBlockInsnCounts[0x1a570] = 7

EsoDoom.AotBlocks[0x1a58c] = function(S)
        -- 0x0001a58c LW
        S.R13 = S.mem[(S.R3 + (104))] or 0
        -- 0x0001a590 BEQ
        if S.R13 == S.R0 then S.pc = 0x1a4b0 else S.pc = 0x1a594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a58c] = 2

EsoDoom.AotBlocks[0x1a594] = function(S)
        -- 0x0001a594 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1a40c else S.pc = 0x1a598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a594] = 1

EsoDoom.AotBlocks[0x1a598] = function(S)
        -- 0x0001a598 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a59c BLT
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1a4c0 else S.pc = 0x1a5a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a598] = 2

EsoDoom.AotBlocks[0x1a5a0] = function(S)
        -- 0x0001a5a0 JAL
        S.pc = 0x1a64c
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5a0] = 1

EsoDoom.AotBlocks[0x1a5a4] = function(S)
        -- 0x0001a5a4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a5a8 SW
        S.mem[(S.R26 + (100))] = S.R15
        -- 0x0001a5ac LW
        S.R14 = S.mem[(S.R27 + (432))] or 0
        -- 0x0001a5b0 JAL
        S.pc = 0x1a4b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5a4] = 4

EsoDoom.AotBlocks[0x1a5b4] = function(S)
        -- 0x0001a5b4 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a5b8 MUL
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a5bc ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a5c0 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a5c4 BEQ
        if S.R12 == S.R0 then S.pc = 0x1a5d0 else S.pc = 0x1a5c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5b4] = 5

EsoDoom.AotBlocks[0x1a5c8] = function(S)
        -- 0x0001a5c8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a5cc SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a5d0 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a5d4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a5d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5c8] = 4

EsoDoom.AotBlocks[0x1a5d0] = function(S)
        -- 0x0001a5d0 ADDI
        S.R15 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0001a5d4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a5d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5d0] = 2

EsoDoom.AotBlocks[0x1a5d8] = function(S)
        -- 0x0001a5d8 ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a5dc MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a5e0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a5e4 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a5e8 BEQ
        if S.R12 == S.R0 then S.pc = 0x1a5f4 else S.pc = 0x1a5ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5d8] = 5

EsoDoom.AotBlocks[0x1a5ec] = function(S)
        -- 0x0001a5ec ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a5f0 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a5f4 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a5f8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a5fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5ec] = 4

EsoDoom.AotBlocks[0x1a5f4] = function(S)
        -- 0x0001a5f4 ADDI
        S.R15 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x0001a5f8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a5fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5f4] = 2

EsoDoom.AotBlocks[0x1a5fc] = function(S)
        -- 0x0001a5fc ADDI
        S.R12 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a600 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a604 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a608 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a60c BEQ
        if S.R12 == S.R0 then S.pc = 0x1a618 else S.pc = 0x1a610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a5fc] = 5

EsoDoom.AotBlocks[0x1a610] = function(S)
        -- 0x0001a610 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0001a614 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0001a618 ADDI
        S.R18 = BitAnd((S.R18 + (3)), 0xFFFFFFFF)
        -- 0x0001a61c BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a620 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a610] = 4

EsoDoom.AotBlocks[0x1a618] = function(S)
        -- 0x0001a618 ADDI
        S.R18 = BitAnd((S.R18 + (3)), 0xFFFFFFFF)
        -- 0x0001a61c BGE
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1a650 else S.pc = 0x1a620 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a618] = 2

EsoDoom.AotBlocks[0x1a620] = function(S)
        -- 0x0001a620 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a624 MUL
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a628 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0001a62c LW
        S.R15 = S.mem[(S.R15 + (104))] or 0
        -- 0x0001a630 BEQ
        if S.R15 == S.R0 then S.pc = 0x1a650 else S.pc = 0x1a634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1a620] = 5

EsoDoom.AotBlocks[0x1a634] = function(S)
        -- 0x0001a634 ADDI
        S.R14 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0001a638 MUL
        do local a = S.R18; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001a63c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001a640 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x0001a644 SW
        S.mem[(S.R18 + (104))] = S.R15
        -- 0x0001a648 JAL
        S.pc = 0x1a650
        return
end
EsoDoom.AotBlockInsnCounts[0x1a634] = 6

