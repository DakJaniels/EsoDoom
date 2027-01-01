-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x434f0] = function(S)
        -- 0x000434f0 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000434f4 LW
        S.R16 = S.mem[(S.R3 + (496))] or 0
        -- 0x000434f8 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x000434fc ADDI
        S.R9 = BitAnd((S.R9 + (1964)), 0xFFFFFFFF)
        -- 0x00043500 LUI
        S.R10 = 0x4cb000
        -- 0x00043504 SW
        S.mem[(S.R9 + (28))] = S.R15
        -- 0x00043508 ADDI
        S.R14 = BitAnd((S.R14 + (40)), 0xFFFFFFFF)
        -- 0x0004350c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043510 ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x00043514 ADDI
        S.R10 = BitAnd((S.R10 + (1896)), 0xFFFFFFFF)
        -- 0x00043518 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x0004351c ADDI
        S.R11 = BitAnd((S.R0 + (90)), 0xFFFFFFFF)
        -- 0x00043520 JAL
        S.R1 = 0x43524
        S.pc = 0x41d64
        return
end
EsoDoom.AotBlockInsnCounts[0x434f0] = 13

EsoDoom.AotBlocks[0x43524] = function(S)
        -- 0x00043524 LW
        S.R13 = S.mem[(S.R3 + (488))] or 0
        -- 0x00043528 LUI
        S.R10 = 0x4cb000
        -- 0x0004352c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043530 ADDI
        S.R14 = BitAnd((S.R3 + (512)), 0xFFFFFFFF)
        -- 0x00043534 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00043538 ADDI
        S.R12 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x0004353c ADDI
        S.R11 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x00043540 LUI
        S.R24 = 0x4cb000
        -- 0x00043544 LUI
        S.R23 = 0x4cb000
        -- 0x00043548 LUI
        S.R9 = 0xaaaab000
        -- 0x0004354c JAL
        S.R1 = 0x43550
        S.pc = 0x41f78
        return
end
EsoDoom.AotBlockInsnCounts[0x43524] = 11

EsoDoom.AotBlocks[0x43550] = function(S)
        -- 0x00043550 ADDI
        S.R24 = BitAnd((S.R24 + (1700)), 0xFFFFFFFF)
        -- 0x00043554 ADDI
        S.R23 = BitAnd((S.R23 + (1996)), 0xFFFFFFFF)
        -- 0x00043558 ADDI
        S.R18 = BitAnd((S.R3 + (508)), 0xFFFFFFFF)
        -- 0x0004355c ADDI
        S.R9 = BitAnd((S.R9 + (-1365)), 0xFFFFFFFF)
        -- 0x00043560 ADDI
        S.R26 = BitAnd((S.R0 + (132)), 0xFFFFFFFF)
        -- 0x00043564 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043568 ADDI
        S.R19 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004356c MULHU
        S.R11 = math.floor((S.R22 * S.R9) / 0x100000000)
        -- 0x00043570 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043574 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00043578 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004357c ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x00043580 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043584 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00043588 ADDI
        S.R24 = BitAnd((S.R24 + (28)), 0xFFFFFFFF)
        -- 0x0004358c ADDI
        S.R23 = BitAnd((S.R23 + (8)), 0xFFFFFFFF)
        -- 0x00043590 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00043594 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffe)
        -- 0x00043598 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004359c SUB
        S.R11 = BitAnd((S.R22 - S.R11), 0xFFFFFFFF)
        -- 0x000435a0 SLLI
        S.R16 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000435a4 ADD
        S.R11 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000435a8 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000435ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xa)
        -- 0x000435b0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000435b4 ADDI
        S.R12 = BitAnd((S.R12 + (172)), 0xFFFFFFFF)
        -- 0x000435b8 ADDI
        S.R11 = BitAnd((S.R11 + (111)), 0xFFFFFFFF)
        -- 0x000435bc ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000435c0 JAL
        S.R1 = 0x435c4
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43550] = 29

EsoDoom.AotBlocks[0x4356c] = function(S)
        -- 0x0004356c MULHU
        S.R11 = math.floor((S.R22 * S.R9) / 0x100000000)
        -- 0x00043570 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043574 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00043578 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004357c ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x00043580 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043584 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00043588 ADDI
        S.R24 = BitAnd((S.R24 + (28)), 0xFFFFFFFF)
        -- 0x0004358c ADDI
        S.R23 = BitAnd((S.R23 + (8)), 0xFFFFFFFF)
        -- 0x00043590 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x00043594 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffe)
        -- 0x00043598 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004359c SUB
        S.R11 = BitAnd((S.R22 - S.R11), 0xFFFFFFFF)
        -- 0x000435a0 SLLI
        S.R16 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000435a4 ADD
        S.R11 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000435a8 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000435ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xa)
        -- 0x000435b0 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000435b4 ADDI
        S.R12 = BitAnd((S.R12 + (172)), 0xFFFFFFFF)
        -- 0x000435b8 ADDI
        S.R11 = BitAnd((S.R11 + (111)), 0xFFFFFFFF)
        -- 0x000435bc ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000435c0 JAL
        S.R1 = 0x435c4
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x4356c] = 22

EsoDoom.AotBlocks[0x435c4] = function(S)
        -- 0x000435c4 BNE
        if S.R22 ~= S.R19 then S.pc = 0x4356c else S.pc = 0x435c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x435c4] = 1

EsoDoom.AotBlocks[0x435c8] = function(S)
        -- 0x000435c8 LUI
        S.R10 = 0x4cb000
        -- 0x000435cc ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000435d0 ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x000435d4 ADDI
        S.R15 = BitAnd((S.R3 + (504)), 0xFFFFFFFF)
        -- 0x000435d8 ADDI
        S.R14 = BitAnd((S.R3 + (484)), 0xFFFFFFFF)
        -- 0x000435dc ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x000435e0 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x000435e4 ADDI
        S.R11 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x000435e8 JAL
        S.R1 = 0x435ec
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x435c8] = 9

EsoDoom.AotBlocks[0x435ec] = function(S)
        -- 0x000435ec LUI
        S.R13 = 0x4cb000
        -- 0x000435f0 LUI
        S.R10 = 0x4cb000
        -- 0x000435f4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000435f8 ADDI
        S.R14 = BitAnd((S.R3 + (476)), 0xFFFFFFFF)
        -- 0x000435fc ADDI
        S.R13 = BitAnd((S.R13 + (2044)), 0xFFFFFFFF)
        -- 0x00043600 ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x00043604 ADDI
        S.R12 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043608 ADDI
        S.R11 = BitAnd((S.R0 + (143)), 0xFFFFFFFF)
        -- 0x0004360c JAL
        S.R1 = 0x43610
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x435ec] = 9

EsoDoom.AotBlocks[0x43610] = function(S)
        -- 0x00043610 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043614 LW
        S.R16 = S.mem[(S.R3 + (496))] or 0
        -- 0x00043618 LUI
        S.R10 = 0x4cb000
        -- 0x0004361c ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x00043620 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043624 ADDI
        S.R14 = BitAnd((S.R14 + (44)), 0xFFFFFFFF)
        -- 0x00043628 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x0004362c ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043630 ADDI
        S.R11 = BitAnd((S.R0 + (221)), 0xFFFFFFFF)
        -- 0x00043634 JAL
        S.R1 = 0x43638
        S.pc = 0x41d64
        return
end
EsoDoom.AotBlockInsnCounts[0x43610] = 10

EsoDoom.AotBlocks[0x43638] = function(S)
        -- 0x00043638 LUI
        S.R9 = 0x4cc000
        -- 0x0004363c LUI
        S.R14 = 0x4cb000
        -- 0x00043640 LUI
        S.R10 = 0x4cb000
        -- 0x00043644 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043648 ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x0004364c ADDI
        S.R14 = BitAnd((S.R14 + (1248)), 0xFFFFFFFF)
        -- 0x00043650 ADDI
        S.R10 = BitAnd((S.R10 + (1588)), 0xFFFFFFFF)
        -- 0x00043654 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043658 ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x0004365c JAL
        S.R1 = 0x43660
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43638] = 10

EsoDoom.AotBlocks[0x43660] = function(S)
        -- 0x00043660 LUI
        S.R14 = 0x4cb000
        -- 0x00043664 LUI
        S.R10 = 0x4cb000
        -- 0x00043668 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x0004366c ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x00043670 ADDI
        S.R14 = BitAnd((S.R14 + (1252)), 0xFFFFFFFF)
        -- 0x00043674 ADDI
        S.R10 = BitAnd((S.R10 + (1616)), 0xFFFFFFFF)
        -- 0x00043678 ADDI
        S.R12 = BitAnd((S.R0 + (181)), 0xFFFFFFFF)
        -- 0x0004367c ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x00043680 JAL
        S.R1 = 0x43684
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43660] = 9

EsoDoom.AotBlocks[0x43684] = function(S)
        -- 0x00043684 LUI
        S.R14 = 0x4cb000
        -- 0x00043688 LUI
        S.R10 = 0x4cb000
        -- 0x0004368c ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x00043690 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043694 ADDI
        S.R14 = BitAnd((S.R14 + (1256)), 0xFFFFFFFF)
        -- 0x00043698 ADDI
        S.R10 = BitAnd((S.R10 + (1644)), 0xFFFFFFFF)
        -- 0x0004369c ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x000436a0 ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x000436a4 JAL
        S.R1 = 0x436a8
        S.pc = 0x41e00
        return
end
EsoDoom.AotBlockInsnCounts[0x43684] = 9

EsoDoom.AotBlocks[0x436a8] = function(S)
        -- 0x000436a8 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000436ac LUI
        S.R9 = 0x4cc000
        -- 0x000436b0 LUI
        S.R10 = 0x4cb000
        -- 0x000436b4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000436b8 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000436bc ADDI
        S.R14 = BitAnd((S.R14 + (164)), 0xFFFFFFFF)
        -- 0x000436c0 ADDI
        S.R10 = BitAnd((S.R10 + (1424)), 0xFFFFFFFF)
        -- 0x000436c4 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000436c8 ADDI
        S.R12 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x000436cc ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x000436d0 JAL
        S.R1 = 0x436d4
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x436a8] = 11

EsoDoom.AotBlocks[0x436d4] = function(S)
        -- 0x000436d4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000436d8 LUI
        S.R10 = 0x4cb000
        -- 0x000436dc ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000436e0 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000436e4 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x000436e8 ADDI
        S.R10 = BitAnd((S.R10 + (1456)), 0xFFFFFFFF)
        -- 0x000436ec ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000436f0 ADDI
        S.R12 = BitAnd((S.R0 + (179)), 0xFFFFFFFF)
        -- 0x000436f4 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x000436f8 JAL
        S.R1 = 0x436fc
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x436d4] = 10

EsoDoom.AotBlocks[0x436fc] = function(S)
        -- 0x000436fc LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043700 LUI
        S.R10 = 0x4cb000
        -- 0x00043704 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043708 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x0004370c ADDI
        S.R14 = BitAnd((S.R14 + (172)), 0xFFFFFFFF)
        -- 0x00043710 ADDI
        S.R10 = BitAnd((S.R10 + (1488)), 0xFFFFFFFF)
        -- 0x00043714 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043718 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x0004371c ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00043720 JAL
        S.R1 = 0x43724
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x436fc] = 10

EsoDoom.AotBlocks[0x43724] = function(S)
        -- 0x00043724 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043728 LUI
        S.R10 = 0x4cb000
        -- 0x0004372c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043730 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043734 ADDI
        S.R14 = BitAnd((S.R14 + (176)), 0xFFFFFFFF)
        -- 0x00043738 ADDI
        S.R10 = BitAnd((S.R10 + (1520)), 0xFFFFFFFF)
        -- 0x0004373c ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043740 ADDI
        S.R12 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x00043744 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00043748 JAL
        S.R1 = 0x4374c
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x43724] = 10

EsoDoom.AotBlocks[0x4374c] = function(S)
        -- 0x0004374c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043750 LUI
        S.R10 = 0x4cb000
        -- 0x00043754 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043758 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x0004375c ADDI
        S.R14 = BitAnd((S.R14 + (180)), 0xFFFFFFFF)
        -- 0x00043760 ADDI
        S.R10 = BitAnd((S.R10 + (1296)), 0xFFFFFFFF)
        -- 0x00043764 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043768 ADDI
        S.R12 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x0004376c ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043770 JAL
        S.R1 = 0x43774
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x4374c] = 10

EsoDoom.AotBlocks[0x43774] = function(S)
        -- 0x00043774 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043778 LUI
        S.R10 = 0x4cb000
        -- 0x0004377c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043780 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043784 ADDI
        S.R14 = BitAnd((S.R14 + (184)), 0xFFFFFFFF)
        -- 0x00043788 ADDI
        S.R10 = BitAnd((S.R10 + (1328)), 0xFFFFFFFF)
        -- 0x0004378c ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043790 ADDI
        S.R12 = BitAnd((S.R0 + (179)), 0xFFFFFFFF)
        -- 0x00043794 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043798 JAL
        S.R1 = 0x4379c
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x43774] = 10

EsoDoom.AotBlocks[0x4379c] = function(S)
        -- 0x0004379c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000437a0 LUI
        S.R10 = 0x4cb000
        -- 0x000437a4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000437a8 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000437ac ADDI
        S.R14 = BitAnd((S.R14 + (188)), 0xFFFFFFFF)
        -- 0x000437b0 ADDI
        S.R10 = BitAnd((S.R10 + (1360)), 0xFFFFFFFF)
        -- 0x000437b4 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000437b8 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x000437bc ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x000437c0 JAL
        S.R1 = 0x437c4
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x4379c] = 10

EsoDoom.AotBlocks[0x437c4] = function(S)
        -- 0x000437c4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000437c8 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000437cc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000437d0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000437d4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000437d8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000437dc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000437e0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000437e4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000437e8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000437ec LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000437f0 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x000437f4 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x000437f8 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000437fc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043800 LUI
        S.R10 = 0x4cb000
        -- 0x00043804 ADDI
        S.R14 = BitAnd((S.R14 + (192)), 0xFFFFFFFF)
        -- 0x00043808 ADDI
        S.R10 = BitAnd((S.R10 + (1392)), 0xFFFFFFFF)
        -- 0x0004380c ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043810 ADDI
        S.R12 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x00043814 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043818 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004381c JAL
        S.pc = 0x41b20
        return
end
EsoDoom.AotBlockInsnCounts[0x437c4] = 23

EsoDoom.AotBlocks[0x43820] = function(S)
        -- 0x00043820 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043824 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00043828 LW
        S.R15 = S.mem[(S.R3 + (-1368))] or 0
        -- 0x0004382c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00043830 BEQ
        if S.R15 == S.R0 then S.pc = 0x43904 else S.pc = 0x43834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43820] = 5

EsoDoom.AotBlocks[0x43834] = function(S)
        -- 0x00043834 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00043838 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004383c LUI
        S.R15 = 0x498000
        -- 0x00043840 SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00043844 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00043848 SW
        S.mem[(S.R3 + (520))] = S.R11
        -- 0x0004384c SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00043850 ADDI
        S.R15 = BitAnd((S.R15 + (-44)), 0xFFFFFFFF)
        -- 0x00043854 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00043858 SW
        S.mem[(S.R3 + (476))] = S.R0
        -- 0x0004385c LW
        S.R30 = S.mem[(S.R15 + (0))] or 0
        -- 0x00043860 LW
        S.R29 = S.mem[(S.R15 + (4))] or 0
        -- 0x00043864 LW
        S.R28 = S.mem[(S.R15 + (8))] or 0
        -- 0x00043868 LW
        S.R6 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004386c LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x00043870 LW
        S.R16 = S.mem[(S.R15 + (20))] or 0
        -- 0x00043874 LW
        S.R10 = S.mem[(S.R15 + (24))] or 0
        -- 0x00043878 LW
        S.R12 = S.mem[(S.R15 + (28))] or 0
        -- 0x0004387c LUI
        S.R14 = 0x4cb000
        -- 0x00043880 ADDI
        S.R14 = BitAnd((S.R14 + (1260)), 0xFFFFFFFF)
        -- 0x00043884 SW
        S.mem[(S.R14 + (0))] = S.R30
        -- 0x00043888 SW
        S.mem[(S.R14 + (8))] = S.R28
        -- 0x0004388c SW
        S.mem[(S.R14 + (12))] = S.R6
        -- 0x00043890 SW
        S.mem[(S.R14 + (16))] = S.R17
        -- 0x00043894 SW
        S.mem[(S.R14 + (20))] = S.R16
        -- 0x00043898 SW
        S.mem[(S.R14 + (24))] = S.R10
        -- 0x0004389c SW
        S.mem[(S.R14 + (28))] = S.R12
        -- 0x000438a0 SW
        S.mem[(S.R14 + (4))] = S.R29
        -- 0x000438a4 LW
        S.R29 = S.mem[(S.R15 + (32))] or 0
        -- 0x000438a8 LUI
        S.R12 = 0x498000
        -- 0x000438ac ADDI
        S.R15 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x000438b0 LUI
        S.R12 = 0x4cb000
        -- 0x000438b4 ADDI
        S.R12 = BitAnd((S.R12 + (1248)), 0xFFFFFFFF)
        -- 0x000438b8 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000438bc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000438c0 SW
        S.mem[(S.R3 + (540))] = S.R13
        -- 0x000438c4 SW
        S.mem[(S.R14 + (32))] = S.R29
        -- 0x000438c8 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000438cc SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000438d0 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000438d4 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x000438d8 SW
        S.mem[(S.R3 + (468))] = S.R15
        -- 0x000438dc SW
        S.mem[(S.R3 + (-1364))] = S.R15
        -- 0x000438e0 SW
        S.mem[(S.R3 + (528))] = S.R0
        -- 0x000438e4 SW
        S.mem[(S.R3 + (516))] = S.R0
        -- 0x000438e8 JAL
        S.R1 = 0x438ec
        S.pc = 0x41af8
        return
end
EsoDoom.AotBlockInsnCounts[0x43834] = 46

EsoDoom.AotBlocks[0x438ec] = function(S)
        -- 0x000438ec JAL
        S.R1 = 0x438f0
        S.pc = 0x43468
        return
end
EsoDoom.AotBlockInsnCounts[0x438ec] = 1

EsoDoom.AotBlocks[0x438f0] = function(S)
        -- 0x000438f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000438f4 SW
        S.mem[(S.R3 + (-1368))] = S.R0
        -- 0x000438f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000438fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043900 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x438f0] = 5

EsoDoom.AotBlocks[0x43904] = function(S)
        -- 0x00043904 LW
        S.R10 = S.mem[(S.R3 + (532))] or 0
        -- 0x00043908 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004390c JAL
        S.R1 = 0x43910
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x43904] = 3

EsoDoom.AotBlocks[0x43910] = function(S)
        -- 0x00043910 JAL
        S.R1 = 0x43914
        S.pc = 0x4b72c
        return
end
EsoDoom.AotBlockInsnCounts[0x43910] = 1

EsoDoom.AotBlocks[0x43914] = function(S)
        -- 0x00043914 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043918 SW
        S.mem[(S.R3 + (-1368))] = S.R15
        -- 0x0004391c JAL
        S.pc = 0x43834
        return
end
EsoDoom.AotBlockInsnCounts[0x43914] = 3

EsoDoom.AotBlocks[0x43920] = function(S)
        -- 0x00043920 LUI
        S.R10 = 0x64000
        -- 0x00043924 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043928 ADDI
        S.R10 = BitAnd((S.R10 + (-192)), 0xFFFFFFFF)
        -- 0x0004392c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00043930 JAL
        S.R1 = 0x43934
        S.pc = 0x4a5a4
        return
end
EsoDoom.AotBlockInsnCounts[0x43920] = 5

EsoDoom.AotBlocks[0x43934] = function(S)
        -- 0x00043934 SW
        S.mem[(S.R3 + (532))] = S.R10
        -- 0x00043938 JAL
        S.R1 = 0x4393c
        S.pc = 0x420ec
        return
end
EsoDoom.AotBlockInsnCounts[0x43934] = 2

EsoDoom.AotBlocks[0x4393c] = function(S)
        -- 0x0004393c LUI
        S.R10 = 0x3000
        -- 0x00043940 ADDI
        S.R10 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00043944 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043948 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004394c JAL
        S.R1 = 0x43950
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4393c] = 5

EsoDoom.AotBlocks[0x43950] = function(S)
        -- 0x00043950 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043954 SW
        S.mem[(S.R3 + (544))] = S.R10
        -- 0x00043958 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004395c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43950] = 4

EsoDoom.AotBlocks[0x43960] = function(S)
        -- 0x00043960 ADDI
        S.R15 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00043964 BGEU
        if S.R15 >= S.R11 then S.pc = 0x4398c else S.pc = 0x43968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43960] = 2

EsoDoom.AotBlocks[0x43968] = function(S)
        -- 0x00043968 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004396c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x00043970 DIVU
        do local a = S.R10; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R10 = r end
        -- 0x00043974 LUI
        S.R15 = 0x1000
        -- 0x00043978 ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x0004397c BLTU
        if S.R15 < S.R10 then S.pc = 0x43984 else S.pc = 0x43980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43968] = 6

EsoDoom.AotBlocks[0x43980] = function(S)
        -- 0x00043980 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43980] = 1

EsoDoom.AotBlocks[0x43984] = function(S)
        -- 0x00043984 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00043988 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43984] = 2

EsoDoom.AotBlocks[0x4398c] = function(S)
        -- 0x0004398c LUI
        S.R10 = 0x1000
        -- 0x00043990 ADDI
        S.R10 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00043994 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4398c] = 3

EsoDoom.AotBlocks[0x43998] = function(S)
        -- 0x00043998 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x0004399c LW
        S.R15 = S.mem[(S.R3 + (752))] or 0
        -- 0x000439a0 BEQ
        if S.R14 == S.R15 then S.pc = 0x439a8 else S.pc = 0x439a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43998] = 3

EsoDoom.AotBlocks[0x439a4] = function(S)
        -- 0x000439a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x439a4] = 1

EsoDoom.AotBlocks[0x439a8] = function(S)
        -- 0x000439a8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000439ac LUI
        S.R14 = 0x4cc000
        -- 0x000439b0 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000439b4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000439b8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000439bc ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x000439c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000439c4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000439c8 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000439cc SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x000439d0 JAL
        S.R1 = 0x439d4
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x439a8] = 11

EsoDoom.AotBlocks[0x439d4] = function(S)
        -- 0x000439d4 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000439d8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000439dc LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x000439e0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000439e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000439e8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000439ec ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000439f0 LUI
        S.R14 = 0x4cc000
        -- 0x000439f4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000439f8 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000439fc ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043a00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043a04 JAL
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x439d4] = 13

EsoDoom.AotBlocks[0x43a08] = function(S)
        -- 0x00043a08 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00043a0c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00043a10 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00043a14 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00043a18 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R20), 0xFFFFFFFF)
        -- 0x00043a1c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00043a20 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00043a24 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00043a28 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00043a2c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00043a30 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00043a34 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00043a38 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00043a3c ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00043a40 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00043a44 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043a48 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043a4c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00043a50 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43a60 else S.pc = 0x43a54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a08] = 19

EsoDoom.AotBlocks[0x43a54] = function(S)
        -- 0x00043a54 ADD
        S.R14 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00043a58 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043a5c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43af4 else S.pc = 0x43a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a54] = 3

EsoDoom.AotBlocks[0x43a60] = function(S)
        -- 0x00043a60 LUI
        S.R10 = 0x6a000
        -- 0x00043a64 ADDI
        S.R10 = BitAnd((S.R10 + (348)), 0xFFFFFFFF)
        -- 0x00043a68 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00043a6c JAL
        S.R1 = 0x43a70
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x43a60] = 4

EsoDoom.AotBlocks[0x43a70] = function(S)
        -- 0x00043a70 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043a74 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043a78 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043a7c BEQ
        if S.R9 == S.R12 then S.pc = 0x43b14 else S.pc = 0x43a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a70] = 4

EsoDoom.AotBlocks[0x43a74] = function(S)
        -- 0x00043a74 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043a78 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043a7c BEQ
        if S.R9 == S.R12 then S.pc = 0x43b14 else S.pc = 0x43a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a74] = 3

EsoDoom.AotBlocks[0x43a80] = function(S)
        -- 0x00043a80 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43acc else S.pc = 0x43a84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a80] = 1

EsoDoom.AotBlocks[0x43a84] = function(S)
        -- 0x00043a84 SLLI
        S.R11 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x00043a88 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00043a8c ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x00043a90 ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x00043a94 SLLI
        S.R11 = BitAnd((S.R11 * 64), 0xFFFFFFFF)
        -- 0x00043a98 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00043a9c ADD
        S.R15 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x00043aa0 ADD
        S.R11 = BitAnd((S.R11 + S.R21), 0xFFFFFFFF)
        -- 0x00043aa4 ADD
        S.R18 = BitAnd((S.R22 + S.R11), 0xFFFFFFFF)
        -- 0x00043aa8 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00043aac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043ab0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043ab4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043ab8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00043abc JAL
        S.R1 = 0x43ac0
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x43a84] = 15

EsoDoom.AotBlocks[0x43aac] = function(S)
        -- 0x00043aac ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043ab0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043ab4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043ab8 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00043abc JAL
        S.R1 = 0x43ac0
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x43aac] = 5

EsoDoom.AotBlocks[0x43ac0] = function(S)
        -- 0x00043ac0 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x00043ac4 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x00043ac8 BNE
        if S.R8 ~= S.R0 then S.pc = 0x43aac else S.pc = 0x43acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ac0] = 3

EsoDoom.AotBlocks[0x43acc] = function(S)
        -- 0x00043acc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00043ad0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00043ad4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043ad8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00043adc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043ae0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043ae4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043ae8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043aec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043af0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43acc] = 10

EsoDoom.AotBlocks[0x43af4] = function(S)
        -- 0x00043af4 ADD
        S.R14 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x00043af8 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043afc BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43a60 else S.pc = 0x43b00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43af4] = 3

EsoDoom.AotBlocks[0x43b00] = function(S)
        -- 0x00043b00 ADD
        S.R14 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00043b04 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43a60 else S.pc = 0x43b08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b00] = 2

EsoDoom.AotBlocks[0x43b08] = function(S)
        -- 0x00043b08 ADD
        S.R14 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x00043b0c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43a74 else S.pc = 0x43b10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b08] = 2

EsoDoom.AotBlocks[0x43b10] = function(S)
        -- 0x00043b10 JAL
        S.pc = 0x43a60
        return
end
EsoDoom.AotBlockInsnCounts[0x43b10] = 1

EsoDoom.AotBlocks[0x43b14] = function(S)
        -- 0x00043b14 LUI
        S.R9 = 0x4cc000
        -- 0x00043b18 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00043b1c ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00043b20 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043b24 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00043b28 JAL
        S.R1 = 0x43b2c
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43b14] = 6

EsoDoom.AotBlocks[0x43b2c] = function(S)
        -- 0x00043b2c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043b30 ADD
        S.R11 = BitAnd((S.R19 + S.R18), 0xFFFFFFFF)
        -- 0x00043b34 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00043b38 ADD
        S.R12 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x00043b3c ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043b40 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043b44 JAL
        S.R1 = 0x43b48
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43b2c] = 7

EsoDoom.AotBlocks[0x43b48] = function(S)
        -- 0x00043b48 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043b4c LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043b50 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043b54 BNE
        if S.R9 ~= S.R14 then S.pc = 0x43a80 else S.pc = 0x43b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b48] = 4

EsoDoom.AotBlocks[0x43b58] = function(S)
        -- 0x00043b58 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043b5c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00043b60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00043b64 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043b68 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043b6c ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043b70 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00043b74 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043b78 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00043b7c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00043b80 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043b84 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043b88 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00043b8c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043b90 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043b94 JAL
        S.pc = 0x4ba5c
        return
end
EsoDoom.AotBlockInsnCounts[0x43b58] = 16

EsoDoom.AotBlocks[0x43b98] = function(S)
        -- 0x00043b98 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043b9c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043ba0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043ba4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043ba8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043bac LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb0 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043bb4 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb8 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bbc LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bc0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043bc4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043bc8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043bcc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043bd0 LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043bd4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043bd8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043bdc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043be0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043be4 SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043be8 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043bec BEQ
        if S.R13 == S.R0 then S.pc = 0x43c04 else S.pc = 0x43bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b98] = 22

EsoDoom.AotBlocks[0x43bf0] = function(S)
        -- 0x00043bf0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043bf4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043bf8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043bfc JALR
        do local t = S.R13 + (0); S.R1 = 0x43c00; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43bf0] = 4

EsoDoom.AotBlocks[0x43c04] = function(S)
        -- 0x00043c04 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c08 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c0c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c10 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c14 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043c18 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043c1c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043c20 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043c24 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043c28 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043c2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R9), 0xFFFFFFFF)
        -- 0x00043c30 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043c34 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043c38 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43c48 else S.pc = 0x43c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c04] = 14

EsoDoom.AotBlocks[0x43c3c] = function(S)
        -- 0x00043c3c ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043c40 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043c44 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43d28 else S.pc = 0x43c48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c3c] = 3

EsoDoom.AotBlocks[0x43c48] = function(S)
        -- 0x00043c48 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c4c LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c50 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c54 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c58 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x00043c5c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043c60 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R11), 0xFFFFFFFF)
        -- 0x00043c64 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00043c68 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x00043c6c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043c70 LUI
        S.R10 = 0x6a000
        -- 0x00043c74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043c78 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043c7c SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x00043c80 ADDI
        S.R10 = BitAnd((S.R10 + (364)), 0xFFFFFFFF)
        -- 0x00043c84 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043c88 JAL
        S.R1 = 0x43c8c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x43c48] = 17

EsoDoom.AotBlocks[0x43c8c] = function(S)
        -- 0x00043c8c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c90 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c94 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c98 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043c9c SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043ca0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043ca4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043ca8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043cac SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043cb0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043cb4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043cb8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043cbc LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043cc0 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043cc4 BEQ
        if S.R12 == S.R11 then S.pc = 0x43d38 else S.pc = 0x43cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c8c] = 15

EsoDoom.AotBlocks[0x43cbc] = function(S)
        -- 0x00043cbc LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043cc0 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043cc4 BEQ
        if S.R12 == S.R11 then S.pc = 0x43d38 else S.pc = 0x43cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43cbc] = 3

EsoDoom.AotBlocks[0x43cc8] = function(S)
        -- 0x00043cc8 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00043ccc ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043cd0 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00043cd4 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00043cd8 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043cdc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043ce0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043ce4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043ce8 SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00043cec ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00043cf0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043cf4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043cf8 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00043cfc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043d00 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043d04 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043d08 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043d0c JAL
        S.pc = 0x4ba00
        return
end
EsoDoom.AotBlockInsnCounts[0x43cc8] = 18

EsoDoom.AotBlocks[0x43d28] = function(S)
        -- 0x00043d28 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00043d2c ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043d30 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43cbc else S.pc = 0x43d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d28] = 3

EsoDoom.AotBlocks[0x43d34] = function(S)
        -- 0x00043d34 JAL
        S.pc = 0x43c48
        return
end
EsoDoom.AotBlockInsnCounts[0x43d34] = 1

EsoDoom.AotBlocks[0x43d38] = function(S)
        -- 0x00043d38 LUI
        S.R17 = 0x4cc000
        -- 0x00043d3c ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00043d40 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043d44 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043d48 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00043d4c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00043d50 JAL
        S.R1 = 0x43d54
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43d38] = 7

EsoDoom.AotBlocks[0x43d54] = function(S)
        -- 0x00043d54 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043d58 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043d5c LUI
        S.R17 = 0x4cc000
        -- 0x00043d60 ADD
        S.R12 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00043d64 ADD
        S.R11 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043d68 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043d6c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043d70 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00043d74 JAL
        S.R1 = 0x43d78
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43d54] = 9

EsoDoom.AotBlocks[0x43d78] = function(S)
        -- 0x00043d78 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043d7c LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043d80 JAL
        S.pc = 0x43cc8
        return
end
EsoDoom.AotBlockInsnCounts[0x43d78] = 3

EsoDoom.AotBlocks[0x43d84] = function(S)
        -- 0x00043d84 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043d88 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043d8c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043d90 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043d94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043d98 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d9c ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043da0 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043da4 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043da8 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043db0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043db4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043db8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043dbc LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043dc0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043dc4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043dc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043dcc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043dd0 SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043dd4 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043dd8 BEQ
        if S.R13 == S.R0 then S.pc = 0x43df0 else S.pc = 0x43ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d84] = 22

EsoDoom.AotBlocks[0x43ddc] = function(S)
        -- 0x00043ddc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043de0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043de4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043de8 JALR
        do local t = S.R13 + (0); S.R1 = 0x43dec; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ddc] = 4

EsoDoom.AotBlocks[0x43df0] = function(S)
        -- 0x00043df0 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43e18 else S.pc = 0x43df4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43df0] = 1

EsoDoom.AotBlocks[0x43df4] = function(S)
        -- 0x00043df4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043df8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dfc ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043e00 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043e04 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00043e08 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043e0c SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043e10 ADD
        S.R14 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00043e14 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43f34 else S.pc = 0x43e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43df4] = 9

EsoDoom.AotBlocks[0x43e18] = function(S)
        -- 0x00043e18 LUI
        S.R10 = 0x6a000
        -- 0x00043e1c ADDI
        S.R10 = BitAnd((S.R10 + (448)), 0xFFFFFFFF)
        -- 0x00043e20 JAL
        S.R1 = 0x43e24
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x43e18] = 3

EsoDoom.AotBlocks[0x43e24] = function(S)
        -- 0x00043e24 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e28 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e2c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e30 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e34 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043e38 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043e3c OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00043e40 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00043e44 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043e48 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043e4c SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043e50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043e54 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043e58 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043e5c BEQ
        if S.R14 == S.R12 then S.pc = 0x43f60 else S.pc = 0x43e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e24] = 15

EsoDoom.AotBlocks[0x43e54] = function(S)
        -- 0x00043e54 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043e58 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043e5c BEQ
        if S.R14 == S.R12 then S.pc = 0x43f60 else S.pc = 0x43e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e54] = 3

EsoDoom.AotBlocks[0x43e60] = function(S)
        -- 0x00043e60 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43f1c else S.pc = 0x43e64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e60] = 1

EsoDoom.AotBlocks[0x43e64] = function(S)
        -- 0x00043e64 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00043e68 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043e6c SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00043e70 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00043e74 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043e78 ADD
        S.R17 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00043e7c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043e80 ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x00043e84 ADDI
        S.R16 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00043e88 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00043e8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043e90 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00043e94 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e98 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e9c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea0 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043ea8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043eac SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043eb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043eb4 SLLI
        S.R11 = BitAnd((S.R11 * 16777216), 0xFFFFFFFF)
        -- 0x00043eb8 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00043ebc ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00043ec0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ec4 BEQ
        if S.R15 == S.R16 then S.pc = 0x43f14 else S.pc = 0x43ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e64] = 25

EsoDoom.AotBlocks[0x43e88] = function(S)
        -- 0x00043e88 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00043e8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043e90 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00043e94 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e98 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e9c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea0 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ea4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043ea8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043eac SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043eb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043eb4 SLLI
        S.R11 = BitAnd((S.R11 * 16777216), 0xFFFFFFFF)
        -- 0x00043eb8 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00043ebc ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00043ec0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ec4 BEQ
        if S.R15 == S.R16 then S.pc = 0x43f14 else S.pc = 0x43ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e88] = 16

EsoDoom.AotBlocks[0x43ec8] = function(S)
        -- 0x00043ec8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ecc BEQ
        if S.R13 == S.R0 then S.pc = 0x43f04 else S.pc = 0x43ed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ec8] = 2

EsoDoom.AotBlocks[0x43ed0] = function(S)
        -- 0x00043ed0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043ed4 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043ed8 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00043edc SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00043ee0 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043ee4 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00043ee8 ADDI
        S.R15 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00043eec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ef0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043ef4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043ef8 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043efc BNE
        if S.R15 ~= S.R13 then S.pc = 0x43eec else S.pc = 0x43f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ed0] = 12

EsoDoom.AotBlocks[0x43eec] = function(S)
        -- 0x00043eec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ef0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043ef4 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043ef8 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043efc BNE
        if S.R15 ~= S.R13 then S.pc = 0x43eec else S.pc = 0x43f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43eec] = 5

EsoDoom.AotBlocks[0x43f00] = function(S)
        -- 0x00043f00 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f04 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00043f08 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043f0c LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f10 BNE
        if S.R15 ~= S.R16 then S.pc = 0x43ec8 else S.pc = 0x43f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f00] = 5

EsoDoom.AotBlocks[0x43f04] = function(S)
        -- 0x00043f04 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00043f08 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043f0c LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f10 BNE
        if S.R15 ~= S.R16 then S.pc = 0x43ec8 else S.pc = 0x43f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f04] = 4

EsoDoom.AotBlocks[0x43f14] = function(S)
        -- 0x00043f14 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00043f18 BNE
        if S.R10 ~= S.R17 then S.pc = 0x43e88 else S.pc = 0x43f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f14] = 2

