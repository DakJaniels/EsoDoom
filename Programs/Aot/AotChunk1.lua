-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x1338c] = function(S)
        -- 0x0001338c LW
        S.R15 = S.mem[(S.R3 + (-1764))] or 0
        -- 0x00013390 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013394 BNE
        if S.R14 ~= S.R15 then S.pc = 0x13624 else S.pc = 0x13398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1338c] = 3

EsoDoom.AotBlocks[0x13398] = function(S)
        -- 0x00013398 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001339c BEQ
        if S.R15 == S.R0 then S.pc = 0x13474 else S.pc = 0x133a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13398] = 2

EsoDoom.AotBlocks[0x1339c] = function(S)
        -- 0x0001339c BEQ
        if S.R15 == S.R0 then S.pc = 0x13474 else S.pc = 0x133a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1339c] = 1

EsoDoom.AotBlocks[0x133a0] = function(S)
        -- 0x000133a0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000133a4 BEQ
        if S.R15 == S.R14 then S.pc = 0x1361c else S.pc = 0x133a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x133a0] = 2

EsoDoom.AotBlocks[0x133a8] = function(S)
        -- 0x000133a8 BGEU
        if S.R14 >= S.R15 then S.pc = 0x13494 else S.pc = 0x133ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x133a8] = 1

EsoDoom.AotBlocks[0x133ac] = function(S)
        -- 0x000133ac ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000133b0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x133d0 else S.pc = 0x133b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x133ac] = 2

EsoDoom.AotBlocks[0x133b4] = function(S)
        -- 0x000133b4 LW
        S.R10 = S.mem[(S.R3 + (-1072))] or 0
        -- 0x000133b8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000133bc JAL
        S.R1 = 0x133c0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x133b4] = 3

EsoDoom.AotBlocks[0x133c0] = function(S)
        -- 0x000133c0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000133c4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000133c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000133cc JAL
        S.R1 = 0x133d0
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x133c0] = 4

EsoDoom.AotBlocks[0x133d0] = function(S)
        -- 0x000133d0 JAL
        S.R1 = 0x133d4
        S.pc = 0x4b610
        return
end
EsoDoom.AotBlockInsnCounts[0x133d0] = 1

EsoDoom.AotBlocks[0x133d4] = function(S)
        -- 0x000133d4 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000133d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x134a4 else S.pc = 0x133dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x133d4] = 2

EsoDoom.AotBlocks[0x133dc] = function(S)
        -- 0x000133dc LW
        S.R14 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000133e0 LW
        S.R13 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000133e4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x135d0 else S.pc = 0x133e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x133dc] = 3

EsoDoom.AotBlocks[0x133e8] = function(S)
        -- 0x000133e8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x136a4 else S.pc = 0x133ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x133e8] = 1

EsoDoom.AotBlocks[0x133ec] = function(S)
        -- 0x000133ec LW
        S.R15 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000133f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x13614 else S.pc = 0x133f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x133ec] = 2

EsoDoom.AotBlocks[0x133f4] = function(S)
        -- 0x000133f4 SW
        S.mem[(S.R3 + (-1088))] = S.R0
        -- 0x000133f8 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x000133fc JAL
        S.R1 = 0x13400
        S.pc = 0x3b914
        return
end
EsoDoom.AotBlockInsnCounts[0x133f4] = 3

EsoDoom.AotBlocks[0x13400] = function(S)
        -- 0x00013400 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013404 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00013408 BNE
        if S.R15 ~= S.R0 then S.pc = 0x134ac else S.pc = 0x1340c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13400] = 3

EsoDoom.AotBlocks[0x1340c] = function(S)
        -- 0x0001340c LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00013410 BNE
        if S.R15 ~= S.R0 then S.pc = 0x134ac else S.pc = 0x13414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1340c] = 2

EsoDoom.AotBlocks[0x13414] = function(S)
        -- 0x00013414 LW
        S.R14 = S.mem[(S.R3 + (112))] or 0
        -- 0x00013418 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001341c BEQ
        if S.R14 == S.R15 then S.pc = 0x134ac else S.pc = 0x13420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13414] = 3

EsoDoom.AotBlocks[0x13420] = function(S)
        -- 0x00013420 LW
        S.R12 = S.mem[(S.R3 + (-536))] or 0
        -- 0x00013424 LW
        S.R11 = S.mem[(S.R3 + (-1092))] or 0
        -- 0x00013428 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0001342c BNE
        if S.R12 ~= S.R0 then S.pc = 0x13438 else S.pc = 0x13430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13420] = 4

EsoDoom.AotBlocks[0x13430] = function(S)
        -- 0x00013430 LW
        S.R12 = S.mem[(S.R3 + (-1088))] or 0
        -- 0x00013434 BNE
        if S.R12 ~= S.R0 then S.pc = 0x136d8 else S.pc = 0x13438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13430] = 2

EsoDoom.AotBlocks[0x13438] = function(S)
        -- 0x00013438 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001343c SW
        S.mem[(S.R3 + (-1076))] = S.R11
        -- 0x00013440 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00013444 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00013448 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0001344c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00013450 JAL
        S.R1 = 0x13454
        S.pc = 0x3bc40
        return
end
EsoDoom.AotBlockInsnCounts[0x13438] = 7

EsoDoom.AotBlocks[0x13440] = function(S)
        -- 0x00013440 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00013444 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00013448 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0001344c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00013450 JAL
        S.R1 = 0x13454
        S.pc = 0x3bc40
        return
end
EsoDoom.AotBlockInsnCounts[0x13440] = 5

EsoDoom.AotBlocks[0x13454] = function(S)
        -- 0x00013454 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013458 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001345c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013460 LW
        S.R11 = S.mem[(S.R3 + (-1076))] or 0
        -- 0x00013464 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00013468 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0001346c SW
        S.mem[(S.R3 + (-1076))] = S.R11
        -- 0x00013470 JAL
        S.pc = 0x134ac
        return
end
EsoDoom.AotBlockInsnCounts[0x13454] = 8

EsoDoom.AotBlocks[0x13474] = function(S)
        -- 0x00013474 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00013478 BEQ
        if S.R15 == S.R0 then S.pc = 0x133d0 else S.pc = 0x1347c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13474] = 2

EsoDoom.AotBlocks[0x1347c] = function(S)
        -- 0x0001347c JAL
        S.R1 = 0x13480
        S.pc = 0x1ac88
        return
end
EsoDoom.AotBlockInsnCounts[0x1347c] = 1

EsoDoom.AotBlocks[0x13480] = function(S)
        -- 0x00013480 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013484 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013488 BEQ
        if S.R15 == S.R14 then S.pc = 0x1361c else S.pc = 0x1348c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13480] = 3

EsoDoom.AotBlocks[0x1348c] = function(S)
        -- 0x0001348c BLTU
        if S.R14 < S.R15 then S.pc = 0x133ac else S.pc = 0x13490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1348c] = 1

EsoDoom.AotBlocks[0x13490] = function(S)
        -- 0x00013490 BEQ
        if S.R15 == S.R0 then S.pc = 0x136e4 else S.pc = 0x13494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13490] = 1

EsoDoom.AotBlocks[0x13494] = function(S)
        -- 0x00013494 JAL
        S.R1 = 0x13498
        S.pc = 0x49a98
        return
end
EsoDoom.AotBlockInsnCounts[0x13494] = 1

EsoDoom.AotBlocks[0x13498] = function(S)
        -- 0x00013498 JAL
        S.R1 = 0x1349c
        S.pc = 0x4b610
        return
end
EsoDoom.AotBlockInsnCounts[0x13498] = 1

EsoDoom.AotBlocks[0x1349c] = function(S)
        -- 0x0001349c LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000134a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x133dc else S.pc = 0x134a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1349c] = 2

EsoDoom.AotBlocks[0x134a4] = function(S)
        -- 0x000134a4 LW
        S.R14 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000134a8 BNE
        if S.R15 ~= S.R14 then S.pc = 0x135f8 else S.pc = 0x134ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x134a4] = 2

EsoDoom.AotBlocks[0x134ac] = function(S)
        -- 0x000134ac LW
        S.R12 = S.mem[(S.R3 + (-840))] or 0
        -- 0x000134b0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x13668 else S.pc = 0x134b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x134ac] = 2

EsoDoom.AotBlocks[0x134b4] = function(S)
        -- 0x000134b4 LW
        S.R16 = S.mem[(S.R3 + (-536))] or 0
        -- 0x000134b8 LW
        S.R11 = S.mem[(S.R3 + (-764))] or 0
        -- 0x000134bc LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000134c0 LW
        S.R10 = S.mem[(S.R3 + (-532))] or 0
        -- 0x000134c4 LW
        S.R12 = S.mem[(S.R3 + (-736))] or 0
        -- 0x000134c8 SW
        S.mem[(S.R3 + (-1092))] = S.R16
        -- 0x000134cc SW
        S.mem[(S.R3 + (-1084))] = S.R10
        -- 0x000134d0 SW
        S.mem[(S.R3 + (-1764))] = S.R15
        -- 0x000134d4 SW
        S.mem[(S.R3 + (-1768))] = S.R15
        -- 0x000134d8 SW
        S.mem[(S.R3 + (-1088))] = S.R11
        -- 0x000134dc BEQ
        if S.R12 == S.R0 then S.pc = 0x1352c else S.pc = 0x134e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x134b4] = 11

EsoDoom.AotBlocks[0x134c8] = function(S)
        -- 0x000134c8 SW
        S.mem[(S.R3 + (-1092))] = S.R16
        -- 0x000134cc SW
        S.mem[(S.R3 + (-1084))] = S.R10
        -- 0x000134d0 SW
        S.mem[(S.R3 + (-1764))] = S.R15
        -- 0x000134d4 SW
        S.mem[(S.R3 + (-1768))] = S.R15
        -- 0x000134d8 SW
        S.mem[(S.R3 + (-1088))] = S.R11
        -- 0x000134dc BEQ
        if S.R12 == S.R0 then S.pc = 0x1352c else S.pc = 0x134e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x134c8] = 6

EsoDoom.AotBlocks[0x134e0] = function(S)
        -- 0x000134e0 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000134e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x135c8 else S.pc = 0x134e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x134e0] = 2

EsoDoom.AotBlocks[0x134e8] = function(S)
        -- 0x000134e8 LW
        S.R9 = S.mem[(S.R3 + (100))] or 0
        -- 0x000134ec ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x000134f0 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x000134f4 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x000134f8 ADDI
        S.R15 = BitAnd((S.R15 + (-68)), 0xFFFFFFFF)
        -- 0x000134fc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00013500 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00013504 LUI
        S.R10 = 0x64000
        -- 0x00013508 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001350c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00013510 ADDI
        S.R10 = BitAnd((S.R10 + (-392)), 0xFFFFFFFF)
        -- 0x00013514 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x00013518 JAL
        S.R1 = 0x1351c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x134e8] = 13

EsoDoom.AotBlocks[0x134f0] = function(S)
        -- 0x000134f0 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x000134f4 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x000134f8 ADDI
        S.R15 = BitAnd((S.R15 + (-68)), 0xFFFFFFFF)
        -- 0x000134fc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00013500 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00013504 LUI
        S.R10 = 0x64000
        -- 0x00013508 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001350c SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00013510 ADDI
        S.R10 = BitAnd((S.R10 + (-392)), 0xFFFFFFFF)
        -- 0x00013514 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x00013518 JAL
        S.R1 = 0x1351c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x134f0] = 11

EsoDoom.AotBlocks[0x1351c] = function(S)
        -- 0x0001351c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013520 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013524 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013528 JAL
        S.R1 = 0x1352c
        S.pc = 0x43edc
        return
end
EsoDoom.AotBlockInsnCounts[0x1351c] = 4

EsoDoom.AotBlocks[0x1352c] = function(S)
        -- 0x0001352c JAL
        S.R1 = 0x13530
        S.pc = 0x1ec20
        return
end
EsoDoom.AotBlockInsnCounts[0x1352c] = 1

EsoDoom.AotBlocks[0x13530] = function(S)
        -- 0x00013530 JAL
        S.R1 = 0x13534
        S.pc = 0x12a84
        return
end
EsoDoom.AotBlockInsnCounts[0x13530] = 1

EsoDoom.AotBlocks[0x13534] = function(S)
        -- 0x00013534 BEQ
        if S.R19 == S.R0 then S.pc = 0x13644 else S.pc = 0x13538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13534] = 1

EsoDoom.AotBlocks[0x13538] = function(S)
        -- 0x00013538 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0001353c ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00013540 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013544 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013548 JAL
        S.R1 = 0x1354c
        S.pc = 0x164ac
        return
end
EsoDoom.AotBlockInsnCounts[0x13538] = 5

EsoDoom.AotBlocks[0x13544] = function(S)
        -- 0x00013544 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013548 JAL
        S.R1 = 0x1354c
        S.pc = 0x164ac
        return
end
EsoDoom.AotBlockInsnCounts[0x13544] = 2

EsoDoom.AotBlocks[0x1354c] = function(S)
        -- 0x0001354c JAL
        S.R1 = 0x13550
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x1354c] = 1

EsoDoom.AotBlocks[0x13550] = function(S)
        -- 0x00013550 ADDI
        S.R18 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00013554 JAL
        S.R1 = 0x13558
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x13550] = 2

EsoDoom.AotBlocks[0x13554] = function(S)
        -- 0x00013554 JAL
        S.R1 = 0x13558
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x13554] = 1

EsoDoom.AotBlocks[0x13558] = function(S)
        -- 0x00013558 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001355c SUB
        S.R8 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x00013560 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013564 JAL
        S.R1 = 0x13568
        S.pc = 0x1c01c
        return
end
EsoDoom.AotBlockInsnCounts[0x13558] = 4

EsoDoom.AotBlocks[0x13568] = function(S)
        -- 0x00013568 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13554 else S.pc = 0x1356c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13568] = 1

EsoDoom.AotBlocks[0x1356c] = function(S)
        -- 0x0001356c ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013570 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013574 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00013578 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001357c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013580 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013584 JAL
        S.R1 = 0x13588
        S.pc = 0x16520
        return
end
EsoDoom.AotBlockInsnCounts[0x1356c] = 7

EsoDoom.AotBlocks[0x13588] = function(S)
        -- 0x00013588 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001358c JAL
        S.R1 = 0x13590
        S.pc = 0x4b610
        return
end
EsoDoom.AotBlockInsnCounts[0x13588] = 2

EsoDoom.AotBlocks[0x13590] = function(S)
        -- 0x00013590 JAL
        S.R1 = 0x13594
        S.pc = 0x1ec20
        return
end
EsoDoom.AotBlockInsnCounts[0x13590] = 1

EsoDoom.AotBlocks[0x13594] = function(S)
        -- 0x00013594 JAL
        S.R1 = 0x13598
        S.pc = 0x4b614
        return
end
EsoDoom.AotBlockInsnCounts[0x13594] = 1

EsoDoom.AotBlocks[0x13598] = function(S)
        -- 0x00013598 BNE
        if S.R8 ~= S.R0 then S.pc = 0x135a4 else S.pc = 0x1359c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13598] = 1

EsoDoom.AotBlocks[0x1359c] = function(S)
        -- 0x0001359c ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000135a0 JAL
        S.pc = 0x13554
        return
end
EsoDoom.AotBlockInsnCounts[0x1359c] = 2

EsoDoom.AotBlocks[0x135a4] = function(S)
        -- 0x000135a4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000135a8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000135ac LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000135b0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000135b4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000135b8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000135bc LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000135c0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000135c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135a4] = 9

EsoDoom.AotBlocks[0x135c0] = function(S)
        -- 0x000135c0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000135c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135c0] = 2

EsoDoom.AotBlocks[0x135c8] = function(S)
        -- 0x000135c8 ADDI
        S.R9 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000135cc JAL
        S.pc = 0x134f0
        return
end
EsoDoom.AotBlockInsnCounts[0x135c8] = 2

EsoDoom.AotBlocks[0x135d0] = function(S)
        -- 0x000135d0 BEQ
        if S.R13 == S.R0 then S.pc = 0x133ec else S.pc = 0x135d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135d0] = 1

EsoDoom.AotBlocks[0x135d4] = function(S)
        -- 0x000135d4 JAL
        S.R1 = 0x135d8
        S.pc = 0x1ac3c
        return
end
EsoDoom.AotBlockInsnCounts[0x135d4] = 1

EsoDoom.AotBlocks[0x135d8] = function(S)
        -- 0x000135d8 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000135dc LW
        S.R14 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000135e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x13610 else S.pc = 0x135e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135d8] = 3

EsoDoom.AotBlocks[0x135e4] = function(S)
        -- 0x000135e4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x135f8 else S.pc = 0x135e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135e4] = 1

EsoDoom.AotBlocks[0x135e8] = function(S)
        -- 0x000135e8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x133f4 else S.pc = 0x135ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x135e8] = 1

EsoDoom.AotBlocks[0x135ec] = function(S)
        -- 0x000135ec JAL
        S.pc = 0x1340c
        return
end
EsoDoom.AotBlockInsnCounts[0x135ec] = 1

EsoDoom.AotBlocks[0x135f0] = function(S)
        -- 0x000135f0 LW
        S.R15 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000135f4 BEQ
        if S.R14 == S.R15 then S.pc = 0x134ac else S.pc = 0x135f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135f0] = 2

EsoDoom.AotBlocks[0x135f8] = function(S)
        -- 0x000135f8 LUI
        S.R10 = 0x64000
        -- 0x000135fc ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00013600 ADDI
        S.R10 = BitAnd((S.R10 + (-400)), 0xFFFFFFFF)
        -- 0x00013604 JAL
        S.R1 = 0x13608
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x135f8] = 4

EsoDoom.AotBlocks[0x13608] = function(S)
        -- 0x00013608 JAL
        S.R1 = 0x1360c
        S.pc = 0x4b628
        return
end
EsoDoom.AotBlockInsnCounts[0x13608] = 1

EsoDoom.AotBlocks[0x1360c] = function(S)
        -- 0x0001360c LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013610 BNE
        if S.R15 ~= S.R0 then S.pc = 0x134ac else S.pc = 0x13614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1360c] = 2

EsoDoom.AotBlocks[0x13610] = function(S)
        -- 0x00013610 BNE
        if S.R15 ~= S.R0 then S.pc = 0x134ac else S.pc = 0x13614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13610] = 1

EsoDoom.AotBlocks[0x13614] = function(S)
        -- 0x00013614 LW
        S.R14 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x00013618 JAL
        S.pc = 0x135e8
        return
end
EsoDoom.AotBlockInsnCounts[0x13614] = 2

EsoDoom.AotBlocks[0x1361c] = function(S)
        -- 0x0001361c JAL
        S.R1 = 0x13620
        S.pc = 0x15e28
        return
end
EsoDoom.AotBlockInsnCounts[0x1361c] = 1

EsoDoom.AotBlocks[0x13620] = function(S)
        -- 0x00013620 JAL
        S.pc = 0x133d0
        return
end
EsoDoom.AotBlockInsnCounts[0x13620] = 1

EsoDoom.AotBlocks[0x13624] = function(S)
        -- 0x00013624 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013628 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001362c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013630 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013634 JAL
        S.R1 = 0x13638
        S.pc = 0x16478
        return
end
EsoDoom.AotBlockInsnCounts[0x13624] = 5

EsoDoom.AotBlocks[0x13638] = function(S)
        -- 0x00013638 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x0001363c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013640 JAL
        S.pc = 0x1339c
        return
end
EsoDoom.AotBlockInsnCounts[0x13638] = 3

EsoDoom.AotBlocks[0x1363c] = function(S)
        -- 0x0001363c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013640 JAL
        S.pc = 0x1339c
        return
end
EsoDoom.AotBlockInsnCounts[0x1363c] = 2

EsoDoom.AotBlocks[0x13644] = function(S)
        -- 0x00013644 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00013648 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001364c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00013650 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00013654 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013658 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001365c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013660 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00013664 JAL
        S.pc = 0x4b614
        return
end
EsoDoom.AotBlockInsnCounts[0x13644] = 9

EsoDoom.AotBlocks[0x13668] = function(S)
        -- 0x00013668 LW
        S.R10 = S.mem[(S.R3 + (-844))] or 0
        -- 0x0001366c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00013670 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00013674 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00013678 JAL
        S.R1 = 0x1367c
        S.pc = 0x441e8
        return
end
EsoDoom.AotBlockInsnCounts[0x13668] = 5

EsoDoom.AotBlocks[0x1367c] = function(S)
        -- 0x0001367c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013680 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013684 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00013688 JAL
        S.pc = 0x134b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1367c] = 4

EsoDoom.AotBlocks[0x1368c] = function(S)
        -- 0x0001368c JAL
        S.R1 = 0x13690
        S.pc = 0x3c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x1368c] = 1

EsoDoom.AotBlocks[0x13690] = function(S)
        -- 0x00013690 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00013694 SW
        S.mem[(S.R3 + (-1768))] = S.R15
        -- 0x00013698 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001369c SW
        S.mem[(S.R3 + (-1076))] = S.R14
        -- 0x000136a0 JAL
        S.pc = 0x1338c
        return
end
EsoDoom.AotBlockInsnCounts[0x13690] = 5

EsoDoom.AotBlocks[0x136a4] = function(S)
        -- 0x000136a4 LW
        S.R13 = S.mem[(S.R3 + (-780))] or 0
        -- 0x000136a8 LUI
        S.R10 = 0x498000
        -- 0x000136ac ADDI
        S.R10 = BitAnd((S.R10 + (-172)), 0xFFFFFFFF)
        -- 0x000136b0 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000136b4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000136b8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000136bc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000136c0 JAL
        S.R1 = 0x136c4
        S.pc = 0x3cd94
        return
end
EsoDoom.AotBlockInsnCounts[0x136a4] = 8

EsoDoom.AotBlocks[0x136b8] = function(S)
        -- 0x000136b8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000136bc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000136c0 JAL
        S.R1 = 0x136c4
        S.pc = 0x3cd94
        return
end
EsoDoom.AotBlockInsnCounts[0x136b8] = 3

EsoDoom.AotBlocks[0x136c4] = function(S)
        -- 0x000136c4 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000136c8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x135f0 else S.pc = 0x136cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x136c4] = 2

EsoDoom.AotBlocks[0x136cc] = function(S)
        -- 0x000136cc LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000136d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x133ec else S.pc = 0x136d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136cc] = 2

EsoDoom.AotBlocks[0x136d4] = function(S)
        -- 0x000136d4 JAL
        S.pc = 0x135d4
        return
end
EsoDoom.AotBlockInsnCounts[0x136d4] = 1

EsoDoom.AotBlocks[0x136d8] = function(S)
        -- 0x000136d8 LW
        S.R11 = S.mem[(S.R3 + (-1076))] or 0
        -- 0x000136dc BEQ
        if S.R11 == S.R0 then S.pc = 0x134ac else S.pc = 0x136e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136d8] = 2

EsoDoom.AotBlocks[0x136e0] = function(S)
        -- 0x000136e0 JAL
        S.pc = 0x13440
        return
end
EsoDoom.AotBlockInsnCounts[0x136e0] = 1

EsoDoom.AotBlocks[0x136e4] = function(S)
        -- 0x000136e4 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000136e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x133d0 else S.pc = 0x136ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x136e4] = 2

EsoDoom.AotBlocks[0x136ec] = function(S)
        -- 0x000136ec LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000136f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13750 else S.pc = 0x136f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136ec] = 2

EsoDoom.AotBlocks[0x136f4] = function(S)
        -- 0x000136f4 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x000136f8 BNE
        if S.R19 ~= S.R0 then S.pc = 0x13748 else S.pc = 0x136fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x136f4] = 2

EsoDoom.AotBlocks[0x136fc] = function(S)
        -- 0x000136fc ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013700 BEQ
        if S.R15 == S.R14 then S.pc = 0x13758 else S.pc = 0x13704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136fc] = 2

EsoDoom.AotBlocks[0x13704] = function(S)
        -- 0x00013704 LW
        S.R11 = S.mem[(S.R3 + (-1080))] or 0
        -- 0x00013708 SLTU
        S.R11 = (S.R0 < S.R11) and 1 or 0
        -- 0x0001370c LW
        S.R13 = S.mem[(S.R3 + (-1084))] or 0
        -- 0x00013710 BEQ
        if S.R13 == S.R0 then S.pc = 0x13720 else S.pc = 0x13714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13704] = 4

EsoDoom.AotBlocks[0x1370c] = function(S)
        -- 0x0001370c LW
        S.R13 = S.mem[(S.R3 + (-1084))] or 0
        -- 0x00013710 BEQ
        if S.R13 == S.R0 then S.pc = 0x13720 else S.pc = 0x13714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1370c] = 2

EsoDoom.AotBlocks[0x13714] = function(S)
        -- 0x00013714 LW
        S.R13 = S.mem[(S.R3 + (-532))] or 0
        -- 0x00013718 SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x0001371c OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00013720 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x00013724 SLTIU
        S.R10 = (S.R15 < 0x1) and 1 or 0
        -- 0x00013728 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0001372c JAL
        S.R1 = 0x13730
        S.pc = 0x432a8
        return
end
EsoDoom.AotBlockInsnCounts[0x13714] = 7

EsoDoom.AotBlocks[0x13720] = function(S)
        -- 0x00013720 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x00013724 SLTIU
        S.R10 = (S.R15 < 0x1) and 1 or 0
        -- 0x00013728 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0001372c JAL
        S.R1 = 0x13730
        S.pc = 0x432a8
        return
end
EsoDoom.AotBlockInsnCounts[0x13720] = 4

EsoDoom.AotBlocks[0x13730] = function(S)
        -- 0x00013730 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x00013734 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00013738 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x0001373c SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00013740 SW
        S.mem[(S.R3 + (-1080))] = S.R15
        -- 0x00013744 JAL
        S.pc = 0x133d0
        return
end
EsoDoom.AotBlockInsnCounts[0x13730] = 6

EsoDoom.AotBlocks[0x13734] = function(S)
        -- 0x00013734 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00013738 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x0001373c SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00013740 SW
        S.mem[(S.R3 + (-1080))] = S.R15
        -- 0x00013744 JAL
        S.pc = 0x133d0
        return
end
EsoDoom.AotBlockInsnCounts[0x13734] = 5

EsoDoom.AotBlocks[0x13748] = function(S)
        -- 0x00013748 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001374c JAL
        S.pc = 0x1370c
        return
end
EsoDoom.AotBlockInsnCounts[0x13748] = 2

EsoDoom.AotBlocks[0x13750] = function(S)
        -- 0x00013750 JAL
        S.R1 = 0x13754
        S.pc = 0x12678
        return
end
EsoDoom.AotBlockInsnCounts[0x13750] = 1

EsoDoom.AotBlocks[0x13754] = function(S)
        -- 0x00013754 JAL
        S.pc = 0x136f4
        return
end
EsoDoom.AotBlockInsnCounts[0x13754] = 1

EsoDoom.AotBlocks[0x13758] = function(S)
        -- 0x00013758 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001375c JAL
        S.pc = 0x1370c
        return
end
EsoDoom.AotBlockInsnCounts[0x13758] = 2

EsoDoom.AotBlocks[0x13760] = function(S)
        -- 0x00013760 LW
        S.R15 = S.mem[(S.R3 + (-1052))] or 0
        -- 0x00013764 BNE
        if S.R15 ~= S.R0 then S.pc = 0x137b0 else S.pc = 0x13768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13760] = 2

EsoDoom.AotBlocks[0x13768] = function(S)
        -- 0x00013768 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001376c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00013770 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00013774 JAL
        S.R1 = 0x13778
        S.pc = 0x127a4
        return
end
EsoDoom.AotBlockInsnCounts[0x13768] = 4

EsoDoom.AotBlocks[0x13774] = function(S)
        -- 0x00013774 JAL
        S.R1 = 0x13778
        S.pc = 0x127a4
        return
end
EsoDoom.AotBlockInsnCounts[0x13774] = 1

EsoDoom.AotBlocks[0x13778] = function(S)
        -- 0x00013778 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001377c BEQ
        if S.R10 == S.R0 then S.pc = 0x137a0 else S.pc = 0x13780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13778] = 2

EsoDoom.AotBlocks[0x13780] = function(S)
        -- 0x00013780 JAL
        S.R1 = 0x13784
        S.pc = 0x1df10
        return
end
EsoDoom.AotBlockInsnCounts[0x13780] = 1

EsoDoom.AotBlocks[0x13784] = function(S)
        -- 0x00013784 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013788 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001378c BNE
        if S.R15 ~= S.R0 then S.pc = 0x13774 else S.pc = 0x13790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13784] = 3

EsoDoom.AotBlocks[0x13790] = function(S)
        -- 0x00013790 JAL
        S.R1 = 0x13794
        S.pc = 0x172c4
        return
end
EsoDoom.AotBlockInsnCounts[0x13790] = 1

EsoDoom.AotBlocks[0x13794] = function(S)
        -- 0x00013794 JAL
        S.R1 = 0x13798
        S.pc = 0x127a4
        return
end
EsoDoom.AotBlockInsnCounts[0x13794] = 1

EsoDoom.AotBlocks[0x13798] = function(S)
        -- 0x00013798 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001379c BNE
        if S.R10 ~= S.R0 then S.pc = 0x13780 else S.pc = 0x137a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13798] = 2

EsoDoom.AotBlocks[0x137a0] = function(S)
        -- 0x000137a0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000137a4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000137a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000137ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137a0] = 4

EsoDoom.AotBlocks[0x137b0] = function(S)
        -- 0x000137b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137b0] = 1

EsoDoom.AotBlocks[0x137b4] = function(S)
        -- 0x000137b4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000137b8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000137bc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000137c0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000137c4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000137c8 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000137cc JAL
        S.R1 = 0x137d0
        S.pc = 0x1caf4
        return
end
EsoDoom.AotBlockInsnCounts[0x137b4] = 7

EsoDoom.AotBlocks[0x137d0] = function(S)
        -- 0x000137d0 JAL
        S.R1 = 0x137d4
        S.pc = 0x4b73c
        return
end
EsoDoom.AotBlockInsnCounts[0x137d0] = 1

EsoDoom.AotBlocks[0x137d4] = function(S)
        -- 0x000137d4 JAL
        S.R1 = 0x137d8
        S.pc = 0x1b7c8
        return
end
EsoDoom.AotBlockInsnCounts[0x137d4] = 1

EsoDoom.AotBlocks[0x137d8] = function(S)
        -- 0x000137d8 JAL
        S.R1 = 0x137dc
        S.pc = 0x1c548
        return
end
EsoDoom.AotBlockInsnCounts[0x137d8] = 1

EsoDoom.AotBlocks[0x137dc] = function(S)
        -- 0x000137dc JAL
        S.R1 = 0x137e0
        S.pc = 0x1c708
        return
end
EsoDoom.AotBlockInsnCounts[0x137dc] = 1

EsoDoom.AotBlocks[0x137e0] = function(S)
        -- 0x000137e0 JAL
        S.R1 = 0x137e4
        S.pc = 0x1c7f8
        return
end
EsoDoom.AotBlockInsnCounts[0x137e0] = 1

EsoDoom.AotBlocks[0x137e4] = function(S)
        -- 0x000137e4 JAL
        S.R1 = 0x137e8
        S.pc = 0x1c8c8
        return
end
EsoDoom.AotBlockInsnCounts[0x137e4] = 1

EsoDoom.AotBlocks[0x137e8] = function(S)
        -- 0x000137e8 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000137ec JAL
        S.R1 = 0x137f0
        S.pc = 0x1ca68
        return
end
EsoDoom.AotBlockInsnCounts[0x137e8] = 2

EsoDoom.AotBlocks[0x137f0] = function(S)
        -- 0x000137f0 LUI
        S.R15 = 0x499000
        -- 0x000137f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1468)), 0xFFFFFFFF)
        -- 0x000137f8 ADDI
        S.R14 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x000137fc SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00013800 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x00013804 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00013808 ADDI
        S.R14 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x0001380c LUI
        S.R10 = 0x64000
        -- 0x00013810 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x00013814 ADDI
        S.R11 = BitAnd((S.R3 + (-1396)), 0xFFFFFFFF)
        -- 0x00013818 ADDI
        S.R14 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0001381c ADDI
        S.R10 = BitAnd((S.R10 + (-384)), 0xFFFFFFFF)
        -- 0x00013820 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00013824 JAL
        S.R1 = 0x13828
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x137f0] = 14

EsoDoom.AotBlocks[0x13828] = function(S)
        -- 0x00013828 LUI
        S.R10 = 0x64000
        -- 0x0001382c ADDI
        S.R11 = BitAnd((S.R3 + (-1400)), 0xFFFFFFFF)
        -- 0x00013830 ADDI
        S.R10 = BitAnd((S.R10 + (-364)), 0xFFFFFFFF)
        -- 0x00013834 JAL
        S.R1 = 0x13838
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x13828] = 4

EsoDoom.AotBlocks[0x13838] = function(S)
        -- 0x00013838 LUI
        S.R10 = 0x64000
        -- 0x0001383c ADDI
        S.R11 = BitAnd((S.R3 + (-1404)), 0xFFFFFFFF)
        -- 0x00013840 ADDI
        S.R10 = BitAnd((S.R10 + (-348)), 0xFFFFFFFF)
        -- 0x00013844 JAL
        S.R1 = 0x13848
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x13838] = 4

EsoDoom.AotBlocks[0x13848] = function(S)
        -- 0x00013848 LUI
        S.R10 = 0x64000
        -- 0x0001384c ADDI
        S.R11 = BitAnd((S.R3 + (-488)), 0xFFFFFFFF)
        -- 0x00013850 ADDI
        S.R10 = BitAnd((S.R10 + (-332)), 0xFFFFFFFF)
        -- 0x00013854 JAL
        S.R1 = 0x13858
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x13848] = 4

EsoDoom.AotBlocks[0x13858] = function(S)
        -- 0x00013858 LUI
        S.R10 = 0x64000
        -- 0x0001385c ADDI
        S.R11 = BitAnd((S.R3 + (-1752)), 0xFFFFFFFF)
        -- 0x00013860 ADDI
        S.R10 = BitAnd((S.R10 + (-320)), 0xFFFFFFFF)
        -- 0x00013864 JAL
        S.R1 = 0x13868
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x13858] = 4

EsoDoom.AotBlocks[0x13868] = function(S)
        -- 0x00013868 LUI
        S.R10 = 0x64000
        -- 0x0001386c ADDI
        S.R11 = BitAnd((S.R3 + (-1756)), 0xFFFFFFFF)
        -- 0x00013870 ADDI
        S.R10 = BitAnd((S.R10 + (-296)), 0xFFFFFFFF)
        -- 0x00013874 JAL
        S.R1 = 0x13878
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x13868] = 4

EsoDoom.AotBlocks[0x13878] = function(S)
        -- 0x00013878 LUI
        S.R10 = 0x64000
        -- 0x0001387c ADDI
        S.R11 = BitAnd((S.R3 + (-1760)), 0xFFFFFFFF)
        -- 0x00013880 ADDI
        S.R10 = BitAnd((S.R10 + (-276)), 0xFFFFFFFF)
        -- 0x00013884 LUI
        S.R9 = 0x485000
        -- 0x00013888 LUI
        S.R18 = 0x64000
        -- 0x0001388c JAL
        S.R1 = 0x13890
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x13878] = 6

EsoDoom.AotBlocks[0x13890] = function(S)
        -- 0x00013890 ADDI
        S.R9 = BitAnd((S.R9 + (-1812)), 0xFFFFFFFF)
        -- 0x00013894 ADDI
        S.R18 = BitAnd((S.R18 + (-264)), 0xFFFFFFFF)
        -- 0x00013898 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001389c ADDI
        S.R19 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000138a0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000138a4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000138a8 ADDI
        S.R11 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000138ac ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000138b0 JAL
        S.R1 = 0x138b4
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x13890] = 9

EsoDoom.AotBlocks[0x138a0] = function(S)
        -- 0x000138a0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000138a4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000138a8 ADDI
        S.R11 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000138ac ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000138b0 JAL
        S.R1 = 0x138b4
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x138a0] = 5

EsoDoom.AotBlocks[0x138b4] = function(S)
        -- 0x000138b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000138b8 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000138bc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000138c0 JAL
        S.R1 = 0x138c4
        S.pc = 0x1c45c
        return
end
EsoDoom.AotBlockInsnCounts[0x138b4] = 4

EsoDoom.AotBlocks[0x138c4] = function(S)
        -- 0x000138c4 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x000138c8 BNE
        if S.R8 ~= S.R19 then S.pc = 0x138a0 else S.pc = 0x138cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x138c4] = 2

EsoDoom.AotBlocks[0x138cc] = function(S)
        -- 0x000138cc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000138d0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000138d4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000138d8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000138dc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000138e0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000138e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x138cc] = 7

EsoDoom.AotBlocks[0x138e8] = function(S)
        -- 0x000138e8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000138ec SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000138f0 JAL
        S.R1 = 0x138f4
        S.pc = 0x4b608
        return
end
EsoDoom.AotBlockInsnCounts[0x138e8] = 3

EsoDoom.AotBlocks[0x138f4] = function(S)
        -- 0x000138f4 JAL
        S.R1 = 0x138f8
        S.pc = 0x12c38
        return
end
EsoDoom.AotBlockInsnCounts[0x138f4] = 1

EsoDoom.AotBlocks[0x138f8] = function(S)
        -- 0x000138f8 LW
        S.R15 = S.mem[(S.R3 + (744))] or 0
        -- 0x000138fc BEQ
        if S.R15 == S.R0 then S.pc = 0x13914 else S.pc = 0x13900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x138f8] = 2

EsoDoom.AotBlocks[0x13900] = function(S)
        -- 0x00013900 LW
        S.R15 = S.mem[(S.R3 + (-756))] or 0
        -- 0x00013904 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13914 else S.pc = 0x13908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13900] = 2

EsoDoom.AotBlocks[0x13908] = function(S)
        -- 0x00013908 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001390c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013910 JAL
        S.pc = 0x13364
        return
end
EsoDoom.AotBlockInsnCounts[0x13908] = 3

EsoDoom.AotBlocks[0x13914] = function(S)
        -- 0x00013914 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013918 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001391c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13914] = 3

EsoDoom.AotBlocks[0x13920] = function(S)
        -- 0x00013920 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013924 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013928 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001392c BNE
        if S.R15 ~= S.R0 then S.pc = 0x139b4 else S.pc = 0x13930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13920] = 4

EsoDoom.AotBlocks[0x13928] = function(S)
        -- 0x00013928 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001392c BNE
        if S.R15 ~= S.R0 then S.pc = 0x139b4 else S.pc = 0x13930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13928] = 2

EsoDoom.AotBlocks[0x13930] = function(S)
        -- 0x00013930 LW
        S.R15 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00013934 BEQ
        if S.R15 == S.R0 then S.pc = 0x1393c else S.pc = 0x13938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13930] = 2

EsoDoom.AotBlocks[0x13938] = function(S)
        -- 0x00013938 JAL
        S.R1 = 0x1393c
        S.pc = 0x18e30
        return
end
EsoDoom.AotBlockInsnCounts[0x13938] = 1

EsoDoom.AotBlocks[0x1393c] = function(S)
        -- 0x0001393c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013940 SW
        S.mem[(S.R3 + (-1060))] = S.R14
        -- 0x00013944 JAL
        S.R1 = 0x13948
        S.pc = 0x12c38
        return
end
EsoDoom.AotBlockInsnCounts[0x1393c] = 3

EsoDoom.AotBlocks[0x13948] = function(S)
        -- 0x00013948 LW
        S.R10 = S.mem[(S.R3 + (-1160))] or 0
        -- 0x0001394c JAL
        S.R1 = 0x13950
        S.pc = 0x4b72c
        return
end
EsoDoom.AotBlockInsnCounts[0x13948] = 2

EsoDoom.AotBlocks[0x13950] = function(S)
        -- 0x00013950 JAL
        S.R1 = 0x13954
        S.pc = 0x4b730
        return
end
EsoDoom.AotBlockInsnCounts[0x13950] = 1

EsoDoom.AotBlocks[0x13954] = function(S)
        -- 0x00013954 LUI
        S.R10 = 0x13000
        -- 0x00013958 ADDI
        S.R10 = BitAnd((S.R10 + (724)), 0xFFFFFFFF)
        -- 0x0001395c JAL
        S.R1 = 0x13960
        S.pc = 0x4b734
        return
end
EsoDoom.AotBlockInsnCounts[0x13954] = 3

EsoDoom.AotBlocks[0x13960] = function(S)
        -- 0x00013960 JAL
        S.R1 = 0x13964
        S.pc = 0x4b480
        return
end
EsoDoom.AotBlockInsnCounts[0x13960] = 1

EsoDoom.AotBlocks[0x13964] = function(S)
        -- 0x00013964 JAL
        S.R1 = 0x13968
        S.pc = 0x4b738
        return
end
EsoDoom.AotBlockInsnCounts[0x13964] = 1

EsoDoom.AotBlocks[0x13968] = function(S)
        -- 0x00013968 JAL
        S.R1 = 0x1396c
        S.pc = 0x441dc
        return
end
EsoDoom.AotBlockInsnCounts[0x13968] = 1

EsoDoom.AotBlocks[0x1396c] = function(S)
        -- 0x0001396c JAL
        S.R1 = 0x13970
        S.pc = 0x3c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x1396c] = 1

EsoDoom.AotBlocks[0x13970] = function(S)
        -- 0x00013970 JAL
        S.R1 = 0x13974
        S.pc = 0x12b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x13970] = 1

EsoDoom.AotBlocks[0x13974] = function(S)
        -- 0x00013974 LW
        S.R15 = S.mem[(S.R3 + (-840))] or 0
        -- 0x00013978 BEQ
        if S.R15 == S.R0 then S.pc = 0x13984 else S.pc = 0x1397c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13974] = 2

EsoDoom.AotBlocks[0x1397c] = function(S)
        -- 0x0001397c LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013980 SW
        S.mem[(S.R3 + (-1764))] = S.R14
        -- 0x00013984 JAL
        S.R1 = 0x13988
        S.pc = 0x4b608
        return
end
EsoDoom.AotBlockInsnCounts[0x1397c] = 3

EsoDoom.AotBlocks[0x13984] = function(S)
        -- 0x00013984 JAL
        S.R1 = 0x13988
        S.pc = 0x4b608
        return
end
EsoDoom.AotBlockInsnCounts[0x13984] = 1

EsoDoom.AotBlocks[0x13988] = function(S)
        -- 0x00013988 JAL
        S.R1 = 0x1398c
        S.pc = 0x12c38
        return
end
EsoDoom.AotBlockInsnCounts[0x13988] = 1

EsoDoom.AotBlocks[0x1398c] = function(S)
        -- 0x0001398c LW
        S.R15 = S.mem[(S.R3 + (744))] or 0
        -- 0x00013990 BEQ
        if S.R15 == S.R0 then S.pc = 0x139a8 else S.pc = 0x13994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1398c] = 2

EsoDoom.AotBlocks[0x13994] = function(S)
        -- 0x00013994 LW
        S.R15 = S.mem[(S.R3 + (-756))] or 0
        -- 0x00013998 BNE
        if S.R15 ~= S.R0 then S.pc = 0x139a8 else S.pc = 0x1399c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13994] = 2

EsoDoom.AotBlocks[0x1399c] = function(S)
        -- 0x0001399c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000139a0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000139a4 JAL
        S.pc = 0x13364
        return
end
EsoDoom.AotBlockInsnCounts[0x1399c] = 3

EsoDoom.AotBlocks[0x139a8] = function(S)
        -- 0x000139a8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000139ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000139b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139a8] = 3

EsoDoom.AotBlocks[0x139b4] = function(S)
        -- 0x000139b4 LW
        S.R14 = S.mem[(S.R3 + (-708))] or 0
        -- 0x000139b8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000139bc BEQ
        if S.R14 == S.R15 then S.pc = 0x139e8 else S.pc = 0x139c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139b4] = 3

EsoDoom.AotBlocks[0x139c0] = function(S)
        -- 0x000139c0 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000139c4 LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x000139c8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000139cc BEQ
        if S.R14 == S.R0 then S.pc = 0x1393c else S.pc = 0x139d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139c0] = 4

EsoDoom.AotBlocks[0x139d0] = function(S)
        -- 0x000139d0 LUI
        S.R10 = 0x64000
        -- 0x000139d4 ADDI
        S.R10 = BitAnd((S.R10 + (-252)), 0xFFFFFFFF)
        -- 0x000139d8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000139dc JAL
        S.R1 = 0x139e0
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x139d0] = 4

EsoDoom.AotBlocks[0x139e0] = function(S)
        -- 0x000139e0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000139e4 JAL
        S.pc = 0x13930
        return
end
EsoDoom.AotBlockInsnCounts[0x139e0] = 2

EsoDoom.AotBlocks[0x139e8] = function(S)
        -- 0x000139e8 LUI
        S.R10 = 0x64000
        -- 0x000139ec ADDI
        S.R10 = BitAnd((S.R10 + (-252)), 0xFFFFFFFF)
        -- 0x000139f0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000139f4 JAL
        S.R1 = 0x139f8
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x139e8] = 4

EsoDoom.AotBlocks[0x139f8] = function(S)
        -- 0x000139f8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000139fc JAL
        S.pc = 0x13930
        return
end
EsoDoom.AotBlockInsnCounts[0x139f8] = 2

EsoDoom.AotBlocks[0x13a00] = function(S)
        -- 0x00013a00 LW
        S.R15 = S.mem[(S.R3 + (-1068))] or 0
        -- 0x00013a04 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00013a08 SW
        S.mem[(S.R3 + (-1068))] = S.R15
        -- 0x00013a0c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13a14 else S.pc = 0x13a10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a00] = 4

EsoDoom.AotBlocks[0x13a10] = function(S)
        -- 0x00013a10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a10] = 1

EsoDoom.AotBlocks[0x13a14] = function(S)
        -- 0x00013a14 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013a18 SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013a1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a14] = 3

EsoDoom.AotBlocks[0x13a20] = function(S)
        -- 0x00013a20 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013a24 SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013a28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a20] = 3

EsoDoom.AotBlocks[0x13a24] = function(S)
        -- 0x00013a24 SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013a28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a24] = 2

EsoDoom.AotBlocks[0x13a2c] = function(S)
        -- 0x00013a2c LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00013a30 LW
        S.R12 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00013a34 SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00013a38 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00013a3c LUI
        S.R15 = 0x498000
        -- 0x00013a40 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013a44 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00013a48 LW
        S.R14 = S.mem[(S.R3 + (-1064))] or 0
        -- 0x00013a4c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00013a50 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00013a54 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00013a58 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00013a5c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00013a60 ADDI
        S.R15 = BitAnd((S.R12 + (-6)), 0xFFFFFFFF)
        -- 0x00013a64 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013a68 SW
        S.mem[(S.R3 + (-1048))] = S.R0
        -- 0x00013a6c SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x00013a70 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00013a74 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00013a78 BGEU
        if S.R13 >= S.R15 then S.pc = 0x13b00 else S.pc = 0x13a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a2c] = 20

EsoDoom.AotBlocks[0x13a7c] = function(S)
        -- 0x00013a7c LUI
        S.R15 = 0x2aaab000
        -- 0x00013a80 ADDI
        S.R15 = BitAnd((S.R15 + (-1365)), 0xFFFFFFFF)
        -- 0x00013a84 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00013a88 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00013a8c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00013a90 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00013a94 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00013a98 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00013a9c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00013aa0 SW
        S.mem[(S.R3 + (-1064))] = S.R15
        -- 0x00013aa4 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00013aa8 BLTU
        if S.R14 < S.R15 then S.pc = 0x13ad0 else S.pc = 0x13aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a7c] = 12

EsoDoom.AotBlocks[0x13aa0] = function(S)
        -- 0x00013aa0 SW
        S.mem[(S.R3 + (-1064))] = S.R15
        -- 0x00013aa4 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00013aa8 BLTU
        if S.R14 < S.R15 then S.pc = 0x13ad0 else S.pc = 0x13aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x13aa0] = 3

EsoDoom.AotBlocks[0x13aac] = function(S)
        -- 0x00013aac LUI
        S.R14 = 0x6b000
        -- 0x00013ab0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00013ab4 ADDI
        S.R14 = BitAnd((S.R14 + (-1180)), 0xFFFFFFFF)
        -- 0x00013ab8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00013abc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00013ac0 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13aac] = 6

EsoDoom.AotBlocks[0x13ac4] = function(S)
        -- 0x00013ac4 LUI
        S.R10 = 0x64000
        -- 0x00013ac8 ADDI
        S.R10 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00013acc JAL
        S.R1 = 0x13ad0
        S.pc = 0x18fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x13ac4] = 3

EsoDoom.AotBlocks[0x13ad0] = function(S)
        -- 0x00013ad0 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013ad4 BEQ
        if S.R15 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ad0] = 2

EsoDoom.AotBlocks[0x13ad8] = function(S)
        -- 0x00013ad8 LW
        S.R10 = S.mem[(S.R3 + (-1072))] or 0
        -- 0x00013adc LUI
        S.R11 = 0x64000
        -- 0x00013ae0 ADDI
        S.R11 = BitAnd((S.R11 + (28)), 0xFFFFFFFF)
        -- 0x00013ae4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013ae8 JAL
        S.R1 = 0x13aec
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x13ad8] = 5

EsoDoom.AotBlocks[0x13aec] = function(S)
        -- 0x00013aec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013af0 BEQ
        if S.R10 == S.R0 then S.pc = 0x13b74 else S.pc = 0x13af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13aec] = 2

EsoDoom.AotBlocks[0x13af4] = function(S)
        -- 0x00013af4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013af8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013afc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13af4] = 3

EsoDoom.AotBlocks[0x13b00] = function(S)
        -- 0x00013b00 LUI
        S.R15 = 0x92492000
        -- 0x00013b04 ADDI
        S.R15 = BitAnd((S.R15 + (1171)), 0xFFFFFFFF)
        -- 0x00013b08 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00013b0c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00013b10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00013b14 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00013b18 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00013b1c SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00013b20 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00013b24 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00013b28 JAL
        S.pc = 0x13aa0
        return
end
EsoDoom.AotBlockInsnCounts[0x13b00] = 11

EsoDoom.AotBlocks[0x13b20] = function(S)
        -- 0x00013b20 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00013b24 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00013b28 JAL
        S.pc = 0x13aa0
        return
end
EsoDoom.AotBlockInsnCounts[0x13b20] = 3

EsoDoom.AotBlocks[0x13b2c] = function(S)
        -- 0x00013b2c LUI
        S.R10 = 0x64000
        -- 0x00013b30 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00013b34 JAL
        S.R1 = 0x13b38
        S.pc = 0x18fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x13b2c] = 3

EsoDoom.AotBlocks[0x13b38] = function(S)
        -- 0x00013b38 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013b3c BEQ
        if S.R15 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b38] = 2

EsoDoom.AotBlocks[0x13b40] = function(S)
        -- 0x00013b40 JAL
        S.pc = 0x13ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x13b40] = 1

EsoDoom.AotBlocks[0x13b44] = function(S)
        -- 0x00013b44 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00013b48 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013b4c BEQ
        if S.R14 == S.R15 then S.pc = 0x13c24 else S.pc = 0x13b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b44] = 3

EsoDoom.AotBlocks[0x13b50] = function(S)
        -- 0x00013b50 ADDI
        S.R12 = BitAnd((S.R0 + (170)), 0xFFFFFFFF)
        -- 0x00013b54 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013b58 SW
        S.mem[(S.R3 + (-1068))] = S.R12
        -- 0x00013b5c SW
        S.mem[(S.R3 + (-712))] = S.R14
        -- 0x00013b60 LW
        S.R13 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013b64 LUI
        S.R14 = 0x64000
        -- 0x00013b68 ADDI
        S.R14 = BitAnd((S.R14 + (28)), 0xFFFFFFFF)
        -- 0x00013b6c SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013b70 BEQ
        if S.R13 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b50] = 9

EsoDoom.AotBlocks[0x13b54] = function(S)
        -- 0x00013b54 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013b58 SW
        S.mem[(S.R3 + (-1068))] = S.R12
        -- 0x00013b5c SW
        S.mem[(S.R3 + (-712))] = S.R14
        -- 0x00013b60 LW
        S.R13 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013b64 LUI
        S.R14 = 0x64000
        -- 0x00013b68 ADDI
        S.R14 = BitAnd((S.R14 + (28)), 0xFFFFFFFF)
        -- 0x00013b6c SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013b70 BEQ
        if S.R13 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b54] = 8

EsoDoom.AotBlocks[0x13b60] = function(S)
        -- 0x00013b60 LW
        S.R13 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013b64 LUI
        S.R14 = 0x64000
        -- 0x00013b68 ADDI
        S.R14 = BitAnd((S.R14 + (28)), 0xFFFFFFFF)
        -- 0x00013b6c SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013b70 BEQ
        if S.R13 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b60] = 5

EsoDoom.AotBlocks[0x13b74] = function(S)
        -- 0x00013b74 LUI
        S.R10 = 0x64000
        -- 0x00013b78 ADDI
        S.R10 = BitAnd((S.R10 + (40)), 0xFFFFFFFF)
        -- 0x00013b7c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013b80 JAL
        S.R1 = 0x13b84
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x13b74] = 4

EsoDoom.AotBlocks[0x13b84] = function(S)
        -- 0x00013b84 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13af4 else S.pc = 0x13b88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b84] = 1

EsoDoom.AotBlocks[0x13b88] = function(S)
        -- 0x00013b88 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013b8c LUI
        S.R14 = 0x64000
        -- 0x00013b90 ADDI
        S.R14 = BitAnd((S.R14 + (52)), 0xFFFFFFFF)
        -- 0x00013b94 SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013b98 JAL
        S.pc = 0x13af4
        return
end
EsoDoom.AotBlockInsnCounts[0x13b88] = 5

EsoDoom.AotBlocks[0x13b9c] = function(S)
        -- 0x00013b9c LUI
        S.R10 = 0x64000
        -- 0x00013ba0 ADDI
        S.R10 = BitAnd((S.R10 + (-20)), 0xFFFFFFFF)
        -- 0x00013ba4 JAL
        S.R1 = 0x13ba8
        S.pc = 0x18fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x13b9c] = 3

EsoDoom.AotBlocks[0x13ba8] = function(S)
        -- 0x00013ba8 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013bac BEQ
        if S.R15 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ba8] = 2

EsoDoom.AotBlocks[0x13bb0] = function(S)
        -- 0x00013bb0 JAL
        S.pc = 0x13ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x13bb0] = 1

EsoDoom.AotBlocks[0x13bb4] = function(S)
        -- 0x00013bb4 LUI
        S.R15 = 0x64000
        -- 0x00013bb8 ADDI
        S.R15 = BitAnd((S.R15 + (-12)), 0xFFFFFFFF)
        -- 0x00013bbc SW
        S.mem[(S.R3 + (-1072))] = S.R15
        -- 0x00013bc0 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013bc4 ADDI
        S.R11 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013bc8 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013bcc SW
        S.mem[(S.R3 + (-1068))] = S.R11
        -- 0x00013bd0 SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x00013bd4 BEQ
        if S.R15 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13bb4] = 9

EsoDoom.AotBlocks[0x13bd8] = function(S)
        -- 0x00013bd8 JAL
        S.pc = 0x13ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x13bd8] = 1

EsoDoom.AotBlocks[0x13bdc] = function(S)
        -- 0x00013bdc LUI
        S.R10 = 0x64000
        -- 0x00013be0 ADDI
        S.R10 = BitAnd((S.R10 + (-4)), 0xFFFFFFFF)
        -- 0x00013be4 JAL
        S.R1 = 0x13be8
        S.pc = 0x18fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x13bdc] = 3

EsoDoom.AotBlocks[0x13be8] = function(S)
        -- 0x00013be8 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013bec BEQ
        if S.R15 == S.R0 then S.pc = 0x13af4 else S.pc = 0x13bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13be8] = 2

EsoDoom.AotBlocks[0x13bf0] = function(S)
        -- 0x00013bf0 JAL
        S.pc = 0x13ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x13bf0] = 1

EsoDoom.AotBlocks[0x13bf4] = function(S)
        -- 0x00013bf4 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00013bf8 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013bfc SW
        S.mem[(S.R3 + (-712))] = S.R15
        -- 0x00013c00 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013c04 BEQ
        if S.R14 == S.R13 then S.pc = 0x13c2c else S.pc = 0x13c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13bf4] = 5

EsoDoom.AotBlocks[0x13c08] = function(S)
        -- 0x00013c08 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013c0c SW
        S.mem[(S.R3 + (-1068))] = S.R12
        -- 0x00013c10 BEQ
        if S.R14 == S.R15 then S.pc = 0x13c38 else S.pc = 0x13c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c08] = 3

EsoDoom.AotBlocks[0x13c14] = function(S)
        -- 0x00013c14 LUI
        S.R15 = 0x64000
        -- 0x00013c18 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00013c1c SW
        S.mem[(S.R3 + (-1072))] = S.R15
        -- 0x00013c20 JAL
        S.pc = 0x13ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x13c14] = 4

EsoDoom.AotBlocks[0x13c24] = function(S)
        -- 0x00013c24 ADDI
        S.R12 = BitAnd((S.R0 + (385)), 0xFFFFFFFF)
        -- 0x00013c28 JAL
        S.pc = 0x13b54
        return
end
EsoDoom.AotBlockInsnCounts[0x13c24] = 2

EsoDoom.AotBlocks[0x13c2c] = function(S)
        -- 0x00013c2c ADDI
        S.R14 = BitAnd((S.R0 + (385)), 0xFFFFFFFF)
        -- 0x00013c30 SW
        S.mem[(S.R3 + (-1068))] = S.R14
        -- 0x00013c34 JAL
        S.pc = 0x13b60
        return
end
EsoDoom.AotBlockInsnCounts[0x13c2c] = 3

EsoDoom.AotBlocks[0x13c38] = function(S)
        -- 0x00013c38 LUI
        S.R15 = 0x64000
        -- 0x00013c3c ADDI
        S.R15 = BitAnd((S.R15 + (-12)), 0xFFFFFFFF)
        -- 0x00013c40 SW
        S.mem[(S.R3 + (-1072))] = S.R15
        -- 0x00013c44 JAL
        S.pc = 0x13ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x13c38] = 4

EsoDoom.AotBlocks[0x13c48] = function(S)
        -- 0x00013c48 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00013c4c ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00013c50 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013c54 SW
        S.mem[(S.R3 + (-1064))] = S.R12
        -- 0x00013c58 SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013c5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c48] = 6

EsoDoom.AotBlocks[0x13c60] = function(S)
        -- 0x00013c60 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013c64 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00013c68 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00013c6c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00013c70 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00013c74 BEQ
        if S.R15 == S.R14 then S.pc = 0x13cdc else S.pc = 0x13c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c60] = 6

EsoDoom.AotBlocks[0x13c78] = function(S)
        -- 0x00013c78 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x00013c7c BEQ
        if S.R15 == S.R0 then S.pc = 0x13cb4 else S.pc = 0x13c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c78] = 2

EsoDoom.AotBlocks[0x13c7c] = function(S)
        -- 0x00013c7c BEQ
        if S.R15 == S.R0 then S.pc = 0x13cb4 else S.pc = 0x13c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c7c] = 1

EsoDoom.AotBlocks[0x13c80] = function(S)
        -- 0x00013c80 LUI
        S.R10 = 0x64000
        -- 0x00013c84 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00013c88 ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013c8c ADDI
        S.R10 = BitAnd((S.R10 + (128)), 0xFFFFFFFF)
        -- 0x00013c90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013c94 SW
        S.mem[(S.R3 + (-1776))] = S.R8
        -- 0x00013c98 JAL
        S.R1 = 0x13c9c
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x13c80] = 7

EsoDoom.AotBlocks[0x13c9c] = function(S)
        -- 0x00013c9c BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13d6c else S.pc = 0x13ca0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c9c] = 1

EsoDoom.AotBlocks[0x13ca0] = function(S)
        -- 0x00013ca0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013ca4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013ca8 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013cac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013cb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ca0] = 5

EsoDoom.AotBlocks[0x13cb4] = function(S)
        -- 0x00013cb4 LUI
        S.R10 = 0x64000
        -- 0x00013cb8 ADDI
        S.R10 = BitAnd((S.R10 + (112)), 0xFFFFFFFF)
        -- 0x00013cbc JAL
        S.R1 = 0x13cc0
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x13cb4] = 3

EsoDoom.AotBlocks[0x13cc0] = function(S)
        -- 0x00013cc0 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13e2c else S.pc = 0x13cc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13cc0] = 1

EsoDoom.AotBlocks[0x13cc4] = function(S)
        -- 0x00013cc4 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013cc8 SW
        S.mem[(S.R3 + (-1776))] = S.R14
        -- 0x00013ccc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013cd0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013cd4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013cd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13cc4] = 6

EsoDoom.AotBlocks[0x13ccc] = function(S)
        -- 0x00013ccc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013cd0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013cd4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013cd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ccc] = 4

EsoDoom.AotBlocks[0x13cdc] = function(S)
        -- 0x00013cdc SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00013ce0 LW
        S.R21 = S.mem[(S.R3 + (720))] or 0
        -- 0x00013ce4 BEQ
        if S.R21 == S.R0 then S.pc = 0x13e6c else S.pc = 0x13ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13cdc] = 3

EsoDoom.AotBlocks[0x13ce8] = function(S)
        -- 0x00013ce8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00013cec SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00013cf0 LUI
        S.R19 = 0x64000
        -- 0x00013cf4 LUI
        S.R18 = 0x64000
        -- 0x00013cf8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00013cfc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00013d00 LW
        S.R8 = S.mem[(S.R3 + (724))] or 0
        -- 0x00013d04 ADDI
        S.R19 = BitAnd((S.R19 + (64)), 0xFFFFFFFF)
        -- 0x00013d08 ADDI
        S.R18 = BitAnd((S.R18 + (72)), 0xFFFFFFFF)
        -- 0x00013d0c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013d10 JAL
        S.pc = 0x13d28
        return
end
EsoDoom.AotBlockInsnCounts[0x13ce8] = 11

EsoDoom.AotBlocks[0x13d14] = function(S)
        -- 0x00013d14 JAL
        S.R1 = 0x13d18
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x13d14] = 1

EsoDoom.AotBlocks[0x13d18] = function(S)
        -- 0x00013d18 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00013d1c BEQ
        if S.R10 == S.R0 then S.pc = 0x13e54 else S.pc = 0x13d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d18] = 2

EsoDoom.AotBlocks[0x13d1c] = function(S)
        -- 0x00013d1c BEQ
        if S.R10 == S.R0 then S.pc = 0x13e54 else S.pc = 0x13d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d1c] = 1

EsoDoom.AotBlocks[0x13d20] = function(S)
        -- 0x00013d20 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x00013d24 BEQ
        if S.R9 == S.R21 then S.pc = 0x13e5c else S.pc = 0x13d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d20] = 2

EsoDoom.AotBlocks[0x13d28] = function(S)
        -- 0x00013d28 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00013d2c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00013d30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013d34 JAL
        S.R1 = 0x13d38
        S.pc = 0x540d0
        return
end
EsoDoom.AotBlockInsnCounts[0x13d28] = 4

EsoDoom.AotBlocks[0x13d38] = function(S)
        -- 0x00013d38 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013d3c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00013d40 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00013d44 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013d48 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13d14 else S.pc = 0x13d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d38] = 5

EsoDoom.AotBlocks[0x13d4c] = function(S)
        -- 0x00013d4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013d50 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013d54 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013d58 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013d5c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013d60 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013d64 SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013d68 JAL
        S.pc = 0x13c7c
        return
end
EsoDoom.AotBlockInsnCounts[0x13d4c] = 8

EsoDoom.AotBlocks[0x13d50] = function(S)
        -- 0x00013d50 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013d54 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013d58 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013d5c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013d60 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013d64 SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013d68 JAL
        S.pc = 0x13c7c
        return
end
EsoDoom.AotBlockInsnCounts[0x13d50] = 7

EsoDoom.AotBlocks[0x13d6c] = function(S)
        -- 0x00013d6c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00013d70 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00013d74 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00013d78 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00013d7c LW
        S.R9 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013d80 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00013d84 LUI
        S.R18 = 0x64000
        -- 0x00013d88 ADDI
        S.R11 = BitAnd((S.R18 + (136)), 0xFFFFFFFF)
        -- 0x00013d8c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013d90 JAL
        S.R1 = 0x13d94
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x13d6c] = 10

EsoDoom.AotBlocks[0x13d94] = function(S)
        -- 0x00013d94 BEQ
        if S.R10 == S.R0 then S.pc = 0x13e98 else S.pc = 0x13d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d94] = 1

EsoDoom.AotBlocks[0x13d98] = function(S)
        -- 0x00013d98 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00013d9c LUI
        S.R19 = 0x64000
        -- 0x00013da0 ADDI
        S.R11 = BitAnd((S.R19 + (144)), 0xFFFFFFFF)
        -- 0x00013da4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013da8 JAL
        S.R1 = 0x13dac
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x13d98] = 5

EsoDoom.AotBlocks[0x13dac] = function(S)
        -- 0x00013dac BEQ
        if S.R10 == S.R0 then S.pc = 0x13e90 else S.pc = 0x13db0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13dac] = 1

EsoDoom.AotBlocks[0x13db0] = function(S)
        -- 0x00013db0 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00013db4 LUI
        S.R21 = 0x64000
        -- 0x00013db8 ADDI
        S.R11 = BitAnd((S.R21 + (148)), 0xFFFFFFFF)
        -- 0x00013dbc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013dc0 JAL
        S.R1 = 0x13dc4
        S.pc = 0x53f24
        return
end
EsoDoom.AotBlockInsnCounts[0x13db0] = 5

EsoDoom.AotBlocks[0x13dc4] = function(S)
        -- 0x00013dc4 BEQ
        if S.R10 == S.R0 then S.pc = 0x13ec0 else S.pc = 0x13dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13dc4] = 1

EsoDoom.AotBlocks[0x13dc8] = function(S)
        -- 0x00013dc8 LUI
        S.R10 = 0x64000
        -- 0x00013dcc ADDI
        S.R10 = BitAnd((S.R10 + (160)), 0xFFFFFFFF)
        -- 0x00013dd0 JAL
        S.R1 = 0x13dd4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x13dc8] = 3

EsoDoom.AotBlocks[0x13dd4] = function(S)
        -- 0x00013dd4 LUI
        S.R8 = 0x64000
        -- 0x00013dd8 ADDI
        S.R11 = BitAnd((S.R18 + (136)), 0xFFFFFFFF)
        -- 0x00013ddc ADDI
        S.R10 = BitAnd((S.R8 + (188)), 0xFFFFFFFF)
        -- 0x00013de0 JAL
        S.R1 = 0x13de4
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x13dd4] = 4

EsoDoom.AotBlocks[0x13de4] = function(S)
        -- 0x00013de4 ADDI
        S.R11 = BitAnd((S.R19 + (144)), 0xFFFFFFFF)
        -- 0x00013de8 ADDI
        S.R10 = BitAnd((S.R8 + (188)), 0xFFFFFFFF)
        -- 0x00013dec JAL
        S.R1 = 0x13df0
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x13de4] = 3

EsoDoom.AotBlocks[0x13df0] = function(S)
        -- 0x00013df0 ADDI
        S.R11 = BitAnd((S.R21 + (148)), 0xFFFFFFFF)
        -- 0x00013df4 ADDI
        S.R10 = BitAnd((S.R8 + (188)), 0xFFFFFFFF)
        -- 0x00013df8 JAL
        S.R1 = 0x13dfc
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x13df0] = 3

EsoDoom.AotBlocks[0x13dfc] = function(S)
        -- 0x00013dfc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013e00 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013e04 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013e08 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013e0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013e10 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013e14 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013e18 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013e1c LUI
        S.R10 = 0x64000
        -- 0x00013e20 ADDI
        S.R10 = BitAnd((S.R10 + (196)), 0xFFFFFFFF)
        -- 0x00013e24 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013e28 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x13dfc] = 12

EsoDoom.AotBlocks[0x13e2c] = function(S)
        -- 0x00013e2c LUI
        S.R10 = 0x64000
        -- 0x00013e30 ADDI
        S.R10 = BitAnd((S.R10 + (120)), 0xFFFFFFFF)
        -- 0x00013e34 JAL
        S.R1 = 0x13e38
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x13e2c] = 3

EsoDoom.AotBlocks[0x13e38] = function(S)
        -- 0x00013e38 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13e88 else S.pc = 0x13e3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13e38] = 1

EsoDoom.AotBlocks[0x13e3c] = function(S)
        -- 0x00013e3c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013e40 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013e44 SW
        S.mem[(S.R3 + (-1776))] = S.R14
        -- 0x00013e48 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013e4c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013e50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13e3c] = 6

EsoDoom.AotBlocks[0x13e54] = function(S)
        -- 0x00013e54 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013e58 JAL
        S.pc = 0x13d50
        return
end
EsoDoom.AotBlockInsnCounts[0x13e54] = 2

EsoDoom.AotBlocks[0x13e5c] = function(S)
        -- 0x00013e5c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013e60 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013e64 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013e68 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013e6c LUI
        S.R10 = 0x64000
        -- 0x00013e70 ADDI
        S.R10 = BitAnd((S.R10 + (80)), 0xFFFFFFFF)
        -- 0x00013e74 JAL
        S.R1 = 0x13e78
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x13e5c] = 7

EsoDoom.AotBlocks[0x13e6c] = function(S)
        -- 0x00013e6c LUI
        S.R10 = 0x64000
        -- 0x00013e70 ADDI
        S.R10 = BitAnd((S.R10 + (80)), 0xFFFFFFFF)
        -- 0x00013e74 JAL
        S.R1 = 0x13e78
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x13e6c] = 3

EsoDoom.AotBlocks[0x13e78] = function(S)
        -- 0x00013e78 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00013e7c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013e80 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x00013e84 JAL
        S.pc = 0x13c7c
        return
end
EsoDoom.AotBlockInsnCounts[0x13e78] = 4

EsoDoom.AotBlocks[0x13e88] = function(S)
        -- 0x00013e88 SW
        S.mem[(S.R3 + (-1776))] = S.R0
        -- 0x00013e8c JAL
        S.pc = 0x13ccc
        return
end
EsoDoom.AotBlockInsnCounts[0x13e88] = 2

EsoDoom.AotBlocks[0x13e90] = function(S)
        -- 0x00013e90 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013e94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013e98 LUI
        S.R15 = 0x6b000
        -- 0x00013e9c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00013ea0 ADDI
        S.R15 = BitAnd((S.R15 + (-1152)), 0xFFFFFFFF)
        -- 0x00013ea4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00013ea8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013eac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013eb0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013eb4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013eb8 SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013ebc JAL
        S.pc = 0x13ccc
        return
end
EsoDoom.AotBlockInsnCounts[0x13e90] = 12

EsoDoom.AotBlocks[0x13e98] = function(S)
        -- 0x00013e98 LUI
        S.R15 = 0x6b000
        -- 0x00013e9c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00013ea0 ADDI
        S.R15 = BitAnd((S.R15 + (-1152)), 0xFFFFFFFF)
        -- 0x00013ea4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00013ea8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013eac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013eb0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013eb4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013eb8 SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013ebc JAL
        S.pc = 0x13ccc
        return
end
EsoDoom.AotBlockInsnCounts[0x13e98] = 10

EsoDoom.AotBlocks[0x13ec0] = function(S)
        -- 0x00013ec0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013ec4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013ec8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013ecc JAL
        S.pc = 0x13e98
        return
end
EsoDoom.AotBlockInsnCounts[0x13ec0] = 4

EsoDoom.AotBlocks[0x13ed0] = function(S)
        -- 0x00013ed0 LUI
        S.R10 = 0x64000
        -- 0x00013ed4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00013ed8 ADDI
        S.R10 = BitAnd((S.R10 + (228)), 0xFFFFFFFF)
        -- 0x00013edc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00013ee0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00013ee4 JAL
        S.R1 = 0x13ee8
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x13ed0] = 6

EsoDoom.AotBlocks[0x13ee8] = function(S)
        -- 0x00013ee8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013eec LUI
        S.R10 = 0x64000
        -- 0x00013ef0 ADDI
        S.R10 = BitAnd((S.R10 + (240)), 0xFFFFFFFF)
        -- 0x00013ef4 JAL
        S.R1 = 0x13ef8
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x13ee8] = 4

EsoDoom.AotBlocks[0x13ef8] = function(S)
        -- 0x00013ef8 LW
        S.R12 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00013efc LUI
        S.R15 = 0x64000
        -- 0x00013f00 ADDI
        S.R15 = BitAnd((S.R15 + (248)), 0xFFFFFFFF)
        -- 0x00013f04 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xfffffffb)
        -- 0x00013f08 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013f0c BEQ
        if S.R13 == S.R0 then S.pc = 0x13f34 else S.pc = 0x13f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ef8] = 6

EsoDoom.AotBlocks[0x13f10] = function(S)
        -- 0x00013f10 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13f7c else S.pc = 0x13f14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f10] = 1

EsoDoom.AotBlocks[0x13f14] = function(S)
        -- 0x00013f14 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13fb4 else S.pc = 0x13f18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f14] = 1

EsoDoom.AotBlocks[0x13f18] = function(S)
        -- 0x00013f18 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013f1c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013f20 LUI
        S.R15 = 0x64000
        -- 0x00013f24 ADDI
        S.R15 = BitAnd((S.R15 + (-648)), 0xFFFFFFFF)
        -- 0x00013f28 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013f2c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013f30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f18] = 7

EsoDoom.AotBlocks[0x13f34] = function(S)
        -- 0x00013f34 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13f54 else S.pc = 0x13f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f34] = 1

EsoDoom.AotBlocks[0x13f38] = function(S)
        -- 0x00013f38 LUI
        S.R15 = 0x64000
        -- 0x00013f3c ADDI
        S.R15 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x00013f40 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013f44 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013f48 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013f4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013f50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f38] = 7

EsoDoom.AotBlocks[0x13f44] = function(S)
        -- 0x00013f44 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013f48 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013f4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013f50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f44] = 4

EsoDoom.AotBlocks[0x13f54] = function(S)
        -- 0x00013f54 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00013f58 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013f5c BEQ
        if S.R15 == S.R13 then S.pc = 0x13fa4 else S.pc = 0x13f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f54] = 3

EsoDoom.AotBlocks[0x13f60] = function(S)
        -- 0x00013f60 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013f64 BEQ
        if S.R15 == S.R13 then S.pc = 0x13fd4 else S.pc = 0x13f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f60] = 2

EsoDoom.AotBlocks[0x13f68] = function(S)
        -- 0x00013f68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13f44 else S.pc = 0x13f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f68] = 1

EsoDoom.AotBlocks[0x13f6c] = function(S)
        -- 0x00013f6c LUI
        S.R15 = 0x64000
        -- 0x00013f70 ADDI
        S.R15 = BitAnd((S.R15 + (292)), 0xFFFFFFFF)
        -- 0x00013f74 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013f78 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13f6c] = 4

EsoDoom.AotBlocks[0x13f7c] = function(S)
        -- 0x00013f7c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013f80 BEQ
        if S.R13 == S.R15 then S.pc = 0x13fc4 else S.pc = 0x13f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f7c] = 2

EsoDoom.AotBlocks[0x13f84] = function(S)
        -- 0x00013f84 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013f88 BEQ
        if S.R12 == S.R15 then S.pc = 0x13fe4 else S.pc = 0x13f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f84] = 2

EsoDoom.AotBlocks[0x13f8c] = function(S)
        -- 0x00013f8c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013f90 BNE
        if S.R12 ~= S.R15 then S.pc = 0x13f44 else S.pc = 0x13f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f8c] = 2

EsoDoom.AotBlocks[0x13f94] = function(S)
        -- 0x00013f94 LUI
        S.R15 = 0x64000
        -- 0x00013f98 ADDI
        S.R15 = BitAnd((S.R15 + (360)), 0xFFFFFFFF)
        -- 0x00013f9c SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013fa0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13f94] = 4

EsoDoom.AotBlocks[0x13f9c] = function(S)
        -- 0x00013f9c SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013fa0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13f9c] = 2

EsoDoom.AotBlocks[0x13fa4] = function(S)
        -- 0x00013fa4 LUI
        S.R15 = 0x64000
        -- 0x00013fa8 ADDI
        S.R15 = BitAnd((S.R15 + (256)), 0xFFFFFFFF)
        -- 0x00013fac SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013fb0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13fa4] = 4

EsoDoom.AotBlocks[0x13fb4] = function(S)
        -- 0x00013fb4 LUI
        S.R15 = 0x64000
        -- 0x00013fb8 ADDI
        S.R15 = BitAnd((S.R15 + (-624)), 0xFFFFFFFF)
        -- 0x00013fbc SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013fc0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13fb4] = 4

EsoDoom.AotBlocks[0x13fc4] = function(S)
        -- 0x00013fc4 LUI
        S.R15 = 0x64000
        -- 0x00013fc8 ADDI
        S.R15 = BitAnd((S.R15 + (308)), 0xFFFFFFFF)
        -- 0x00013fcc SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013fd0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13fc4] = 4

EsoDoom.AotBlocks[0x13fd4] = function(S)
        -- 0x00013fd4 LUI
        S.R15 = 0x64000
        -- 0x00013fd8 ADDI
        S.R15 = BitAnd((S.R15 + (276)), 0xFFFFFFFF)
        -- 0x00013fdc SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013fe0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13fd4] = 4

EsoDoom.AotBlocks[0x13fe4] = function(S)
        -- 0x00013fe4 LUI
        S.R15 = 0x64000
        -- 0x00013fe8 ADDI
        S.R15 = BitAnd((S.R15 + (332)), 0xFFFFFFFF)
        -- 0x00013fec SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013ff0 JAL
        S.pc = 0x13f44
        return
end
EsoDoom.AotBlockInsnCounts[0x13fe4] = 4

EsoDoom.AotBlocks[0x13ff4] = function(S)
        -- 0x00013ff4 LUI
        S.R10 = 0x13000
        -- 0x00013ff8 ADDI
        S.R2 = BitAnd((S.R2 + (-304)), 0xFFFFFFFF)
        -- 0x00013ffc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014000 ADDI
        S.R10 = BitAnd((S.R10 + (776)), 0xFFFFFFFF)
        -- 0x00014004 SW
        S.mem[(S.R2 + (300))] = S.R1
        -- 0x00014008 SW
        S.mem[(S.R2 + (296))] = S.R8
        -- 0x0001400c SW
        S.mem[(S.R2 + (292))] = S.R9
        -- 0x00014010 SW
        S.mem[(S.R2 + (288))] = S.R18
        -- 0x00014014 SW
        S.mem[(S.R2 + (284))] = S.R19
        -- 0x00014018 SW
        S.mem[(S.R2 + (280))] = S.R20
        -- 0x0001401c SW
        S.mem[(S.R2 + (276))] = S.R21
        -- 0x00014020 SW
        S.mem[(S.R2 + (272))] = S.R22
        -- 0x00014024 JAL
        S.R1 = 0x14028
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x13ff4] = 13

EsoDoom.AotBlocks[0x14000] = function(S)
        -- 0x00014000 ADDI
        S.R10 = BitAnd((S.R10 + (776)), 0xFFFFFFFF)
        -- 0x00014004 SW
        S.mem[(S.R2 + (300))] = S.R1
        -- 0x00014008 SW
        S.mem[(S.R2 + (296))] = S.R8
        -- 0x0001400c SW
        S.mem[(S.R2 + (292))] = S.R9
        -- 0x00014010 SW
        S.mem[(S.R2 + (288))] = S.R18
        -- 0x00014014 SW
        S.mem[(S.R2 + (284))] = S.R19
        -- 0x00014018 SW
        S.mem[(S.R2 + (280))] = S.R20
        -- 0x0001401c SW
        S.mem[(S.R2 + (276))] = S.R21
        -- 0x00014020 SW
        S.mem[(S.R2 + (272))] = S.R22
        -- 0x00014024 JAL
        S.R1 = 0x14028
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x14000] = 10

EsoDoom.AotBlocks[0x14028] = function(S)
        -- 0x00014028 LUI
        S.R10 = 0x64000
        -- 0x0001402c ADDI
        S.R10 = BitAnd((S.R10 + (532)), 0xFFFFFFFF)
        -- 0x00014030 JAL
        S.R1 = 0x14034
        S.pc = 0x1b908
        return
end
EsoDoom.AotBlockInsnCounts[0x14028] = 3

EsoDoom.AotBlocks[0x14034] = function(S)
        -- 0x00014034 LUI
        S.R10 = 0x64000
        -- 0x00014038 ADDI
        S.R10 = BitAnd((S.R10 + (552)), 0xFFFFFFFF)
        -- 0x0001403c JAL
        S.R1 = 0x14040
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14034] = 3

EsoDoom.AotBlocks[0x14040] = function(S)
        -- 0x00014040 JAL
        S.R1 = 0x14044
        S.pc = 0x4ade4
        return
end
EsoDoom.AotBlockInsnCounts[0x14040] = 1

EsoDoom.AotBlocks[0x14044] = function(S)
        -- 0x00014044 LUI
        S.R10 = 0x64000
        -- 0x00014048 ADDI
        S.R10 = BitAnd((S.R10 + (600)), 0xFFFFFFFF)
        -- 0x0001404c JAL
        S.R1 = 0x14050
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14044] = 3

EsoDoom.AotBlocks[0x14050] = function(S)
        -- 0x00014050 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014054 LUI
        S.R10 = 0x64000
        -- 0x00014058 ADDI
        S.R10 = BitAnd((S.R10 + (612)), 0xFFFFFFFF)
        -- 0x0001405c SW
        S.mem[(S.R3 + (-1016))] = S.R14
        -- 0x00014060 JAL
        S.R1 = 0x14064
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14050] = 5

EsoDoom.AotBlocks[0x14064] = function(S)
        -- 0x00014064 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014068 LUI
        S.R10 = 0x64000
        -- 0x0001406c ADDI
        S.R10 = BitAnd((S.R10 + (624)), 0xFFFFFFFF)
        -- 0x00014070 SW
        S.mem[(S.R3 + (-1020))] = S.R14
        -- 0x00014074 JAL
        S.R1 = 0x14078
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14064] = 5

EsoDoom.AotBlocks[0x14078] = function(S)
        -- 0x00014078 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001407c LUI
        S.R10 = 0x64000
        -- 0x00014080 ADDI
        S.R10 = BitAnd((S.R10 + (632)), 0xFFFFFFFF)
        -- 0x00014084 SW
        S.mem[(S.R3 + (-1024))] = S.R14
        -- 0x00014088 JAL
        S.R1 = 0x1408c
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14078] = 5

EsoDoom.AotBlocks[0x1408c] = function(S)
        -- 0x0001408c SW
        S.mem[(S.R3 + (-1012))] = S.R10
        -- 0x00014090 JAL
        S.R1 = 0x14094
        S.pc = 0x4b740
        return
end
EsoDoom.AotBlockInsnCounts[0x1408c] = 2

EsoDoom.AotBlocks[0x14094] = function(S)
        -- 0x00014094 LUI
        S.R10 = 0x64000
        -- 0x00014098 ADDI
        S.R10 = BitAnd((S.R10 + (644)), 0xFFFFFFFF)
        -- 0x0001409c JAL
        S.R1 = 0x140a0
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14094] = 3

EsoDoom.AotBlocks[0x140a0] = function(S)
        -- 0x000140a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x140ac else S.pc = 0x140a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x140a0] = 1

EsoDoom.AotBlocks[0x140a4] = function(S)
        -- 0x000140a4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000140a8 SW
        S.mem[(S.R3 + (-768))] = S.R14
        -- 0x000140ac LUI
        S.R10 = 0x64000
        -- 0x000140b0 ADDI
        S.R10 = BitAnd((S.R10 + (656)), 0xFFFFFFFF)
        -- 0x000140b4 JAL
        S.R1 = 0x140b8
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x140a4] = 5

EsoDoom.AotBlocks[0x140ac] = function(S)
        -- 0x000140ac LUI
        S.R10 = 0x64000
        -- 0x000140b0 ADDI
        S.R10 = BitAnd((S.R10 + (656)), 0xFFFFFFFF)
        -- 0x000140b4 JAL
        S.R1 = 0x140b8
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x140ac] = 3

EsoDoom.AotBlocks[0x140b8] = function(S)
        -- 0x000140b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x140c4 else S.pc = 0x140bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x140b8] = 1

EsoDoom.AotBlocks[0x140bc] = function(S)
        -- 0x000140bc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000140c0 SW
        S.mem[(S.R3 + (-768))] = S.R14
        -- 0x000140c4 LW
        S.R15 = S.mem[(S.R3 + (-1012))] or 0
        -- 0x000140c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x14878 else S.pc = 0x140cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x140bc] = 4

EsoDoom.AotBlocks[0x140c4] = function(S)
        -- 0x000140c4 LW
        S.R15 = S.mem[(S.R3 + (-1012))] or 0
        -- 0x000140c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x14878 else S.pc = 0x140cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x140c4] = 2

EsoDoom.AotBlocks[0x140cc] = function(S)
        -- 0x000140cc LUI
        S.R10 = 0x64000
        -- 0x000140d0 ADDI
        S.R10 = BitAnd((S.R10 + (692)), 0xFFFFFFFF)
        -- 0x000140d4 JAL
        S.R1 = 0x140d8
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x140cc] = 3

EsoDoom.AotBlocks[0x140d8] = function(S)
        -- 0x000140d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x1417c else S.pc = 0x140dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x140d8] = 1

EsoDoom.AotBlocks[0x140dc] = function(S)
        -- 0x000140dc LW
        S.R15 = S.mem[(S.R3 + (-612))] or 0
        -- 0x000140e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000140e4 BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14930 else S.pc = 0x140e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x140dc] = 3

EsoDoom.AotBlocks[0x140e8] = function(S)
        -- 0x000140e8 ADDI
        S.R8 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000140ec LUI
        S.R10 = 0x64000
        -- 0x000140f0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000140f4 ADDI
        S.R10 = BitAnd((S.R10 + (700)), 0xFFFFFFFF)
        -- 0x000140f8 JAL
        S.R1 = 0x140fc
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x140e8] = 5

EsoDoom.AotBlocks[0x140ec] = function(S)
        -- 0x000140ec LUI
        S.R10 = 0x64000
        -- 0x000140f0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000140f4 ADDI
        S.R10 = BitAnd((S.R10 + (700)), 0xFFFFFFFF)
        -- 0x000140f8 JAL
        S.R1 = 0x140fc
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x140ec] = 4

EsoDoom.AotBlocks[0x140fc] = function(S)
        -- 0x000140fc ADDI
        S.R12 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00014100 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00014104 ADDI
        S.R10 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00014108 LW
        S.R16 = S.mem[(S.R12 + (4))] or 0
        -- 0x0001410c LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00014110 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00014114 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00014118 LUI
        S.R11 = 0x51eb8000
        -- 0x0001411c ADDI
        S.R11 = BitAnd((S.R11 + (1311)), 0xFFFFFFFF)
        -- 0x00014120 MUL
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00014124 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00014128 MUL
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001412c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00014130 MUL
        do local a = S.R8; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00014134 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00014138 MULH
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0001413c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00014140 MULH
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x00014144 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00014148 SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x0001414c SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00014150 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00014154 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x00014158 SUB
        S.R13 = BitAnd((S.R13 - S.R28), 0xFFFFFFFF)
        -- 0x0001415c SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00014160 MULH
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R8 = math.floor(p / 0x100000000) end
        -- 0x00014164 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00014168 SUB
        S.R14 = BitAnd((S.R14 - S.R6), 0xFFFFFFFF)
        -- 0x0001416c SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x00014170 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 5), 0xFFFFFFFF)
        -- 0x00014174 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00014178 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0001417c LUI
        S.R10 = 0x64000
        -- 0x00014180 ADDI
        S.R10 = BitAnd((S.R10 + (720)), 0xFFFFFFFF)
        -- 0x00014184 JAL
        S.R1 = 0x14188
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x140fc] = 35

EsoDoom.AotBlocks[0x1417c] = function(S)
        -- 0x0001417c LUI
        S.R10 = 0x64000
        -- 0x00014180 ADDI
        S.R10 = BitAnd((S.R10 + (720)), 0xFFFFFFFF)
        -- 0x00014184 JAL
        S.R1 = 0x14188
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1417c] = 3

EsoDoom.AotBlocks[0x14188] = function(S)
        -- 0x00014188 JAL
        S.R1 = 0x1418c
        S.pc = 0x441d0
        return
end
EsoDoom.AotBlockInsnCounts[0x14188] = 1

EsoDoom.AotBlocks[0x1418c] = function(S)
        -- 0x0001418c LUI
        S.R10 = 0x64000
        -- 0x00014190 ADDI
        S.R10 = BitAnd((S.R10 + (748)), 0xFFFFFFFF)
        -- 0x00014194 JAL
        S.R1 = 0x14198
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1418c] = 3

EsoDoom.AotBlocks[0x14198] = function(S)
        -- 0x00014198 LUI
        S.R11 = 0x64000
        -- 0x0001419c LUI
        S.R10 = 0x64000
        -- 0x000141a0 ADDI
        S.R11 = BitAnd((S.R11 + (788)), 0xFFFFFFFF)
        -- 0x000141a4 ADDI
        S.R10 = BitAnd((S.R10 + (808)), 0xFFFFFFFF)
        -- 0x000141a8 JAL
        S.R1 = 0x141ac
        S.pc = 0x1c364
        return
end
EsoDoom.AotBlockInsnCounts[0x14198] = 5

EsoDoom.AotBlocks[0x141a0] = function(S)
        -- 0x000141a0 ADDI
        S.R11 = BitAnd((S.R11 + (788)), 0xFFFFFFFF)
        -- 0x000141a4 ADDI
        S.R10 = BitAnd((S.R10 + (808)), 0xFFFFFFFF)
        -- 0x000141a8 JAL
        S.R1 = 0x141ac
        S.pc = 0x1c364
        return
end
EsoDoom.AotBlockInsnCounts[0x141a0] = 3

EsoDoom.AotBlocks[0x141ac] = function(S)
        -- 0x000141ac JAL
        S.R1 = 0x141b0
        S.pc = 0x137b4
        return
end
EsoDoom.AotBlockInsnCounts[0x141ac] = 1

EsoDoom.AotBlocks[0x141b0] = function(S)
        -- 0x000141b0 JAL
        S.R1 = 0x141b4
        S.pc = 0x1c374
        return
end
EsoDoom.AotBlockInsnCounts[0x141b0] = 1

EsoDoom.AotBlocks[0x141b4] = function(S)
        -- 0x000141b4 LUI
        S.R10 = 0x1c000
        -- 0x000141b8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000141bc ADDI
        S.R10 = BitAnd((S.R10 + (880)), 0xFFFFFFFF)
        -- 0x000141c0 JAL
        S.R1 = 0x141c4
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x141b4] = 4

EsoDoom.AotBlocks[0x141c4] = function(S)
        -- 0x000141c4 LUI
        S.R15 = 0x64000
        -- 0x000141c8 LUI
        S.R10 = 0x64000
        -- 0x000141cc ADDI
        S.R15 = BitAnd((S.R15 + (-600)), 0xFFFFFFFF)
        -- 0x000141d0 ADDI
        S.R10 = BitAnd((S.R10 + (820)), 0xFFFFFFFF)
        -- 0x000141d4 SW
        S.mem[(S.R3 + (-1008))] = S.R15
        -- 0x000141d8 SW
        S.mem[(S.R3 + (-1156))] = S.R0
        -- 0x000141dc SW
        S.mem[(S.R3 + (-1164))] = S.R0
        -- 0x000141e0 JAL
        S.R1 = 0x141e4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x141c4] = 8

EsoDoom.AotBlocks[0x141e4] = function(S)
        -- 0x000141e4 LW
        S.R15 = S.mem[(S.R3 + (-1804))] or 0
        -- 0x000141e8 LUI
        S.R10 = 0x64000
        -- 0x000141ec ADDI
        S.R10 = BitAnd((S.R10 + (844)), 0xFFFFFFFF)
        -- 0x000141f0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000141f4 JAL
        S.R1 = 0x141f8
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x141e4] = 5

EsoDoom.AotBlocks[0x141f8] = function(S)
        -- 0x000141f8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000141fc LUI
        S.R10 = 0x7c000
        -- 0x00014200 ADDI
        S.R10 = BitAnd((S.R10 + (-596)), 0xFFFFFFFF)
        -- 0x00014204 JAL
        S.R1 = 0x14208
        S.pc = 0x49f7c
        return
end
EsoDoom.AotBlockInsnCounts[0x141f8] = 4

EsoDoom.AotBlocks[0x14208] = function(S)
        -- 0x00014208 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001420c JAL
        S.R1 = 0x14210
        S.pc = 0x4ac0c
        return
end
EsoDoom.AotBlockInsnCounts[0x14208] = 2

EsoDoom.AotBlocks[0x14210] = function(S)
        -- 0x00014210 JAL
        S.R1 = 0x14214
        S.pc = 0x13c60
        return
end
EsoDoom.AotBlockInsnCounts[0x14210] = 1

EsoDoom.AotBlocks[0x14214] = function(S)
        -- 0x00014214 LUI
        S.R10 = 0x64000
        -- 0x00014218 ADDI
        S.R10 = BitAnd((S.R10 + (872)), 0xFFFFFFFF)
        -- 0x0001421c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014220 JAL
        S.R1 = 0x14224
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14214] = 4

EsoDoom.AotBlocks[0x14224] = function(S)
        -- 0x00014224 BEQ
        if S.R10 == S.R0 then S.pc = 0x1434c else S.pc = 0x14228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14224] = 1

EsoDoom.AotBlocks[0x14228] = function(S)
        -- 0x00014228 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001422c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00014230 SLLI
        S.R9 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014234 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00014238 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001423c LUI
        S.R11 = 0x64000
        -- 0x00014240 ADDI
        S.R11 = BitAnd((S.R11 + (888)), 0xFFFFFFFF)
        -- 0x00014244 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014248 JAL
        S.R1 = 0x1424c
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x14228] = 9

EsoDoom.AotBlocks[0x1424c] = function(S)
        -- 0x0001424c BEQ
        if S.R10 == S.R0 then S.pc = 0x147b4 else S.pc = 0x14250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1424c] = 1

EsoDoom.AotBlocks[0x14250] = function(S)
        -- 0x00014250 LUI
        S.R11 = 0x64000
        -- 0x00014254 ADDI
        S.R11 = BitAnd((S.R11 + (896)), 0xFFFFFFFF)
        -- 0x00014258 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001425c JAL
        S.R1 = 0x14260
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x14250] = 4

EsoDoom.AotBlocks[0x14260] = function(S)
        -- 0x00014260 BEQ
        if S.R10 == S.R0 then S.pc = 0x147b0 else S.pc = 0x14264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14260] = 1

EsoDoom.AotBlocks[0x14264] = function(S)
        -- 0x00014264 LUI
        S.R11 = 0x64000
        -- 0x00014268 ADDI
        S.R11 = BitAnd((S.R11 + (900)), 0xFFFFFFFF)
        -- 0x0001426c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014270 JAL
        S.R1 = 0x14274
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x14264] = 4

EsoDoom.AotBlocks[0x14274] = function(S)
        -- 0x00014274 BEQ
        if S.R10 == S.R0 then S.pc = 0x14a3c else S.pc = 0x14278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14274] = 1

EsoDoom.AotBlocks[0x14278] = function(S)
        -- 0x00014278 LUI
        S.R11 = 0x64000
        -- 0x0001427c ADDI
        S.R11 = BitAnd((S.R11 + (904)), 0xFFFFFFFF)
        -- 0x00014280 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014284 JAL
        S.R1 = 0x14288
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x14278] = 4

EsoDoom.AotBlocks[0x14288] = function(S)
        -- 0x00014288 BEQ
        if S.R10 == S.R0 then S.pc = 0x14a44 else S.pc = 0x1428c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14288] = 1

EsoDoom.AotBlocks[0x1428c] = function(S)
        -- 0x0001428c LUI
        S.R11 = 0x64000
        -- 0x00014290 ADDI
        S.R11 = BitAnd((S.R11 + (908)), 0xFFFFFFFF)
        -- 0x00014294 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014298 JAL
        S.R1 = 0x1429c
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x1428c] = 4

EsoDoom.AotBlocks[0x1429c] = function(S)
        -- 0x0001429c BEQ
        if S.R10 == S.R0 then S.pc = 0x14a4c else S.pc = 0x142a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1429c] = 1

EsoDoom.AotBlocks[0x142a0] = function(S)
        -- 0x000142a0 LUI
        S.R11 = 0x64000
        -- 0x000142a4 ADDI
        S.R11 = BitAnd((S.R11 + (916)), 0xFFFFFFFF)
        -- 0x000142a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000142ac JAL
        S.R1 = 0x142b0
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x142a0] = 4

EsoDoom.AotBlocks[0x142a4] = function(S)
        -- 0x000142a4 ADDI
        S.R11 = BitAnd((S.R11 + (916)), 0xFFFFFFFF)
        -- 0x000142a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000142ac JAL
        S.R1 = 0x142b0
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x142a4] = 3

EsoDoom.AotBlocks[0x142b0] = function(S)
        -- 0x000142b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x14a54 else S.pc = 0x142b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x142b0] = 1

EsoDoom.AotBlocks[0x142b4] = function(S)
        -- 0x000142b4 LUI
        S.R11 = 0x64000
        -- 0x000142b8 ADDI
        S.R11 = BitAnd((S.R11 + (928)), 0xFFFFFFFF)
        -- 0x000142bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000142c0 JAL
        S.R1 = 0x142c4
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x142b4] = 4

EsoDoom.AotBlocks[0x142c4] = function(S)
        -- 0x000142c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x14a5c else S.pc = 0x142c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x142c4] = 1

EsoDoom.AotBlocks[0x142c8] = function(S)
        -- 0x000142c8 LUI
        S.R11 = 0x64000
        -- 0x000142cc ADDI
        S.R11 = BitAnd((S.R11 + (936)), 0xFFFFFFFF)
        -- 0x000142d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000142d4 JAL
        S.R1 = 0x142d8
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x142c8] = 4

EsoDoom.AotBlocks[0x142d8] = function(S)
        -- 0x000142d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x14a64 else S.pc = 0x142dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x142d8] = 1

EsoDoom.AotBlocks[0x142dc] = function(S)
        -- 0x000142dc LUI
        S.R11 = 0x64000
        -- 0x000142e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000142e4 ADDI
        S.R11 = BitAnd((S.R11 + (944)), 0xFFFFFFFF)
        -- 0x000142e8 JAL
        S.R1 = 0x142ec
        S.pc = 0x54a88
        return
end
EsoDoom.AotBlockInsnCounts[0x142dc] = 4

EsoDoom.AotBlocks[0x142ec] = function(S)
        -- 0x000142ec BEQ
        if S.R10 == S.R0 then S.pc = 0x149b8 else S.pc = 0x142f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x142ec] = 1

EsoDoom.AotBlocks[0x142f0] = function(S)
        -- 0x000142f0 LUI
        S.R10 = 0x64000
        -- 0x000142f4 ADDI
        S.R10 = BitAnd((S.R10 + (952)), 0xFFFFFFFF)
        -- 0x000142f8 JAL
        S.R1 = 0x142fc
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x142f0] = 3

EsoDoom.AotBlocks[0x142fc] = function(S)
        -- 0x000142fc LUI
        S.R8 = 0x6b000
        -- 0x00014300 LUI
        S.R12 = 0x64000
        -- 0x00014304 LUI
        S.R21 = 0x64000
        -- 0x00014308 ADDI
        S.R8 = BitAnd((S.R8 + (-1124)), 0xFFFFFFFF)
        -- 0x0001430c ADDI
        S.R12 = BitAnd((S.R12 + (384)), 0xFFFFFFFF)
        -- 0x00014310 ADDI
        S.R21 = BitAnd((S.R21 + (980)), 0xFFFFFFFF)
        -- 0x00014314 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00014318 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001431c ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00014320 JAL
        S.R1 = 0x14324
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x142fc] = 10

EsoDoom.AotBlocks[0x14314] = function(S)
        -- 0x00014314 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00014318 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001431c ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00014320 JAL
        S.R1 = 0x14324
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x14314] = 4

EsoDoom.AotBlocks[0x14324] = function(S)
        -- 0x00014324 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x00014328 BNE
        if S.R12 ~= S.R0 then S.pc = 0x14314 else S.pc = 0x1432c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14324] = 2

EsoDoom.AotBlocks[0x1432c] = function(S)
        -- 0x0001432c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014330 LUI
        S.R10 = 0x64000
        -- 0x00014334 ADDI
        S.R10 = BitAnd((S.R10 + (992)), 0xFFFFFFFF)
        -- 0x00014338 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001433c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014340 JAL
        S.R1 = 0x14344
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x1432c] = 6

EsoDoom.AotBlocks[0x14344] = function(S)
        -- 0x00014344 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014348 JAL
        S.pc = 0x147d4
        return
end
EsoDoom.AotBlockInsnCounts[0x14344] = 2

EsoDoom.AotBlocks[0x1434c] = function(S)
        -- 0x0001434c LW
        S.R14 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00014350 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014354 BEQ
        if S.R14 == S.R13 then S.pc = 0x14924 else S.pc = 0x14358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1434c] = 3

EsoDoom.AotBlocks[0x14358] = function(S)
        -- 0x00014358 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001435c LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014360 BEQ
        if S.R14 == S.R12 then S.pc = 0x14984 else S.pc = 0x14364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14358] = 3

EsoDoom.AotBlocks[0x14364] = function(S)
        -- 0x00014364 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014368 BGEU
        if S.R11 >= S.R15 then S.pc = 0x14960 else S.pc = 0x1436c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14364] = 2

EsoDoom.AotBlocks[0x1436c] = function(S)
        -- 0x0001436c ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014370 BEQ
        if S.R15 == S.R10 then S.pc = 0x149cc else S.pc = 0x14374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1436c] = 2

EsoDoom.AotBlocks[0x14374] = function(S)
        -- 0x00014374 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00014378 BEQ
        if S.R15 == S.R10 then S.pc = 0x14a08 else S.pc = 0x1437c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14374] = 2

EsoDoom.AotBlocks[0x1437c] = function(S)
        -- 0x0001437c LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014380 BGEU
        if S.R12 >= S.R15 then S.pc = 0x1438c else S.pc = 0x14384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1437c] = 2

EsoDoom.AotBlocks[0x14384] = function(S)
        -- 0x00014384 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00014388 BEQ
        if S.R15 == S.R14 then S.pc = 0x14a6c else S.pc = 0x1438c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14384] = 2

EsoDoom.AotBlocks[0x1438c] = function(S)
        -- 0x0001438c LUI
        S.R10 = 0x64000
        -- 0x00014390 ADDI
        S.R10 = BitAnd((S.R10 + (1020)), 0xFFFFFFFF)
        -- 0x00014394 JAL
        S.R1 = 0x14398
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1438c] = 3

EsoDoom.AotBlocks[0x14398] = function(S)
        -- 0x00014398 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x143b0 else S.pc = 0x1439c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14398] = 1

EsoDoom.AotBlocks[0x1439c] = function(S)
        -- 0x0001439c LUI
        S.R10 = 0x64000
        -- 0x000143a0 ADDI
        S.R10 = BitAnd((S.R10 + (1032)), 0xFFFFFFFF)
        -- 0x000143a4 JAL
        S.R1 = 0x143a8
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1439c] = 3

EsoDoom.AotBlocks[0x143a8] = function(S)
        -- 0x000143a8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000143ac SW
        S.mem[(S.R3 + (-1056))] = S.R14
        -- 0x000143b0 LUI
        S.R10 = 0x19000
        -- 0x000143b4 ADDI
        S.R10 = BitAnd((S.R10 + (672)), 0xFFFFFFFF)
        -- 0x000143b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000143bc JAL
        S.R1 = 0x143c0
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x143a8] = 6

EsoDoom.AotBlocks[0x143b0] = function(S)
        -- 0x000143b0 LUI
        S.R10 = 0x19000
        -- 0x000143b4 ADDI
        S.R10 = BitAnd((S.R10 + (672)), 0xFFFFFFFF)
        -- 0x000143b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000143bc JAL
        S.R1 = 0x143c0
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x143b0] = 4

EsoDoom.AotBlocks[0x143c0] = function(S)
        -- 0x000143c0 JAL
        S.R1 = 0x143c4
        S.pc = 0x4a9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x143c0] = 1

EsoDoom.AotBlocks[0x143c4] = function(S)
        -- 0x000143c4 JAL
        S.R1 = 0x143c8
        S.pc = 0x13ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x143c4] = 1

EsoDoom.AotBlocks[0x143c8] = function(S)
        -- 0x000143c8 LUI
        S.R15 = 0x66000
        -- 0x000143cc LW
        S.R14 = S.mem[(S.R3 + (-1164))] or 0
        -- 0x000143d0 ADDI
        S.R15 = BitAnd((S.R15 + (-1460)), 0xFFFFFFFF)
        -- 0x000143d4 SW
        S.mem[(S.R3 + (-1004))] = S.R15
        -- 0x000143d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x14480 else S.pc = 0x143dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x143c8] = 5

EsoDoom.AotBlocks[0x143dc] = function(S)
        -- 0x000143dc LUI
        S.R15 = 0x6b000
        -- 0x000143e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1008)), 0xFFFFFFFF)
        -- 0x000143e4 ADDI
        S.R13 = BitAnd((S.R15 + (180)), 0xFFFFFFFF)
        -- 0x000143e8 ADDI
        S.R14 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000143ec LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x000143f0 LW
        S.R16 = S.mem[(S.R15 + (4))] or 0
        -- 0x000143f4 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x000143f8 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x000143fc LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x00014400 SW
        S.mem[(S.R14 + (0))] = S.R17
        -- 0x00014404 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x00014408 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0001440c SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00014410 SW
        S.mem[(S.R14 + (16))] = S.R12
        -- 0x00014414 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00014418 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x0001441c BNE
        if S.R15 ~= S.R13 then S.pc = 0x143ec else S.pc = 0x14420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x143dc] = 17

EsoDoom.AotBlocks[0x143ec] = function(S)
        -- 0x000143ec LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x000143f0 LW
        S.R16 = S.mem[(S.R15 + (4))] or 0
        -- 0x000143f4 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x000143f8 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x000143fc LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x00014400 SW
        S.mem[(S.R14 + (0))] = S.R17
        -- 0x00014404 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x00014408 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0001440c SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00014410 SW
        S.mem[(S.R14 + (16))] = S.R12
        -- 0x00014414 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00014418 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x0001441c BNE
        if S.R15 ~= S.R13 then S.pc = 0x143ec else S.pc = 0x14420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x143ec] = 13

EsoDoom.AotBlocks[0x14420] = function(S)
        -- 0x00014420 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014424 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014428 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0001442c BNE
        if S.R13 ~= S.R0 then S.pc = 0x14440 else S.pc = 0x14430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14420] = 4

EsoDoom.AotBlocks[0x14430] = function(S)
        -- 0x00014430 LUI
        S.R10 = 0x64000
        -- 0x00014434 ADDI
        S.R10 = BitAnd((S.R10 + (1076)), 0xFFFFFFFF)
        -- 0x00014438 JAL
        S.R1 = 0x1443c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x14430] = 3

EsoDoom.AotBlocks[0x1443c] = function(S)
        -- 0x0001443c LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014440 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014444 BNE
        if S.R13 ~= S.R15 then S.pc = 0x14480 else S.pc = 0x14448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1443c] = 3

EsoDoom.AotBlocks[0x14440] = function(S)
        -- 0x00014440 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014444 BNE
        if S.R13 ~= S.R15 then S.pc = 0x14480 else S.pc = 0x14448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14440] = 2

EsoDoom.AotBlocks[0x14448] = function(S)
        -- 0x00014448 LUI
        S.R20 = 0x64000
        -- 0x0001444c ADDI
        S.R20 = BitAnd((S.R20 + (1132)), 0xFFFFFFFF)
        -- 0x00014450 ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014454 ADDI
        S.R19 = BitAnd((S.R2 + (200)), 0xFFFFFFFF)
        -- 0x00014458 JAL
        S.pc = 0x14464
        return
end
EsoDoom.AotBlockInsnCounts[0x14448] = 5

EsoDoom.AotBlocks[0x1445c] = function(S)
        -- 0x0001445c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00014460 BEQ
        if S.R19 == S.R8 then S.pc = 0x14480 else S.pc = 0x14464 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1445c] = 2

EsoDoom.AotBlocks[0x14464] = function(S)
        -- 0x00014464 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014468 JAL
        S.R1 = 0x1446c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x14464] = 2

EsoDoom.AotBlocks[0x1446c] = function(S)
        -- 0x0001446c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1445c else S.pc = 0x14470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1446c] = 1

EsoDoom.AotBlocks[0x14470] = function(S)
        -- 0x00014470 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00014474 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00014478 JAL
        S.R1 = 0x1447c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x14470] = 3

EsoDoom.AotBlocks[0x1447c] = function(S)
        -- 0x0001447c BNE
        if S.R19 ~= S.R8 then S.pc = 0x14464 else S.pc = 0x14480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1447c] = 1

EsoDoom.AotBlocks[0x14480] = function(S)
        -- 0x00014480 LUI
        S.R10 = 0x64000
        -- 0x00014484 ADDI
        S.R10 = BitAnd((S.R10 + (1172)), 0xFFFFFFFF)
        -- 0x00014488 JAL
        S.R1 = 0x1448c
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x14480] = 3

EsoDoom.AotBlocks[0x1448c] = function(S)
        -- 0x0001448c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1482c else S.pc = 0x14490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1448c] = 1

EsoDoom.AotBlocks[0x14490] = function(S)
        -- 0x00014490 JAL
        S.R1 = 0x14494
        S.pc = 0x1b964
        return
end
EsoDoom.AotBlockInsnCounts[0x14490] = 1

EsoDoom.AotBlocks[0x14494] = function(S)
        -- 0x00014494 LUI
        S.R10 = 0x64000
        -- 0x00014498 ADDI
        S.R10 = BitAnd((S.R10 + (1184)), 0xFFFFFFFF)
        -- 0x0001449c JAL
        S.R1 = 0x144a0
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14494] = 3

EsoDoom.AotBlocks[0x144a0] = function(S)
        -- 0x000144a0 LW
        S.R10 = S.mem[(S.R3 + (-1160))] or 0
        -- 0x000144a4 JAL
        S.R1 = 0x144a8
        S.pc = 0x1b998
        return
end
EsoDoom.AotBlockInsnCounts[0x144a0] = 2

EsoDoom.AotBlocks[0x144a8] = function(S)
        -- 0x000144a8 LUI
        S.R10 = 0x64000
        -- 0x000144ac ADDI
        S.R10 = BitAnd((S.R10 + (228)), 0xFFFFFFFF)
        -- 0x000144b0 JAL
        S.R1 = 0x144b4
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x144a8] = 3

EsoDoom.AotBlocks[0x144b4] = function(S)
        -- 0x000144b4 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14808 else S.pc = 0x144b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x144b4] = 1

EsoDoom.AotBlocks[0x144b8] = function(S)
        -- 0x000144b8 LUI
        S.R10 = 0x64000
        -- 0x000144bc ADDI
        S.R10 = BitAnd((S.R10 + (1568)), 0xFFFFFFFF)
        -- 0x000144c0 JAL
        S.R1 = 0x144c4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x144b8] = 3

EsoDoom.AotBlocks[0x144c4] = function(S)
        -- 0x000144c4 JAL
        S.R1 = 0x144c8
        S.pc = 0x4b744
        return
end
EsoDoom.AotBlockInsnCounts[0x144c4] = 1

EsoDoom.AotBlocks[0x144c8] = function(S)
        -- 0x000144c8 JAL
        S.R1 = 0x144cc
        S.pc = 0x1c024
        return
end
EsoDoom.AotBlockInsnCounts[0x144c8] = 1

EsoDoom.AotBlocks[0x144cc] = function(S)
        -- 0x000144cc JAL
        S.R1 = 0x144d0
        S.pc = 0x1b7c4
        return
end
EsoDoom.AotBlockInsnCounts[0x144cc] = 1

EsoDoom.AotBlocks[0x144d0] = function(S)
        -- 0x000144d0 JAL
        S.R1 = 0x144d4
        S.pc = 0x14d50
        return
end
EsoDoom.AotBlockInsnCounts[0x144d0] = 1

EsoDoom.AotBlocks[0x144d4] = function(S)
        -- 0x000144d4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000144d8 LUI
        S.R10 = 0x64000
        -- 0x000144dc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000144e0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000144e4 ADDI
        S.R10 = BitAnd((S.R10 + (1604)), 0xFFFFFFFF)
        -- 0x000144e8 SW
        S.mem[(S.R3 + (-1032))] = S.R22
        -- 0x000144ec SW
        S.mem[(S.R3 + (-1036))] = S.R22
        -- 0x000144f0 SW
        S.mem[(S.R3 + (-1028))] = S.R15
        -- 0x000144f4 SW
        S.mem[(S.R3 + (-1040))] = S.R0
        -- 0x000144f8 JAL
        S.R1 = 0x144fc
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x144d4] = 10

EsoDoom.AotBlocks[0x144fc] = function(S)
        -- 0x000144fc BEQ
        if S.R10 == S.R0 then S.pc = 0x14524 else S.pc = 0x14500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x144fc] = 1

EsoDoom.AotBlocks[0x14500] = function(S)
        -- 0x00014500 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014504 ADD
        S.R10 = BitAnd((S.R10 + S.R22), 0xFFFFFFFF)
        -- 0x00014508 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0001450c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014510 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014514 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014518 SW
        S.mem[(S.R3 + (-1040))] = S.R22
        -- 0x0001451c ADDI
        S.R15 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x00014520 SW
        S.mem[(S.R3 + (-1028))] = S.R15
        -- 0x00014524 LUI
        S.R10 = 0x64000
        -- 0x00014528 ADDI
        S.R10 = BitAnd((S.R10 + (1612)), 0xFFFFFFFF)
        -- 0x0001452c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014530 JAL
        S.R1 = 0x14534
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14500] = 13

EsoDoom.AotBlocks[0x14524] = function(S)
        -- 0x00014524 LUI
        S.R10 = 0x64000
        -- 0x00014528 ADDI
        S.R10 = BitAnd((S.R10 + (1612)), 0xFFFFFFFF)
        -- 0x0001452c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014530 JAL
        S.R1 = 0x14534
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14524] = 4

EsoDoom.AotBlocks[0x14534] = function(S)
        -- 0x00014534 BEQ
        if S.R10 == S.R0 then S.pc = 0x14560 else S.pc = 0x14538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14534] = 1

EsoDoom.AotBlocks[0x14538] = function(S)
        -- 0x00014538 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001453c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014540 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014544 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014548 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001454c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014550 SW
        S.mem[(S.R3 + (-1036))] = S.R14
        -- 0x00014554 SW
        S.mem[(S.R3 + (-1040))] = S.R14
        -- 0x00014558 ADDI
        S.R15 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0001455c SW
        S.mem[(S.R3 + (-1032))] = S.R15
        -- 0x00014560 LUI
        S.R10 = 0x64000
        -- 0x00014564 ADDI
        S.R10 = BitAnd((S.R10 + (1624)), 0xFFFFFFFF)
        -- 0x00014568 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001456c SW
        S.mem[(S.R3 + (-732))] = S.R0
        -- 0x00014570 JAL
        S.R1 = 0x14574
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14538] = 15

EsoDoom.AotBlocks[0x14560] = function(S)
        -- 0x00014560 LUI
        S.R10 = 0x64000
        -- 0x00014564 ADDI
        S.R10 = BitAnd((S.R10 + (1624)), 0xFFFFFFFF)
        -- 0x00014568 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001456c SW
        S.mem[(S.R3 + (-732))] = S.R0
        -- 0x00014570 JAL
        S.R1 = 0x14574
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14560] = 5

EsoDoom.AotBlocks[0x14574] = function(S)
        -- 0x00014574 BNE
        if S.R10 ~= S.R0 then S.pc = 0x148c4 else S.pc = 0x14578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14574] = 1

EsoDoom.AotBlocks[0x14578] = function(S)
        -- 0x00014578 LUI
        S.R10 = 0x64000
        -- 0x0001457c ADDI
        S.R10 = BitAnd((S.R10 + (1632)), 0xFFFFFFFF)
        -- 0x00014580 JAL
        S.R1 = 0x14584
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14578] = 3

EsoDoom.AotBlocks[0x14584] = function(S)
        -- 0x00014584 BEQ
        if S.R10 == S.R0 then S.pc = 0x14590 else S.pc = 0x14588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14584] = 1

EsoDoom.AotBlocks[0x14588] = function(S)
        -- 0x00014588 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0001458c SW
        S.mem[(S.R3 + (-732))] = S.R15
        -- 0x00014590 LUI
        S.R10 = 0x64000
        -- 0x00014594 ADDI
        S.R10 = BitAnd((S.R10 + (1640)), 0xFFFFFFFF)
        -- 0x00014598 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001459c JAL
        S.R1 = 0x145a0
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14588] = 6

EsoDoom.AotBlocks[0x14590] = function(S)
        -- 0x00014590 LUI
        S.R10 = 0x64000
        -- 0x00014594 ADDI
        S.R10 = BitAnd((S.R10 + (1640)), 0xFFFFFFFF)
        -- 0x00014598 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001459c JAL
        S.R1 = 0x145a0
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14590] = 4

EsoDoom.AotBlocks[0x145a0] = function(S)
        -- 0x000145a0 BEQ
        if S.R10 == S.R0 then S.pc = 0x145ec else S.pc = 0x145a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x145a0] = 1

EsoDoom.AotBlocks[0x145a4] = function(S)
        -- 0x000145a4 LW
        S.R14 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000145a8 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000145ac ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000145b0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000145b4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000145b8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000145bc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000145c0 BEQ
        if S.R13 == S.R14 then S.pc = 0x1498c else S.pc = 0x145c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x145a4] = 8

EsoDoom.AotBlocks[0x145c4] = function(S)
        -- 0x000145c4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000145c8 LW
        S.R13 = S.mem[(S.R3 + (-612))] or 0
        -- 0x000145cc ADDI
        S.R14 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x000145d0 SW
        S.mem[(S.R3 + (-1032))] = S.R14
        -- 0x000145d4 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x000145d8 BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x148fc else S.pc = 0x145dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x145c4] = 6

EsoDoom.AotBlocks[0x145dc] = function(S)
        -- 0x000145dc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000145e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000145e4 SW
        S.mem[(S.R3 + (-1036))] = S.R10
        -- 0x000145e8 SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x000145ec LUI
        S.R10 = 0x64000
        -- 0x000145f0 ADDI
        S.R10 = BitAnd((S.R10 + (-424)), 0xFFFFFFFF)
        -- 0x000145f4 JAL
        S.R1 = 0x145f8
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x145dc] = 7

EsoDoom.AotBlocks[0x145e0] = function(S)
        -- 0x000145e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000145e4 SW
        S.mem[(S.R3 + (-1036))] = S.R10
        -- 0x000145e8 SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x000145ec LUI
        S.R10 = 0x64000
        -- 0x000145f0 ADDI
        S.R10 = BitAnd((S.R10 + (-424)), 0xFFFFFFFF)
        -- 0x000145f4 JAL
        S.R1 = 0x145f8
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x145e0] = 6

EsoDoom.AotBlocks[0x145ec] = function(S)
        -- 0x000145ec LUI
        S.R10 = 0x64000
        -- 0x000145f0 ADDI
        S.R10 = BitAnd((S.R10 + (-424)), 0xFFFFFFFF)
        -- 0x000145f4 JAL
        S.R1 = 0x145f8
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x145ec] = 3

EsoDoom.AotBlocks[0x145f8] = function(S)
        -- 0x000145f8 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14610 else S.pc = 0x145fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x145f8] = 1

EsoDoom.AotBlocks[0x145fc] = function(S)
        -- 0x000145fc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014600 SW
        S.mem[(S.R3 + (-1032))] = S.R15
        -- 0x00014604 SW
        S.mem[(S.R3 + (-1036))] = S.R15
        -- 0x00014608 SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x0001460c SW
        S.mem[(S.R3 + (-840))] = S.R15
        -- 0x00014610 LUI
        S.R10 = 0x64000
        -- 0x00014614 ADDI
        S.R10 = BitAnd((S.R10 + (1648)), 0xFFFFFFFF)
        -- 0x00014618 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001461c JAL
        S.R1 = 0x14620
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x145fc] = 9

EsoDoom.AotBlocks[0x14610] = function(S)
        -- 0x00014610 LUI
        S.R10 = 0x64000
        -- 0x00014614 ADDI
        S.R10 = BitAnd((S.R10 + (1648)), 0xFFFFFFFF)
        -- 0x00014618 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001461c JAL
        S.R1 = 0x14620
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14610] = 4

EsoDoom.AotBlocks[0x14620] = function(S)
        -- 0x00014620 BNE
        if S.R10 ~= S.R0 then S.pc = 0x148a8 else S.pc = 0x14624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14620] = 1

EsoDoom.AotBlocks[0x14624] = function(S)
        -- 0x00014624 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00014628 LUI
        S.R10 = 0x64000
        -- 0x0001462c ADDI
        S.R10 = BitAnd((S.R10 + (1660)), 0xFFFFFFFF)
        -- 0x00014630 SW
        S.mem[(S.R3 + (-1044))] = S.R15
        -- 0x00014634 JAL
        S.R1 = 0x14638
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14624] = 5

EsoDoom.AotBlocks[0x14628] = function(S)
        -- 0x00014628 LUI
        S.R10 = 0x64000
        -- 0x0001462c ADDI
        S.R10 = BitAnd((S.R10 + (1660)), 0xFFFFFFFF)
        -- 0x00014630 SW
        S.mem[(S.R3 + (-1044))] = S.R15
        -- 0x00014634 JAL
        S.R1 = 0x14638
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14628] = 4

EsoDoom.AotBlocks[0x14638] = function(S)
        -- 0x00014638 JAL
        S.R1 = 0x1463c
        S.pc = 0x1f0b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14638] = 1

EsoDoom.AotBlocks[0x1463c] = function(S)
        -- 0x0001463c LUI
        S.R10 = 0x64000
        -- 0x00014640 ADDI
        S.R10 = BitAnd((S.R10 + (1696)), 0xFFFFFFFF)
        -- 0x00014644 JAL
        S.R1 = 0x14648
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1463c] = 3

EsoDoom.AotBlocks[0x14648] = function(S)
        -- 0x00014648 JAL
        S.R1 = 0x1464c
        S.pc = 0x3ca28
        return
end
EsoDoom.AotBlockInsnCounts[0x14648] = 1

EsoDoom.AotBlocks[0x1464c] = function(S)
        -- 0x0001464c LUI
        S.R10 = 0x64000
        -- 0x00014650 ADDI
        S.R10 = BitAnd((S.R10 + (1732)), 0xFFFFFFFF)
        -- 0x00014654 JAL
        S.R1 = 0x14658
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1464c] = 3

EsoDoom.AotBlocks[0x14658] = function(S)
        -- 0x00014658 JAL
        S.R1 = 0x1465c
        S.pc = 0x34ed4
        return
end
EsoDoom.AotBlockInsnCounts[0x14658] = 1

EsoDoom.AotBlocks[0x1465c] = function(S)
        -- 0x0001465c LUI
        S.R10 = 0x64000
        -- 0x00014660 ADDI
        S.R10 = BitAnd((S.R10 + (1764)), 0xFFFFFFFF)
        -- 0x00014664 JAL
        S.R1 = 0x14668
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1465c] = 3

EsoDoom.AotBlocks[0x14668] = function(S)
        -- 0x00014668 JAL
        S.R1 = 0x1466c
        S.pc = 0x14e3c
        return
end
EsoDoom.AotBlockInsnCounts[0x14668] = 1

EsoDoom.AotBlocks[0x1466c] = function(S)
        -- 0x0001466c LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014670 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014674 BEQ
        if S.R15 == S.R14 then S.pc = 0x149a0 else S.pc = 0x14678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1466c] = 3

EsoDoom.AotBlocks[0x14678] = function(S)
        -- 0x00014678 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001467c BEQ
        if S.R15 == S.R14 then S.pc = 0x149c0 else S.pc = 0x14680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14678] = 2

EsoDoom.AotBlocks[0x14680] = function(S)
        -- 0x00014680 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014684 BEQ
        if S.R15 == S.R14 then S.pc = 0x149d8 else S.pc = 0x14688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14680] = 2

EsoDoom.AotBlocks[0x14688] = function(S)
        -- 0x00014688 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001468c BEQ
        if S.R15 == S.R14 then S.pc = 0x149e4 else S.pc = 0x14690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14688] = 2

EsoDoom.AotBlocks[0x14690] = function(S)
        -- 0x00014690 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00014694 BEQ
        if S.R15 == S.R14 then S.pc = 0x149f0 else S.pc = 0x14698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14690] = 2

EsoDoom.AotBlocks[0x14698] = function(S)
        -- 0x00014698 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001469c BEQ
        if S.R15 == S.R14 then S.pc = 0x149fc else S.pc = 0x146a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14698] = 2

EsoDoom.AotBlocks[0x146a0] = function(S)
        -- 0x000146a0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000146a4 BEQ
        if S.R15 == S.R14 then S.pc = 0x14a18 else S.pc = 0x146a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x146a0] = 2

EsoDoom.AotBlocks[0x146a8] = function(S)
        -- 0x000146a8 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000146ac BEQ
        if S.R15 == S.R14 then S.pc = 0x14a24 else S.pc = 0x146b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x146a8] = 2

EsoDoom.AotBlocks[0x146b0] = function(S)
        -- 0x000146b0 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000146b4 BEQ
        if S.R15 == S.R14 then S.pc = 0x14a30 else S.pc = 0x146b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x146b0] = 2

EsoDoom.AotBlocks[0x146b8] = function(S)
        -- 0x000146b8 LUI
        S.R10 = 0x64000
        -- 0x000146bc ADDI
        S.R10 = BitAnd((S.R10 + (1812)), 0xFFFFFFFF)
        -- 0x000146c0 JAL
        S.R1 = 0x146c4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x146b8] = 3

EsoDoom.AotBlocks[0x146c4] = function(S)
        -- 0x000146c4 JAL
        S.R1 = 0x146c8
        S.pc = 0x1a950
        return
end
EsoDoom.AotBlockInsnCounts[0x146c4] = 1

EsoDoom.AotBlocks[0x146c8] = function(S)
        -- 0x000146c8 LUI
        S.R10 = 0x64000
        -- 0x000146cc ADDI
        S.R10 = BitAnd((S.R10 + (1852)), 0xFFFFFFFF)
        -- 0x000146d0 JAL
        S.R1 = 0x146d4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x146c8] = 3

EsoDoom.AotBlocks[0x146d4] = function(S)
        -- 0x000146d4 JAL
        S.R1 = 0x146d8
        S.pc = 0x4383c
        return
end
EsoDoom.AotBlockInsnCounts[0x146d4] = 1

EsoDoom.AotBlocks[0x146d8] = function(S)
        -- 0x000146d8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000146dc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000146e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x148e0 else S.pc = 0x146e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x146d8] = 3

EsoDoom.AotBlocks[0x146e4] = function(S)
        -- 0x000146e4 LUI
        S.R10 = 0x64000
        -- 0x000146e8 ADDI
        S.R10 = BitAnd((S.R10 + (1888)), 0xFFFFFFFF)
        -- 0x000146ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000146f0 JAL
        S.R1 = 0x146f4
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x146e4] = 4

EsoDoom.AotBlocks[0x146f4] = function(S)
        -- 0x000146f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x14888 else S.pc = 0x146f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x146f4] = 1

EsoDoom.AotBlocks[0x146f8] = function(S)
        -- 0x000146f8 LUI
        S.R10 = 0x64000
        -- 0x000146fc ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x00014700 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014704 JAL
        S.R1 = 0x14708
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x146f8] = 4

EsoDoom.AotBlocks[0x14708] = function(S)
        -- 0x00014708 BNE
        if S.R10 ~= S.R0 then S.pc = 0x14858 else S.pc = 0x1470c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14708] = 1

EsoDoom.AotBlocks[0x1470c] = function(S)
        -- 0x0001470c LUI
        S.R10 = 0x64000
        -- 0x00014710 ADDI
        S.R10 = BitAnd((S.R10 + (1940)), 0xFFFFFFFF)
        -- 0x00014714 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014718 JAL
        S.R1 = 0x1471c
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x1470c] = 4

EsoDoom.AotBlocks[0x1471c] = function(S)
        -- 0x0001471c BNE
        if S.R10 ~= S.R0 then S.pc = 0x14840 else S.pc = 0x14720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1471c] = 1

EsoDoom.AotBlocks[0x14720] = function(S)
        -- 0x00014720 LUI
        S.R10 = 0x64000
        -- 0x00014724 ADDI
        S.R10 = BitAnd((S.R10 + (1952)), 0xFFFFFFFF)
        -- 0x00014728 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001472c JAL
        S.R1 = 0x14730
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x14720] = 4

EsoDoom.AotBlocks[0x14730] = function(S)
        -- 0x00014730 BNE
        if S.R10 ~= S.R0 then S.pc = 0x14974 else S.pc = 0x14734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14730] = 1

EsoDoom.AotBlocks[0x14734] = function(S)
        -- 0x00014734 LW
        S.R10 = S.mem[(S.R3 + (-1044))] or 0
        -- 0x00014738 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14758 else S.pc = 0x1473c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14734] = 2

EsoDoom.AotBlocks[0x1473c] = function(S)
        -- 0x0001473c JAL
        S.R1 = 0x14740
        S.pc = 0x2daa8
        return
end
EsoDoom.AotBlockInsnCounts[0x1473c] = 1

EsoDoom.AotBlocks[0x14740] = function(S)
        -- 0x00014740 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014744 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x00014748 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001474c JAL
        S.R1 = 0x14750
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14740] = 4

EsoDoom.AotBlocks[0x14750] = function(S)
        -- 0x00014750 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014754 JAL
        S.R1 = 0x14758
        S.pc = 0x186ac
        return
end
EsoDoom.AotBlockInsnCounts[0x14750] = 2

EsoDoom.AotBlocks[0x14758] = function(S)
        -- 0x00014758 LW
        S.R13 = S.mem[(S.R3 + (-708))] or 0
        -- 0x0001475c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014760 BEQ
        if S.R13 == S.R15 then S.pc = 0x14784 else S.pc = 0x14764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14758] = 3

EsoDoom.AotBlocks[0x14764] = function(S)
        -- 0x00014764 LW
        S.R15 = S.mem[(S.R3 + (-1040))] or 0
        -- 0x00014768 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0001476c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00014770 BEQ
        if S.R15 == S.R0 then S.pc = 0x1490c else S.pc = 0x14774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14764] = 4

EsoDoom.AotBlocks[0x14774] = function(S)
        -- 0x00014774 LW
        S.R12 = S.mem[(S.R3 + (-1036))] or 0
        -- 0x00014778 LW
        S.R11 = S.mem[(S.R3 + (-1032))] or 0
        -- 0x0001477c LW
        S.R10 = S.mem[(S.R3 + (-1028))] or 0
        -- 0x00014780 JAL
        S.R1 = 0x14784
        S.pc = 0x188e4
        return
end
EsoDoom.AotBlockInsnCounts[0x14774] = 4

EsoDoom.AotBlocks[0x14784] = function(S)
        -- 0x00014784 JAL
        S.R1 = 0x14788
        S.pc = 0x13920
        return
end
EsoDoom.AotBlockInsnCounts[0x14784] = 1

EsoDoom.AotBlocks[0x14788] = function(S)
        -- 0x00014788 LW
        S.R1 = S.mem[(S.R2 + (300))] or 0
        -- 0x0001478c LW
        S.R8 = S.mem[(S.R2 + (296))] or 0
        -- 0x00014790 LW
        S.R9 = S.mem[(S.R2 + (292))] or 0
        -- 0x00014794 LW
        S.R18 = S.mem[(S.R2 + (288))] or 0
        -- 0x00014798 LW
        S.R19 = S.mem[(S.R2 + (284))] or 0
        -- 0x0001479c LW
        S.R20 = S.mem[(S.R2 + (280))] or 0
        -- 0x000147a0 LW
        S.R21 = S.mem[(S.R2 + (276))] or 0
        -- 0x000147a4 LW
        S.R22 = S.mem[(S.R2 + (272))] or 0
        -- 0x000147a8 ADDI
        S.R2 = BitAnd((S.R2 + (304)), 0xFFFFFFFF)
        -- 0x000147ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14788] = 10

EsoDoom.AotBlocks[0x147b0] = function(S)
        -- 0x000147b0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000147b4 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x000147b8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000147bc LUI
        S.R15 = 0x6b000
        -- 0x000147c0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000147c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1128)), 0xFFFFFFFF)
        -- 0x000147c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000147cc LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x000147d0 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x000147d4 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000147d8 BLTU
        if S.R14 < S.R15 then S.pc = 0x14384 else S.pc = 0x147dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x147b0] = 11

EsoDoom.AotBlocks[0x147b4] = function(S)
        -- 0x000147b4 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x000147b8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000147bc LUI
        S.R15 = 0x6b000
        -- 0x000147c0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000147c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1128)), 0xFFFFFFFF)
        -- 0x000147c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000147cc LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x000147d0 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x000147d4 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000147d8 BLTU
        if S.R14 < S.R15 then S.pc = 0x14384 else S.pc = 0x147dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x147b4] = 10

EsoDoom.AotBlocks[0x147d4] = function(S)
        -- 0x000147d4 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000147d8 BLTU
        if S.R14 < S.R15 then S.pc = 0x14384 else S.pc = 0x147dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x147d4] = 2

EsoDoom.AotBlocks[0x147dc] = function(S)
        -- 0x000147dc LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000147e0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000147e4 BEQ
        if S.R15 == S.R14 then S.pc = 0x14968 else S.pc = 0x147e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x147dc] = 3

EsoDoom.AotBlocks[0x147e0] = function(S)
        -- 0x000147e0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000147e4 BEQ
        if S.R15 == S.R14 then S.pc = 0x14968 else S.pc = 0x147e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x147e0] = 2

EsoDoom.AotBlocks[0x147e8] = function(S)
        -- 0x000147e8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000147ec BNE
        if S.R15 ~= S.R14 then S.pc = 0x1438c else S.pc = 0x147f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x147e8] = 2

EsoDoom.AotBlocks[0x147f0] = function(S)
        -- 0x000147f0 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x000147f4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000147f8 ADDI
        S.R15 = BitAnd((S.R15 + (-2)), 0xFFFFFFFF)
        -- 0x000147fc BLTU
        if S.R14 < S.R15 then S.pc = 0x1438c else S.pc = 0x14800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x147f0] = 4

EsoDoom.AotBlocks[0x14800] = function(S)
        -- 0x00014800 SW
        S.mem[(S.R3 + (-1156))] = S.R14
        -- 0x00014804 JAL
        S.pc = 0x1438c
        return
end
EsoDoom.AotBlockInsnCounts[0x14800] = 2

EsoDoom.AotBlocks[0x14808] = function(S)
        -- 0x00014808 LUI
        S.R10 = 0x64000
        -- 0x0001480c ADDI
        S.R10 = BitAnd((S.R10 + (240)), 0xFFFFFFFF)
        -- 0x00014810 JAL
        S.R1 = 0x14814
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x14808] = 3

EsoDoom.AotBlocks[0x14814] = function(S)
        -- 0x00014814 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x144b8 else S.pc = 0x14818 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14814] = 1

EsoDoom.AotBlocks[0x14818] = function(S)
        -- 0x00014818 LUI
        S.R10 = 0x64000
        -- 0x0001481c ADDI
        S.R10 = BitAnd((S.R10 + (1344)), 0xFFFFFFFF)
        -- 0x00014820 JAL
        S.R1 = 0x14824
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14818] = 3

EsoDoom.AotBlocks[0x14824] = function(S)
        -- 0x00014824 JAL
        S.R1 = 0x14828
        S.pc = 0x1b964
        return
end
EsoDoom.AotBlockInsnCounts[0x14824] = 1

EsoDoom.AotBlocks[0x14828] = function(S)
        -- 0x00014828 JAL
        S.pc = 0x144b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14828] = 1

EsoDoom.AotBlocks[0x1482c] = function(S)
        -- 0x0001482c LUI
        S.R10 = 0x64000
        -- 0x00014830 ADDI
        S.R10 = BitAnd((S.R10 + (1336)), 0xFFFFFFFF)
        -- 0x00014834 JAL
        S.R1 = 0x14838
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1482c] = 3

EsoDoom.AotBlocks[0x14838] = function(S)
        -- 0x00014838 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14490 else S.pc = 0x1483c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14838] = 1

EsoDoom.AotBlocks[0x1483c] = function(S)
        -- 0x0001483c JAL
        S.pc = 0x144a0
        return
end
EsoDoom.AotBlockInsnCounts[0x1483c] = 1

EsoDoom.AotBlocks[0x14840] = function(S)
        -- 0x00014840 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014844 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014848 SW
        S.mem[(S.R3 + (-836))] = S.R14
        -- 0x0001484c JAL
        S.R1 = 0x14850
        S.pc = 0x18fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x14840] = 4

EsoDoom.AotBlocks[0x14850] = function(S)
        -- 0x00014850 JAL
        S.R1 = 0x14854
        S.pc = 0x13920
        return
end
EsoDoom.AotBlockInsnCounts[0x14850] = 1

EsoDoom.AotBlocks[0x14854] = function(S)
        -- 0x00014854 JAL
        S.pc = 0x14788
        return
end
EsoDoom.AotBlockInsnCounts[0x14854] = 1

EsoDoom.AotBlocks[0x14858] = function(S)
        -- 0x00014858 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001485c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014860 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014864 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014868 JAL
        S.R1 = 0x1486c
        S.pc = 0x18d20
        return
end
EsoDoom.AotBlockInsnCounts[0x14858] = 5

EsoDoom.AotBlocks[0x1486c] = function(S)
        -- 0x0001486c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014870 SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x00014874 JAL
        S.pc = 0x1470c
        return
end
EsoDoom.AotBlockInsnCounts[0x1486c] = 3

EsoDoom.AotBlocks[0x14878] = function(S)
        -- 0x00014878 LUI
        S.R10 = 0x64000
        -- 0x0001487c ADDI
        S.R10 = BitAnd((S.R10 + (668)), 0xFFFFFFFF)
        -- 0x00014880 JAL
        S.R1 = 0x14884
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14878] = 3

EsoDoom.AotBlocks[0x14884] = function(S)
        -- 0x00014884 JAL
        S.pc = 0x140cc
        return
end
EsoDoom.AotBlockInsnCounts[0x14884] = 1

EsoDoom.AotBlocks[0x14888] = function(S)
        -- 0x00014888 LUI
        S.R10 = 0x42000
        -- 0x0001488c ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x00014890 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014894 JAL
        S.R1 = 0x14898
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x14888] = 4

EsoDoom.AotBlocks[0x14898] = function(S)
        -- 0x00014898 LUI
        S.R10 = 0x64000
        -- 0x0001489c ADDI
        S.R10 = BitAnd((S.R10 + (1900)), 0xFFFFFFFF)
        -- 0x000148a0 JAL
        S.R1 = 0x148a4
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14898] = 3

EsoDoom.AotBlocks[0x148a4] = function(S)
        -- 0x000148a4 JAL
        S.pc = 0x146f8
        return
end
EsoDoom.AotBlockInsnCounts[0x148a4] = 1

EsoDoom.AotBlocks[0x148a8] = function(S)
        -- 0x000148a8 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000148ac SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000148b0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000148b4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000148b8 JAL
        S.R1 = 0x148bc
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x148a8] = 5

EsoDoom.AotBlocks[0x148bc] = function(S)
        -- 0x000148bc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000148c0 JAL
        S.pc = 0x14628
        return
end
EsoDoom.AotBlockInsnCounts[0x148bc] = 2

EsoDoom.AotBlocks[0x148c4] = function(S)
        -- 0x000148c4 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000148c8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000148cc ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000148d0 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000148d4 JAL
        S.R1 = 0x148d8
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x148c4] = 5

EsoDoom.AotBlocks[0x148d0] = function(S)
        -- 0x000148d0 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000148d4 JAL
        S.R1 = 0x148d8
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x148d0] = 2

EsoDoom.AotBlocks[0x148d8] = function(S)
        -- 0x000148d8 SW
        S.mem[(S.R3 + (-732))] = S.R10
        -- 0x000148dc JAL
        S.pc = 0x14578
        return
end
EsoDoom.AotBlockInsnCounts[0x148d8] = 2

EsoDoom.AotBlocks[0x148e0] = function(S)
        -- 0x000148e0 LUI
        S.R10 = 0x64000
        -- 0x000148e4 ADDI
        S.R10 = BitAnd((S.R10 + (1880)), 0xFFFFFFFF)
        -- 0x000148e8 JAL
        S.R1 = 0x148ec
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x148e0] = 3

EsoDoom.AotBlocks[0x148ec] = function(S)
        -- 0x000148ec BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x146e4 else S.pc = 0x148f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x148ec] = 1

EsoDoom.AotBlocks[0x148f0] = function(S)
        -- 0x000148f0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000148f4 SW
        S.mem[(S.R3 + (-1052))] = S.R14
        -- 0x000148f8 JAL
        S.pc = 0x146e4
        return
end
EsoDoom.AotBlockInsnCounts[0x148f0] = 3

EsoDoom.AotBlocks[0x148fc] = function(S)
        -- 0x000148fc LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014900 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014904 ADDI
        S.R10 = BitAnd((S.R10 + (-48)), 0xFFFFFFFF)
        -- 0x00014908 JAL
        S.pc = 0x145e0
        return
end
EsoDoom.AotBlockInsnCounts[0x148fc] = 4

EsoDoom.AotBlocks[0x1490c] = function(S)
        -- 0x0001490c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00014910 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00014914 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014918 SW
        S.mem[(S.R3 + (-1064))] = S.R12
        -- 0x0001491c SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00014920 JAL
        S.pc = 0x14784
        return
end
EsoDoom.AotBlockInsnCounts[0x1490c] = 6

EsoDoom.AotBlocks[0x14924] = function(S)
        -- 0x00014924 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00014928 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x0001492c JAL
        S.pc = 0x1438c
        return
end
EsoDoom.AotBlockInsnCounts[0x14924] = 3

EsoDoom.AotBlocks[0x14930] = function(S)
        -- 0x00014930 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014934 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014938 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001493c LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014940 JAL
        S.R1 = 0x14944
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x14930] = 5

EsoDoom.AotBlocks[0x14944] = function(S)
        -- 0x00014944 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00014948 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14998 else S.pc = 0x1494c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14944] = 2

EsoDoom.AotBlocks[0x1494c] = function(S)
        -- 0x0001494c ADDI
        S.R15 = BitAnd((S.R0 + (400)), 0xFFFFFFFF)
        -- 0x00014950 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014954 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x140ec else S.pc = 0x14958 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1494c] = 3

EsoDoom.AotBlocks[0x14958] = function(S)
        -- 0x00014958 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001495c JAL
        S.pc = 0x140ec
        return
end
EsoDoom.AotBlockInsnCounts[0x14958] = 2

EsoDoom.AotBlocks[0x14960] = function(S)
        -- 0x00014960 SW
        S.mem[(S.R3 + (-1780))] = S.R13
        -- 0x00014964 JAL
        S.pc = 0x1438c
        return
end
EsoDoom.AotBlockInsnCounts[0x14960] = 2

EsoDoom.AotBlocks[0x14968] = function(S)
        -- 0x00014968 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001496c SW
        S.mem[(S.R3 + (-1776))] = S.R15
        -- 0x00014970 JAL
        S.pc = 0x1438c
        return
end
EsoDoom.AotBlockInsnCounts[0x14968] = 3

EsoDoom.AotBlocks[0x14974] = function(S)
        -- 0x00014974 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014978 JAL
        S.R1 = 0x1497c
        S.pc = 0x19258
        return
end
EsoDoom.AotBlockInsnCounts[0x14974] = 2

EsoDoom.AotBlocks[0x1497c] = function(S)
        -- 0x0001497c JAL
        S.R1 = 0x14980
        S.pc = 0x13920
        return
end
EsoDoom.AotBlockInsnCounts[0x1497c] = 1

EsoDoom.AotBlocks[0x14980] = function(S)
        -- 0x00014980 JAL
        S.pc = 0x14788
        return
end
EsoDoom.AotBlockInsnCounts[0x14980] = 1

EsoDoom.AotBlocks[0x14984] = function(S)
        -- 0x00014984 SW
        S.mem[(S.R3 + (-1780))] = S.R14
        -- 0x00014988 JAL
        S.pc = 0x147e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14984] = 2

EsoDoom.AotBlocks[0x1498c] = function(S)
        -- 0x0001498c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00014990 JAL
        S.R1 = 0x14994
        S.pc = 0x4ba64
        return
end
EsoDoom.AotBlockInsnCounts[0x1498c] = 2

EsoDoom.AotBlocks[0x14994] = function(S)
        -- 0x00014994 JAL
        S.pc = 0x145e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14994] = 1

EsoDoom.AotBlocks[0x14998] = function(S)
        -- 0x00014998 ADDI
        S.R8 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001499c JAL
        S.pc = 0x140ec
        return
end
EsoDoom.AotBlockInsnCounts[0x14998] = 2

EsoDoom.AotBlocks[0x149a0] = function(S)
        -- 0x000149a0 LUI
        S.R11 = 0x64000
        -- 0x000149a4 ADDI
        S.R11 = BitAnd((S.R11 + (384)), 0xFFFFFFFF)
        -- 0x000149a8 LUI
        S.R10 = 0x64000
        -- 0x000149ac ADDI
        S.R10 = BitAnd((S.R10 + (484)), 0xFFFFFFFF)
        -- 0x000149b0 JAL
        S.R1 = 0x149b4
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x149a0] = 5

EsoDoom.AotBlocks[0x149a8] = function(S)
        -- 0x000149a8 LUI
        S.R10 = 0x64000
        -- 0x000149ac ADDI
        S.R10 = BitAnd((S.R10 + (484)), 0xFFFFFFFF)
        -- 0x000149b0 JAL
        S.R1 = 0x149b4
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x149a8] = 3

EsoDoom.AotBlocks[0x149b4] = function(S)
        -- 0x000149b4 JAL
        S.pc = 0x146b8
        return
end
EsoDoom.AotBlockInsnCounts[0x149b4] = 1

EsoDoom.AotBlocks[0x149b8] = function(S)
        -- 0x000149b8 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000149bc JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x149b8] = 2

EsoDoom.AotBlocks[0x149c0] = function(S)
        -- 0x000149c0 LUI
        S.R11 = 0x64000
        -- 0x000149c4 ADDI
        S.R11 = BitAnd((S.R11 + (396)), 0xFFFFFFFF)
        -- 0x000149c8 JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x149c0] = 3

EsoDoom.AotBlocks[0x149cc] = function(S)
        -- 0x000149cc ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000149d0 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x000149d4 JAL
        S.pc = 0x1438c
        return
end
EsoDoom.AotBlockInsnCounts[0x149cc] = 3

EsoDoom.AotBlocks[0x149d8] = function(S)
        -- 0x000149d8 LUI
        S.R11 = 0x64000
        -- 0x000149dc ADDI
        S.R11 = BitAnd((S.R11 + (412)), 0xFFFFFFFF)
        -- 0x000149e0 JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x149d8] = 3

EsoDoom.AotBlocks[0x149e4] = function(S)
        -- 0x000149e4 LUI
        S.R11 = 0x64000
        -- 0x000149e8 ADDI
        S.R11 = BitAnd((S.R11 + (424)), 0xFFFFFFFF)
        -- 0x000149ec JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x149e4] = 3

EsoDoom.AotBlocks[0x149f0] = function(S)
        -- 0x000149f0 LUI
        S.R11 = 0x64000
        -- 0x000149f4 ADDI
        S.R11 = BitAnd((S.R11 + (-668)), 0xFFFFFFFF)
        -- 0x000149f8 JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x149f0] = 3

EsoDoom.AotBlocks[0x149fc] = function(S)
        -- 0x000149fc LUI
        S.R11 = 0x64000
        -- 0x00014a00 ADDI
        S.R11 = BitAnd((S.R11 + (436)), 0xFFFFFFFF)
        -- 0x00014a04 JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x149fc] = 3

EsoDoom.AotBlocks[0x14a08] = function(S)
        -- 0x00014a08 BEQ
        if S.R14 == S.R11 then S.pc = 0x14960 else S.pc = 0x14a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14a08] = 1

EsoDoom.AotBlocks[0x14a0c] = function(S)
        -- 0x00014a0c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00014a10 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x00014a14 JAL
        S.pc = 0x1438c
        return
end
EsoDoom.AotBlockInsnCounts[0x14a0c] = 3

EsoDoom.AotBlocks[0x14a18] = function(S)
        -- 0x00014a18 LUI
        S.R11 = 0x64000
        -- 0x00014a1c ADDI
        S.R11 = BitAnd((S.R11 + (452)), 0xFFFFFFFF)
        -- 0x00014a20 JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x14a18] = 3

EsoDoom.AotBlocks[0x14a24] = function(S)
        -- 0x00014a24 LUI
        S.R11 = 0x64000
        -- 0x00014a28 ADDI
        S.R11 = BitAnd((S.R11 + (464)), 0xFFFFFFFF)
        -- 0x00014a2c JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x14a24] = 3

EsoDoom.AotBlocks[0x14a30] = function(S)
        -- 0x00014a30 LUI
        S.R11 = 0x64000
        -- 0x00014a34 ADDI
        S.R11 = BitAnd((S.R11 + (-692)), 0xFFFFFFFF)
        -- 0x00014a38 JAL
        S.pc = 0x149a8
        return
end
EsoDoom.AotBlockInsnCounts[0x14a30] = 3

EsoDoom.AotBlocks[0x14a3c] = function(S)
        -- 0x00014a3c ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00014a40 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a3c] = 2

EsoDoom.AotBlocks[0x14a44] = function(S)
        -- 0x00014a44 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014a48 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a44] = 2

EsoDoom.AotBlocks[0x14a4c] = function(S)
        -- 0x00014a4c ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014a50 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a4c] = 2

EsoDoom.AotBlocks[0x14a54] = function(S)
        -- 0x00014a54 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00014a58 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a54] = 2

EsoDoom.AotBlocks[0x14a5c] = function(S)
        -- 0x00014a5c ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00014a60 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a5c] = 2

EsoDoom.AotBlocks[0x14a60] = function(S)
        -- 0x00014a60 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a60] = 1

EsoDoom.AotBlocks[0x14a64] = function(S)
        -- 0x00014a64 ADDI
        S.R10 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00014a68 JAL
        S.pc = 0x147b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a64] = 2

EsoDoom.AotBlocks[0x14a6c] = function(S)
        -- 0x00014a6c LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014a70 JAL
        S.pc = 0x147e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14a6c] = 2

EsoDoom.AotBlocks[0x14a74] = function(S)
        -- 0x00014a74 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00014a78 BLTU
        if S.R15 < S.R10 then S.pc = 0x14a94 else S.pc = 0x14a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14a74] = 2

EsoDoom.AotBlocks[0x14a7c] = function(S)
        -- 0x00014a7c LUI
        S.R15 = 0x6b000
        -- 0x00014a80 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014a84 ADDI
        S.R15 = BitAnd((S.R15 + (-824)), 0xFFFFFFFF)
        -- 0x00014a88 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014a8c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014a90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14a7c] = 6

EsoDoom.AotBlocks[0x14a94] = function(S)
        -- 0x00014a94 LUI
        S.R10 = 0x64000
        -- 0x00014a98 ADDI
        S.R10 = BitAnd((S.R10 + (1964)), 0xFFFFFFFF)
        -- 0x00014a9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14a94] = 3

EsoDoom.AotBlocks[0x14aa0] = function(S)
        -- 0x00014aa0 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014aa4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00014aa8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00014aac ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014ab0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x14b60 else S.pc = 0x14ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14aa0] = 5

EsoDoom.AotBlocks[0x14ab4] = function(S)
        -- 0x00014ab4 LUI
        S.R15 = 0x498000
        -- 0x00014ab8 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014abc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014ac0 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00014ac4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14b78 else S.pc = 0x14ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ab4] = 5

EsoDoom.AotBlocks[0x14ac8] = function(S)
        -- 0x00014ac8 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014acc BEQ
        if S.R14 == S.R0 then S.pc = 0x14ad8 else S.pc = 0x14ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ac8] = 2

EsoDoom.AotBlocks[0x14ad0] = function(S)
        -- 0x00014ad0 LW
        S.R14 = S.mem[(S.R17 + (4))] or 0
        -- 0x00014ad4 BEQ
        if S.R14 == S.R0 then S.pc = 0x14c8c else S.pc = 0x14ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ad0] = 2

EsoDoom.AotBlocks[0x14ad8] = function(S)
        -- 0x00014ad8 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00014adc BEQ
        if S.R14 == S.R0 then S.pc = 0x14c08 else S.pc = 0x14ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ad8] = 2

EsoDoom.AotBlocks[0x14ae0] = function(S)
        -- 0x00014ae0 LW
        S.R14 = S.mem[(S.R17 + (8))] or 0
        -- 0x00014ae4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14c08 else S.pc = 0x14ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ae0] = 2

EsoDoom.AotBlocks[0x14ae8] = function(S)
        -- 0x00014ae8 LUI
        S.R14 = 0x497000
        -- 0x00014aec LUI
        S.R11 = 0x64000
        -- 0x00014af0 ADDI
        S.R11 = BitAnd((S.R11 + (2004)), 0xFFFFFFFF)
        -- 0x00014af4 ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014af8 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014afc SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00014b00 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014b04 JAL
        S.R1 = 0x14b08
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14ae8] = 8

EsoDoom.AotBlocks[0x14b00] = function(S)
        -- 0x00014b00 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014b04 JAL
        S.R1 = 0x14b08
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14b00] = 2

EsoDoom.AotBlocks[0x14b08] = function(S)
        -- 0x00014b08 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014b0c LUI
        S.R14 = 0x497000
        -- 0x00014b10 ADDI
        S.R14 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014b14 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014b18 SLLI
        S.R11 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00014b1c ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00014b20 LUI
        S.R12 = 0x498000
        -- 0x00014b24 SLLI
        S.R11 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00014b28 ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x00014b2c LUI
        S.R15 = 0x498000
        -- 0x00014b30 LW
        S.R6 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014b34 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x00014b38 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014b3c ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014b40 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00014b44 SB
        do local a = S.R14 + (7)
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
        -- 0x00014b48 SW
        S.mem[(S.R12 + (224))] = S.R14
        -- 0x00014b4c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014b50 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014b54 BNE
        if S.R6 ~= S.R0 then S.pc = 0x14d38 else S.pc = 0x14b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b08] = 20

EsoDoom.AotBlocks[0x14b58] = function(S)
        -- 0x00014b58 LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014b5c BEQ
        if S.R14 == S.R0 then S.pc = 0x14c08 else S.pc = 0x14b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b58] = 2

EsoDoom.AotBlocks[0x14b60] = function(S)
        -- 0x00014b60 LW
        S.R15 = S.mem[(S.R3 + (-1048))] or 0
        -- 0x00014b64 SW
        S.mem[(S.R3 + (-1000))] = S.R16
        -- 0x00014b68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x14bf8 else S.pc = 0x14b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b60] = 3

EsoDoom.AotBlocks[0x14b6c] = function(S)
        -- 0x00014b6c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00014b70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00014b74 JAL
        S.pc = 0x195e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14b6c] = 3

EsoDoom.AotBlocks[0x14b78] = function(S)
        -- 0x00014b78 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x00014b7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x14ac8 else S.pc = 0x14b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b78] = 2

EsoDoom.AotBlocks[0x14b80] = function(S)
        -- 0x00014b80 LUI
        S.R6 = 0x497000
        -- 0x00014b84 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00014b88 LUI
        S.R11 = 0x64000
        -- 0x00014b8c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00014b90 ADDI
        S.R11 = BitAnd((S.R11 + (2004)), 0xFFFFFFFF)
        -- 0x00014b94 ADDI
        S.R10 = BitAnd((S.R6 + (1460)), 0xFFFFFFFF)
        -- 0x00014b98 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014b9c JAL
        S.R1 = 0x14ba0
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14b80] = 8

EsoDoom.AotBlocks[0x14ba0] = function(S)
        -- 0x00014ba0 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014ba4 LUI
        S.R14 = 0x498000
        -- 0x00014ba8 SLLI
        S.R12 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00014bac ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014bb0 SLLI
        S.R12 = BitAnd((S.R12 * 32), 0xFFFFFFFF)
        -- 0x00014bb4 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00014bb8 LUI
        S.R6 = 0x497000
        -- 0x00014bbc LUI
        S.R15 = 0x498000
        -- 0x00014bc0 LW
        S.R11 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014bc4 ADDI
        S.R6 = BitAnd((S.R6 + (1460)), 0xFFFFFFFF)
        -- 0x00014bc8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00014bcc ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014bd0 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00014bd4 SW
        S.mem[(S.R14 + (224))] = S.R6
        -- 0x00014bd8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014bdc LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014be0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x14d08 else S.pc = 0x14be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ba0] = 17

EsoDoom.AotBlocks[0x14be4] = function(S)
        -- 0x00014be4 LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014be8 BEQ
        if S.R14 == S.R0 then S.pc = 0x14ac8 else S.pc = 0x14bec end
        return
end
EsoDoom.AotBlockInsnCounts[0x14be4] = 2

EsoDoom.AotBlocks[0x14bec] = function(S)
        -- 0x00014bec LW
        S.R15 = S.mem[(S.R3 + (-1048))] or 0
        -- 0x00014bf0 SW
        S.mem[(S.R3 + (-1000))] = S.R16
        -- 0x00014bf4 BEQ
        if S.R15 == S.R0 then S.pc = 0x14b6c else S.pc = 0x14bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bec] = 3

EsoDoom.AotBlocks[0x14bf4] = function(S)
        -- 0x00014bf4 BEQ
        if S.R15 == S.R0 then S.pc = 0x14b6c else S.pc = 0x14bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bf4] = 1

EsoDoom.AotBlocks[0x14bf8] = function(S)
        -- 0x00014bf8 JAL
        S.R1 = 0x14bfc
        S.pc = 0x13a2c
        return
end
EsoDoom.AotBlockInsnCounts[0x14bf8] = 1

EsoDoom.AotBlocks[0x14bfc] = function(S)
        -- 0x00014bfc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00014c00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00014c04 JAL
        S.pc = 0x195e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14bfc] = 3

EsoDoom.AotBlocks[0x14c08] = function(S)
        -- 0x00014c08 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00014c0c BEQ
        if S.R14 == S.R0 then S.pc = 0x14b60 else S.pc = 0x14c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c08] = 2

EsoDoom.AotBlocks[0x14c10] = function(S)
        -- 0x00014c10 LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x00014c14 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14b60 else S.pc = 0x14c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c10] = 2

EsoDoom.AotBlocks[0x14c18] = function(S)
        -- 0x00014c18 LUI
        S.R14 = 0x497000
        -- 0x00014c1c LUI
        S.R11 = 0x64000
        -- 0x00014c20 ADDI
        S.R11 = BitAnd((S.R11 + (2004)), 0xFFFFFFFF)
        -- 0x00014c24 ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014c28 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014c2c SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014c30 JAL
        S.R1 = 0x14c34
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14c18] = 7

EsoDoom.AotBlocks[0x14c34] = function(S)
        -- 0x00014c34 LUI
        S.R15 = 0x498000
        -- 0x00014c38 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014c3c SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00014c40 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014c44 LUI
        S.R14 = 0x497000
        -- 0x00014c48 ADDI
        S.R15 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014c4c LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014c50 SLLI
        S.R13 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00014c54 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00014c58 LUI
        S.R14 = 0x498000
        -- 0x00014c5c SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00014c60 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00014c64 LW
        S.R11 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014c68 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x00014c6c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00014c70 SB
        do local a = S.R15 + (7)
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
        -- 0x00014c74 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00014c78 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014c7c BEQ
        if S.R11 == S.R0 then S.pc = 0x14b60 else S.pc = 0x14c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c34] = 19

EsoDoom.AotBlocks[0x14c4c] = function(S)
        -- 0x00014c4c LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014c50 SLLI
        S.R13 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00014c54 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00014c58 LUI
        S.R14 = 0x498000
        -- 0x00014c5c SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00014c60 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00014c64 LW
        S.R11 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014c68 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x00014c6c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00014c70 SB
        do local a = S.R15 + (7)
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
        -- 0x00014c74 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00014c78 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014c7c BEQ
        if S.R11 == S.R0 then S.pc = 0x14b60 else S.pc = 0x14c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c4c] = 13

EsoDoom.AotBlocks[0x14c80] = function(S)
        -- 0x00014c80 JAL
        S.R1 = 0x14c84
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x14c80] = 1

EsoDoom.AotBlocks[0x14c84] = function(S)
        -- 0x00014c84 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014c88 JAL
        S.pc = 0x14b60
        return
end
EsoDoom.AotBlockInsnCounts[0x14c84] = 2

EsoDoom.AotBlocks[0x14c8c] = function(S)
        -- 0x00014c8c LUI
        S.R14 = 0x497000
        -- 0x00014c90 LUI
        S.R11 = 0x64000
        -- 0x00014c94 ADDI
        S.R11 = BitAnd((S.R11 + (2004)), 0xFFFFFFFF)
        -- 0x00014c98 ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014c9c ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014ca0 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00014ca4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014ca8 JAL
        S.R1 = 0x14cac
        S.pc = 0x1f2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14c8c] = 8

EsoDoom.AotBlocks[0x14cac] = function(S)
        -- 0x00014cac LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014cb0 LUI
        S.R14 = 0x497000
        -- 0x00014cb4 ADDI
        S.R14 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014cb8 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014cbc SLLI
        S.R11 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00014cc0 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00014cc4 LUI
        S.R12 = 0x498000
        -- 0x00014cc8 SLLI
        S.R11 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00014ccc ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x00014cd0 LUI
        S.R15 = 0x498000
        -- 0x00014cd4 LW
        S.R6 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014cd8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00014cdc ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014ce0 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014ce4 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00014ce8 SB
        do local a = S.R14 + (7)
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
        -- 0x00014cec SW
        S.mem[(S.R12 + (224))] = S.R14
        -- 0x00014cf0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014cf4 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014cf8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x14d20 else S.pc = 0x14cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x14cac] = 20

EsoDoom.AotBlocks[0x14cfc] = function(S)
        -- 0x00014cfc LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014d00 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14b60 else S.pc = 0x14d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14cfc] = 2

EsoDoom.AotBlocks[0x14d00] = function(S)
        -- 0x00014d00 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14b60 else S.pc = 0x14d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14d00] = 1

EsoDoom.AotBlocks[0x14d04] = function(S)
        -- 0x00014d04 JAL
        S.pc = 0x14ad8
        return
end
EsoDoom.AotBlockInsnCounts[0x14d04] = 1

EsoDoom.AotBlocks[0x14d08] = function(S)
        -- 0x00014d08 JAL
        S.R1 = 0x14d0c
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x14d08] = 1

EsoDoom.AotBlocks[0x14d0c] = function(S)
        -- 0x00014d0c LUI
        S.R15 = 0x498000
        -- 0x00014d10 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014d14 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014d18 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014d1c JAL
        S.pc = 0x14be4
        return
end
EsoDoom.AotBlockInsnCounts[0x14d0c] = 5

EsoDoom.AotBlocks[0x14d20] = function(S)
        -- 0x00014d20 JAL
        S.R1 = 0x14d24
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x14d20] = 1

EsoDoom.AotBlocks[0x14d24] = function(S)
        -- 0x00014d24 LUI
        S.R15 = 0x498000
        -- 0x00014d28 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014d2c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014d30 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014d34 JAL
        S.pc = 0x14cfc
        return
end
EsoDoom.AotBlockInsnCounts[0x14d24] = 5

EsoDoom.AotBlocks[0x14d38] = function(S)
        -- 0x00014d38 JAL
        S.R1 = 0x14d3c
        S.pc = 0x192a0
        return
end
EsoDoom.AotBlockInsnCounts[0x14d38] = 1

EsoDoom.AotBlocks[0x14d3c] = function(S)
        -- 0x00014d3c LUI
        S.R15 = 0x498000
        -- 0x00014d40 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014d44 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014d48 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014d4c JAL
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14d3c] = 5

EsoDoom.AotBlocks[0x14d4c] = function(S)
        -- 0x00014d4c JAL
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14d4c] = 1

EsoDoom.AotBlocks[0x14d50] = function(S)
        -- 0x00014d50 LUI
        S.R10 = 0x64000
        -- 0x00014d54 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x00014d58 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014d5c ADDI
        S.R10 = BitAnd((S.R10 + (2028)), 0xFFFFFFFF)
        -- 0x00014d60 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x00014d64 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00014d68 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00014d6c SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00014d70 JAL
        S.R1 = 0x14d74
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14d50] = 9

EsoDoom.AotBlocks[0x14d74] = function(S)
        -- 0x00014d74 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14d88 else S.pc = 0x14d78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14d74] = 1

EsoDoom.AotBlocks[0x14d78] = function(S)
        -- 0x00014d78 LUI
        S.R13 = 0x40000000
        -- 0x00014d7c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014d80 SW
        S.mem[(S.R3 + (224))] = S.R13
        -- 0x00014d84 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00014d88 LUI
        S.R10 = 0x64000
        -- 0x00014d8c ADDI
        S.R10 = BitAnd((S.R10 + (2036)), 0xFFFFFFFF)
        -- 0x00014d90 JAL
        S.R1 = 0x14d94
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14d78] = 7

EsoDoom.AotBlocks[0x14d88] = function(S)
        -- 0x00014d88 LUI
        S.R10 = 0x64000
        -- 0x00014d8c ADDI
        S.R10 = BitAnd((S.R10 + (2036)), 0xFFFFFFFF)
        -- 0x00014d90 JAL
        S.R1 = 0x14d94
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14d88] = 3

EsoDoom.AotBlocks[0x14d94] = function(S)
        -- 0x00014d94 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14da8 else S.pc = 0x14d98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14d94] = 1

EsoDoom.AotBlocks[0x14d98] = function(S)
        -- 0x00014d98 LUI
        S.R13 = 0xc0000000
        -- 0x00014d9c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014da0 SW
        S.mem[(S.R3 + (224))] = S.R13
        -- 0x00014da4 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00014da8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014dac LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00014db0 LUI
        S.R10 = 0x64000
        -- 0x00014db4 ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x00014db8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00014dbc SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00014dc0 JAL
        S.R1 = 0x14dc4
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14d98] = 11

EsoDoom.AotBlocks[0x14da8] = function(S)
        -- 0x00014da8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014dac LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00014db0 LUI
        S.R10 = 0x64000
        -- 0x00014db4 ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x00014db8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00014dbc SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00014dc0 JAL
        S.R1 = 0x14dc4
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14da8] = 7

EsoDoom.AotBlocks[0x14dc4] = function(S)
        -- 0x00014dc4 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14e28 else S.pc = 0x14dc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14dc4] = 1

EsoDoom.AotBlocks[0x14dc8] = function(S)
        -- 0x00014dc8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014dcc SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00014dd0 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00014dd4 JAL
        S.R1 = 0x14dd8
        S.pc = 0x49c88
        return
end
EsoDoom.AotBlockInsnCounts[0x14dc8] = 4

EsoDoom.AotBlocks[0x14dcc] = function(S)
        -- 0x00014dcc SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00014dd0 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00014dd4 JAL
        S.R1 = 0x14dd8
        S.pc = 0x49c88
        return
end
EsoDoom.AotBlockInsnCounts[0x14dcc] = 3

EsoDoom.AotBlocks[0x14dd8] = function(S)
        -- 0x00014dd8 LUI
        S.R10 = 0x64000
        -- 0x00014ddc ADDI
        S.R10 = BitAnd((S.R10 + (228)), 0xFFFFFFFF)
        -- 0x00014de0 JAL
        S.R1 = 0x14de4
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x14dd8] = 3

EsoDoom.AotBlocks[0x14de4] = function(S)
        -- 0x00014de4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x00014de8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00014dec ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00014df0 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00014df4 JAL
        S.R1 = 0x14df8
        S.pc = 0x12bfc
        return
end
EsoDoom.AotBlockInsnCounts[0x14de4] = 5

EsoDoom.AotBlocks[0x14df8] = function(S)
        -- 0x00014df8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014dfc LUI
        S.R10 = 0x65000
        -- 0x00014e00 ADDI
        S.R10 = BitAnd((S.R10 + (-2040)), 0xFFFFFFFF)
        -- 0x00014e04 SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x00014e08 JAL
        S.R1 = 0x14e0c
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14df8] = 5

EsoDoom.AotBlocks[0x14e00] = function(S)
        -- 0x00014e00 ADDI
        S.R10 = BitAnd((S.R10 + (-2040)), 0xFFFFFFFF)
        -- 0x00014e04 SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x00014e08 JAL
        S.R1 = 0x14e0c
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14e00] = 3

EsoDoom.AotBlocks[0x14e08] = function(S)
        -- 0x00014e08 JAL
        S.R1 = 0x14e0c
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14e08] = 1

EsoDoom.AotBlocks[0x14e0c] = function(S)
        -- 0x00014e0c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14e18 else S.pc = 0x14e10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e0c] = 1

EsoDoom.AotBlocks[0x14e10] = function(S)
        -- 0x00014e10 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014e14 SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x00014e18 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x00014e1c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00014e20 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00014e24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e10] = 6

EsoDoom.AotBlocks[0x14e18] = function(S)
        -- 0x00014e18 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x00014e1c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00014e20 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00014e24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e18] = 4

EsoDoom.AotBlocks[0x14e28] = function(S)
        -- 0x00014e28 LUI
        S.R10 = 0x64000
        -- 0x00014e2c ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00014e30 JAL
        S.R1 = 0x14e34
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14e28] = 3

EsoDoom.AotBlocks[0x14e34] = function(S)
        -- 0x00014e34 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00014e38 JAL
        S.pc = 0x14dcc
        return
end
EsoDoom.AotBlockInsnCounts[0x14e34] = 2

EsoDoom.AotBlocks[0x14e3c] = function(S)
        -- 0x00014e3c LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00014e40 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x00014e44 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x00014e48 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x00014e4c SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x00014e50 SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x00014e54 SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x00014e58 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x00014e5c SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x00014e60 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x00014e64 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x00014e68 SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x00014e6c BEQ
        if S.R15 == S.R0 then S.pc = 0x14e78 else S.pc = 0x14e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e3c] = 13

EsoDoom.AotBlocks[0x14e6c] = function(S)
        -- 0x00014e6c BEQ
        if S.R15 == S.R0 then S.pc = 0x14e78 else S.pc = 0x14e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e6c] = 1

EsoDoom.AotBlocks[0x14e70] = function(S)
        -- 0x00014e70 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014e74 SW
        S.mem[(S.R3 + (-1040))] = S.R14
        -- 0x00014e78 LUI
        S.R10 = 0x484000
        -- 0x00014e7c ADDI
        S.R10 = BitAnd((S.R10 + (804)), 0xFFFFFFFF)
        -- 0x00014e80 JAL
        S.R1 = 0x14e84
        S.pc = 0x132cc
        return
end
EsoDoom.AotBlockInsnCounts[0x14e70] = 5

EsoDoom.AotBlocks[0x14e78] = function(S)
        -- 0x00014e78 LUI
        S.R10 = 0x484000
        -- 0x00014e7c ADDI
        S.R10 = BitAnd((S.R10 + (804)), 0xFFFFFFFF)
        -- 0x00014e80 JAL
        S.R1 = 0x14e84
        S.pc = 0x132cc
        return
end
EsoDoom.AotBlockInsnCounts[0x14e78] = 3

EsoDoom.AotBlocks[0x14e84] = function(S)
        -- 0x00014e84 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00014e88 LW
        S.R12 = S.mem[(S.R3 + (-1032))] or 0
        -- 0x00014e8c LW
        S.R13 = S.mem[(S.R3 + (-1036))] or 0
        -- 0x00014e90 LW
        S.R14 = S.mem[(S.R3 + (-1028))] or 0
        -- 0x00014e94 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x00014e98 LW
        S.R15 = S.mem[(S.R3 + (-1044))] or 0
        -- 0x00014e9c LW
        S.R11 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014ea0 SW
        S.mem[(S.R2 + (24))] = S.R12
        -- 0x00014ea4 SW
        S.mem[(S.R2 + (40))] = S.R13
        -- 0x00014ea8 LW
        S.R12 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00014eac LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00014eb0 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00014eb4 SW
        S.mem[(S.R2 + (64))] = S.R15
        -- 0x00014eb8 LW
        S.R14 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00014ebc LW
        S.R15 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00014ec0 LUI
        S.R10 = 0x64000
        -- 0x00014ec4 ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x00014ec8 SW
        S.mem[(S.R2 + (48))] = S.R11
        -- 0x00014ecc SW
        S.mem[(S.R2 + (28))] = S.R12
        -- 0x00014ed0 SW
        S.mem[(S.R2 + (32))] = S.R13
        -- 0x00014ed4 SW
        S.mem[(S.R2 + (36))] = S.R14
        -- 0x00014ed8 SW
        S.mem[(S.R2 + (60))] = S.R15
        -- 0x00014edc JAL
        S.R1 = 0x14ee0
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x14e84] = 23

EsoDoom.AotBlocks[0x14ee0] = function(S)
        -- 0x00014ee0 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15020 else S.pc = 0x14ee4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ee0] = 1

EsoDoom.AotBlocks[0x14ee4] = function(S)
        -- 0x00014ee4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014ee8 SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x00014eec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014ef0 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00014ef4 JAL
        S.R1 = 0x14ef8
        S.pc = 0x12bd0
        return
end
EsoDoom.AotBlockInsnCounts[0x14ee4] = 5

EsoDoom.AotBlocks[0x14ee8] = function(S)
        -- 0x00014ee8 SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x00014eec ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014ef0 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00014ef4 JAL
        S.R1 = 0x14ef8
        S.pc = 0x12bd0
        return
end
EsoDoom.AotBlockInsnCounts[0x14ee8] = 4

EsoDoom.AotBlocks[0x14ef8] = function(S)
        -- 0x00014ef8 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00014efc LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00014f00 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00014f04 SW
        S.mem[(S.R3 + (-1016))] = S.R15
        -- 0x00014f08 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00014f0c SW
        S.mem[(S.R3 + (-1044))] = S.R14
        -- 0x00014f10 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00014f14 SW
        S.mem[(S.R3 + (-1020))] = S.R15
        -- 0x00014f18 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00014f1c LW
        S.R13 = S.mem[(S.R2 + (40))] or 0
        -- 0x00014f20 LW
        S.R11 = S.mem[(S.R2 + (44))] or 0
        -- 0x00014f24 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00014f28 SW
        S.mem[(S.R3 + (-1024))] = S.R14
        -- 0x00014f2c SW
        S.mem[(S.R3 + (-732))] = S.R15
        -- 0x00014f30 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00014f34 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00014f38 SW
        S.mem[(S.R3 + (-768))] = S.R12
        -- 0x00014f3c SW
        S.mem[(S.R3 + (-1032))] = S.R14
        -- 0x00014f40 SW
        S.mem[(S.R3 + (-1036))] = S.R13
        -- 0x00014f44 SW
        S.mem[(S.R3 + (-1028))] = S.R11
        -- 0x00014f48 SW
        S.mem[(S.R3 + (-812))] = S.R15
        -- 0x00014f4c SW
        S.mem[(S.R3 + (-776))] = S.R10
        -- 0x00014f50 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15034 else S.pc = 0x14f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ef8] = 23

EsoDoom.AotBlocks[0x14f00] = function(S)
        -- 0x00014f00 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00014f04 SW
        S.mem[(S.R3 + (-1016))] = S.R15
        -- 0x00014f08 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00014f0c SW
        S.mem[(S.R3 + (-1044))] = S.R14
        -- 0x00014f10 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00014f14 SW
        S.mem[(S.R3 + (-1020))] = S.R15
        -- 0x00014f18 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00014f1c LW
        S.R13 = S.mem[(S.R2 + (40))] or 0
        -- 0x00014f20 LW
        S.R11 = S.mem[(S.R2 + (44))] or 0
        -- 0x00014f24 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00014f28 SW
        S.mem[(S.R3 + (-1024))] = S.R14
        -- 0x00014f2c SW
        S.mem[(S.R3 + (-732))] = S.R15
        -- 0x00014f30 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00014f34 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00014f38 SW
        S.mem[(S.R3 + (-768))] = S.R12
        -- 0x00014f3c SW
        S.mem[(S.R3 + (-1032))] = S.R14
        -- 0x00014f40 SW
        S.mem[(S.R3 + (-1036))] = S.R13
        -- 0x00014f44 SW
        S.mem[(S.R3 + (-1028))] = S.R11
        -- 0x00014f48 SW
        S.mem[(S.R3 + (-812))] = S.R15
        -- 0x00014f4c SW
        S.mem[(S.R3 + (-776))] = S.R10
        -- 0x00014f50 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15034 else S.pc = 0x14f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14f00] = 21

EsoDoom.AotBlocks[0x14f54] = function(S)
        -- 0x00014f54 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x00014f58 LUI
        S.R15 = 0x498000
        -- 0x00014f5c LUI
        S.R10 = 0x65000
        -- 0x00014f60 SLTIU
        S.R28 = (S.R16 < 0x2) and 1 or 0
        -- 0x00014f64 SLTIU
        S.R6 = (S.R16 < 0x3) and 1 or 0
        -- 0x00014f68 SLTIU
        S.R17 = (S.R16 < 0x4) and 1 or 0
        -- 0x00014f6c ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014f70 SLTIU
        S.R28 = (S.R28 < 0x1) and 1 or 0
        -- 0x00014f74 SLTU
        S.R16 = (S.R0 < S.R16) and 1 or 0
        -- 0x00014f78 SLTIU
        S.R6 = (S.R6 < 0x1) and 1 or 0
        -- 0x00014f7c SLTIU
        S.R17 = (S.R17 < 0x1) and 1 or 0
        -- 0x00014f80 ADDI
        S.R10 = BitAnd((S.R10 + (-1920)), 0xFFFFFFFF)
        -- 0x00014f84 SW
        S.mem[(S.R15 + (4))] = S.R28
        -- 0x00014f88 SW
        S.mem[(S.R15 + (0))] = S.R16
        -- 0x00014f8c SW
        S.mem[(S.R15 + (8))] = S.R6
        -- 0x00014f90 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x00014f94 JAL
        S.R1 = 0x14f98
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x14f54] = 17

EsoDoom.AotBlocks[0x14f98] = function(S)
        -- 0x00014f98 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014f9c LW
        S.R13 = S.mem[(S.R2 + (72))] or 0
        -- 0x00014fa0 LUI
        S.R10 = 0x65000
        -- 0x00014fa4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00014fa8 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00014fac ADDI
        S.R10 = BitAnd((S.R10 + (-1856)), 0xFFFFFFFF)
        -- 0x00014fb0 JAL
        S.R1 = 0x14fb4
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x14f98] = 7

EsoDoom.AotBlocks[0x14fb4] = function(S)
        -- 0x00014fb4 LW
        S.R11 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00014fb8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14ff0 else S.pc = 0x14fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14fb4] = 2

EsoDoom.AotBlocks[0x14fbc] = function(S)
        -- 0x00014fbc LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00014fc0 BEQ
        if S.R15 == S.R0 then S.pc = 0x14ff0 else S.pc = 0x14fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14fbc] = 2

EsoDoom.AotBlocks[0x14fc4] = function(S)
        -- 0x00014fc4 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00014fc8 BEQ
        if S.R11 == S.R15 then S.pc = 0x1506c else S.pc = 0x14fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x14fc4] = 2

EsoDoom.AotBlocks[0x14fcc] = function(S)
        -- 0x00014fcc LUI
        S.R10 = 0x65000
        -- 0x00014fd0 ADDI
        S.R10 = BitAnd((S.R10 + (-1772)), 0xFFFFFFFF)
        -- 0x00014fd4 JAL
        S.R1 = 0x14fd8
        S.pc = 0x52f20
        return
end
EsoDoom.AotBlockInsnCounts[0x14fcc] = 3

EsoDoom.AotBlocks[0x14fd8] = function(S)
        -- 0x00014fd8 LW
        S.R14 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00014fdc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014fe0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15054 else S.pc = 0x14fe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14fd8] = 3

EsoDoom.AotBlocks[0x14fe4] = function(S)
        -- 0x00014fe4 LUI
        S.R10 = 0x68000
        -- 0x00014fe8 ADDI
        S.R10 = BitAnd((S.R10 + (-1820)), 0xFFFFFFFF)
        -- 0x00014fec JAL
        S.R1 = 0x14ff0
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x14fe4] = 3

EsoDoom.AotBlocks[0x14ff0] = function(S)
        -- 0x00014ff0 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x00014ff4 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x00014ff8 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x00014ffc LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x00015000 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x00015004 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x00015008 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0001500c LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x00015010 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x00015014 LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x00015018 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0001501c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ff0] = 12

EsoDoom.AotBlocks[0x15020] = function(S)
        -- 0x00015020 LUI
        S.R10 = 0x64000
        -- 0x00015024 ADDI
        S.R10 = BitAnd((S.R10 + (2044)), 0xFFFFFFFF)
        -- 0x00015028 JAL
        S.R1 = 0x1502c
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x15020] = 3

EsoDoom.AotBlocks[0x1502c] = function(S)
        -- 0x0001502c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00015030 JAL
        S.pc = 0x14ee8
        return
end
EsoDoom.AotBlockInsnCounts[0x1502c] = 2

EsoDoom.AotBlocks[0x15034] = function(S)
        -- 0x00015034 LUI
        S.R10 = 0x65000
        -- 0x00015038 ADDI
        S.R10 = BitAnd((S.R10 + (-2028)), 0xFFFFFFFF)
        -- 0x0001503c JAL
        S.R1 = 0x15040
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x15034] = 3

EsoDoom.AotBlocks[0x15040] = function(S)
        -- 0x00015040 LW
        S.R11 = S.mem[(S.R3 + (-1028))] or 0
        -- 0x00015044 LW
        S.R13 = S.mem[(S.R3 + (-1036))] or 0
        -- 0x00015048 LW
        S.R14 = S.mem[(S.R3 + (-1032))] or 0
        -- 0x0001504c LW
        S.R12 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00015050 JAL
        S.pc = 0x14f54
        return
end
EsoDoom.AotBlockInsnCounts[0x15040] = 5

EsoDoom.AotBlocks[0x15054] = function(S)
        -- 0x00015054 ADDI
        S.R10 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x00015058 JAL
        S.R1 = 0x1505c
        S.pc = 0x52f6c
        return
end
EsoDoom.AotBlockInsnCounts[0x15054] = 2

EsoDoom.AotBlocks[0x1505c] = function(S)
        -- 0x0001505c LUI
        S.R10 = 0x68000
        -- 0x00015060 ADDI
        S.R10 = BitAnd((S.R10 + (-1820)), 0xFFFFFFFF)
        -- 0x00015064 JAL
        S.R1 = 0x15068
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x1505c] = 3

EsoDoom.AotBlocks[0x15068] = function(S)
        -- 0x00015068 JAL
        S.pc = 0x14ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x15068] = 1

EsoDoom.AotBlocks[0x1506c] = function(S)
        -- 0x0001506c LUI
        S.R10 = 0x64000
        -- 0x00015070 ADDI
        S.R10 = BitAnd((S.R10 + (1632)), 0xFFFFFFFF)
        -- 0x00015074 JAL
        S.R1 = 0x15078
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x1506c] = 3

EsoDoom.AotBlocks[0x15078] = function(S)
        -- 0x00015078 BNE
        if S.R10 ~= S.R0 then S.pc = 0x15084 else S.pc = 0x1507c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15078] = 1

EsoDoom.AotBlocks[0x1507c] = function(S)
        -- 0x0001507c LW
        S.R11 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00015080 JAL
        S.pc = 0x14fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x1507c] = 2

EsoDoom.AotBlocks[0x15084] = function(S)
        -- 0x00015084 LUI
        S.R10 = 0x65000
        -- 0x00015088 ADDI
        S.R10 = BitAnd((S.R10 + (-1828)), 0xFFFFFFFF)
        -- 0x0001508c JAL
        S.R1 = 0x15090
        S.pc = 0x530e8
        return
end
EsoDoom.AotBlockInsnCounts[0x15084] = 3

EsoDoom.AotBlocks[0x15090] = function(S)
        -- 0x00015090 JAL
        S.pc = 0x14ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x15090] = 1

EsoDoom.AotBlocks[0x15094] = function(S)
        -- 0x00015094 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00015098 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001509c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000150a0 SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x000150a4 SW
        S.mem[(S.R3 + (-764))] = S.R0
        -- 0x000150a8 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x000150ac ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000150b0 LW
        S.R13 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x000150b4 LW
        S.R16 = S.mem[(S.R3 + (-724))] or 0
        -- 0x000150b8 LW
        S.R10 = S.mem[(S.R3 + (-728))] or 0
        -- 0x000150bc BEQ
        if S.R14 == S.R15 then S.pc = 0x15178 else S.pc = 0x150c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15094] = 11

EsoDoom.AotBlocks[0x150bc] = function(S)
        -- 0x000150bc BEQ
        if S.R14 == S.R15 then S.pc = 0x15178 else S.pc = 0x150c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150bc] = 1

EsoDoom.AotBlocks[0x150c0] = function(S)
        -- 0x000150c0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000150c4 BEQ
        if S.R13 == S.R15 then S.pc = 0x15134 else S.pc = 0x150c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150c0] = 2

EsoDoom.AotBlocks[0x150c8] = function(S)
        -- 0x000150c8 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000150cc BEQ
        if S.R13 == S.R15 then S.pc = 0x15260 else S.pc = 0x150d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150c8] = 2

EsoDoom.AotBlocks[0x150d0] = function(S)
        -- 0x000150d0 LUI
        S.R15 = 0x484000
        -- 0x000150d4 ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x000150d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x152a0 else S.pc = 0x150dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x150d0] = 3

EsoDoom.AotBlocks[0x150dc] = function(S)
        -- 0x000150dc ADDI
        S.R13 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x000150e0 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000150e4 JAL
        S.pc = 0x150f0
        return
end
EsoDoom.AotBlockInsnCounts[0x150dc] = 3

EsoDoom.AotBlocks[0x150e8] = function(S)
        -- 0x000150e8 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000150ec BEQ
        if S.R13 == S.R15 then S.pc = 0x1511c else S.pc = 0x150f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150e8] = 2

EsoDoom.AotBlocks[0x150f0] = function(S)
        -- 0x000150f0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000150f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x150e8 else S.pc = 0x150f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150f0] = 2

EsoDoom.AotBlocks[0x150f8] = function(S)
        -- 0x000150f8 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000150fc BNE
        if S.R16 ~= S.R14 then S.pc = 0x150e8 else S.pc = 0x15100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150f8] = 2

EsoDoom.AotBlocks[0x15100] = function(S)
        -- 0x00015100 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015104 BNE
        if S.R10 ~= S.R14 then S.pc = 0x150e8 else S.pc = 0x15108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15100] = 2

EsoDoom.AotBlocks[0x15108] = function(S)
        -- 0x00015108 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x0001510c LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015110 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015114 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015118 BNE
        if S.R13 ~= S.R15 then S.pc = 0x150f0 else S.pc = 0x1511c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15108] = 5

EsoDoom.AotBlocks[0x1511c] = function(S)
        -- 0x0001511c BEQ
        if S.R17 == S.R0 then S.pc = 0x15128 else S.pc = 0x15120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1511c] = 1

EsoDoom.AotBlocks[0x15120] = function(S)
        -- 0x00015120 SW
        S.mem[(S.R3 + (-964))] = S.R28
        -- 0x00015124 SW
        S.mem[(S.R3 + (-960))] = S.R6
        -- 0x00015128 SW
        S.mem[(S.R3 + (-952))] = S.R0
        -- 0x0001512c SW
        S.mem[(S.R3 + (-956))] = S.R0
        -- 0x00015130 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15120] = 5

EsoDoom.AotBlocks[0x15128] = function(S)
        -- 0x00015128 SW
        S.mem[(S.R3 + (-952))] = S.R0
        -- 0x0001512c SW
        S.mem[(S.R3 + (-956))] = S.R0
        -- 0x00015130 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15128] = 3

EsoDoom.AotBlocks[0x15134] = function(S)
        -- 0x00015134 LUI
        S.R15 = 0x484000
        -- 0x00015138 ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x0001513c ADDI
        S.R13 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x00015140 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015144 JAL
        S.pc = 0x15150
        return
end
EsoDoom.AotBlockInsnCounts[0x15134] = 5

EsoDoom.AotBlocks[0x15148] = function(S)
        -- 0x00015148 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001514c BEQ
        if S.R13 == S.R15 then S.pc = 0x1511c else S.pc = 0x15150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15148] = 2

EsoDoom.AotBlocks[0x15150] = function(S)
        -- 0x00015150 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015154 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15148 else S.pc = 0x15158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15150] = 2

EsoDoom.AotBlocks[0x15158] = function(S)
        -- 0x00015158 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001515c BNE
        if S.R16 ~= S.R14 then S.pc = 0x15148 else S.pc = 0x15160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15158] = 2

EsoDoom.AotBlocks[0x15160] = function(S)
        -- 0x00015160 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015164 BNE
        if S.R10 ~= S.R14 then S.pc = 0x15148 else S.pc = 0x15168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15160] = 2

EsoDoom.AotBlocks[0x15168] = function(S)
        -- 0x00015168 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x0001516c LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015170 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015174 JAL
        S.pc = 0x15148
        return
end
EsoDoom.AotBlockInsnCounts[0x15168] = 4

EsoDoom.AotBlocks[0x15178] = function(S)
        -- 0x00015178 LUI
        S.R15 = 0x484000
        -- 0x0001517c ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x00015180 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015184 ADDI
        S.R12 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x00015188 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001518c ADDI
        S.R30 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015190 BNE
        if S.R14 ~= S.R0 then S.pc = 0x151c4 else S.pc = 0x15194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15178] = 7

EsoDoom.AotBlocks[0x15194] = function(S)
        -- 0x00015194 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015198 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0001519c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000151a0 BEQ
        if S.R13 == S.R14 then S.pc = 0x151ac else S.pc = 0x151a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15194] = 4

EsoDoom.AotBlocks[0x151a4] = function(S)
        -- 0x000151a4 BEQ
        if S.R13 == S.R30 then S.pc = 0x15204 else S.pc = 0x151a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151a4] = 1

EsoDoom.AotBlocks[0x151a8] = function(S)
        -- 0x000151a8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x152d4 else S.pc = 0x151ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x151a8] = 1

EsoDoom.AotBlocks[0x151ac] = function(S)
        -- 0x000151ac LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000151b0 BEQ
        if S.R14 == S.R16 then S.pc = 0x151ec else S.pc = 0x151b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151ac] = 2

EsoDoom.AotBlocks[0x151b4] = function(S)
        -- 0x000151b4 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000151b8 BEQ
        if S.R12 == S.R15 then S.pc = 0x1511c else S.pc = 0x151bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x151b4] = 2

EsoDoom.AotBlocks[0x151bc] = function(S)
        -- 0x000151bc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000151c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x15194 else S.pc = 0x151c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151bc] = 2

EsoDoom.AotBlocks[0x151c4] = function(S)
        -- 0x000151c4 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000151c8 BNE
        if S.R13 ~= S.R11 then S.pc = 0x1521c else S.pc = 0x151cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x151c4] = 2

EsoDoom.AotBlocks[0x151cc] = function(S)
        -- 0x000151cc ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000151d0 BEQ
        if S.R15 == S.R12 then S.pc = 0x1511c else S.pc = 0x151d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151cc] = 2

EsoDoom.AotBlocks[0x151d4] = function(S)
        -- 0x000151d4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000151d8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x151cc else S.pc = 0x151dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x151d4] = 2

EsoDoom.AotBlocks[0x151dc] = function(S)
        -- 0x000151dc ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000151e0 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x000151e4 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000151e8 BNE
        if S.R14 ~= S.R16 then S.pc = 0x151b4 else S.pc = 0x151ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x151dc] = 4

EsoDoom.AotBlocks[0x151ec] = function(S)
        -- 0x000151ec LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000151f0 BNE
        if S.R14 ~= S.R10 then S.pc = 0x151b4 else S.pc = 0x151f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151ec] = 2

EsoDoom.AotBlocks[0x151f4] = function(S)
        -- 0x000151f4 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x000151f8 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000151fc ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015200 JAL
        S.pc = 0x151b4
        return
end
EsoDoom.AotBlockInsnCounts[0x151f4] = 4

EsoDoom.AotBlocks[0x15204] = function(S)
        -- 0x00015204 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015208 BEQ
        if S.R12 == S.R15 then S.pc = 0x1511c else S.pc = 0x1520c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15204] = 2

EsoDoom.AotBlocks[0x1520c] = function(S)
        -- 0x0001520c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015210 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1521c else S.pc = 0x15214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1520c] = 2

EsoDoom.AotBlocks[0x15214] = function(S)
        -- 0x00015214 SW
        S.mem[(S.R15 + (8))] = S.R13
        -- 0x00015218 JAL
        S.pc = 0x151a4
        return
end
EsoDoom.AotBlockInsnCounts[0x15214] = 2

EsoDoom.AotBlocks[0x1521c] = function(S)
        -- 0x0001521c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015220 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015224 BEQ
        if S.R13 == S.R11 then S.pc = 0x15244 else S.pc = 0x15228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1521c] = 3

EsoDoom.AotBlocks[0x15224] = function(S)
        -- 0x00015224 BEQ
        if S.R13 == S.R11 then S.pc = 0x15244 else S.pc = 0x15228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15224] = 1

EsoDoom.AotBlocks[0x15228] = function(S)
        -- 0x00015228 BEQ
        if S.R13 == S.R14 then S.pc = 0x151ec else S.pc = 0x1522c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15228] = 1

EsoDoom.AotBlocks[0x1522c] = function(S)
        -- 0x0001522c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015230 BEQ
        if S.R12 == S.R15 then S.pc = 0x1511c else S.pc = 0x15234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1522c] = 2

EsoDoom.AotBlocks[0x15234] = function(S)
        -- 0x00015234 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015238 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15224 else S.pc = 0x1523c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15234] = 2

EsoDoom.AotBlocks[0x1523c] = function(S)
        -- 0x0001523c SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00015240 JAL
        S.pc = 0x151a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1523c] = 2

EsoDoom.AotBlocks[0x15244] = function(S)
        -- 0x00015244 BEQ
        if S.R14 == S.R29 then S.pc = 0x151ec else S.pc = 0x15248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15244] = 1

EsoDoom.AotBlocks[0x15248] = function(S)
        -- 0x00015248 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001524c BEQ
        if S.R12 == S.R15 then S.pc = 0x1511c else S.pc = 0x15250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15248] = 2

EsoDoom.AotBlocks[0x15250] = function(S)
        -- 0x00015250 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015254 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15224 else S.pc = 0x15258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15250] = 2

EsoDoom.AotBlocks[0x15258] = function(S)
        -- 0x00015258 SW
        S.mem[(S.R15 + (8))] = S.R13
        -- 0x0001525c JAL
        S.pc = 0x151a4
        return
end
EsoDoom.AotBlockInsnCounts[0x15258] = 2

EsoDoom.AotBlocks[0x15260] = function(S)
        -- 0x00015260 LUI
        S.R15 = 0x484000
        -- 0x00015264 ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x00015268 ADDI
        S.R12 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x0001526c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015270 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015274 JAL
        S.pc = 0x15280
        return
end
EsoDoom.AotBlockInsnCounts[0x15260] = 6

EsoDoom.AotBlocks[0x15278] = function(S)
        -- 0x00015278 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001527c BEQ
        if S.R15 == S.R12 then S.pc = 0x1511c else S.pc = 0x15280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15278] = 2

EsoDoom.AotBlocks[0x15280] = function(S)
        -- 0x00015280 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015284 BNE
        if S.R14 ~= S.R13 then S.pc = 0x15278 else S.pc = 0x15288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15280] = 2

EsoDoom.AotBlocks[0x15288] = function(S)
        -- 0x00015288 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001528c BNE
        if S.R10 ~= S.R14 then S.pc = 0x15278 else S.pc = 0x15290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15288] = 2

EsoDoom.AotBlocks[0x15290] = function(S)
        -- 0x00015290 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x00015294 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015298 ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001529c JAL
        S.pc = 0x15278
        return
end
EsoDoom.AotBlockInsnCounts[0x15290] = 4

EsoDoom.AotBlocks[0x152a0] = function(S)
        -- 0x000152a0 ADDI
        S.R12 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x000152a4 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000152a8 JAL
        S.pc = 0x152b4
        return
end
EsoDoom.AotBlockInsnCounts[0x152a0] = 3

EsoDoom.AotBlocks[0x152ac] = function(S)
        -- 0x000152ac ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000152b0 BEQ
        if S.R15 == S.R12 then S.pc = 0x1511c else S.pc = 0x152b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152ac] = 2

EsoDoom.AotBlocks[0x152b4] = function(S)
        -- 0x000152b4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000152b8 BNE
        if S.R13 ~= S.R14 then S.pc = 0x152ac else S.pc = 0x152bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x152b4] = 2

EsoDoom.AotBlocks[0x152bc] = function(S)
        -- 0x000152bc LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000152c0 BNE
        if S.R10 ~= S.R14 then S.pc = 0x152ac else S.pc = 0x152c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152bc] = 2

EsoDoom.AotBlocks[0x152c4] = function(S)
        -- 0x000152c4 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x000152c8 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000152cc ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000152d0 JAL
        S.pc = 0x152ac
        return
end
EsoDoom.AotBlockInsnCounts[0x152c4] = 4

EsoDoom.AotBlocks[0x152d4] = function(S)
        -- 0x000152d4 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000152d8 BEQ
        if S.R12 == S.R15 then S.pc = 0x1511c else S.pc = 0x152dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x152d4] = 2

EsoDoom.AotBlocks[0x152dc] = function(S)
        -- 0x000152dc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000152e0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1521c else S.pc = 0x152e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152dc] = 2

EsoDoom.AotBlocks[0x152e4] = function(S)
        -- 0x000152e4 SW
        S.mem[(S.R15 + (8))] = S.R30
        -- 0x000152e8 JAL
        S.pc = 0x151a4
        return
end
EsoDoom.AotBlockInsnCounts[0x152e4] = 2

EsoDoom.AotBlocks[0x152ec] = function(S)
        -- 0x000152ec LW
        S.R14 = S.mem[(S.R3 + (-952))] or 0
        -- 0x000152f0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000152f4 BEQ
        if S.R14 == S.R15 then S.pc = 0x15300 else S.pc = 0x152f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152ec] = 3

EsoDoom.AotBlocks[0x152f8] = function(S)
        -- 0x000152f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000152fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152f8] = 2

EsoDoom.AotBlocks[0x15300] = function(S)
        -- 0x00015300 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00015304 BNE
        if S.R15 ~= S.R0 then S.pc = 0x152f8 else S.pc = 0x15308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15300] = 2

EsoDoom.AotBlocks[0x15308] = function(S)
        -- 0x00015308 LW
        S.R15 = S.mem[(S.R3 + (-980))] or 0
        -- 0x0001530c BNE
        if S.R15 ~= S.R0 then S.pc = 0x15374 else S.pc = 0x15310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15308] = 2

EsoDoom.AotBlocks[0x15310] = function(S)
        -- 0x00015310 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015314 LUI
        S.R15 = 0x484000
        -- 0x00015318 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x0001531c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015320 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00015324 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00015328 ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0001532c LUI
        S.R15 = 0x485000
        -- 0x00015330 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015334 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x00015338 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001533c SW
        S.mem[(S.R3 + (-980))] = S.R6
        -- 0x00015340 LUI
        S.R13 = 0x488000
        -- 0x00015344 ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x00015348 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0001534c LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x00015350 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x00015354 SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x00015358 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0001535c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00015360 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015364 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00015368 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001536c SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015370 SW
        S.mem[(S.R3 + (-972))] = S.R14
        -- 0x00015374 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015378 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15310] = 27

EsoDoom.AotBlocks[0x15374] = function(S)
        -- 0x00015374 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015378 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15374] = 2

EsoDoom.AotBlocks[0x1537c] = function(S)
        -- 0x0001537c LW
        S.R12 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015380 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00015384 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015388 ADDI
        S.R13 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0001538c BEQ
        if S.R11 == S.R14 then S.pc = 0x153e8 else S.pc = 0x15390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1537c] = 5

EsoDoom.AotBlocks[0x15390] = function(S)
        -- 0x00015390 LW
        S.R12 = S.mem[(S.R3 + (-952))] or 0
        -- 0x00015394 SW
        S.mem[(S.R3 + (-956))] = S.R13
        -- 0x00015398 BEQ
        if S.R12 == S.R14 then S.pc = 0x1544c else S.pc = 0x1539c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15390] = 3

EsoDoom.AotBlocks[0x1539c] = function(S)
        -- 0x0001539c BNE
        if S.R12 ~= S.R0 then S.pc = 0x153fc else S.pc = 0x153a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1539c] = 1

EsoDoom.AotBlocks[0x153a0] = function(S)
        -- 0x000153a0 LW
        S.R10 = S.mem[(S.R3 + (-960))] or 0
        -- 0x000153a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000153a8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000153ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000153b0 JAL
        S.R1 = 0x153b4
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x153a0] = 5

EsoDoom.AotBlocks[0x153b4] = function(S)
        -- 0x000153b4 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x000153b8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000153bc ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000153c0 ADDI
        S.R14 = BitAnd((S.R14 + (250)), 0xFFFFFFFF)
        -- 0x000153c4 BGEU
        if S.R14 >= S.R13 then S.pc = 0x153dc else S.pc = 0x153c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153b4] = 5

EsoDoom.AotBlocks[0x153c8] = function(S)
        -- 0x000153c8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000153cc ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000153d0 SW
        S.mem[(S.R3 + (-956))] = S.R0
        -- 0x000153d4 SW
        S.mem[(S.R3 + (-952))] = S.R12
        -- 0x000153d8 SW
        S.mem[(S.R3 + (-1764))] = S.R13
        -- 0x000153dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000153e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000153e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153c8] = 8

EsoDoom.AotBlocks[0x153dc] = function(S)
        -- 0x000153dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000153e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000153e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153dc] = 3

EsoDoom.AotBlocks[0x153e8] = function(S)
        -- 0x000153e8 ADDI
        S.R14 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000153ec BLTU
        if S.R14 < S.R12 then S.pc = 0x15400 else S.pc = 0x153f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153e8] = 2

EsoDoom.AotBlocks[0x153f0] = function(S)
        -- 0x000153f0 LW
        S.R14 = S.mem[(S.R3 + (-952))] or 0
        -- 0x000153f4 SW
        S.mem[(S.R3 + (-956))] = S.R13
        -- 0x000153f8 BEQ
        if S.R14 == S.R11 then S.pc = 0x1544c else S.pc = 0x153fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x153f0] = 3

EsoDoom.AotBlocks[0x153f8] = function(S)
        -- 0x000153f8 BEQ
        if S.R14 == S.R11 then S.pc = 0x1544c else S.pc = 0x153fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x153f8] = 1

EsoDoom.AotBlocks[0x153fc] = function(S)
        -- 0x000153fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153fc] = 1

EsoDoom.AotBlocks[0x15400] = function(S)
        -- 0x00015400 LUI
        S.R14 = 0x498000
        -- 0x00015404 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00015408 LBU
        do local a = S.R14 + (13); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001540c BNE
        if S.R12 ~= S.R0 then S.pc = 0x15428 else S.pc = 0x15410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15400] = 4

EsoDoom.AotBlocks[0x15410] = function(S)
        -- 0x00015410 LBU
        do local a = S.R14 + (301); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015414 BNE
        if S.R12 ~= S.R0 then S.pc = 0x15428 else S.pc = 0x15418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15410] = 2

EsoDoom.AotBlocks[0x15418] = function(S)
        -- 0x00015418 LBU
        do local a = S.R14 + (589); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001541c BNE
        if S.R12 ~= S.R0 then S.pc = 0x15428 else S.pc = 0x15420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15418] = 2

EsoDoom.AotBlocks[0x15420] = function(S)
        -- 0x00015420 LBU
        do local a = S.R14 + (877); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015424 BEQ
        if S.R14 == S.R0 then S.pc = 0x153f0 else S.pc = 0x15428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15420] = 2

EsoDoom.AotBlocks[0x15428] = function(S)
        -- 0x00015428 LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x0001542c SW
        S.mem[(S.R3 + (-956))] = S.R13
        -- 0x00015430 ADDI
        S.R14 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00015434 BEQ
        if S.R12 == S.R14 then S.pc = 0x155dc else S.pc = 0x15438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15428] = 4

EsoDoom.AotBlocks[0x15438] = function(S)
        -- 0x00015438 LW
        S.R14 = S.mem[(S.R3 + (-952))] or 0
        -- 0x0001543c ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015440 SW
        S.mem[(S.R3 + (-708))] = S.R13
        -- 0x00015444 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015448 BNE
        if S.R14 ~= S.R15 then S.pc = 0x153fc else S.pc = 0x1544c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15438] = 5

EsoDoom.AotBlocks[0x1544c] = function(S)
        -- 0x0001544c LW
        S.R15 = S.mem[(S.R3 + (-972))] or 0
        -- 0x00015450 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00015454 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x00015458 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x153fc else S.pc = 0x1545c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1544c] = 4

EsoDoom.AotBlocks[0x15450] = function(S)
        -- 0x00015450 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00015454 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x00015458 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x153fc else S.pc = 0x1545c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15450] = 3

EsoDoom.AotBlocks[0x1545c] = function(S)
        -- 0x0001545c LW
        S.R15 = S.mem[(S.R3 + (-976))] or 0
        -- 0x00015460 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00015464 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015468 BEQ
        if S.R12 == S.R13 then S.pc = 0x15558 else S.pc = 0x1546c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1545c] = 4

EsoDoom.AotBlocks[0x1546c] = function(S)
        -- 0x0001546c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00015470 BEQ
        if S.R13 == S.R0 then S.pc = 0x15558 else S.pc = 0x15474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1546c] = 2

EsoDoom.AotBlocks[0x15474] = function(S)
        -- 0x00015474 LUI
        S.R12 = 0x489000
        -- 0x00015478 ADDI
        S.R12 = BitAnd((S.R12 + (-1240)), 0xFFFFFFFF)
        -- 0x0001547c BEQ
        if S.R15 == S.R12 then S.pc = 0x156a0 else S.pc = 0x15480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15474] = 3

EsoDoom.AotBlocks[0x15480] = function(S)
        -- 0x00015480 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015484 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00015488 LW
        S.R13 = S.mem[(S.R3 + (-984))] or 0
        -- 0x0001548c LUI
        S.R11 = 0x488000
        -- 0x00015490 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015494 ADDI
        S.R17 = BitAnd((S.R11 + (-1456)), 0xFFFFFFFF)
        -- 0x00015498 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0001549c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000154a0 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x000154a4 SW
        S.mem[(S.R3 + (-984))] = S.R13
        -- 0x000154a8 ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000154ac BNE
        if S.R13 ~= S.R12 then S.pc = 0x15710 else S.pc = 0x154b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15480] = 12

EsoDoom.AotBlocks[0x154b0] = function(S)
        -- 0x000154b0 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x000154b4 LUI
        S.R15 = 0x484000
        -- 0x000154b8 LW
        S.R30 = S.mem[(S.R3 + (-988))] or 0
        -- 0x000154bc SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000154c0 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x000154c4 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000154c8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000154cc SW
        S.mem[(S.R3 + (-992))] = S.R29
        -- 0x000154d0 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x000154d4 BEQ
        if S.R30 == S.R0 then S.pc = 0x15650 else S.pc = 0x154d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154b0] = 10

EsoDoom.AotBlocks[0x154d8] = function(S)
        -- 0x000154d8 ADDI
        S.R28 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000154dc MUL
        do local a = S.R12; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R28 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000154e0 LUI
        S.R13 = 0x485000
        -- 0x000154e4 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x000154e8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R30, S.R29), 0xFFFFFFFF)
        -- 0x000154ec SW
        S.mem[(S.R3 + (-988))] = S.R15
        -- 0x000154f0 ADD
        S.R28 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x000154f4 LW
        S.R15 = S.mem[(S.R28 + (40))] or 0
        -- 0x000154f8 SLLI
        S.R11 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000154fc SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00015500 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00015504 ADD
        S.R15 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00015508 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x0001550c BEQ
        if S.R11 == S.R0 then S.pc = 0x156ec else S.pc = 0x15510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154d8] = 14

EsoDoom.AotBlocks[0x15510] = function(S)
        -- 0x00015510 ADDI
        S.R11 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015514 MUL
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015518 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0001551c LW
        S.R12 = S.mem[(S.R13 + (12))] or 0
        -- 0x00015520 SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00015524 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00015528 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001552c ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00015530 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15540 else S.pc = 0x15534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15510] = 9

EsoDoom.AotBlocks[0x15534] = function(S)
        -- 0x00015534 SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x00015538 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x0001553c SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015540 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015544 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00015548 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15550 else S.pc = 0x1554c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15534] = 6

EsoDoom.AotBlocks[0x15540] = function(S)
        -- 0x00015540 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015544 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00015548 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15550 else S.pc = 0x1554c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15540] = 3

EsoDoom.AotBlocks[0x1554c] = function(S)
        -- 0x0001554c ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00015550 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x00015554 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1554c] = 3

EsoDoom.AotBlocks[0x15550] = function(S)
        -- 0x00015550 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x00015554 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15550] = 2

EsoDoom.AotBlocks[0x15558] = function(S)
        -- 0x00015558 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x0001555c LUI
        S.R12 = 0x484000
        -- 0x00015560 ADDI
        S.R12 = BitAnd((S.R12 + (820)), 0xFFFFFFFF)
        -- 0x00015564 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00015568 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0001556c SW
        S.mem[(S.R3 + (-968))] = S.R13
        -- 0x00015570 ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00015574 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00015578 SW
        S.mem[(S.R3 + (-980))] = S.R0
        -- 0x0001557c BEQ
        if S.R13 == S.R0 then S.pc = 0x15644 else S.pc = 0x15580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15558] = 10

EsoDoom.AotBlocks[0x15580] = function(S)
        -- 0x00015580 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00015584 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00015588 ADDI
        S.R11 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0001558c LUI
        S.R13 = 0x485000
        -- 0x00015590 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015594 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00015598 LUI
        S.R11 = 0x488000
        -- 0x0001559c ADDI
        S.R17 = BitAnd((S.R11 + (-1456)), 0xFFFFFFFF)
        -- 0x000155a0 LW
        S.R29 = S.mem[(S.R3 + (-992))] or 0
        -- 0x000155a4 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x000155a8 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000155ac LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x000155b0 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000155b4 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000155b8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000155bc ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000155c0 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x000155c4 BEQ
        if S.R29 == S.R0 then S.pc = 0x15540 else S.pc = 0x155c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15580] = 18

EsoDoom.AotBlocks[0x155c8] = function(S)
        -- 0x000155c8 LW
        S.R11 = S.mem[(S.R3 + (-968))] or 0
        -- 0x000155cc SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000155d0 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000155d4 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x000155d8 JAL
        S.pc = 0x15510
        return
end
EsoDoom.AotBlockInsnCounts[0x155c8] = 5

EsoDoom.AotBlocks[0x155dc] = function(S)
        -- 0x000155dc LUI
        S.R15 = 0x484000
        -- 0x000155e0 LW
        S.R15 = S.mem[(S.R15 + (824))] or 0
        -- 0x000155e4 ADDI
        S.R14 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000155e8 LUI
        S.R13 = 0x485000
        -- 0x000155ec MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000155f0 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x000155f4 LUI
        S.R14 = 0x488000
        -- 0x000155f8 ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x000155fc ADDI
        S.R29 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00015600 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00015604 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015608 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001560c SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015610 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00015614 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015618 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001561c SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015620 SW
        S.mem[(S.R3 + (-988))] = S.R0
        -- 0x00015624 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015628 SW
        S.mem[(S.R3 + (-1764))] = S.R29
        -- 0x0001562c SW
        S.mem[(S.R3 + (-968))] = S.R0
        -- 0x00015630 SW
        S.mem[(S.R3 + (-980))] = S.R0
        -- 0x00015634 SW
        S.mem[(S.R3 + (-952))] = S.R11
        -- 0x00015638 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x0001563c SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x00015640 JAL
        S.pc = 0x15450
        return
end
EsoDoom.AotBlockInsnCounts[0x155dc] = 26

EsoDoom.AotBlocks[0x15644] = function(S)
        -- 0x00015644 SW
        S.mem[(S.R3 + (-968))] = S.R0
        -- 0x00015648 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001564c JAL
        S.pc = 0x15580
        return
end
EsoDoom.AotBlockInsnCounts[0x15644] = 3

EsoDoom.AotBlocks[0x15650] = function(S)
        -- 0x00015650 ADDI
        S.R28 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015654 MUL
        do local a = S.R12; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R28 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015658 LUI
        S.R13 = 0x485000
        -- 0x0001565c ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00015660 SW
        S.mem[(S.R3 + (-988))] = S.R29
        -- 0x00015664 ADD
        S.R28 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00015668 LW
        S.R15 = S.mem[(S.R28 + (44))] or 0
        -- 0x0001566c SLLI
        S.R11 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00015670 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00015674 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00015678 ADD
        S.R15 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x0001567c SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015680 BNE
        if S.R11 ~= S.R0 then S.pc = 0x15510 else S.pc = 0x15684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15650] = 13

EsoDoom.AotBlocks[0x15684] = function(S)
        -- 0x00015684 LW
        S.R11 = S.mem[(S.R28 + (40))] or 0
        -- 0x00015688 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0001568c SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00015690 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015694 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00015698 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x0001569c JAL
        S.pc = 0x15510
        return
end
EsoDoom.AotBlockInsnCounts[0x15684] = 7

EsoDoom.AotBlocks[0x15698] = function(S)
        -- 0x00015698 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x0001569c JAL
        S.pc = 0x15510
        return
end
EsoDoom.AotBlockInsnCounts[0x15698] = 2

EsoDoom.AotBlocks[0x156a0] = function(S)
        -- 0x000156a0 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x000156a4 LUI
        S.R15 = 0x484000
        -- 0x000156a8 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x000156ac SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000156b0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000156b4 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x000156b8 ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000156bc LUI
        S.R15 = 0x485000
        -- 0x000156c0 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000156c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x000156c8 LUI
        S.R13 = 0x488000
        -- 0x000156cc ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x000156d0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000156d4 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000156d8 SLLI
        S.R15 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x000156dc SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000156e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000156e4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000156e8 JAL
        S.pc = 0x15534
        return
end
EsoDoom.AotBlockInsnCounts[0x156a0] = 19

EsoDoom.AotBlocks[0x156ec] = function(S)
        -- 0x000156ec BNE
        if S.R30 ~= S.R29 then S.pc = 0x15708 else S.pc = 0x156f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x156ec] = 1

EsoDoom.AotBlocks[0x156f0] = function(S)
        -- 0x000156f0 LW
        S.R11 = S.mem[(S.R28 + (44))] or 0
        -- 0x000156f4 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000156f8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000156fc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015700 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00015704 JAL
        S.pc = 0x15698
        return
end
EsoDoom.AotBlockInsnCounts[0x156f0] = 6

EsoDoom.AotBlocks[0x15708] = function(S)
        -- 0x00015708 ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0001570c JAL
        S.pc = 0x15698
        return
end
EsoDoom.AotBlockInsnCounts[0x15708] = 2

EsoDoom.AotBlocks[0x15710] = function(S)
        -- 0x00015710 LW
        S.R12 = S.mem[(S.R3 + (-992))] or 0
        -- 0x00015714 BEQ
        if S.R12 == S.R0 then S.pc = 0x15540 else S.pc = 0x15718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15710] = 2

EsoDoom.AotBlocks[0x15718] = function(S)
        -- 0x00015718 LW
        S.R11 = S.mem[(S.R3 + (-968))] or 0
        -- 0x0001571c LUI
        S.R12 = 0x484000
        -- 0x00015720 ADDI
        S.R12 = BitAnd((S.R12 + (820)), 0xFFFFFFFF)
        -- 0x00015724 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00015728 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0001572c ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00015730 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00015734 BNE
        if S.R13 ~= S.R11 then S.pc = 0x15764 else S.pc = 0x15738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15718] = 8

EsoDoom.AotBlocks[0x15738] = function(S)
        -- 0x00015738 ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0001573c MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015740 LUI
        S.R15 = 0x485000
        -- 0x00015744 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x00015748 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001574c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015750 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015754 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00015758 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001575c ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00015760 JAL
        S.pc = 0x15534
        return
end
EsoDoom.AotBlockInsnCounts[0x15738] = 11

EsoDoom.AotBlocks[0x15764] = function(S)
        -- 0x00015764 LUI
        S.R13 = 0x485000
        -- 0x00015768 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x0001576c JAL
        S.pc = 0x15510
        return
end
EsoDoom.AotBlockInsnCounts[0x15764] = 3

EsoDoom.AotBlocks[0x15770] = function(S)
        -- 0x00015770 LW
        S.R10 = S.mem[(S.R3 + (-964))] or 0
        -- 0x00015774 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00015778 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001577c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00015780 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00015784 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00015788 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001578c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00015790 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00015794 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00015798 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0001579c JAL
        S.R1 = 0x157a0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15770] = 12

EsoDoom.AotBlocks[0x157a0] = function(S)
        -- 0x000157a0 LW
        S.R18 = S.mem[(S.R3 + (752))] or 0
        -- 0x000157a4 LUI
        S.R21 = 0x1000
        -- 0x000157a8 LUI
        S.R20 = 0x3000
        -- 0x000157ac ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000157b0 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x000157b4 ADDI
        S.R21 = BitAnd((S.R21 + (-64)), 0xFFFFFFFF)
        -- 0x000157b8 ADDI
        S.R20 = BitAnd((S.R20 + (512)), 0xFFFFFFFF)
        -- 0x000157bc ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000157c0 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x000157c4 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x000157c8 ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x000157cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000157d0 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000157d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000157d8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000157dc JAL
        S.R1 = 0x157e0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x157a0] = 16

EsoDoom.AotBlocks[0x157c0] = function(S)
        -- 0x000157c0 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x000157c4 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x000157c8 ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x000157cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000157d0 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000157d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000157d8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000157dc JAL
        S.R1 = 0x157e0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x157c0] = 8

EsoDoom.AotBlocks[0x157cc] = function(S)
        -- 0x000157cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000157d0 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000157d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000157d8 ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000157dc JAL
        S.R1 = 0x157e0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x157cc] = 5

EsoDoom.AotBlocks[0x157e0] = function(S)
        -- 0x000157e0 BNE
        if S.R8 ~= S.R18 then S.pc = 0x157cc else S.pc = 0x157e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x157e0] = 1

EsoDoom.AotBlocks[0x157e4] = function(S)
        -- 0x000157e4 ADDI
        S.R19 = BitAnd((S.R19 + (64)), 0xFFFFFFFF)
        -- 0x000157e8 ADDI
        S.R18 = BitAnd((S.R8 + (320)), 0xFFFFFFFF)
        -- 0x000157ec BNE
        if S.R19 ~= S.R20 then S.pc = 0x157c0 else S.pc = 0x157f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x157e4] = 3

EsoDoom.AotBlocks[0x157f0] = function(S)
        -- 0x000157f0 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000157f4 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000157f8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000157fc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015800 JAL
        S.R1 = 0x15804
        S.pc = 0x438b4
        return
end
EsoDoom.AotBlockInsnCounts[0x157f0] = 5

EsoDoom.AotBlocks[0x15804] = function(S)
        -- 0x00015804 LW
        S.R15 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015808 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0001580c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x158f8 else S.pc = 0x15810 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15804] = 3

EsoDoom.AotBlocks[0x15810] = function(S)
        -- 0x00015810 LUI
        S.R14 = 0x55555000
        -- 0x00015814 ADDI
        S.R15 = BitAnd((S.R15 + (-10)), 0xFFFFFFFF)
        -- 0x00015818 ADDI
        S.R14 = BitAnd((S.R14 + (1366)), 0xFFFFFFFF)
        -- 0x0001581c MULH
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00015820 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00015824 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00015828 SUB
        S.R25 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0001582c BEQ
        if S.R14 == S.R15 then S.pc = 0x158f4 else S.pc = 0x15830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15810] = 8

EsoDoom.AotBlocks[0x15830] = function(S)
        -- 0x00015830 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00015834 LW
        S.R24 = S.mem[(S.R3 + (-960))] or 0
        -- 0x00015838 ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0001583c LUI
        S.R22 = 0x47c000
        -- 0x00015840 LUI
        S.R18 = 0x499000
        -- 0x00015844 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00015848 ADDI
        S.R9 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0001584c ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00015850 ADDI
        S.R23 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00015854 ADDI
        S.R22 = BitAnd((S.R22 + (1409)), 0xFFFFFFFF)
        -- 0x00015858 ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001585c ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015860 ADDI
        S.R19 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00015864 JAL
        S.pc = 0x158a0
        return
end
EsoDoom.AotBlockInsnCounts[0x15830] = 14

EsoDoom.AotBlocks[0x15858] = function(S)
        -- 0x00015858 ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x0001585c ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015860 ADDI
        S.R19 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00015864 JAL
        S.pc = 0x158a0
        return
end
EsoDoom.AotBlockInsnCounts[0x15858] = 4

EsoDoom.AotBlocks[0x15868] = function(S)
        -- 0x00015868 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001586c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015870 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015874 SLLI
        S.R8 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00015878 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x0001587c SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00015880 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00015884 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x00015888 BLT
        do local a = S.R16; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x158ec else S.pc = 0x1588c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15868] = 9

EsoDoom.AotBlocks[0x1588c] = function(S)
        -- 0x0001588c JAL
        S.R1 = 0x15890
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x1588c] = 1

EsoDoom.AotBlocks[0x15890] = function(S)
        -- 0x00015890 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00015894 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00015898 ADD
        S.R15 = BitAnd((S.R24 + S.R25), 0xFFFFFFFF)
        -- 0x0001589c BEQ
        if S.R9 == S.R15 then S.pc = 0x158ec else S.pc = 0x158a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15890] = 4

EsoDoom.AotBlocks[0x15894] = function(S)
        -- 0x00015894 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00015898 ADD
        S.R15 = BitAnd((S.R24 + S.R25), 0xFFFFFFFF)
        -- 0x0001589c BEQ
        if S.R9 == S.R15 then S.pc = 0x158ec else S.pc = 0x158a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15894] = 3

EsoDoom.AotBlocks[0x158a0] = function(S)
        -- 0x000158a0 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000158a4 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000158a8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000158ac ADD
        S.R14 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000158b0 ADDI
        S.R16 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000158b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x158ec else S.pc = 0x158b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158a0] = 6

EsoDoom.AotBlocks[0x158b8] = function(S)
        -- 0x000158b8 BEQ
        if S.R15 == S.R23 then S.pc = 0x15920 else S.pc = 0x158bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x158b8] = 1

EsoDoom.AotBlocks[0x158bc] = function(S)
        -- 0x000158bc LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000158c0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000158c4 BNE
        if S.R14 ~= S.R20 then S.pc = 0x158cc else S.pc = 0x158c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158bc] = 3

EsoDoom.AotBlocks[0x158c8] = function(S)
        -- 0x000158c8 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x000158cc ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x000158d0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000158d4 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000158d8 BGEU
        if S.R19 >= S.R15 then S.pc = 0x15868 else S.pc = 0x158dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x158c8] = 5

EsoDoom.AotBlocks[0x158cc] = function(S)
        -- 0x000158cc ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x000158d0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000158d4 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000158d8 BGEU
        if S.R19 >= S.R15 then S.pc = 0x15868 else S.pc = 0x158dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x158cc] = 4

EsoDoom.AotBlocks[0x158dc] = function(S)
        -- 0x000158dc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000158e0 ADD
        S.R15 = BitAnd((S.R24 + S.R25), 0xFFFFFFFF)
        -- 0x000158e4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000158e8 BNE
        if S.R9 ~= S.R15 then S.pc = 0x158a0 else S.pc = 0x158ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x158dc] = 4

EsoDoom.AotBlocks[0x158ec] = function(S)
        -- 0x000158ec LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000158f0 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000158f4 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x000158f8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000158fc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00015900 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00015904 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00015908 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001590c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015910 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015914 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015918 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001591c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158ec] = 13

EsoDoom.AotBlocks[0x158f4] = function(S)
        -- 0x000158f4 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x000158f8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000158fc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00015900 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00015904 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00015908 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001590c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015910 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015914 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015918 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001591c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158f4] = 11

EsoDoom.AotBlocks[0x158f8] = function(S)
        -- 0x000158f8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000158fc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00015900 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00015904 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00015908 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001590c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015910 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015914 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015918 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0001591c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158f8] = 10

EsoDoom.AotBlocks[0x15920] = function(S)
        -- 0x00015920 ADDI
        S.R21 = BitAnd((S.R21 + (11)), 0xFFFFFFFF)
        -- 0x00015924 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00015928 JAL
        S.pc = 0x15894
        return
end
EsoDoom.AotBlockInsnCounts[0x15920] = 3

EsoDoom.AotBlocks[0x1592c] = function(S)
        -- 0x0001592c BEQ
        if S.R10 == S.R0 then S.pc = 0x15acc else S.pc = 0x15930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1592c] = 1

EsoDoom.AotBlocks[0x15930] = function(S)
        -- 0x00015930 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00015934 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00015938 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001593c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015940 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015944 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00015948 BEQ
        if S.R12 == S.R0 then S.pc = 0x15a70 else S.pc = 0x1594c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15930] = 7

EsoDoom.AotBlocks[0x1594c] = function(S)
        -- 0x0001594c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00015950 LUI
        S.R16 = 0x499000
        -- 0x00015954 LUI
        S.R19 = 0x47c000
        -- 0x00015958 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001595c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00015960 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00015964 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00015968 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0001596c SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00015970 ADDI
        S.R19 = BitAnd((S.R19 + (1409)), 0xFFFFFFFF)
        -- 0x00015974 ADDI
        S.R16 = BitAnd((S.R16 + (-1732)), 0xFFFFFFFF)
        -- 0x00015978 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0001597c ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00015980 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015984 ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015988 ADDI
        S.R17 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0001598c JAL
        S.pc = 0x159bc
        return
end
EsoDoom.AotBlockInsnCounts[0x1594c] = 17

EsoDoom.AotBlocks[0x15990] = function(S)
        -- 0x00015990 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00015994 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015998 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001599c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000159a0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000159a4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000159a8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000159ac ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000159b0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000159b4 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000159b8 BEQ
        if S.R14 == S.R0 then S.pc = 0x159f4 else S.pc = 0x159bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x15990] = 11

EsoDoom.AotBlocks[0x159bc] = function(S)
        -- 0x000159bc ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x000159c0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000159c4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000159c8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000159cc BNE
        if S.R14 ~= S.R6 then S.pc = 0x159d4 else S.pc = 0x159d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159bc] = 5

EsoDoom.AotBlocks[0x159d0] = function(S)
        -- 0x000159d0 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x000159d4 ADDI
        S.R14 = BitAnd((S.R13 + (-33)), 0xFFFFFFFF)
        -- 0x000159d8 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000159dc ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000159e0 BGEU
        if S.R17 >= S.R14 then S.pc = 0x15990 else S.pc = 0x159e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159d0] = 5

EsoDoom.AotBlocks[0x159d4] = function(S)
        -- 0x000159d4 ADDI
        S.R14 = BitAnd((S.R13 + (-33)), 0xFFFFFFFF)
        -- 0x000159d8 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000159dc ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x000159e0 BGEU
        if S.R17 >= S.R14 then S.pc = 0x15990 else S.pc = 0x159e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159d4] = 4

EsoDoom.AotBlocks[0x159e4] = function(S)
        -- 0x000159e4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000159e8 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000159ec ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000159f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x159bc else S.pc = 0x159f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159e4] = 4

EsoDoom.AotBlocks[0x159f4] = function(S)
        -- 0x000159f4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000159f8 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000159fc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 1), 0xFFFFFFFF)
        -- 0x00015a00 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00015a04 LUI
        S.R20 = 0x499000
        -- 0x00015a08 ADDI
        S.R9 = BitAnd((S.R9 + (160)), 0xFFFFFFFF)
        -- 0x00015a0c ADDI
        S.R20 = BitAnd((S.R20 + (-1732)), 0xFFFFFFFF)
        -- 0x00015a10 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015a14 ADDI
        S.R21 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00015a18 ADD
        S.R12 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x00015a1c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a20 ADDI
        S.R11 = BitAnd((S.R0 + (180)), 0xFFFFFFFF)
        -- 0x00015a24 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00015a28 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00015a2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00015a30 BNE
        if S.R14 ~= S.R22 then S.pc = 0x15a38 else S.pc = 0x15a34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159f4] = 16

EsoDoom.AotBlocks[0x15a18] = function(S)
        -- 0x00015a18 ADD
        S.R12 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x00015a1c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a20 ADDI
        S.R11 = BitAnd((S.R0 + (180)), 0xFFFFFFFF)
        -- 0x00015a24 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00015a28 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00015a2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00015a30 BNE
        if S.R14 ~= S.R22 then S.pc = 0x15a38 else S.pc = 0x15a34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a18] = 7

EsoDoom.AotBlocks[0x15a34] = function(S)
        -- 0x00015a34 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x00015a38 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x00015a3c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015a40 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00015a44 BGEU
        if S.R21 >= S.R15 then S.pc = 0x15a80 else S.pc = 0x15a48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a34] = 5

EsoDoom.AotBlocks[0x15a38] = function(S)
        -- 0x00015a38 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x00015a3c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015a40 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00015a44 BGEU
        if S.R21 >= S.R15 then S.pc = 0x15a80 else S.pc = 0x15a48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a38] = 4

EsoDoom.AotBlocks[0x15a48] = function(S)
        -- 0x00015a48 LBU
        do local a = S.R18 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a4c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00015a50 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015a54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15a18 else S.pc = 0x15a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a48] = 4

EsoDoom.AotBlocks[0x15a58] = function(S)
        -- 0x00015a58 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015a5c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015a60 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015a64 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015a68 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00015a6c LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00015a70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015a74 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a58] = 10

EsoDoom.AotBlocks[0x15a70] = function(S)
        -- 0x00015a70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015a74 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015a78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015a7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a70] = 4

EsoDoom.AotBlocks[0x15a80] = function(S)
        -- 0x00015a80 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00015a84 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a88 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a8c SLLI
        S.R8 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00015a90 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x00015a94 JAL
        S.R1 = 0x15a98
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15a80] = 6

EsoDoom.AotBlocks[0x15a90] = function(S)
        -- 0x00015a90 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x00015a94 JAL
        S.R1 = 0x15a98
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15a90] = 2

EsoDoom.AotBlocks[0x15a98] = function(S)
        -- 0x00015a98 LBU
        do local a = S.R18 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a9c SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00015aa0 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00015aa4 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00015aa8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015aac BNE
        if S.R15 ~= S.R0 then S.pc = 0x15a18 else S.pc = 0x15ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a98] = 6

EsoDoom.AotBlocks[0x15ab0] = function(S)
        -- 0x00015ab0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015ab4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015ab8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015abc LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015ac0 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00015ac4 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00015ac8 JAL
        S.pc = 0x15a70
        return
end
EsoDoom.AotBlockInsnCounts[0x15ab0] = 7

EsoDoom.AotBlocks[0x15acc] = function(S)
        -- 0x00015acc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15acc] = 1

EsoDoom.AotBlocks[0x15ad0] = function(S)
        -- 0x00015ad0 LUI
        S.R10 = 0x65000
        -- 0x00015ad4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00015ad8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015adc ADDI
        S.R10 = BitAnd((S.R10 + (-1740)), 0xFFFFFFFF)
        -- 0x00015ae0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015ae4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00015ae8 JAL
        S.R1 = 0x15aec
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15ad0] = 7

EsoDoom.AotBlocks[0x15aec] = function(S)
        -- 0x00015aec ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015af0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015af4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015af8 JAL
        S.R1 = 0x15afc
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15aec] = 4

EsoDoom.AotBlocks[0x15afc] = function(S)
        -- 0x00015afc LW
        S.R14 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015b00 LUI
        S.R15 = 0x484000
        -- 0x00015b04 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x00015b08 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00015b0c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00015b10 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015b14 JAL
        S.R1 = 0x15b18
        S.pc = 0x1592c
        return
end
EsoDoom.AotBlockInsnCounts[0x15afc] = 7

EsoDoom.AotBlocks[0x15b18] = function(S)
        -- 0x00015b18 LW
        S.R15 = S.mem[(S.R3 + (-976))] or 0
        -- 0x00015b1c LW
        S.R14 = S.mem[(S.R3 + (436))] or 0
        -- 0x00015b20 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015b24 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00015b28 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015b2c SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00015b30 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00015b34 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00015b38 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00015b3c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x00015b40 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00015b44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015b48 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00015b4c LH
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
        -- 0x00015b50 LW
        S.R14 = S.mem[(S.R3 + (4))] or 0
        -- 0x00015b54 LBU
        do local a = S.R15 + (20); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b58 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015b5c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015b60 JAL
        S.R1 = 0x15b64
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x15b18] = 19

EsoDoom.AotBlocks[0x15b64] = function(S)
        -- 0x00015b64 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015b68 ADDI
        S.R11 = BitAnd((S.R0 + (170)), 0xFFFFFFFF)
        -- 0x00015b6c ADDI
        S.R10 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x00015b70 BEQ
        if S.R8 == S.R0 then S.pc = 0x15b84 else S.pc = 0x15b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b64] = 4

EsoDoom.AotBlocks[0x15b74] = function(S)
        -- 0x00015b74 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015b78 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015b7c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00015b80 JAL
        S.pc = 0x43ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x15b74] = 4

EsoDoom.AotBlocks[0x15b84] = function(S)
        -- 0x00015b84 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015b88 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015b8c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00015b90 JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15b84] = 4

EsoDoom.AotBlocks[0x15b94] = function(S)
        -- 0x00015b94 LUI
        S.R10 = 0x65000
        -- 0x00015b98 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00015b9c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015ba0 ADDI
        S.R10 = BitAnd((S.R10 + (-1728)), 0xFFFFFFFF)
        -- 0x00015ba4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00015ba8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00015bac SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00015bb0 JAL
        S.R1 = 0x15bb4
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15b94] = 8

EsoDoom.AotBlocks[0x15bb4] = function(S)
        -- 0x00015bb4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015bb8 LUI
        S.R10 = 0x65000
        -- 0x00015bbc ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015bc0 ADDI
        S.R10 = BitAnd((S.R10 + (-1720)), 0xFFFFFFFF)
        -- 0x00015bc4 JAL
        S.R1 = 0x15bc8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15bb4] = 5

EsoDoom.AotBlocks[0x15bc8] = function(S)
        -- 0x00015bc8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015bcc ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00015bd0 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015bd4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015bd8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015bdc JAL
        S.R1 = 0x15be0
        S.pc = 0x438b4
        return
end
EsoDoom.AotBlockInsnCounts[0x15bc8] = 6

EsoDoom.AotBlocks[0x15be0] = function(S)
        -- 0x00015be0 LW
        S.R15 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015be4 ADDI
        S.R15 = BitAnd((S.R15 + (-230)), 0xFFFFFFFF)
        -- 0x00015be8 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00015bec ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00015bf0 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00015bf4 SUB
        S.R16 = BitAnd((S.R0 - S.R16), 0xFFFFFFFF)
        -- 0x00015bf8 ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x00015bfc BGE
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15c04 else S.pc = 0x15c00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15be0] = 8

EsoDoom.AotBlocks[0x15c00] = function(S)
        -- 0x00015c00 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015c04 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015c08 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15c10 else S.pc = 0x15c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c00] = 3

EsoDoom.AotBlocks[0x15c04] = function(S)
        -- 0x00015c04 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015c08 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15c10 else S.pc = 0x15c0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c04] = 2

EsoDoom.AotBlocks[0x15c0c] = function(S)
        -- 0x00015c0c ADDI
        S.R16 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015c10 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015c14 ADDI
        S.R6 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00015c18 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00015c1c ADDI
        S.R17 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015c20 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015c24 BLT
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15d3c else S.pc = 0x15c28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c0c] = 7

EsoDoom.AotBlocks[0x15c10] = function(S)
        -- 0x00015c10 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015c14 ADDI
        S.R6 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00015c18 ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00015c1c ADDI
        S.R17 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015c20 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015c24 BLT
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15d3c else S.pc = 0x15c28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c10] = 6

EsoDoom.AotBlocks[0x15c20] = function(S)
        -- 0x00015c20 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015c24 BLT
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15d3c else S.pc = 0x15c28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c20] = 2

EsoDoom.AotBlocks[0x15c28] = function(S)
        -- 0x00015c28 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00015c2c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00015c30 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c34 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c38 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c3c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c40 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00015c44 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R30), 0xFFFFFFFF)
        -- 0x00015c48 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00015c4c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00015c50 SLLI
        S.R31 = BitAnd((S.R31 * 16777216), 0xFFFFFFFF)
        -- 0x00015c54 OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00015c58 ADD
        S.R31 = BitAnd((S.R8 + S.R31), 0xFFFFFFFF)
        -- 0x00015c5c LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c60 BEQ
        if S.R15 == S.R11 then S.pc = 0x15cb4 else S.pc = 0x15c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c28] = 15

EsoDoom.AotBlocks[0x15c3c] = function(S)
        -- 0x00015c3c LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c40 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00015c44 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R30), 0xFFFFFFFF)
        -- 0x00015c48 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00015c4c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00015c50 SLLI
        S.R31 = BitAnd((S.R31 * 16777216), 0xFFFFFFFF)
        -- 0x00015c54 OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00015c58 ADD
        S.R31 = BitAnd((S.R8 + S.R31), 0xFFFFFFFF)
        -- 0x00015c5c LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c60 BEQ
        if S.R15 == S.R11 then S.pc = 0x15cb4 else S.pc = 0x15c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c3c] = 10

EsoDoom.AotBlocks[0x15c64] = function(S)
        -- 0x00015c64 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c68 BEQ
        if S.R13 == S.R0 then S.pc = 0x15ca4 else S.pc = 0x15c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c64] = 2

EsoDoom.AotBlocks[0x15c6c] = function(S)
        -- 0x00015c6c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015c70 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00015c74 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00015c78 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00015c7c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00015c80 ADD
        S.R13 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015c84 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015c88 ADDI
        S.R15 = BitAnd((S.R31 + (3)), 0xFFFFFFFF)
        -- 0x00015c8c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c90 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015c94 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015c98 SB
        do local a = S.R14 + (-320)
          local v = S.R30; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00015c9c BNE
        if S.R15 ~= S.R13 then S.pc = 0x15c8c else S.pc = 0x15ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c6c] = 13

EsoDoom.AotBlocks[0x15c8c] = function(S)
        -- 0x00015c8c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c90 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015c94 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015c98 SB
        do local a = S.R14 + (-320)
          local v = S.R30; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00015c9c BNE
        if S.R15 ~= S.R13 then S.pc = 0x15c8c else S.pc = 0x15ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c8c] = 5

EsoDoom.AotBlocks[0x15ca0] = function(S)
        -- 0x00015ca0 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015ca4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015ca8 ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015cac LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015cb0 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15c64 else S.pc = 0x15cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ca0] = 5

EsoDoom.AotBlocks[0x15ca4] = function(S)
        -- 0x00015ca4 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015ca8 ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015cac LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015cb0 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15c64 else S.pc = 0x15cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ca4] = 4

EsoDoom.AotBlocks[0x15cb4] = function(S)
        -- 0x00015cb4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00015cb8 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015cbc BNE
        if S.R12 ~= S.R17 then S.pc = 0x15c20 else S.pc = 0x15cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cb4] = 3

EsoDoom.AotBlocks[0x15cc0] = function(S)
        -- 0x00015cc0 LW
        S.R15 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015cc4 ADDI
        S.R14 = BitAnd((S.R0 + (1129)), 0xFFFFFFFF)
        -- 0x00015cc8 BGEU
        if S.R14 >= S.R15 then S.pc = 0x15d28 else S.pc = 0x15ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cc0] = 3

EsoDoom.AotBlocks[0x15ccc] = function(S)
        -- 0x00015ccc ADDI
        S.R14 = BitAnd((S.R0 + (1179)), 0xFFFFFFFF)
        -- 0x00015cd0 BGEU
        if S.R14 >= S.R15 then S.pc = 0x15df0 else S.pc = 0x15cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ccc] = 2

EsoDoom.AotBlocks[0x15cd4] = function(S)
        -- 0x00015cd4 LUI
        S.R14 = 0xccccd000
        -- 0x00015cd8 ADDI
        S.R14 = BitAnd((S.R14 + (-819)), 0xFFFFFFFF)
        -- 0x00015cdc MULHU
        S.R13 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x00015ce0 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00015ce4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00015ce8 ADDI
        S.R13 = BitAnd((S.R13 + (-236)), 0xFFFFFFFF)
        -- 0x00015cec BLTU
        if S.R15 < S.R13 then S.pc = 0x15de0 else S.pc = 0x15cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cd4] = 7

EsoDoom.AotBlocks[0x15cf0] = function(S)
        -- 0x00015cf0 LW
        S.R14 = S.mem[(S.R3 + (-996))] or 0
        -- 0x00015cf4 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15dd8 else S.pc = 0x15cf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cf0] = 2

EsoDoom.AotBlocks[0x15cf8] = function(S)
        -- 0x00015cf8 LUI
        S.R12 = 0x65000
        -- 0x00015cfc ADDI
        S.R12 = BitAnd((S.R12 + (-1704)), 0xFFFFFFFF)
        -- 0x00015d00 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00015d04 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00015d08 JAL
        S.R1 = 0x15d0c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x15cf8] = 5

EsoDoom.AotBlocks[0x15d0c] = function(S)
        -- 0x00015d0c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015d10 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00015d14 JAL
        S.R1 = 0x15d18
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15d0c] = 3

EsoDoom.AotBlocks[0x15d18] = function(S)
        -- 0x00015d18 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015d1c ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x00015d20 ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00015d24 JAL
        S.R1 = 0x15d28
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15d18] = 4

EsoDoom.AotBlocks[0x15d28] = function(S)
        -- 0x00015d28 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015d2c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015d30 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015d34 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015d38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d28] = 5

EsoDoom.AotBlocks[0x15d3c] = function(S)
        -- 0x00015d3c SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00015d40 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00015d44 LBU
        do local a = S.R15 + (-1271); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d48 LBU
        do local a = S.R15 + (-1272); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d4c LBU
        do local a = S.R15 + (-1270); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d50 LBU
        do local a = S.R15 + (-1269); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d54 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00015d58 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R30), 0xFFFFFFFF)
        -- 0x00015d5c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00015d60 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00015d64 SLLI
        S.R31 = BitAnd((S.R31 * 16777216), 0xFFFFFFFF)
        -- 0x00015d68 OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00015d6c ADD
        S.R31 = BitAnd((S.R9 + S.R31), 0xFFFFFFFF)
        -- 0x00015d70 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d74 BEQ
        if S.R15 == S.R11 then S.pc = 0x15cb4 else S.pc = 0x15d78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d3c] = 15

EsoDoom.AotBlocks[0x15d78] = function(S)
        -- 0x00015d78 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d7c BEQ
        if S.R13 == S.R0 then S.pc = 0x15db8 else S.pc = 0x15d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d78] = 2

EsoDoom.AotBlocks[0x15d80] = function(S)
        -- 0x00015d80 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015d84 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00015d88 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00015d8c ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00015d90 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00015d94 ADD
        S.R13 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015d98 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015d9c ADDI
        S.R15 = BitAnd((S.R31 + (3)), 0xFFFFFFFF)
        -- 0x00015da0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015da4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015da8 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015dac SB
        do local a = S.R14 + (-320)
          local v = S.R30; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00015db0 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15da0 else S.pc = 0x15db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d80] = 13

EsoDoom.AotBlocks[0x15da0] = function(S)
        -- 0x00015da0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015da4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015da8 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015dac SB
        do local a = S.R14 + (-320)
          local v = S.R30; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00015db0 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15da0 else S.pc = 0x15db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15da0] = 5

EsoDoom.AotBlocks[0x15db4] = function(S)
        -- 0x00015db4 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015db8 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015dbc ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015dc0 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015dc4 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15d78 else S.pc = 0x15dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15db4] = 5

EsoDoom.AotBlocks[0x15db8] = function(S)
        -- 0x00015db8 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015dbc ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015dc0 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015dc4 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15d78 else S.pc = 0x15dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15db8] = 4

EsoDoom.AotBlocks[0x15dc8] = function(S)
        -- 0x00015dc8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00015dcc ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015dd0 BNE
        if S.R12 ~= S.R17 then S.pc = 0x15c20 else S.pc = 0x15dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15dc8] = 3

EsoDoom.AotBlocks[0x15dd4] = function(S)
        -- 0x00015dd4 JAL
        S.pc = 0x15cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x15dd4] = 1

EsoDoom.AotBlocks[0x15dd8] = function(S)
        -- 0x00015dd8 SW
        S.mem[(S.R3 + (-996))] = S.R13
        -- 0x00015ddc JAL
        S.pc = 0x15cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x15dd8] = 2

EsoDoom.AotBlocks[0x15de0] = function(S)
        -- 0x00015de0 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015de4 LW
        S.R14 = S.mem[(S.R3 + (-996))] or 0
        -- 0x00015de8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15cf8 else S.pc = 0x15dec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15de0] = 3

EsoDoom.AotBlocks[0x15dec] = function(S)
        -- 0x00015dec JAL
        S.pc = 0x15dd8
        return
end
EsoDoom.AotBlockInsnCounts[0x15dec] = 1

EsoDoom.AotBlocks[0x15df0] = function(S)
        -- 0x00015df0 LUI
        S.R10 = 0x65000
        -- 0x00015df4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015df8 ADDI
        S.R10 = BitAnd((S.R10 + (-1712)), 0xFFFFFFFF)
        -- 0x00015dfc JAL
        S.R1 = 0x15e00
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15df0] = 4

EsoDoom.AotBlocks[0x15e00] = function(S)
        -- 0x00015e00 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015e04 ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x00015e08 ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00015e0c JAL
        S.R1 = 0x15e10
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15e00] = 4

EsoDoom.AotBlocks[0x15e10] = function(S)
        -- 0x00015e10 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015e14 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015e18 SW
        S.mem[(S.R3 + (-996))] = S.R0
        -- 0x00015e1c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015e20 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015e24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e10] = 6

EsoDoom.AotBlocks[0x15e28] = function(S)
        -- 0x00015e28 LW
        S.R15 = S.mem[(S.R3 + (-952))] or 0
        -- 0x00015e2c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015e30 BEQ
        if S.R15 == S.R14 then S.pc = 0x15e48 else S.pc = 0x15e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e28] = 3

EsoDoom.AotBlocks[0x15e34] = function(S)
        -- 0x00015e34 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015e38 BEQ
        if S.R15 == S.R14 then S.pc = 0x15e44 else S.pc = 0x15e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e34] = 2

EsoDoom.AotBlocks[0x15e3c] = function(S)
        -- 0x00015e3c BEQ
        if S.R15 == S.R0 then S.pc = 0x15ea0 else S.pc = 0x15e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e3c] = 1

EsoDoom.AotBlocks[0x15e40] = function(S)
        -- 0x00015e40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e40] = 1

EsoDoom.AotBlocks[0x15e44] = function(S)
        -- 0x00015e44 JAL
        S.pc = 0x15ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x15e44] = 1

EsoDoom.AotBlocks[0x15e48] = function(S)
        -- 0x00015e48 LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00015e4c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00015e50 BEQ
        if S.R14 == S.R13 then S.pc = 0x15ea8 else S.pc = 0x15e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e48] = 3

EsoDoom.AotBlocks[0x15e54] = function(S)
        -- 0x00015e54 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015e58 BEQ
        if S.R14 == S.R12 then S.pc = 0x15eb8 else S.pc = 0x15e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e54] = 2

EsoDoom.AotBlocks[0x15e5c] = function(S)
        -- 0x00015e5c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00015e60 BEQ
        if S.R14 == S.R12 then S.pc = 0x15eac else S.pc = 0x15e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e5c] = 2

EsoDoom.AotBlocks[0x15e64] = function(S)
        -- 0x00015e64 BNE
        if S.R14 ~= S.R15 then S.pc = 0x15ea4 else S.pc = 0x15e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e64] = 1

EsoDoom.AotBlocks[0x15e68] = function(S)
        -- 0x00015e68 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00015e6c BEQ
        if S.R15 == S.R13 then S.pc = 0x15ec4 else S.pc = 0x15e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e68] = 2

EsoDoom.AotBlocks[0x15e70] = function(S)
        -- 0x00015e70 LUI
        S.R10 = 0x64000
        -- 0x00015e74 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00015e78 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00015e7c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015e80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015e84 JAL
        S.R1 = 0x15e88
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15e70] = 6

EsoDoom.AotBlocks[0x15e78] = function(S)
        -- 0x00015e78 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00015e7c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015e80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015e84 JAL
        S.R1 = 0x15e88
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15e78] = 4

EsoDoom.AotBlocks[0x15e7c] = function(S)
        -- 0x00015e7c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015e80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015e84 JAL
        S.R1 = 0x15e88
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x15e7c] = 3

EsoDoom.AotBlocks[0x15e88] = function(S)
        -- 0x00015e88 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015e8c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015e90 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015e94 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015e98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00015e9c JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x15e88] = 6

EsoDoom.AotBlocks[0x15ea0] = function(S)
        -- 0x00015ea0 JAL
        S.pc = 0x15770
        return
end
EsoDoom.AotBlockInsnCounts[0x15ea0] = 1

EsoDoom.AotBlocks[0x15ea4] = function(S)
        -- 0x00015ea4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ea4] = 1

EsoDoom.AotBlocks[0x15ea8] = function(S)
        -- 0x00015ea8 JAL
        S.pc = 0x15b94
        return
end
EsoDoom.AotBlockInsnCounts[0x15ea8] = 1

EsoDoom.AotBlocks[0x15eac] = function(S)
        -- 0x00015eac LUI
        S.R10 = 0x65000
        -- 0x00015eb0 ADDI
        S.R10 = BitAnd((S.R10 + (-1684)), 0xFFFFFFFF)
        -- 0x00015eb4 JAL
        S.pc = 0x15e78
        return
end
EsoDoom.AotBlockInsnCounts[0x15eac] = 3

EsoDoom.AotBlocks[0x15eb8] = function(S)
        -- 0x00015eb8 LUI
        S.R10 = 0x65000
        -- 0x00015ebc ADDI
        S.R10 = BitAnd((S.R10 + (-1696)), 0xFFFFFFFF)
        -- 0x00015ec0 JAL
        S.pc = 0x15e78
        return
end
EsoDoom.AotBlockInsnCounts[0x15eb8] = 3

EsoDoom.AotBlocks[0x15ec4] = function(S)
        -- 0x00015ec4 LUI
        S.R10 = 0x64000
        -- 0x00015ec8 ADDI
        S.R10 = BitAnd((S.R10 + (-12)), 0xFFFFFFFF)
        -- 0x00015ecc JAL
        S.pc = 0x15e78
        return
end
EsoDoom.AotBlockInsnCounts[0x15ec4] = 3

EsoDoom.AotBlocks[0x15ed0] = function(S)
        -- 0x00015ed0 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015ed4 BEQ
        if S.R11 == S.R0 then S.pc = 0x15f34 else S.pc = 0x15ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ed0] = 2

EsoDoom.AotBlocks[0x15ed8] = function(S)
        -- 0x00015ed8 LW
        S.R15 = S.mem[(S.R3 + (-944))] or 0
        -- 0x00015edc LW
        S.R16 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00015ee0 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00015ee4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015ee8 JAL
        S.pc = 0x15f08
        return
end
EsoDoom.AotBlockInsnCounts[0x15ed8] = 5

EsoDoom.AotBlocks[0x15eec] = function(S)
        -- 0x00015eec BLT
        do local a = S.R17; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15ef4 else S.pc = 0x15ef0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15eec] = 1

EsoDoom.AotBlocks[0x15ef0] = function(S)
        -- 0x00015ef0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R17, 0xff)
        -- 0x00015ef4 SB
        do local a = S.R15 + (0)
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
        -- 0x00015ef8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015efc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015f00 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015f04 BEQ
        if S.R15 == S.R11 then S.pc = 0x15f2c else S.pc = 0x15f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ef0] = 6

EsoDoom.AotBlocks[0x15ef4] = function(S)
        -- 0x00015ef4 SB
        do local a = S.R15 + (0)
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
        -- 0x00015ef8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015efc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015f00 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015f04 BEQ
        if S.R15 == S.R11 then S.pc = 0x15f2c else S.pc = 0x15f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ef4] = 5

EsoDoom.AotBlocks[0x15efc] = function(S)
        -- 0x00015efc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015f00 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015f04 BEQ
        if S.R15 == S.R11 then S.pc = 0x15f2c else S.pc = 0x15f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15efc] = 3

EsoDoom.AotBlocks[0x15f08] = function(S)
        -- 0x00015f08 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015f0c LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015f10 BEQ
        if S.R13 == S.R14 then S.pc = 0x15efc else S.pc = 0x15f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f08] = 3

EsoDoom.AotBlocks[0x15f0c] = function(S)
        -- 0x00015f0c LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015f10 BEQ
        if S.R13 == S.R14 then S.pc = 0x15efc else S.pc = 0x15f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f0c] = 2

EsoDoom.AotBlocks[0x15f14] = function(S)
        -- 0x00015f14 SUB
        S.R17 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00015f18 ADD
        S.R10 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00015f1c BLTU
        if S.R14 < S.R13 then S.pc = 0x15eec else S.pc = 0x15f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f14] = 3

EsoDoom.AotBlocks[0x15f20] = function(S)
        -- 0x00015f20 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15ef4 else S.pc = 0x15f24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f20] = 1

EsoDoom.AotBlocks[0x15f24] = function(S)
        -- 0x00015f24 ANDI
        S.R14 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x00015f28 JAL
        S.pc = 0x15ef4
        return
end
EsoDoom.AotBlockInsnCounts[0x15f24] = 2

EsoDoom.AotBlocks[0x15f2c] = function(S)
        -- 0x00015f2c XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x00015f30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f2c] = 2

EsoDoom.AotBlocks[0x15f34] = function(S)
        -- 0x00015f34 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015f38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f34] = 2

EsoDoom.AotBlocks[0x15f3c] = function(S)
        -- 0x00015f3c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015f40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f3c] = 2

EsoDoom.AotBlocks[0x15f44] = function(S)
        -- 0x00015f44 BEQ
        if S.R12 == S.R0 then S.pc = 0x160c0 else S.pc = 0x15f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f44] = 1

EsoDoom.AotBlocks[0x15f48] = function(S)
        -- 0x00015f48 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015f4c ADDI
        S.R31 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00015f50 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x160c8 else S.pc = 0x15f54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f48] = 3

EsoDoom.AotBlocks[0x15f54] = function(S)
        -- 0x00015f54 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00015f58 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00015f5c ADD
        S.R17 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x00015f60 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00015f64 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x00015f68 LW
        S.R10 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00015f6c LW
        S.R18 = S.mem[(S.R3 + (-948))] or 0
        -- 0x00015f70 LW
        S.R5 = S.mem[(S.R3 + (-944))] or 0
        -- 0x00015f74 LW
        S.R9 = S.mem[(S.R3 + (-936))] or 0
        -- 0x00015f78 SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00015f7c SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x00015f80 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x00015f84 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x00015f88 SW
        S.mem[(S.R2 + (8))] = S.R21
        -- 0x00015f8c ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0xfffffffe)
        -- 0x00015f90 SLLI
        S.R30 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00015f94 ADDI
        S.R7 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00015f98 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00015f9c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00015fa0 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00015fa4 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fa8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fac JAL
        S.pc = 0x15fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x15f54] = 23

EsoDoom.AotBlocks[0x15f9c] = function(S)
        -- 0x00015f9c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00015fa0 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00015fa4 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fa8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fac JAL
        S.pc = 0x15fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x15f9c] = 5

EsoDoom.AotBlocks[0x15fb0] = function(S)
        -- 0x00015fb0 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1601c else S.pc = 0x15fb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fb0] = 1

EsoDoom.AotBlocks[0x15fb4] = function(S)
        -- 0x00015fb4 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fb8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00015fbc ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x00015fc0 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00015fc4 BGE
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15ff0 else S.pc = 0x15fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fb4] = 5

EsoDoom.AotBlocks[0x15fc8] = function(S)
        -- 0x00015fc8 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00015fcc BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15fb0 else S.pc = 0x15fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fc8] = 2

EsoDoom.AotBlocks[0x15fd0] = function(S)
        -- 0x00015fd0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015fd4 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00015fd8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fdc ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fe0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00015fe4 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x00015fe8 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00015fec BLT
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15fc8 else S.pc = 0x15ff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fd0] = 8

EsoDoom.AotBlocks[0x15fd8] = function(S)
        -- 0x00015fd8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fdc ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fe0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00015fe4 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x00015fe8 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00015fec BLT
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15fc8 else S.pc = 0x15ff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fd8] = 6

EsoDoom.AotBlocks[0x15fdc] = function(S)
        -- 0x00015fdc ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fe0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00015fe4 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x00015fe8 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00015fec BLT
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15fc8 else S.pc = 0x15ff0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fdc] = 5

EsoDoom.AotBlocks[0x15ff0] = function(S)
        -- 0x00015ff0 ADDI
        S.R31 = BitAnd((S.R31 + (-1)), 0xFFFFFFFF)
        -- 0x00015ff4 BNE
        if S.R31 ~= S.R8 then S.pc = 0x15f9c else S.pc = 0x15ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ff0] = 2

EsoDoom.AotBlocks[0x15ff8] = function(S)
        -- 0x00015ff8 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015ffc LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00016000 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016004 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016008 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001600c LW
        S.R21 = S.mem[(S.R2 + (8))] or 0
        -- 0x00016010 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00016014 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00016018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ff8] = 9

EsoDoom.AotBlocks[0x1601c] = function(S)
        -- 0x0001601c BLT
        do local a = S.R7; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x160b8 else S.pc = 0x16020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1601c] = 1

EsoDoom.AotBlocks[0x16020] = function(S)
        -- 0x00016020 ADDI
        S.R21 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016024 ADD
        S.R14 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00016028 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x160a8 else S.pc = 0x1602c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16020] = 3

EsoDoom.AotBlocks[0x16024] = function(S)
        -- 0x00016024 ADD
        S.R14 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00016028 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x160a8 else S.pc = 0x1602c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16024] = 2

EsoDoom.AotBlocks[0x1602c] = function(S)
        -- 0x0001602c SUB
        S.R20 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00016030 MUL
        do local a = S.R15; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016034 ADD
        S.R15 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x00016038 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0001603c SLLI
        S.R21 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x00016040 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00016044 ADD
        S.R21 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00016048 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0001604c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00016050 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x00016054 LH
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
          S.R19 = h end
        -- 0x00016058 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0001605c SH
        do local a = S.R13 + (0)
          local v = S.R19; local m = a % 4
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
        -- 0x00016060 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00016064 BNE
        if S.R15 ~= S.R21 then S.pc = 0x16054 else S.pc = 0x16068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1602c] = 15

EsoDoom.AotBlocks[0x16030] = function(S)
        -- 0x00016030 MUL
        do local a = S.R15; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016034 ADD
        S.R15 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x00016038 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0001603c SLLI
        S.R21 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x00016040 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00016044 ADD
        S.R21 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00016048 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0001604c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00016050 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x00016054 LH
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
          S.R19 = h end
        -- 0x00016058 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0001605c SH
        do local a = S.R13 + (0)
          local v = S.R19; local m = a % 4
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
        -- 0x00016060 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00016064 BNE
        if S.R15 ~= S.R21 then S.pc = 0x16054 else S.pc = 0x16068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16030] = 14

EsoDoom.AotBlocks[0x16054] = function(S)
        -- 0x00016054 LH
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
          S.R19 = h end
        -- 0x00016058 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0001605c SH
        do local a = S.R13 + (0)
          local v = S.R19; local m = a % 4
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
        -- 0x00016060 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00016064 BNE
        if S.R15 ~= S.R21 then S.pc = 0x16054 else S.pc = 0x16068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16054] = 5

EsoDoom.AotBlocks[0x16068] = function(S)
        -- 0x00016068 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0001606c BEQ
        if S.R20 == S.R0 then S.pc = 0x15fd8 else S.pc = 0x16070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16068] = 2

EsoDoom.AotBlocks[0x16070] = function(S)
        -- 0x00016070 MUL
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016074 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x00016078 ADD
        S.R20 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x0001607c ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00016080 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00016084 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00016088 ADD
        S.R15 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x0001608c LH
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
        -- 0x00016090 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00016094 SH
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
        -- 0x00016098 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001609c BNE
        if S.R14 ~= S.R20 then S.pc = 0x1608c else S.pc = 0x160a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16070] = 12

EsoDoom.AotBlocks[0x1608c] = function(S)
        -- 0x0001608c LH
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
        -- 0x00016090 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00016094 SH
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
        -- 0x00016098 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0001609c BNE
        if S.R14 ~= S.R20 then S.pc = 0x1608c else S.pc = 0x160a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1608c] = 5

EsoDoom.AotBlocks[0x160a0] = function(S)
        -- 0x000160a0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000160a4 JAL
        S.pc = 0x15fdc
        return
end
EsoDoom.AotBlockInsnCounts[0x160a0] = 2

EsoDoom.AotBlocks[0x160a8] = function(S)
        -- 0x000160a8 SUB
        S.R21 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000160ac ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000160b0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000160b4 JAL
        S.pc = 0x16030
        return
end
EsoDoom.AotBlockInsnCounts[0x160a8] = 4

EsoDoom.AotBlocks[0x160b8] = function(S)
        -- 0x000160b8 ADDI
        S.R21 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000160bc JAL
        S.pc = 0x16024
        return
end
EsoDoom.AotBlockInsnCounts[0x160b8] = 2

EsoDoom.AotBlocks[0x160c0] = function(S)
        -- 0x000160c0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000160c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x160c0] = 2

EsoDoom.AotBlocks[0x160c8] = function(S)
        -- 0x000160c8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000160cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x160c8] = 2

EsoDoom.AotBlocks[0x160d0] = function(S)
        -- 0x000160d0 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000160d4 LW
        S.R11 = S.mem[(S.R3 + (-936))] or 0
        -- 0x000160d8 LW
        S.R10 = S.mem[(S.R3 + (-944))] or 0
        -- 0x000160dc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000160e0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000160e4 JAL
        S.R1 = 0x160e8
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x160d0] = 6

EsoDoom.AotBlocks[0x160e8] = function(S)
        -- 0x000160e8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000160ec ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000160f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000160f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x160e8] = 4

EsoDoom.AotBlocks[0x160f8] = function(S)
        -- 0x000160f8 LW
        S.R10 = S.mem[(S.R3 + (-948))] or 0
        -- 0x000160fc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00016100 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00016104 JAL
        S.R1 = 0x16108
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x160f8] = 4

EsoDoom.AotBlocks[0x16108] = function(S)
        -- 0x00016108 LW
        S.R10 = S.mem[(S.R3 + (-936))] or 0
        -- 0x0001610c JAL
        S.R1 = 0x16110
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x16108] = 2

EsoDoom.AotBlocks[0x16110] = function(S)
        -- 0x00016110 LW
        S.R10 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016114 JAL
        S.R1 = 0x16118
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x16110] = 2

EsoDoom.AotBlocks[0x16118] = function(S)
        -- 0x00016118 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001611c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016120 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00016124 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16118] = 4

EsoDoom.AotBlocks[0x16128] = function(S)
        -- 0x00016128 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001612c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00016130 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016134 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00016138 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x0001613c ADD
        S.R8 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00016140 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00016144 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00016148 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001614c MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016150 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00016154 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00016158 LW
        S.R11 = S.mem[(S.R3 + (-936))] or 0
        -- 0x0001615c LW
        S.R10 = S.mem[(S.R3 + (-944))] or 0
        -- 0x00016160 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00016164 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00016168 MUL
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001616c JAL
        S.R1 = 0x16170
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x16128] = 18

EsoDoom.AotBlocks[0x16170] = function(S)
        -- 0x00016170 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016174 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016178 LW
        S.R19 = S.mem[(S.R3 + (-936))] or 0
        -- 0x0001617c SLLI
        S.R18 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x00016180 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016184 JAL
        S.R1 = 0x16188
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x16170] = 6

EsoDoom.AotBlocks[0x16188] = function(S)
        -- 0x00016188 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001618c BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16358 else S.pc = 0x16190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16188] = 2

EsoDoom.AotBlocks[0x16190] = function(S)
        -- 0x00016190 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016194 BGE
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x163ec else S.pc = 0x16198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16190] = 2

EsoDoom.AotBlocks[0x16198] = function(S)
        -- 0x00016198 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001619c SLLI
        S.R21 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000161a0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000161a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000161a8 SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000161ac ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x000161b0 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000161b4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000161b8 LH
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
          S.R12 = h end
        -- 0x000161bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000161c0 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000161c4 SH
        do local a = S.R13 + (0)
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
        -- 0x000161c8 ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x000161cc BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x161b8 else S.pc = 0x161d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16198] = 14

EsoDoom.AotBlocks[0x161a8] = function(S)
        -- 0x000161a8 SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000161ac ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x000161b0 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000161b4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000161b8 LH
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
          S.R12 = h end
        -- 0x000161bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000161c0 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000161c4 SH
        do local a = S.R13 + (0)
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
        -- 0x000161c8 ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x000161cc BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x161b8 else S.pc = 0x161d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x161a8] = 10

EsoDoom.AotBlocks[0x161b8] = function(S)
        -- 0x000161b8 LH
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
          S.R12 = h end
        -- 0x000161bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000161c0 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000161c4 SH
        do local a = S.R13 + (0)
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
        -- 0x000161c8 ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x000161cc BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x161b8 else S.pc = 0x161d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x161b8] = 6

EsoDoom.AotBlocks[0x161d0] = function(S)
        -- 0x000161d0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000161d4 ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x000161d8 ADD
        S.R16 = BitAnd((S.R16 + S.R8), 0xFFFFFFFF)
        -- 0x000161dc BNE
        if S.R20 ~= S.R10 then S.pc = 0x161a8 else S.pc = 0x161e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x161d0] = 4

EsoDoom.AotBlocks[0x161e0] = function(S)
        -- 0x000161e0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000161e4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000161e8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000161ec JAL
        S.R1 = 0x161f0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x161e0] = 4

EsoDoom.AotBlocks[0x161e4] = function(S)
        -- 0x000161e4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000161e8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000161ec JAL
        S.R1 = 0x161f0
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x161e4] = 3

EsoDoom.AotBlocks[0x161f0] = function(S)
        -- 0x000161f0 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000161f4 JAL
        S.R1 = 0x161f8
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x161f0] = 2

EsoDoom.AotBlocks[0x161f8] = function(S)
        -- 0x000161f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000161fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016200 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016204 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016208 JAL
        S.R1 = 0x1620c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x161f8] = 5

EsoDoom.AotBlocks[0x16200] = function(S)
        -- 0x00016200 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016204 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016208 JAL
        S.R1 = 0x1620c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x16200] = 3

EsoDoom.AotBlocks[0x1620c] = function(S)
        -- 0x0001620c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016210 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016214 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016218 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001621c SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00016220 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016224 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00016228 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001622c LH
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
          S.R12 = h end
        -- 0x00016230 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00016234 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00016238 SH
        do local a = S.R13 + (0)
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
        -- 0x0001623c ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x00016240 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1622c else S.pc = 0x16244 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1620c] = 14

EsoDoom.AotBlocks[0x1621c] = function(S)
        -- 0x0001621c SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00016220 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016224 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00016228 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001622c LH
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
          S.R12 = h end
        -- 0x00016230 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00016234 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00016238 SH
        do local a = S.R13 + (0)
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
        -- 0x0001623c ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x00016240 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1622c else S.pc = 0x16244 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1621c] = 10

EsoDoom.AotBlocks[0x1622c] = function(S)
        -- 0x0001622c LH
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
          S.R12 = h end
        -- 0x00016230 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00016234 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00016238 SH
        do local a = S.R13 + (0)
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
        -- 0x0001623c ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x00016240 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1622c else S.pc = 0x16244 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1622c] = 6

EsoDoom.AotBlocks[0x16244] = function(S)
        -- 0x00016244 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00016248 ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0001624c ADD
        S.R16 = BitAnd((S.R16 + S.R8), 0xFFFFFFFF)
        -- 0x00016250 BNE
        if S.R20 ~= S.R10 then S.pc = 0x1621c else S.pc = 0x16254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16244] = 4

EsoDoom.AotBlocks[0x16254] = function(S)
        -- 0x00016254 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016258 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001625c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00016260 JAL
        S.R1 = 0x16264
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x16254] = 4

EsoDoom.AotBlocks[0x16264] = function(S)
        -- 0x00016264 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016268 JAL
        S.R1 = 0x1626c
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x16264] = 2

EsoDoom.AotBlocks[0x1626c] = function(S)
        -- 0x0001626c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016270 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016274 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00016278 JAL
        S.R1 = 0x1627c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x1626c] = 4

EsoDoom.AotBlocks[0x1627c] = function(S)
        -- 0x0001627c SW
        S.mem[(S.R3 + (-948))] = S.R10
        -- 0x00016280 JAL
        S.R1 = 0x16284
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x1627c] = 2

EsoDoom.AotBlocks[0x16284] = function(S)
        -- 0x00016284 LUI
        S.R15 = 0x80000000
        -- 0x00016288 ADDI
        S.R15 = BitAnd((S.R15 + (15)), 0xFFFFFFFF)
        -- 0x0001628c AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00016290 LW
        S.R14 = S.mem[(S.R3 + (-948))] or 0
        -- 0x00016294 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16348 else S.pc = 0x16298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16284] = 5

EsoDoom.AotBlocks[0x16298] = function(S)
        -- 0x00016298 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0001629c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000162a0 LUI
        S.R18 = 0x55555000
        -- 0x000162a4 ADDI
        S.R18 = BitAnd((S.R18 + (1366)), 0xFFFFFFFF)
        -- 0x000162a8 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000162ac ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000162b0 ADDI
        S.R19 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x000162b4 JAL
        S.pc = 0x162cc
        return
end
EsoDoom.AotBlockInsnCounts[0x16298] = 8

EsoDoom.AotBlocks[0x162a0] = function(S)
        -- 0x000162a0 LUI
        S.R18 = 0x55555000
        -- 0x000162a4 ADDI
        S.R18 = BitAnd((S.R18 + (1366)), 0xFFFFFFFF)
        -- 0x000162a8 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000162ac ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000162b0 ADDI
        S.R19 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x000162b4 JAL
        S.pc = 0x162cc
        return
end
EsoDoom.AotBlockInsnCounts[0x162a0] = 6

EsoDoom.AotBlocks[0x162b8] = function(S)
        -- 0x000162b8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000162bc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000162c0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000162c4 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x000162c8 BEQ
        if S.R9 == S.R8 then S.pc = 0x16320 else S.pc = 0x162cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x162b8] = 5

EsoDoom.AotBlocks[0x162bc] = function(S)
        -- 0x000162bc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000162c0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000162c4 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x000162c8 BEQ
        if S.R9 == S.R8 then S.pc = 0x16320 else S.pc = 0x162cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x162bc] = 4

EsoDoom.AotBlocks[0x162cc] = function(S)
        -- 0x000162cc JAL
        S.R1 = 0x162d0
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x162cc] = 1

EsoDoom.AotBlocks[0x162d0] = function(S)
        -- 0x000162d0 MULH
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x000162d4 LW
        S.R15 = S.mem[(S.R3 + (-948))] or 0
        -- 0x000162d8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000162dc SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000162e0 ADD
        S.R12 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x000162e4 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000162e8 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x000162ec SUB
        S.R15 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x000162f0 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000162f4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000162f8 SUB
        S.R15 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000162fc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00016300 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00016304 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x162b8 else S.pc = 0x16308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x162d0] = 14

EsoDoom.AotBlocks[0x16308] = function(S)
        -- 0x00016308 BNE
        if S.R15 ~= S.R19 then S.pc = 0x162bc else S.pc = 0x1630c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16308] = 1

EsoDoom.AotBlocks[0x1630c] = function(S)
        -- 0x0001630c ADDI
        S.R15 = BitAnd((S.R0 + (-15)), 0xFFFFFFFF)
        -- 0x00016310 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00016314 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00016318 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x0001631c BNE
        if S.R9 ~= S.R8 then S.pc = 0x162cc else S.pc = 0x16320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1630c] = 5

EsoDoom.AotBlocks[0x16320] = function(S)
        -- 0x00016320 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00016324 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00016328 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001632c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00016330 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016334 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00016338 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001633c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016340 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00016344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16320] = 10

EsoDoom.AotBlocks[0x16348] = function(S)
        -- 0x00016348 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001634c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x00016350 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016354 JAL
        S.pc = 0x16298
        return
end
EsoDoom.AotBlockInsnCounts[0x16348] = 4

EsoDoom.AotBlocks[0x16358] = function(S)
        -- 0x00016358 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001635c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016360 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00016364 JAL
        S.R1 = 0x16368
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x16358] = 4

EsoDoom.AotBlocks[0x16368] = function(S)
        -- 0x00016368 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001636c JAL
        S.R1 = 0x16370
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x16368] = 2

EsoDoom.AotBlocks[0x16370] = function(S)
        -- 0x00016370 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016374 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016378 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001637c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016380 JAL
        S.R1 = 0x16384
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x16370] = 5

EsoDoom.AotBlocks[0x16384] = function(S)
        -- 0x00016384 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016388 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001638c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016390 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016394 JAL
        S.R1 = 0x16398
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x16384] = 5

EsoDoom.AotBlocks[0x16398] = function(S)
        -- 0x00016398 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001639c JAL
        S.R1 = 0x163a0
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x16398] = 2

EsoDoom.AotBlocks[0x1639c] = function(S)
        -- 0x0001639c JAL
        S.R1 = 0x163a0
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x1639c] = 1

EsoDoom.AotBlocks[0x163a0] = function(S)
        -- 0x000163a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000163a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000163a8 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000163ac JAL
        S.R1 = 0x163b0
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x163a0] = 4

EsoDoom.AotBlocks[0x163b0] = function(S)
        -- 0x000163b0 SW
        S.mem[(S.R3 + (-948))] = S.R10
        -- 0x000163b4 JAL
        S.R1 = 0x163b8
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x163b0] = 2

EsoDoom.AotBlocks[0x163b8] = function(S)
        -- 0x000163b8 LUI
        S.R15 = 0x80000000
        -- 0x000163bc ADDI
        S.R15 = BitAnd((S.R15 + (15)), 0xFFFFFFFF)
        -- 0x000163c0 AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x000163c4 LW
        S.R14 = S.mem[(S.R3 + (-948))] or 0
        -- 0x000163c8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x163d8 else S.pc = 0x163cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x163b8] = 5

EsoDoom.AotBlocks[0x163cc] = function(S)
        -- 0x000163cc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000163d0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x000163d4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000163d8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000163dc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000163e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000163e4 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x162a0 else S.pc = 0x163e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x163cc] = 7

EsoDoom.AotBlocks[0x163d8] = function(S)
        -- 0x000163d8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000163dc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000163e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000163e4 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x162a0 else S.pc = 0x163e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x163d8] = 4

EsoDoom.AotBlocks[0x163e8] = function(S)
        -- 0x000163e8 JAL
        S.pc = 0x16320
        return
end
EsoDoom.AotBlockInsnCounts[0x163e8] = 1

EsoDoom.AotBlocks[0x163ec] = function(S)
        -- 0x000163ec ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000163f0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000163f4 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000163f8 JAL
        S.R1 = 0x163fc
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x163ec] = 4

EsoDoom.AotBlocks[0x163fc] = function(S)
        -- 0x000163fc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016400 JAL
        S.R1 = 0x16404
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x163fc] = 2

EsoDoom.AotBlocks[0x16404] = function(S)
        -- 0x00016404 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016408 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001640c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016410 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016414 JAL
        S.R1 = 0x16418
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x16404] = 5

EsoDoom.AotBlocks[0x16418] = function(S)
        -- 0x00016418 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001641c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016420 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016424 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016428 JAL
        S.R1 = 0x1642c
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x16418] = 5

EsoDoom.AotBlocks[0x1642c] = function(S)
        -- 0x0001642c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00016430 JAL
        S.R1 = 0x16434
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x1642c] = 2

EsoDoom.AotBlocks[0x16430] = function(S)
        -- 0x00016430 JAL
        S.R1 = 0x16434
        S.pc = 0x4ae44
        return
end
EsoDoom.AotBlockInsnCounts[0x16430] = 1

EsoDoom.AotBlocks[0x16434] = function(S)
        -- 0x00016434 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00016438 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001643c SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00016440 JAL
        S.R1 = 0x16444
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x16434] = 4

EsoDoom.AotBlocks[0x16444] = function(S)
        -- 0x00016444 SW
        S.mem[(S.R3 + (-948))] = S.R10
        -- 0x00016448 JAL
        S.R1 = 0x1644c
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x16444] = 2

EsoDoom.AotBlocks[0x1644c] = function(S)
        -- 0x0001644c LUI
        S.R15 = 0x80000000
        -- 0x00016450 ADDI
        S.R15 = BitAnd((S.R15 + (15)), 0xFFFFFFFF)
        -- 0x00016454 AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00016458 LW
        S.R14 = S.mem[(S.R3 + (-948))] or 0
        -- 0x0001645c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1646c else S.pc = 0x16460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1644c] = 5

EsoDoom.AotBlocks[0x16460] = function(S)
        -- 0x00016460 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00016464 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x00016468 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001646c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00016470 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00016474 JAL
        S.pc = 0x16320
        return
end
EsoDoom.AotBlockInsnCounts[0x16460] = 6

EsoDoom.AotBlocks[0x1646c] = function(S)
        -- 0x0001646c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00016470 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00016474 JAL
        S.pc = 0x16320
        return
end
EsoDoom.AotBlockInsnCounts[0x1646c] = 3

EsoDoom.AotBlocks[0x16478] = function(S)
        -- 0x00016478 LUI
        S.R10 = 0x10000
        -- 0x0001647c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00016480 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016484 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016488 ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x0001648c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00016490 JAL
        S.R1 = 0x16494
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x16478] = 7

EsoDoom.AotBlocks[0x16494] = function(S)
        -- 0x00016494 SW
        S.mem[(S.R3 + (-936))] = S.R10
        -- 0x00016498 JAL
        S.R1 = 0x1649c
        S.pc = 0x4b618
        return
end
EsoDoom.AotBlockInsnCounts[0x16494] = 2

EsoDoom.AotBlocks[0x1649c] = function(S)
        -- 0x0001649c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000164a0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000164a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000164a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1649c] = 4

EsoDoom.AotBlocks[0x164ac] = function(S)
        -- 0x000164ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000164b0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000164b4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000164b8 LUI
        S.R10 = 0x10000
        -- 0x000164bc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000164c0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000164c4 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000164c8 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000164cc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000164d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000164d4 ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x000164d8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000164dc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000164e0 JAL
        S.R1 = 0x164e4
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x164ac] = 14

EsoDoom.AotBlocks[0x164c4] = function(S)
        -- 0x000164c4 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000164c8 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000164cc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000164d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000164d4 ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x000164d8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000164dc SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000164e0 JAL
        S.R1 = 0x164e4
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x164c4] = 8

EsoDoom.AotBlocks[0x164e4] = function(S)
        -- 0x000164e4 SW
        S.mem[(S.R3 + (-940))] = S.R10
        -- 0x000164e8 JAL
        S.R1 = 0x164ec
        S.pc = 0x4b618
        return
end
EsoDoom.AotBlockInsnCounts[0x164e4] = 2

EsoDoom.AotBlocks[0x164ec] = function(S)
        -- 0x000164ec LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000164f0 LW
        S.R14 = S.mem[(S.R3 + (-936))] or 0
        -- 0x000164f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000164f8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000164fc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00016500 JAL
        S.R1 = 0x16504
        S.pc = 0x440c8
        return
end
EsoDoom.AotBlockInsnCounts[0x164ec] = 6

EsoDoom.AotBlocks[0x16500] = function(S)
        -- 0x00016500 JAL
        S.R1 = 0x16504
        S.pc = 0x440c8
        return
end
EsoDoom.AotBlockInsnCounts[0x16500] = 1

EsoDoom.AotBlocks[0x16504] = function(S)
        -- 0x00016504 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016508 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001650c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016510 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016514 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016518 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0001651c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16504] = 7

EsoDoom.AotBlocks[0x16520] = function(S)
        -- 0x00016520 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00016524 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00016528 LW
        S.R12 = S.mem[(S.R3 + (-932))] or 0
        -- 0x0001652c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00016530 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00016534 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00016538 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001653c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00016540 SLLI
        S.R8 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00016544 LUI
        S.R9 = 0x6b000
        -- 0x00016548 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0001654c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00016550 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00016554 ADDI
        S.R21 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00016558 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001655c ADDI
        S.R9 = BitAnd((S.R9 + (-788)), 0xFFFFFFFF)
        -- 0x00016560 BNE
        if S.R12 ~= S.R0 then S.pc = 0x16590 else S.pc = 0x16564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16520] = 17

EsoDoom.AotBlocks[0x16558] = function(S)
        -- 0x00016558 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0001655c ADDI
        S.R9 = BitAnd((S.R9 + (-788)), 0xFFFFFFFF)
        -- 0x00016560 BNE
        if S.R12 ~= S.R0 then S.pc = 0x16590 else S.pc = 0x16564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16558] = 3

EsoDoom.AotBlocks[0x16564] = function(S)
        -- 0x00016564 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00016568 LW
        S.R13 = S.mem[(S.R3 + (752))] or 0
        -- 0x0001656c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00016570 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016574 SW
        S.mem[(S.R3 + (-944))] = S.R13
        -- 0x00016578 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001657c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016580 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00016584 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016588 SW
        S.mem[(S.R3 + (-932))] = S.R14
        -- 0x0001658c JALR
        do local t = S.R15 + (0); S.R1 = 0x16590; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16564] = 11

EsoDoom.AotBlocks[0x16590] = function(S)
        -- 0x00016590 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016594 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016598 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001659c ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000165a0 JAL
        S.R1 = 0x165a4
        S.pc = 0x438b4
        return
end
EsoDoom.AotBlockInsnCounts[0x16590] = 5

EsoDoom.AotBlocks[0x165a4] = function(S)
        -- 0x000165a4 ADDI
        S.R15 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000165a8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000165ac ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000165b0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000165b4 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000165b8 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000165bc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000165c0 JALR
        do local t = S.R15 + (0); S.R1 = 0x165c4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x165a4] = 8

EsoDoom.AotBlocks[0x165c0] = function(S)
        -- 0x000165c0 JALR
        do local t = S.R15 + (0); S.R1 = 0x165c4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x165c0] = 1

EsoDoom.AotBlocks[0x165ec] = function(S)
        -- 0x000165ec LW
        S.R10 = S.mem[(S.R3 + (-932))] or 0
        -- 0x000165f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000165f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000165f8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000165fc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016600 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016604 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00016608 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001660c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00016610 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00016614 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x165ec] = 11

EsoDoom.AotBlocks[0x16618] = function(S)
        -- 0x00016618 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001661c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00016620 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00016624 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00016628 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001662c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00016630 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00016634 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00016638 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001663c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00016640 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00016644 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00016648 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0001664c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00016650 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016654 JAL
        S.R1 = 0x16658
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x16618] = 16

EsoDoom.AotBlocks[0x16658] = function(S)
        -- 0x00016658 LUI
        S.R15 = 0x80000000
        -- 0x0001665c ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x00016660 LUI
        S.R11 = 0x498000
        -- 0x00016664 AND
        S.R15 = EsoDoom.BitAnd(S.R8, S.R15)
        -- 0x00016668 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0001666c ADDI
        S.R11 = BitAnd((S.R11 + (-900)), 0xFFFFFFFF)
        -- 0x00016670 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16680 else S.pc = 0x16674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16658] = 7

EsoDoom.AotBlocks[0x16674] = function(S)
        -- 0x00016674 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00016678 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffff80), 0xFFFFFFFF)
        -- 0x0001667c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016680 SLLI
        S.R14 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00016684 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00016688 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001668c LW
        S.R15 = S.mem[(S.R3 + (-1448))] or 0
        -- 0x00016690 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016694 LUI
        S.R8 = 0x498000
        -- 0x00016698 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001669c ADDI
        S.R8 = BitAnd((S.R8 + (-1924)), 0xFFFFFFFF)
        -- 0x000166a0 SB
        do local a = S.R9 + (6)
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
        -- 0x000166a4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000166a8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000166ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x16750 else S.pc = 0x166b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16674] = 15

EsoDoom.AotBlocks[0x16680] = function(S)
        -- 0x00016680 SLLI
        S.R14 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00016684 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00016688 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0001668c LW
        S.R15 = S.mem[(S.R3 + (-1448))] or 0
        -- 0x00016690 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016694 LUI
        S.R8 = 0x498000
        -- 0x00016698 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001669c ADDI
        S.R8 = BitAnd((S.R8 + (-1924)), 0xFFFFFFFF)
        -- 0x000166a0 SB
        do local a = S.R9 + (6)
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
        -- 0x000166a4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000166a8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000166ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x16750 else S.pc = 0x166b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16680] = 12

EsoDoom.AotBlocks[0x166b0] = function(S)
        -- 0x000166b0 LW
        S.R15 = S.mem[(S.R3 + (-1456))] or 0
        -- 0x000166b4 LUI
        S.R21 = 0x498000
        -- 0x000166b8 ADDI
        S.R21 = BitAnd((S.R21 + (-1956)), 0xFFFFFFFF)
        -- 0x000166bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000166c0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000166c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000166c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x16c54 else S.pc = 0x166cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x166b0] = 7

EsoDoom.AotBlocks[0x166cc] = function(S)
        -- 0x000166cc LW
        S.R15 = S.mem[(S.R3 + (-1452))] or 0
        -- 0x000166d0 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000166d4 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000166d8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16768 else S.pc = 0x166dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x166cc] = 4

EsoDoom.AotBlocks[0x166dc] = function(S)
        -- 0x000166dc ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000166e0 LW
        S.R14 = S.mem[(S.R3 + (-1416))] or 0
        -- 0x000166e4 LW
        S.R15 = S.mem[(S.R3 + (-1420))] or 0
        -- 0x000166e8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000166ec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000166f0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000166f4 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000166f8 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x000166fc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016700 LW
        S.R13 = S.mem[(S.R3 + (-888))] or 0
        -- 0x00016704 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00016708 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001670c BNE
        if S.R15 ~= S.R0 then S.pc = 0x167a0 else S.pc = 0x16710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x166dc] = 13

EsoDoom.AotBlocks[0x166e0] = function(S)
        -- 0x000166e0 LW
        S.R14 = S.mem[(S.R3 + (-1416))] or 0
        -- 0x000166e4 LW
        S.R15 = S.mem[(S.R3 + (-1420))] or 0
        -- 0x000166e8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000166ec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000166f0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000166f4 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000166f8 LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x000166fc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016700 LW
        S.R13 = S.mem[(S.R3 + (-888))] or 0
        -- 0x00016704 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00016708 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0001670c BNE
        if S.R15 ~= S.R0 then S.pc = 0x167a0 else S.pc = 0x16710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x166e0] = 12

EsoDoom.AotBlocks[0x16710] = function(S)
        -- 0x00016710 SW
        S.mem[(S.R3 + (-852))] = S.R0
        -- 0x00016714 BEQ
        if S.R23 == S.R0 then S.pc = 0x167d8 else S.pc = 0x16718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16710] = 2

EsoDoom.AotBlocks[0x16718] = function(S)
        -- 0x00016718 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001671c BEQ
        if S.R11 == S.R0 then S.pc = 0x16734 else S.pc = 0x16720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16718] = 2

EsoDoom.AotBlocks[0x1671c] = function(S)
        -- 0x0001671c BEQ
        if S.R11 == S.R0 then S.pc = 0x16734 else S.pc = 0x16720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1671c] = 1

EsoDoom.AotBlocks[0x16720] = function(S)
        -- 0x00016720 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00016724 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016728 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001672c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016730 SUB
        S.R20 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00016734 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16d6c else S.pc = 0x16738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16720] = 6

EsoDoom.AotBlocks[0x16734] = function(S)
        -- 0x00016734 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16d6c else S.pc = 0x16738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16734] = 1

EsoDoom.AotBlocks[0x16738] = function(S)
        -- 0x00016738 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x0001673c SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016740 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016744 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016748 ADD
        S.R20 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001674c JAL
        S.pc = 0x16828
        return
end
EsoDoom.AotBlockInsnCounts[0x16738] = 6

EsoDoom.AotBlocks[0x16750] = function(S)
        -- 0x00016750 LUI
        S.R21 = 0x498000
        -- 0x00016754 ADDI
        S.R21 = BitAnd((S.R21 + (-1956)), 0xFFFFFFFF)
        -- 0x00016758 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001675c LW
        S.R15 = S.mem[(S.R3 + (-1452))] or 0
        -- 0x00016760 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00016764 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x166dc else S.pc = 0x16768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16750] = 6

EsoDoom.AotBlocks[0x1675c] = function(S)
        -- 0x0001675c LW
        S.R15 = S.mem[(S.R3 + (-1452))] or 0
        -- 0x00016760 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00016764 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x166dc else S.pc = 0x16768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1675c] = 3

EsoDoom.AotBlocks[0x16768] = function(S)
        -- 0x00016768 LW
        S.R14 = S.mem[(S.R3 + (-1684))] or 0
        -- 0x0001676c ADDI
        S.R13 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00016770 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x166dc else S.pc = 0x16774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16768] = 3

EsoDoom.AotBlocks[0x16774] = function(S)
        -- 0x00016774 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016778 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001677c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016780 BNE
        if S.R15 ~= S.R0 then S.pc = 0x166dc else S.pc = 0x16784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16774] = 4

EsoDoom.AotBlocks[0x16784] = function(S)
        -- 0x00016784 LUI
        S.R15 = 0x498000
        -- 0x00016788 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0001678c ADDI
        S.R15 = BitAnd((S.R15 + (-2040)), 0xFFFFFFFF)
        -- 0x00016790 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00016794 LW
        S.R18 = S.mem[(S.R14 + (0))] or 0
        -- 0x00016798 SLTU
        S.R18 = (S.R0 < S.R18) and 1 or 0
        -- 0x0001679c JAL
        S.pc = 0x166e0
        return
end
EsoDoom.AotBlockInsnCounts[0x16784] = 7

EsoDoom.AotBlocks[0x167a0] = function(S)
        -- 0x000167a0 LW
        S.R15 = S.mem[(S.R3 + (-852))] or 0
        -- 0x000167a4 LW
        S.R17 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000167a8 ADDI
        S.R16 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000167ac ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000167b0 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000167b4 SW
        S.mem[(S.R3 + (-852))] = S.R15
        -- 0x000167b8 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x170f0 else S.pc = 0x167bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x167a0] = 7

EsoDoom.AotBlocks[0x167bc] = function(S)
        -- 0x000167bc BEQ
        if S.R23 == S.R0 then S.pc = 0x16d44 else S.pc = 0x167c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167bc] = 1

EsoDoom.AotBlocks[0x167c0] = function(S)
        -- 0x000167c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x16718 else S.pc = 0x167c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167c0] = 1

EsoDoom.AotBlocks[0x167c4] = function(S)
        -- 0x000167c4 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x000167c8 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000167cc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000167d0 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x000167d4 JAL
        S.pc = 0x1671c
        return
end
EsoDoom.AotBlockInsnCounts[0x167c4] = 5

EsoDoom.AotBlocks[0x167d8] = function(S)
        -- 0x000167d8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000167dc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000167e0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000167e4 BEQ
        if S.R11 == S.R0 then S.pc = 0x16804 else S.pc = 0x167e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167d8] = 4

EsoDoom.AotBlocks[0x167e4] = function(S)
        -- 0x000167e4 BEQ
        if S.R11 == S.R0 then S.pc = 0x16804 else S.pc = 0x167e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167e4] = 1

EsoDoom.AotBlocks[0x167e8] = function(S)
        -- 0x000167e8 LUI
        S.R15 = 0x484000
        -- 0x000167ec ADDI
        S.R15 = BitAnd((S.R15 + (1692)), 0xFFFFFFFF)
        -- 0x000167f0 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000167f4 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000167f8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000167fc ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00016800 SH
        do local a = S.R9 + (2)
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
        -- 0x00016804 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16d88 else S.pc = 0x16808 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x167e8] = 8

EsoDoom.AotBlocks[0x16804] = function(S)
        -- 0x00016804 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16d88 else S.pc = 0x16808 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16804] = 1

EsoDoom.AotBlocks[0x16808] = function(S)
        -- 0x00016808 LUI
        S.R13 = 0x484000
        -- 0x0001680c SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016810 ADDI
        S.R14 = BitAnd((S.R13 + (1692)), 0xFFFFFFFF)
        -- 0x00016814 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00016818 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001681c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00016820 SH
        do local a = S.R9 + (2)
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
        -- 0x00016824 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016828 LW
        S.R15 = S.mem[(S.R3 + (-1424))] or 0
        -- 0x0001682c ADDI
        S.R22 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00016830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016834 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016838 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001683c BEQ
        if S.R15 == S.R0 then S.pc = 0x16d0c else S.pc = 0x16840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16808] = 14

EsoDoom.AotBlocks[0x16824] = function(S)
        -- 0x00016824 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016828 LW
        S.R15 = S.mem[(S.R3 + (-1424))] or 0
        -- 0x0001682c ADDI
        S.R22 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00016830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016834 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016838 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001683c BEQ
        if S.R15 == S.R0 then S.pc = 0x16d0c else S.pc = 0x16840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16824] = 7

EsoDoom.AotBlocks[0x16828] = function(S)
        -- 0x00016828 LW
        S.R15 = S.mem[(S.R3 + (-1424))] or 0
        -- 0x0001682c ADDI
        S.R22 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00016830 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016834 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016838 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001683c BEQ
        if S.R15 == S.R0 then S.pc = 0x16d0c else S.pc = 0x16840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16828] = 6

EsoDoom.AotBlocks[0x16840] = function(S)
        -- 0x00016840 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016844 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016848 LW
        S.R19 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001684c LW
        S.R15 = S.mem[(S.R3 + (-1428))] or 0
        -- 0x00016850 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016854 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016858 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001685c BEQ
        if S.R15 == S.R0 then S.pc = 0x16870 else S.pc = 0x16860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16840] = 8

EsoDoom.AotBlocks[0x1684c] = function(S)
        -- 0x0001684c LW
        S.R15 = S.mem[(S.R3 + (-1428))] or 0
        -- 0x00016850 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016854 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016858 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001685c BEQ
        if S.R15 == S.R0 then S.pc = 0x16870 else S.pc = 0x16860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1684c] = 5

EsoDoom.AotBlocks[0x16860] = function(S)
        -- 0x00016860 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016864 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016868 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001686c SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00016870 LW
        S.R15 = S.mem[(S.R3 + (-892))] or 0
        -- 0x00016874 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16d14 else S.pc = 0x16878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16860] = 6

EsoDoom.AotBlocks[0x16870] = function(S)
        -- 0x00016870 LW
        S.R15 = S.mem[(S.R3 + (-892))] or 0
        -- 0x00016874 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16d14 else S.pc = 0x16878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16870] = 2

EsoDoom.AotBlocks[0x16878] = function(S)
        -- 0x00016878 BEQ
        if S.R15 == S.R0 then S.pc = 0x1688c else S.pc = 0x1687c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16878] = 1

EsoDoom.AotBlocks[0x1687c] = function(S)
        -- 0x0001687c SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016880 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016884 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016888 SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x0001688c LW
        S.R15 = S.mem[(S.R3 + (-1432))] or 0
        -- 0x00016890 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016894 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016898 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001689c BNE
        if S.R15 ~= S.R0 then S.pc = 0x168d0 else S.pc = 0x168a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1687c] = 9

EsoDoom.AotBlocks[0x1688c] = function(S)
        -- 0x0001688c LW
        S.R15 = S.mem[(S.R3 + (-1432))] or 0
        -- 0x00016890 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016894 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016898 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001689c BNE
        if S.R15 ~= S.R0 then S.pc = 0x168d0 else S.pc = 0x168a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1688c] = 5

EsoDoom.AotBlocks[0x168a0] = function(S)
        -- 0x000168a0 LW
        S.R15 = S.mem[(S.R3 + (-1688))] or 0
        -- 0x000168a4 LUI
        S.R14 = 0x498000
        -- 0x000168a8 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x000168ac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000168b0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000168b4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x168d0 else S.pc = 0x168bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x168a0] = 7

EsoDoom.AotBlocks[0x168bc] = function(S)
        -- 0x000168bc LW
        S.R15 = S.mem[(S.R3 + (-1464))] or 0
        -- 0x000168c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000168c4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000168c8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168cc BEQ
        if S.R15 == S.R0 then S.pc = 0x16dac else S.pc = 0x168d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168bc] = 5

EsoDoom.AotBlocks[0x168d0] = function(S)
        -- 0x000168d0 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x000168d4 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000168d8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000168dc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168e0 SUB
        S.R20 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x000168e4 LW
        S.R15 = S.mem[(S.R3 + (-1436))] or 0
        -- 0x000168e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000168ec ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000168f0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16928 else S.pc = 0x168f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168d0] = 10

EsoDoom.AotBlocks[0x168e4] = function(S)
        -- 0x000168e4 LW
        S.R15 = S.mem[(S.R3 + (-1436))] or 0
        -- 0x000168e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000168ec ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000168f0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16928 else S.pc = 0x168f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168e4] = 5

EsoDoom.AotBlocks[0x168f8] = function(S)
        -- 0x000168f8 LW
        S.R15 = S.mem[(S.R3 + (-1692))] or 0
        -- 0x000168fc LUI
        S.R14 = 0x498000
        -- 0x00016900 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016904 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016908 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0001690c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016910 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16928 else S.pc = 0x16914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168f8] = 7

EsoDoom.AotBlocks[0x16914] = function(S)
        -- 0x00016914 LW
        S.R15 = S.mem[(S.R3 + (-1468))] or 0
        -- 0x00016918 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001691c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016920 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016924 BEQ
        if S.R15 == S.R0 then S.pc = 0x16db8 else S.pc = 0x16928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16914] = 5

EsoDoom.AotBlocks[0x16928] = function(S)
        -- 0x00016928 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x0001692c SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016930 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016934 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016938 ADD
        S.R20 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0001693c JAL
        S.R1 = 0x16940
        S.pc = 0x1b140
        return
end
EsoDoom.AotBlockInsnCounts[0x16928] = 6

EsoDoom.AotBlocks[0x1693c] = function(S)
        -- 0x0001693c JAL
        S.R1 = 0x16940
        S.pc = 0x1b140
        return
end
EsoDoom.AotBlockInsnCounts[0x1693c] = 1

EsoDoom.AotBlocks[0x16940] = function(S)
        -- 0x00016940 LW
        S.R15 = S.mem[(S.R3 + (-1440))] or 0
        -- 0x00016944 SB
        do local a = S.R9 + (4)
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
        -- 0x00016948 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001694c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016950 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016954 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16ca8 else S.pc = 0x16958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16940] = 6

EsoDoom.AotBlocks[0x16958] = function(S)
        -- 0x00016958 LW
        S.R15 = S.mem[(S.R3 + (-584))] or 0
        -- 0x0001695c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016960 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016964 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016968 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16ca8 else S.pc = 0x1696c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16958] = 5

EsoDoom.AotBlocks[0x1696c] = function(S)
        -- 0x0001696c LW
        S.R15 = S.mem[(S.R3 + (-600))] or 0
        -- 0x00016970 LUI
        S.R14 = 0x498000
        -- 0x00016974 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016978 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001697c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016980 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016984 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16ca8 else S.pc = 0x16988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1696c] = 7

EsoDoom.AotBlocks[0x16988] = function(S)
        -- 0x00016988 LW
        S.R15 = S.mem[(S.R3 + (-1444))] or 0
        -- 0x0001698c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016990 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016994 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016998 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16c94 else S.pc = 0x1699c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16988] = 5

EsoDoom.AotBlocks[0x1699c] = function(S)
        -- 0x0001699c LW
        S.R15 = S.mem[(S.R3 + (-1680))] or 0
        -- 0x000169a0 LUI
        S.R14 = 0x498000
        -- 0x000169a4 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x000169a8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000169b0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169b4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16c94 else S.pc = 0x169b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1699c] = 7

EsoDoom.AotBlocks[0x169b8] = function(S)
        -- 0x000169b8 LW
        S.R15 = S.mem[(S.R3 + (-1476))] or 0
        -- 0x000169bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169c0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000169c4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16c94 else S.pc = 0x169cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x169b8] = 5

EsoDoom.AotBlocks[0x169cc] = function(S)
        -- 0x000169cc LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000169d0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x169dc else S.pc = 0x169d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x169cc] = 2

EsoDoom.AotBlocks[0x169d4] = function(S)
        -- 0x000169d4 LW
        S.R11 = S.mem[(S.R3 + (-848))] or 0
        -- 0x000169d8 BNE
        if S.R11 ~= S.R0 then S.pc = 0x16dd0 else S.pc = 0x169dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x169d4] = 2

EsoDoom.AotBlocks[0x169dc] = function(S)
        -- 0x000169dc LW
        S.R15 = S.mem[(S.R3 + (-1508))] or 0
        -- 0x000169e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169e4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000169e8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d28 else S.pc = 0x169f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x169dc] = 5

EsoDoom.AotBlocks[0x169f0] = function(S)
        -- 0x000169f0 LW
        S.R15 = S.mem[(S.R3 + (-1512))] or 0
        -- 0x000169f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169f8 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000169fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a00 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16fcc else S.pc = 0x16a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x169f0] = 5

EsoDoom.AotBlocks[0x16a04] = function(S)
        -- 0x00016a04 LW
        S.R15 = S.mem[(S.R3 + (-1516))] or 0
        -- 0x00016a08 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a0c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a10 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16fd4 else S.pc = 0x16a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a04] = 5

EsoDoom.AotBlocks[0x16a18] = function(S)
        -- 0x00016a18 LW
        S.R15 = S.mem[(S.R3 + (-1520))] or 0
        -- 0x00016a1c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a20 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a24 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16fdc else S.pc = 0x16a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a18] = 5

EsoDoom.AotBlocks[0x16a2c] = function(S)
        -- 0x00016a2c LW
        S.R15 = S.mem[(S.R3 + (-1524))] or 0
        -- 0x00016a30 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a34 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a38 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a3c BNE
        if S.R15 ~= S.R0 then S.pc = 0x16fe4 else S.pc = 0x16a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a2c] = 5

EsoDoom.AotBlocks[0x16a40] = function(S)
        -- 0x00016a40 LW
        S.R15 = S.mem[(S.R3 + (-1528))] or 0
        -- 0x00016a44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a48 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a4c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a50 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16fec else S.pc = 0x16a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a40] = 5

EsoDoom.AotBlocks[0x16a54] = function(S)
        -- 0x00016a54 LW
        S.R15 = S.mem[(S.R3 + (-1532))] or 0
        -- 0x00016a58 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a5c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a60 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a64 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16ff4 else S.pc = 0x16a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a54] = 5

EsoDoom.AotBlocks[0x16a68] = function(S)
        -- 0x00016a68 LW
        S.R15 = S.mem[(S.R3 + (-1536))] or 0
        -- 0x00016a6c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00016a70 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a74 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a78 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00016a7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d2c else S.pc = 0x16a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a68] = 6

EsoDoom.AotBlocks[0x16a6c] = function(S)
        -- 0x00016a6c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00016a70 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a74 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a78 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00016a7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d2c else S.pc = 0x16a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a6c] = 5

EsoDoom.AotBlocks[0x16a80] = function(S)
        -- 0x00016a80 LW
        S.R15 = S.mem[(S.R3 + (-1460))] or 0
        -- 0x00016a84 SW
        S.mem[(S.R3 + (-848))] = S.R0
        -- 0x00016a88 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a8c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016a90 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a94 BEQ
        if S.R11 == S.R0 then S.pc = 0x16aa8 else S.pc = 0x16a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a80] = 6

EsoDoom.AotBlocks[0x16a98] = function(S)
        -- 0x00016a98 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016a9c ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016aa0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016aa4 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016aa8 LW
        S.R15 = S.mem[(S.R3 + (-1472))] or 0
        -- 0x00016aac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016ab0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016ab4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016ab8 BEQ
        if S.R15 == S.R0 then S.pc = 0x16acc else S.pc = 0x16abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a98] = 9

EsoDoom.AotBlocks[0x16aa8] = function(S)
        -- 0x00016aa8 LW
        S.R15 = S.mem[(S.R3 + (-1472))] or 0
        -- 0x00016aac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016ab0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016ab4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016ab8 BEQ
        if S.R15 == S.R0 then S.pc = 0x16acc else S.pc = 0x16abc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16aa8] = 5

EsoDoom.AotBlocks[0x16abc] = function(S)
        -- 0x00016abc SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016ac0 ADD
        S.R18 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00016ac4 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x00016ac8 SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00016acc LW
        S.R15 = S.mem[(S.R3 + (-1708))] or 0
        -- 0x00016ad0 BEQ
        if S.R15 == S.R0 then S.pc = 0x16b68 else S.pc = 0x16ad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16abc] = 6

EsoDoom.AotBlocks[0x16acc] = function(S)
        -- 0x00016acc LW
        S.R15 = S.mem[(S.R3 + (-1708))] or 0
        -- 0x00016ad0 BEQ
        if S.R15 == S.R0 then S.pc = 0x16b68 else S.pc = 0x16ad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16acc] = 2

EsoDoom.AotBlocks[0x16ad4] = function(S)
        -- 0x00016ad4 LW
        S.R12 = S.mem[(S.R3 + (-868))] or 0
        -- 0x00016ad8 LW
        S.R15 = S.mem[(S.R3 + (-864))] or 0
        -- 0x00016adc BEQ
        if S.R11 == S.R12 then S.pc = 0x16c74 else S.pc = 0x16ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ad4] = 3

EsoDoom.AotBlocks[0x16ae0] = function(S)
        -- 0x00016ae0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016ae4 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16c74 else S.pc = 0x16ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ae0] = 2

EsoDoom.AotBlocks[0x16ae8] = function(S)
        -- 0x00016ae8 SW
        S.mem[(S.R3 + (-868))] = S.R11
        -- 0x00016aec LW
        S.R15 = S.mem[(S.R3 + (-872))] or 0
        -- 0x00016af0 BEQ
        if S.R11 == S.R0 then S.pc = 0x16afc else S.pc = 0x16af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ae8] = 3

EsoDoom.AotBlocks[0x16af4] = function(S)
        -- 0x00016af4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00016af8 SW
        S.mem[(S.R3 + (-872))] = S.R15
        -- 0x00016afc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016b00 BEQ
        if S.R15 == S.R12 then S.pc = 0x16f58 else S.pc = 0x16b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16af4] = 4

EsoDoom.AotBlocks[0x16afc] = function(S)
        -- 0x00016afc ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016b00 BEQ
        if S.R15 == S.R12 then S.pc = 0x16f58 else S.pc = 0x16b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16afc] = 2

EsoDoom.AotBlocks[0x16b04] = function(S)
        -- 0x00016b04 SW
        S.mem[(S.R3 + (-864))] = S.R0
        -- 0x00016b08 LW
        S.R15 = S.mem[(S.R3 + (-1456))] or 0
        -- 0x00016b0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b10 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016b14 LW
        S.R14 = S.mem[(S.R21 + (0))] or 0
        -- 0x00016b18 LW
        S.R15 = S.mem[(S.R3 + (-876))] or 0
        -- 0x00016b1c LW
        S.R13 = S.mem[(S.R3 + (-880))] or 0
        -- 0x00016b20 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16b40 else S.pc = 0x16b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b04] = 8

EsoDoom.AotBlocks[0x16b08] = function(S)
        -- 0x00016b08 LW
        S.R15 = S.mem[(S.R3 + (-1456))] or 0
        -- 0x00016b0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b10 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016b14 LW
        S.R14 = S.mem[(S.R21 + (0))] or 0
        -- 0x00016b18 LW
        S.R15 = S.mem[(S.R3 + (-876))] or 0
        -- 0x00016b1c LW
        S.R13 = S.mem[(S.R3 + (-880))] or 0
        -- 0x00016b20 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16b40 else S.pc = 0x16b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b08] = 7

EsoDoom.AotBlocks[0x16b24] = function(S)
        -- 0x00016b24 LW
        S.R14 = S.mem[(S.R3 + (-1676))] or 0
        -- 0x00016b28 LUI
        S.R12 = 0x498000
        -- 0x00016b2c ADDI
        S.R12 = BitAnd((S.R12 + (-2040)), 0xFFFFFFFF)
        -- 0x00016b30 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016b34 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00016b38 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00016b3c BEQ
        if S.R14 == S.R0 then S.pc = 0x16cb8 else S.pc = 0x16b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b24] = 7

EsoDoom.AotBlocks[0x16b40] = function(S)
        -- 0x00016b40 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016b44 BEQ
        if S.R13 == S.R14 then S.pc = 0x16cc4 else S.pc = 0x16b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b40] = 2

EsoDoom.AotBlocks[0x16b48] = function(S)
        -- 0x00016b48 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16cc4 else S.pc = 0x16b4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b48] = 1

EsoDoom.AotBlocks[0x16b4c] = function(S)
        -- 0x00016b4c LW
        S.R15 = S.mem[(S.R3 + (-884))] or 0
        -- 0x00016b50 SW
        S.mem[(S.R3 + (-880))] = S.R14
        -- 0x00016b54 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016b58 SW
        S.mem[(S.R3 + (-884))] = S.R15
        -- 0x00016b5c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016b60 BEQ
        if S.R15 == S.R14 then S.pc = 0x16f44 else S.pc = 0x16b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b4c] = 6

EsoDoom.AotBlocks[0x16b5c] = function(S)
        -- 0x00016b5c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016b60 BEQ
        if S.R15 == S.R14 then S.pc = 0x16f44 else S.pc = 0x16b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b5c] = 2

EsoDoom.AotBlocks[0x16b64] = function(S)
        -- 0x00016b64 SW
        S.mem[(S.R3 + (-876))] = S.R0
        -- 0x00016b68 LW
        S.R15 = S.mem[(S.R3 + (-860))] or 0
        -- 0x00016b6c LW
        S.R14 = S.mem[(S.R3 + (-856))] or 0
        -- 0x00016b70 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016b74 BEQ
        if S.R23 == S.R0 then S.pc = 0x16cf0 else S.pc = 0x16b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b64] = 5

EsoDoom.AotBlocks[0x16b68] = function(S)
        -- 0x00016b68 LW
        S.R15 = S.mem[(S.R3 + (-860))] or 0
        -- 0x00016b6c LW
        S.R14 = S.mem[(S.R3 + (-856))] or 0
        -- 0x00016b70 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016b74 BEQ
        if S.R23 == S.R0 then S.pc = 0x16cf0 else S.pc = 0x16b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b68] = 4

EsoDoom.AotBlocks[0x16b78] = function(S)
        -- 0x00016b78 SLLI
        S.R11 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00016b7c ADD
        S.R20 = BitAnd((S.R20 + S.R11), 0xFFFFFFFF)
        -- 0x00016b80 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16b88 else S.pc = 0x16b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b78] = 3

EsoDoom.AotBlocks[0x16b80] = function(S)
        -- 0x00016b80 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16b88 else S.pc = 0x16b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b80] = 1

EsoDoom.AotBlocks[0x16b84] = function(S)
        -- 0x00016b84 SW
        S.mem[(S.R3 + (-844))] = S.R0
        -- 0x00016b88 LW
        S.R14 = S.mem[(S.R22 + (4))] or 0
        -- 0x00016b8c SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00016b90 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x00016b94 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16d04 else S.pc = 0x16b98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b84] = 5

EsoDoom.AotBlocks[0x16b88] = function(S)
        -- 0x00016b88 LW
        S.R14 = S.mem[(S.R22 + (4))] or 0
        -- 0x00016b8c SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00016b90 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x00016b94 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16d04 else S.pc = 0x16b98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b88] = 4

EsoDoom.AotBlocks[0x16b98] = function(S)
        -- 0x00016b98 SUB
        S.R12 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00016b9c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16ba4 else S.pc = 0x16ba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b98] = 2

EsoDoom.AotBlocks[0x16ba0] = function(S)
        -- 0x00016ba0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00016ba4 BLT
        do local a = S.R14; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16bb4 else S.pc = 0x16ba8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ba0] = 2

EsoDoom.AotBlocks[0x16ba4] = function(S)
        -- 0x00016ba4 BLT
        do local a = S.R14; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16bb4 else S.pc = 0x16ba8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ba4] = 1

EsoDoom.AotBlocks[0x16ba8] = function(S)
        -- 0x00016ba8 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00016bac BGE
        do local a = S.R14; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16bb4 else S.pc = 0x16bb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ba8] = 2

EsoDoom.AotBlocks[0x16bb0] = function(S)
        -- 0x00016bb0 ADDI
        S.R14 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00016bb4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016bb8 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016bbc ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00016bc0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016bc4 SB
        do local a = S.R9 + (0)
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
        -- 0x00016bc8 SB
        do local a = S.R9 + (1)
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
        -- 0x00016bcc LW
        S.R15 = S.mem[(S.R3 + (-740))] or 0
        -- 0x00016bd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x16be0 else S.pc = 0x16bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bb0] = 9

EsoDoom.AotBlocks[0x16bb4] = function(S)
        -- 0x00016bb4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016bb8 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016bbc ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00016bc0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016bc4 SB
        do local a = S.R9 + (0)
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
        -- 0x00016bc8 SB
        do local a = S.R9 + (1)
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
        -- 0x00016bcc LW
        S.R15 = S.mem[(S.R3 + (-740))] or 0
        -- 0x00016bd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x16be0 else S.pc = 0x16bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bb4] = 8

EsoDoom.AotBlocks[0x16bd4] = function(S)
        -- 0x00016bd4 ADDI
        S.R15 = BitAnd((S.R0 + (-127)), 0xFFFFFFFF)
        -- 0x00016bd8 SW
        S.mem[(S.R3 + (-740))] = S.R0
        -- 0x00016bdc SB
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
        -- 0x00016be0 LW
        S.R15 = S.mem[(S.R3 + (-744))] or 0
        -- 0x00016be4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16bfc else S.pc = 0x16be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bd4] = 5

EsoDoom.AotBlocks[0x16be0] = function(S)
        -- 0x00016be0 LW
        S.R15 = S.mem[(S.R3 + (-744))] or 0
        -- 0x00016be4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16bfc else S.pc = 0x16be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16be0] = 2

EsoDoom.AotBlocks[0x16be8] = function(S)
        -- 0x00016be8 LW
        S.R15 = S.mem[(S.R3 + (-900))] or 0
        -- 0x00016bec SW
        S.mem[(S.R3 + (-744))] = S.R0
        -- 0x00016bf0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016bf4 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffff82), 0xFFFFFFFF)
        -- 0x00016bf8 SB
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
        -- 0x00016bfc LW
        S.R15 = S.mem[(S.R3 + (-812))] or 0
        -- 0x00016c00 BEQ
        if S.R15 == S.R0 then S.pc = 0x16c24 else S.pc = 0x16c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16be8] = 7

EsoDoom.AotBlocks[0x16bfc] = function(S)
        -- 0x00016bfc LW
        S.R15 = S.mem[(S.R3 + (-812))] or 0
        -- 0x00016c00 BEQ
        if S.R15 == S.R0 then S.pc = 0x16c24 else S.pc = 0x16c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bfc] = 2

EsoDoom.AotBlocks[0x16c00] = function(S)
        -- 0x00016c00 BEQ
        if S.R15 == S.R0 then S.pc = 0x16c24 else S.pc = 0x16c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c00] = 1

EsoDoom.AotBlocks[0x16c04] = function(S)
        -- 0x00016c04 LHU
        do local a = S.R3 + (-928); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00016c08 LHU
        do local a = S.R9 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00016c0c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016c10 ADDI
        S.R14 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x00016c14 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffff00)
        -- 0x00016c18 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00016c1c SH
        do local a = S.R3 + (-928)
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
        -- 0x00016c20 SH
        do local a = S.R9 + (2)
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
        -- 0x00016c24 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00016c28 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00016c2c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00016c30 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00016c34 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016c38 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00016c3c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016c40 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016c44 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016c48 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00016c4c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00016c50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c04] = 20

EsoDoom.AotBlocks[0x16c24] = function(S)
        -- 0x00016c24 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00016c28 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00016c2c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00016c30 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00016c34 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016c38 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00016c3c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016c40 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016c44 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016c48 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00016c4c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00016c50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c24] = 12

EsoDoom.AotBlocks[0x16c54] = function(S)
        -- 0x00016c54 LW
        S.R15 = S.mem[(S.R3 + (-1676))] or 0
        -- 0x00016c58 LUI
        S.R14 = 0x498000
        -- 0x00016c5c ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016c60 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016c64 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016c68 LW
        S.R23 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016c6c SLTU
        S.R23 = (S.R0 < S.R23) and 1 or 0
        -- 0x00016c70 JAL
        S.pc = 0x1675c
        return
end
EsoDoom.AotBlockInsnCounts[0x16c54] = 8

EsoDoom.AotBlocks[0x16c74] = function(S)
        -- 0x00016c74 LW
        S.R11 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00016c78 ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00016c7c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00016c80 SW
        S.mem[(S.R3 + (-864))] = S.R15
        -- 0x00016c84 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16b08 else S.pc = 0x16c88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c74] = 5

EsoDoom.AotBlocks[0x16c88] = function(S)
        -- 0x00016c88 SW
        S.mem[(S.R3 + (-868))] = S.R0
        -- 0x00016c8c SW
        S.mem[(S.R3 + (-872))] = S.R0
        -- 0x00016c90 JAL
        S.pc = 0x16b08
        return
end
EsoDoom.AotBlockInsnCounts[0x16c88] = 3

EsoDoom.AotBlocks[0x16c94] = function(S)
        -- 0x00016c94 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016c98 SW
        S.mem[(S.R3 + (-872))] = S.R0
        -- 0x00016c9c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x00016ca0 SB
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
        -- 0x00016ca4 JAL
        S.pc = 0x169cc
        return
end
EsoDoom.AotBlockInsnCounts[0x16c94] = 5

EsoDoom.AotBlocks[0x16ca8] = function(S)
        -- 0x00016ca8 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016cac ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00016cb0 SB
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
        -- 0x00016cb4 JAL
        S.pc = 0x16988
        return
end
EsoDoom.AotBlockInsnCounts[0x16ca8] = 4

EsoDoom.AotBlocks[0x16cb8] = function(S)
        -- 0x00016cb8 BEQ
        if S.R13 == S.R0 then S.pc = 0x16cc4 else S.pc = 0x16cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16cb8] = 1

EsoDoom.AotBlocks[0x16cbc] = function(S)
        -- 0x00016cbc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016cc0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16fc0 else S.pc = 0x16cc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16cbc] = 2

EsoDoom.AotBlocks[0x16cc4] = function(S)
        -- 0x00016cc4 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00016cc8 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00016ccc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00016cd0 SW
        S.mem[(S.R3 + (-876))] = S.R15
        -- 0x00016cd4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16b68 else S.pc = 0x16cd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16cc4] = 5

EsoDoom.AotBlocks[0x16cd8] = function(S)
        -- 0x00016cd8 SW
        S.mem[(S.R3 + (-884))] = S.R0
        -- 0x00016cdc LW
        S.R15 = S.mem[(S.R3 + (-860))] or 0
        -- 0x00016ce0 SW
        S.mem[(S.R3 + (-880))] = S.R0
        -- 0x00016ce4 LW
        S.R14 = S.mem[(S.R3 + (-856))] or 0
        -- 0x00016ce8 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016cec BNE
        if S.R23 ~= S.R0 then S.pc = 0x16b78 else S.pc = 0x16cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16cd8] = 6

EsoDoom.AotBlocks[0x16cf0] = function(S)
        -- 0x00016cf0 LHU
        do local a = S.R9 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x00016cf4 SLLI
        S.R10 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00016cf8 SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00016cfc SH
        do local a = S.R9 + (2)
          local v = S.R11; local m = a % 4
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
        -- 0x00016d00 JAL
        S.pc = 0x16b80
        return
end
EsoDoom.AotBlockInsnCounts[0x16cf0] = 5

EsoDoom.AotBlocks[0x16d04] = function(S)
        -- 0x00016d04 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00016d08 JAL
        S.pc = 0x16ba4
        return
end
EsoDoom.AotBlockInsnCounts[0x16d04] = 2

EsoDoom.AotBlocks[0x16d0c] = function(S)
        -- 0x00016d0c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016d10 JAL
        S.pc = 0x1684c
        return
end
EsoDoom.AotBlockInsnCounts[0x16d0c] = 2

EsoDoom.AotBlocks[0x16d14] = function(S)
        -- 0x00016d14 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016d18 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016d1c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016d20 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016d24 JAL
        S.pc = 0x1688c
        return
end
EsoDoom.AotBlockInsnCounts[0x16d14] = 5

EsoDoom.AotBlocks[0x16d28] = function(S)
        -- 0x00016d28 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016d2c LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016d30 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016d34 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00016d38 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00016d3c SB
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
        -- 0x00016d40 JAL
        S.pc = 0x16a80
        return
end
EsoDoom.AotBlockInsnCounts[0x16d28] = 7

EsoDoom.AotBlocks[0x16d2c] = function(S)
        -- 0x00016d2c LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016d30 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016d34 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00016d38 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00016d3c SB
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
        -- 0x00016d40 JAL
        S.pc = 0x16a80
        return
end
EsoDoom.AotBlockInsnCounts[0x16d2c] = 6

EsoDoom.AotBlocks[0x16d44] = function(S)
        -- 0x00016d44 BEQ
        if S.R10 == S.R0 then S.pc = 0x16dc4 else S.pc = 0x16d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16d44] = 1

EsoDoom.AotBlocks[0x16d48] = function(S)
        -- 0x00016d48 LUI
        S.R15 = 0x484000
        -- 0x00016d4c SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016d50 ADDI
        S.R15 = BitAnd((S.R15 + (1692)), 0xFFFFFFFF)
        -- 0x00016d54 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00016d58 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016d5c SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00016d60 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00016d64 SH
        do local a = S.R9 + (2)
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
        -- 0x00016d68 JAL
        S.pc = 0x167e4
        return
end
EsoDoom.AotBlockInsnCounts[0x16d48] = 9

EsoDoom.AotBlocks[0x16d6c] = function(S)
        -- 0x00016d6c BEQ
        if S.R13 == S.R0 then S.pc = 0x16828 else S.pc = 0x16d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16d6c] = 1

EsoDoom.AotBlocks[0x16d70] = function(S)
        -- 0x00016d70 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00016d74 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016d78 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016d7c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016d80 SUB
        S.R20 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00016d84 JAL
        S.pc = 0x16828
        return
end
EsoDoom.AotBlockInsnCounts[0x16d70] = 6

EsoDoom.AotBlocks[0x16d88] = function(S)
        -- 0x00016d88 BEQ
        if S.R13 == S.R0 then S.pc = 0x16824 else S.pc = 0x16d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16d88] = 1

EsoDoom.AotBlocks[0x16d8c] = function(S)
        -- 0x00016d8c LUI
        S.R13 = 0x484000
        -- 0x00016d90 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016d94 ADDI
        S.R13 = BitAnd((S.R13 + (1692)), 0xFFFFFFFF)
        -- 0x00016d98 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00016d9c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00016da0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00016da4 SH
        do local a = S.R9 + (2)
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
        -- 0x00016da8 JAL
        S.pc = 0x16824
        return
end
EsoDoom.AotBlockInsnCounts[0x16d8c] = 8

EsoDoom.AotBlocks[0x16dac] = function(S)
        -- 0x00016dac LW
        S.R15 = S.mem[(S.R3 + (-896))] or 0
        -- 0x00016db0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x168e4 else S.pc = 0x16db4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16dac] = 2

EsoDoom.AotBlocks[0x16db4] = function(S)
        -- 0x00016db4 JAL
        S.pc = 0x168d0
        return
end
EsoDoom.AotBlockInsnCounts[0x16db4] = 1

EsoDoom.AotBlocks[0x16db8] = function(S)
        -- 0x00016db8 LW
        S.R15 = S.mem[(S.R3 + (-896))] or 0
        -- 0x00016dbc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16928 else S.pc = 0x16dc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16db8] = 2

EsoDoom.AotBlocks[0x16dc0] = function(S)
        -- 0x00016dc0 JAL
        S.pc = 0x1693c
        return
end
EsoDoom.AotBlockInsnCounts[0x16dc0] = 1

EsoDoom.AotBlocks[0x16dc4] = function(S)
        -- 0x00016dc4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016dc8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016dcc JAL
        S.pc = 0x167e4
        return
end
EsoDoom.AotBlockInsnCounts[0x16dc4] = 3

EsoDoom.AotBlocks[0x16dd0] = function(S)
        -- 0x00016dd0 LW
        S.R29 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00016dd4 LUI
        S.R17 = 0x498000
        -- 0x00016dd8 ADDI
        S.R17 = BitAnd((S.R17 + (-172)), 0xFFFFFFFF)
        -- 0x00016ddc SLLI
        S.R6 = BitAnd((S.R29 * 8), 0xFFFFFFFF)
        -- 0x00016de0 ADD
        S.R13 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016de4 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00016de8 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016dec LW
        S.R15 = S.mem[(S.R13 + (124))] or 0
        -- 0x00016df0 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00016df4 BEQ
        if S.R15 == S.R12 then S.pc = 0x16ef8 else S.pc = 0x16df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16dd0] = 10

EsoDoom.AotBlocks[0x16df8] = function(S)
        -- 0x00016df8 BEQ
        if S.R15 == S.R0 then S.pc = 0x16f6c else S.pc = 0x16dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16df8] = 1

EsoDoom.AotBlocks[0x16dfc] = function(S)
        -- 0x00016dfc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00016e00 BEQ
        if S.R15 == S.R13 then S.pc = 0x170b8 else S.pc = 0x16e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16dfc] = 2

EsoDoom.AotBlocks[0x16e04] = function(S)
        -- 0x00016e04 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016e08 BEQ
        if S.R15 == S.R12 then S.pc = 0x170c0 else S.pc = 0x16e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e04] = 2

EsoDoom.AotBlocks[0x16e0c] = function(S)
        -- 0x00016e0c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016e10 BEQ
        if S.R15 == S.R12 then S.pc = 0x170c8 else S.pc = 0x16e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e0c] = 2

EsoDoom.AotBlocks[0x16e14] = function(S)
        -- 0x00016e14 ADDI
        S.R16 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00016e18 BEQ
        if S.R15 == S.R16 then S.pc = 0x170d0 else S.pc = 0x16e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e14] = 2

EsoDoom.AotBlocks[0x16e1c] = function(S)
        -- 0x00016e1c ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00016e20 BEQ
        if S.R15 == S.R12 then S.pc = 0x170d8 else S.pc = 0x16e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e1c] = 2

EsoDoom.AotBlocks[0x16e24] = function(S)
        -- 0x00016e24 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00016e28 BEQ
        if S.R15 == S.R12 then S.pc = 0x170e8 else S.pc = 0x16e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e24] = 2

EsoDoom.AotBlocks[0x16e2c] = function(S)
        -- 0x00016e2c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00016e30 BEQ
        if S.R15 == S.R12 then S.pc = 0x170e0 else S.pc = 0x16e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e2c] = 2

EsoDoom.AotBlocks[0x16e34] = function(S)
        -- 0x00016e34 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00016e38 BEQ
        if S.R15 == S.R13 then S.pc = 0x16f70 else S.pc = 0x16e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e34] = 2

EsoDoom.AotBlocks[0x16e3c] = function(S)
        -- 0x00016e3c LUI
        S.R15 = 0x38e39000
        -- 0x00016e40 ADDI
        S.R12 = BitAnd((S.R11 + (18)), 0xFFFFFFFF)
        -- 0x00016e44 ADDI
        S.R15 = BitAnd((S.R15 + (-455)), 0xFFFFFFFF)
        -- 0x00016e48 MULHU
        S.R15 = math.floor((S.R12 * S.R15) / 0x100000000)
        -- 0x00016e4c ADDI
        S.R16 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00016e50 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00016e54 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016e58 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00016e5c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00016e60 LW
        S.R28 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00016e64 ANDI
        S.R13 = EsoDoom.BitAnd(S.R28, 0xfffffffb)
        -- 0x00016e68 BEQ
        if S.R13 == S.R0 then S.pc = 0x16ffc else S.pc = 0x16e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e3c] = 12