EsoDoom.AotBlocks[0x43f1c] = function(S)
        -- 0x00043f1c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043f20 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043f24 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043f28 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043f2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043f30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f1c] = 6

EsoDoom.AotBlocks[0x43f34] = function(S)
        -- 0x00043f34 BLT
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43e18 else S.pc = 0x43f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f34] = 1

EsoDoom.AotBlocks[0x43f38] = function(S)
        -- 0x00043f38 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f3c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f40 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043f44 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043f48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043f4c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043f50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043f54 ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043f58 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43e54 else S.pc = 0x43f5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f38] = 9

EsoDoom.AotBlocks[0x43f3c] = function(S)
        -- 0x00043f3c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043f40 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043f44 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043f48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043f4c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043f50 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043f54 ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043f58 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43e54 else S.pc = 0x43f5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43f3c] = 8

EsoDoom.AotBlocks[0x43f5c] = function(S)
        -- 0x00043f5c JAL
        S.pc = 0x43e18
        return
end
EsoDoom.AotBlockInsnCounts[0x43f5c] = 1

EsoDoom.AotBlocks[0x43f60] = function(S)
        -- 0x00043f60 LUI
        S.R14 = 0x4cc000
        -- 0x00043f64 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043f68 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043f6c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043f70 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00043f74 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00043f78 JAL
        S.R1 = 0x43f7c
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43f60] = 7

EsoDoom.AotBlocks[0x43f7c] = function(S)
        -- 0x00043f7c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043f80 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043f84 LUI
        S.R14 = 0x4cc000
        -- 0x00043f88 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00043f8c ADD
        S.R17 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00043f90 ADDI
        S.R12 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00043f94 ADDI
        S.R11 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x00043f98 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043f9c JAL
        S.R1 = 0x43fa0
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x43f7c] = 9

EsoDoom.AotBlocks[0x43fa0] = function(S)
        -- 0x00043fa0 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fa4 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fa8 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043fac OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R15), 0xFFFFFFFF)
        -- 0x00043fb0 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043fb4 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043fb8 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043fbc JAL
        S.pc = 0x43e60
        return
end
EsoDoom.AotBlockInsnCounts[0x43fa0] = 8

EsoDoom.AotBlocks[0x43fc0] = function(S)
        -- 0x00043fc0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043fc4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043fc8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043fcc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043fd0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043fd4 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fd8 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043fdc LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe0 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe4 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043fe8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043fec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043ff0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043ff4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043ff8 LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043ffc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00044000 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00044004 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044008 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004400c SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00044010 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00044014 BEQ
        if S.R13 == S.R0 then S.pc = 0x4402c else S.pc = 0x44018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43fc0] = 22

EsoDoom.AotBlocks[0x44000] = function(S)
        -- 0x00044000 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00044004 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044008 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004400c SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00044010 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00044014 BEQ
        if S.R13 == S.R0 then S.pc = 0x4402c else S.pc = 0x44018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44000] = 6

EsoDoom.AotBlocks[0x44018] = function(S)
        -- 0x00044018 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004401c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044020 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044024 JALR
        do local t = S.R13 + (0); S.R1 = 0x44028; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44018] = 4

EsoDoom.AotBlocks[0x4402c] = function(S)
        -- 0x0004402c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044030 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044034 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044038 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004403c SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00044040 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00044044 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00044048 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004404c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00044050 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00044054 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R9), 0xFFFFFFFF)
        -- 0x00044058 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0004405c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00044060 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44070 else S.pc = 0x44064 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4402c] = 14

EsoDoom.AotBlocks[0x44064] = function(S)
        -- 0x00044064 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044068 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004406c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44150 else S.pc = 0x44070 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44064] = 3

EsoDoom.AotBlocks[0x44070] = function(S)
        -- 0x00044070 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044074 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044078 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004407c LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00044080 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x00044084 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00044088 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R11), 0xFFFFFFFF)
        -- 0x0004408c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00044090 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x00044094 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00044098 LUI
        S.R10 = 0x6a000
        -- 0x0004409c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000440a0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000440a4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x000440a8 ADDI
        S.R10 = BitAnd((S.R10 + (364)), 0xFFFFFFFF)
        -- 0x000440ac ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000440b0 JAL
        S.R1 = 0x440b4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x44070] = 17

EsoDoom.AotBlocks[0x440b4] = function(S)
        -- 0x000440b4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440b8 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440bc LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440c0 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000440c4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x000440c8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000440cc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x000440d0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000440d4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000440d8 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000440dc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000440e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000440e4 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000440e8 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000440ec BEQ
        if S.R12 == S.R11 then S.pc = 0x44160 else S.pc = 0x440f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x440b4] = 15

EsoDoom.AotBlocks[0x440e4] = function(S)
        -- 0x000440e4 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000440e8 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000440ec BEQ
        if S.R12 == S.R11 then S.pc = 0x44160 else S.pc = 0x440f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x440e4] = 3

EsoDoom.AotBlocks[0x440f0] = function(S)
        -- 0x000440f0 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000440f4 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x000440f8 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x000440fc ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00044100 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044104 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044108 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004410c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044110 SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00044114 ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00044118 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004411c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044120 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00044124 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044128 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004412c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044130 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044134 JAL
        S.pc = 0x4ba00
        return
end
EsoDoom.AotBlockInsnCounts[0x440f0] = 18

EsoDoom.AotBlocks[0x44150] = function(S)
        -- 0x00044150 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00044154 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00044158 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x440e4 else S.pc = 0x4415c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44150] = 3

EsoDoom.AotBlocks[0x4415c] = function(S)
        -- 0x0004415c JAL
        S.pc = 0x44070
        return
end
EsoDoom.AotBlockInsnCounts[0x4415c] = 1

EsoDoom.AotBlocks[0x44160] = function(S)
        -- 0x00044160 LUI
        S.R17 = 0x4cc000
        -- 0x00044164 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00044168 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004416c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044170 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00044174 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00044178 JAL
        S.R1 = 0x4417c
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x44160] = 7

EsoDoom.AotBlocks[0x4417c] = function(S)
        -- 0x0004417c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044180 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044184 LUI
        S.R17 = 0x4cc000
        -- 0x00044188 ADD
        S.R12 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0004418c ADD
        S.R11 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044190 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00044194 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00044198 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x0004419c JAL
        S.R1 = 0x441a0
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x4417c] = 9

EsoDoom.AotBlocks[0x441a0] = function(S)
        -- 0x000441a0 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x000441a4 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x000441a8 JAL
        S.pc = 0x440f0
        return
end
EsoDoom.AotBlockInsnCounts[0x441a0] = 3

EsoDoom.AotBlocks[0x441ac] = function(S)
        -- 0x000441ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000441b0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000441b4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000441b8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000441bc SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x000441c0 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x000441c4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000441c8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000441cc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000441d0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000441d4 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000441d8 ADDI
        S.R18 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000441dc ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000441e0 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000441e4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x441f4 else S.pc = 0x441e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x441ac] = 15

EsoDoom.AotBlocks[0x441e8] = function(S)
        -- 0x000441e8 ADD
        S.R15 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000441ec ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000441f0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44268 else S.pc = 0x441f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x441e8] = 3

EsoDoom.AotBlocks[0x441f4] = function(S)
        -- 0x000441f4 LUI
        S.R10 = 0x6a000
        -- 0x000441f8 ADDI
        S.R10 = BitAnd((S.R10 + (472)), 0xFFFFFFFF)
        -- 0x000441fc JAL
        S.R1 = 0x44200
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x441f4] = 3

EsoDoom.AotBlocks[0x44200] = function(S)
        -- 0x00044200 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044204 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00044208 BEQ
        if S.R9 == S.R14 then S.pc = 0x44280 else S.pc = 0x4420c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44200] = 3

EsoDoom.AotBlocks[0x4420c] = function(S)
        -- 0x0004420c BEQ
        if S.R8 == S.R0 then S.pc = 0x44244 else S.pc = 0x44210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4420c] = 1

EsoDoom.AotBlocks[0x44210] = function(S)
        -- 0x00044210 SLLI
        S.R10 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x00044214 ADD
        S.R10 = BitAnd((S.R10 + S.R20), 0xFFFFFFFF)
        -- 0x00044218 SLLI
        S.R10 = BitAnd((S.R10 * 64), 0xFFFFFFFF)
        -- 0x0004421c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044220 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044224 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044228 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004422c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044230 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00044234 JAL
        S.R1 = 0x44238
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x44210] = 10

EsoDoom.AotBlocks[0x44224] = function(S)
        -- 0x00044224 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00044228 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004422c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044230 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00044234 JAL
        S.R1 = 0x44238
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x44224] = 5

EsoDoom.AotBlocks[0x44238] = function(S)
        -- 0x00044238 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x0004423c ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x00044240 BNE
        if S.R8 ~= S.R0 then S.pc = 0x44224 else S.pc = 0x44244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44238] = 3

EsoDoom.AotBlocks[0x44244] = function(S)
        -- 0x00044244 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044248 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004424c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044250 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044254 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044258 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004425c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44244] = 9

EsoDoom.AotBlocks[0x44268] = function(S)
        -- 0x00044268 ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0004426c ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00044270 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x441f4 else S.pc = 0x44274 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44268] = 3

EsoDoom.AotBlocks[0x44274] = function(S)
        -- 0x00044274 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00044278 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004427c BNE
        if S.R9 ~= S.R14 then S.pc = 0x4420c else S.pc = 0x44280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44274] = 3

EsoDoom.AotBlocks[0x44280] = function(S)
        -- 0x00044280 LUI
        S.R9 = 0x4cc000
        -- 0x00044284 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00044288 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004428c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044290 JAL
        S.R1 = 0x44294
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x44280] = 5

EsoDoom.AotBlocks[0x44294] = function(S)
        -- 0x00044294 ADD
        S.R12 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x00044298 ADD
        S.R11 = BitAnd((S.R21 + S.R19), 0xFFFFFFFF)
        -- 0x0004429c ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x000442a0 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000442a4 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000442a8 JAL
        S.R1 = 0x442ac
        S.pc = 0x1c300
        return
end
EsoDoom.AotBlockInsnCounts[0x44294] = 6

EsoDoom.AotBlocks[0x442ac] = function(S)
        -- 0x000442ac LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x000442b0 JAL
        S.pc = 0x4420c
        return
end
EsoDoom.AotBlockInsnCounts[0x442ac] = 2

EsoDoom.AotBlocks[0x442b4] = function(S)
        -- 0x000442b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442b4] = 1

EsoDoom.AotBlocks[0x442b8] = function(S)
        -- 0x000442b8 SW
        S.mem[(S.R3 + (552))] = S.R10
        -- 0x000442bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442b8] = 2

EsoDoom.AotBlocks[0x442c0] = function(S)
        -- 0x000442c0 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x000442c4 SW
        S.mem[(S.R3 + (552))] = S.R14
        -- 0x000442c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x442c0] = 3

EsoDoom.AotBlocks[0x442cc] = function(S)
        -- 0x000442cc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000442d0 ADDI
        S.R12 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x000442d4 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000442d8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000442dc ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000442e0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000442e4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000442e8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000442ec SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000442f0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000442f4 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000442f8 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000442fc JAL
        S.R1 = 0x44300
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x442cc] = 13

EsoDoom.AotBlocks[0x442fc] = function(S)
        -- 0x000442fc JAL
        S.R1 = 0x44300
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x442fc] = 1

EsoDoom.AotBlocks[0x44300] = function(S)
        -- 0x00044300 ADDI
        S.R12 = BitAnd((S.R0 + (85)), 0xFFFFFFFF)
        -- 0x00044304 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044308 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004430c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044310 JAL
        S.R1 = 0x44314
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x44300] = 5

EsoDoom.AotBlocks[0x44314] = function(S)
        -- 0x00044314 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044318 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004431c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044320 ADDI
        S.R10 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044324 JAL
        S.R1 = 0x44328
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x44314] = 5

EsoDoom.AotBlocks[0x44328] = function(S)
        -- 0x00044328 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004432c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044330 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044334 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044338 JAL
        S.R1 = 0x4433c
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x44328] = 5

EsoDoom.AotBlocks[0x4433c] = function(S)
        -- 0x0004433c ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044340 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044344 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044348 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004434c JAL
        S.R1 = 0x44350
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4433c] = 5

EsoDoom.AotBlocks[0x44350] = function(S)
        -- 0x00044350 ADDI
        S.R12 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00044354 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044358 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004435c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044360 JAL
        S.R1 = 0x44364
        S.pc = 0x4b7a4
        return
end
EsoDoom.AotBlockInsnCounts[0x44350] = 5

EsoDoom.AotBlocks[0x44364] = function(S)
        -- 0x00044364 LW
        S.R15 = S.mem[(S.R3 + (760))] or 0
        -- 0x00044368 BEQ
        if S.R15 == S.R0 then S.pc = 0x444fc else S.pc = 0x4436c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44364] = 2

EsoDoom.AotBlocks[0x4436c] = function(S)
        -- 0x0004436c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00044370 FLW
        S.fpu.flw(13, S.R3 + (-1828))
        -- 0x00044374 FLW
        S.fpu.flw(15, S.R3 + (-1348))
        -- 0x00044378 LUI
        S.R15 = 0x491000
        -- 0x0004437c FLD
        S.fpu.fld(14, S.R15 + (1168))
        -- 0x00044380 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 4)
        -- 0x00044384 OP_FP
        S.fpu.op_fp(15, 2, 15, 15, 16)
        -- 0x00044388 OP_FP
        S.fpu.op_fp(15, 0, 15, 0, 33)
        -- 0x0004438c OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x00044390 BNE
        if S.R15 ~= S.R0 then S.pc = 0x44520 else S.pc = 0x44394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4436c] = 10

EsoDoom.AotBlocks[0x44394] = function(S)
        -- 0x00044394 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00044398 LW
        S.R21 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004439c LUI
        S.R14 = 0x2000
        -- 0x000443a0 LUI
        S.R15 = 0x1000
        -- 0x000443a4 ADDI
        S.R15 = BitAnd((S.R15 + (894)), 0xFFFFFFFF)
        -- 0x000443a8 ADDI
        S.R14 = BitAnd((S.R14 + (-322)), 0xFFFFFFFF)
        -- 0x000443ac SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000443b0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000443b4 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000443b8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xff)
        -- 0x000443bc ADD
        S.R21 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x000443c0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000443c4 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000443c8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000443cc JAL
        S.R1 = 0x443d0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44394] = 15

EsoDoom.AotBlocks[0x443c0] = function(S)
        -- 0x000443c0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000443c4 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000443c8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000443cc JAL
        S.R1 = 0x443d0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x443c0] = 4

EsoDoom.AotBlocks[0x443d0] = function(S)
        -- 0x000443d0 ADDI
        S.R15 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x000443d4 BNE
        if S.R15 ~= S.R21 then S.pc = 0x443c0 else S.pc = 0x443d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x443d0] = 2

EsoDoom.AotBlocks[0x443d8] = function(S)
        -- 0x000443d8 LW
        S.R9 = S.mem[(S.R3 + (752))] or 0
        -- 0x000443dc LUI
        S.R10 = 0x1000
        -- 0x000443e0 ADDI
        S.R10 = BitAnd((S.R10 + (894)), 0xFFFFFFFF)
        -- 0x000443e4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x000443e8 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x000443ec ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x000443f0 JAL
        S.R1 = 0x443f4
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x443d8] = 7

EsoDoom.AotBlocks[0x443f4] = function(S)
        -- 0x000443f4 LUI
        S.R10 = 0x2000
        -- 0x000443f8 ADDI
        S.R10 = BitAnd((S.R10 + (-642)), 0xFFFFFFFF)
        -- 0x000443fc ANDI
        S.R11 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x00044400 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044404 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00044408 JAL
        S.R1 = 0x4440c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x443f4] = 6

EsoDoom.AotBlocks[0x4440c] = function(S)
        -- 0x0004440c LUI
        S.R14 = 0x1000
        -- 0x00044410 ADD
        S.R14 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00044414 LUI
        S.R21 = 0x2000
        -- 0x00044418 SB
        do local a = S.R14 + (1214)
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
        -- 0x0004441c SB
        do local a = S.R14 + (1534)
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
        -- 0x00044420 SB
        do local a = S.R14 + (1854)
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
        -- 0x00044424 ADD
        S.R15 = BitAnd((S.R9 + S.R21), 0xFFFFFFFF)
        -- 0x00044428 SB
        do local a = S.R15 + (-1922)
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
        -- 0x0004442c SB
        do local a = S.R15 + (-1602)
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
        -- 0x00044430 SB
        do local a = S.R15 + (-1282)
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
        -- 0x00044434 SB
        do local a = S.R15 + (-962)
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
        -- 0x00044438 LW
        S.R13 = S.mem[(S.R3 + (-1352))] or 0
        -- 0x0004443c SB
        do local a = S.R14 + (1333)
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
        -- 0x00044440 SB
        do local a = S.R14 + (1653)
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
        -- 0x00044444 SB
        do local a = S.R14 + (1973)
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
        -- 0x00044448 SB
        do local a = S.R15 + (-1803)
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
        -- 0x0004444c SB
        do local a = S.R15 + (-1483)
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
        -- 0x00044450 SB
        do local a = S.R15 + (-1163)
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
        -- 0x00044454 SB
        do local a = S.R15 + (-843)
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
        -- 0x00044458 BLT
        do local a = S.R18; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44474 else S.pc = 0x4445c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4440c] = 20

EsoDoom.AotBlocks[0x4445c] = function(S)
        -- 0x0004445c SUB
        S.R18 = BitAnd((S.R18 - S.R13), 0xFFFFFFFF)
        -- 0x00044460 OP_FP
        S.fpu.op_fp(15, 7, 18, 0, 104)
        -- 0x00044464 FLW
        S.fpu.flw(14, S.R3 + (-1348))
        -- 0x00044468 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 12)
        -- 0x0004446c OP_FP
        S.fpu.op_fp(18, 1, 15, 0, 96)
        -- 0x00044470 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00044474 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044478 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0004447c SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00044480 DIV
        do local a = S.R8; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R8 = r end
        -- 0x00044484 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x00044488 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004448c BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44494 else S.pc = 0x44490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4445c] = 13

EsoDoom.AotBlocks[0x44474] = function(S)
        -- 0x00044474 SLLI
        S.R8 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00044478 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0004447c SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00044480 DIV
        do local a = S.R8; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R8 = r end
        -- 0x00044484 ADDI
        S.R15 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x00044488 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004448c BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44494 else S.pc = 0x44490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44474] = 7

EsoDoom.AotBlocks[0x44490] = function(S)
        -- 0x00044490 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00044494 LUI
        S.R15 = 0x2000
        -- 0x00044498 ADDI
        S.R15 = BitAnd((S.R15 + (-1921)), 0xFFFFFFFF)
        -- 0x0004449c ANDI
        S.R11 = EsoDoom.BitAnd(S.R22, 0xff)
        -- 0x000444a0 ADD
        S.R10 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000444a4 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000444a8 JAL
        S.R1 = 0x444ac
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44490] = 7

EsoDoom.AotBlocks[0x44494] = function(S)
        -- 0x00044494 LUI
        S.R15 = 0x2000
        -- 0x00044498 ADDI
        S.R15 = BitAnd((S.R15 + (-1921)), 0xFFFFFFFF)
        -- 0x0004449c ANDI
        S.R11 = EsoDoom.BitAnd(S.R22, 0xff)
        -- 0x000444a0 ADD
        S.R10 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000444a4 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000444a8 JAL
        S.R1 = 0x444ac
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44494] = 6

EsoDoom.AotBlocks[0x444ac] = function(S)
        -- 0x000444ac ADDI
        S.R14 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x000444b0 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44528 else S.pc = 0x444b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x444ac] = 2

EsoDoom.AotBlocks[0x444b4] = function(S)
        -- 0x000444b4 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x444c4 else S.pc = 0x444b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x444b4] = 1

EsoDoom.AotBlocks[0x444b8] = function(S)
        -- 0x000444b8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000444bc ANDI
        S.R11 = EsoDoom.BitAnd(S.R23, 0xff)
        -- 0x000444c0 JAL
        S.R1 = 0x444c4
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x444b8] = 3

EsoDoom.AotBlocks[0x444c4] = function(S)
        -- 0x000444c4 LUI
        S.R15 = 0x1000
        -- 0x000444c8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000444cc LUI
        S.R14 = 0x2000
        -- 0x000444d0 SB
        do local a = S.R15 + (1254)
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
        -- 0x000444d4 SB
        do local a = S.R15 + (1574)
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
        -- 0x000444d8 SB
        do local a = S.R15 + (1894)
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
        -- 0x000444dc ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000444e0 SB
        do local a = S.R9 + (-1882)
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
        -- 0x000444e4 SB
        do local a = S.R9 + (-1562)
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
        -- 0x000444e8 SB
        do local a = S.R9 + (-1242)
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
        -- 0x000444ec SB
        do local a = S.R9 + (-922)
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
        -- 0x000444f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000444f4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000444f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000444fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044500 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044504 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044508 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004450c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044510 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044514 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044518 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004451c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444c4] = 23

EsoDoom.AotBlocks[0x444fc] = function(S)
        -- 0x000444fc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044500 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044504 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044508 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004450c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044510 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044514 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00044518 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004451c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x444fc] = 9

EsoDoom.AotBlocks[0x44520] = function(S)
        -- 0x00044520 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00044524 JAL
        S.pc = 0x444fc
        return
end
EsoDoom.AotBlockInsnCounts[0x44520] = 2

EsoDoom.AotBlocks[0x44528] = function(S)
        -- 0x00044528 ANDI
        S.R11 = EsoDoom.BitAnd(S.R23, 0xff)
        -- 0x0004452c ADDI
        S.R12 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00044530 JAL
        S.R1 = 0x44534
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44528] = 3

EsoDoom.AotBlocks[0x44534] = function(S)
        -- 0x00044534 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00044538 BEQ
        if S.R8 == S.R15 then S.pc = 0x444c4 else S.pc = 0x4453c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44534] = 2

EsoDoom.AotBlocks[0x4453c] = function(S)
        -- 0x0004453c LUI
        S.R10 = 0x2000
        -- 0x00044540 ADDI
        S.R10 = BitAnd((S.R10 + (-1882)), 0xFFFFFFFF)
        -- 0x00044544 ADDI
        S.R12 = BitAnd((S.R18 + (-40)), 0xFFFFFFFF)
        -- 0x00044548 ANDI
        S.R11 = EsoDoom.BitAnd(S.R24, 0xff)
        -- 0x0004454c ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00044550 JAL
        S.R1 = 0x44554
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4453c] = 6

EsoDoom.AotBlocks[0x44554] = function(S)
        -- 0x00044554 JAL
        S.pc = 0x444c4
        return
end
EsoDoom.AotBlockInsnCounts[0x44554] = 1

EsoDoom.AotBlocks[0x44558] = function(S)
        -- 0x00044558 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004455c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00044560 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044564 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00044568 LUI
        S.R9 = 0x7c000
        -- 0x0004456c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044570 ADDI
        S.R9 = BitAnd((S.R9 + (-940)), 0xFFFFFFFF)
        -- 0x00044574 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00044578 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004457c ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00044580 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044584 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4465c else S.pc = 0x44588 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44558] = 12

EsoDoom.AotBlocks[0x44588] = function(S)
        -- 0x00044588 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0004458c LUI
        S.R22 = 0x7c000
        -- 0x00044590 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00044594 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00044598 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004459c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000445a0 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000445a4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000445a8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000445ac ADDI
        S.R22 = BitAnd((S.R22 + (-956)), 0xFFFFFFFF)
        -- 0x000445b0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000445b4 ADDI
        S.R23 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000445b8 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000445bc ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000445c0 JAL
        S.pc = 0x445e0
        return
end
EsoDoom.AotBlockInsnCounts[0x44588] = 15

EsoDoom.AotBlocks[0x445c4] = function(S)
        -- 0x000445c4 BEQ
        if S.R15 == S.R18 then S.pc = 0x44670 else S.pc = 0x445c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x445c4] = 1

EsoDoom.AotBlocks[0x445c8] = function(S)
        -- 0x000445c8 BNE
        if S.R15 ~= S.R19 then S.pc = 0x445d8 else S.pc = 0x445cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x445c8] = 1

EsoDoom.AotBlocks[0x445cc] = function(S)
        -- 0x000445cc LW
        S.R15 = S.mem[(S.R3 + (680))] or 0
        -- 0x000445d0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000445d4 SW
        S.mem[(S.R8 + (40))] = S.R15
        -- 0x000445d8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000445dc BGE
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4463c else S.pc = 0x445e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x445cc] = 5

EsoDoom.AotBlocks[0x445d8] = function(S)
        -- 0x000445d8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000445dc BGE
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4463c else S.pc = 0x445e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x445d8] = 2

EsoDoom.AotBlocks[0x445e0] = function(S)
        -- 0x000445e0 ADD
        S.R14 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000445e4 LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x000445e8 SLLI
        S.R15 = BitAnd((S.R20 * 8), 0xFFFFFFFF)
        -- 0x000445ec SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x000445f0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000445f4 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000445f8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000445fc SW
        S.mem[(S.R8 + (48))] = S.R23
        -- 0x00044600 BNE
        if S.R15 ~= S.R0 then S.pc = 0x445c4 else S.pc = 0x44604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x445e0] = 9

EsoDoom.AotBlocks[0x44604] = function(S)
        -- 0x00044604 LW
        S.R21 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044608 JAL
        S.R1 = 0x4460c
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x44604] = 2

EsoDoom.AotBlocks[0x4460c] = function(S)
        -- 0x0004460c LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00044610 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00044614 REM
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R10 = r end
        -- 0x00044618 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004461c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00044620 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044624 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044628 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0004462c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044630 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044634 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00044638 BLT
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x445e0 else S.pc = 0x4463c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4460c] = 12

EsoDoom.AotBlocks[0x44614] = function(S)
        -- 0x00044614 REM
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R10 = r end
        -- 0x00044618 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004461c ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00044620 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044624 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044628 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0004462c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044630 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00044634 SW
        S.mem[(S.R8 + (40))] = S.R10
        -- 0x00044638 BLT
        do local a = S.R20; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x445e0 else S.pc = 0x4463c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44614] = 10

EsoDoom.AotBlocks[0x4463c] = function(S)
        -- 0x0004463c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044640 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044644 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044648 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004464c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00044650 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00044654 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044658 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004465c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044660 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044664 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044668 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004466c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4463c] = 13

EsoDoom.AotBlocks[0x4465c] = function(S)
        -- 0x0004465c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044660 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044664 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00044668 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004466c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4465c] = 5

EsoDoom.AotBlocks[0x44670] = function(S)
        -- 0x00044670 LW
        S.R21 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044674 LW
        S.R15 = S.mem[(S.R8 + (24))] or 0
        -- 0x00044678 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0004467c ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00044680 JAL
        S.R1 = 0x44684
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x44670] = 5

EsoDoom.AotBlocks[0x44684] = function(S)
        -- 0x00044684 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x00044688 JAL
        S.pc = 0x44614
        return
end
EsoDoom.AotBlockInsnCounts[0x44684] = 2

EsoDoom.AotBlocks[0x4468c] = function(S)
        -- 0x0004468c LW
        S.R30 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044690 LUI
        S.R29 = 0x7c000
        -- 0x00044694 ADDI
        S.R29 = BitAnd((S.R29 + (-940)), 0xFFFFFFFF)
        -- 0x00044698 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x0004469c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000446a0 ADD
        S.R15 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x000446a4 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x000446a8 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x447e4 else S.pc = 0x446ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4468c] = 8

EsoDoom.AotBlocks[0x446ac] = function(S)
        -- 0x000446ac LUI
        S.R6 = 0x7c000
        -- 0x000446b0 ADDI
        S.R6 = BitAnd((S.R6 + (-956)), 0xFFFFFFFF)
        -- 0x000446b4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000446b8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000446bc ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000446c0 ADDI
        S.R5 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000446c4 JAL
        S.pc = 0x446d4
        return
end
EsoDoom.AotBlockInsnCounts[0x446ac] = 7

EsoDoom.AotBlocks[0x446c8] = function(S)
        -- 0x000446c8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000446cc ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x000446d0 BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x447e8 else S.pc = 0x446d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x446c8] = 3

EsoDoom.AotBlocks[0x446d4] = function(S)
        -- 0x000446d4 ADD
        S.R15 = BitAnd((S.R6 + S.R10), 0xFFFFFFFF)
        -- 0x000446d8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000446dc LW
        S.R13 = S.mem[(S.R3 + (680))] or 0
        -- 0x000446e0 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000446e4 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x000446e8 BNE
        if S.R14 ~= S.R13 then S.pc = 0x446c8 else S.pc = 0x446ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x446d4] = 6

EsoDoom.AotBlocks[0x446ec] = function(S)
        -- 0x000446ec ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000446f0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000446f4 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x000446f8 BEQ
        if S.R17 == S.R31 then S.pc = 0x447c0 else S.pc = 0x446fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x446ec] = 4

EsoDoom.AotBlocks[0x446f4] = function(S)
        -- 0x000446f4 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x000446f8 BEQ
        if S.R17 == S.R31 then S.pc = 0x447c0 else S.pc = 0x446fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x446f4] = 2

EsoDoom.AotBlocks[0x446fc] = function(S)
        -- 0x000446fc BEQ
        if S.R17 == S.R5 then S.pc = 0x44774 else S.pc = 0x44700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x446fc] = 1

EsoDoom.AotBlocks[0x44700] = function(S)
        -- 0x00044700 BNE
        if S.R17 ~= S.R0 then S.pc = 0x44738 else S.pc = 0x44704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44700] = 1

EsoDoom.AotBlocks[0x44704] = function(S)
        -- 0x00044704 LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x00044708 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004470c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00044710 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44718 else S.pc = 0x44714 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44704] = 4

EsoDoom.AotBlocks[0x44714] = function(S)
        -- 0x00044714 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044718 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x0004471c LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x00044720 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00044724 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00044728 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x0004472c LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x00044730 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00044734 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x00044738 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004473c ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x00044740 BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44768 else S.pc = 0x44744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44714] = 12

EsoDoom.AotBlocks[0x44718] = function(S)
        -- 0x00044718 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x0004471c LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x00044720 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00044724 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00044728 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x0004472c LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x00044730 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00044734 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x00044738 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004473c ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x00044740 BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44768 else S.pc = 0x44744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44718] = 11

EsoDoom.AotBlocks[0x44738] = function(S)
        -- 0x00044738 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004473c ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x00044740 BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44768 else S.pc = 0x44744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44738] = 3

EsoDoom.AotBlocks[0x44744] = function(S)
        -- 0x00044744 ADD
        S.R15 = BitAnd((S.R6 + S.R10), 0xFFFFFFFF)
        -- 0x00044748 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004474c LW
        S.R13 = S.mem[(S.R3 + (680))] or 0
        -- 0x00044750 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00044754 LW
        S.R14 = S.mem[(S.R15 + (40))] or 0
        -- 0x00044758 BEQ
        if S.R14 == S.R13 then S.pc = 0x446f4 else S.pc = 0x4475c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44744] = 6

EsoDoom.AotBlocks[0x4475c] = function(S)
        -- 0x0004475c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00044760 ADDI
        S.R11 = BitAnd((S.R11 + (56)), 0xFFFFFFFF)
        -- 0x00044764 BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44744 else S.pc = 0x44768 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4475c] = 3

EsoDoom.AotBlocks[0x44768] = function(S)
        -- 0x00044768 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004476c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00044770 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44768] = 3

EsoDoom.AotBlocks[0x44774] = function(S)
        -- 0x00044774 LW
        S.R14 = S.mem[(S.R3 + (696))] or 0
        -- 0x00044778 BEQ
        if S.R14 == S.R0 then S.pc = 0x447ec else S.pc = 0x4477c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44774] = 2

EsoDoom.AotBlocks[0x4477c] = function(S)
        -- 0x0004477c LW
        S.R17 = S.mem[(S.R30 + (12))] or 0
        -- 0x00044780 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00044784 BNE
        if S.R17 ~= S.R14 then S.pc = 0x44738 else S.pc = 0x44788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4477c] = 3

EsoDoom.AotBlocks[0x44788] = function(S)
        -- 0x00044788 LW
        S.R10 = S.mem[(S.R15 + (48))] or 0
        -- 0x0004478c LW
        S.R16 = S.mem[(S.R15 + (8))] or 0
        -- 0x00044790 ADDI
        S.R14 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00044794 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4479c else S.pc = 0x44798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44788] = 4

EsoDoom.AotBlocks[0x44798] = function(S)
        -- 0x00044798 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004479c SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x000447a0 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x000447a4 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000447a8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000447ac ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x000447b0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000447b4 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x000447b8 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x000447bc JAL
        S.pc = 0x44738
        return
end
EsoDoom.AotBlockInsnCounts[0x44798] = 10

EsoDoom.AotBlocks[0x4479c] = function(S)
        -- 0x0004479c SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x000447a0 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x000447a4 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000447a8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000447ac ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x000447b0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000447b4 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x000447b8 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x000447bc JAL
        S.pc = 0x44738
        return
end
EsoDoom.AotBlockInsnCounts[0x4479c] = 9

EsoDoom.AotBlocks[0x447c0] = function(S)
        -- 0x000447c0 LW
        S.R13 = S.mem[(S.R15 + (48))] or 0
        -- 0x000447c4 LW
        S.R17 = S.mem[(S.R15 + (8))] or 0
        -- 0x000447c8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000447cc SW
        S.mem[(S.R15 + (48))] = S.R13
        -- 0x000447d0 BEQ
        if S.R13 == S.R17 then S.pc = 0x44804 else S.pc = 0x447d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x447c0] = 5

EsoDoom.AotBlocks[0x447d4] = function(S)
        -- 0x000447d4 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x000447d8 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000447dc SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x000447e0 JAL
        S.pc = 0x44738
        return
end
EsoDoom.AotBlockInsnCounts[0x447d4] = 4

EsoDoom.AotBlocks[0x447e4] = function(S)
        -- 0x000447e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x447e4] = 1

EsoDoom.AotBlocks[0x447e8] = function(S)
        -- 0x000447e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x447e8] = 1

EsoDoom.AotBlocks[0x447ec] = function(S)
        -- 0x000447ec ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000447f0 BEQ
        if S.R12 == S.R14 then S.pc = 0x44738 else S.pc = 0x447f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x447ec] = 2

EsoDoom.AotBlocks[0x447f4] = function(S)
        -- 0x000447f4 LW
        S.R17 = S.mem[(S.R30 + (12))] or 0
        -- 0x000447f8 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x000447fc BNE
        if S.R17 ~= S.R14 then S.pc = 0x44738 else S.pc = 0x44800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x447f4] = 3

EsoDoom.AotBlocks[0x44800] = function(S)
        -- 0x00044800 JAL
        S.pc = 0x44788
        return
end
EsoDoom.AotBlockInsnCounts[0x44800] = 1

EsoDoom.AotBlocks[0x44804] = function(S)
        -- 0x00044804 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x00044808 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004480c SW
        S.mem[(S.R15 + (48))] = S.R10
        -- 0x00044810 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00044814 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00044818 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004481c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00044820 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00044824 JAL
        S.R1 = 0x44828
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x44804] = 9

EsoDoom.AotBlocks[0x44828] = function(S)
        -- 0x00044828 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004482c LW
        S.R30 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044830 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00044834 LUI
        S.R14 = 0x7c000
        -- 0x00044838 ADDI
        S.R29 = BitAnd((S.R14 + (-940)), 0xFFFFFFFF)
        -- 0x0004483c REM
        do local a = S.R10; local b = S.R13; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R13 = r end
        -- 0x00044840 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00044844 LW
        S.R10 = S.mem[(S.R30 + (0))] or 0
        -- 0x00044848 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004484c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00044850 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00044854 ADD
        S.R16 = BitAnd((S.R29 + S.R10), 0xFFFFFFFF)
        -- 0x00044858 LW
        S.R16 = S.mem[(S.R16 + (0))] or 0
        -- 0x0004485c ADDI
        S.R31 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044860 ADDI
        S.R5 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044864 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00044868 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x0004486c LUI
        S.R15 = 0x7c000
        -- 0x00044870 ADDI
        S.R6 = BitAnd((S.R15 + (-956)), 0xFFFFFFFF)
        -- 0x00044874 JAL
        S.pc = 0x44738
        return
end
EsoDoom.AotBlockInsnCounts[0x44828] = 20

EsoDoom.AotBlocks[0x44878] = function(S)
        -- 0x00044878 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0004487c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00044880 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00044884 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00044888 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0004488c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00044890 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00044894 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00044898 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0004489c SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x000448a0 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x000448a4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000448a8 BEQ
        if S.R14 == S.R15 then S.pc = 0x44dd8 else S.pc = 0x448ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x44878] = 13

EsoDoom.AotBlocks[0x448ac] = function(S)
        -- 0x000448ac LUI
        S.R22 = 0x6a000
        -- 0x000448b0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x000448b4 ADDI
        S.R22 = BitAnd((S.R22 + (508)), 0xFFFFFFFF)
        -- 0x000448b8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000448bc ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000448c0 ADDI
        S.R23 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000448c4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000448c8 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000448cc ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000448d0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000448d4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000448d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448dc JAL
        S.R1 = 0x448e0
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x448ac] = 13

EsoDoom.AotBlocks[0x448c4] = function(S)
        -- 0x000448c4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000448c8 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000448cc ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000448d0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000448d4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000448d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448dc JAL
        S.R1 = 0x448e0
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x448c4] = 7

EsoDoom.AotBlocks[0x448e0] = function(S)
        -- 0x000448e0 LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x000448e4 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000448e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000448ec ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000448f0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000448f4 JAL
        S.R1 = 0x448f8
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x448e0] = 6

EsoDoom.AotBlocks[0x448f8] = function(S)
        -- 0x000448f8 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x000448fc BNE
        if S.R9 ~= S.R23 then S.pc = 0x448c4 else S.pc = 0x44900 end
        return
end
EsoDoom.AotBlockInsnCounts[0x448f8] = 2

EsoDoom.AotBlocks[0x44900] = function(S)
        -- 0x00044900 LUI
        S.R10 = 0x6a000
        -- 0x00044904 ADDI
        S.R10 = BitAnd((S.R10 + (520)), 0xFFFFFFFF)
        -- 0x00044908 JAL
        S.R1 = 0x4490c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44900] = 3

EsoDoom.AotBlocks[0x4490c] = function(S)
        -- 0x0004490c LUI
        S.R10 = 0x6a000
        -- 0x00044910 ADDI
        S.R10 = BitAnd((S.R10 + (528)), 0xFFFFFFFF)
        -- 0x00044914 LUI
        S.R9 = 0x4cc000
        -- 0x00044918 SW
        S.mem[(S.R9 + (-1596))] = S.R0
        -- 0x0004491c JAL
        S.R1 = 0x44920
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x4490c] = 5

EsoDoom.AotBlocks[0x44920] = function(S)
        -- 0x00044920 LUI
        S.R10 = 0x6a000
        -- 0x00044924 ADDI
        S.R9 = BitAnd((S.R9 + (-1596)), 0xFFFFFFFF)
        -- 0x00044928 ADDI
        S.R10 = BitAnd((S.R10 + (536)), 0xFFFFFFFF)
        -- 0x0004492c SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x00044930 JAL
        S.R1 = 0x44934
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44920] = 5

EsoDoom.AotBlocks[0x44934] = function(S)
        -- 0x00044934 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044938 SW
        S.mem[(S.R3 + (656))] = S.R0
        -- 0x0004493c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044940 ADDI
        S.R25 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044944 BLT
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44ac8 else S.pc = 0x44948 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44934] = 5

EsoDoom.AotBlocks[0x44948] = function(S)
        -- 0x00044948 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0004494c LUI
        S.R24 = 0x7c000
        -- 0x00044950 ADDI
        S.R24 = BitAnd((S.R24 + (-940)), 0xFFFFFFFF)
        -- 0x00044954 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044958 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x0004495c LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044960 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44ac4 else S.pc = 0x44964 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44948] = 7

EsoDoom.AotBlocks[0x44964] = function(S)
        -- 0x00044964 LUI
        S.R23 = 0x7c000
        -- 0x00044968 LUI
        S.R21 = 0x6a000
        -- 0x0004496c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00044970 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00044974 ADDI
        S.R23 = BitAnd((S.R23 + (-956)), 0xFFFFFFFF)
        -- 0x00044978 ADDI
        S.R21 = BitAnd((S.R21 + (544)), 0xFFFFFFFF)
        -- 0x0004497c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044980 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044984 ADDI
        S.R26 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044988 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004498c JAL
        S.pc = 0x44a74
        return
end
EsoDoom.AotBlockInsnCounts[0x44964] = 11

EsoDoom.AotBlocks[0x44990] = function(S)
        -- 0x00044990 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044994 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044998 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004499c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000449a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000449a4 JAL
        S.R1 = 0x449a8
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44990] = 6

EsoDoom.AotBlocks[0x449a8] = function(S)
        -- 0x000449a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000449ac JAL
        S.R1 = 0x449b0
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x449a8] = 2

EsoDoom.AotBlocks[0x449b0] = function(S)
        -- 0x000449b0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000449b4 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000449b8 SW
        S.mem[(S.R9 + (28))] = S.R0
        -- 0x000449bc LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000449c0 BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x449c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x449b0] = 5

EsoDoom.AotBlocks[0x449c4] = function(S)
        -- 0x000449c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000449c8 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000449cc ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000449d0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000449d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000449d8 JAL
        S.R1 = 0x449dc
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x449c4] = 6

EsoDoom.AotBlocks[0x449dc] = function(S)
        -- 0x000449dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000449e0 JAL
        S.R1 = 0x449e4
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x449dc] = 2

EsoDoom.AotBlocks[0x449e4] = function(S)
        -- 0x000449e4 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000449e8 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000449ec SW
        S.mem[(S.R9 + (32))] = S.R0
        -- 0x000449f0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000449f4 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x449f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x449e4] = 5

EsoDoom.AotBlocks[0x449f8] = function(S)
        -- 0x000449f8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000449fc ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044a00 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044a04 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044a08 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a0c JAL
        S.R1 = 0x44a10
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x449f8] = 6

EsoDoom.AotBlocks[0x44a10] = function(S)
        -- 0x00044a10 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a14 JAL
        S.R1 = 0x44a18
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44a10] = 2

EsoDoom.AotBlocks[0x44a18] = function(S)
        -- 0x00044a18 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044a1c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044a20 SW
        S.mem[(S.R9 + (36))] = S.R0
        -- 0x00044a24 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044a28 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044a2c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x44a30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a18] = 6

EsoDoom.AotBlocks[0x44a30] = function(S)
        -- 0x00044a30 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00044a34 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044a38 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044a3c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044a40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a44 JAL
        S.R1 = 0x44a48
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44a30] = 6

EsoDoom.AotBlocks[0x44a48] = function(S)
        -- 0x00044a48 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044a4c JAL
        S.R1 = 0x44a50
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44a48] = 2

EsoDoom.AotBlocks[0x44a50] = function(S)
        -- 0x00044a50 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044a54 SW
        S.mem[(S.R9 + (40))] = S.R0
        -- 0x00044a58 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044a5c SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044a60 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044a64 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044a68 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044a6c ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x00044a70 BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44e30 else S.pc = 0x44a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a50] = 9

EsoDoom.AotBlocks[0x44a5c] = function(S)
        -- 0x00044a5c SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044a60 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044a64 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044a68 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044a6c ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x00044a70 BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44e30 else S.pc = 0x44a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a5c] = 6

EsoDoom.AotBlocks[0x44a68] = function(S)
        -- 0x00044a68 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00044a6c ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x00044a70 BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44e30 else S.pc = 0x44a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a68] = 3

EsoDoom.AotBlocks[0x44a74] = function(S)
        -- 0x00044a74 ADD
        S.R14 = BitAnd((S.R23 + S.R12), 0xFFFFFFFF)
        -- 0x00044a78 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044a7c ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x00044a80 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044a84 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a68 else S.pc = 0x44a88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a74] = 5

EsoDoom.AotBlocks[0x44a88] = function(S)
        -- 0x00044a88 BNE
        if S.R27 ~= S.R26 then S.pc = 0x44990 else S.pc = 0x44a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a88] = 1

EsoDoom.AotBlocks[0x44a8c] = function(S)
        -- 0x00044a8c BNE
        if S.R13 ~= S.R22 then S.pc = 0x44d14 else S.pc = 0x44a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a8c] = 1

EsoDoom.AotBlocks[0x44a90] = function(S)
        -- 0x00044a90 LUI
        S.R12 = 0x491000
        -- 0x00044a94 LW
        S.R13 = S.mem[(S.R12 + (-1376))] or 0
        -- 0x00044a98 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x00044a9c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044aa0 BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x44aa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a90] = 5

EsoDoom.AotBlocks[0x44a9c] = function(S)
        -- 0x00044a9c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044aa0 BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x44aa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44a9c] = 2

EsoDoom.AotBlocks[0x44aa4] = function(S)
        -- 0x00044aa4 BNE
        if S.R13 ~= S.R22 then S.pc = 0x44d44 else S.pc = 0x44aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44aa4] = 1

EsoDoom.AotBlocks[0x44aa8] = function(S)
        -- 0x00044aa8 LUI
        S.R12 = 0x491000
        -- 0x00044aac ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x00044ab0 LW
        S.R10 = S.mem[(S.R12 + (256))] or 0
        -- 0x00044ab4 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044ab8 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00044abc BNE
        if S.R14 ~= S.R11 then S.pc = 0x44e70 else S.pc = 0x44ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44aa8] = 6

EsoDoom.AotBlocks[0x44ac0] = function(S)
        -- 0x00044ac0 JAL
        S.pc = 0x44a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x44ac0] = 1

EsoDoom.AotBlocks[0x44ac4] = function(S)
        -- 0x00044ac4 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044ac8 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044acc LUI
        S.R10 = 0x6a000
        -- 0x00044ad0 ADDI
        S.R10 = BitAnd((S.R10 + (488)), 0xFFFFFFFF)
        -- 0x00044ad4 JAL
        S.R1 = 0x44ad8
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44ac4] = 5

EsoDoom.AotBlocks[0x44ac8] = function(S)
        -- 0x00044ac8 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044acc LUI
        S.R10 = 0x6a000
        -- 0x00044ad0 ADDI
        S.R10 = BitAnd((S.R10 + (488)), 0xFFFFFFFF)
        -- 0x00044ad4 JAL
        S.R1 = 0x44ad8
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44ac8] = 4

EsoDoom.AotBlocks[0x44acc] = function(S)
        -- 0x00044acc LUI
        S.R10 = 0x6a000
        -- 0x00044ad0 ADDI
        S.R10 = BitAnd((S.R10 + (488)), 0xFFFFFFFF)
        -- 0x00044ad4 JAL
        S.R1 = 0x44ad8
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44acc] = 3

EsoDoom.AotBlocks[0x44ad8] = function(S)
        -- 0x00044ad8 LUI
        S.R18 = 0x4cc000
        -- 0x00044adc LUI
        S.R19 = 0x6a000
        -- 0x00044ae0 SW
        S.mem[(S.R3 + (644))] = S.R0
        -- 0x00044ae4 ADDI
        S.R18 = BitAnd((S.R18 + (-1636)), 0xFFFFFFFF)
        -- 0x00044ae8 ADDI
        S.R19 = BitAnd((S.R19 + (560)), 0xFFFFFFFF)
        -- 0x00044aec ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044af0 ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00044af4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044af8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044afc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044b00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044b04 JAL
        S.R1 = 0x44b08
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44ad8] = 12

EsoDoom.AotBlocks[0x44af4] = function(S)
        -- 0x00044af4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044af8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044afc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044b00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044b04 JAL
        S.R1 = 0x44b08
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44af4] = 5

EsoDoom.AotBlocks[0x44b08] = function(S)
        -- 0x00044b08 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044b0c JAL
        S.R1 = 0x44b10
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b08] = 2

EsoDoom.AotBlocks[0x44b10] = function(S)
        -- 0x00044b10 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044b14 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044b18 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00044b1c BNE
        if S.R9 ~= S.R21 then S.pc = 0x44af4 else S.pc = 0x44b20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44b10] = 4

EsoDoom.AotBlocks[0x44b20] = function(S)
        -- 0x00044b20 LUI
        S.R10 = 0x6a000
        -- 0x00044b24 ADDI
        S.R10 = BitAnd((S.R10 + (568)), 0xFFFFFFFF)
        -- 0x00044b28 JAL
        S.R1 = 0x44b2c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b20] = 3

EsoDoom.AotBlocks[0x44b2c] = function(S)
        -- 0x00044b2c LUI
        S.R10 = 0x6a000
        -- 0x00044b30 ADDI
        S.R10 = BitAnd((S.R10 + (576)), 0xFFFFFFFF)
        -- 0x00044b34 SW
        S.mem[(S.R3 + (652))] = S.R0
        -- 0x00044b38 JAL
        S.R1 = 0x44b3c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b2c] = 4

EsoDoom.AotBlocks[0x44b3c] = function(S)
        -- 0x00044b3c LUI
        S.R10 = 0x6a000
        -- 0x00044b40 ADDI
        S.R10 = BitAnd((S.R10 + (580)), 0xFFFFFFFF)
        -- 0x00044b44 SW
        S.mem[(S.R3 + (640))] = S.R0
        -- 0x00044b48 JAL
        S.R1 = 0x44b4c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b3c] = 4

EsoDoom.AotBlocks[0x44b4c] = function(S)
        -- 0x00044b4c LUI
        S.R10 = 0x6a000
        -- 0x00044b50 ADDI
        S.R10 = BitAnd((S.R10 + (588)), 0xFFFFFFFF)
        -- 0x00044b54 SW
        S.mem[(S.R3 + (636))] = S.R0
        -- 0x00044b58 JAL
        S.R1 = 0x44b5c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b4c] = 4

EsoDoom.AotBlocks[0x44b5c] = function(S)
        -- 0x00044b5c LUI
        S.R10 = 0x6a000
        -- 0x00044b60 ADDI
        S.R10 = BitAnd((S.R10 + (596)), 0xFFFFFFFF)
        -- 0x00044b64 SW
        S.mem[(S.R3 + (628))] = S.R0
        -- 0x00044b68 JAL
        S.R1 = 0x44b6c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b5c] = 4

EsoDoom.AotBlocks[0x44b6c] = function(S)
        -- 0x00044b6c LUI
        S.R10 = 0x6a000
        -- 0x00044b70 ADDI
        S.R10 = BitAnd((S.R10 + (604)), 0xFFFFFFFF)
        -- 0x00044b74 SW
        S.mem[(S.R3 + (624))] = S.R0
        -- 0x00044b78 LUI
        S.R9 = 0x6a000
        -- 0x00044b7c JAL
        S.R1 = 0x44b80
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44b6c] = 5

EsoDoom.AotBlocks[0x44b80] = function(S)
        -- 0x00044b80 ADDI
        S.R10 = BitAnd((S.R9 + (612)), 0xFFFFFFFF)
        -- 0x00044b84 SW
        S.mem[(S.R3 + (632))] = S.R0
        -- 0x00044b88 JAL
        S.R1 = 0x44b8c
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x44b80] = 3

EsoDoom.AotBlocks[0x44b8c] = function(S)
        -- 0x00044b8c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44ba0 else S.pc = 0x44b90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44b8c] = 1

EsoDoom.AotBlocks[0x44b90] = function(S)
        -- 0x00044b90 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00044b94 BEQ
        if S.R15 == S.R0 then S.pc = 0x44ba0 else S.pc = 0x44b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44b90] = 2

EsoDoom.AotBlocks[0x44b98] = function(S)
        -- 0x00044b98 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00044b9c BEQ
        if S.R15 == S.R0 then S.pc = 0x44e5c else S.pc = 0x44ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44b98] = 2

EsoDoom.AotBlocks[0x44ba0] = function(S)
        -- 0x00044ba0 LUI
        S.R10 = 0x6a000
        -- 0x00044ba4 ADDI
        S.R10 = BitAnd((S.R10 + (620)), 0xFFFFFFFF)
        -- 0x00044ba8 JAL
        S.R1 = 0x44bac
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44ba0] = 3

EsoDoom.AotBlocks[0x44bac] = function(S)
        -- 0x00044bac LUI
        S.R10 = 0x6a000
        -- 0x00044bb0 ADDI
        S.R10 = BitAnd((S.R10 + (628)), 0xFFFFFFFF)
        -- 0x00044bb4 SW
        S.mem[(S.R3 + (620))] = S.R0
        -- 0x00044bb8 JAL
        S.R1 = 0x44bbc
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44bac] = 4

EsoDoom.AotBlocks[0x44bbc] = function(S)
        -- 0x00044bbc LUI
        S.R10 = 0x6a000
        -- 0x00044bc0 ADDI
        S.R10 = BitAnd((S.R10 + (636)), 0xFFFFFFFF)
        -- 0x00044bc4 SW
        S.mem[(S.R3 + (616))] = S.R0
        -- 0x00044bc8 JAL
        S.R1 = 0x44bcc
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44bbc] = 4

EsoDoom.AotBlocks[0x44bcc] = function(S)
        -- 0x00044bcc LUI
        S.R10 = 0x6a000
        -- 0x00044bd0 ADDI
        S.R10 = BitAnd((S.R10 + (644)), 0xFFFFFFFF)
        -- 0x00044bd4 SW
        S.mem[(S.R3 + (648))] = S.R0
        -- 0x00044bd8 JAL
        S.R1 = 0x44bdc
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44bcc] = 4

EsoDoom.AotBlocks[0x44bdc] = function(S)
        -- 0x00044bdc LUI
        S.R10 = 0x6a000
        -- 0x00044be0 ADDI
        S.R10 = BitAnd((S.R10 + (652)), 0xFFFFFFFF)
        -- 0x00044be4 SW
        S.mem[(S.R3 + (612))] = S.R0
        -- 0x00044be8 JAL
        S.R1 = 0x44bec
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44bdc] = 4

EsoDoom.AotBlocks[0x44bec] = function(S)
        -- 0x00044bec LUI
        S.R10 = 0x6a000
        -- 0x00044bf0 ADDI
        S.R10 = BitAnd((S.R10 + (660)), 0xFFFFFFFF)
        -- 0x00044bf4 SW
        S.mem[(S.R3 + (604))] = S.R0
        -- 0x00044bf8 JAL
        S.R1 = 0x44bfc
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44bec] = 4

EsoDoom.AotBlocks[0x44bfc] = function(S)
        -- 0x00044bfc LUI
        S.R10 = 0x6a000
        -- 0x00044c00 ADDI
        S.R10 = BitAnd((S.R10 + (668)), 0xFFFFFFFF)
        -- 0x00044c04 SW
        S.mem[(S.R3 + (608))] = S.R0
        -- 0x00044c08 JAL
        S.R1 = 0x44c0c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44bfc] = 4

EsoDoom.AotBlocks[0x44c0c] = function(S)
        -- 0x00044c0c LUI
        S.R10 = 0x6a000
        -- 0x00044c10 ADDI
        S.R10 = BitAnd((S.R10 + (676)), 0xFFFFFFFF)
        -- 0x00044c14 SW
        S.mem[(S.R3 + (600))] = S.R0
        -- 0x00044c18 JAL
        S.R1 = 0x44c1c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44c0c] = 4

EsoDoom.AotBlocks[0x44c1c] = function(S)
        -- 0x00044c1c LUI
        S.R10 = 0x6a000
        -- 0x00044c20 ADDI
        S.R10 = BitAnd((S.R10 + (684)), 0xFFFFFFFF)
        -- 0x00044c24 SW
        S.mem[(S.R3 + (596))] = S.R0
        -- 0x00044c28 JAL
        S.R1 = 0x44c2c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44c1c] = 4

EsoDoom.AotBlocks[0x44c2c] = function(S)
        -- 0x00044c2c LUI
        S.R19 = 0x4cc000
        -- 0x00044c30 LUI
        S.R18 = 0x4cc000
        -- 0x00044c34 LUI
        S.R22 = 0x6a000
        -- 0x00044c38 LUI
        S.R21 = 0x6a000
        -- 0x00044c3c SW
        S.mem[(S.R3 + (592))] = S.R0
        -- 0x00044c40 ADDI
        S.R19 = BitAnd((S.R19 + (-1652)), 0xFFFFFFFF)
        -- 0x00044c44 ADDI
        S.R18 = BitAnd((S.R18 + (-1668)), 0xFFFFFFFF)
        -- 0x00044c48 ADDI
        S.R22 = BitAnd((S.R22 + (692)), 0xFFFFFFFF)
        -- 0x00044c4c ADDI
        S.R21 = BitAnd((S.R21 + (700)), 0xFFFFFFFF)
        -- 0x00044c50 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044c54 ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00044c58 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044c5c ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044c60 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044c64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c68 JAL
        S.R1 = 0x44c6c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c2c] = 16

EsoDoom.AotBlocks[0x44c58] = function(S)
        -- 0x00044c58 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044c5c ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044c60 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044c64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c68 JAL
        S.R1 = 0x44c6c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c58] = 5

EsoDoom.AotBlocks[0x44c6c] = function(S)
        -- 0x00044c6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c70 JAL
        S.R1 = 0x44c74
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44c6c] = 2

EsoDoom.AotBlocks[0x44c74] = function(S)
        -- 0x00044c74 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044c78 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044c7c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044c80 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044c84 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x00044c88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c8c JAL
        S.R1 = 0x44c90
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44c74] = 7

EsoDoom.AotBlocks[0x44c90] = function(S)
        -- 0x00044c90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044c94 JAL
        S.R1 = 0x44c98
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44c90] = 2

EsoDoom.AotBlocks[0x44c98] = function(S)
        -- 0x00044c98 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044c9c ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00044ca0 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00044ca4 BNE
        if S.R9 ~= S.R23 then S.pc = 0x44c58 else S.pc = 0x44ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44c98] = 4

EsoDoom.AotBlocks[0x44ca8] = function(S)
        -- 0x00044ca8 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00044cac ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044cb0 BEQ
        if S.R15 == S.R14 then S.pc = 0x44e44 else S.pc = 0x44cb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44ca8] = 3

EsoDoom.AotBlocks[0x44cb4] = function(S)
        -- 0x00044cb4 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044cb8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044cbc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00044cc0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x44cc8 else S.pc = 0x44cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44cb4] = 4

EsoDoom.AotBlocks[0x44cc4] = function(S)
        -- 0x00044cc4 BEQ
        if S.R13 == S.R15 then S.pc = 0x44e44 else S.pc = 0x44cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44cc4] = 1

EsoDoom.AotBlocks[0x44cc8] = function(S)
        -- 0x00044cc8 LUI
        S.R12 = 0x6a000
        -- 0x00044ccc ADDI
        S.R12 = BitAnd((S.R12 + (708)), 0xFFFFFFFF)
        -- 0x00044cd0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044cd4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044cd8 JAL
        S.R1 = 0x44cdc
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44cc8] = 5

EsoDoom.AotBlocks[0x44cdc] = function(S)
        -- 0x00044cdc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ce0 JAL
        S.R1 = 0x44ce4
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44cdc] = 2

EsoDoom.AotBlocks[0x44ce4] = function(S)
        -- 0x00044ce4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00044ce8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00044cec SW
        S.mem[(S.R3 + (576))] = S.R0
        -- 0x00044cf0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00044cf4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00044cf8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00044cfc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00044d00 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00044d04 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00044d08 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00044d0c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00044d10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44ce4] = 12

EsoDoom.AotBlocks[0x44d14] = function(S)
        -- 0x00044d14 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044d18 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044d1c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044d20 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044d24 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d28 JAL
        S.R1 = 0x44d2c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d14] = 6

EsoDoom.AotBlocks[0x44d2c] = function(S)
        -- 0x00044d2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d30 JAL
        S.R1 = 0x44d34
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44d2c] = 2

EsoDoom.AotBlocks[0x44d34] = function(S)
        -- 0x00044d34 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044d38 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044d3c SW
        S.mem[(S.R9 + (28))] = S.R0
        -- 0x00044d40 JAL
        S.pc = 0x44a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x44d34] = 4

EsoDoom.AotBlocks[0x44d44] = function(S)
        -- 0x00044d44 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044d48 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044d4c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044d50 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044d54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d58 JAL
        S.R1 = 0x44d5c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d44] = 6

EsoDoom.AotBlocks[0x44d5c] = function(S)
        -- 0x00044d5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d60 JAL
        S.R1 = 0x44d64
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44d5c] = 2

EsoDoom.AotBlocks[0x44d64] = function(S)
        -- 0x00044d64 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044d68 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044d6c SW
        S.mem[(S.R9 + (32))] = S.R0
        -- 0x00044d70 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044d74 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x44d78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44d64] = 5

EsoDoom.AotBlocks[0x44d78] = function(S)
        -- 0x00044d78 BEQ
        if S.R13 == S.R22 then S.pc = 0x44e68 else S.pc = 0x44d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x44d78] = 1

EsoDoom.AotBlocks[0x44d7c] = function(S)
        -- 0x00044d7c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044d80 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044d84 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044d88 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044d8c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d90 JAL
        S.R1 = 0x44d94
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44d7c] = 6

EsoDoom.AotBlocks[0x44d94] = function(S)
        -- 0x00044d94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044d98 JAL
        S.R1 = 0x44d9c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44d94] = 2

EsoDoom.AotBlocks[0x44d9c] = function(S)
        -- 0x00044d9c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044da0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044da4 SW
        S.mem[(S.R9 + (36))] = S.R0
        -- 0x00044da8 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044dac LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044db0 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x44db4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44d9c] = 6

EsoDoom.AotBlocks[0x44da8] = function(S)
        -- 0x00044da8 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044dac LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044db0 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44a5c else S.pc = 0x44db4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44da8] = 3

EsoDoom.AotBlocks[0x44db4] = function(S)
        -- 0x00044db4 LUI
        S.R12 = 0x6a000
        -- 0x00044db8 ADDI
        S.R12 = BitAnd((S.R12 + (544)), 0xFFFFFFFF)
        -- 0x00044dbc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00044dc0 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044dc4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044dc8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044dcc JAL
        S.R1 = 0x44dd0
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44db4] = 7

EsoDoom.AotBlocks[0x44dd0] = function(S)
        -- 0x00044dd0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044dd4 JAL
        S.R1 = 0x44dd8
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44dd0] = 2

EsoDoom.AotBlocks[0x44dd8] = function(S)
        -- 0x00044dd8 LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x00044ddc ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00044de0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x44acc else S.pc = 0x44de4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44dd8] = 3

EsoDoom.AotBlocks[0x44de4] = function(S)
        -- 0x00044de4 LUI
        S.R19 = 0x6a000
        -- 0x00044de8 ADDI
        S.R19 = BitAnd((S.R19 + (496)), 0xFFFFFFFF)
        -- 0x00044dec ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044df0 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00044df4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044df8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044dfc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044e00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044e04 JAL
        S.R1 = 0x44e08
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44de4] = 9

EsoDoom.AotBlocks[0x44df4] = function(S)
        -- 0x00044df4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044df8 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00044dfc ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044e00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044e04 JAL
        S.R1 = 0x44e08
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44df4] = 5

EsoDoom.AotBlocks[0x44e08] = function(S)
        -- 0x00044e08 LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x00044e0c SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00044e10 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044e14 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00044e18 JAL
        S.R1 = 0x44e1c
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44e08] = 5

EsoDoom.AotBlocks[0x44e1c] = function(S)
        -- 0x00044e1c LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x00044e20 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00044e24 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044e28 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x44df4 else S.pc = 0x44e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44e1c] = 4

EsoDoom.AotBlocks[0x44e2c] = function(S)
        -- 0x00044e2c JAL
        S.pc = 0x44acc
        return
end
EsoDoom.AotBlockInsnCounts[0x44e2c] = 1

EsoDoom.AotBlocks[0x44e30] = function(S)
        -- 0x00044e30 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00044e34 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00044e38 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00044e3c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00044e40 JAL
        S.pc = 0x44acc
        return
end
EsoDoom.AotBlockInsnCounts[0x44e30] = 5

EsoDoom.AotBlocks[0x44e44] = function(S)
        -- 0x00044e44 LUI
        S.R11 = 0x64000
        -- 0x00044e48 ADDI
        S.R11 = BitAnd((S.R11 + (260)), 0xFFFFFFFF)
        -- 0x00044e4c ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044e50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044e54 JAL
        S.R1 = 0x44e58
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x44e44] = 5

EsoDoom.AotBlocks[0x44e58] = function(S)
        -- 0x00044e58 JAL
        S.pc = 0x44cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x44e58] = 1

EsoDoom.AotBlocks[0x44e5c] = function(S)
        -- 0x00044e5c ADDI
        S.R10 = BitAnd((S.R9 + (612)), 0xFFFFFFFF)
        -- 0x00044e60 JAL
        S.R1 = 0x44e64
        S.pc = 0x4aa4c
        return
end
EsoDoom.AotBlockInsnCounts[0x44e5c] = 2

EsoDoom.AotBlocks[0x44e64] = function(S)
        -- 0x00044e64 JAL
        S.pc = 0x44bac
        return
end
EsoDoom.AotBlockInsnCounts[0x44e64] = 1

EsoDoom.AotBlocks[0x44e68] = function(S)
        -- 0x00044e68 LUI
        S.R12 = 0x491000
        -- 0x00044e6c ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x00044e70 LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00044e74 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00044e78 JAL
        S.pc = 0x44da8
        return
end
EsoDoom.AotBlockInsnCounts[0x44e68] = 5

EsoDoom.AotBlocks[0x44e70] = function(S)
        -- 0x00044e70 LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00044e74 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00044e78 JAL
        S.pc = 0x44da8
        return
end
EsoDoom.AotBlockInsnCounts[0x44e70] = 3

EsoDoom.AotBlocks[0x44e7c] = function(S)
        -- 0x00044e7c ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00044e80 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00044e84 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00044e88 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00044e8c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00044e90 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00044e94 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00044e98 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00044e9c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00044ea0 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00044ea4 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00044ea8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044eac BEQ
        if S.R14 == S.R15 then S.pc = 0x4547c else S.pc = 0x44eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44e7c] = 13

EsoDoom.AotBlocks[0x44eb0] = function(S)
        -- 0x00044eb0 LUI
        S.R22 = 0x6a000
        -- 0x00044eb4 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00044eb8 ADDI
        S.R22 = BitAnd((S.R22 + (508)), 0xFFFFFFFF)
        -- 0x00044ebc ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044ec0 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00044ec4 ADDI
        S.R23 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044ec8 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044ecc ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044ed0 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044ed4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044ed8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044edc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ee0 JAL
        S.R1 = 0x44ee4
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44eb0] = 13

EsoDoom.AotBlocks[0x44ec8] = function(S)
        -- 0x00044ec8 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044ecc ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00044ed0 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00044ed4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044ed8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044edc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ee0 JAL
        S.R1 = 0x44ee4
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44ec8] = 7

EsoDoom.AotBlocks[0x44ee4] = function(S)
        -- 0x00044ee4 LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x00044ee8 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00044eec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ef0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044ef4 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00044ef8 JAL
        S.R1 = 0x44efc
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x44ee4] = 6

EsoDoom.AotBlocks[0x44efc] = function(S)
        -- 0x00044efc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00044f00 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00044f04 BNE
        if S.R9 ~= S.R23 then S.pc = 0x44ec8 else S.pc = 0x44f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x44efc] = 3

EsoDoom.AotBlocks[0x44f08] = function(S)
        -- 0x00044f08 LUI
        S.R10 = 0x6a000
        -- 0x00044f0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f10 ADDI
        S.R10 = BitAnd((S.R10 + (520)), 0xFFFFFFFF)
        -- 0x00044f14 JAL
        S.R1 = 0x44f18
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x44f08] = 4

EsoDoom.AotBlocks[0x44f18] = function(S)
        -- 0x00044f18 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044f1c LUI
        S.R10 = 0x6a000
        -- 0x00044f20 LUI
        S.R9 = 0x4cc000
        -- 0x00044f24 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f28 ADDI
        S.R10 = BitAnd((S.R10 + (528)), 0xFFFFFFFF)
        -- 0x00044f2c SW
        S.mem[(S.R9 + (-1596))] = S.R15
        -- 0x00044f30 JAL
        S.R1 = 0x44f34
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x44f18] = 7

EsoDoom.AotBlocks[0x44f34] = function(S)
        -- 0x00044f34 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00044f38 LUI
        S.R10 = 0x6a000
        -- 0x00044f3c ADDI
        S.R9 = BitAnd((S.R9 + (-1596)), 0xFFFFFFFF)
        -- 0x00044f40 ADDI
        S.R10 = BitAnd((S.R10 + (536)), 0xFFFFFFFF)
        -- 0x00044f44 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044f48 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x00044f4c JAL
        S.R1 = 0x44f50
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x44f34] = 7

EsoDoom.AotBlocks[0x44f50] = function(S)
        -- 0x00044f50 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044f54 SW
        S.mem[(S.R3 + (656))] = S.R10
        -- 0x00044f58 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044f5c ADDI
        S.R25 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00044f60 BLT
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x450f4 else S.pc = 0x44f64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44f50] = 5

EsoDoom.AotBlocks[0x44f64] = function(S)
        -- 0x00044f64 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00044f68 LUI
        S.R24 = 0x7c000
        -- 0x00044f6c ADDI
        S.R24 = BitAnd((S.R24 + (-940)), 0xFFFFFFFF)
        -- 0x00044f70 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00044f74 ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00044f78 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00044f7c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x450f0 else S.pc = 0x44f80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44f64] = 7

EsoDoom.AotBlocks[0x44f80] = function(S)
        -- 0x00044f80 LUI
        S.R23 = 0x7c000
        -- 0x00044f84 LUI
        S.R21 = 0x6a000
        -- 0x00044f88 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00044f8c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00044f90 ADDI
        S.R23 = BitAnd((S.R23 + (-956)), 0xFFFFFFFF)
        -- 0x00044f94 ADDI
        S.R21 = BitAnd((S.R21 + (544)), 0xFFFFFFFF)
        -- 0x00044f98 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044f9c ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044fa0 ADDI
        S.R26 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00044fa4 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044fa8 JAL
        S.pc = 0x450a0
        return
end
EsoDoom.AotBlockInsnCounts[0x44f80] = 11

EsoDoom.AotBlocks[0x44fac] = function(S)
        -- 0x00044fac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00044fb0 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044fb4 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044fb8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044fbc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044fc0 JAL
        S.R1 = 0x44fc4
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44fac] = 6

EsoDoom.AotBlocks[0x44fc4] = function(S)
        -- 0x00044fc4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044fc8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044fcc JAL
        S.R1 = 0x44fd0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x44fc4] = 3

EsoDoom.AotBlocks[0x44fd0] = function(S)
        -- 0x00044fd0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00044fd4 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00044fd8 SW
        S.mem[(S.R9 + (28))] = S.R10
        -- 0x00044fdc LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00044fe0 BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x44fe4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x44fd0] = 5

EsoDoom.AotBlocks[0x44fe4] = function(S)
        -- 0x00044fe4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00044fe8 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00044fec ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00044ff0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00044ff4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00044ff8 JAL
        S.R1 = 0x44ffc
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x44fe4] = 6

EsoDoom.AotBlocks[0x44ffc] = function(S)
        -- 0x00044ffc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045000 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045004 JAL
        S.R1 = 0x45008
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x44ffc] = 3

EsoDoom.AotBlocks[0x45008] = function(S)
        -- 0x00045008 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004500c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00045010 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x00045014 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045018 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x4501c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45008] = 5

EsoDoom.AotBlocks[0x4501c] = function(S)
        -- 0x0004501c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045020 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045024 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045028 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004502c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045030 JAL
        S.R1 = 0x45034
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4501c] = 6

EsoDoom.AotBlocks[0x45034] = function(S)
        -- 0x00045034 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045038 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004503c JAL
        S.R1 = 0x45040
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45034] = 3

EsoDoom.AotBlocks[0x45040] = function(S)
        -- 0x00045040 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045044 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00045048 SW
        S.mem[(S.R9 + (36))] = S.R10
        -- 0x0004504c ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045050 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045054 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x45058 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45040] = 6

EsoDoom.AotBlocks[0x45058] = function(S)
        -- 0x00045058 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004505c ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045060 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045064 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045068 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004506c JAL
        S.R1 = 0x45070
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45058] = 6

EsoDoom.AotBlocks[0x45070] = function(S)
        -- 0x00045070 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045074 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045078 JAL
        S.R1 = 0x4507c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45070] = 3

EsoDoom.AotBlocks[0x4507c] = function(S)
        -- 0x0004507c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045080 SW
        S.mem[(S.R9 + (40))] = S.R10
        -- 0x00045084 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045088 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004508c ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00045090 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045094 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00045098 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x0004509c BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x454d8 else S.pc = 0x450a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4507c] = 9

EsoDoom.AotBlocks[0x45088] = function(S)
        -- 0x00045088 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004508c ADD
        S.R14 = BitAnd((S.R24 + S.R12), 0xFFFFFFFF)
        -- 0x00045090 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045094 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00045098 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x0004509c BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x454d8 else S.pc = 0x450a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45088] = 6

EsoDoom.AotBlocks[0x45094] = function(S)
        -- 0x00045094 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x00045098 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x0004509c BGE
        do local a = S.R27; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x454d8 else S.pc = 0x450a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45094] = 3

EsoDoom.AotBlocks[0x450a0] = function(S)
        -- 0x000450a0 ADD
        S.R14 = BitAnd((S.R23 + S.R12), 0xFFFFFFFF)
        -- 0x000450a4 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x000450a8 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x000450ac LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000450b0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45094 else S.pc = 0x450b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x450a0] = 5

EsoDoom.AotBlocks[0x450b4] = function(S)
        -- 0x000450b4 BNE
        if S.R27 ~= S.R26 then S.pc = 0x44fac else S.pc = 0x450b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x450b4] = 1

EsoDoom.AotBlocks[0x450b8] = function(S)
        -- 0x000450b8 BNE
        if S.R13 ~= S.R22 then S.pc = 0x453a8 else S.pc = 0x450bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x450b8] = 1

EsoDoom.AotBlocks[0x450bc] = function(S)
        -- 0x000450bc LUI
        S.R12 = 0x491000
        -- 0x000450c0 LW
        S.R13 = S.mem[(S.R12 + (-1376))] or 0
        -- 0x000450c4 SW
        S.mem[(S.R9 + (28))] = S.R13
        -- 0x000450c8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000450cc BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x450d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x450bc] = 5

EsoDoom.AotBlocks[0x450c8] = function(S)
        -- 0x000450c8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000450cc BGE
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x450d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x450c8] = 2

EsoDoom.AotBlocks[0x450d0] = function(S)
        -- 0x000450d0 BNE
        if S.R13 ~= S.R22 then S.pc = 0x453dc else S.pc = 0x450d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x450d0] = 1

EsoDoom.AotBlocks[0x450d4] = function(S)
        -- 0x000450d4 LUI
        S.R12 = 0x491000
        -- 0x000450d8 ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x000450dc LW
        S.R10 = S.mem[(S.R12 + (256))] or 0
        -- 0x000450e0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000450e4 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x000450e8 BNE
        if S.R14 ~= S.R11 then S.pc = 0x45520 else S.pc = 0x450ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x450d4] = 6

EsoDoom.AotBlocks[0x450ec] = function(S)
        -- 0x000450ec JAL
        S.pc = 0x45088
        return
end
EsoDoom.AotBlockInsnCounts[0x450ec] = 1

EsoDoom.AotBlocks[0x450f0] = function(S)
        -- 0x000450f0 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000450f4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000450f8 LUI
        S.R10 = 0x6a000
        -- 0x000450fc ADDI
        S.R10 = BitAnd((S.R10 + (488)), 0xFFFFFFFF)
        -- 0x00045100 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045104 JAL
        S.R1 = 0x45108
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x450f0] = 6

EsoDoom.AotBlocks[0x450f4] = function(S)
        -- 0x000450f4 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000450f8 LUI
        S.R10 = 0x6a000
        -- 0x000450fc ADDI
        S.R10 = BitAnd((S.R10 + (488)), 0xFFFFFFFF)
        -- 0x00045100 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045104 JAL
        S.R1 = 0x45108
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x450f4] = 5

EsoDoom.AotBlocks[0x450f8] = function(S)
        -- 0x000450f8 LUI
        S.R10 = 0x6a000
        -- 0x000450fc ADDI
        S.R10 = BitAnd((S.R10 + (488)), 0xFFFFFFFF)
        -- 0x00045100 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045104 JAL
        S.R1 = 0x45108
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x450f8] = 4

EsoDoom.AotBlocks[0x45108] = function(S)
        -- 0x00045108 LUI
        S.R18 = 0x4cc000
        -- 0x0004510c LUI
        S.R19 = 0x6a000
        -- 0x00045110 SW
        S.mem[(S.R3 + (644))] = S.R10
        -- 0x00045114 ADDI
        S.R18 = BitAnd((S.R18 + (-1636)), 0xFFFFFFFF)
        -- 0x00045118 ADDI
        S.R19 = BitAnd((S.R19 + (560)), 0xFFFFFFFF)
        -- 0x0004511c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045120 ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00045124 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045128 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004512c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045130 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045134 JAL
        S.R1 = 0x45138
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45108] = 12

EsoDoom.AotBlocks[0x45124] = function(S)
        -- 0x00045124 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045128 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004512c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045130 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045134 JAL
        S.R1 = 0x45138
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45124] = 5

EsoDoom.AotBlocks[0x45138] = function(S)
        -- 0x00045138 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004513c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045140 JAL
        S.R1 = 0x45144
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45138] = 3

EsoDoom.AotBlocks[0x45144] = function(S)
        -- 0x00045144 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00045148 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0004514c ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00045150 BNE
        if S.R9 ~= S.R21 then S.pc = 0x45124 else S.pc = 0x45154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45144] = 4

EsoDoom.AotBlocks[0x45154] = function(S)
        -- 0x00045154 LUI
        S.R10 = 0x6a000
        -- 0x00045158 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004515c ADDI
        S.R10 = BitAnd((S.R10 + (568)), 0xFFFFFFFF)
        -- 0x00045160 JAL
        S.R1 = 0x45164
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45154] = 4

EsoDoom.AotBlocks[0x45164] = function(S)
        -- 0x00045164 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045168 LUI
        S.R10 = 0x6a000
        -- 0x0004516c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045170 ADDI
        S.R10 = BitAnd((S.R10 + (576)), 0xFFFFFFFF)
        -- 0x00045174 SW
        S.mem[(S.R3 + (652))] = S.R14
        -- 0x00045178 JAL
        S.R1 = 0x4517c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45164] = 6

EsoDoom.AotBlocks[0x4517c] = function(S)
        -- 0x0004517c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045180 LUI
        S.R10 = 0x6a000
        -- 0x00045184 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045188 ADDI
        S.R10 = BitAnd((S.R10 + (580)), 0xFFFFFFFF)
        -- 0x0004518c SW
        S.mem[(S.R3 + (640))] = S.R14
        -- 0x00045190 JAL
        S.R1 = 0x45194
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x4517c] = 6

EsoDoom.AotBlocks[0x45194] = function(S)
        -- 0x00045194 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045198 LUI
        S.R10 = 0x6a000
        -- 0x0004519c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000451a0 ADDI
        S.R10 = BitAnd((S.R10 + (588)), 0xFFFFFFFF)
        -- 0x000451a4 SW
        S.mem[(S.R3 + (636))] = S.R14
        -- 0x000451a8 JAL
        S.R1 = 0x451ac
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45194] = 6

EsoDoom.AotBlocks[0x451ac] = function(S)
        -- 0x000451ac ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000451b0 LUI
        S.R10 = 0x6a000
        -- 0x000451b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000451b8 ADDI
        S.R10 = BitAnd((S.R10 + (596)), 0xFFFFFFFF)
        -- 0x000451bc SW
        S.mem[(S.R3 + (628))] = S.R14
        -- 0x000451c0 JAL
        S.R1 = 0x451c4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x451ac] = 6

EsoDoom.AotBlocks[0x451c4] = function(S)
        -- 0x000451c4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000451c8 LUI
        S.R10 = 0x6a000
        -- 0x000451cc ADDI
        S.R10 = BitAnd((S.R10 + (604)), 0xFFFFFFFF)
        -- 0x000451d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000451d4 SW
        S.mem[(S.R3 + (624))] = S.R14
        -- 0x000451d8 JAL
        S.R1 = 0x451dc
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x451c4] = 6

EsoDoom.AotBlocks[0x451dc] = function(S)
        -- 0x000451dc LUI
        S.R9 = 0x6a000
        -- 0x000451e0 SW
        S.mem[(S.R3 + (632))] = S.R10
        -- 0x000451e4 ADDI
        S.R10 = BitAnd((S.R9 + (612)), 0xFFFFFFFF)
        -- 0x000451e8 JAL
        S.R1 = 0x451ec
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x451dc] = 4

EsoDoom.AotBlocks[0x451ec] = function(S)
        -- 0x000451ec BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45200 else S.pc = 0x451f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x451ec] = 1

EsoDoom.AotBlocks[0x451f0] = function(S)
        -- 0x000451f0 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000451f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x45200 else S.pc = 0x451f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x451f0] = 2

EsoDoom.AotBlocks[0x451f8] = function(S)
        -- 0x000451f8 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x000451fc BEQ
        if S.R15 == S.R0 then S.pc = 0x45504 else S.pc = 0x45200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x451f8] = 2

EsoDoom.AotBlocks[0x45200] = function(S)
        -- 0x00045200 LUI
        S.R10 = 0x6a000
        -- 0x00045204 ADDI
        S.R10 = BitAnd((S.R10 + (620)), 0xFFFFFFFF)
        -- 0x00045208 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004520c JAL
        S.R1 = 0x45210
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45200] = 4

EsoDoom.AotBlocks[0x45210] = function(S)
        -- 0x00045210 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045214 LUI
        S.R10 = 0x6a000
        -- 0x00045218 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004521c ADDI
        S.R10 = BitAnd((S.R10 + (628)), 0xFFFFFFFF)
        -- 0x00045220 SW
        S.mem[(S.R3 + (620))] = S.R15
        -- 0x00045224 JAL
        S.R1 = 0x45228
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45210] = 6

EsoDoom.AotBlocks[0x45214] = function(S)
        -- 0x00045214 LUI
        S.R10 = 0x6a000
        -- 0x00045218 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004521c ADDI
        S.R10 = BitAnd((S.R10 + (628)), 0xFFFFFFFF)
        -- 0x00045220 SW
        S.mem[(S.R3 + (620))] = S.R15
        -- 0x00045224 JAL
        S.R1 = 0x45228
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45214] = 5

EsoDoom.AotBlocks[0x45228] = function(S)
        -- 0x00045228 LUI
        S.R15 = 0x6a000
        -- 0x0004522c SW
        S.mem[(S.R3 + (616))] = S.R10
        -- 0x00045230 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045234 ADDI
        S.R10 = BitAnd((S.R15 + (636)), 0xFFFFFFFF)
        -- 0x00045238 JAL
        S.R1 = 0x4523c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45228] = 5

EsoDoom.AotBlocks[0x4523c] = function(S)
        -- 0x0004523c LUI
        S.R15 = 0x6a000
        -- 0x00045240 SW
        S.mem[(S.R3 + (648))] = S.R10
        -- 0x00045244 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045248 ADDI
        S.R10 = BitAnd((S.R15 + (644)), 0xFFFFFFFF)
        -- 0x0004524c JAL
        S.R1 = 0x45250
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x4523c] = 5

EsoDoom.AotBlocks[0x45250] = function(S)
        -- 0x00045250 LUI
        S.R15 = 0x6a000
        -- 0x00045254 SW
        S.mem[(S.R3 + (612))] = S.R10
        -- 0x00045258 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004525c ADDI
        S.R10 = BitAnd((S.R15 + (652)), 0xFFFFFFFF)
        -- 0x00045260 JAL
        S.R1 = 0x45264
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45250] = 5

EsoDoom.AotBlocks[0x45264] = function(S)
        -- 0x00045264 LUI
        S.R15 = 0x6a000
        -- 0x00045268 SW
        S.mem[(S.R3 + (604))] = S.R10
        -- 0x0004526c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045270 ADDI
        S.R10 = BitAnd((S.R15 + (660)), 0xFFFFFFFF)
        -- 0x00045274 JAL
        S.R1 = 0x45278
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45264] = 5

EsoDoom.AotBlocks[0x45278] = function(S)
        -- 0x00045278 LUI
        S.R15 = 0x6a000
        -- 0x0004527c SW
        S.mem[(S.R3 + (608))] = S.R10
        -- 0x00045280 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045284 ADDI
        S.R10 = BitAnd((S.R15 + (668)), 0xFFFFFFFF)
        -- 0x00045288 JAL
        S.R1 = 0x4528c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45278] = 5

EsoDoom.AotBlocks[0x4528c] = function(S)
        -- 0x0004528c LUI
        S.R15 = 0x6a000
        -- 0x00045290 SW
        S.mem[(S.R3 + (600))] = S.R10
        -- 0x00045294 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045298 ADDI
        S.R10 = BitAnd((S.R15 + (676)), 0xFFFFFFFF)
        -- 0x0004529c JAL
        S.R1 = 0x452a0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x4528c] = 5

EsoDoom.AotBlocks[0x452a0] = function(S)
        -- 0x000452a0 LUI
        S.R15 = 0x6a000
        -- 0x000452a4 SW
        S.mem[(S.R3 + (596))] = S.R10
        -- 0x000452a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000452ac ADDI
        S.R10 = BitAnd((S.R15 + (684)), 0xFFFFFFFF)
        -- 0x000452b0 JAL
        S.R1 = 0x452b4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x452a0] = 5

EsoDoom.AotBlocks[0x452b4] = function(S)
        -- 0x000452b4 LUI
        S.R22 = 0x4cc000
        -- 0x000452b8 LUI
        S.R18 = 0x4cc000
        -- 0x000452bc LUI
        S.R21 = 0x6a000
        -- 0x000452c0 LUI
        S.R19 = 0x6a000
        -- 0x000452c4 SW
        S.mem[(S.R3 + (592))] = S.R10
        -- 0x000452c8 ADDI
        S.R22 = BitAnd((S.R22 + (-1652)), 0xFFFFFFFF)
        -- 0x000452cc ADDI
        S.R18 = BitAnd((S.R18 + (-1668)), 0xFFFFFFFF)
        -- 0x000452d0 ADDI
        S.R21 = BitAnd((S.R21 + (692)), 0xFFFFFFFF)
        -- 0x000452d4 ADDI
        S.R19 = BitAnd((S.R19 + (700)), 0xFFFFFFFF)
        -- 0x000452d8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000452dc ADDI
        S.R23 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000452e0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000452e4 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000452e8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000452ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000452f0 JAL
        S.R1 = 0x452f4
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x452b4] = 16

EsoDoom.AotBlocks[0x452e0] = function(S)
        -- 0x000452e0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000452e4 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000452e8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000452ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000452f0 JAL
        S.R1 = 0x452f4
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x452e0] = 5

EsoDoom.AotBlocks[0x452f4] = function(S)
        -- 0x000452f4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000452f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000452fc JAL
        S.R1 = 0x45300
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x452f4] = 3

EsoDoom.AotBlocks[0x45300] = function(S)
        -- 0x00045300 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045304 SW
        S.mem[(S.R22 + (0))] = S.R10
        -- 0x00045308 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004530c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00045310 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045314 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045318 JAL
        S.R1 = 0x4531c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45300] = 7

EsoDoom.AotBlocks[0x4531c] = function(S)
        -- 0x0004531c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045320 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045324 JAL
        S.R1 = 0x45328
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x4531c] = 3

EsoDoom.AotBlocks[0x45328] = function(S)
        -- 0x00045328 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x0004532c ADDI
        S.R22 = BitAnd((S.R22 + (4)), 0xFFFFFFFF)
        -- 0x00045330 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00045334 BNE
        if S.R9 ~= S.R23 then S.pc = 0x452e0 else S.pc = 0x45338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45328] = 4

EsoDoom.AotBlocks[0x45338] = function(S)
        -- 0x00045338 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0004533c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045340 BEQ
        if S.R15 == S.R14 then S.pc = 0x454ec else S.pc = 0x45344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45338] = 3

EsoDoom.AotBlocks[0x45344] = function(S)
        -- 0x00045344 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045348 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004534c LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00045350 BNE
        if S.R15 ~= S.R14 then S.pc = 0x45358 else S.pc = 0x45354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45344] = 4

EsoDoom.AotBlocks[0x45354] = function(S)
        -- 0x00045354 BEQ
        if S.R13 == S.R15 then S.pc = 0x454ec else S.pc = 0x45358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45354] = 1

EsoDoom.AotBlocks[0x45358] = function(S)
        -- 0x00045358 LUI
        S.R12 = 0x6a000
        -- 0x0004535c ADDI
        S.R12 = BitAnd((S.R12 + (708)), 0xFFFFFFFF)
        -- 0x00045360 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045364 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045368 JAL
        S.R1 = 0x4536c
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45358] = 5

EsoDoom.AotBlocks[0x4536c] = function(S)
        -- 0x0004536c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045370 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045374 JAL
        S.R1 = 0x45378
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x4536c] = 3

EsoDoom.AotBlocks[0x45378] = function(S)
        -- 0x00045378 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004537c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00045380 SW
        S.mem[(S.R3 + (576))] = S.R10
        -- 0x00045384 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00045388 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004538c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00045390 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00045394 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00045398 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004539c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000453a0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000453a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45378] = 12

EsoDoom.AotBlocks[0x453a8] = function(S)
        -- 0x000453a8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000453ac ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000453b0 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000453b4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000453b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453bc JAL
        S.R1 = 0x453c0
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x453a8] = 6

EsoDoom.AotBlocks[0x453c0] = function(S)
        -- 0x000453c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000453c8 JAL
        S.R1 = 0x453cc
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x453c0] = 3

EsoDoom.AotBlocks[0x453cc] = function(S)
        -- 0x000453cc LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x000453d0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000453d4 SW
        S.mem[(S.R9 + (28))] = S.R10
        -- 0x000453d8 JAL
        S.pc = 0x450c8
        return
end
EsoDoom.AotBlockInsnCounts[0x453cc] = 4

EsoDoom.AotBlocks[0x453dc] = function(S)
        -- 0x000453dc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000453e0 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000453e4 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000453e8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000453ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453f0 JAL
        S.R1 = 0x453f4
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x453dc] = 6

EsoDoom.AotBlocks[0x453f4] = function(S)
        -- 0x000453f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000453f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000453fc JAL
        S.R1 = 0x45400
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x453f4] = 3

EsoDoom.AotBlocks[0x45400] = function(S)
        -- 0x00045400 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045404 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00045408 SW
        S.mem[(S.R9 + (32))] = S.R10
        -- 0x0004540c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045410 BGE
        do local a = S.R25; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x45414 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45400] = 5

EsoDoom.AotBlocks[0x45414] = function(S)
        -- 0x00045414 BEQ
        if S.R13 == S.R22 then S.pc = 0x45518 else S.pc = 0x45418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45414] = 1

EsoDoom.AotBlocks[0x45418] = function(S)
        -- 0x00045418 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004541c ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045420 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00045424 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00045428 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004542c JAL
        S.R1 = 0x45430
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45418] = 6

EsoDoom.AotBlocks[0x45430] = function(S)
        -- 0x00045430 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045434 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045438 JAL
        S.R1 = 0x4543c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45430] = 3

EsoDoom.AotBlocks[0x4543c] = function(S)
        -- 0x0004543c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x00045440 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045444 SW
        S.mem[(S.R9 + (36))] = S.R10
        -- 0x00045448 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004544c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045450 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x45454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4543c] = 6

EsoDoom.AotBlocks[0x45448] = function(S)
        -- 0x00045448 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004544c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045450 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45088 else S.pc = 0x45454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45448] = 3

EsoDoom.AotBlocks[0x45454] = function(S)
        -- 0x00045454 LUI
        S.R12 = 0x6a000
        -- 0x00045458 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004545c ADDI
        S.R12 = BitAnd((S.R12 + (544)), 0xFFFFFFFF)
        -- 0x00045460 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00045464 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045468 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004546c JAL
        S.R1 = 0x45470
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45454] = 7

EsoDoom.AotBlocks[0x45470] = function(S)
        -- 0x00045470 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045474 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045478 JAL
        S.R1 = 0x4547c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45470] = 3

EsoDoom.AotBlocks[0x4547c] = function(S)
        -- 0x0004547c LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x00045480 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00045484 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x450f8 else S.pc = 0x45488 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4547c] = 3

EsoDoom.AotBlocks[0x45488] = function(S)
        -- 0x00045488 LUI
        S.R19 = 0x6a000
        -- 0x0004548c ADDI
        S.R19 = BitAnd((S.R19 + (496)), 0xFFFFFFFF)
        -- 0x00045490 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045494 ADDI
        S.R8 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00045498 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004549c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000454a0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000454a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000454a8 JAL
        S.R1 = 0x454ac
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45488] = 9

EsoDoom.AotBlocks[0x45498] = function(S)
        -- 0x00045498 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004549c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000454a0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000454a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000454a8 JAL
        S.R1 = 0x454ac
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x45498] = 5

EsoDoom.AotBlocks[0x454ac] = function(S)
        -- 0x000454ac LW
        S.R18 = S.mem[(S.R3 + (580))] or 0
        -- 0x000454b0 SLLI
        S.R15 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x000454b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000454b8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000454bc ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x000454c0 JAL
        S.R1 = 0x454c4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x454ac] = 6

EsoDoom.AotBlocks[0x454c4] = function(S)
        -- 0x000454c4 LW
        S.R15 = S.mem[(S.R3 + (664))] or 0
        -- 0x000454c8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000454cc SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x000454d0 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45498 else S.pc = 0x454d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x454c4] = 4

EsoDoom.AotBlocks[0x454d4] = function(S)
        -- 0x000454d4 JAL
        S.pc = 0x450f8
        return
end
EsoDoom.AotBlockInsnCounts[0x454d4] = 1

EsoDoom.AotBlocks[0x454d8] = function(S)
        -- 0x000454d8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000454dc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000454e0 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x000454e4 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000454e8 JAL
        S.pc = 0x450f8
        return
end
EsoDoom.AotBlockInsnCounts[0x454d8] = 5

EsoDoom.AotBlocks[0x454ec] = function(S)
        -- 0x000454ec LUI
        S.R11 = 0x64000
        -- 0x000454f0 ADDI
        S.R11 = BitAnd((S.R11 + (260)), 0xFFFFFFFF)
        -- 0x000454f4 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000454f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000454fc JAL
        S.R1 = 0x45500
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x454ec] = 5

EsoDoom.AotBlocks[0x45500] = function(S)
        -- 0x00045500 JAL
        S.pc = 0x4536c
        return
end
EsoDoom.AotBlockInsnCounts[0x45500] = 1

EsoDoom.AotBlocks[0x45504] = function(S)
        -- 0x00045504 ADDI
        S.R10 = BitAnd((S.R9 + (612)), 0xFFFFFFFF)
        -- 0x00045508 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004550c JAL
        S.R1 = 0x45510
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x45504] = 3

EsoDoom.AotBlocks[0x45510] = function(S)
        -- 0x00045510 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045514 JAL
        S.pc = 0x45214
        return
end
EsoDoom.AotBlockInsnCounts[0x45510] = 2

EsoDoom.AotBlocks[0x45518] = function(S)
        -- 0x00045518 LUI
        S.R12 = 0x491000
        -- 0x0004551c ADDI
        S.R12 = BitAnd((S.R12 + (-1628)), 0xFFFFFFFF)
        -- 0x00045520 LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00045524 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00045528 JAL
        S.pc = 0x45448
        return
end
EsoDoom.AotBlockInsnCounts[0x45518] = 5

EsoDoom.AotBlocks[0x45520] = function(S)
        -- 0x00045520 LW
        S.R13 = S.mem[(S.R12 + (260))] or 0
        -- 0x00045524 SW
        S.mem[(S.R9 + (36))] = S.R13
        -- 0x00045528 JAL
        S.pc = 0x45448
        return
end
EsoDoom.AotBlockInsnCounts[0x45520] = 3

EsoDoom.AotBlocks[0x4552c] = function(S)
        -- 0x0004552c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045530 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045534 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00045538 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0004553c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045540 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045544 BNE
        if S.R11 ~= S.R14 then S.pc = 0x45550 else S.pc = 0x45548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4552c] = 7

EsoDoom.AotBlocks[0x45548] = function(S)
        -- 0x00045548 LW
        S.R14 = S.mem[(S.R3 + (664))] or 0
        -- 0x0004554c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4561c else S.pc = 0x45550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45548] = 2

EsoDoom.AotBlocks[0x45550] = function(S)
        -- 0x00045550 LW
        S.R13 = S.mem[(S.R3 + (580))] or 0
        -- 0x00045554 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045558 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004555c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00045560 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045564 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045568 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004556c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045570 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045574 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045578 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004557c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045580 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045584 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045588 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0004558c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045590 JAL
        S.R1 = 0x45594
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45550] = 17

EsoDoom.AotBlocks[0x45594] = function(S)
        -- 0x00045594 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045598 LW
        S.R15 = S.mem[(S.R3 + (580))] or 0
        -- 0x0004559c LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x000455a0 LW
        S.R12 = S.mem[(S.R3 + (640))] or 0
        -- 0x000455a4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000455a8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000455ac LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000455b0 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000455b4 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000455b8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000455bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000455c0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000455c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000455c8 SLLI
        S.R11 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000455cc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000455d0 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45614 else S.pc = 0x455d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45594] = 16

EsoDoom.AotBlocks[0x455d4] = function(S)
        -- 0x000455d4 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000455d8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000455dc ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000455e0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000455e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000455e8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000455ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000455f0 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000455f4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000455f8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000455fc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00045600 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045604 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00045608 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x0004560c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00045610 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x455d4] = 16

EsoDoom.AotBlocks[0x45614] = function(S)
        -- 0x00045614 ADDI
        S.R11 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00045618 JAL
        S.pc = 0x455d4
        return
end
EsoDoom.AotBlockInsnCounts[0x45614] = 2

EsoDoom.AotBlocks[0x4561c] = function(S)
        -- 0x0004561c BNE
        if S.R14 ~= S.R15 then S.pc = 0x4562c else S.pc = 0x45620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4561c] = 1

EsoDoom.AotBlocks[0x45620] = function(S)
        -- 0x00045620 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00045624 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00045628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45620] = 3

EsoDoom.AotBlocks[0x4562c] = function(S)
        -- 0x0004562c LUI
        S.R15 = 0x7c000
        -- 0x00045630 ADDI
        S.R15 = BitAnd((S.R15 + (-636)), 0xFFFFFFFF)
        -- 0x00045634 LW
        S.R31 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045638 LW
        S.R30 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004563c LW
        S.R29 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045640 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045644 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x00045648 LW
        S.R17 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004564c LW
        S.R16 = S.mem[(S.R15 + (24))] or 0
        -- 0x00045650 LW
        S.R13 = S.mem[(S.R15 + (28))] or 0
        -- 0x00045654 LW
        S.R14 = S.mem[(S.R15 + (32))] or 0
        -- 0x00045658 LW
        S.R15 = S.mem[(S.R15 + (36))] or 0
        -- 0x0004565c ADDI
        S.R12 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00045660 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045664 SW
        S.mem[(S.R2 + (8))] = S.R31
        -- 0x00045668 SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x0004566c SW
        S.mem[(S.R2 + (16))] = S.R29
        -- 0x00045670 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x00045674 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x00045678 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004567c SW
        S.mem[(S.R2 + (32))] = S.R16
        -- 0x00045680 SW
        S.mem[(S.R2 + (36))] = S.R13
        -- 0x00045684 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x00045688 SW
        S.mem[(S.R2 + (44))] = S.R15
        -- 0x0004568c JAL
        S.R1 = 0x45690
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4562c] = 25

EsoDoom.AotBlocks[0x45690] = function(S)
        -- 0x00045690 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00045694 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00045698 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45690] = 3

EsoDoom.AotBlocks[0x4569c] = function(S)
        -- 0x0004569c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000456a0 LW
        S.R12 = S.mem[(S.R11 + (0))] or 0
        -- 0x000456a4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000456a8 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456ac LBU
        do local a = S.R12 + (4); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456b0 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000456b4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000456b8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000456bc LUI
        S.R13 = 0x7c000
        -- 0x000456c0 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x000456c4 ADDI
        S.R13 = BitAnd((S.R13 + (-924)), 0xFFFFFFFF)
        -- 0x000456c8 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000456cc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000456d0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000456d4 LW
        S.R16 = S.mem[(S.R14 + (0))] or 0
        -- 0x000456d8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000456dc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000456e0 SUB
        S.R15 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x000456e4 LW
        S.R17 = S.mem[(S.R14 + (4))] or 0
        -- 0x000456e8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45710 else S.pc = 0x456ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4569c] = 20

EsoDoom.AotBlocks[0x456ec] = function(S)
        -- 0x000456ec LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456f0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000456f4 ADDI
        S.R13 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x000456f8 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000456fc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x00045700 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00045704 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00045708 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004570c BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x457b0 else S.pc = 0x45710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x456ec] = 9

EsoDoom.AotBlocks[0x45710] = function(S)
        -- 0x00045710 LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x00045714 BEQ
        if S.R14 == S.R0 then S.pc = 0x457a0 else S.pc = 0x45718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45710] = 2

EsoDoom.AotBlocks[0x45718] = function(S)
        -- 0x00045718 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004571c LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045720 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045724 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045728 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004572c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045730 SUB
        S.R15 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00045734 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x457a0 else S.pc = 0x45738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45718] = 8

EsoDoom.AotBlocks[0x45738] = function(S)
        -- 0x00045738 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004573c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045740 ADDI
        S.R12 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00045744 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00045748 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R6), 0xFFFFFFFF)
        -- 0x0004574c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00045750 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00045754 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00045758 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x457a0 else S.pc = 0x4575c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45738] = 9

EsoDoom.AotBlocks[0x4575c] = function(S)
        -- 0x0004575c LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045760 LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045764 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045768 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004576c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045770 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045774 SUB
        S.R15 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x00045778 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x457a0 else S.pc = 0x4577c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4575c] = 8

EsoDoom.AotBlocks[0x4577c] = function(S)
        -- 0x0004577c LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045780 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045784 ADDI
        S.R12 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x00045788 SLLI
        S.R14 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0004578c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x00045790 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00045794 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00045798 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004579c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4580c else S.pc = 0x457a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4577c] = 9

EsoDoom.AotBlocks[0x457a0] = function(S)
        -- 0x000457a0 LUI
        S.R15 = 0x6a000
        -- 0x000457a4 ADDI
        S.R11 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000457a8 ADDI
        S.R10 = BitAnd((S.R15 + (716)), 0xFFFFFFFF)
        -- 0x000457ac JAL
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x457a0] = 4

EsoDoom.AotBlocks[0x457b0] = function(S)
        -- 0x000457b0 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457b4 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457b8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000457bc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000457c0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000457c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000457c8 SUB
        S.R15 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x000457cc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45710 else S.pc = 0x457d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x457b0] = 8

EsoDoom.AotBlocks[0x457d0] = function(S)
        -- 0x000457d0 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457d4 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000457d8 ADDI
        S.R13 = BitAnd((S.R0 + (199)), 0xFFFFFFFF)
        -- 0x000457dc SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x000457e0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000457e4 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000457e8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000457ec ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000457f0 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45710 else S.pc = 0x457f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x457d0] = 9

EsoDoom.AotBlocks[0x457f4] = function(S)
        -- 0x000457f4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000457f8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000457fc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045800 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00045804 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00045808 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x457f4] = 6

EsoDoom.AotBlocks[0x457f8] = function(S)
        -- 0x000457f8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000457fc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045800 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00045804 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00045808 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x457f8] = 5

EsoDoom.AotBlocks[0x4580c] = function(S)
        -- 0x0004580c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045810 JAL
        S.pc = 0x457f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4580c] = 2

EsoDoom.AotBlocks[0x45814] = function(S)
        -- 0x00045814 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45a48 else S.pc = 0x45818 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45814] = 1

EsoDoom.AotBlocks[0x45818] = function(S)
        -- 0x00045818 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0004581c LUI
        S.R15 = 0x1000
        -- 0x00045820 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00045824 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00045828 ADDI
        S.R15 = BitAnd((S.R15 + (-497)), 0xFFFFFFFF)
        -- 0x0004582c ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00045830 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4598c else S.pc = 0x45834 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45818] = 7

EsoDoom.AotBlocks[0x45834] = function(S)
        -- 0x00045834 LUI
        S.R15 = 0x88889000
        -- 0x00045838 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0004583c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00045840 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00045844 LUI
        S.R19 = 0x4cc000
        -- 0x00045848 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004584c ADDI
        S.R15 = BitAnd((S.R15 + (-1911)), 0xFFFFFFFF)
        -- 0x00045850 LUI
        S.R21 = 0x66666000
        -- 0x00045854 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00045858 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0004585c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00045860 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00045864 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00045868 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0004586c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00045870 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00045874 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00045878 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004587c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00045880 ADDI
        S.R19 = BitAnd((S.R19 + (-1636)), 0xFFFFFFFF)
        -- 0x00045884 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00045888 ADDI
        S.R21 = BitAnd((S.R21 + (1639)), 0xFFFFFFFF)
        -- 0x0004588c DIV
        do local a = S.R23; local b = S.R22; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x00045890 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00045894 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045898 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004589c SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x000458a0 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x000458a4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000458a8 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x000458ac SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x000458b0 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R9 = math.floor(p / 0x100000000) end
        -- 0x000458b4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000458b8 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000458bc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x000458c0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x000458c4 SLLI
        S.R15 = BitAnd((S.R9 * 16), 0xFFFFFFFF)
        -- 0x000458c8 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000458cc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000458d0 SUB
        S.R9 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000458d4 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000458d8 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45984 else S.pc = 0x458dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45834] = 42

EsoDoom.AotBlocks[0x4588c] = function(S)
        -- 0x0004588c DIV
        do local a = S.R23; local b = S.R22; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x00045890 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00045894 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045898 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004589c SLLI
        S.R8 = BitAnd((S.R8 * 256), 0xFFFFFFFF)
        -- 0x000458a0 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x000458a4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000458a8 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x000458ac SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x000458b0 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R9 = math.floor(p / 0x100000000) end
        -- 0x000458b4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000458b8 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000458bc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x000458c0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x000458c4 SLLI
        S.R15 = BitAnd((S.R9 * 16), 0xFFFFFFFF)
        -- 0x000458c8 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000458cc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000458d0 SUB
        S.R9 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000458d4 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000458d8 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45984 else S.pc = 0x458dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4588c] = 20

EsoDoom.AotBlocks[0x458dc] = function(S)
        -- 0x000458dc ADDI
        S.R24 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000458e0 JAL
        S.pc = 0x458e8
        return
end
EsoDoom.AotBlockInsnCounts[0x458dc] = 2

EsoDoom.AotBlocks[0x458e4] = function(S)
        -- 0x000458e4 ADDI
        S.R24 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000458e8 MULH
        do local a = S.R15; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R26 = math.floor(p / 0x100000000) end
        -- 0x000458ec SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000458f0 SUB
        S.R27 = BitAnd((S.R27 - S.R8), 0xFFFFFFFF)
        -- 0x000458f4 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000458f8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000458fc SRAI
        S.R26 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R26, 2), 0xFFFFFFFF)
        -- 0x00045900 SUB
        S.R26 = BitAnd((S.R26 - S.R14), 0xFFFFFFFF)
        -- 0x00045904 SLLI
        S.R14 = BitAnd((S.R26 * 4), 0xFFFFFFFF)
        -- 0x00045908 ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x0004590c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00045910 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00045914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045918 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0004591c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045920 JAL
        S.R1 = 0x45924
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x458e4] = 16

EsoDoom.AotBlocks[0x458e8] = function(S)
        -- 0x000458e8 MULH
        do local a = S.R15; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R26 = math.floor(p / 0x100000000) end
        -- 0x000458ec SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000458f0 SUB
        S.R27 = BitAnd((S.R27 - S.R8), 0xFFFFFFFF)
        -- 0x000458f4 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000458f8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000458fc SRAI
        S.R26 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R26, 2), 0xFFFFFFFF)
        -- 0x00045900 SUB
        S.R26 = BitAnd((S.R26 - S.R14), 0xFFFFFFFF)
        -- 0x00045904 SLLI
        S.R14 = BitAnd((S.R26 * 4), 0xFFFFFFFF)
        -- 0x00045908 ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x0004590c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00045910 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00045914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045918 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0004591c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045920 JAL
        S.R1 = 0x45924
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x458e8] = 15

EsoDoom.AotBlocks[0x45924] = function(S)
        -- 0x00045924 ADDI
        S.R15 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00045928 BNE
        if S.R24 ~= S.R20 then S.pc = 0x458e4 else S.pc = 0x4592c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45924] = 2

EsoDoom.AotBlocks[0x4592c] = function(S)
        -- 0x0004592c BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45a30 else S.pc = 0x45930 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4592c] = 1

EsoDoom.AotBlocks[0x45930] = function(S)
        -- 0x00045930 SLLI
        S.R8 = BitAnd((S.R22 * 16), 0xFFFFFFFF)
        -- 0x00045934 SUB
        S.R8 = BitAnd((S.R8 - S.R22), 0xFFFFFFFF)
        -- 0x00045938 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0004593c BEQ
        if S.R22 == S.R20 then S.pc = 0x459bc else S.pc = 0x45940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45930] = 4

EsoDoom.AotBlocks[0x45940] = function(S)
        -- 0x00045940 DIV
        do local a = S.R23; local b = S.R8; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00045944 BNE
        if S.R15 ~= S.R0 then S.pc = 0x459fc else S.pc = 0x45948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45940] = 2

EsoDoom.AotBlocks[0x45948] = function(S)
        -- 0x00045948 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004594c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00045950 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00045954 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00045958 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004595c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00045960 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00045964 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00045968 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004596c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00045970 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00045974 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00045978 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004597c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00045980 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45948] = 15

EsoDoom.AotBlocks[0x45984] = function(S)
        -- 0x00045984 SUB
        S.R15 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00045988 JAL
        S.pc = 0x458dc
        return
end
EsoDoom.AotBlockInsnCounts[0x45984] = 2

EsoDoom.AotBlocks[0x4598c] = function(S)
        -- 0x0004598c LW
        S.R12 = S.mem[(S.R3 + (604))] or 0
        -- 0x00045990 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00045994 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045998 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004599c SLLI
        S.R10 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000459a0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x000459a4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000459a8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000459ac SUB
        S.R10 = BitAnd((S.R27 - S.R10), 0xFFFFFFFF)
        -- 0x000459b0 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000459b4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000459b8 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4598c] = 12

EsoDoom.AotBlocks[0x459bc] = function(S)
        -- 0x000459bc LW
        S.R12 = S.mem[(S.R3 + (648))] or 0
        -- 0x000459c0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000459c4 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000459c8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000459cc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000459d0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000459d4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000459d8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000459dc SUB
        S.R27 = BitAnd((S.R27 - S.R15), 0xFFFFFFFF)
        -- 0x000459e0 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000459e4 JAL
        S.R1 = 0x459e8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x459bc] = 11

EsoDoom.AotBlocks[0x459e8] = function(S)
        -- 0x000459e8 ADDI
        S.R15 = BitAnd((S.R23 + (59)), 0xFFFFFFFF)
        -- 0x000459ec ADDI
        S.R14 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x000459f0 BGEU
        if S.R14 >= S.R15 then S.pc = 0x45948 else S.pc = 0x459f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x459e8] = 3

EsoDoom.AotBlocks[0x459f4] = function(S)
        -- 0x000459f4 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000459f8 JAL
        S.pc = 0x4588c
        return
end
EsoDoom.AotBlockInsnCounts[0x459f4] = 2

EsoDoom.AotBlocks[0x459fc] = function(S)
        -- 0x000459fc LW
        S.R12 = S.mem[(S.R3 + (648))] or 0
        -- 0x00045a00 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00045a04 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00045a08 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045a0c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045a10 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045a14 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00045a18 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045a1c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045a20 SUB
        S.R27 = BitAnd((S.R27 - S.R15), 0xFFFFFFFF)
        -- 0x00045a24 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045a28 JAL
        S.R1 = 0x45a2c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x459fc] = 12

EsoDoom.AotBlocks[0x45a2c] = function(S)
        -- 0x00045a2c JAL
        S.pc = 0x4588c
        return
end
EsoDoom.AotBlockInsnCounts[0x45a2c] = 1

EsoDoom.AotBlocks[0x45a30] = function(S)
        -- 0x00045a30 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x00045a34 ADDI
        S.R27 = BitAnd((S.R27 + (-8)), 0xFFFFFFFF)
        -- 0x00045a38 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00045a3c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00045a40 JAL
        S.R1 = 0x45a44
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45a30] = 5

EsoDoom.AotBlocks[0x45a44] = function(S)
        -- 0x00045a44 JAL
        S.pc = 0x45930
        return
end
EsoDoom.AotBlockInsnCounts[0x45a44] = 1

EsoDoom.AotBlocks[0x45a48] = function(S)
        -- 0x00045a48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a48] = 1

EsoDoom.AotBlocks[0x45a4c] = function(S)
        -- 0x00045a4c JAL
        S.pc = 0x44878
        return
end
EsoDoom.AotBlockInsnCounts[0x45a4c] = 1

EsoDoom.AotBlocks[0x45a50] = function(S)
        -- 0x00045a50 LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x00045a54 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00045a58 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045a5c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045a60 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00045a64 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00045a68 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00045a6c JAL
        S.R1 = 0x45a70
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45a50] = 8

EsoDoom.AotBlocks[0x45a70] = function(S)
        -- 0x00045a70 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045a74 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045a78 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045a7c BEQ
        if S.R14 == S.R15 then S.pc = 0x45c58 else S.pc = 0x45a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a70] = 4

EsoDoom.AotBlocks[0x45a80] = function(S)
        -- 0x00045a80 LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x00045a84 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45b54 else S.pc = 0x45a88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a80] = 2

EsoDoom.AotBlocks[0x45a88] = function(S)
        -- 0x00045a88 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00045a8c LUI
        S.R9 = 0x7c000
        -- 0x00045a90 ADDI
        S.R9 = BitAnd((S.R9 + (-940)), 0xFFFFFFFF)
        -- 0x00045a94 SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00045a98 ADD
        S.R15 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x00045a9c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045aa0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00045aa4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00045aa8 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45afc else S.pc = 0x45aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45a88] = 9

EsoDoom.AotBlocks[0x45aac] = function(S)
        -- 0x00045aac LUI
        S.R20 = 0x7c000
        -- 0x00045ab0 ADDI
        S.R20 = BitAnd((S.R20 + (-956)), 0xFFFFFFFF)
        -- 0x00045ab4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045ab8 ADD
        S.R14 = BitAnd((S.R20 + S.R12), 0xFFFFFFFF)
        -- 0x00045abc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045ac0 SLLI
        S.R15 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x00045ac4 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x00045ac8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00045acc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00045ad0 LW
        S.R13 = S.mem[(S.R15 + (48))] or 0
        -- 0x00045ad4 ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00045ad8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00045adc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00045ae0 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45c14 else S.pc = 0x45ae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45aac] = 14

EsoDoom.AotBlocks[0x45ab8] = function(S)
        -- 0x00045ab8 ADD
        S.R14 = BitAnd((S.R20 + S.R12), 0xFFFFFFFF)
        -- 0x00045abc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045ac0 SLLI
        S.R15 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x00045ac4 SUB
        S.R15 = BitAnd((S.R15 - S.R19), 0xFFFFFFFF)
        -- 0x00045ac8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00045acc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00045ad0 LW
        S.R13 = S.mem[(S.R15 + (48))] or 0
        -- 0x00045ad4 ADDI
        S.R14 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00045ad8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00045adc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00045ae0 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45c14 else S.pc = 0x45ae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ab8] = 11

EsoDoom.AotBlocks[0x45ae4] = function(S)
        -- 0x00045ae4 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00045ae8 BLT
        do local a = S.R19; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45ab8 else S.pc = 0x45aec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ae4] = 2

EsoDoom.AotBlocks[0x45aec] = function(S)
        -- 0x00045aec LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045af0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045af4 BEQ
        if S.R14 == S.R15 then S.pc = 0x45c4c else S.pc = 0x45af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45aec] = 3

EsoDoom.AotBlocks[0x45af8] = function(S)
        -- 0x00045af8 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45b48 else S.pc = 0x45afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45af8] = 1

EsoDoom.AotBlocks[0x45afc] = function(S)
        -- 0x00045afc LW
        S.R19 = S.mem[(S.R11 + (8))] or 0
        -- 0x00045b00 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045b04 BEQ
        if S.R19 == S.R15 then S.pc = 0x45c78 else S.pc = 0x45b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45afc] = 3

EsoDoom.AotBlocks[0x45b08] = function(S)
        -- 0x00045b08 BLT
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45b2c else S.pc = 0x45b0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b08] = 1

EsoDoom.AotBlocks[0x45b0c] = function(S)
        -- 0x00045b0c ADDI
        S.R20 = BitAnd((S.R3 + (656)), 0xFFFFFFFF)
        -- 0x00045b10 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00045b14 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045b18 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00045b1c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045b20 JAL
        S.R1 = 0x45b24
        S.pc = 0x4569c
        return
end
EsoDoom.AotBlockInsnCounts[0x45b0c] = 6

EsoDoom.AotBlocks[0x45b14] = function(S)
        -- 0x00045b14 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00045b18 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00045b1c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00045b20 JAL
        S.R1 = 0x45b24
        S.pc = 0x4569c
        return
end
EsoDoom.AotBlockInsnCounts[0x45b14] = 4

EsoDoom.AotBlocks[0x45b24] = function(S)
        -- 0x00045b24 BGE
        do local a = S.R19; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45b14 else S.pc = 0x45b28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b24] = 1

EsoDoom.AotBlocks[0x45b28] = function(S)
        -- 0x00045b28 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045b2c LW
        S.R15 = S.mem[(S.R11 + (4))] or 0
        -- 0x00045b30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x45c88 else S.pc = 0x45b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b28] = 3

EsoDoom.AotBlocks[0x45b2c] = function(S)
        -- 0x00045b2c LW
        S.R15 = S.mem[(S.R11 + (4))] or 0
        -- 0x00045b30 BNE
        if S.R15 ~= S.R0 then S.pc = 0x45c88 else S.pc = 0x45b34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b2c] = 2

EsoDoom.AotBlocks[0x45b34] = function(S)
        -- 0x00045b34 LW
        S.R15 = S.mem[(S.R3 + (572))] or 0
        -- 0x00045b38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x45c9c else S.pc = 0x45b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b34] = 2

EsoDoom.AotBlocks[0x45b3c] = function(S)
        -- 0x00045b3c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045b40 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045b44 BEQ
        if S.R14 == S.R15 then S.pc = 0x45cbc else S.pc = 0x45b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b3c] = 3

EsoDoom.AotBlocks[0x45b48] = function(S)
        -- 0x00045b48 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00045b4c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045b50 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00045b54 LW
        S.R12 = S.mem[(S.R3 + (636))] or 0
        -- 0x00045b58 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045b5c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045b60 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045b64 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045b68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045b6c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045b70 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045b74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045b78 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045b7c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045b80 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045b84 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045b88 JAL
        S.R1 = 0x45b8c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45b48] = 17

EsoDoom.AotBlocks[0x45b54] = function(S)
        -- 0x00045b54 LW
        S.R12 = S.mem[(S.R3 + (636))] or 0
        -- 0x00045b58 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045b5c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045b60 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045b64 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045b68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045b6c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045b70 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045b74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045b78 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045b7c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045b80 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045b84 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045b88 JAL
        S.R1 = 0x45b8c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45b54] = 14

EsoDoom.AotBlocks[0x45b8c] = function(S)
        -- 0x00045b8c LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045b90 LW
        S.R15 = S.mem[(S.R3 + (580))] or 0
        -- 0x00045b94 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x00045b98 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00045b9c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00045ba0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045ba4 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045ba8 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045bac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045bb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00045bb4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045bb8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045bbc SLLI
        S.R11 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00045bc0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00045bc4 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45bcc else S.pc = 0x45bc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45b8c] = 15

EsoDoom.AotBlocks[0x45bc8] = function(S)
        -- 0x00045bc8 ADDI
        S.R11 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00045bcc LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045bd0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045bd4 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045bd8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045bdc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045be0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045be4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045be8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00045bec SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045bf0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045bf4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00045bf8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045bfc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00045c00 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045c04 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00045c08 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045c0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00045c10 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45bc8] = 19

EsoDoom.AotBlocks[0x45bcc] = function(S)
        -- 0x00045bcc LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045bd0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00045bd4 ADDI
        S.R14 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00045bd8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00045bdc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00045be0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00045be4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00045be8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00045bec SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00045bf0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045bf4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00045bf8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00045bfc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00045c00 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00045c04 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00045c08 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x00045c0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00045c10 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45bcc] = 18

EsoDoom.AotBlocks[0x45c14] = function(S)
        -- 0x00045c14 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00045c18 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045c1c LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00045c20 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00045c24 JAL
        S.R1 = 0x45c28
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x45c14] = 5

EsoDoom.AotBlocks[0x45c28] = function(S)
        -- 0x00045c28 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045c2c LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x00045c30 SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00045c34 ADD
        S.R15 = BitAnd((S.R9 + S.R12), 0xFFFFFFFF)
        -- 0x00045c38 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045c3c BLT
        do local a = S.R19; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45ab8 else S.pc = 0x45c40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c28] = 6

EsoDoom.AotBlocks[0x45c40] = function(S)
        -- 0x00045c40 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045c44 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045c48 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45af8 else S.pc = 0x45c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c40] = 3

EsoDoom.AotBlocks[0x45c4c] = function(S)
        -- 0x00045c4c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00045c50 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045c54 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00045c58 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045c5c ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00045c60 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45b54 else S.pc = 0x45c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c4c] = 6

EsoDoom.AotBlocks[0x45c58] = function(S)
        -- 0x00045c58 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045c5c ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00045c60 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45b54 else S.pc = 0x45c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c58] = 3

EsoDoom.AotBlocks[0x45c64] = function(S)
        -- 0x00045c64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00045c68 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00045c6c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00045c70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00045c74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c64] = 5

EsoDoom.AotBlocks[0x45c78] = function(S)
        -- 0x00045c78 LW
        S.R19 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045c7c ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00045c80 BGE
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x45b0c else S.pc = 0x45c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c78] = 3

EsoDoom.AotBlocks[0x45c84] = function(S)
        -- 0x00045c84 JAL
        S.pc = 0x45b2c
        return
end
EsoDoom.AotBlockInsnCounts[0x45c84] = 1

EsoDoom.AotBlocks[0x45c88] = function(S)
        -- 0x00045c88 ADDI
        S.R11 = BitAnd((S.R3 + (656)), 0xFFFFFFFF)
        -- 0x00045c8c ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00045c90 JAL
        S.R1 = 0x45c94
        S.pc = 0x4569c
        return
end
EsoDoom.AotBlockInsnCounts[0x45c88] = 3

EsoDoom.AotBlocks[0x45c94] = function(S)
        -- 0x00045c94 LW
        S.R15 = S.mem[(S.R3 + (572))] or 0
        -- 0x00045c98 BEQ
        if S.R15 == S.R0 then S.pc = 0x45b3c else S.pc = 0x45c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45c94] = 2

EsoDoom.AotBlocks[0x45c9c] = function(S)
        -- 0x00045c9c LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045ca0 LUI
        S.R11 = 0x4cc000
        -- 0x00045ca4 ADDI
        S.R11 = BitAnd((S.R11 + (-1596)), 0xFFFFFFFF)
        -- 0x00045ca8 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045cac JAL
        S.R1 = 0x45cb0
        S.pc = 0x4569c
        return
end
EsoDoom.AotBlockInsnCounts[0x45c9c] = 5

EsoDoom.AotBlocks[0x45cb0] = function(S)
        -- 0x00045cb0 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045cb4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045cb8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45b48 else S.pc = 0x45cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cb0] = 3

EsoDoom.AotBlocks[0x45cbc] = function(S)
        -- 0x00045cbc LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045cc0 ADDI
        S.R15 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00045cc4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00045cc8 LW
        S.R14 = S.mem[(S.R11 + (12))] or 0
        -- 0x00045ccc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045cd0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00045cd4 BNE
        if S.R14 ~= S.R15 then S.pc = 0x45b54 else S.pc = 0x45cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cbc] = 7

EsoDoom.AotBlocks[0x45cd8] = function(S)
        -- 0x00045cd8 JAL
        S.pc = 0x45c64
        return
end
EsoDoom.AotBlockInsnCounts[0x45cd8] = 1

EsoDoom.AotBlocks[0x45cdc] = function(S)
        -- 0x00045cdc LUI
        S.R15 = 0x498000
        -- 0x00045ce0 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00045ce4 SW
        S.mem[(S.R3 + (696))] = S.R0
        -- 0x00045ce8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045cec ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00045cf0 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00045cf4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00045cf8 SW
        S.mem[(S.R3 + (668))] = S.R12
        -- 0x00045cfc SW
        S.mem[(S.R3 + (568))] = S.R10
        -- 0x00045d00 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045d04 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00045d08 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045d0c BNE
        if S.R14 ~= S.R0 then S.pc = 0x45d30 else S.pc = 0x45d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45cdc] = 13

EsoDoom.AotBlocks[0x45d10] = function(S)
        -- 0x00045d10 BNE
        if S.R13 ~= S.R0 then S.pc = 0x45d70 else S.pc = 0x45d14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d10] = 1

EsoDoom.AotBlocks[0x45d14] = function(S)
        -- 0x00045d14 BNE
        if S.R12 ~= S.R0 then S.pc = 0x45e2c else S.pc = 0x45d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d14] = 1

EsoDoom.AotBlocks[0x45d18] = function(S)
        -- 0x00045d18 BEQ
        if S.R11 == S.R0 then S.pc = 0x45d54 else S.pc = 0x45d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d18] = 1

EsoDoom.AotBlocks[0x45d1c] = function(S)
        -- 0x00045d1c LUI
        S.R14 = 0x4cc000
        -- 0x00045d20 LUI
        S.R15 = 0x4cc000
        -- 0x00045d24 SW
        S.mem[(S.R14 + (-1692))] = S.R0
        -- 0x00045d28 SW
        S.mem[(S.R15 + (-1740))] = S.R0
        -- 0x00045d2c JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45d1c] = 5

EsoDoom.AotBlocks[0x45d30] = function(S)
        -- 0x00045d30 BNE
        if S.R13 ~= S.R0 then S.pc = 0x45dc0 else S.pc = 0x45d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d30] = 1

EsoDoom.AotBlocks[0x45d34] = function(S)
        -- 0x00045d34 LUI
        S.R15 = 0x4cc000
        -- 0x00045d38 BNE
        if S.R12 ~= S.R0 then S.pc = 0x45e90 else S.pc = 0x45d3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d34] = 2

EsoDoom.AotBlocks[0x45d3c] = function(S)
        -- 0x00045d3c LUI
        S.R14 = 0x4cc000
        -- 0x00045d40 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045d44 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045d48 BNE
        if S.R11 ~= S.R0 then S.pc = 0x45f2c else S.pc = 0x45d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d3c] = 4

EsoDoom.AotBlocks[0x45d4c] = function(S)
        -- 0x00045d4c SW
        S.mem[(S.R15 + (60))] = S.R0
        -- 0x00045d50 SW
        S.mem[(S.R14 + (12))] = S.R0
        -- 0x00045d54 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045d58 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045d5c BEQ
        if S.R14 == S.R15 then S.pc = 0x45dbc else S.pc = 0x45d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d4c] = 5

EsoDoom.AotBlocks[0x45d54] = function(S)
        -- 0x00045d54 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045d58 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045d5c BEQ
        if S.R14 == S.R15 then S.pc = 0x45dbc else S.pc = 0x45d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d54] = 3

EsoDoom.AotBlocks[0x45d60] = function(S)
        -- 0x00045d60 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045d64 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045d68 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45dbc else S.pc = 0x45d6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d60] = 3

EsoDoom.AotBlocks[0x45d6c] = function(S)
        -- 0x00045d6c JAL
        S.pc = 0x44558
        return
end
EsoDoom.AotBlockInsnCounts[0x45d6c] = 1

EsoDoom.AotBlocks[0x45d70] = function(S)
        -- 0x00045d70 LUI
        S.R15 = 0x4cc000
        -- 0x00045d74 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045d78 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00045d7c BEQ
        if S.R12 == S.R0 then S.pc = 0x45ec0 else S.pc = 0x45d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d70] = 4

EsoDoom.AotBlocks[0x45d80] = function(S)
        -- 0x00045d80 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00045d84 BEQ
        if S.R11 == S.R0 then S.pc = 0x45f40 else S.pc = 0x45d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45d80] = 2

EsoDoom.AotBlocks[0x45d88] = function(S)
        -- 0x00045d88 LUI
        S.R14 = 0x4cc000
        -- 0x00045d8c ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045d90 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045d94 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045d98 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045d9c SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045da0 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045da4 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045da8 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045dac SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045db0 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045db4 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045db8 JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45d88] = 13

EsoDoom.AotBlocks[0x45db0] = function(S)
        -- 0x00045db0 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045db4 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045db8 JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45db0] = 3

EsoDoom.AotBlocks[0x45dbc] = function(S)
        -- 0x00045dbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45dbc] = 1

EsoDoom.AotBlocks[0x45dc0] = function(S)
        -- 0x00045dc0 LUI
        S.R15 = 0x4cc000
        -- 0x00045dc4 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045dc8 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00045dcc BEQ
        if S.R12 == S.R0 then S.pc = 0x45e5c else S.pc = 0x45dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45dc0] = 4

EsoDoom.AotBlocks[0x45dd0] = function(S)
        -- 0x00045dd0 LUI
        S.R14 = 0x4cc000
        -- 0x00045dd4 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00045dd8 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045ddc BEQ
        if S.R11 == S.R0 then S.pc = 0x45ed0 else S.pc = 0x45de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45dd0] = 4

EsoDoom.AotBlocks[0x45de0] = function(S)
        -- 0x00045de0 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045de4 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045de8 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045dec SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045df0 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045df4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045df8 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045dfc SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e00 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e04 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045e08 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045e0c SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045e10 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045e14 BEQ
        if S.R13 == S.R0 then S.pc = 0x45e1c else S.pc = 0x45e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45de0] = 14

EsoDoom.AotBlocks[0x45df0] = function(S)
        -- 0x00045df0 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045df4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045df8 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045dfc SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e00 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e04 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045e08 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045e0c SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045e10 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045e14 BEQ
        if S.R13 == S.R0 then S.pc = 0x45e1c else S.pc = 0x45e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45df0] = 10

EsoDoom.AotBlocks[0x45e04] = function(S)
        -- 0x00045e04 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045e08 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045e0c SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045e10 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045e14 BEQ
        if S.R13 == S.R0 then S.pc = 0x45e1c else S.pc = 0x45e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e04] = 5

EsoDoom.AotBlocks[0x45e18] = function(S)
        -- 0x00045e18 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045e1c SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045e20 BEQ
        if S.R11 == S.R0 then S.pc = 0x45d4c else S.pc = 0x45e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e18] = 3

EsoDoom.AotBlocks[0x45e1c] = function(S)
        -- 0x00045e1c SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045e20 BEQ
        if S.R11 == S.R0 then S.pc = 0x45d4c else S.pc = 0x45e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e1c] = 2

EsoDoom.AotBlocks[0x45e24] = function(S)
        -- 0x00045e24 SW
        S.mem[(S.R15 + (56))] = S.R0
        -- 0x00045e28 JAL
        S.pc = 0x45d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x45e24] = 2

EsoDoom.AotBlocks[0x45e2c] = function(S)
        -- 0x00045e2c LUI
        S.R15 = 0x4cc000
        -- 0x00045e30 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045e34 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045e38 BEQ
        if S.R11 == S.R0 then S.pc = 0x45eb4 else S.pc = 0x45e3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e2c] = 4

EsoDoom.AotBlocks[0x45e3c] = function(S)
        -- 0x00045e3c LUI
        S.R14 = 0x4cc000
        -- 0x00045e40 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045e44 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045e48 SW
        S.mem[(S.R15 + (36))] = S.R0
        -- 0x00045e4c SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045e50 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045e54 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045e58 JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45e3c] = 8

EsoDoom.AotBlocks[0x45e5c] = function(S)
        -- 0x00045e5c LUI
        S.R14 = 0x4cc000
        -- 0x00045e60 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045e64 BEQ
        if S.R11 == S.R0 then S.pc = 0x45f04 else S.pc = 0x45e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e5c] = 3

EsoDoom.AotBlocks[0x45e68] = function(S)
        -- 0x00045e68 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045e6c SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045e70 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045e74 SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045e78 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045e7c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045e80 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045e84 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045e88 SW
        S.mem[(S.R15 + (56))] = S.R0
        -- 0x00045e8c JAL
        S.pc = 0x45d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x45e68] = 10

EsoDoom.AotBlocks[0x45e90] = function(S)
        -- 0x00045e90 ADDI
        S.R15 = BitAnd((S.R15 + (-1732)), 0xFFFFFFFF)
        -- 0x00045e94 LUI
        S.R14 = 0x4cc000
        -- 0x00045e98 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045e9c ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045ea0 BEQ
        if S.R11 == S.R0 then S.pc = 0x45ef4 else S.pc = 0x45ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45e90] = 5

EsoDoom.AotBlocks[0x45ea4] = function(S)
        -- 0x00045ea4 SW
        S.mem[(S.R15 + (24))] = S.R0
        -- 0x00045ea8 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045eac SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045eb0 JAL
        S.pc = 0x45e04
        return
end
EsoDoom.AotBlockInsnCounts[0x45ea4] = 4

EsoDoom.AotBlocks[0x45eb4] = function(S)
        -- 0x00045eb4 LUI
        S.R15 = 0x4cc000
        -- 0x00045eb8 SW
        S.mem[(S.R15 + (-1744))] = S.R0
        -- 0x00045ebc JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45eb4] = 3

EsoDoom.AotBlocks[0x45ec0] = function(S)
        -- 0x00045ec0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x45f14 else S.pc = 0x45ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ec0] = 1

EsoDoom.AotBlocks[0x45ec4] = function(S)
        -- 0x00045ec4 LUI
        S.R15 = 0x4cc000
        -- 0x00045ec8 SW
        S.mem[(S.R15 + (-1748))] = S.R0
        -- 0x00045ecc JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45ec4] = 3

EsoDoom.AotBlocks[0x45ed0] = function(S)
        -- 0x00045ed0 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045ed4 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045ed8 SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045edc SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045ee0 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045ee4 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045ee8 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045eec SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045ef0 JAL
        S.pc = 0x45d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x45ed0] = 9

EsoDoom.AotBlocks[0x45ef4] = function(S)
        -- 0x00045ef4 SW
        S.mem[(S.R15 + (28))] = S.R0
        -- 0x00045ef8 SW
        S.mem[(S.R15 + (52))] = S.R0
        -- 0x00045efc SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045f00 JAL
        S.pc = 0x45d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x45ef4] = 4

EsoDoom.AotBlocks[0x45f04] = function(S)
        -- 0x00045f04 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00045f08 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00045f0c SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045f10 JAL
        S.pc = 0x45d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x45f04] = 4

EsoDoom.AotBlocks[0x45f14] = function(S)
        -- 0x00045f14 LUI
        S.R14 = 0x4cc000
        -- 0x00045f18 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045f1c SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00045f20 SW
        S.mem[(S.R15 + (32))] = S.R0
        -- 0x00045f24 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045f28 JAL
        S.pc = 0x45db0
        return
end
EsoDoom.AotBlockInsnCounts[0x45f14] = 6

EsoDoom.AotBlocks[0x45f2c] = function(S)
        -- 0x00045f2c SW
        S.mem[(S.R15 + (40))] = S.R0
        -- 0x00045f30 SW
        S.mem[(S.R15 + (44))] = S.R0
        -- 0x00045f34 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x00045f38 SW
        S.mem[(S.R15 + (56))] = S.R0
        -- 0x00045f3c JAL
        S.pc = 0x45d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x45f2c] = 5

EsoDoom.AotBlocks[0x45f40] = function(S)
        -- 0x00045f40 LUI
        S.R14 = 0x4cc000
        -- 0x00045f44 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x00045f48 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00045f4c SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x00045f50 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x00045f54 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x00045f58 JAL
        S.pc = 0x45d54
        return
end
EsoDoom.AotBlockInsnCounts[0x45f40] = 7

EsoDoom.AotBlocks[0x45f5c] = function(S)
        -- 0x00045f5c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00045f60 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00045f64 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00045f68 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045f6c BEQ
        if S.R14 == S.R15 then S.pc = 0x45f80 else S.pc = 0x45f70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f5c] = 5

EsoDoom.AotBlocks[0x45f70] = function(S)
        -- 0x00045f70 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00045f74 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00045f78 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45f80 else S.pc = 0x45f7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f70] = 3

EsoDoom.AotBlocks[0x45f7c] = function(S)
        -- 0x00045f7c JAL
        S.R1 = 0x45f80
        S.pc = 0x4468c
        return
end
EsoDoom.AotBlockInsnCounts[0x45f7c] = 1

EsoDoom.AotBlocks[0x45f80] = function(S)
        -- 0x00045f80 LW
        S.R11 = S.mem[(S.R3 + (704))] or 0
        -- 0x00045f84 LW
        S.R15 = S.mem[(S.R3 + (568))] or 0
        -- 0x00045f88 BEQ
        if S.R11 == S.R0 then S.pc = 0x45fdc else S.pc = 0x45f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f80] = 3

EsoDoom.AotBlocks[0x45f8c] = function(S)
        -- 0x00045f8c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045f90 BEQ
        if S.R15 == S.R12 then S.pc = 0x461e4 else S.pc = 0x45f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f8c] = 2

EsoDoom.AotBlocks[0x45f94] = function(S)
        -- 0x00045f94 LUI
        S.R15 = 0x498000
        -- 0x00045f98 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00045f9c LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00045fa0 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00045fa4 LW
        S.R6 = S.mem[(S.R15 + (0))] or 0
        -- 0x00045fa8 LW
        S.R17 = S.mem[(S.R15 + (4))] or 0
        -- 0x00045fac BNE
        if S.R12 ~= S.R0 then S.pc = 0x46208 else S.pc = 0x45fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45f94] = 7

EsoDoom.AotBlocks[0x45fb0] = function(S)
        -- 0x00045fb0 BNE
        if S.R6 ~= S.R0 then S.pc = 0x463a4 else S.pc = 0x45fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fb0] = 1

EsoDoom.AotBlocks[0x45fb4] = function(S)
        -- 0x00045fb4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x4680c else S.pc = 0x45fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fb4] = 1

EsoDoom.AotBlocks[0x45fb8] = function(S)
        -- 0x00045fb8 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00045fbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x46478 else S.pc = 0x45fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fb8] = 2

EsoDoom.AotBlocks[0x45fc0] = function(S)
        -- 0x00045fc0 LW
        S.R15 = S.mem[(S.R3 + (704))] or 0
        -- 0x00045fc4 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045fc8 SW
        S.mem[(S.R3 + (568))] = S.R12
        -- 0x00045fcc BNE
        if S.R15 ~= S.R0 then S.pc = 0x461e4 else S.pc = 0x45fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fc0] = 4

EsoDoom.AotBlocks[0x45fd0] = function(S)
        -- 0x00045fd0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00045fd4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00045fd8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fd0] = 3

EsoDoom.AotBlocks[0x45fdc] = function(S)
        -- 0x00045fdc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00045fe0 BEQ
        if S.R15 == S.R14 then S.pc = 0x46020 else S.pc = 0x45fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fdc] = 2

EsoDoom.AotBlocks[0x45fe4] = function(S)
        -- 0x00045fe4 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00045fe8 BEQ
        if S.R15 == S.R14 then S.pc = 0x45fd0 else S.pc = 0x45fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fe4] = 2

EsoDoom.AotBlocks[0x45fec] = function(S)
        -- 0x00045fec ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00045ff0 BEQ
        if S.R14 == S.R0 then S.pc = 0x45fd0 else S.pc = 0x45ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45fec] = 2

EsoDoom.AotBlocks[0x45ff4] = function(S)
        -- 0x00045ff4 LW
        S.R14 = S.mem[(S.R3 + (668))] or 0
        -- 0x00045ff8 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00045ffc SW
        S.mem[(S.R3 + (668))] = S.R14
        -- 0x00046000 BNE
        if S.R14 ~= S.R0 then S.pc = 0x45fd0 else S.pc = 0x46004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x45ff4] = 4

EsoDoom.AotBlocks[0x46004] = function(S)
        -- 0x00046004 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00046008 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004600c ADDI
        S.R14 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00046010 SW
        S.mem[(S.R3 + (568))] = S.R15
        -- 0x00046014 SW
        S.mem[(S.R3 + (668))] = S.R14
        -- 0x00046018 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004601c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46004] = 7

EsoDoom.AotBlocks[0x46020] = function(S)
        -- 0x00046020 LUI
        S.R15 = 0x498000
        -- 0x00046024 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00046028 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004602c LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046030 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00046034 LW
        S.R31 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046038 LW
        S.R7 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004603c LW
        S.R5 = S.mem[(S.R3 + (688))] or 0
        -- 0x00046040 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00046044 BNE
        if S.R28 ~= S.R0 then S.pc = 0x4606c else S.pc = 0x46048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46020] = 10

EsoDoom.AotBlocks[0x46048] = function(S)
        -- 0x00046048 BNE
        if S.R31 ~= S.R0 then S.pc = 0x46554 else S.pc = 0x4604c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46048] = 1

EsoDoom.AotBlocks[0x4604c] = function(S)
        -- 0x0004604c BNE
        if S.R7 ~= S.R0 then S.pc = 0x46b8c else S.pc = 0x46050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4604c] = 1

EsoDoom.AotBlocks[0x46050] = function(S)
        -- 0x00046050 BNE
        if S.R12 ~= S.R0 then S.pc = 0x46ca0 else S.pc = 0x46054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46050] = 1

EsoDoom.AotBlocks[0x46054] = function(S)
        -- 0x00046054 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00046058 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004605c SW
        S.mem[(S.R3 + (568))] = S.R15
        -- 0x00046060 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00046064 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00046068 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46054] = 6

EsoDoom.AotBlocks[0x4606c] = function(S)
        -- 0x0004606c LUI
        S.R16 = 0x4cc000
        -- 0x00046070 LUI
        S.R12 = 0x4cc000
        -- 0x00046074 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046078 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0004607c ADDI
        S.R29 = BitAnd((S.R5 + (20)), 0xFFFFFFFF)
        -- 0x00046080 ADDI
        S.R30 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00046084 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00046088 ADDI
        S.R6 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004608c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046090 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046094 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046098 BNE
        if S.R14 ~= S.R0 then S.pc = 0x46268 else S.pc = 0x4609c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4606c] = 12

EsoDoom.AotBlocks[0x46094] = function(S)
        -- 0x00046094 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046098 BNE
        if S.R14 ~= S.R0 then S.pc = 0x46268 else S.pc = 0x4609c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46094] = 2

EsoDoom.AotBlocks[0x4609c] = function(S)
        -- 0x0004609c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000460a0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000460a4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000460a8 ADDI
        S.R30 = BitAnd((S.R30 + (4)), 0xFFFFFFFF)
        -- 0x000460ac ADDI
        S.R29 = BitAnd((S.R29 + (44)), 0xFFFFFFFF)
        -- 0x000460b0 ADDI
        S.R17 = BitAnd((S.R17 + (16)), 0xFFFFFFFF)
        -- 0x000460b4 ADDI
        S.R6 = BitAnd((S.R6 + (40)), 0xFFFFFFFF)
        -- 0x000460b8 BNE
        if S.R10 ~= S.R14 then S.pc = 0x46094 else S.pc = 0x460bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4609c] = 8

EsoDoom.AotBlocks[0x460bc] = function(S)
        -- 0x000460bc BEQ
        if S.R31 == S.R0 then S.pc = 0x460f4 else S.pc = 0x460c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460bc] = 1

EsoDoom.AotBlocks[0x460c0] = function(S)
        -- 0x000460c0 LW
        S.R15 = S.mem[(S.R12 + (48))] or 0
        -- 0x000460c4 LW
        S.R14 = S.mem[(S.R5 + (140))] or 0
        -- 0x000460c8 BEQ
        if S.R15 == S.R14 then S.pc = 0x460f4 else S.pc = 0x460cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x460c0] = 3

EsoDoom.AotBlocks[0x460cc] = function(S)
        -- 0x000460cc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bc8 else S.pc = 0x460d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460cc] = 1

EsoDoom.AotBlocks[0x460d0] = function(S)
        -- 0x000460d0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000460d4 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000460d8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460e0 else S.pc = 0x460dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460d0] = 3

EsoDoom.AotBlocks[0x460d4] = function(S)
        -- 0x000460d4 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000460d8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460e0 else S.pc = 0x460dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460d4] = 2

EsoDoom.AotBlocks[0x460dc] = function(S)
        -- 0x000460dc ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000460e0 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000460e4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460ec else S.pc = 0x460e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460dc] = 3

EsoDoom.AotBlocks[0x460e0] = function(S)
        -- 0x000460e0 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000460e4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x460ec else S.pc = 0x460e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x460e0] = 2

EsoDoom.AotBlocks[0x460e8] = function(S)
        -- 0x000460e8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000460ec SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x000460f0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000460f4 BEQ
        if S.R7 == S.R0 then S.pc = 0x4612c else S.pc = 0x460f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460e8] = 4

EsoDoom.AotBlocks[0x460ec] = function(S)
        -- 0x000460ec SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x000460f0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000460f4 BEQ
        if S.R7 == S.R0 then S.pc = 0x4612c else S.pc = 0x460f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460ec] = 3

EsoDoom.AotBlocks[0x460f4] = function(S)
        -- 0x000460f4 BEQ
        if S.R7 == S.R0 then S.pc = 0x4612c else S.pc = 0x460f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460f4] = 1

EsoDoom.AotBlocks[0x460f8] = function(S)
        -- 0x000460f8 LW
        S.R15 = S.mem[(S.R12 + (52))] or 0
        -- 0x000460fc LW
        S.R14 = S.mem[(S.R5 + (144))] or 0
        -- 0x00046100 BEQ
        if S.R15 == S.R14 then S.pc = 0x4612c else S.pc = 0x46104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x460f8] = 3

EsoDoom.AotBlocks[0x46104] = function(S)
        -- 0x00046104 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bf0 else S.pc = 0x46108 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46104] = 1

EsoDoom.AotBlocks[0x46108] = function(S)
        -- 0x00046108 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004610c ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046110 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46118 else S.pc = 0x46114 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46108] = 3

EsoDoom.AotBlocks[0x4610c] = function(S)
        -- 0x0004610c ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046110 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46118 else S.pc = 0x46114 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4610c] = 2

EsoDoom.AotBlocks[0x46114] = function(S)
        -- 0x00046114 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046118 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004611c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46124 else S.pc = 0x46120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46114] = 3

EsoDoom.AotBlocks[0x46118] = function(S)
        -- 0x00046118 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004611c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46124 else S.pc = 0x46120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46118] = 2

EsoDoom.AotBlocks[0x46120] = function(S)
        -- 0x00046120 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046124 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046128 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004612c BEQ
        if S.R9 == S.R0 then S.pc = 0x46164 else S.pc = 0x46130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46120] = 4

EsoDoom.AotBlocks[0x46124] = function(S)
        -- 0x00046124 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046128 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004612c BEQ
        if S.R9 == S.R0 then S.pc = 0x46164 else S.pc = 0x46130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46124] = 3

EsoDoom.AotBlocks[0x4612c] = function(S)
        -- 0x0004612c BEQ
        if S.R9 == S.R0 then S.pc = 0x46164 else S.pc = 0x46130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4612c] = 1

EsoDoom.AotBlocks[0x46130] = function(S)
        -- 0x00046130 LW
        S.R15 = S.mem[(S.R12 + (56))] or 0
        -- 0x00046134 LW
        S.R14 = S.mem[(S.R5 + (148))] or 0
        -- 0x00046138 BEQ
        if S.R15 == S.R14 then S.pc = 0x46164 else S.pc = 0x4613c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46130] = 3

EsoDoom.AotBlocks[0x4613c] = function(S)
        -- 0x0004613c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46be8 else S.pc = 0x46140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4613c] = 1

EsoDoom.AotBlocks[0x46140] = function(S)
        -- 0x00046140 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046144 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046148 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46150 else S.pc = 0x4614c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46140] = 3

EsoDoom.AotBlocks[0x46144] = function(S)
        -- 0x00046144 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046148 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46150 else S.pc = 0x4614c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46144] = 2

EsoDoom.AotBlocks[0x4614c] = function(S)
        -- 0x0004614c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046150 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046154 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4615c else S.pc = 0x46158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4614c] = 3

EsoDoom.AotBlocks[0x46150] = function(S)
        -- 0x00046150 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046154 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4615c else S.pc = 0x46158 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46150] = 2

EsoDoom.AotBlocks[0x46158] = function(S)
        -- 0x00046158 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004615c SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046160 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046164 LW
        S.R14 = S.mem[(S.R12 + (60))] or 0
        -- 0x00046168 LW
        S.R15 = S.mem[(S.R5 + (152))] or 0
        -- 0x0004616c BEQ
        if S.R14 == S.R15 then S.pc = 0x46198 else S.pc = 0x46170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46158] = 6

EsoDoom.AotBlocks[0x4615c] = function(S)
        -- 0x0004615c SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046160 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046164 LW
        S.R14 = S.mem[(S.R12 + (60))] or 0
        -- 0x00046168 LW
        S.R15 = S.mem[(S.R5 + (152))] or 0
        -- 0x0004616c BEQ
        if S.R14 == S.R15 then S.pc = 0x46198 else S.pc = 0x46170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4615c] = 5

EsoDoom.AotBlocks[0x46164] = function(S)
        -- 0x00046164 LW
        S.R14 = S.mem[(S.R12 + (60))] or 0
        -- 0x00046168 LW
        S.R15 = S.mem[(S.R5 + (152))] or 0
        -- 0x0004616c BEQ
        if S.R14 == S.R15 then S.pc = 0x46198 else S.pc = 0x46170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46164] = 3

EsoDoom.AotBlocks[0x46170] = function(S)
        -- 0x00046170 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bd0 else S.pc = 0x46174 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46170] = 1

EsoDoom.AotBlocks[0x46174] = function(S)
        -- 0x00046174 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00046178 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004617c BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46184 else S.pc = 0x46180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46174] = 3

EsoDoom.AotBlocks[0x46178] = function(S)
        -- 0x00046178 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004617c BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46184 else S.pc = 0x46180 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46178] = 2

EsoDoom.AotBlocks[0x46180] = function(S)
        -- 0x00046180 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00046184 ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046188 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46190 else S.pc = 0x4618c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46180] = 3

EsoDoom.AotBlocks[0x46184] = function(S)
        -- 0x00046184 ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046188 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46190 else S.pc = 0x4618c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46184] = 2

EsoDoom.AotBlocks[0x4618c] = function(S)
        -- 0x0004618c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00046190 SW
        S.mem[(S.R12 + (60))] = S.R14
        -- 0x00046194 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046198 BEQ
        if S.R31 == S.R0 then S.pc = 0x461a0 else S.pc = 0x4619c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4618c] = 4

EsoDoom.AotBlocks[0x46190] = function(S)
        -- 0x00046190 SW
        S.mem[(S.R12 + (60))] = S.R14
        -- 0x00046194 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046198 BEQ
        if S.R31 == S.R0 then S.pc = 0x461a0 else S.pc = 0x4619c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46190] = 3

EsoDoom.AotBlocks[0x46198] = function(S)
        -- 0x00046198 BEQ
        if S.R31 == S.R0 then S.pc = 0x461a0 else S.pc = 0x4619c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46198] = 1

EsoDoom.AotBlocks[0x4619c] = function(S)
        -- 0x0004619c LW
        S.R11 = S.mem[(S.R5 + (140))] or 0
        -- 0x000461a0 BEQ
        if S.R7 == S.R0 then S.pc = 0x461ac else S.pc = 0x461a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4619c] = 2

EsoDoom.AotBlocks[0x461a0] = function(S)
        -- 0x000461a0 BEQ
        if S.R7 == S.R0 then S.pc = 0x461ac else S.pc = 0x461a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461a0] = 1

EsoDoom.AotBlocks[0x461a4] = function(S)
        -- 0x000461a4 LW
        S.R14 = S.mem[(S.R5 + (144))] or 0
        -- 0x000461a8 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000461ac BEQ
        if S.R9 == S.R0 then S.pc = 0x461b8 else S.pc = 0x461b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461a4] = 3

EsoDoom.AotBlocks[0x461ac] = function(S)
        -- 0x000461ac BEQ
        if S.R9 == S.R0 then S.pc = 0x461b8 else S.pc = 0x461b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461ac] = 1

EsoDoom.AotBlocks[0x461b0] = function(S)
        -- 0x000461b0 LW
        S.R14 = S.mem[(S.R5 + (148))] or 0
        -- 0x000461b4 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000461b8 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000461bc ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000461c0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46548 else S.pc = 0x461c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461b0] = 5

EsoDoom.AotBlocks[0x461b8] = function(S)
        -- 0x000461b8 SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000461bc ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000461c0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46548 else S.pc = 0x461c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461b8] = 3

EsoDoom.AotBlocks[0x461c4] = function(S)
        -- 0x000461c4 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000461c8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4654c else S.pc = 0x461cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x461c4] = 2

EsoDoom.AotBlocks[0x461cc] = function(S)
        -- 0x000461cc SW
        S.mem[(S.R16 + (12))] = S.R14
        -- 0x000461d0 BEQ
        if S.R28 == S.R0 then S.pc = 0x46054 else S.pc = 0x461d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461cc] = 2

EsoDoom.AotBlocks[0x461d0] = function(S)
        -- 0x000461d0 BEQ
        if S.R28 == S.R0 then S.pc = 0x46054 else S.pc = 0x461d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461d0] = 1

EsoDoom.AotBlocks[0x461d4] = function(S)
        -- 0x000461d4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000461d8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000461dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000461e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461d4] = 4

EsoDoom.AotBlocks[0x461e4] = function(S)
        -- 0x000461e4 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000461e8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000461ec SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x000461f0 BNE
        if S.R13 ~= S.R15 then S.pc = 0x46400 else S.pc = 0x461f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x461e4] = 4

EsoDoom.AotBlocks[0x461f4] = function(S)
        -- 0x000461f4 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000461f8 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000461fc SW
        S.mem[(S.R3 + (696))] = S.R12
        -- 0x00046200 SW
        S.mem[(S.R3 + (684))] = S.R14
        -- 0x00046204 JAL
        S.pc = 0x45fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x461f4] = 5

EsoDoom.AotBlocks[0x46208] = function(S)
        -- 0x00046208 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x0004620c BNE
        if S.R6 ~= S.R0 then S.pc = 0x464a0 else S.pc = 0x46210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46208] = 2

EsoDoom.AotBlocks[0x46210] = function(S)
        -- 0x00046210 BNE
        if S.R17 ~= S.R0 then S.pc = 0x46510 else S.pc = 0x46214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46210] = 1

EsoDoom.AotBlocks[0x46214] = function(S)
        -- 0x00046214 LW
        S.R29 = S.mem[(S.R11 + (108))] or 0
        -- 0x00046218 LUI
        S.R12 = 0x4cc000
        -- 0x0004621c LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046220 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046224 SW
        S.mem[(S.R12 + (40))] = S.R29
        -- 0x00046228 BEQ
        if S.R15 == S.R0 then S.pc = 0x46428 else S.pc = 0x4622c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46214] = 6

EsoDoom.AotBlocks[0x4622c] = function(S)
        -- 0x0004622c LW
        S.R15 = S.mem[(S.R11 + (112))] or 0
        -- 0x00046230 LUI
        S.R16 = 0x4cc000
        -- 0x00046234 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046238 SUB
        S.R29 = BitAnd((S.R15 - S.R29), 0xFFFFFFFF)
        -- 0x0004623c SW
        S.mem[(S.R12 + (44))] = S.R15
        -- 0x00046240 SW
        S.mem[(S.R16 + (8))] = S.R29
        -- 0x00046244 ADDI
        S.R28 = BitAnd((S.R11 + (120)), 0xFFFFFFFF)
        -- 0x00046248 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x0004624c SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046250 LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046254 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046258 LW
        S.R12 = S.mem[(S.R11 + (152))] or 0
        -- 0x0004625c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00046260 SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046264 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x4622c] = 15

EsoDoom.AotBlocks[0x46248] = function(S)
        -- 0x00046248 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x0004624c SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046250 LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046254 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046258 LW
        S.R12 = S.mem[(S.R11 + (152))] or 0
        -- 0x0004625c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00046260 SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046264 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46248] = 8

EsoDoom.AotBlocks[0x46258] = function(S)
        -- 0x00046258 LW
        S.R12 = S.mem[(S.R11 + (152))] or 0
        -- 0x0004625c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00046260 SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046264 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46258] = 4

EsoDoom.AotBlocks[0x46268] = function(S)
        -- 0x00046268 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0004626c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00046270 BEQ
        if S.R31 == S.R0 then S.pc = 0x462a8 else S.pc = 0x46274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46268] = 3

EsoDoom.AotBlocks[0x46274] = function(S)
        -- 0x00046274 LW
        S.R14 = S.mem[(S.R17 + (0))] or 0
        -- 0x00046278 LW
        S.R8 = S.mem[(S.R6 + (0))] or 0
        -- 0x0004627c BEQ
        if S.R14 == S.R8 then S.pc = 0x462a8 else S.pc = 0x46280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46274] = 3

EsoDoom.AotBlocks[0x46280] = function(S)
        -- 0x00046280 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46990 else S.pc = 0x46284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46280] = 1

EsoDoom.AotBlocks[0x46284] = function(S)
        -- 0x00046284 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00046288 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004628c BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46294 else S.pc = 0x46290 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46284] = 3

EsoDoom.AotBlocks[0x46288] = function(S)
        -- 0x00046288 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004628c BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46294 else S.pc = 0x46290 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46288] = 2

EsoDoom.AotBlocks[0x46290] = function(S)
        -- 0x00046290 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046294 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046298 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462a0 else S.pc = 0x4629c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46290] = 3

EsoDoom.AotBlocks[0x46294] = function(S)
        -- 0x00046294 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046298 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462a0 else S.pc = 0x4629c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46294] = 2

EsoDoom.AotBlocks[0x4629c] = function(S)
        -- 0x0004629c ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000462a0 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x000462a4 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000462a8 BEQ
        if S.R7 == S.R0 then S.pc = 0x462e0 else S.pc = 0x462ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4629c] = 4

EsoDoom.AotBlocks[0x462a0] = function(S)
        -- 0x000462a0 SW
        S.mem[(S.R17 + (0))] = S.R14
        -- 0x000462a4 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000462a8 BEQ
        if S.R7 == S.R0 then S.pc = 0x462e0 else S.pc = 0x462ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x462a0] = 3

EsoDoom.AotBlocks[0x462a8] = function(S)
        -- 0x000462a8 BEQ
        if S.R7 == S.R0 then S.pc = 0x462e0 else S.pc = 0x462ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x462a8] = 1

EsoDoom.AotBlocks[0x462ac] = function(S)
        -- 0x000462ac LW
        S.R14 = S.mem[(S.R17 + (4))] or 0
        -- 0x000462b0 LW
        S.R8 = S.mem[(S.R6 + (4))] or 0
        -- 0x000462b4 BEQ
        if S.R14 == S.R8 then S.pc = 0x462e0 else S.pc = 0x462b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462ac] = 3

EsoDoom.AotBlocks[0x462b8] = function(S)
        -- 0x000462b8 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46988 else S.pc = 0x462bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462b8] = 1

EsoDoom.AotBlocks[0x462bc] = function(S)
        -- 0x000462bc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000462c0 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000462c4 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462cc else S.pc = 0x462c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462bc] = 3

EsoDoom.AotBlocks[0x462c0] = function(S)
        -- 0x000462c0 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000462c4 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462cc else S.pc = 0x462c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462c0] = 2

EsoDoom.AotBlocks[0x462c8] = function(S)
        -- 0x000462c8 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000462cc ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000462d0 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462d8 else S.pc = 0x462d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462c8] = 3

EsoDoom.AotBlocks[0x462cc] = function(S)
        -- 0x000462cc ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000462d0 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x462d8 else S.pc = 0x462d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462cc] = 2

EsoDoom.AotBlocks[0x462d4] = function(S)
        -- 0x000462d4 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000462d8 SW
        S.mem[(S.R17 + (4))] = S.R14
        -- 0x000462dc ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000462e0 BEQ
        if S.R9 == S.R0 then S.pc = 0x46318 else S.pc = 0x462e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462d4] = 4

EsoDoom.AotBlocks[0x462d8] = function(S)
        -- 0x000462d8 SW
        S.mem[(S.R17 + (4))] = S.R14
        -- 0x000462dc ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000462e0 BEQ
        if S.R9 == S.R0 then S.pc = 0x46318 else S.pc = 0x462e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462d8] = 3

EsoDoom.AotBlocks[0x462e0] = function(S)
        -- 0x000462e0 BEQ
        if S.R9 == S.R0 then S.pc = 0x46318 else S.pc = 0x462e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462e0] = 1

EsoDoom.AotBlocks[0x462e4] = function(S)
        -- 0x000462e4 LW
        S.R14 = S.mem[(S.R17 + (8))] or 0
        -- 0x000462e8 LW
        S.R8 = S.mem[(S.R6 + (8))] or 0
        -- 0x000462ec BEQ
        if S.R14 == S.R8 then S.pc = 0x46318 else S.pc = 0x462f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x462e4] = 3

EsoDoom.AotBlocks[0x462f0] = function(S)
        -- 0x000462f0 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46998 else S.pc = 0x462f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462f0] = 1

EsoDoom.AotBlocks[0x462f4] = function(S)
        -- 0x000462f4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000462f8 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000462fc BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46304 else S.pc = 0x46300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462f4] = 3

EsoDoom.AotBlocks[0x462f8] = function(S)
        -- 0x000462f8 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000462fc BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46304 else S.pc = 0x46300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x462f8] = 2

EsoDoom.AotBlocks[0x46300] = function(S)
        -- 0x00046300 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046304 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046308 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46310 else S.pc = 0x4630c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46300] = 3

EsoDoom.AotBlocks[0x46304] = function(S)
        -- 0x00046304 ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046308 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46310 else S.pc = 0x4630c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46304] = 2

EsoDoom.AotBlocks[0x4630c] = function(S)
        -- 0x0004630c ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046310 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00046314 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046318 LW
        S.R8 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004631c LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x00046320 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046324 BEQ
        if S.R14 == S.R8 then S.pc = 0x46350 else S.pc = 0x46328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4630c] = 7

EsoDoom.AotBlocks[0x46310] = function(S)
        -- 0x00046310 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00046314 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046318 LW
        S.R8 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004631c LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x00046320 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046324 BEQ
        if S.R14 == S.R8 then S.pc = 0x46350 else S.pc = 0x46328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46310] = 6

EsoDoom.AotBlocks[0x46318] = function(S)
        -- 0x00046318 LW
        S.R8 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004631c LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x00046320 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00046324 BEQ
        if S.R14 == S.R8 then S.pc = 0x46350 else S.pc = 0x46328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46318] = 4

EsoDoom.AotBlocks[0x46328] = function(S)
        -- 0x00046328 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46470 else S.pc = 0x4632c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46328] = 1

EsoDoom.AotBlocks[0x4632c] = function(S)
        -- 0x0004632c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00046330 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046334 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4633c else S.pc = 0x46338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4632c] = 3

EsoDoom.AotBlocks[0x46330] = function(S)
        -- 0x00046330 ADDI
        S.R28 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046334 BGE
        do local a = S.R14; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4633c else S.pc = 0x46338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46330] = 2

EsoDoom.AotBlocks[0x46338] = function(S)
        -- 0x00046338 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004633c ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046340 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46348 else S.pc = 0x46344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46338] = 3

EsoDoom.AotBlocks[0x4633c] = function(S)
        -- 0x0004633c ADDI
        S.R28 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046340 BGE
        do local a = S.R28; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46348 else S.pc = 0x46344 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4633c] = 2

EsoDoom.AotBlocks[0x46344] = function(S)
        -- 0x00046344 ADDI
        S.R14 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00046348 SW
        S.mem[(S.R17 + (12))] = S.R14
        -- 0x0004634c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046350 BEQ
        if S.R31 == S.R0 then S.pc = 0x46464 else S.pc = 0x46354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46344] = 4

EsoDoom.AotBlocks[0x46348] = function(S)
        -- 0x00046348 SW
        S.mem[(S.R17 + (12))] = S.R14
        -- 0x0004634c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046350 BEQ
        if S.R31 == S.R0 then S.pc = 0x46464 else S.pc = 0x46354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46348] = 3

EsoDoom.AotBlocks[0x46350] = function(S)
        -- 0x00046350 BEQ
        if S.R31 == S.R0 then S.pc = 0x46464 else S.pc = 0x46354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46350] = 1

EsoDoom.AotBlocks[0x46354] = function(S)
        -- 0x00046354 BEQ
        if S.R10 == S.R0 then S.pc = 0x469cc else S.pc = 0x46358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46354] = 1

EsoDoom.AotBlocks[0x46358] = function(S)
        -- 0x00046358 LW
        S.R14 = S.mem[(S.R6 + (0))] or 0
        -- 0x0004635c BEQ
        if S.R7 == S.R0 then S.pc = 0x46370 else S.pc = 0x46360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46358] = 2

EsoDoom.AotBlocks[0x46360] = function(S)
        -- 0x00046360 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046364 BEQ
        if S.R10 == S.R8 then S.pc = 0x46498 else S.pc = 0x46368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46360] = 2

EsoDoom.AotBlocks[0x46368] = function(S)
        -- 0x00046368 LW
        S.R8 = S.mem[(S.R6 + (4))] or 0
        -- 0x0004636c ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00046370 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46438 else S.pc = 0x46374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46368] = 3

EsoDoom.AotBlocks[0x46370] = function(S)
        -- 0x00046370 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46438 else S.pc = 0x46374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46370] = 1

EsoDoom.AotBlocks[0x46374] = function(S)
        -- 0x00046374 LW
        S.R8 = S.mem[(S.R29 + (0))] or 0
        -- 0x00046378 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0004637c SUB
        S.R14 = BitAnd((S.R14 - S.R8), 0xFFFFFFFF)
        -- 0x00046380 ADDI
        S.R8 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046384 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x463f8 else S.pc = 0x46388 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46374] = 5

EsoDoom.AotBlocks[0x46388] = function(S)
        -- 0x00046388 ADDI
        S.R8 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004638c BGE
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46394 else S.pc = 0x46390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46388] = 2

EsoDoom.AotBlocks[0x46390] = function(S)
        -- 0x00046390 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046394 SW
        S.mem[(S.R30 + (0))] = S.R14
        -- 0x00046398 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004639c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000463a0 JAL
        S.pc = 0x4609c
        return
end
EsoDoom.AotBlockInsnCounts[0x46390] = 5

EsoDoom.AotBlocks[0x46394] = function(S)
        -- 0x00046394 SW
        S.mem[(S.R30 + (0))] = S.R14
        -- 0x00046398 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004639c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000463a0 JAL
        S.pc = 0x4609c
        return
end
EsoDoom.AotBlockInsnCounts[0x46394] = 4

EsoDoom.AotBlocks[0x463a4] = function(S)
        -- 0x000463a4 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x000463a8 LUI
        S.R12 = 0x4cc000
        -- 0x000463ac ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x000463b0 LW
        S.R6 = S.mem[(S.R11 + (20))] or 0
        -- 0x000463b4 SW
        S.mem[(S.R12 + (0))] = S.R6
        -- 0x000463b8 BEQ
        if S.R17 == S.R0 then S.pc = 0x4644c else S.pc = 0x463bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x463a4] = 6

EsoDoom.AotBlocks[0x463bc] = function(S)
        -- 0x000463bc LW
        S.R16 = S.mem[(S.R11 + (24))] or 0
        -- 0x000463c0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000463c4 SW
        S.mem[(S.R12 + (4))] = S.R16
        -- 0x000463c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46a34 else S.pc = 0x463cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x463bc] = 4

EsoDoom.AotBlocks[0x463cc] = function(S)
        -- 0x000463cc LW
        S.R17 = S.mem[(S.R11 + (60))] or 0
        -- 0x000463d0 LW
        S.R11 = S.mem[(S.R11 + (64))] or 0
        -- 0x000463d4 LUI
        S.R15 = 0x4cc000
        -- 0x000463d8 SUB
        S.R16 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x000463dc ADDI
        S.R15 = BitAnd((S.R15 + (-1748)), 0xFFFFFFFF)
        -- 0x000463e0 SUB
        S.R6 = BitAnd((S.R17 - S.R11), 0xFFFFFFFF)
        -- 0x000463e4 SW
        S.mem[(S.R15 + (0))] = S.R16
        -- 0x000463e8 SW
        S.mem[(S.R12 + (16))] = S.R17
        -- 0x000463ec SW
        S.mem[(S.R15 + (4))] = S.R6
        -- 0x000463f0 SW
        S.mem[(S.R12 + (20))] = S.R11
        -- 0x000463f4 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x463cc] = 11

EsoDoom.AotBlocks[0x463f8] = function(S)
        -- 0x000463f8 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000463fc JAL
        S.pc = 0x46394
        return
end
EsoDoom.AotBlockInsnCounts[0x463f8] = 2

EsoDoom.AotBlocks[0x46400] = function(S)
        -- 0x00046400 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00046404 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046408 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004640c ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x00046410 SW
        S.mem[(S.R3 + (696))] = S.R10
        -- 0x00046414 SW
        S.mem[(S.R3 + (684))] = S.R12
        -- 0x00046418 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x45fd0 else S.pc = 0x4641c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46400] = 7

EsoDoom.AotBlocks[0x4641c] = function(S)
        -- 0x0004641c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00046420 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00046424 JAL
        S.pc = 0x44558
        return
end
EsoDoom.AotBlockInsnCounts[0x4641c] = 3

EsoDoom.AotBlocks[0x46428] = function(S)
        -- 0x00046428 SUB
        S.R29 = BitAnd((S.R0 - S.R29), 0xFFFFFFFF)
        -- 0x0004642c LUI
        S.R15 = 0x4cc000
        -- 0x00046430 SW
        S.mem[(S.R15 + (-1740))] = S.R29
        -- 0x00046434 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46428] = 4

EsoDoom.AotBlocks[0x46438] = function(S)
        -- 0x00046438 ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004643c BEQ
        if S.R10 == S.R8 then S.pc = 0x46374 else S.pc = 0x46440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46438] = 2

EsoDoom.AotBlocks[0x46440] = function(S)
        -- 0x00046440 LW
        S.R8 = S.mem[(S.R6 + (8))] or 0
        -- 0x00046444 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00046448 JAL
        S.pc = 0x46374
        return
end
EsoDoom.AotBlockInsnCounts[0x46440] = 3

EsoDoom.AotBlocks[0x4644c] = function(S)
        -- 0x0004644c LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046450 BNE
        if S.R15 ~= S.R0 then S.pc = 0x469a0 else S.pc = 0x46454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4644c] = 2

EsoDoom.AotBlocks[0x46454] = function(S)
        -- 0x00046454 SUB
        S.R6 = BitAnd((S.R0 - S.R6), 0xFFFFFFFF)
        -- 0x00046458 LUI
        S.R15 = 0x4cc000
        -- 0x0004645c SW
        S.mem[(S.R15 + (-1748))] = S.R6
        -- 0x00046460 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46454] = 4

EsoDoom.AotBlocks[0x46464] = function(S)
        -- 0x00046464 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046468 BEQ
        if S.R7 == S.R0 then S.pc = 0x46370 else S.pc = 0x4646c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46464] = 2

EsoDoom.AotBlocks[0x4646c] = function(S)
        -- 0x0004646c JAL
        S.pc = 0x46360
        return
end
EsoDoom.AotBlockInsnCounts[0x4646c] = 1

EsoDoom.AotBlocks[0x46470] = function(S)
        -- 0x00046470 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00046474 JAL
        S.pc = 0x46330
        return
end
EsoDoom.AotBlockInsnCounts[0x46470] = 2

EsoDoom.AotBlocks[0x46478] = function(S)
        -- 0x00046478 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x0004647c LUI
        S.R12 = 0x4cc000
        -- 0x00046480 LUI
        S.R16 = 0x4cc000
        -- 0x00046484 LW
        S.R17 = S.mem[(S.R11 + (152))] or 0
        -- 0x00046488 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x0004648c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046490 SW
        S.mem[(S.R12 + (-1672))] = S.R17
        -- 0x00046494 JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x46478] = 8

EsoDoom.AotBlocks[0x46498] = function(S)
        -- 0x00046498 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46440 else S.pc = 0x4649c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46498] = 1

EsoDoom.AotBlocks[0x4649c] = function(S)
        -- 0x0004649c JAL
        S.pc = 0x46374
        return
end
EsoDoom.AotBlockInsnCounts[0x4649c] = 1

EsoDoom.AotBlocks[0x464a0] = function(S)
        -- 0x000464a0 LW
        S.R31 = S.mem[(S.R11 + (20))] or 0
        -- 0x000464a4 LUI
        S.R12 = 0x4cc000
        -- 0x000464a8 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x000464ac SW
        S.mem[(S.R12 + (0))] = S.R31
        -- 0x000464b0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x4675c else S.pc = 0x464b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464a0] = 5

EsoDoom.AotBlocks[0x464b4] = function(S)
        -- 0x000464b4 LW
        S.R28 = S.mem[(S.R11 + (28))] or 0
        -- 0x000464b8 LW
        S.R16 = S.mem[(S.R15 + (12))] or 0
        -- 0x000464bc SW
        S.mem[(S.R12 + (8))] = S.R28
        -- 0x000464c0 BNE
        if S.R16 ~= S.R0 then S.pc = 0x46a10 else S.pc = 0x464c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464b4] = 4

EsoDoom.AotBlocks[0x464c4] = function(S)
        -- 0x000464c4 LUI
        S.R16 = 0x4cc000
        -- 0x000464c8 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x000464cc ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000464d0 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x000464d4 SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x000464d8 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x000464dc SW
        S.mem[(S.R12 + (32))] = S.R28
        -- 0x000464e0 BEQ
        if S.R17 == S.R0 then S.pc = 0x46cf4 else S.pc = 0x464e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464c4] = 8

EsoDoom.AotBlocks[0x464d8] = function(S)
        -- 0x000464d8 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x000464dc SW
        S.mem[(S.R12 + (32))] = S.R28
        -- 0x000464e0 BEQ
        if S.R17 == S.R0 then S.pc = 0x46cf4 else S.pc = 0x464e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464d8] = 3

EsoDoom.AotBlocks[0x464e4] = function(S)
        -- 0x000464e4 LW
        S.R29 = S.mem[(S.R11 + (24))] or 0
        -- 0x000464e8 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000464ec SW
        S.mem[(S.R12 + (36))] = S.R29
        -- 0x000464f0 LW
        S.R29 = S.mem[(S.R11 + (28))] or 0
        -- 0x000464f4 SW
        S.mem[(S.R12 + (40))] = S.R29
        -- 0x000464f8 BNE
        if S.R28 ~= S.R0 then S.pc = 0x46a94 else S.pc = 0x464fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x464e4] = 6

EsoDoom.AotBlocks[0x464fc] = function(S)
        -- 0x000464fc BNE
        if S.R6 ~= S.R0 then S.pc = 0x46cdc else S.pc = 0x46500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x464fc] = 1

EsoDoom.AotBlocks[0x46500] = function(S)
        -- 0x00046500 LW
        S.R15 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046504 SUB
        S.R15 = BitAnd((S.R15 - S.R29), 0xFFFFFFFF)
        -- 0x00046508 SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x0004650c JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46500] = 4

EsoDoom.AotBlocks[0x46510] = function(S)
        -- 0x00046510 LW
        S.R29 = S.mem[(S.R11 + (64))] or 0
        -- 0x00046514 LW
        S.R28 = S.mem[(S.R11 + (68))] or 0
        -- 0x00046518 LUI
        S.R12 = 0x4cc000
        -- 0x0004651c LW
        S.R16 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046520 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046524 SW
        S.mem[(S.R12 + (20))] = S.R29
        -- 0x00046528 SW
        S.mem[(S.R12 + (24))] = S.R28
        -- 0x0004652c BNE
        if S.R16 ~= S.R0 then S.pc = 0x46c28 else S.pc = 0x46530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46510] = 8

EsoDoom.AotBlocks[0x46530] = function(S)
        -- 0x00046530 LUI
        S.R16 = 0x4cc000
        -- 0x00046534 SUB
        S.R28 = BitAnd((S.R28 - S.R29), 0xFFFFFFFF)
        -- 0x00046538 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x0004653c ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046540 SW
        S.mem[(S.R16 + (4))] = S.R28
        -- 0x00046544 JAL
        S.pc = 0x464e4
        return
end
EsoDoom.AotBlockInsnCounts[0x46530] = 6

EsoDoom.AotBlocks[0x46548] = function(S)
        -- 0x00046548 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004654c SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046550 JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46548] = 3

EsoDoom.AotBlocks[0x4654c] = function(S)
        -- 0x0004654c SW
        S.mem[(S.R16 + (12))] = S.R15
        -- 0x00046550 JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4654c] = 2

EsoDoom.AotBlocks[0x46554] = function(S)
        -- 0x00046554 LUI
        S.R12 = 0x4cc000
        -- 0x00046558 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x0004655c LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x00046560 LW
        S.R10 = S.mem[(S.R5 + (20))] or 0
        -- 0x00046564 BEQ
        if S.R15 == S.R10 then S.pc = 0x46590 else S.pc = 0x46568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46554] = 5

EsoDoom.AotBlocks[0x46568] = function(S)
        -- 0x00046568 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bc0 else S.pc = 0x4656c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46568] = 1

EsoDoom.AotBlocks[0x4656c] = function(S)
        -- 0x0004656c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046570 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046574 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4657c else S.pc = 0x46578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4656c] = 3

EsoDoom.AotBlocks[0x46570] = function(S)
        -- 0x00046570 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046574 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4657c else S.pc = 0x46578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46570] = 2

EsoDoom.AotBlocks[0x46578] = function(S)
        -- 0x00046578 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004657c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046580 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46588 else S.pc = 0x46584 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46578] = 3

EsoDoom.AotBlocks[0x4657c] = function(S)
        -- 0x0004657c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046580 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46588 else S.pc = 0x46584 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4657c] = 2

EsoDoom.AotBlocks[0x46584] = function(S)
        -- 0x00046584 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046588 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0004658c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046590 BNE
        if S.R7 ~= S.R0 then S.pc = 0x465b0 else S.pc = 0x46594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46584] = 4

EsoDoom.AotBlocks[0x46588] = function(S)
        -- 0x00046588 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0004658c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046590 BNE
        if S.R7 ~= S.R0 then S.pc = 0x465b0 else S.pc = 0x46594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46588] = 3

EsoDoom.AotBlocks[0x46590] = function(S)
        -- 0x00046590 BNE
        if S.R7 ~= S.R0 then S.pc = 0x465b0 else S.pc = 0x46594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46590] = 1

EsoDoom.AotBlocks[0x46594] = function(S)
        -- 0x00046594 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46b48 else S.pc = 0x46598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46594] = 1

EsoDoom.AotBlocks[0x46598] = function(S)
        -- 0x00046598 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004659c BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46d84 else S.pc = 0x465a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46598] = 2

EsoDoom.AotBlocks[0x465a0] = function(S)
        -- 0x000465a0 LUI
        S.R15 = 0x4cc000
        -- 0x000465a4 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465a8 SW
        S.mem[(S.R15 + (-1748))] = S.R14
        -- 0x000465ac JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x465a0] = 4

EsoDoom.AotBlocks[0x465b0] = function(S)
        -- 0x000465b0 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x000465b4 LW
        S.R14 = S.mem[(S.R5 + (24))] or 0
        -- 0x000465b8 BEQ
        if S.R15 == S.R14 then S.pc = 0x46844 else S.pc = 0x465bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x465b0] = 3

EsoDoom.AotBlocks[0x465bc] = function(S)
        -- 0x000465bc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46be0 else S.pc = 0x465c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465bc] = 1

EsoDoom.AotBlocks[0x465c0] = function(S)
        -- 0x000465c0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000465c4 ADDI
        S.R16 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465c8 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465d0 else S.pc = 0x465cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465c0] = 3

EsoDoom.AotBlocks[0x465c4] = function(S)
        -- 0x000465c4 ADDI
        S.R16 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465c8 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465d0 else S.pc = 0x465cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465c4] = 2

EsoDoom.AotBlocks[0x465cc] = function(S)
        -- 0x000465cc ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000465d0 ADDI
        S.R16 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465d4 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465dc else S.pc = 0x465d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465cc] = 3

EsoDoom.AotBlocks[0x465d0] = function(S)
        -- 0x000465d0 ADDI
        S.R16 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000465d4 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x465dc else S.pc = 0x465d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465d0] = 2

EsoDoom.AotBlocks[0x465d8] = function(S)
        -- 0x000465d8 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000465dc SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000465e0 BEQ
        if S.R9 == S.R0 then S.pc = 0x46d28 else S.pc = 0x465e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465d8] = 3

EsoDoom.AotBlocks[0x465dc] = function(S)
        -- 0x000465dc SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000465e0 BEQ
        if S.R9 == S.R0 then S.pc = 0x46d28 else S.pc = 0x465e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465dc] = 2

EsoDoom.AotBlocks[0x465e4] = function(S)
        -- 0x000465e4 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x000465e8 LW
        S.R16 = S.mem[(S.R5 + (28))] or 0
        -- 0x000465ec BEQ
        if S.R16 == S.R15 then S.pc = 0x46720 else S.pc = 0x465f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x465e4] = 3

EsoDoom.AotBlocks[0x465f0] = function(S)
        -- 0x000465f0 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bd8 else S.pc = 0x465f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465f0] = 1

EsoDoom.AotBlocks[0x465f4] = function(S)
        -- 0x000465f4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000465f8 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465fc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46604 else S.pc = 0x46600 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465f4] = 3

EsoDoom.AotBlocks[0x465f8] = function(S)
        -- 0x000465f8 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000465fc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46604 else S.pc = 0x46600 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x465f8] = 2

EsoDoom.AotBlocks[0x46600] = function(S)
        -- 0x00046600 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046604 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046608 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46610 else S.pc = 0x4660c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46600] = 3

EsoDoom.AotBlocks[0x46604] = function(S)
        -- 0x00046604 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046608 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46610 else S.pc = 0x4660c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46604] = 2

EsoDoom.AotBlocks[0x4660c] = function(S)
        -- 0x0004660c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046610 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x00046614 BNE
        if S.R7 ~= S.R0 then S.pc = 0x4672c else S.pc = 0x46618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4660c] = 3

EsoDoom.AotBlocks[0x46610] = function(S)
        -- 0x00046610 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x00046614 BNE
        if S.R7 ~= S.R0 then S.pc = 0x4672c else S.pc = 0x46618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46610] = 2

EsoDoom.AotBlocks[0x46618] = function(S)
        -- 0x00046618 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004661c ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046620 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00046624 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046628 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004662c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4673c else S.pc = 0x46630 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46618] = 6

EsoDoom.AotBlocks[0x46620] = function(S)
        -- 0x00046620 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00046624 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046628 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004662c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4673c else S.pc = 0x46630 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46620] = 4

EsoDoom.AotBlocks[0x46630] = function(S)
        -- 0x00046630 LUI
        S.R16 = 0x4cc000
        -- 0x00046634 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046638 SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x0004663c BNE
        if S.R7 ~= S.R0 then S.pc = 0x46860 else S.pc = 0x46640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46630] = 4

EsoDoom.AotBlocks[0x46640] = function(S)
        -- 0x00046640 LW
        S.R15 = S.mem[(S.R12 + (32))] or 0
        -- 0x00046644 LW
        S.R14 = S.mem[(S.R5 + (100))] or 0
        -- 0x00046648 BEQ
        if S.R15 == S.R14 then S.pc = 0x46d48 else S.pc = 0x4664c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46640] = 3

EsoDoom.AotBlocks[0x4664c] = function(S)
        -- 0x0004664c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46c00 else S.pc = 0x46650 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4664c] = 1

EsoDoom.AotBlocks[0x46650] = function(S)
        -- 0x00046650 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046654 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046658 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46660 else S.pc = 0x4665c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46650] = 3

EsoDoom.AotBlocks[0x46654] = function(S)
        -- 0x00046654 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046658 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46660 else S.pc = 0x4665c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46654] = 2

EsoDoom.AotBlocks[0x4665c] = function(S)
        -- 0x0004665c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046660 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046664 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4666c else S.pc = 0x46668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4665c] = 3

EsoDoom.AotBlocks[0x46660] = function(S)
        -- 0x00046660 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046664 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4666c else S.pc = 0x46668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46660] = 2

EsoDoom.AotBlocks[0x46668] = function(S)
        -- 0x00046668 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004666c SW
        S.mem[(S.R12 + (32))] = S.R15
        -- 0x00046670 BEQ
        if S.R7 == S.R0 then S.pc = 0x46c84 else S.pc = 0x46674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46668] = 3

EsoDoom.AotBlocks[0x4666c] = function(S)
        -- 0x0004666c SW
        S.mem[(S.R12 + (32))] = S.R15
        -- 0x00046670 BEQ
        if S.R7 == S.R0 then S.pc = 0x46c84 else S.pc = 0x46674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4666c] = 2

EsoDoom.AotBlocks[0x46674] = function(S)
        -- 0x00046674 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046678 LW
        S.R15 = S.mem[(S.R12 + (36))] or 0
        -- 0x0004667c LW
        S.R14 = S.mem[(S.R5 + (104))] or 0
        -- 0x00046680 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046684 BEQ
        if S.R15 == S.R14 then S.pc = 0x466b0 else S.pc = 0x46688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46674] = 5

EsoDoom.AotBlocks[0x46678] = function(S)
        -- 0x00046678 LW
        S.R15 = S.mem[(S.R12 + (36))] or 0
        -- 0x0004667c LW
        S.R14 = S.mem[(S.R5 + (104))] or 0
        -- 0x00046680 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046684 BEQ
        if S.R15 == S.R14 then S.pc = 0x466b0 else S.pc = 0x46688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46678] = 4

EsoDoom.AotBlocks[0x46688] = function(S)
        -- 0x00046688 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46c08 else S.pc = 0x4668c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46688] = 1

EsoDoom.AotBlocks[0x4668c] = function(S)
        -- 0x0004668c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046690 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046694 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4669c else S.pc = 0x46698 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4668c] = 3

EsoDoom.AotBlocks[0x46690] = function(S)
        -- 0x00046690 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046694 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4669c else S.pc = 0x46698 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46690] = 2

EsoDoom.AotBlocks[0x46698] = function(S)
        -- 0x00046698 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004669c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000466a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x466a8 else S.pc = 0x466a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46698] = 3

EsoDoom.AotBlocks[0x4669c] = function(S)
        -- 0x0004669c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000466a0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x466a8 else S.pc = 0x466a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4669c] = 2

EsoDoom.AotBlocks[0x466a4] = function(S)
        -- 0x000466a4 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000466a8 SW
        S.mem[(S.R12 + (36))] = S.R15
        -- 0x000466ac ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000466b0 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x000466b4 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x000466b8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4670c else S.pc = 0x466bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x466a4] = 6

EsoDoom.AotBlocks[0x466a8] = function(S)
        -- 0x000466a8 SW
        S.mem[(S.R12 + (36))] = S.R15
        -- 0x000466ac ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000466b0 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x000466b4 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x000466b8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4670c else S.pc = 0x466bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x466a8] = 5

EsoDoom.AotBlocks[0x466b0] = function(S)
        -- 0x000466b0 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x000466b4 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x000466b8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4670c else S.pc = 0x466bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x466b0] = 3

EsoDoom.AotBlocks[0x466bc] = function(S)
        -- 0x000466bc BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46c10 else S.pc = 0x466c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466bc] = 1

EsoDoom.AotBlocks[0x466c0] = function(S)
        -- 0x000466c0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000466c4 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000466c8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x466d0 else S.pc = 0x466cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466c0] = 3

EsoDoom.AotBlocks[0x466c4] = function(S)
        -- 0x000466c4 ADDI
        S.R10 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000466c8 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x466d0 else S.pc = 0x466cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466c4] = 2

EsoDoom.AotBlocks[0x466cc] = function(S)
        -- 0x000466cc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000466d0 ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000466d4 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x466dc else S.pc = 0x466d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466cc] = 3

EsoDoom.AotBlocks[0x466d0] = function(S)
        -- 0x000466d0 ADDI
        S.R10 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000466d4 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x466dc else S.pc = 0x466d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466d0] = 2

EsoDoom.AotBlocks[0x466d8] = function(S)
        -- 0x000466d8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000466dc SW
        S.mem[(S.R12 + (40))] = S.R15
        -- 0x000466e0 BEQ
        if S.R31 == S.R0 then S.pc = 0x466e8 else S.pc = 0x466e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x466d8] = 3

EsoDoom.AotBlocks[0x466dc] = function(S)
        -- 0x000466dc SW
        S.mem[(S.R12 + (40))] = S.R15
        -- 0x000466e0 BEQ
        if S.R31 == S.R0 then S.pc = 0x466e8 else S.pc = 0x466e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x466dc] = 2

EsoDoom.AotBlocks[0x466e4] = function(S)
        -- 0x000466e4 LW
        S.R11 = S.mem[(S.R17 + (20))] or 0
        -- 0x000466e8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000466ec BNE
        if S.R7 ~= S.R0 then S.pc = 0x46714 else S.pc = 0x466f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x466e4] = 3

EsoDoom.AotBlocks[0x466e8] = function(S)
        -- 0x000466e8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000466ec BNE
        if S.R7 ~= S.R0 then S.pc = 0x46714 else S.pc = 0x466f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x466e8] = 2

EsoDoom.AotBlocks[0x466f0] = function(S)
        -- 0x000466f0 SUB
        S.R15 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x000466f4 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000466f8 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46838 else S.pc = 0x466fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466f0] = 3

EsoDoom.AotBlocks[0x466fc] = function(S)
        -- 0x000466fc ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046700 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4683c else S.pc = 0x46704 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x466fc] = 2

EsoDoom.AotBlocks[0x46704] = function(S)
        -- 0x00046704 SW
        S.mem[(S.R16 + (8))] = S.R14
        -- 0x00046708 JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46704] = 2

EsoDoom.AotBlocks[0x4670c] = function(S)
        -- 0x0004670c BEQ
        if S.R31 == S.R0 then S.pc = 0x46714 else S.pc = 0x46710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4670c] = 1

EsoDoom.AotBlocks[0x46710] = function(S)
        -- 0x00046710 LW
        S.R11 = S.mem[(S.R5 + (100))] or 0
        -- 0x00046714 LW
        S.R15 = S.mem[(S.R17 + (24))] or 0
        -- 0x00046718 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004671c JAL
        S.pc = 0x466f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46710] = 4

EsoDoom.AotBlocks[0x46714] = function(S)
        -- 0x00046714 LW
        S.R15 = S.mem[(S.R17 + (24))] or 0
        -- 0x00046718 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004671c JAL
        S.pc = 0x466f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46714] = 3

EsoDoom.AotBlocks[0x46720] = function(S)
        -- 0x00046720 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046724 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046728 JAL
        S.pc = 0x46620
        return
end
EsoDoom.AotBlockInsnCounts[0x46720] = 3

EsoDoom.AotBlocks[0x4672c] = function(S)
        -- 0x0004672c LW
        S.R15 = S.mem[(S.R5 + (24))] or 0
        -- 0x00046730 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046734 JAL
        S.pc = 0x46620
        return
end
EsoDoom.AotBlockInsnCounts[0x4672c] = 3

EsoDoom.AotBlocks[0x46738] = function(S)
        -- 0x00046738 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004673c LUI
        S.R16 = 0x4cc000
        -- 0x00046740 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046744 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046748 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x469dc else S.pc = 0x4674c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46738] = 5

EsoDoom.AotBlocks[0x4673c] = function(S)
        -- 0x0004673c LUI
        S.R16 = 0x4cc000
        -- 0x00046740 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046744 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046748 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x469dc else S.pc = 0x4674c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4673c] = 4

EsoDoom.AotBlocks[0x4674c] = function(S)
        -- 0x0004674c SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x00046750 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46860 else S.pc = 0x46754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4674c] = 2

EsoDoom.AotBlocks[0x46750] = function(S)
        -- 0x00046750 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46860 else S.pc = 0x46754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46750] = 1

EsoDoom.AotBlocks[0x46754] = function(S)
        -- 0x00046754 BEQ
        if S.R9 == S.R0 then S.pc = 0x461d0 else S.pc = 0x46758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46754] = 1

EsoDoom.AotBlocks[0x46758] = function(S)
        -- 0x00046758 JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46758] = 1

EsoDoom.AotBlocks[0x4675c] = function(S)
        -- 0x0004675c LW
        S.R16 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046760 LW
        S.R28 = S.mem[(S.R11 + (28))] or 0
        -- 0x00046764 LW
        S.R29 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046768 SW
        S.mem[(S.R12 + (4))] = S.R16
        -- 0x0004676c SW
        S.mem[(S.R12 + (8))] = S.R28
        -- 0x00046770 BNE
        if S.R29 ~= S.R0 then S.pc = 0x467b4 else S.pc = 0x46774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4675c] = 6

EsoDoom.AotBlocks[0x46774] = function(S)
        -- 0x00046774 LW
        S.R7 = S.mem[(S.R11 + (60))] or 0
        -- 0x00046778 LW
        S.R5 = S.mem[(S.R11 + (68))] or 0
        -- 0x0004677c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00046780 LW
        S.R29 = S.mem[(S.R11 + (64))] or 0
        -- 0x00046784 SUB
        S.R28 = BitAnd((S.R16 - S.R31), 0xFFFFFFFF)
        -- 0x00046788 LUI
        S.R16 = 0x4cc000
        -- 0x0004678c ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046790 SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x00046794 ADD
        S.R28 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x00046798 SUB
        S.R28 = BitAnd((S.R28 - S.R29), 0xFFFFFFFF)
        -- 0x0004679c SW
        S.mem[(S.R12 + (16))] = S.R7
        -- 0x000467a0 SW
        S.mem[(S.R12 + (24))] = S.R5
        -- 0x000467a4 SW
        S.mem[(S.R16 + (4))] = S.R28
        -- 0x000467a8 SW
        S.mem[(S.R12 + (20))] = S.R29
        -- 0x000467ac ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x000467b0 JAL
        S.pc = 0x464d8
        return
end
EsoDoom.AotBlockInsnCounts[0x46774] = 16

EsoDoom.AotBlocks[0x467b4] = function(S)
        -- 0x000467b4 LW
        S.R5 = S.mem[(S.R11 + (68))] or 0
        -- 0x000467b8 ADD
        S.R28 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x000467bc LW
        S.R16 = S.mem[(S.R11 + (60))] or 0
        -- 0x000467c0 LW
        S.R7 = S.mem[(S.R11 + (72))] or 0
        -- 0x000467c4 SW
        S.mem[(S.R12 + (24))] = S.R5
        -- 0x000467c8 ADD
        S.R29 = BitAnd((S.R5 + S.R16), 0xFFFFFFFF)
        -- 0x000467cc LW
        S.R5 = S.mem[(S.R11 + (32))] or 0
        -- 0x000467d0 ADD
        S.R29 = BitAnd((S.R29 + S.R7), 0xFFFFFFFF)
        -- 0x000467d4 SW
        S.mem[(S.R12 + (28))] = S.R7
        -- 0x000467d8 LW
        S.R7 = S.mem[(S.R11 + (64))] or 0
        -- 0x000467dc SW
        S.mem[(S.R12 + (16))] = S.R16
        -- 0x000467e0 ADD
        S.R28 = BitAnd((S.R28 + S.R5), 0xFFFFFFFF)
        -- 0x000467e4 LUI
        S.R16 = 0x4cc000
        -- 0x000467e8 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000467ec SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x000467f0 SUB
        S.R29 = BitAnd((S.R29 - S.R7), 0xFFFFFFFF)
        -- 0x000467f4 SW
        S.mem[(S.R12 + (20))] = S.R7
        -- 0x000467f8 SW
        S.mem[(S.R16 + (4))] = S.R29
        -- 0x000467fc SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x00046800 SW
        S.mem[(S.R12 + (12))] = S.R5
        -- 0x00046804 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046808 JAL
        S.pc = 0x464d8
        return
end
EsoDoom.AotBlockInsnCounts[0x467b4] = 22

EsoDoom.AotBlocks[0x4680c] = function(S)
        -- 0x0004680c LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x00046810 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046814 LUI
        S.R12 = 0x4cc000
        -- 0x00046818 LW
        S.R17 = S.mem[(S.R11 + (64))] or 0
        -- 0x0004681c ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046820 SW
        S.mem[(S.R12 + (20))] = S.R17
        -- 0x00046824 BNE
        if S.R15 ~= S.R0 then S.pc = 0x469e4 else S.pc = 0x46828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4680c] = 7

EsoDoom.AotBlocks[0x46828] = function(S)
        -- 0x00046828 SUB
        S.R17 = BitAnd((S.R0 - S.R17), 0xFFFFFFFF)
        -- 0x0004682c LUI
        S.R15 = 0x4cc000
        -- 0x00046830 SW
        S.mem[(S.R15 + (-1744))] = S.R17
        -- 0x00046834 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46828] = 4

EsoDoom.AotBlocks[0x46838] = function(S)
        -- 0x00046838 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004683c SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046840 JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46838] = 3

EsoDoom.AotBlocks[0x4683c] = function(S)
        -- 0x0004683c SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046840 JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4683c] = 2

EsoDoom.AotBlocks[0x46844] = function(S)
        -- 0x00046844 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46c70 else S.pc = 0x46848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46844] = 1

EsoDoom.AotBlocks[0x46848] = function(S)
        -- 0x00046848 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0004684c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046850 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4673c else S.pc = 0x46854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46848] = 3

EsoDoom.AotBlocks[0x46854] = function(S)
        -- 0x00046854 LUI
        S.R16 = 0x4cc000
        -- 0x00046858 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x0004685c SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x00046860 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00046864 LW
        S.R14 = S.mem[(S.R5 + (60))] or 0
        -- 0x00046868 BEQ
        if S.R15 == S.R14 then S.pc = 0x46d6c else S.pc = 0x4686c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46854] = 6

EsoDoom.AotBlocks[0x46860] = function(S)
        -- 0x00046860 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00046864 LW
        S.R14 = S.mem[(S.R5 + (60))] or 0
        -- 0x00046868 BEQ
        if S.R15 == S.R14 then S.pc = 0x46d6c else S.pc = 0x4686c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46860] = 3

EsoDoom.AotBlocks[0x4686c] = function(S)
        -- 0x0004686c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46c20 else S.pc = 0x46870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4686c] = 1

EsoDoom.AotBlocks[0x46870] = function(S)
        -- 0x00046870 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00046874 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046878 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46880 else S.pc = 0x4687c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46870] = 3

EsoDoom.AotBlocks[0x46874] = function(S)
        -- 0x00046874 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046878 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46880 else S.pc = 0x4687c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46874] = 2

EsoDoom.AotBlocks[0x4687c] = function(S)
        -- 0x0004687c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046880 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046884 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4688c else S.pc = 0x46888 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4687c] = 3

EsoDoom.AotBlocks[0x46880] = function(S)
        -- 0x00046880 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046884 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4688c else S.pc = 0x46888 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46880] = 2

EsoDoom.AotBlocks[0x46888] = function(S)
        -- 0x00046888 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004688c SW
        S.mem[(S.R12 + (16))] = S.R15
        -- 0x00046890 LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x00046894 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x00046898 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x0004689c BEQ
        if S.R10 == S.R15 then S.pc = 0x468f0 else S.pc = 0x468a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46888] = 6

EsoDoom.AotBlocks[0x4688c] = function(S)
        -- 0x0004688c SW
        S.mem[(S.R12 + (16))] = S.R15
        -- 0x00046890 LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x00046894 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x00046898 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x0004689c BEQ
        if S.R10 == S.R15 then S.pc = 0x468f0 else S.pc = 0x468a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4688c] = 5

EsoDoom.AotBlocks[0x468a0] = function(S)
        -- 0x000468a0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46c18 else S.pc = 0x468a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468a0] = 1

EsoDoom.AotBlocks[0x468a4] = function(S)
        -- 0x000468a4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000468a8 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000468ac BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x468b4 else S.pc = 0x468b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468a4] = 3

EsoDoom.AotBlocks[0x468a8] = function(S)
        -- 0x000468a8 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000468ac BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x468b4 else S.pc = 0x468b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468a8] = 2

EsoDoom.AotBlocks[0x468b0] = function(S)
        -- 0x000468b0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000468b4 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000468b8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x468c0 else S.pc = 0x468bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468b0] = 3

EsoDoom.AotBlocks[0x468b4] = function(S)
        -- 0x000468b4 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000468b8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x468c0 else S.pc = 0x468bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468b4] = 2

EsoDoom.AotBlocks[0x468bc] = function(S)
        -- 0x000468bc ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000468c0 SW
        S.mem[(S.R12 + (20))] = S.R15
        -- 0x000468c4 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46980 else S.pc = 0x468c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x468bc] = 3

EsoDoom.AotBlocks[0x468c0] = function(S)
        -- 0x000468c0 SW
        S.mem[(S.R12 + (20))] = S.R15
        -- 0x000468c4 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46980 else S.pc = 0x468c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x468c0] = 2

EsoDoom.AotBlocks[0x468c8] = function(S)
        -- 0x000468c8 BEQ
        if S.R31 == S.R0 then S.pc = 0x46d1c else S.pc = 0x468cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x468c8] = 1

EsoDoom.AotBlocks[0x468cc] = function(S)
        -- 0x000468cc ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000468d0 LW
        S.R11 = S.mem[(S.R6 + (20))] or 0
        -- 0x000468d4 SUB
        S.R10 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x000468d8 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000468dc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bb8 else S.pc = 0x468e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468cc] = 5

EsoDoom.AotBlocks[0x468d0] = function(S)
        -- 0x000468d0 LW
        S.R11 = S.mem[(S.R6 + (20))] or 0
        -- 0x000468d4 SUB
        S.R10 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x000468d8 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000468dc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bb8 else S.pc = 0x468e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468d0] = 4

EsoDoom.AotBlocks[0x468d4] = function(S)
        -- 0x000468d4 SUB
        S.R10 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x000468d8 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x000468dc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bb8 else S.pc = 0x468e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468d4] = 3

EsoDoom.AotBlocks[0x468e0] = function(S)
        -- 0x000468e0 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x000468e4 BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bb8 else S.pc = 0x468e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x468e0] = 2

EsoDoom.AotBlocks[0x468e8] = function(S)
        -- 0x000468e8 SW
        S.mem[(S.R16 + (4))] = S.R10
        -- 0x000468ec JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x468e8] = 2

EsoDoom.AotBlocks[0x468f0] = function(S)
        -- 0x000468f0 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000468f4 BEQ
        if S.R9 == S.R0 then S.pc = 0x468d0 else S.pc = 0x468f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x468f0] = 2

EsoDoom.AotBlocks[0x468f8] = function(S)
        -- 0x000468f8 LW
        S.R15 = S.mem[(S.R12 + (24))] or 0
        -- 0x000468fc LW
        S.R14 = S.mem[(S.R6 + (28))] or 0
        -- 0x00046900 BEQ
        if S.R14 == S.R15 then S.pc = 0x46b6c else S.pc = 0x46904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x468f8] = 3

EsoDoom.AotBlocks[0x46904] = function(S)
        -- 0x00046904 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46bf8 else S.pc = 0x46908 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46904] = 1

EsoDoom.AotBlocks[0x46908] = function(S)
        -- 0x00046908 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004690c ADDI
        S.R17 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046910 BGE
        do local a = S.R15; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46918 else S.pc = 0x46914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46908] = 3

EsoDoom.AotBlocks[0x4690c] = function(S)
        -- 0x0004690c ADDI
        S.R17 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046910 BGE
        do local a = S.R15; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46918 else S.pc = 0x46914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4690c] = 2

EsoDoom.AotBlocks[0x46914] = function(S)
        -- 0x00046914 ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00046918 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004691c BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46924 else S.pc = 0x46920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46914] = 3

EsoDoom.AotBlocks[0x46918] = function(S)
        -- 0x00046918 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0004691c BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46924 else S.pc = 0x46920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46918] = 2

EsoDoom.AotBlocks[0x46920] = function(S)
        -- 0x00046920 ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00046924 SW
        S.mem[(S.R12 + (24))] = S.R15
        -- 0x00046928 BNE
        if S.R31 ~= S.R0 then S.pc = 0x46960 else S.pc = 0x4692c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46920] = 3

EsoDoom.AotBlocks[0x46924] = function(S)
        -- 0x00046924 SW
        S.mem[(S.R12 + (24))] = S.R15
        -- 0x00046928 BNE
        if S.R31 ~= S.R0 then S.pc = 0x46960 else S.pc = 0x4692c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46924] = 2

EsoDoom.AotBlocks[0x4692c] = function(S)
        -- 0x0004692c SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00046930 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046934 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46940 else S.pc = 0x46938 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4692c] = 3

EsoDoom.AotBlocks[0x46938] = function(S)
        -- 0x00046938 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x0004693c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46dc4 else S.pc = 0x46940 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46938] = 2

EsoDoom.AotBlocks[0x46940] = function(S)
        -- 0x00046940 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046944 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046948 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46678 else S.pc = 0x4694c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46940] = 3

EsoDoom.AotBlocks[0x46948] = function(S)
        -- 0x00046948 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46678 else S.pc = 0x4694c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46948] = 1

EsoDoom.AotBlocks[0x4694c] = function(S)
        -- 0x0004694c LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046950 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046954 BEQ
        if S.R14 == S.R15 then S.pc = 0x466f0 else S.pc = 0x46958 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4694c] = 3

EsoDoom.AotBlocks[0x46958] = function(S)
        -- 0x00046958 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x0004695c JAL
        S.pc = 0x466bc
        return
end
EsoDoom.AotBlockInsnCounts[0x46958] = 2

EsoDoom.AotBlocks[0x46960] = function(S)
        -- 0x00046960 LW
        S.R15 = S.mem[(S.R6 + (20))] or 0
        -- 0x00046964 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046968 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004696c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046970 BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46db0 else S.pc = 0x46974 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46960] = 5

EsoDoom.AotBlocks[0x46974] = function(S)
        -- 0x00046974 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00046978 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004697c JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46974] = 3

EsoDoom.AotBlocks[0x46980] = function(S)
        -- 0x00046980 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046984 JAL
        S.pc = 0x468f8
        return
end
EsoDoom.AotBlockInsnCounts[0x46980] = 2

EsoDoom.AotBlocks[0x46988] = function(S)
        -- 0x00046988 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0004698c JAL
        S.pc = 0x462c0
        return
end
EsoDoom.AotBlockInsnCounts[0x46988] = 2

EsoDoom.AotBlocks[0x46990] = function(S)
        -- 0x00046990 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00046994 JAL
        S.pc = 0x46288
        return
end
EsoDoom.AotBlockInsnCounts[0x46990] = 2

EsoDoom.AotBlocks[0x46998] = function(S)
        -- 0x00046998 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0004699c JAL
        S.pc = 0x462f8
        return
end
EsoDoom.AotBlockInsnCounts[0x46998] = 2

EsoDoom.AotBlocks[0x469a0] = function(S)
        -- 0x000469a0 LW
        S.R17 = S.mem[(S.R11 + (32))] or 0
        -- 0x000469a4 LW
        S.R15 = S.mem[(S.R11 + (140))] or 0
        -- 0x000469a8 LW
        S.R28 = S.mem[(S.R11 + (152))] or 0
        -- 0x000469ac LUI
        S.R16 = 0x4cc000
        -- 0x000469b0 SUB
        S.R6 = BitAnd((S.R17 - S.R6), 0xFFFFFFFF)
        -- 0x000469b4 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000469b8 SW
        S.mem[(S.R12 + (12))] = S.R17
        -- 0x000469bc SW
        S.mem[(S.R16 + (0))] = S.R6
        -- 0x000469c0 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x000469c4 SW
        S.mem[(S.R12 + (60))] = S.R28
        -- 0x000469c8 JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x469a0] = 11

EsoDoom.AotBlocks[0x469cc] = function(S)
        -- 0x000469cc BEQ
        if S.R7 == S.R0 then S.pc = 0x46b5c else S.pc = 0x469d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x469cc] = 1

EsoDoom.AotBlocks[0x469d0] = function(S)
        -- 0x000469d0 LW
        S.R14 = S.mem[(S.R6 + (4))] or 0
        -- 0x000469d4 BNE
        if S.R9 ~= S.R0 then S.pc = 0x46440 else S.pc = 0x469d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x469d0] = 2

EsoDoom.AotBlocks[0x469d8] = function(S)
        -- 0x000469d8 JAL
        S.pc = 0x46374
        return
end
EsoDoom.AotBlockInsnCounts[0x469d8] = 1

EsoDoom.AotBlocks[0x469dc] = function(S)
        -- 0x000469dc SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000469e0 JAL
        S.pc = 0x46750
        return
end
EsoDoom.AotBlockInsnCounts[0x469dc] = 2

EsoDoom.AotBlocks[0x469e4] = function(S)
        -- 0x000469e4 LW
        S.R6 = S.mem[(S.R11 + (72))] or 0
        -- 0x000469e8 LW
        S.R15 = S.mem[(S.R11 + (144))] or 0
        -- 0x000469ec LW
        S.R28 = S.mem[(S.R11 + (152))] or 0
        -- 0x000469f0 LUI
        S.R16 = 0x4cc000
        -- 0x000469f4 SUB
        S.R17 = BitAnd((S.R6 - S.R17), 0xFFFFFFFF)
        -- 0x000469f8 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x000469fc SW
        S.mem[(S.R12 + (28))] = S.R6
        -- 0x00046a00 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00046a04 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046a08 SW
        S.mem[(S.R12 + (60))] = S.R28
        -- 0x00046a0c JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x469e4] = 11

EsoDoom.AotBlocks[0x46a10] = function(S)
        -- 0x00046a10 LW
        S.R29 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046a14 LUI
        S.R16 = 0x4cc000
        -- 0x00046a18 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046a1c ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x00046a20 SUB
        S.R28 = BitAnd((S.R28 - S.R31), 0xFFFFFFFF)
        -- 0x00046a24 SW
        S.mem[(S.R12 + (12))] = S.R29
        -- 0x00046a28 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046a2c SW
        S.mem[(S.R16 + (0))] = S.R28
        -- 0x00046a30 JAL
        S.pc = 0x464d8
        return
end
EsoDoom.AotBlockInsnCounts[0x46a10] = 9

EsoDoom.AotBlocks[0x46a34] = function(S)
        -- 0x00046a34 LW
        S.R5 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046a38 LW
        S.R31 = S.mem[(S.R11 + (60))] or 0
        -- 0x00046a3c LW
        S.R30 = S.mem[(S.R11 + (72))] or 0
        -- 0x00046a40 LW
        S.R29 = S.mem[(S.R11 + (64))] or 0
        -- 0x00046a44 LW
        S.R15 = S.mem[(S.R11 + (140))] or 0
        -- 0x00046a48 LW
        S.R28 = S.mem[(S.R11 + (144))] or 0
        -- 0x00046a4c ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x00046a50 LW
        S.R7 = S.mem[(S.R11 + (152))] or 0
        -- 0x00046a54 SUB
        S.R17 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00046a58 LUI
        S.R16 = 0x4cc000
        -- 0x00046a5c ADD
        S.R6 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00046a60 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046a64 SUB
        S.R6 = BitAnd((S.R6 - S.R29), 0xFFFFFFFF)
        -- 0x00046a68 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x00046a6c SW
        S.mem[(S.R12 + (12))] = S.R5
        -- 0x00046a70 SW
        S.mem[(S.R16 + (0))] = S.R17
        -- 0x00046a74 SW
        S.mem[(S.R12 + (16))] = S.R31
        -- 0x00046a78 SW
        S.mem[(S.R12 + (28))] = S.R30
        -- 0x00046a7c SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x00046a80 SW
        S.mem[(S.R12 + (20))] = S.R29
        -- 0x00046a84 ADD
        S.R15 = BitAnd((S.R15 + S.R28), 0xFFFFFFFF)
        -- 0x00046a88 SW
        S.mem[(S.R12 + (52))] = S.R28
        -- 0x00046a8c SW
        S.mem[(S.R12 + (60))] = S.R7
        -- 0x00046a90 JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x46a34] = 24

EsoDoom.AotBlocks[0x46a94] = function(S)
        -- 0x00046a94 LW
        S.R28 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046a98 SW
        S.mem[(S.R12 + (44))] = S.R28
        -- 0x00046a9c BEQ
        if S.R6 == S.R0 then S.pc = 0x46c4c else S.pc = 0x46aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46a94] = 3

EsoDoom.AotBlocks[0x46aa0] = function(S)
        -- 0x00046aa0 LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046aa4 LW
        S.R31 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046aa8 ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x00046aac LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046ab0 ADD
        S.R11 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00046ab4 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046ab8 SUB
        S.R15 = BitAnd((S.R11 - S.R29), 0xFFFFFFFF)
        -- 0x00046abc SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046ac0 BEQ
        if S.R28 == S.R0 then S.pc = 0x45fc0 else S.pc = 0x46ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46aa0] = 9

EsoDoom.AotBlocks[0x46aac] = function(S)
        -- 0x00046aac LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046ab0 ADD
        S.R11 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00046ab4 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046ab8 SUB
        S.R15 = BitAnd((S.R11 - S.R29), 0xFFFFFFFF)
        -- 0x00046abc SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046ac0 BEQ
        if S.R28 == S.R0 then S.pc = 0x45fc0 else S.pc = 0x46ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46aac] = 6

EsoDoom.AotBlocks[0x46ab4] = function(S)
        -- 0x00046ab4 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046ab8 SUB
        S.R15 = BitAnd((S.R11 - S.R29), 0xFFFFFFFF)
        -- 0x00046abc SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046ac0 BEQ
        if S.R28 == S.R0 then S.pc = 0x45fc0 else S.pc = 0x46ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ab4] = 4

EsoDoom.AotBlocks[0x46ac4] = function(S)
        -- 0x00046ac4 LW
        S.R11 = S.mem[(S.R3 + (688))] or 0
        -- 0x00046ac8 ADDI
        S.R28 = BitAnd((S.R11 + (120)), 0xFFFFFFFF)
        -- 0x00046acc BEQ
        if S.R6 == S.R0 then S.pc = 0x46b08 else S.pc = 0x46ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ac4] = 3

EsoDoom.AotBlocks[0x46ad0] = function(S)
        -- 0x00046ad0 LW
        S.R15 = S.mem[(S.R28 + (20))] or 0
        -- 0x00046ad4 SW
        S.mem[(S.R12 + (48))] = S.R15
        -- 0x00046ad8 BEQ
        if S.R17 == S.R0 then S.pc = 0x46b2c else S.pc = 0x46adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ad0] = 3

EsoDoom.AotBlocks[0x46adc] = function(S)
        -- 0x00046adc LW
        S.R15 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046ae0 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046ae4 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046ae8 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046aec LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046af0 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046af4 LW
        S.R17 = S.mem[(S.R28 + (20))] or 0
        -- 0x00046af8 LW
        S.R12 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046afc ADD
        S.R12 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00046b00 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046b04 JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x46adc] = 11

EsoDoom.AotBlocks[0x46af8] = function(S)
        -- 0x00046af8 LW
        S.R12 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046afc ADD
        S.R12 = BitAnd((S.R17 + S.R12), 0xFFFFFFFF)
        -- 0x00046b00 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046b04 JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x46af8] = 4

EsoDoom.AotBlocks[0x46b08] = function(S)
        -- 0x00046b08 BEQ
        if S.R17 == S.R0 then S.pc = 0x46248 else S.pc = 0x46b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b08] = 1

EsoDoom.AotBlocks[0x46b0c] = function(S)
        -- 0x00046b0c LW
        S.R15 = S.mem[(S.R28 + (24))] or 0
        -- 0x00046b10 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046b14 SW
        S.mem[(S.R12 + (52))] = S.R15
        -- 0x00046b18 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046b1c SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046b20 LW
        S.R6 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046b24 SW
        S.mem[(S.R12 + (60))] = S.R6
        -- 0x00046b28 JAL
        S.pc = 0x46af8
        return
end
EsoDoom.AotBlockInsnCounts[0x46b0c] = 8

EsoDoom.AotBlocks[0x46b2c] = function(S)
        -- 0x00046b2c LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x00046b30 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x00046b34 LW
        S.R17 = S.mem[(S.R28 + (32))] or 0
        -- 0x00046b38 SW
        S.mem[(S.R12 + (60))] = S.R17
        -- 0x00046b3c LW
        S.R12 = S.mem[(S.R28 + (20))] or 0
        -- 0x00046b40 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046b44 JAL
        S.pc = 0x46258
        return
end
EsoDoom.AotBlockInsnCounts[0x46b2c] = 7

EsoDoom.AotBlocks[0x46b48] = function(S)
        -- 0x00046b48 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00046b4c LW
        S.R16 = S.mem[(S.R5 + (28))] or 0
        -- 0x00046b50 BNE
        if S.R16 ~= S.R15 then S.pc = 0x465f0 else S.pc = 0x46b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b48] = 3

EsoDoom.AotBlocks[0x46b54] = function(S)
        -- 0x00046b54 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046b58 JAL
        S.pc = 0x46620
        return
end
EsoDoom.AotBlockInsnCounts[0x46b54] = 2

EsoDoom.AotBlocks[0x46b5c] = function(S)
        -- 0x00046b5c ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00046b60 BEQ
        if S.R9 == S.R0 then S.pc = 0x46374 else S.pc = 0x46b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b5c] = 2

EsoDoom.AotBlocks[0x46b64] = function(S)
        -- 0x00046b64 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046b68 JAL
        S.pc = 0x46440
        return
end
EsoDoom.AotBlockInsnCounts[0x46b64] = 2

EsoDoom.AotBlocks[0x46b6c] = function(S)
        -- 0x00046b6c BEQ
        if S.R31 == S.R0 then S.pc = 0x46c54 else S.pc = 0x46b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b6c] = 1

EsoDoom.AotBlocks[0x46b70] = function(S)
        -- 0x00046b70 LW
        S.R15 = S.mem[(S.R6 + (20))] or 0
        -- 0x00046b74 ADDI
        S.R17 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046b78 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00046b7c SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00046b80 BGE
        do local a = S.R17; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46cc4 else S.pc = 0x46b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b70] = 5

EsoDoom.AotBlocks[0x46b84] = function(S)
        -- 0x00046b84 SW
        S.mem[(S.R16 + (4))] = S.R17
        -- 0x00046b88 JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46b84] = 2

EsoDoom.AotBlocks[0x46b8c] = function(S)
        -- 0x00046b8c LUI
        S.R12 = 0x4cc000
        -- 0x00046b90 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046b94 LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x00046b98 LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x00046b9c LUI
        S.R16 = 0x4cc000
        -- 0x00046ba0 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x00046ba4 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046ba8 BNE
        if S.R10 ~= S.R15 then S.pc = 0x468a0 else S.pc = 0x46bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x46b8c] = 8

EsoDoom.AotBlocks[0x46bac] = function(S)
        -- 0x00046bac BNE
        if S.R9 ~= S.R0 then S.pc = 0x468f8 else S.pc = 0x46bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46bac] = 1

EsoDoom.AotBlocks[0x46bb0] = function(S)
        -- 0x00046bb0 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00046bb4 JAL
        S.pc = 0x468d4
        return
end
EsoDoom.AotBlockInsnCounts[0x46bb0] = 2

EsoDoom.AotBlocks[0x46bb8] = function(S)
        -- 0x00046bb8 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046bbc JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46bb8] = 2

EsoDoom.AotBlocks[0x46bc0] = function(S)
        -- 0x00046bc0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046bc4 JAL
        S.pc = 0x46570
        return
end
EsoDoom.AotBlockInsnCounts[0x46bc0] = 2

EsoDoom.AotBlocks[0x46bc8] = function(S)
        -- 0x00046bc8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046bcc JAL
        S.pc = 0x460d4
        return
end
EsoDoom.AotBlockInsnCounts[0x46bc8] = 2

EsoDoom.AotBlocks[0x46bd0] = function(S)
        -- 0x00046bd0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00046bd4 JAL
        S.pc = 0x46178
        return
end
EsoDoom.AotBlockInsnCounts[0x46bd0] = 2

EsoDoom.AotBlocks[0x46bd8] = function(S)
        -- 0x00046bd8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046bdc JAL
        S.pc = 0x465f8
        return
end
EsoDoom.AotBlockInsnCounts[0x46bd8] = 2

EsoDoom.AotBlocks[0x46be0] = function(S)
        -- 0x00046be0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046be4 JAL
        S.pc = 0x465c4
        return
end
EsoDoom.AotBlockInsnCounts[0x46be0] = 2

EsoDoom.AotBlocks[0x46be8] = function(S)
        -- 0x00046be8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046bec JAL
        S.pc = 0x46144
        return
end
EsoDoom.AotBlockInsnCounts[0x46be8] = 2

EsoDoom.AotBlocks[0x46bf0] = function(S)
        -- 0x00046bf0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046bf4 JAL
        S.pc = 0x4610c
        return
end
EsoDoom.AotBlockInsnCounts[0x46bf0] = 2

EsoDoom.AotBlocks[0x46bf8] = function(S)
        -- 0x00046bf8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046bfc JAL
        S.pc = 0x4690c
        return
end
EsoDoom.AotBlockInsnCounts[0x46bf8] = 2

EsoDoom.AotBlocks[0x46c00] = function(S)
        -- 0x00046c00 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046c04 JAL
        S.pc = 0x46654
        return
end
EsoDoom.AotBlockInsnCounts[0x46c00] = 2

EsoDoom.AotBlocks[0x46c08] = function(S)
        -- 0x00046c08 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046c0c JAL
        S.pc = 0x46690
        return
end
EsoDoom.AotBlockInsnCounts[0x46c08] = 2

EsoDoom.AotBlocks[0x46c10] = function(S)
        -- 0x00046c10 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046c14 JAL
        S.pc = 0x466c4
        return
end
EsoDoom.AotBlockInsnCounts[0x46c10] = 2

EsoDoom.AotBlocks[0x46c18] = function(S)
        -- 0x00046c18 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046c1c JAL
        S.pc = 0x468a8
        return
end
EsoDoom.AotBlockInsnCounts[0x46c18] = 2

EsoDoom.AotBlocks[0x46c20] = function(S)
        -- 0x00046c20 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00046c24 JAL
        S.pc = 0x46874
        return
end
EsoDoom.AotBlockInsnCounts[0x46c20] = 2

EsoDoom.AotBlocks[0x46c28] = function(S)
        -- 0x00046c28 LW
        S.R31 = S.mem[(S.R11 + (72))] or 0
        -- 0x00046c2c LUI
        S.R16 = 0x4cc000
        -- 0x00046c30 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046c34 ADD
        S.R28 = BitAnd((S.R28 + S.R31), 0xFFFFFFFF)
        -- 0x00046c38 SUB
        S.R28 = BitAnd((S.R28 - S.R29), 0xFFFFFFFF)
        -- 0x00046c3c SW
        S.mem[(S.R12 + (28))] = S.R31
        -- 0x00046c40 ADDI
        S.R11 = BitAnd((S.R11 + (80)), 0xFFFFFFFF)
        -- 0x00046c44 SW
        S.mem[(S.R16 + (4))] = S.R28
        -- 0x00046c48 JAL
        S.pc = 0x464e4
        return
end
EsoDoom.AotBlockInsnCounts[0x46c28] = 9

EsoDoom.AotBlocks[0x46c4c] = function(S)
        -- 0x00046c4c LW
        S.R28 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046c50 JAL
        S.pc = 0x46aac
        return
end
EsoDoom.AotBlockInsnCounts[0x46c4c] = 2

EsoDoom.AotBlocks[0x46c54] = function(S)
        -- 0x00046c54 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00046c58 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046c5c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46c68 else S.pc = 0x46c60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c54] = 3

EsoDoom.AotBlocks[0x46c60] = function(S)
        -- 0x00046c60 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046c64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46d64 else S.pc = 0x46c68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c60] = 2

EsoDoom.AotBlocks[0x46c68] = function(S)
        -- 0x00046c68 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046c6c JAL
        S.pc = 0x46948
        return
end
EsoDoom.AotBlockInsnCounts[0x46c68] = 2

EsoDoom.AotBlocks[0x46c70] = function(S)
        -- 0x00046c70 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x00046c74 LW
        S.R16 = S.mem[(S.R5 + (28))] or 0
        -- 0x00046c78 BNE
        if S.R16 ~= S.R15 then S.pc = 0x465f0 else S.pc = 0x46c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c70] = 3

EsoDoom.AotBlocks[0x46c7c] = function(S)
        -- 0x00046c7c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00046c80 JAL
        S.pc = 0x46620
        return
end
EsoDoom.AotBlockInsnCounts[0x46c7c] = 2

EsoDoom.AotBlocks[0x46c84] = function(S)
        -- 0x00046c84 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046c88 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046c8c ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046c90 BNE
        if S.R14 ~= S.R15 then S.pc = 0x466bc else S.pc = 0x46c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46c84] = 4

EsoDoom.AotBlocks[0x46c94] = function(S)
        -- 0x00046c94 LW
        S.R11 = S.mem[(S.R17 + (20))] or 0
        -- 0x00046c98 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046c9c JAL
        S.pc = 0x466f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46c94] = 3

EsoDoom.AotBlocks[0x46ca0] = function(S)
        -- 0x00046ca0 LUI
        S.R12 = 0x4cc000
        -- 0x00046ca4 ADDI
        S.R12 = BitAnd((S.R12 + (-1732)), 0xFFFFFFFF)
        -- 0x00046ca8 LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046cac LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046cb0 LUI
        S.R16 = 0x4cc000
        -- 0x00046cb4 BEQ
        if S.R14 == S.R15 then S.pc = 0x46cd4 else S.pc = 0x46cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ca0] = 6

EsoDoom.AotBlocks[0x46cb8] = function(S)
        -- 0x00046cb8 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046cbc ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046cc0 JAL
        S.pc = 0x466bc
        return
end
EsoDoom.AotBlockInsnCounts[0x46cb8] = 3

EsoDoom.AotBlocks[0x46cc4] = function(S)
        -- 0x00046cc4 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046cc8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46d98 else S.pc = 0x46ccc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46cc4] = 2

EsoDoom.AotBlocks[0x46ccc] = function(S)
        -- 0x00046ccc SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046cd0 JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46ccc] = 2

EsoDoom.AotBlocks[0x46cd4] = function(S)
        -- 0x00046cd4 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046cd8 JAL
        S.pc = 0x466f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46cd4] = 2

EsoDoom.AotBlocks[0x46cdc] = function(S)
        -- 0x00046cdc LW
        S.R15 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046ce0 LW
        S.R12 = S.mem[(S.R11 + (24))] or 0
        -- 0x00046ce4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00046ce8 SUB
        S.R15 = BitAnd((S.R15 - S.R29), 0xFFFFFFFF)
        -- 0x00046cec SW
        S.mem[(S.R16 + (8))] = S.R15
        -- 0x00046cf0 JAL
        S.pc = 0x45fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x46cdc] = 6

EsoDoom.AotBlocks[0x46cf4] = function(S)
        -- 0x00046cf4 LW
        S.R29 = S.mem[(S.R11 + (28))] or 0
        -- 0x00046cf8 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046cfc SW
        S.mem[(S.R12 + (40))] = S.R29
        -- 0x00046d00 BEQ
        if S.R28 == S.R0 then S.pc = 0x46d14 else S.pc = 0x46d04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46cf4] = 4

EsoDoom.AotBlocks[0x46d04] = function(S)
        -- 0x00046d04 LW
        S.R28 = S.mem[(S.R11 + (32))] or 0
        -- 0x00046d08 SW
        S.mem[(S.R12 + (44))] = S.R28
        -- 0x00046d0c LW
        S.R28 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046d10 JAL
        S.pc = 0x46aac
        return
end
EsoDoom.AotBlockInsnCounts[0x46d04] = 4

EsoDoom.AotBlocks[0x46d14] = function(S)
        -- 0x00046d14 LW
        S.R11 = S.mem[(S.R11 + (20))] or 0
        -- 0x00046d18 JAL
        S.pc = 0x46ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x46d14] = 2

EsoDoom.AotBlocks[0x46d1c] = function(S)
        -- 0x00046d1c ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046d20 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00046d24 JAL
        S.pc = 0x468d4
        return
end
EsoDoom.AotBlockInsnCounts[0x46d1c] = 3

EsoDoom.AotBlocks[0x46d28] = function(S)
        -- 0x00046d28 SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00046d2c ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046d30 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46738 else S.pc = 0x46d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d28] = 3

EsoDoom.AotBlocks[0x46d34] = function(S)
        -- 0x00046d34 LUI
        S.R16 = 0x4cc000
        -- 0x00046d38 ADDI
        S.R16 = BitAnd((S.R16 + (-1748)), 0xFFFFFFFF)
        -- 0x00046d3c SW
        S.mem[(S.R16 + (0))] = S.R14
        -- 0x00046d40 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046d44 JAL
        S.pc = 0x46860
        return
end
EsoDoom.AotBlockInsnCounts[0x46d34] = 5

EsoDoom.AotBlocks[0x46d48] = function(S)
        -- 0x00046d48 BNE
        if S.R7 ~= S.R0 then S.pc = 0x46678 else S.pc = 0x46d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d48] = 1

EsoDoom.AotBlocks[0x46d4c] = function(S)
        -- 0x00046d4c LW
        S.R15 = S.mem[(S.R12 + (40))] or 0
        -- 0x00046d50 LW
        S.R14 = S.mem[(S.R5 + (108))] or 0
        -- 0x00046d54 ADDI
        S.R17 = BitAnd((S.R5 + (80)), 0xFFFFFFFF)
        -- 0x00046d58 BNE
        if S.R15 ~= S.R14 then S.pc = 0x466bc else S.pc = 0x46d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d4c] = 4

EsoDoom.AotBlocks[0x46d5c] = function(S)
        -- 0x00046d5c LW
        S.R11 = S.mem[(S.R17 + (20))] or 0
        -- 0x00046d60 JAL
        S.pc = 0x466f0
        return
end
EsoDoom.AotBlockInsnCounts[0x46d5c] = 2

EsoDoom.AotBlocks[0x46d64] = function(S)
        -- 0x00046d64 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046d68 JAL
        S.pc = 0x46948
        return
end
EsoDoom.AotBlockInsnCounts[0x46d64] = 2

EsoDoom.AotBlocks[0x46d6c] = function(S)
        -- 0x00046d6c LW
        S.R15 = S.mem[(S.R12 + (20))] or 0
        -- 0x00046d70 LW
        S.R10 = S.mem[(S.R5 + (64))] or 0
        -- 0x00046d74 ADDI
        S.R6 = BitAnd((S.R5 + (40)), 0xFFFFFFFF)
        -- 0x00046d78 BNE
        if S.R10 ~= S.R15 then S.pc = 0x468a0 else S.pc = 0x46d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d6c] = 4

EsoDoom.AotBlocks[0x46d7c] = function(S)
        -- 0x00046d7c BNE
        if S.R9 ~= S.R0 then S.pc = 0x468f8 else S.pc = 0x46d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d7c] = 1

EsoDoom.AotBlocks[0x46d80] = function(S)
        -- 0x00046d80 JAL
        S.pc = 0x468d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46d80] = 1

EsoDoom.AotBlocks[0x46d84] = function(S)
        -- 0x00046d84 ADDI
        S.R14 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00046d88 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46da0 else S.pc = 0x46d8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46d84] = 2

EsoDoom.AotBlocks[0x46d8c] = function(S)
        -- 0x00046d8c LUI
        S.R14 = 0x4cc000
        -- 0x00046d90 SW
        S.mem[(S.R14 + (-1748))] = S.R15
        -- 0x00046d94 JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46d8c] = 3

EsoDoom.AotBlocks[0x46d98] = function(S)
        -- 0x00046d98 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046d9c JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46d98] = 2

EsoDoom.AotBlocks[0x46da0] = function(S)
        -- 0x00046da0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00046da4 LUI
        S.R15 = 0x4cc000
        -- 0x00046da8 SW
        S.mem[(S.R15 + (-1748))] = S.R10
        -- 0x00046dac JAL
        S.pc = 0x461d0
        return
end
EsoDoom.AotBlockInsnCounts[0x46da0] = 4

EsoDoom.AotBlocks[0x46db0] = function(S)
        -- 0x00046db0 ADDI
        S.R14 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00046db4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46dd0 else S.pc = 0x46db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46db0] = 2

EsoDoom.AotBlocks[0x46db8] = function(S)
        -- 0x00046db8 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046dbc ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046dc0 JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46db8] = 3

EsoDoom.AotBlocks[0x46dc4] = function(S)
        -- 0x00046dc4 SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x00046dc8 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046dcc JAL
        S.pc = 0x46948
        return
end
EsoDoom.AotBlockInsnCounts[0x46dc4] = 3

EsoDoom.AotBlocks[0x46dd0] = function(S)
        -- 0x00046dd0 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x00046dd4 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00046dd8 JAL
        S.pc = 0x46640
        return
end
EsoDoom.AotBlockInsnCounts[0x46dd0] = 3

EsoDoom.AotBlocks[0x46ddc] = function(S)
        -- 0x00046ddc LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x00046de0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00046de4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046de8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046dec SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00046df0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00046df4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00046df8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00046dfc SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00046e00 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00046e04 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00046e08 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00046e0c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00046e10 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00046e14 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00046e18 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00046e1c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00046e20 JAL
        S.R1 = 0x46e24
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x46ddc] = 18

EsoDoom.AotBlocks[0x46e24] = function(S)
        -- 0x00046e24 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00046e28 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00046e2c BEQ
        if S.R14 == S.R15 then S.pc = 0x46ee0 else S.pc = 0x46e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e24] = 3

EsoDoom.AotBlocks[0x46e30] = function(S)
        -- 0x00046e30 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00046e34 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00046e38 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46ee0 else S.pc = 0x46e3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e30] = 3

EsoDoom.AotBlocks[0x46e3c] = function(S)
        -- 0x00046e3c LUI
        S.R18 = 0x7c000
        -- 0x00046e40 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00046e44 ADDI
        S.R18 = BitAnd((S.R18 + (-940)), 0xFFFFFFFF)
        -- 0x00046e48 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00046e4c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046e50 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46ee0 else S.pc = 0x46e54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e3c] = 6

EsoDoom.AotBlocks[0x46e54] = function(S)
        -- 0x00046e54 LUI
        S.R19 = 0x7c000
        -- 0x00046e58 ADDI
        S.R19 = BitAnd((S.R19 + (-956)), 0xFFFFFFFF)
        -- 0x00046e5c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046e60 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00046e64 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00046e68 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046e6c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00046e70 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00046e74 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00046e78 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00046e7c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046e80 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46eb0 else S.pc = 0x46e84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e54] = 12

EsoDoom.AotBlocks[0x46e64] = function(S)
        -- 0x00046e64 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00046e68 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046e6c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00046e70 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00046e74 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00046e78 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00046e7c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046e80 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46eb0 else S.pc = 0x46e84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e64] = 8

EsoDoom.AotBlocks[0x46e84] = function(S)
        -- 0x00046e84 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00046e88 BGE
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46ee0 else S.pc = 0x46e8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e84] = 2

EsoDoom.AotBlocks[0x46e8c] = function(S)
        -- 0x00046e8c ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00046e90 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046e94 ADDI
        S.R9 = BitAnd((S.R9 + (56)), 0xFFFFFFFF)
        -- 0x00046e98 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00046e9c LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00046ea0 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00046ea4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00046ea8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046eac BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46e84 else S.pc = 0x46eb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46e8c] = 9

EsoDoom.AotBlocks[0x46eb0] = function(S)
        -- 0x00046eb0 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00046eb4 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00046eb8 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x00046ebc ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00046ec0 ADDI
        S.R9 = BitAnd((S.R9 + (56)), 0xFFFFFFFF)
        -- 0x00046ec4 JAL
        S.R1 = 0x46ec8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x46eb0] = 6

EsoDoom.AotBlocks[0x46ec8] = function(S)
        -- 0x00046ec8 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00046ecc LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046ed0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00046ed4 ADD
        S.R15 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x00046ed8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00046edc BLT
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x46e64 else S.pc = 0x46ee0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x46ec8] = 6

EsoDoom.AotBlocks[0x46ee0] = function(S)
        -- 0x00046ee0 JAL
        S.R1 = 0x46ee4
        S.pc = 0x4552c
        return
end
EsoDoom.AotBlockInsnCounts[0x46ee0] = 1

EsoDoom.AotBlocks[0x46ee4] = function(S)
        -- 0x00046ee4 LW
        S.R12 = S.mem[(S.R3 + (592))] or 0
        -- 0x00046ee8 ADDI
        S.R10 = BitAnd((S.R0 + (269)), 0xFFFFFFFF)
        -- 0x00046eec ADDI
        S.R11 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00046ef0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046ef4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046ef8 LUI
        S.R26 = 0x498000
        -- 0x00046efc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00046f00 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00046f04 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00046f08 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00046f0c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00046f10 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00046f14 SLLI
        S.R14 = BitAnd((S.R15 * 32768), 0xFFFFFFFF)
        -- 0x00046f18 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00046f1c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00046f20 JAL
        S.R1 = 0x46f24
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x46ee4] = 16

EsoDoom.AotBlocks[0x46f24] = function(S)
        -- 0x00046f24 LW
        S.R12 = S.mem[(S.R3 + (600))] or 0
        -- 0x00046f28 ADDI
        S.R11 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00046f2c ADDI
        S.R10 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00046f30 JAL
        S.R1 = 0x46f34
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x46f24] = 4

EsoDoom.AotBlocks[0x46f34] = function(S)
        -- 0x00046f34 LW
        S.R12 = S.mem[(S.R3 + (596))] or 0
        -- 0x00046f38 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00046f3c ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00046f40 JAL
        S.R1 = 0x46f44
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x46f34] = 4

EsoDoom.AotBlocks[0x46f44] = function(S)
        -- 0x00046f44 ADDI
        S.R26 = BitAnd((S.R26 + (980)), 0xFFFFFFFF)
        -- 0x00046f48 LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x00046f4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x472c4 else S.pc = 0x46f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f44] = 3

EsoDoom.AotBlocks[0x46f50] = function(S)
        -- 0x00046f50 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00046f54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x474d0 else S.pc = 0x46f58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f50] = 2

EsoDoom.AotBlocks[0x46f58] = function(S)
        -- 0x00046f58 LW
        S.R15 = S.mem[(S.R26 + (8))] or 0
        -- 0x00046f5c BNE
        if S.R15 ~= S.R0 then S.pc = 0x473c8 else S.pc = 0x46f60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f58] = 2

EsoDoom.AotBlocks[0x46f60] = function(S)
        -- 0x00046f60 LW
        S.R15 = S.mem[(S.R26 + (12))] or 0
        -- 0x00046f64 BNE
        if S.R15 ~= S.R0 then S.pc = 0x471bc else S.pc = 0x46f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f60] = 2

EsoDoom.AotBlocks[0x46f68] = function(S)
        -- 0x00046f68 LUI
        S.R9 = 0x4cc000
        -- 0x00046f6c ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00046f70 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x00046f74 LUI
        S.R22 = 0x4cc000
        -- 0x00046f78 LUI
        S.R21 = 0x4cc000
        -- 0x00046f7c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046f80 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00046f84 ADDI
        S.R13 = BitAnd((S.R22 + (-1748)), 0xFFFFFFFF)
        -- 0x00046f88 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00046f8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00046f90 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00046f94 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00046f98 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00046f9c ADDI
        S.R15 = BitAnd((S.R21 + (-1732)), 0xFFFFFFFF)
        -- 0x00046fa0 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00046fa4 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00046fa8 ADDI
        S.R19 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00046fac ADDI
        S.R8 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x00046fb0 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00046fb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4701c else S.pc = 0x46fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46f68] = 20

EsoDoom.AotBlocks[0x46fb0] = function(S)
        -- 0x00046fb0 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x00046fb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4701c else S.pc = 0x46fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46fb0] = 2

EsoDoom.AotBlocks[0x46fb8] = function(S)
        -- 0x00046fb8 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00046fbc ADDI
        S.R8 = BitAnd((S.R8 + (33)), 0xFFFFFFFF)
        -- 0x00046fc0 ADDI
        S.R15 = BitAnd((S.R0 + (210)), 0xFFFFFFFF)
        -- 0x00046fc4 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00046fc8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00046fcc LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00046fd0 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00046fd4 ADDI
        S.R14 = BitAnd((S.R14 + (16)), 0xFFFFFFFF)
        -- 0x00046fd8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00046fdc BNE
        if S.R8 ~= S.R15 then S.pc = 0x46fb0 else S.pc = 0x46fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46fb8] = 10

EsoDoom.AotBlocks[0x46fe0] = function(S)
        -- 0x00046fe0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00046fe4 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00046fe8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00046fec LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00046ff0 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00046ff4 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00046ff8 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00046ffc LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00047000 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00047004 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00047008 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004700c LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00047010 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00047014 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00047018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x46fe0] = 15

EsoDoom.AotBlocks[0x4701c] = function(S)
        -- 0x0004701c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00047020 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x00047024 LW
        S.R23 = S.mem[(S.R2 + (0))] or 0
        -- 0x00047028 LUI
        S.R20 = 0x66666000
        -- 0x0004702c ADDI
        S.R20 = BitAnd((S.R20 + (1639)), 0xFFFFFFFF)
        -- 0x00047030 ADDI
        S.R24 = BitAnd((S.R15 + (82)), 0xFFFFFFFF)
        -- 0x00047034 ADDI
        S.R27 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00047038 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0004703c BNE
        if S.R15 ~= S.R0 then S.pc = 0x47108 else S.pc = 0x47040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4701c] = 9

EsoDoom.AotBlocks[0x47038] = function(S)
        -- 0x00047038 LW
        S.R15 = S.mem[(S.R27 + (0))] or 0
        -- 0x0004703c BNE
        if S.R15 ~= S.R0 then S.pc = 0x47108 else S.pc = 0x47040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47038] = 2

EsoDoom.AotBlocks[0x47040] = function(S)
        -- 0x00047040 LUI
        S.R15 = 0x498000
        -- 0x00047044 ADDI
        S.R27 = BitAnd((S.R27 + (4)), 0xFFFFFFFF)
        -- 0x00047048 ADDI
        S.R15 = BitAnd((S.R15 + (996)), 0xFFFFFFFF)
        -- 0x0004704c ADDI
        S.R23 = BitAnd((S.R23 + (4)), 0xFFFFFFFF)
        -- 0x00047050 ADDI
        S.R24 = BitAnd((S.R24 + (40)), 0xFFFFFFFF)
        -- 0x00047054 BNE
        if S.R15 ~= S.R27 then S.pc = 0x47038 else S.pc = 0x47058 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47040] = 6

EsoDoom.AotBlocks[0x47058] = function(S)
        -- 0x00047058 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004705c LW
        S.R21 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047060 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00047064 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4706c else S.pc = 0x47068 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47058] = 4

EsoDoom.AotBlocks[0x47068] = function(S)
        -- 0x00047068 SUB
        S.R13 = BitAnd((S.R0 - S.R21), 0xFFFFFFFF)
        -- 0x0004706c ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00047070 BEQ
        if S.R13 == S.R15 then S.pc = 0x46fb8 else S.pc = 0x47074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47068] = 3

EsoDoom.AotBlocks[0x4706c] = function(S)
        -- 0x0004706c ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00047070 BEQ
        if S.R13 == S.R15 then S.pc = 0x46fb8 else S.pc = 0x47074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4706c] = 2

EsoDoom.AotBlocks[0x47074] = function(S)
        -- 0x00047074 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047078 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004707c LUI
        S.R23 = 0x66666000
        -- 0x00047080 SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x00047084 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00047088 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004708c SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00047090 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00047094 ADDI
        S.R23 = BitAnd((S.R23 + (1639)), 0xFFFFFFFF)
        -- 0x00047098 ADDI
        S.R27 = BitAnd((S.R15 + (269)), 0xFFFFFFFF)
        -- 0x0004709c ADDI
        S.R18 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000470a0 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000470a4 JAL
        S.pc = 0x470ac
        return
end
EsoDoom.AotBlockInsnCounts[0x47074] = 13

EsoDoom.AotBlocks[0x470a8] = function(S)
        -- 0x000470a8 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000470ac MULH
        do local a = S.R13; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x000470b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000470b4 SUB
        S.R27 = BitAnd((S.R27 - S.R20), 0xFFFFFFFF)
        -- 0x000470b8 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000470bc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000470c0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x000470c4 SUB
        S.R24 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000470c8 SLLI
        S.R15 = BitAnd((S.R24 * 4), 0xFFFFFFFF)
        -- 0x000470cc ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x000470d0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000470d4 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000470d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000470dc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000470e0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000470e4 JAL
        S.R1 = 0x470e8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x470a8] = 16

EsoDoom.AotBlocks[0x470ac] = function(S)
        -- 0x000470ac MULH
        do local a = S.R13; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x000470b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000470b4 SUB
        S.R27 = BitAnd((S.R27 - S.R20), 0xFFFFFFFF)
        -- 0x000470b8 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000470bc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000470c0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x000470c4 SUB
        S.R24 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000470c8 SLLI
        S.R15 = BitAnd((S.R24 * 4), 0xFFFFFFFF)
        -- 0x000470cc ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x000470d0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000470d4 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000470d8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000470dc ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000470e0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000470e4 JAL
        S.R1 = 0x470e8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x470ac] = 15

EsoDoom.AotBlocks[0x470e8] = function(S)
        -- 0x000470e8 ADDI
        S.R13 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000470ec BNE
        if S.R18 ~= S.R22 then S.pc = 0x470a8 else S.pc = 0x470f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x470e8] = 2

EsoDoom.AotBlocks[0x470f0] = function(S)
        -- 0x000470f0 BGE
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x46fb8 else S.pc = 0x470f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x470f0] = 1

EsoDoom.AotBlocks[0x470f4] = function(S)
        -- 0x000470f4 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x000470f8 ADDI
        S.R10 = BitAnd((S.R27 + (-8)), 0xFFFFFFFF)
        -- 0x000470fc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00047100 JAL
        S.R1 = 0x47104
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x470f4] = 4

EsoDoom.AotBlocks[0x47104] = function(S)
        -- 0x00047104 JAL
        S.pc = 0x46fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x47104] = 1

EsoDoom.AotBlocks[0x47108] = function(S)
        -- 0x00047108 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x0004710c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00047110 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00047114 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4711c else S.pc = 0x47118 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47108] = 4

EsoDoom.AotBlocks[0x47118] = function(S)
        -- 0x00047118 SUB
        S.R13 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0004711c ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00047120 BEQ
        if S.R13 == S.R15 then S.pc = 0x47040 else S.pc = 0x47124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47118] = 3

EsoDoom.AotBlocks[0x4711c] = function(S)
        -- 0x0004711c ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00047120 BEQ
        if S.R13 == S.R15 then S.pc = 0x47040 else S.pc = 0x47124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4711c] = 2

EsoDoom.AotBlocks[0x47124] = function(S)
        -- 0x00047124 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047128 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004712c ADDI
        S.R21 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00047130 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x00047134 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00047138 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x0004713c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00047140 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047144 JAL
        S.pc = 0x4714c
        return
end
EsoDoom.AotBlockInsnCounts[0x47124] = 9

EsoDoom.AotBlocks[0x47148] = function(S)
        -- 0x00047148 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004714c MULH
        do local a = S.R13; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00047150 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00047154 SUB
        S.R21 = BitAnd((S.R21 - S.R18), 0xFFFFFFFF)
        -- 0x00047158 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004715c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00047160 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00047164 SUB
        S.R25 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00047168 SLLI
        S.R15 = BitAnd((S.R25 * 4), 0xFFFFFFFF)
        -- 0x0004716c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00047170 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00047174 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00047178 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004717c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00047180 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047184 JAL
        S.R1 = 0x47188
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47148] = 16

EsoDoom.AotBlocks[0x4714c] = function(S)
        -- 0x0004714c MULH
        do local a = S.R13; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00047150 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00047154 SUB
        S.R21 = BitAnd((S.R21 - S.R18), 0xFFFFFFFF)
        -- 0x00047158 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004715c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00047160 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00047164 SUB
        S.R25 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00047168 SLLI
        S.R15 = BitAnd((S.R25 * 4), 0xFFFFFFFF)
        -- 0x0004716c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00047170 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00047174 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00047178 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004717c ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00047180 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00047184 JAL
        S.R1 = 0x47188
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4714c] = 15

EsoDoom.AotBlocks[0x47188] = function(S)
        -- 0x00047188 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004718c ADDI
        S.R13 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00047190 BNE
        if S.R22 ~= S.R15 then S.pc = 0x47148 else S.pc = 0x47194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47188] = 3

EsoDoom.AotBlocks[0x47194] = function(S)
        -- 0x00047194 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00047198 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x471a4 else S.pc = 0x4719c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x47194] = 2

EsoDoom.AotBlocks[0x4719c] = function(S)
        -- 0x0004719c LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x000471a0 JAL
        S.pc = 0x47040
        return
end
EsoDoom.AotBlockInsnCounts[0x4719c] = 2

EsoDoom.AotBlocks[0x471a4] = function(S)
        -- 0x000471a4 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x000471a8 ADDI
        S.R10 = BitAnd((S.R21 + (-8)), 0xFFFFFFFF)
        -- 0x000471ac ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000471b0 JAL
        S.R1 = 0x471b4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x471a4] = 4

EsoDoom.AotBlocks[0x471b4] = function(S)
        -- 0x000471b4 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x000471b8 JAL
        S.pc = 0x47040
        return
end
EsoDoom.AotBlockInsnCounts[0x471b4] = 2

EsoDoom.AotBlocks[0x471bc] = function(S)
        -- 0x000471bc LUI
        S.R8 = 0x4cc000
        -- 0x000471c0 ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000471c4 LW
        S.R12 = S.mem[(S.R8 + (12))] or 0
        -- 0x000471c8 ADDI
        S.R18 = BitAnd((S.R0 + (202)), 0xFFFFFFFF)
        -- 0x000471cc ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000471d0 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000471d4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000471d8 ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x000471dc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000471e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000471e4 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000471e8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000471ec SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000471f0 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000471f4 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000471f8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000471fc SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047200 JAL
        S.R1 = 0x47204
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x471bc] = 18

EsoDoom.AotBlocks[0x47204] = function(S)
        -- 0x00047204 LW
        S.R12 = S.mem[(S.R8 + (12))] or 0
        -- 0x00047208 ADDI
        S.R11 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x0004720c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047210 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047214 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047218 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004721c SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047220 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047224 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047228 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004722c SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047230 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047234 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00047238 JAL
        S.R1 = 0x4723c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47204] = 14

EsoDoom.AotBlocks[0x4723c] = function(S)
        -- 0x0004723c LW
        S.R14 = S.mem[(S.R3 + (700))] or 0
        -- 0x00047240 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00047244 BNE
        if S.R14 ~= S.R15 then S.pc = 0x46f68 else S.pc = 0x47248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4723c] = 3

EsoDoom.AotBlocks[0x47248] = function(S)
        -- 0x00047248 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004724c LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x00047250 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047254 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047258 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0004725c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047260 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047264 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047268 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004726c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047270 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047274 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047278 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004727c SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047280 JAL
        S.R1 = 0x47284
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47248] = 15

EsoDoom.AotBlocks[0x47284] = function(S)
        -- 0x00047284 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00047288 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x0004728c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047290 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047294 ADDI
        S.R11 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00047298 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0004729c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000472a0 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000472a4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000472a8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000472ac ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000472b0 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000472b4 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000472b8 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000472bc JAL
        S.R1 = 0x472c0
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47284] = 15

EsoDoom.AotBlocks[0x472c0] = function(S)
        -- 0x000472c0 JAL
        S.pc = 0x46f68
        return
end
EsoDoom.AotBlockInsnCounts[0x472c0] = 1

EsoDoom.AotBlocks[0x472c4] = function(S)
        -- 0x000472c4 LUI
        S.R8 = 0x4cc000
        -- 0x000472c8 ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000472cc LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x000472d0 ADDI
        S.R18 = BitAnd((S.R0 + (82)), 0xFFFFFFFF)
        -- 0x000472d4 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000472d8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000472dc LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000472e0 ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x000472e4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000472e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000472ec SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000472f0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000472f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000472f8 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000472fc SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047300 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047304 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047308 JAL
        S.R1 = 0x4730c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x472c4] = 18

EsoDoom.AotBlocks[0x4730c] = function(S)
        -- 0x0004730c LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x00047310 ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x00047314 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047318 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004731c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047320 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047324 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047328 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004732c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047330 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047334 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047338 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004733c SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00047340 JAL
        S.R1 = 0x47344
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4730c] = 14

EsoDoom.AotBlocks[0x47344] = function(S)
        -- 0x00047344 LW
        S.R15 = S.mem[(S.R3 + (700))] or 0
        -- 0x00047348 BNE
        if S.R15 ~= S.R0 then S.pc = 0x46f50 else S.pc = 0x4734c end
        return
end
EsoDoom.AotBlockInsnCounts[0x47344] = 2

EsoDoom.AotBlocks[0x4734c] = function(S)
        -- 0x0004734c LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00047350 LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x00047354 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047358 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004735c ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047360 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047364 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047368 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004736c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047370 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047374 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047378 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x0004737c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047380 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00047384 JAL
        S.R1 = 0x47388
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4734c] = 15

EsoDoom.AotBlocks[0x47388] = function(S)
        -- 0x00047388 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004738c LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x00047390 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047394 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047398 ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x0004739c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000473a0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000473a4 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000473a8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000473ac SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000473b0 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000473b4 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000473b8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000473bc SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000473c0 JAL
        S.R1 = 0x473c4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47388] = 15

EsoDoom.AotBlocks[0x473c4] = function(S)
        -- 0x000473c4 JAL
        S.pc = 0x46f50
        return
end
EsoDoom.AotBlockInsnCounts[0x473c4] = 1

EsoDoom.AotBlocks[0x473c8] = function(S)
        -- 0x000473c8 LUI
        S.R8 = 0x4cc000
        -- 0x000473cc ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x000473d0 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x000473d4 ADDI
        S.R18 = BitAnd((S.R0 + (162)), 0xFFFFFFFF)
        -- 0x000473d8 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000473dc LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000473e0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000473e4 ADDI
        S.R9 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x000473e8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000473ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000473f0 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000473f4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000473f8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000473fc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047400 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047404 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047408 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0004740c JAL
        S.R1 = 0x47410
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x473c8] = 18

EsoDoom.AotBlocks[0x47410] = function(S)
        -- 0x00047410 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00047414 ADDI
        S.R11 = BitAnd((S.R0 + (134)), 0xFFFFFFFF)
        -- 0x00047418 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004741c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047420 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00047424 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047428 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004742c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047430 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00047434 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047438 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x0004743c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047440 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00047444 JAL
        S.R1 = 0x47448
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47410] = 14

EsoDoom.AotBlocks[0x47448] = function(S)
        -- 0x00047448 LW
        S.R14 = S.mem[(S.R3 + (700))] or 0
        -- 0x0004744c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00047450 BNE
        if S.R14 ~= S.R15 then S.pc = 0x46f60 else S.pc = 0x47454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x47448] = 3

EsoDoom.AotBlocks[0x47454] = function(S)
        -- 0x00047454 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00047458 LW
        S.R12 = S.mem[(S.R3 + (584))] or 0
        -- 0x0004745c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047460 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00047464 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00047468 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0004746c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00047470 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00047474 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00047478 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x0004747c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00047480 SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x00047484 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00047488 SUB
        S.R10 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0004748c JAL
        S.R1 = 0x47490
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47454] = 15

EsoDoom.AotBlocks[0x47490] = function(S)
        -- 0x00047490 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00047494 LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x00047498 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004749c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000474a0 ADDI
        S.R11 = BitAnd((S.R0 + (134)), 0xFFFFFFFF)
        -- 0x000474a4 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000474a8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000474ac SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000474b0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000474b4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000474b8 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000474bc SLLI
        S.R15 = BitAnd((S.R10 * 32768), 0xFFFFFFFF)
        -- 0x000474c0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000474c4 SUB
        S.R10 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000474c8 JAL
        S.R1 = 0x474cc
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x47490] = 15

EsoDoom.AotBlocks[0x474cc] = function(S)
        -- 0x000474cc JAL
        S.pc = 0x46f60
        return
end
EsoDoom.AotBlockInsnCounts[0x474cc] = 1

