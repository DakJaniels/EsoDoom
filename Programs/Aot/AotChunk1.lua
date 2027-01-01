-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x13538] = function(S)
        -- 0x00013538 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001353c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013540 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013544 LW
        S.R11 = S.mem[(S.R3 + (-1076))] or 0
        -- 0x00013548 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001354c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00013550 SW
        S.mem[(S.R3 + (-1076))] = S.R11
        -- 0x00013554 JAL
        S.pc = 0x13590
        return
end
EsoDoom.AotBlockInsnCounts[0x13538] = 8

EsoDoom.AotBlocks[0x13544] = function(S)
        -- 0x00013544 LW
        S.R11 = S.mem[(S.R3 + (-1076))] or 0
        -- 0x00013548 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001354c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00013550 SW
        S.mem[(S.R3 + (-1076))] = S.R11
        -- 0x00013554 JAL
        S.pc = 0x13590
        return
end
EsoDoom.AotBlockInsnCounts[0x13544] = 5

EsoDoom.AotBlocks[0x13558] = function(S)
        -- 0x00013558 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x0001355c BEQ
        if S.R15 == S.R0 then S.pc = 0x134b4 else S.pc = 0x13560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13558] = 2

EsoDoom.AotBlocks[0x13560] = function(S)
        -- 0x00013560 JAL
        S.R1 = 0x13564
        S.pc = 0x1ad6c
        return
end
EsoDoom.AotBlockInsnCounts[0x13560] = 1

EsoDoom.AotBlocks[0x13564] = function(S)
        -- 0x00013564 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013568 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001356c BEQ
        if S.R15 == S.R14 then S.pc = 0x13700 else S.pc = 0x13570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13564] = 3

EsoDoom.AotBlocks[0x13570] = function(S)
        -- 0x00013570 BLTU
        if S.R14 < S.R15 then S.pc = 0x13490 else S.pc = 0x13574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13570] = 1

EsoDoom.AotBlocks[0x13574] = function(S)
        -- 0x00013574 BEQ
        if S.R15 == S.R0 then S.pc = 0x137c8 else S.pc = 0x13578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13574] = 1

EsoDoom.AotBlocks[0x13578] = function(S)
        -- 0x00013578 JAL
        S.R1 = 0x1357c
        S.pc = 0x49b7c
        return
end
EsoDoom.AotBlockInsnCounts[0x13578] = 1

EsoDoom.AotBlocks[0x1357c] = function(S)
        -- 0x0001357c JAL
        S.R1 = 0x13580
        S.pc = 0x4b714
        return
end
EsoDoom.AotBlockInsnCounts[0x1357c] = 1

EsoDoom.AotBlocks[0x13580] = function(S)
        -- 0x00013580 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013584 BEQ
        if S.R15 == S.R0 then S.pc = 0x134c0 else S.pc = 0x13588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13580] = 2

EsoDoom.AotBlocks[0x13588] = function(S)
        -- 0x00013588 LW
        S.R14 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x0001358c BNE
        if S.R15 ~= S.R14 then S.pc = 0x136dc else S.pc = 0x13590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13588] = 2

EsoDoom.AotBlocks[0x13590] = function(S)
        -- 0x00013590 LW
        S.R12 = S.mem[(S.R3 + (-840))] or 0
        -- 0x00013594 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1374c else S.pc = 0x13598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13590] = 2

EsoDoom.AotBlocks[0x13598] = function(S)
        -- 0x00013598 LW
        S.R16 = S.mem[(S.R3 + (-536))] or 0
        -- 0x0001359c LW
        S.R11 = S.mem[(S.R3 + (-764))] or 0
        -- 0x000135a0 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000135a4 LW
        S.R10 = S.mem[(S.R3 + (-532))] or 0
        -- 0x000135a8 LW
        S.R12 = S.mem[(S.R3 + (-736))] or 0
        -- 0x000135ac SW
        S.mem[(S.R3 + (-1092))] = S.R16
        -- 0x000135b0 SW
        S.mem[(S.R3 + (-1084))] = S.R10
        -- 0x000135b4 SW
        S.mem[(S.R3 + (-1764))] = S.R15
        -- 0x000135b8 SW
        S.mem[(S.R3 + (-1768))] = S.R15
        -- 0x000135bc SW
        S.mem[(S.R3 + (-1088))] = S.R11
        -- 0x000135c0 BEQ
        if S.R12 == S.R0 then S.pc = 0x13610 else S.pc = 0x135c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13598] = 11

EsoDoom.AotBlocks[0x135c0] = function(S)
        -- 0x000135c0 BEQ
        if S.R12 == S.R0 then S.pc = 0x13610 else S.pc = 0x135c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x135c0] = 1

EsoDoom.AotBlocks[0x135c4] = function(S)
        -- 0x000135c4 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000135c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x136ac else S.pc = 0x135cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x135c4] = 2

EsoDoom.AotBlocks[0x135cc] = function(S)
        -- 0x000135cc LW
        S.R9 = S.mem[(S.R3 + (100))] or 0
        -- 0x000135d0 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x000135d4 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x000135d8 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x000135dc ADDI
        S.R15 = BitAnd((S.R15 + (-68)), 0xFFFFFFFF)
        -- 0x000135e0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000135e4 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000135e8 LUI
        S.R10 = 0x64000
        -- 0x000135ec ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000135f0 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x000135f4 ADDI
        S.R10 = BitAnd((S.R10 + (-184)), 0xFFFFFFFF)
        -- 0x000135f8 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000135fc JAL
        S.R1 = 0x13600
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x135cc] = 13

EsoDoom.AotBlocks[0x135d4] = function(S)
        -- 0x000135d4 LW
        S.R15 = S.mem[(S.R3 + (112))] or 0
        -- 0x000135d8 LW
        S.R14 = S.mem[(S.R3 + (104))] or 0
        -- 0x000135dc ADDI
        S.R15 = BitAnd((S.R15 + (-68)), 0xFFFFFFFF)
        -- 0x000135e0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000135e4 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000135e8 LUI
        S.R10 = 0x64000
        -- 0x000135ec ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000135f0 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x000135f4 ADDI
        S.R10 = BitAnd((S.R10 + (-184)), 0xFFFFFFFF)
        -- 0x000135f8 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000135fc JAL
        S.R1 = 0x13600
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x135d4] = 11

EsoDoom.AotBlocks[0x13600] = function(S)
        -- 0x00013600 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013604 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013608 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001360c JAL
        S.R1 = 0x13610
        S.pc = 0x43fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x13600] = 4

EsoDoom.AotBlocks[0x13610] = function(S)
        -- 0x00013610 JAL
        S.R1 = 0x13614
        S.pc = 0x1ed04
        return
end
EsoDoom.AotBlockInsnCounts[0x13610] = 1

EsoDoom.AotBlocks[0x13614] = function(S)
        -- 0x00013614 JAL
        S.R1 = 0x13618
        S.pc = 0x12b68
        return
end
EsoDoom.AotBlockInsnCounts[0x13614] = 1

EsoDoom.AotBlocks[0x13618] = function(S)
        -- 0x00013618 BEQ
        if S.R19 == S.R0 then S.pc = 0x13728 else S.pc = 0x1361c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13618] = 1

EsoDoom.AotBlocks[0x1361c] = function(S)
        -- 0x0001361c ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013620 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00013624 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013628 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001362c JAL
        S.R1 = 0x13630
        S.pc = 0x16590
        return
end
EsoDoom.AotBlockInsnCounts[0x1361c] = 5

EsoDoom.AotBlocks[0x13630] = function(S)
        -- 0x00013630 JAL
        S.R1 = 0x13634
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x13630] = 1

EsoDoom.AotBlocks[0x13634] = function(S)
        -- 0x00013634 ADDI
        S.R18 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00013638 JAL
        S.R1 = 0x1363c
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x13634] = 2

EsoDoom.AotBlocks[0x13638] = function(S)
        -- 0x00013638 JAL
        S.R1 = 0x1363c
        S.pc = 0x1c070
        return
end
EsoDoom.AotBlockInsnCounts[0x13638] = 1

EsoDoom.AotBlocks[0x1363c] = function(S)
        -- 0x0001363c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013640 SUB
        S.R8 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x00013644 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013648 JAL
        S.R1 = 0x1364c
        S.pc = 0x1c100
        return
end
EsoDoom.AotBlockInsnCounts[0x1363c] = 4

EsoDoom.AotBlocks[0x1364c] = function(S)
        -- 0x0001364c BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13638 else S.pc = 0x13650 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1364c] = 1

EsoDoom.AotBlocks[0x13650] = function(S)
        -- 0x00013650 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013654 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013658 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001365c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013660 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013664 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013668 JAL
        S.R1 = 0x1366c
        S.pc = 0x16604
        return
end
EsoDoom.AotBlockInsnCounts[0x13650] = 7

EsoDoom.AotBlocks[0x1366c] = function(S)
        -- 0x0001366c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013670 JAL
        S.R1 = 0x13674
        S.pc = 0x4b714
        return
end
EsoDoom.AotBlockInsnCounts[0x1366c] = 2

EsoDoom.AotBlocks[0x13674] = function(S)
        -- 0x00013674 JAL
        S.R1 = 0x13678
        S.pc = 0x1ed04
        return
end
EsoDoom.AotBlockInsnCounts[0x13674] = 1

EsoDoom.AotBlocks[0x13678] = function(S)
        -- 0x00013678 JAL
        S.R1 = 0x1367c
        S.pc = 0x4b718
        return
end
EsoDoom.AotBlockInsnCounts[0x13678] = 1

EsoDoom.AotBlocks[0x1367c] = function(S)
        -- 0x0001367c BNE
        if S.R8 ~= S.R0 then S.pc = 0x13688 else S.pc = 0x13680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1367c] = 1

EsoDoom.AotBlocks[0x13680] = function(S)
        -- 0x00013680 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013684 JAL
        S.pc = 0x13638
        return
end
EsoDoom.AotBlockInsnCounts[0x13680] = 2

EsoDoom.AotBlocks[0x13688] = function(S)
        -- 0x00013688 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0001368c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00013690 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00013694 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00013698 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001369c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000136a0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000136a4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000136a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13688] = 9

EsoDoom.AotBlocks[0x136ac] = function(S)
        -- 0x000136ac ADDI
        S.R9 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000136b0 JAL
        S.pc = 0x135d4
        return
end
EsoDoom.AotBlockInsnCounts[0x136ac] = 2

EsoDoom.AotBlocks[0x136b4] = function(S)
        -- 0x000136b4 BEQ
        if S.R13 == S.R0 then S.pc = 0x134d0 else S.pc = 0x136b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136b4] = 1

EsoDoom.AotBlocks[0x136b8] = function(S)
        -- 0x000136b8 JAL
        S.R1 = 0x136bc
        S.pc = 0x1ad20
        return
end
EsoDoom.AotBlockInsnCounts[0x136b8] = 1

EsoDoom.AotBlocks[0x136bc] = function(S)
        -- 0x000136bc LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000136c0 LW
        S.R14 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000136c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x136f4 else S.pc = 0x136c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136bc] = 3

EsoDoom.AotBlocks[0x136c8] = function(S)
        -- 0x000136c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x136dc else S.pc = 0x136cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x136c8] = 1

EsoDoom.AotBlocks[0x136cc] = function(S)
        -- 0x000136cc BNE
        if S.R14 ~= S.R0 then S.pc = 0x134d8 else S.pc = 0x136d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136cc] = 1

EsoDoom.AotBlocks[0x136d0] = function(S)
        -- 0x000136d0 JAL
        S.pc = 0x134f0
        return
end
EsoDoom.AotBlockInsnCounts[0x136d0] = 1

EsoDoom.AotBlocks[0x136d4] = function(S)
        -- 0x000136d4 LW
        S.R15 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000136d8 BEQ
        if S.R14 == S.R15 then S.pc = 0x13590 else S.pc = 0x136dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x136d4] = 2

EsoDoom.AotBlocks[0x136dc] = function(S)
        -- 0x000136dc LUI
        S.R10 = 0x64000
        -- 0x000136e0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000136e4 ADDI
        S.R10 = BitAnd((S.R10 + (-192)), 0xFFFFFFFF)
        -- 0x000136e8 JAL
        S.R1 = 0x136ec
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x136dc] = 4

EsoDoom.AotBlocks[0x136ec] = function(S)
        -- 0x000136ec JAL
        S.R1 = 0x136f0
        S.pc = 0x4b72c
        return
end
EsoDoom.AotBlockInsnCounts[0x136ec] = 1

EsoDoom.AotBlocks[0x136f0] = function(S)
        -- 0x000136f0 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000136f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13590 else S.pc = 0x136f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136f0] = 2

EsoDoom.AotBlocks[0x136f4] = function(S)
        -- 0x000136f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13590 else S.pc = 0x136f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x136f4] = 1

EsoDoom.AotBlocks[0x136f8] = function(S)
        -- 0x000136f8 LW
        S.R14 = S.mem[(S.R3 + (-1768))] or 0
        -- 0x000136fc JAL
        S.pc = 0x136cc
        return
end
EsoDoom.AotBlockInsnCounts[0x136f8] = 2

EsoDoom.AotBlocks[0x13700] = function(S)
        -- 0x00013700 JAL
        S.R1 = 0x13704
        S.pc = 0x15f0c
        return
end
EsoDoom.AotBlockInsnCounts[0x13700] = 1

EsoDoom.AotBlocks[0x13704] = function(S)
        -- 0x00013704 JAL
        S.pc = 0x134b4
        return
end
EsoDoom.AotBlockInsnCounts[0x13704] = 1

EsoDoom.AotBlocks[0x13708] = function(S)
        -- 0x00013708 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0001370c ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00013710 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013714 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013718 JAL
        S.R1 = 0x1371c
        S.pc = 0x1655c
        return
end
EsoDoom.AotBlockInsnCounts[0x13708] = 5

EsoDoom.AotBlocks[0x1371c] = function(S)
        -- 0x0001371c LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013720 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013724 JAL
        S.pc = 0x13480
        return
end
EsoDoom.AotBlockInsnCounts[0x1371c] = 3

EsoDoom.AotBlocks[0x13728] = function(S)
        -- 0x00013728 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001372c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00013730 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00013734 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00013738 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001373c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013740 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013744 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00013748 JAL
        S.pc = 0x4b718
        return
end
EsoDoom.AotBlockInsnCounts[0x13728] = 9

EsoDoom.AotBlocks[0x13734] = function(S)
        -- 0x00013734 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00013738 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001373c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013740 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013744 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00013748 JAL
        S.pc = 0x4b718
        return
end
EsoDoom.AotBlockInsnCounts[0x13734] = 6

EsoDoom.AotBlocks[0x1374c] = function(S)
        -- 0x0001374c LW
        S.R10 = S.mem[(S.R3 + (-844))] or 0
        -- 0x00013750 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00013754 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00013758 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0001375c JAL
        S.R1 = 0x13760
        S.pc = 0x442cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1374c] = 5

EsoDoom.AotBlocks[0x13760] = function(S)
        -- 0x00013760 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013764 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013768 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001376c JAL
        S.pc = 0x13598
        return
end
EsoDoom.AotBlockInsnCounts[0x13760] = 4

EsoDoom.AotBlocks[0x13770] = function(S)
        -- 0x00013770 JAL
        S.R1 = 0x13774
        S.pc = 0x3c740
        return
end
EsoDoom.AotBlockInsnCounts[0x13770] = 1

EsoDoom.AotBlocks[0x13774] = function(S)
        -- 0x00013774 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00013778 SW
        S.mem[(S.R3 + (-1768))] = S.R15
        -- 0x0001377c ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013780 SW
        S.mem[(S.R3 + (-1076))] = S.R14
        -- 0x00013784 JAL
        S.pc = 0x13470
        return
end
EsoDoom.AotBlockInsnCounts[0x13774] = 5

EsoDoom.AotBlocks[0x13788] = function(S)
        -- 0x00013788 LW
        S.R13 = S.mem[(S.R3 + (-780))] or 0
        -- 0x0001378c LUI
        S.R10 = 0x498000
        -- 0x00013790 ADDI
        S.R10 = BitAnd((S.R10 + (-172)), 0xFFFFFFFF)
        -- 0x00013794 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00013798 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0001379c SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000137a0 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000137a4 JAL
        S.R1 = 0x137a8
        S.pc = 0x3ce78
        return
end
EsoDoom.AotBlockInsnCounts[0x13788] = 8

EsoDoom.AotBlocks[0x137a8] = function(S)
        -- 0x000137a8 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000137ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x136d4 else S.pc = 0x137b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137a8] = 2

EsoDoom.AotBlocks[0x137b0] = function(S)
        -- 0x000137b0 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000137b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x134d0 else S.pc = 0x137b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137b0] = 2

EsoDoom.AotBlocks[0x137b8] = function(S)
        -- 0x000137b8 JAL
        S.pc = 0x136b8
        return
end
EsoDoom.AotBlockInsnCounts[0x137b8] = 1

EsoDoom.AotBlocks[0x137bc] = function(S)
        -- 0x000137bc LW
        S.R11 = S.mem[(S.R3 + (-1076))] or 0
        -- 0x000137c0 BEQ
        if S.R11 == S.R0 then S.pc = 0x13590 else S.pc = 0x137c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137bc] = 2

EsoDoom.AotBlocks[0x137c4] = function(S)
        -- 0x000137c4 JAL
        S.pc = 0x13524
        return
end
EsoDoom.AotBlockInsnCounts[0x137c4] = 1

EsoDoom.AotBlocks[0x137c8] = function(S)
        -- 0x000137c8 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x000137cc BEQ
        if S.R15 == S.R0 then S.pc = 0x134b4 else S.pc = 0x137d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137c8] = 2

EsoDoom.AotBlocks[0x137d0] = function(S)
        -- 0x000137d0 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000137d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13834 else S.pc = 0x137d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137d0] = 2

EsoDoom.AotBlocks[0x137d8] = function(S)
        -- 0x000137d8 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x000137dc BNE
        if S.R19 ~= S.R0 then S.pc = 0x1382c else S.pc = 0x137e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137d8] = 2

EsoDoom.AotBlocks[0x137e0] = function(S)
        -- 0x000137e0 ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000137e4 BEQ
        if S.R15 == S.R14 then S.pc = 0x1383c else S.pc = 0x137e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137e0] = 2

EsoDoom.AotBlocks[0x137e8] = function(S)
        -- 0x000137e8 LW
        S.R11 = S.mem[(S.R3 + (-1080))] or 0
        -- 0x000137ec SLTU
        S.R11 = (S.R0 < S.R11) and 1 or 0
        -- 0x000137f0 LW
        S.R13 = S.mem[(S.R3 + (-1084))] or 0
        -- 0x000137f4 BEQ
        if S.R13 == S.R0 then S.pc = 0x13804 else S.pc = 0x137f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137e8] = 4

EsoDoom.AotBlocks[0x137f0] = function(S)
        -- 0x000137f0 LW
        S.R13 = S.mem[(S.R3 + (-1084))] or 0
        -- 0x000137f4 BEQ
        if S.R13 == S.R0 then S.pc = 0x13804 else S.pc = 0x137f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x137f0] = 2

EsoDoom.AotBlocks[0x137f8] = function(S)
        -- 0x000137f8 LW
        S.R13 = S.mem[(S.R3 + (-532))] or 0
        -- 0x000137fc SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x00013800 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00013804 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x00013808 SLTIU
        S.R10 = (S.R15 < 0x1) and 1 or 0
        -- 0x0001380c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00013810 JAL
        S.R1 = 0x13814
        S.pc = 0x4338c
        return
end
EsoDoom.AotBlockInsnCounts[0x137f8] = 7

EsoDoom.AotBlocks[0x13804] = function(S)
        -- 0x00013804 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x00013808 SLTIU
        S.R10 = (S.R15 < 0x1) and 1 or 0
        -- 0x0001380c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00013810 JAL
        S.R1 = 0x13814
        S.pc = 0x4338c
        return
end
EsoDoom.AotBlockInsnCounts[0x13804] = 4

EsoDoom.AotBlocks[0x13814] = function(S)
        -- 0x00013814 LW
        S.R15 = S.mem[(S.R3 + (108))] or 0
        -- 0x00013818 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0001381c ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x00013820 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00013824 SW
        S.mem[(S.R3 + (-1080))] = S.R15
        -- 0x00013828 JAL
        S.pc = 0x134b4
        return
end
EsoDoom.AotBlockInsnCounts[0x13814] = 6

EsoDoom.AotBlocks[0x1382c] = function(S)
        -- 0x0001382c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00013830 JAL
        S.pc = 0x137f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1382c] = 2

EsoDoom.AotBlocks[0x13834] = function(S)
        -- 0x00013834 JAL
        S.R1 = 0x13838
        S.pc = 0x1275c
        return
end
EsoDoom.AotBlockInsnCounts[0x13834] = 1

EsoDoom.AotBlocks[0x13838] = function(S)
        -- 0x00013838 JAL
        S.pc = 0x137d8
        return
end
EsoDoom.AotBlockInsnCounts[0x13838] = 1

EsoDoom.AotBlocks[0x1383c] = function(S)
        -- 0x0001383c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013840 JAL
        S.pc = 0x137f0
        return
end
EsoDoom.AotBlockInsnCounts[0x1383c] = 2

EsoDoom.AotBlocks[0x13844] = function(S)
        -- 0x00013844 LW
        S.R15 = S.mem[(S.R3 + (-1052))] or 0
        -- 0x00013848 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13894 else S.pc = 0x1384c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13844] = 2

EsoDoom.AotBlocks[0x1384c] = function(S)
        -- 0x0001384c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00013850 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00013854 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00013858 JAL
        S.R1 = 0x1385c
        S.pc = 0x12888
        return
end
EsoDoom.AotBlockInsnCounts[0x1384c] = 4

EsoDoom.AotBlocks[0x13858] = function(S)
        -- 0x00013858 JAL
        S.R1 = 0x1385c
        S.pc = 0x12888
        return
end
EsoDoom.AotBlockInsnCounts[0x13858] = 1

EsoDoom.AotBlocks[0x1385c] = function(S)
        -- 0x0001385c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013860 BEQ
        if S.R10 == S.R0 then S.pc = 0x13884 else S.pc = 0x13864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1385c] = 2

EsoDoom.AotBlocks[0x13864] = function(S)
        -- 0x00013864 JAL
        S.R1 = 0x13868
        S.pc = 0x1dff4
        return
end
EsoDoom.AotBlockInsnCounts[0x13864] = 1

EsoDoom.AotBlocks[0x13868] = function(S)
        -- 0x00013868 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001386c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013870 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13858 else S.pc = 0x13874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13868] = 3

EsoDoom.AotBlocks[0x13874] = function(S)
        -- 0x00013874 JAL
        S.R1 = 0x13878
        S.pc = 0x173a8
        return
end
EsoDoom.AotBlockInsnCounts[0x13874] = 1

EsoDoom.AotBlocks[0x13878] = function(S)
        -- 0x00013878 JAL
        S.R1 = 0x1387c
        S.pc = 0x12888
        return
end
EsoDoom.AotBlockInsnCounts[0x13878] = 1

EsoDoom.AotBlocks[0x1387c] = function(S)
        -- 0x0001387c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013880 BNE
        if S.R10 ~= S.R0 then S.pc = 0x13864 else S.pc = 0x13884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1387c] = 2

EsoDoom.AotBlocks[0x13884] = function(S)
        -- 0x00013884 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013888 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001388c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013890 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13884] = 4

EsoDoom.AotBlocks[0x13894] = function(S)
        -- 0x00013894 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13894] = 1

EsoDoom.AotBlocks[0x13898] = function(S)
        -- 0x00013898 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001389c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000138a0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000138a4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000138a8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000138ac SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000138b0 JAL
        S.R1 = 0x138b4
        S.pc = 0x1cbd8
        return
end
EsoDoom.AotBlockInsnCounts[0x13898] = 7

EsoDoom.AotBlocks[0x138b4] = function(S)
        -- 0x000138b4 JAL
        S.R1 = 0x138b8
        S.pc = 0x4b840
        return
end
EsoDoom.AotBlockInsnCounts[0x138b4] = 1

EsoDoom.AotBlocks[0x138b8] = function(S)
        -- 0x000138b8 JAL
        S.R1 = 0x138bc
        S.pc = 0x1b8ac
        return
end
EsoDoom.AotBlockInsnCounts[0x138b8] = 1

EsoDoom.AotBlocks[0x138bc] = function(S)
        -- 0x000138bc JAL
        S.R1 = 0x138c0
        S.pc = 0x1c62c
        return
end
EsoDoom.AotBlockInsnCounts[0x138bc] = 1

EsoDoom.AotBlocks[0x138c0] = function(S)
        -- 0x000138c0 JAL
        S.R1 = 0x138c4
        S.pc = 0x1c7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x138c0] = 1

EsoDoom.AotBlocks[0x138c4] = function(S)
        -- 0x000138c4 JAL
        S.R1 = 0x138c8
        S.pc = 0x1c8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x138c4] = 1

EsoDoom.AotBlocks[0x138c8] = function(S)
        -- 0x000138c8 JAL
        S.R1 = 0x138cc
        S.pc = 0x1c9ac
        return
end
EsoDoom.AotBlockInsnCounts[0x138c8] = 1

EsoDoom.AotBlocks[0x138cc] = function(S)
        -- 0x000138cc ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000138d0 JAL
        S.R1 = 0x138d4
        S.pc = 0x1cb4c
        return
end
EsoDoom.AotBlockInsnCounts[0x138cc] = 2

EsoDoom.AotBlocks[0x138d4] = function(S)
        -- 0x000138d4 LUI
        S.R15 = 0x499000
        -- 0x000138d8 ADDI
        S.R15 = BitAnd((S.R15 + (-1468)), 0xFFFFFFFF)
        -- 0x000138dc ADDI
        S.R14 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x000138e0 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x000138e4 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x000138e8 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x000138ec ADDI
        S.R14 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x000138f0 LUI
        S.R10 = 0x64000
        -- 0x000138f4 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x000138f8 ADDI
        S.R11 = BitAnd((S.R3 + (-1396)), 0xFFFFFFFF)
        -- 0x000138fc ADDI
        S.R14 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x00013900 ADDI
        S.R10 = BitAnd((S.R10 + (-176)), 0xFFFFFFFF)
        -- 0x00013904 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00013908 JAL
        S.R1 = 0x1390c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x138d4] = 14

EsoDoom.AotBlocks[0x1390c] = function(S)
        -- 0x0001390c LUI
        S.R10 = 0x64000
        -- 0x00013910 ADDI
        S.R11 = BitAnd((S.R3 + (-1400)), 0xFFFFFFFF)
        -- 0x00013914 ADDI
        S.R10 = BitAnd((S.R10 + (-156)), 0xFFFFFFFF)
        -- 0x00013918 JAL
        S.R1 = 0x1391c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1390c] = 4

EsoDoom.AotBlocks[0x1391c] = function(S)
        -- 0x0001391c LUI
        S.R10 = 0x64000
        -- 0x00013920 ADDI
        S.R11 = BitAnd((S.R3 + (-1404)), 0xFFFFFFFF)
        -- 0x00013924 ADDI
        S.R10 = BitAnd((S.R10 + (-140)), 0xFFFFFFFF)
        -- 0x00013928 JAL
        S.R1 = 0x1392c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1391c] = 4

EsoDoom.AotBlocks[0x13928] = function(S)
        -- 0x00013928 JAL
        S.R1 = 0x1392c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x13928] = 1

EsoDoom.AotBlocks[0x1392c] = function(S)
        -- 0x0001392c LUI
        S.R10 = 0x64000
        -- 0x00013930 ADDI
        S.R11 = BitAnd((S.R3 + (-488)), 0xFFFFFFFF)
        -- 0x00013934 ADDI
        S.R10 = BitAnd((S.R10 + (-124)), 0xFFFFFFFF)
        -- 0x00013938 JAL
        S.R1 = 0x1393c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1392c] = 4

EsoDoom.AotBlocks[0x1393c] = function(S)
        -- 0x0001393c LUI
        S.R10 = 0x64000
        -- 0x00013940 ADDI
        S.R11 = BitAnd((S.R3 + (-1752)), 0xFFFFFFFF)
        -- 0x00013944 ADDI
        S.R10 = BitAnd((S.R10 + (-112)), 0xFFFFFFFF)
        -- 0x00013948 JAL
        S.R1 = 0x1394c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1393c] = 4

EsoDoom.AotBlocks[0x1394c] = function(S)
        -- 0x0001394c LUI
        S.R10 = 0x64000
        -- 0x00013950 ADDI
        S.R11 = BitAnd((S.R3 + (-1756)), 0xFFFFFFFF)
        -- 0x00013954 ADDI
        S.R10 = BitAnd((S.R10 + (-88)), 0xFFFFFFFF)
        -- 0x00013958 JAL
        S.R1 = 0x1395c
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1394c] = 4

EsoDoom.AotBlocks[0x1395c] = function(S)
        -- 0x0001395c LUI
        S.R10 = 0x64000
        -- 0x00013960 ADDI
        S.R11 = BitAnd((S.R3 + (-1760)), 0xFFFFFFFF)
        -- 0x00013964 ADDI
        S.R10 = BitAnd((S.R10 + (-68)), 0xFFFFFFFF)
        -- 0x00013968 LUI
        S.R9 = 0x485000
        -- 0x0001396c LUI
        S.R18 = 0x64000
        -- 0x00013970 JAL
        S.R1 = 0x13974
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x1395c] = 6

EsoDoom.AotBlocks[0x13974] = function(S)
        -- 0x00013974 ADDI
        S.R9 = BitAnd((S.R9 + (-1812)), 0xFFFFFFFF)
        -- 0x00013978 ADDI
        S.R18 = BitAnd((S.R18 + (-56)), 0xFFFFFFFF)
        -- 0x0001397c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013980 ADDI
        S.R19 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00013984 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013988 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001398c ADDI
        S.R11 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00013990 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00013994 JAL
        S.R1 = 0x13998
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x13974] = 9

EsoDoom.AotBlocks[0x13984] = function(S)
        -- 0x00013984 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013988 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001398c ADDI
        S.R11 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00013990 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00013994 JAL
        S.R1 = 0x13998
        S.pc = 0x1f584
        return
end
EsoDoom.AotBlockInsnCounts[0x13984] = 5

EsoDoom.AotBlocks[0x13998] = function(S)
        -- 0x00013998 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0001399c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000139a0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000139a4 JAL
        S.R1 = 0x139a8
        S.pc = 0x1c540
        return
end
EsoDoom.AotBlockInsnCounts[0x13998] = 4

EsoDoom.AotBlocks[0x139a8] = function(S)
        -- 0x000139a8 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x000139ac BNE
        if S.R8 ~= S.R19 then S.pc = 0x13984 else S.pc = 0x139b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139a8] = 2

EsoDoom.AotBlocks[0x139b0] = function(S)
        -- 0x000139b0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000139b4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000139b8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000139bc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000139c0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000139c4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000139c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139b0] = 7

EsoDoom.AotBlocks[0x139cc] = function(S)
        -- 0x000139cc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000139d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000139d4 JAL
        S.R1 = 0x139d8
        S.pc = 0x4b70c
        return
end
EsoDoom.AotBlockInsnCounts[0x139cc] = 3

EsoDoom.AotBlocks[0x139d8] = function(S)
        -- 0x000139d8 JAL
        S.R1 = 0x139dc
        S.pc = 0x12d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x139d8] = 1

EsoDoom.AotBlocks[0x139dc] = function(S)
        -- 0x000139dc LW
        S.R15 = S.mem[(S.R3 + (744))] or 0
        -- 0x000139e0 BEQ
        if S.R15 == S.R0 then S.pc = 0x139f8 else S.pc = 0x139e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139dc] = 2

EsoDoom.AotBlocks[0x139e4] = function(S)
        -- 0x000139e4 LW
        S.R15 = S.mem[(S.R3 + (-756))] or 0
        -- 0x000139e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x139f8 else S.pc = 0x139ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x139e4] = 2

EsoDoom.AotBlocks[0x139ec] = function(S)
        -- 0x000139ec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000139f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000139f4 JAL
        S.pc = 0x13448
        return
end
EsoDoom.AotBlockInsnCounts[0x139ec] = 3

EsoDoom.AotBlocks[0x139f8] = function(S)
        -- 0x000139f8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000139fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x139f8] = 3

EsoDoom.AotBlocks[0x13a04] = function(S)
        -- 0x00013a04 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013a08 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013a0c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00013a10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13a98 else S.pc = 0x13a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a04] = 4

EsoDoom.AotBlocks[0x13a14] = function(S)
        -- 0x00013a14 LW
        S.R15 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00013a18 BEQ
        if S.R15 == S.R0 then S.pc = 0x13a20 else S.pc = 0x13a1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a14] = 2

EsoDoom.AotBlocks[0x13a1c] = function(S)
        -- 0x00013a1c JAL
        S.R1 = 0x13a20
        S.pc = 0x18f14
        return
end
EsoDoom.AotBlockInsnCounts[0x13a1c] = 1

EsoDoom.AotBlocks[0x13a20] = function(S)
        -- 0x00013a20 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013a24 SW
        S.mem[(S.R3 + (-1060))] = S.R14
        -- 0x00013a28 JAL
        S.R1 = 0x13a2c
        S.pc = 0x12d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x13a20] = 3

EsoDoom.AotBlocks[0x13a24] = function(S)
        -- 0x00013a24 SW
        S.mem[(S.R3 + (-1060))] = S.R14
        -- 0x00013a28 JAL
        S.R1 = 0x13a2c
        S.pc = 0x12d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x13a24] = 2

EsoDoom.AotBlocks[0x13a2c] = function(S)
        -- 0x00013a2c LW
        S.R10 = S.mem[(S.R3 + (-1160))] or 0
        -- 0x00013a30 JAL
        S.R1 = 0x13a34
        S.pc = 0x4b830
        return
end
EsoDoom.AotBlockInsnCounts[0x13a2c] = 2

EsoDoom.AotBlocks[0x13a34] = function(S)
        -- 0x00013a34 JAL
        S.R1 = 0x13a38
        S.pc = 0x4b834
        return
end
EsoDoom.AotBlockInsnCounts[0x13a34] = 1

EsoDoom.AotBlocks[0x13a38] = function(S)
        -- 0x00013a38 LUI
        S.R10 = 0x13000
        -- 0x00013a3c ADDI
        S.R10 = BitAnd((S.R10 + (952)), 0xFFFFFFFF)
        -- 0x00013a40 JAL
        S.R1 = 0x13a44
        S.pc = 0x4b838
        return
end
EsoDoom.AotBlockInsnCounts[0x13a38] = 3

EsoDoom.AotBlocks[0x13a44] = function(S)
        -- 0x00013a44 JAL
        S.R1 = 0x13a48
        S.pc = 0x4b584
        return
end
EsoDoom.AotBlockInsnCounts[0x13a44] = 1

EsoDoom.AotBlocks[0x13a48] = function(S)
        -- 0x00013a48 JAL
        S.R1 = 0x13a4c
        S.pc = 0x4b83c
        return
end
EsoDoom.AotBlockInsnCounts[0x13a48] = 1

EsoDoom.AotBlocks[0x13a4c] = function(S)
        -- 0x00013a4c JAL
        S.R1 = 0x13a50
        S.pc = 0x442c0
        return
end
EsoDoom.AotBlockInsnCounts[0x13a4c] = 1

EsoDoom.AotBlocks[0x13a50] = function(S)
        -- 0x00013a50 JAL
        S.R1 = 0x13a54
        S.pc = 0x3c740
        return
end
EsoDoom.AotBlockInsnCounts[0x13a50] = 1

EsoDoom.AotBlocks[0x13a54] = function(S)
        -- 0x00013a54 JAL
        S.R1 = 0x13a58
        S.pc = 0x12c40
        return
end
EsoDoom.AotBlockInsnCounts[0x13a54] = 1

EsoDoom.AotBlocks[0x13a58] = function(S)
        -- 0x00013a58 LW
        S.R15 = S.mem[(S.R3 + (-840))] or 0
        -- 0x00013a5c BEQ
        if S.R15 == S.R0 then S.pc = 0x13a68 else S.pc = 0x13a60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a58] = 2

EsoDoom.AotBlocks[0x13a60] = function(S)
        -- 0x00013a60 LW
        S.R14 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00013a64 SW
        S.mem[(S.R3 + (-1764))] = S.R14
        -- 0x00013a68 JAL
        S.R1 = 0x13a6c
        S.pc = 0x4b70c
        return
end
EsoDoom.AotBlockInsnCounts[0x13a60] = 3

EsoDoom.AotBlocks[0x13a68] = function(S)
        -- 0x00013a68 JAL
        S.R1 = 0x13a6c
        S.pc = 0x4b70c
        return
end
EsoDoom.AotBlockInsnCounts[0x13a68] = 1

EsoDoom.AotBlocks[0x13a6c] = function(S)
        -- 0x00013a6c JAL
        S.R1 = 0x13a70
        S.pc = 0x12d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x13a6c] = 1

EsoDoom.AotBlocks[0x13a70] = function(S)
        -- 0x00013a70 LW
        S.R15 = S.mem[(S.R3 + (744))] or 0
        -- 0x00013a74 BEQ
        if S.R15 == S.R0 then S.pc = 0x13a8c else S.pc = 0x13a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a70] = 2

EsoDoom.AotBlocks[0x13a78] = function(S)
        -- 0x00013a78 LW
        S.R15 = S.mem[(S.R3 + (-756))] or 0
        -- 0x00013a7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x13a8c else S.pc = 0x13a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a78] = 2

EsoDoom.AotBlocks[0x13a80] = function(S)
        -- 0x00013a80 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013a84 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013a88 JAL
        S.pc = 0x13448
        return
end
EsoDoom.AotBlockInsnCounts[0x13a80] = 3

EsoDoom.AotBlocks[0x13a8c] = function(S)
        -- 0x00013a8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013a90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013a94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a8c] = 3

EsoDoom.AotBlocks[0x13a98] = function(S)
        -- 0x00013a98 LW
        S.R14 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00013a9c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00013aa0 BEQ
        if S.R14 == S.R15 then S.pc = 0x13acc else S.pc = 0x13aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13a98] = 3

EsoDoom.AotBlocks[0x13aa4] = function(S)
        -- 0x00013aa4 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00013aa8 LW
        S.R13 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00013aac OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00013ab0 BEQ
        if S.R14 == S.R0 then S.pc = 0x13a20 else S.pc = 0x13ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13aa4] = 4

EsoDoom.AotBlocks[0x13ab4] = function(S)
        -- 0x00013ab4 LUI
        S.R10 = 0x64000
        -- 0x00013ab8 ADDI
        S.R10 = BitAnd((S.R10 + (-44)), 0xFFFFFFFF)
        -- 0x00013abc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013ac0 JAL
        S.R1 = 0x13ac4
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x13ab4] = 4

EsoDoom.AotBlocks[0x13ac4] = function(S)
        -- 0x00013ac4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013ac8 JAL
        S.pc = 0x13a14
        return
end
EsoDoom.AotBlockInsnCounts[0x13ac4] = 2

EsoDoom.AotBlocks[0x13acc] = function(S)
        -- 0x00013acc LUI
        S.R10 = 0x64000
        -- 0x00013ad0 ADDI
        S.R10 = BitAnd((S.R10 + (-44)), 0xFFFFFFFF)
        -- 0x00013ad4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013ad8 JAL
        S.R1 = 0x13adc
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x13acc] = 4

EsoDoom.AotBlocks[0x13adc] = function(S)
        -- 0x00013adc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013ae0 JAL
        S.pc = 0x13a14
        return
end
EsoDoom.AotBlockInsnCounts[0x13adc] = 2

EsoDoom.AotBlocks[0x13ae4] = function(S)
        -- 0x00013ae4 LW
        S.R15 = S.mem[(S.R3 + (-1068))] or 0
        -- 0x00013ae8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00013aec SW
        S.mem[(S.R3 + (-1068))] = S.R15
        -- 0x00013af0 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13af8 else S.pc = 0x13af4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ae4] = 4

EsoDoom.AotBlocks[0x13af4] = function(S)
        -- 0x00013af4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13af4] = 1

EsoDoom.AotBlocks[0x13af8] = function(S)
        -- 0x00013af8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013afc SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013b00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13af8] = 3

EsoDoom.AotBlocks[0x13b04] = function(S)
        -- 0x00013b04 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013b08 SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013b0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b04] = 3

EsoDoom.AotBlocks[0x13b10] = function(S)
        -- 0x00013b10 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00013b14 LW
        S.R12 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00013b18 SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00013b1c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00013b20 LUI
        S.R15 = 0x498000
        -- 0x00013b24 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013b28 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00013b2c LW
        S.R14 = S.mem[(S.R3 + (-1064))] or 0
        -- 0x00013b30 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00013b34 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00013b38 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00013b3c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00013b40 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00013b44 ADDI
        S.R15 = BitAnd((S.R12 + (-6)), 0xFFFFFFFF)
        -- 0x00013b48 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013b4c SW
        S.mem[(S.R3 + (-1048))] = S.R0
        -- 0x00013b50 SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x00013b54 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00013b58 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00013b5c BGEU
        if S.R13 >= S.R15 then S.pc = 0x13be4 else S.pc = 0x13b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b10] = 20

EsoDoom.AotBlocks[0x13b20] = function(S)
        -- 0x00013b20 LUI
        S.R15 = 0x498000
        -- 0x00013b24 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013b28 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00013b2c LW
        S.R14 = S.mem[(S.R3 + (-1064))] or 0
        -- 0x00013b30 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00013b34 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00013b38 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00013b3c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00013b40 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00013b44 ADDI
        S.R15 = BitAnd((S.R12 + (-6)), 0xFFFFFFFF)
        -- 0x00013b48 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013b4c SW
        S.mem[(S.R3 + (-1048))] = S.R0
        -- 0x00013b50 SW
        S.mem[(S.R3 + (-748))] = S.R0
        -- 0x00013b54 SW
        S.mem[(S.R3 + (-736))] = S.R0
        -- 0x00013b58 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00013b5c BGEU
        if S.R13 >= S.R15 then S.pc = 0x13be4 else S.pc = 0x13b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b20] = 16

EsoDoom.AotBlocks[0x13b60] = function(S)
        -- 0x00013b60 LUI
        S.R15 = 0x2aaab000
        -- 0x00013b64 ADDI
        S.R15 = BitAnd((S.R15 + (-1365)), 0xFFFFFFFF)
        -- 0x00013b68 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00013b6c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00013b70 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00013b74 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00013b78 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00013b7c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00013b80 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00013b84 SW
        S.mem[(S.R3 + (-1064))] = S.R15
        -- 0x00013b88 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00013b8c BLTU
        if S.R14 < S.R15 then S.pc = 0x13bb4 else S.pc = 0x13b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b60] = 12

EsoDoom.AotBlocks[0x13b84] = function(S)
        -- 0x00013b84 SW
        S.mem[(S.R3 + (-1064))] = S.R15
        -- 0x00013b88 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00013b8c BLTU
        if S.R14 < S.R15 then S.pc = 0x13bb4 else S.pc = 0x13b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b84] = 3

EsoDoom.AotBlocks[0x13b90] = function(S)
        -- 0x00013b90 LUI
        S.R14 = 0x6b000
        -- 0x00013b94 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00013b98 ADDI
        S.R14 = BitAnd((S.R14 + (-932)), 0xFFFFFFFF)
        -- 0x00013b9c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00013ba0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00013ba4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13b90] = 6

EsoDoom.AotBlocks[0x13ba8] = function(S)
        -- 0x00013ba8 LUI
        S.R10 = 0x64000
        -- 0x00013bac ADDI
        S.R10 = BitAnd((S.R10 + (228)), 0xFFFFFFFF)
        -- 0x00013bb0 JAL
        S.R1 = 0x13bb4
        S.pc = 0x190b4
        return
end
EsoDoom.AotBlockInsnCounts[0x13ba8] = 3

EsoDoom.AotBlocks[0x13bb4] = function(S)
        -- 0x00013bb4 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013bb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x13bb4] = 2

EsoDoom.AotBlocks[0x13bbc] = function(S)
        -- 0x00013bbc LW
        S.R10 = S.mem[(S.R3 + (-1072))] or 0
        -- 0x00013bc0 LUI
        S.R11 = 0x64000
        -- 0x00013bc4 ADDI
        S.R11 = BitAnd((S.R11 + (236)), 0xFFFFFFFF)
        -- 0x00013bc8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013bcc JAL
        S.R1 = 0x13bd0
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x13bbc] = 5

EsoDoom.AotBlocks[0x13bd0] = function(S)
        -- 0x00013bd0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013bd4 BEQ
        if S.R10 == S.R0 then S.pc = 0x13c58 else S.pc = 0x13bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13bd0] = 2

EsoDoom.AotBlocks[0x13bd8] = function(S)
        -- 0x00013bd8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013bdc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013be0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13bd8] = 3

EsoDoom.AotBlocks[0x13be4] = function(S)
        -- 0x00013be4 LUI
        S.R15 = 0x92492000
        -- 0x00013be8 ADDI
        S.R15 = BitAnd((S.R15 + (1171)), 0xFFFFFFFF)
        -- 0x00013bec MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00013bf0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00013bf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00013bf8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00013bfc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00013c00 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00013c04 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00013c08 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00013c0c JAL
        S.pc = 0x13b84
        return
end
EsoDoom.AotBlockInsnCounts[0x13be4] = 11

EsoDoom.AotBlocks[0x13c10] = function(S)
        -- 0x00013c10 LUI
        S.R10 = 0x64000
        -- 0x00013c14 ADDI
        S.R10 = BitAnd((S.R10 + (220)), 0xFFFFFFFF)
        -- 0x00013c18 JAL
        S.R1 = 0x13c1c
        S.pc = 0x190b4
        return
end
EsoDoom.AotBlockInsnCounts[0x13c10] = 3

EsoDoom.AotBlocks[0x13c1c] = function(S)
        -- 0x00013c1c LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013c20 BEQ
        if S.R15 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c1c] = 2

EsoDoom.AotBlocks[0x13c24] = function(S)
        -- 0x00013c24 JAL
        S.pc = 0x13bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x13c24] = 1

EsoDoom.AotBlocks[0x13c28] = function(S)
        -- 0x00013c28 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00013c2c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013c30 BEQ
        if S.R14 == S.R15 then S.pc = 0x13d08 else S.pc = 0x13c34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c28] = 3

EsoDoom.AotBlocks[0x13c34] = function(S)
        -- 0x00013c34 ADDI
        S.R12 = BitAnd((S.R0 + (170)), 0xFFFFFFFF)
        -- 0x00013c38 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013c3c SW
        S.mem[(S.R3 + (-1068))] = S.R12
        -- 0x00013c40 SW
        S.mem[(S.R3 + (-712))] = S.R14
        -- 0x00013c44 LW
        S.R13 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013c48 LUI
        S.R14 = 0x64000
        -- 0x00013c4c ADDI
        S.R14 = BitAnd((S.R14 + (236)), 0xFFFFFFFF)
        -- 0x00013c50 SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013c54 BEQ
        if S.R13 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c34] = 9

EsoDoom.AotBlocks[0x13c38] = function(S)
        -- 0x00013c38 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013c3c SW
        S.mem[(S.R3 + (-1068))] = S.R12
        -- 0x00013c40 SW
        S.mem[(S.R3 + (-712))] = S.R14
        -- 0x00013c44 LW
        S.R13 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013c48 LUI
        S.R14 = 0x64000
        -- 0x00013c4c ADDI
        S.R14 = BitAnd((S.R14 + (236)), 0xFFFFFFFF)
        -- 0x00013c50 SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013c54 BEQ
        if S.R13 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c38] = 8

EsoDoom.AotBlocks[0x13c44] = function(S)
        -- 0x00013c44 LW
        S.R13 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013c48 LUI
        S.R14 = 0x64000
        -- 0x00013c4c ADDI
        S.R14 = BitAnd((S.R14 + (236)), 0xFFFFFFFF)
        -- 0x00013c50 SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013c54 BEQ
        if S.R13 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c44] = 5

EsoDoom.AotBlocks[0x13c58] = function(S)
        -- 0x00013c58 LUI
        S.R10 = 0x64000
        -- 0x00013c5c ADDI
        S.R10 = BitAnd((S.R10 + (248)), 0xFFFFFFFF)
        -- 0x00013c60 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013c64 JAL
        S.R1 = 0x13c68
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x13c58] = 4

EsoDoom.AotBlocks[0x13c68] = function(S)
        -- 0x00013c68 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13bd8 else S.pc = 0x13c6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c68] = 1

EsoDoom.AotBlocks[0x13c6c] = function(S)
        -- 0x00013c6c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013c70 LUI
        S.R14 = 0x64000
        -- 0x00013c74 ADDI
        S.R14 = BitAnd((S.R14 + (260)), 0xFFFFFFFF)
        -- 0x00013c78 SW
        S.mem[(S.R3 + (-1072))] = S.R14
        -- 0x00013c7c JAL
        S.pc = 0x13bd8
        return
end
EsoDoom.AotBlockInsnCounts[0x13c6c] = 5

EsoDoom.AotBlocks[0x13c80] = function(S)
        -- 0x00013c80 LUI
        S.R10 = 0x64000
        -- 0x00013c84 ADDI
        S.R10 = BitAnd((S.R10 + (188)), 0xFFFFFFFF)
        -- 0x00013c88 JAL
        S.R1 = 0x13c8c
        S.pc = 0x190b4
        return
end
EsoDoom.AotBlockInsnCounts[0x13c80] = 3

EsoDoom.AotBlocks[0x13c8c] = function(S)
        -- 0x00013c8c LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013c90 BEQ
        if S.R15 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c8c] = 2

EsoDoom.AotBlocks[0x13c94] = function(S)
        -- 0x00013c94 JAL
        S.pc = 0x13bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x13c94] = 1

EsoDoom.AotBlocks[0x13c98] = function(S)
        -- 0x00013c98 LUI
        S.R15 = 0x64000
        -- 0x00013c9c ADDI
        S.R15 = BitAnd((S.R15 + (196)), 0xFFFFFFFF)
        -- 0x00013ca0 SW
        S.mem[(S.R3 + (-1072))] = S.R15
        -- 0x00013ca4 LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013ca8 ADDI
        S.R11 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013cac ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013cb0 SW
        S.mem[(S.R3 + (-1068))] = S.R11
        -- 0x00013cb4 SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x00013cb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x13c98] = 9

EsoDoom.AotBlocks[0x13cbc] = function(S)
        -- 0x00013cbc JAL
        S.pc = 0x13bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x13cbc] = 1

EsoDoom.AotBlocks[0x13cc0] = function(S)
        -- 0x00013cc0 LUI
        S.R10 = 0x64000
        -- 0x00013cc4 ADDI
        S.R10 = BitAnd((S.R10 + (204)), 0xFFFFFFFF)
        -- 0x00013cc8 JAL
        S.R1 = 0x13ccc
        S.pc = 0x190b4
        return
end
EsoDoom.AotBlockInsnCounts[0x13cc0] = 3

EsoDoom.AotBlocks[0x13ccc] = function(S)
        -- 0x00013ccc LW
        S.R15 = S.mem[(S.R3 + (-1056))] or 0
        -- 0x00013cd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x13bd8 else S.pc = 0x13cd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ccc] = 2

EsoDoom.AotBlocks[0x13cd4] = function(S)
        -- 0x00013cd4 JAL
        S.pc = 0x13bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x13cd4] = 1

EsoDoom.AotBlocks[0x13cd8] = function(S)
        -- 0x00013cd8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00013cdc ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013ce0 SW
        S.mem[(S.R3 + (-712))] = S.R15
        -- 0x00013ce4 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013ce8 BEQ
        if S.R14 == S.R13 then S.pc = 0x13d10 else S.pc = 0x13cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x13cd8] = 5

EsoDoom.AotBlocks[0x13cec] = function(S)
        -- 0x00013cec ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00013cf0 SW
        S.mem[(S.R3 + (-1068))] = S.R12
        -- 0x00013cf4 BEQ
        if S.R14 == S.R15 then S.pc = 0x13d1c else S.pc = 0x13cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13cec] = 3

EsoDoom.AotBlocks[0x13cf8] = function(S)
        -- 0x00013cf8 LUI
        S.R15 = 0x64000
        -- 0x00013cfc ADDI
        S.R15 = BitAnd((S.R15 + (212)), 0xFFFFFFFF)
        -- 0x00013d00 SW
        S.mem[(S.R3 + (-1072))] = S.R15
        -- 0x00013d04 JAL
        S.pc = 0x13bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x13cf8] = 4

EsoDoom.AotBlocks[0x13d08] = function(S)
        -- 0x00013d08 ADDI
        S.R12 = BitAnd((S.R0 + (385)), 0xFFFFFFFF)
        -- 0x00013d0c JAL
        S.pc = 0x13c38
        return
end
EsoDoom.AotBlockInsnCounts[0x13d08] = 2

EsoDoom.AotBlocks[0x13d10] = function(S)
        -- 0x00013d10 ADDI
        S.R14 = BitAnd((S.R0 + (385)), 0xFFFFFFFF)
        -- 0x00013d14 SW
        S.mem[(S.R3 + (-1068))] = S.R14
        -- 0x00013d18 JAL
        S.pc = 0x13c44
        return
end
EsoDoom.AotBlockInsnCounts[0x13d10] = 3

EsoDoom.AotBlocks[0x13d1c] = function(S)
        -- 0x00013d1c LUI
        S.R15 = 0x64000
        -- 0x00013d20 ADDI
        S.R15 = BitAnd((S.R15 + (196)), 0xFFFFFFFF)
        -- 0x00013d24 SW
        S.mem[(S.R3 + (-1072))] = S.R15
        -- 0x00013d28 JAL
        S.pc = 0x13bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x13d1c] = 4

EsoDoom.AotBlocks[0x13d2c] = function(S)
        -- 0x00013d2c SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00013d30 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00013d34 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013d38 SW
        S.mem[(S.R3 + (-1064))] = S.R12
        -- 0x00013d3c SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00013d40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d2c] = 6

EsoDoom.AotBlocks[0x13d44] = function(S)
        -- 0x00013d44 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00013d48 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00013d4c LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00013d50 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00013d54 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00013d58 BEQ
        if S.R15 == S.R14 then S.pc = 0x13dc0 else S.pc = 0x13d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d44] = 6

EsoDoom.AotBlocks[0x13d5c] = function(S)
        -- 0x00013d5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x00013d60 BEQ
        if S.R15 == S.R0 then S.pc = 0x13d98 else S.pc = 0x13d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d5c] = 2

EsoDoom.AotBlocks[0x13d60] = function(S)
        -- 0x00013d60 BEQ
        if S.R15 == S.R0 then S.pc = 0x13d98 else S.pc = 0x13d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d60] = 1

EsoDoom.AotBlocks[0x13d64] = function(S)
        -- 0x00013d64 LUI
        S.R10 = 0x64000
        -- 0x00013d68 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00013d6c ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00013d70 ADDI
        S.R10 = BitAnd((S.R10 + (336)), 0xFFFFFFFF)
        -- 0x00013d74 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013d78 SW
        S.mem[(S.R3 + (-1776))] = S.R8
        -- 0x00013d7c JAL
        S.R1 = 0x13d80
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x13d64] = 7

EsoDoom.AotBlocks[0x13d80] = function(S)
        -- 0x00013d80 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13e50 else S.pc = 0x13d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d80] = 1

EsoDoom.AotBlocks[0x13d84] = function(S)
        -- 0x00013d84 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013d88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013d8c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013d90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013d94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13d84] = 5

EsoDoom.AotBlocks[0x13d98] = function(S)
        -- 0x00013d98 LUI
        S.R10 = 0x64000
        -- 0x00013d9c ADDI
        S.R10 = BitAnd((S.R10 + (320)), 0xFFFFFFFF)
        -- 0x00013da0 JAL
        S.R1 = 0x13da4
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x13d98] = 3

EsoDoom.AotBlocks[0x13da4] = function(S)
        -- 0x00013da4 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13f10 else S.pc = 0x13da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13da4] = 1

EsoDoom.AotBlocks[0x13da8] = function(S)
        -- 0x00013da8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00013dac SW
        S.mem[(S.R3 + (-1776))] = S.R14
        -- 0x00013db0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013db4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013db8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013dbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13da8] = 6

EsoDoom.AotBlocks[0x13db0] = function(S)
        -- 0x00013db0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013db4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013db8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013dbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13db0] = 4

EsoDoom.AotBlocks[0x13dc0] = function(S)
        -- 0x00013dc0 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00013dc4 LW
        S.R21 = S.mem[(S.R3 + (720))] or 0
        -- 0x00013dc8 BEQ
        if S.R21 == S.R0 then S.pc = 0x13f50 else S.pc = 0x13dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x13dc0] = 3

EsoDoom.AotBlocks[0x13dcc] = function(S)
        -- 0x00013dcc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00013dd0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00013dd4 LUI
        S.R19 = 0x64000
        -- 0x00013dd8 LUI
        S.R18 = 0x64000
        -- 0x00013ddc SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00013de0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00013de4 LW
        S.R8 = S.mem[(S.R3 + (724))] or 0
        -- 0x00013de8 ADDI
        S.R19 = BitAnd((S.R19 + (272)), 0xFFFFFFFF)
        -- 0x00013dec ADDI
        S.R18 = BitAnd((S.R18 + (280)), 0xFFFFFFFF)
        -- 0x00013df0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013df4 JAL
        S.pc = 0x13e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x13dcc] = 11

EsoDoom.AotBlocks[0x13df8] = function(S)
        -- 0x00013df8 JAL
        S.R1 = 0x13dfc
        S.pc = 0x541a0
        return
end
EsoDoom.AotBlockInsnCounts[0x13df8] = 1

EsoDoom.AotBlocks[0x13dfc] = function(S)
        -- 0x00013dfc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00013e00 BEQ
        if S.R10 == S.R0 then S.pc = 0x13f38 else S.pc = 0x13e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13dfc] = 2

EsoDoom.AotBlocks[0x13e04] = function(S)
        -- 0x00013e04 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x00013e08 BEQ
        if S.R9 == S.R21 then S.pc = 0x13f40 else S.pc = 0x13e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13e04] = 2

EsoDoom.AotBlocks[0x13e0c] = function(S)
        -- 0x00013e0c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00013e10 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00013e14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013e18 JAL
        S.R1 = 0x13e1c
        S.pc = 0x541a0
        return
end
EsoDoom.AotBlockInsnCounts[0x13e0c] = 4

EsoDoom.AotBlocks[0x13e1c] = function(S)
        -- 0x00013e1c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013e20 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00013e24 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00013e28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013e2c BNE
        if S.R15 ~= S.R0 then S.pc = 0x13df8 else S.pc = 0x13e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13e1c] = 5

EsoDoom.AotBlocks[0x13e30] = function(S)
        -- 0x00013e30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013e34 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013e38 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013e3c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013e40 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013e44 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013e48 SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013e4c JAL
        S.pc = 0x13d60
        return
end
EsoDoom.AotBlockInsnCounts[0x13e30] = 8

EsoDoom.AotBlocks[0x13e34] = function(S)
        -- 0x00013e34 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013e38 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013e3c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013e40 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013e44 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013e48 SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013e4c JAL
        S.pc = 0x13d60
        return
end
EsoDoom.AotBlockInsnCounts[0x13e34] = 7

EsoDoom.AotBlocks[0x13e50] = function(S)
        -- 0x00013e50 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00013e54 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00013e58 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00013e5c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00013e60 LW
        S.R9 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013e64 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00013e68 LUI
        S.R18 = 0x64000
        -- 0x00013e6c ADDI
        S.R11 = BitAnd((S.R18 + (344)), 0xFFFFFFFF)
        -- 0x00013e70 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013e74 JAL
        S.R1 = 0x13e78
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x13e50] = 10

EsoDoom.AotBlocks[0x13e78] = function(S)
        -- 0x00013e78 BEQ
        if S.R10 == S.R0 then S.pc = 0x13f7c else S.pc = 0x13e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13e78] = 1

EsoDoom.AotBlocks[0x13e7c] = function(S)
        -- 0x00013e7c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00013e80 LUI
        S.R19 = 0x64000
        -- 0x00013e84 ADDI
        S.R11 = BitAnd((S.R19 + (352)), 0xFFFFFFFF)
        -- 0x00013e88 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013e8c JAL
        S.R1 = 0x13e90
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x13e7c] = 5

EsoDoom.AotBlocks[0x13e90] = function(S)
        -- 0x00013e90 BEQ
        if S.R10 == S.R0 then S.pc = 0x13f74 else S.pc = 0x13e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13e90] = 1

EsoDoom.AotBlocks[0x13e94] = function(S)
        -- 0x00013e94 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00013e98 LUI
        S.R21 = 0x64000
        -- 0x00013e9c ADDI
        S.R11 = BitAnd((S.R21 + (356)), 0xFFFFFFFF)
        -- 0x00013ea0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013ea4 JAL
        S.R1 = 0x13ea8
        S.pc = 0x53ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x13e94] = 5

EsoDoom.AotBlocks[0x13ea8] = function(S)
        -- 0x00013ea8 BEQ
        if S.R10 == S.R0 then S.pc = 0x13fa4 else S.pc = 0x13eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ea8] = 1

EsoDoom.AotBlocks[0x13eac] = function(S)
        -- 0x00013eac LUI
        S.R10 = 0x64000
        -- 0x00013eb0 ADDI
        S.R10 = BitAnd((S.R10 + (368)), 0xFFFFFFFF)
        -- 0x00013eb4 JAL
        S.R1 = 0x13eb8
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x13eac] = 3

EsoDoom.AotBlocks[0x13eb8] = function(S)
        -- 0x00013eb8 LUI
        S.R8 = 0x64000
        -- 0x00013ebc ADDI
        S.R11 = BitAnd((S.R18 + (344)), 0xFFFFFFFF)
        -- 0x00013ec0 ADDI
        S.R10 = BitAnd((S.R8 + (396)), 0xFFFFFFFF)
        -- 0x00013ec4 JAL
        S.R1 = 0x13ec8
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x13eb8] = 4

EsoDoom.AotBlocks[0x13ec8] = function(S)
        -- 0x00013ec8 ADDI
        S.R11 = BitAnd((S.R19 + (352)), 0xFFFFFFFF)
        -- 0x00013ecc ADDI
        S.R10 = BitAnd((S.R8 + (396)), 0xFFFFFFFF)
        -- 0x00013ed0 JAL
        S.R1 = 0x13ed4
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x13ec8] = 3

EsoDoom.AotBlocks[0x13ed4] = function(S)
        -- 0x00013ed4 ADDI
        S.R11 = BitAnd((S.R21 + (356)), 0xFFFFFFFF)
        -- 0x00013ed8 ADDI
        S.R10 = BitAnd((S.R8 + (396)), 0xFFFFFFFF)
        -- 0x00013edc JAL
        S.R1 = 0x13ee0
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x13ed4] = 3

EsoDoom.AotBlocks[0x13ee0] = function(S)
        -- 0x00013ee0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013ee4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013ee8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013eec LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013ef0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013ef4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013ef8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00013efc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013f00 LUI
        S.R10 = 0x64000
        -- 0x00013f04 ADDI
        S.R10 = BitAnd((S.R10 + (404)), 0xFFFFFFFF)
        -- 0x00013f08 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013f0c JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x13ee0] = 12

EsoDoom.AotBlocks[0x13f10] = function(S)
        -- 0x00013f10 LUI
        S.R10 = 0x64000
        -- 0x00013f14 ADDI
        S.R10 = BitAnd((S.R10 + (328)), 0xFFFFFFFF)
        -- 0x00013f18 JAL
        S.R1 = 0x13f1c
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x13f10] = 3

EsoDoom.AotBlocks[0x13f1c] = function(S)
        -- 0x00013f1c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13f6c else S.pc = 0x13f20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f1c] = 1

EsoDoom.AotBlocks[0x13f20] = function(S)
        -- 0x00013f20 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00013f24 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013f28 SW
        S.mem[(S.R3 + (-1776))] = S.R14
        -- 0x00013f2c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013f30 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00013f34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13f20] = 6

EsoDoom.AotBlocks[0x13f38] = function(S)
        -- 0x00013f38 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013f3c JAL
        S.pc = 0x13e34
        return
end
EsoDoom.AotBlockInsnCounts[0x13f38] = 2

EsoDoom.AotBlocks[0x13f40] = function(S)
        -- 0x00013f40 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013f44 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013f48 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013f4c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013f50 LUI
        S.R10 = 0x64000
        -- 0x00013f54 ADDI
        S.R10 = BitAnd((S.R10 + (288)), 0xFFFFFFFF)
        -- 0x00013f58 JAL
        S.R1 = 0x13f5c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x13f40] = 7

EsoDoom.AotBlocks[0x13f50] = function(S)
        -- 0x00013f50 LUI
        S.R10 = 0x64000
        -- 0x00013f54 ADDI
        S.R10 = BitAnd((S.R10 + (288)), 0xFFFFFFFF)
        -- 0x00013f58 JAL
        S.R1 = 0x13f5c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x13f50] = 3

EsoDoom.AotBlocks[0x13f5c] = function(S)
        -- 0x00013f5c LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00013f60 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013f64 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x00013f68 JAL
        S.pc = 0x13d60
        return
end
EsoDoom.AotBlockInsnCounts[0x13f5c] = 4

EsoDoom.AotBlocks[0x13f6c] = function(S)
        -- 0x00013f6c SW
        S.mem[(S.R3 + (-1776))] = S.R0
        -- 0x00013f70 JAL
        S.pc = 0x13db0
        return
end
EsoDoom.AotBlockInsnCounts[0x13f6c] = 2

EsoDoom.AotBlocks[0x13f74] = function(S)
        -- 0x00013f74 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013f78 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013f7c LUI
        S.R15 = 0x6b000
        -- 0x00013f80 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00013f84 ADDI
        S.R15 = BitAnd((S.R15 + (-904)), 0xFFFFFFFF)
        -- 0x00013f88 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00013f8c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013f90 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013f94 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013f98 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013f9c SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013fa0 JAL
        S.pc = 0x13db0
        return
end
EsoDoom.AotBlockInsnCounts[0x13f74] = 12

EsoDoom.AotBlocks[0x13f7c] = function(S)
        -- 0x00013f7c LUI
        S.R15 = 0x6b000
        -- 0x00013f80 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00013f84 ADDI
        S.R15 = BitAnd((S.R15 + (-904)), 0xFFFFFFFF)
        -- 0x00013f88 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00013f8c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013f90 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00013f94 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00013f98 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00013f9c SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013fa0 JAL
        S.pc = 0x13db0
        return
end
EsoDoom.AotBlockInsnCounts[0x13f7c] = 10

EsoDoom.AotBlocks[0x13f9c] = function(S)
        -- 0x00013f9c SW
        S.mem[(S.R3 + (-1156))] = S.R15
        -- 0x00013fa0 JAL
        S.pc = 0x13db0
        return
end
EsoDoom.AotBlockInsnCounts[0x13f9c] = 2

EsoDoom.AotBlocks[0x13fa4] = function(S)
        -- 0x00013fa4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013fa8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013fac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00013fb0 JAL
        S.pc = 0x13f7c
        return
end
EsoDoom.AotBlockInsnCounts[0x13fa4] = 4

EsoDoom.AotBlocks[0x13fb4] = function(S)
        -- 0x00013fb4 LUI
        S.R10 = 0x64000
        -- 0x00013fb8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00013fbc ADDI
        S.R10 = BitAnd((S.R10 + (436)), 0xFFFFFFFF)
        -- 0x00013fc0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00013fc4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00013fc8 JAL
        S.R1 = 0x13fcc
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x13fb4] = 6

EsoDoom.AotBlocks[0x13fcc] = function(S)
        -- 0x00013fcc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00013fd0 LUI
        S.R10 = 0x64000
        -- 0x00013fd4 ADDI
        S.R10 = BitAnd((S.R10 + (448)), 0xFFFFFFFF)
        -- 0x00013fd8 JAL
        S.R1 = 0x13fdc
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x13fcc] = 4

EsoDoom.AotBlocks[0x13fdc] = function(S)
        -- 0x00013fdc LW
        S.R12 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00013fe0 LUI
        S.R15 = 0x64000
        -- 0x00013fe4 ADDI
        S.R15 = BitAnd((S.R15 + (456)), 0xFFFFFFFF)
        -- 0x00013fe8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xfffffffb)
        -- 0x00013fec SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00013ff0 BEQ
        if S.R13 == S.R0 then S.pc = 0x14018 else S.pc = 0x13ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13fdc] = 6

EsoDoom.AotBlocks[0x13ff4] = function(S)
        -- 0x00013ff4 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14060 else S.pc = 0x13ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ff4] = 1

EsoDoom.AotBlocks[0x13ff8] = function(S)
        -- 0x00013ff8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14098 else S.pc = 0x13ffc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ff8] = 1

EsoDoom.AotBlocks[0x13ffc] = function(S)
        -- 0x00013ffc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014000 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014004 LUI
        S.R15 = 0x64000
        -- 0x00014008 ADDI
        S.R15 = BitAnd((S.R15 + (-440)), 0xFFFFFFFF)
        -- 0x0001400c SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00014010 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014014 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13ffc] = 7

EsoDoom.AotBlocks[0x14000] = function(S)
        -- 0x00014000 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014004 LUI
        S.R15 = 0x64000
        -- 0x00014008 ADDI
        S.R15 = BitAnd((S.R15 + (-440)), 0xFFFFFFFF)
        -- 0x0001400c SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00014010 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014014 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14000] = 6

EsoDoom.AotBlocks[0x14018] = function(S)
        -- 0x00014018 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14038 else S.pc = 0x1401c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14018] = 1

EsoDoom.AotBlocks[0x1401c] = function(S)
        -- 0x0001401c LUI
        S.R15 = 0x64000
        -- 0x00014020 ADDI
        S.R15 = BitAnd((S.R15 + (-380)), 0xFFFFFFFF)
        -- 0x00014024 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00014028 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001402c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014030 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014034 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1401c] = 7

EsoDoom.AotBlocks[0x14028] = function(S)
        -- 0x00014028 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001402c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014030 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014034 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14028] = 4

EsoDoom.AotBlocks[0x14038] = function(S)
        -- 0x00014038 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001403c ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014040 BEQ
        if S.R15 == S.R13 then S.pc = 0x14088 else S.pc = 0x14044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14038] = 3

EsoDoom.AotBlocks[0x14044] = function(S)
        -- 0x00014044 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014048 BEQ
        if S.R15 == S.R13 then S.pc = 0x140b8 else S.pc = 0x1404c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14044] = 2

EsoDoom.AotBlocks[0x1404c] = function(S)
        -- 0x0001404c BNE
        if S.R15 ~= S.R0 then S.pc = 0x14028 else S.pc = 0x14050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1404c] = 1

EsoDoom.AotBlocks[0x14050] = function(S)
        -- 0x00014050 LUI
        S.R15 = 0x64000
        -- 0x00014054 ADDI
        S.R15 = BitAnd((S.R15 + (500)), 0xFFFFFFFF)
        -- 0x00014058 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x0001405c JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x14050] = 4

EsoDoom.AotBlocks[0x14060] = function(S)
        -- 0x00014060 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014064 BEQ
        if S.R13 == S.R15 then S.pc = 0x140a8 else S.pc = 0x14068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14060] = 2

EsoDoom.AotBlocks[0x14068] = function(S)
        -- 0x00014068 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001406c BEQ
        if S.R12 == S.R15 then S.pc = 0x140c8 else S.pc = 0x14070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14068] = 2

EsoDoom.AotBlocks[0x14070] = function(S)
        -- 0x00014070 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00014074 BNE
        if S.R12 ~= S.R15 then S.pc = 0x14028 else S.pc = 0x14078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14070] = 2

EsoDoom.AotBlocks[0x14078] = function(S)
        -- 0x00014078 LUI
        S.R15 = 0x64000
        -- 0x0001407c ADDI
        S.R15 = BitAnd((S.R15 + (568)), 0xFFFFFFFF)
        -- 0x00014080 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00014084 JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x14078] = 4

EsoDoom.AotBlocks[0x14088] = function(S)
        -- 0x00014088 LUI
        S.R15 = 0x64000
        -- 0x0001408c ADDI
        S.R15 = BitAnd((S.R15 + (464)), 0xFFFFFFFF)
        -- 0x00014090 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x00014094 JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x14088] = 4

EsoDoom.AotBlocks[0x14098] = function(S)
        -- 0x00014098 LUI
        S.R15 = 0x64000
        -- 0x0001409c ADDI
        S.R15 = BitAnd((S.R15 + (-416)), 0xFFFFFFFF)
        -- 0x000140a0 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x000140a4 JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x14098] = 4

EsoDoom.AotBlocks[0x140a8] = function(S)
        -- 0x000140a8 LUI
        S.R15 = 0x64000
        -- 0x000140ac ADDI
        S.R15 = BitAnd((S.R15 + (516)), 0xFFFFFFFF)
        -- 0x000140b0 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x000140b4 JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x140a8] = 4

EsoDoom.AotBlocks[0x140b8] = function(S)
        -- 0x000140b8 LUI
        S.R15 = 0x64000
        -- 0x000140bc ADDI
        S.R15 = BitAnd((S.R15 + (484)), 0xFFFFFFFF)
        -- 0x000140c0 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x000140c4 JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x140b8] = 4

EsoDoom.AotBlocks[0x140c8] = function(S)
        -- 0x000140c8 LUI
        S.R15 = 0x64000
        -- 0x000140cc ADDI
        S.R15 = BitAnd((S.R15 + (540)), 0xFFFFFFFF)
        -- 0x000140d0 SW
        S.mem[(S.R3 + (-1160))] = S.R15
        -- 0x000140d4 JAL
        S.pc = 0x14028
        return
end
EsoDoom.AotBlockInsnCounts[0x140c8] = 4

EsoDoom.AotBlocks[0x140d8] = function(S)
        -- 0x000140d8 LUI
        S.R10 = 0x13000
        -- 0x000140dc ADDI
        S.R2 = BitAnd((S.R2 + (-304)), 0xFFFFFFFF)
        -- 0x000140e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000140e4 ADDI
        S.R10 = BitAnd((S.R10 + (1004)), 0xFFFFFFFF)
        -- 0x000140e8 SW
        S.mem[(S.R2 + (300))] = S.R1
        -- 0x000140ec SW
        S.mem[(S.R2 + (296))] = S.R8
        -- 0x000140f0 SW
        S.mem[(S.R2 + (292))] = S.R9
        -- 0x000140f4 SW
        S.mem[(S.R2 + (288))] = S.R18
        -- 0x000140f8 SW
        S.mem[(S.R2 + (284))] = S.R19
        -- 0x000140fc SW
        S.mem[(S.R2 + (280))] = S.R20
        -- 0x00014100 SW
        S.mem[(S.R2 + (276))] = S.R21
        -- 0x00014104 SW
        S.mem[(S.R2 + (272))] = S.R22
        -- 0x00014108 JAL
        S.R1 = 0x1410c
        S.pc = 0x1b9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x140d8] = 13

EsoDoom.AotBlocks[0x1410c] = function(S)
        -- 0x0001410c LUI
        S.R10 = 0x64000
        -- 0x00014110 ADDI
        S.R10 = BitAnd((S.R10 + (740)), 0xFFFFFFFF)
        -- 0x00014114 JAL
        S.R1 = 0x14118
        S.pc = 0x1b9ec
        return
end
EsoDoom.AotBlockInsnCounts[0x1410c] = 3

EsoDoom.AotBlocks[0x14118] = function(S)
        -- 0x00014118 LUI
        S.R10 = 0x64000
        -- 0x0001411c ADDI
        S.R10 = BitAnd((S.R10 + (760)), 0xFFFFFFFF)
        -- 0x00014120 JAL
        S.R1 = 0x14124
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14118] = 3

EsoDoom.AotBlocks[0x14124] = function(S)
        -- 0x00014124 JAL
        S.R1 = 0x14128
        S.pc = 0x4aec8
        return
end
EsoDoom.AotBlockInsnCounts[0x14124] = 1

EsoDoom.AotBlocks[0x14128] = function(S)
        -- 0x00014128 LUI
        S.R10 = 0x64000
        -- 0x0001412c ADDI
        S.R10 = BitAnd((S.R10 + (808)), 0xFFFFFFFF)
        -- 0x00014130 JAL
        S.R1 = 0x14134
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14128] = 3

EsoDoom.AotBlocks[0x14134] = function(S)
        -- 0x00014134 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014138 LUI
        S.R10 = 0x64000
        -- 0x0001413c ADDI
        S.R10 = BitAnd((S.R10 + (820)), 0xFFFFFFFF)
        -- 0x00014140 SW
        S.mem[(S.R3 + (-1016))] = S.R14
        -- 0x00014144 JAL
        S.R1 = 0x14148
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14134] = 5

EsoDoom.AotBlocks[0x14148] = function(S)
        -- 0x00014148 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001414c LUI
        S.R10 = 0x64000
        -- 0x00014150 ADDI
        S.R10 = BitAnd((S.R10 + (832)), 0xFFFFFFFF)
        -- 0x00014154 SW
        S.mem[(S.R3 + (-1020))] = S.R14
        -- 0x00014158 JAL
        S.R1 = 0x1415c
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14148] = 5

EsoDoom.AotBlocks[0x1415c] = function(S)
        -- 0x0001415c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014160 LUI
        S.R10 = 0x64000
        -- 0x00014164 ADDI
        S.R10 = BitAnd((S.R10 + (840)), 0xFFFFFFFF)
        -- 0x00014168 SW
        S.mem[(S.R3 + (-1024))] = S.R14
        -- 0x0001416c JAL
        S.R1 = 0x14170
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x1415c] = 5

EsoDoom.AotBlocks[0x14170] = function(S)
        -- 0x00014170 SW
        S.mem[(S.R3 + (-1012))] = S.R10
        -- 0x00014174 JAL
        S.R1 = 0x14178
        S.pc = 0x4b844
        return
end
EsoDoom.AotBlockInsnCounts[0x14170] = 2

EsoDoom.AotBlocks[0x14178] = function(S)
        -- 0x00014178 LUI
        S.R10 = 0x64000
        -- 0x0001417c ADDI
        S.R10 = BitAnd((S.R10 + (852)), 0xFFFFFFFF)
        -- 0x00014180 JAL
        S.R1 = 0x14184
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14178] = 3

EsoDoom.AotBlocks[0x14184] = function(S)
        -- 0x00014184 BEQ
        if S.R10 == S.R0 then S.pc = 0x14190 else S.pc = 0x14188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14184] = 1

EsoDoom.AotBlocks[0x14188] = function(S)
        -- 0x00014188 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001418c SW
        S.mem[(S.R3 + (-768))] = S.R14
        -- 0x00014190 LUI
        S.R10 = 0x64000
        -- 0x00014194 ADDI
        S.R10 = BitAnd((S.R10 + (864)), 0xFFFFFFFF)
        -- 0x00014198 JAL
        S.R1 = 0x1419c
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14188] = 5

EsoDoom.AotBlocks[0x14190] = function(S)
        -- 0x00014190 LUI
        S.R10 = 0x64000
        -- 0x00014194 ADDI
        S.R10 = BitAnd((S.R10 + (864)), 0xFFFFFFFF)
        -- 0x00014198 JAL
        S.R1 = 0x1419c
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14190] = 3

EsoDoom.AotBlocks[0x1419c] = function(S)
        -- 0x0001419c BEQ
        if S.R10 == S.R0 then S.pc = 0x141a8 else S.pc = 0x141a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1419c] = 1

EsoDoom.AotBlocks[0x141a0] = function(S)
        -- 0x000141a0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000141a4 SW
        S.mem[(S.R3 + (-768))] = S.R14
        -- 0x000141a8 LW
        S.R15 = S.mem[(S.R3 + (-1012))] or 0
        -- 0x000141ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x1495c else S.pc = 0x141b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x141a0] = 4

EsoDoom.AotBlocks[0x141a8] = function(S)
        -- 0x000141a8 LW
        S.R15 = S.mem[(S.R3 + (-1012))] or 0
        -- 0x000141ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x1495c else S.pc = 0x141b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x141a8] = 2

EsoDoom.AotBlocks[0x141b0] = function(S)
        -- 0x000141b0 LUI
        S.R10 = 0x64000
        -- 0x000141b4 ADDI
        S.R10 = BitAnd((S.R10 + (900)), 0xFFFFFFFF)
        -- 0x000141b8 JAL
        S.R1 = 0x141bc
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x141b0] = 3

EsoDoom.AotBlocks[0x141bc] = function(S)
        -- 0x000141bc BEQ
        if S.R10 == S.R0 then S.pc = 0x14260 else S.pc = 0x141c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x141bc] = 1

EsoDoom.AotBlocks[0x141c0] = function(S)
        -- 0x000141c0 LW
        S.R15 = S.mem[(S.R3 + (-612))] or 0
        -- 0x000141c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000141c8 BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14a14 else S.pc = 0x141cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x141c0] = 3

EsoDoom.AotBlocks[0x141cc] = function(S)
        -- 0x000141cc ADDI
        S.R8 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000141d0 LUI
        S.R10 = 0x64000
        -- 0x000141d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000141d8 ADDI
        S.R10 = BitAnd((S.R10 + (908)), 0xFFFFFFFF)
        -- 0x000141dc JAL
        S.R1 = 0x141e0
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x141cc] = 5

EsoDoom.AotBlocks[0x141d0] = function(S)
        -- 0x000141d0 LUI
        S.R10 = 0x64000
        -- 0x000141d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000141d8 ADDI
        S.R10 = BitAnd((S.R10 + (908)), 0xFFFFFFFF)
        -- 0x000141dc JAL
        S.R1 = 0x141e0
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x141d0] = 4

EsoDoom.AotBlocks[0x141e0] = function(S)
        -- 0x000141e0 ADDI
        S.R12 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x000141e4 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x000141e8 ADDI
        S.R10 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x000141ec LW
        S.R16 = S.mem[(S.R12 + (4))] or 0
        -- 0x000141f0 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x000141f4 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x000141f8 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000141fc LUI
        S.R11 = 0x51eb8000
        -- 0x00014200 ADDI
        S.R11 = BitAnd((S.R11 + (1311)), 0xFFFFFFFF)
        -- 0x00014204 MUL
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00014208 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0001420c MUL
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00014210 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00014214 MUL
        do local a = S.R8; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00014218 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0001421c MULH
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00014220 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00014224 MULH
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x00014228 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x0001422c SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x00014230 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00014234 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00014238 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x0001423c SUB
        S.R13 = BitAnd((S.R13 - S.R28), 0xFFFFFFFF)
        -- 0x00014240 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x00014244 MULH
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R8 = math.floor(p / 0x100000000) end
        -- 0x00014248 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0001424c SUB
        S.R14 = BitAnd((S.R14 - S.R6), 0xFFFFFFFF)
        -- 0x00014250 SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x00014254 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 5), 0xFFFFFFFF)
        -- 0x00014258 SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x0001425c SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x00014260 LUI
        S.R10 = 0x64000
        -- 0x00014264 ADDI
        S.R10 = BitAnd((S.R10 + (928)), 0xFFFFFFFF)
        -- 0x00014268 JAL
        S.R1 = 0x1426c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x141e0] = 35

EsoDoom.AotBlocks[0x14260] = function(S)
        -- 0x00014260 LUI
        S.R10 = 0x64000
        -- 0x00014264 ADDI
        S.R10 = BitAnd((S.R10 + (928)), 0xFFFFFFFF)
        -- 0x00014268 JAL
        S.R1 = 0x1426c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14260] = 3

EsoDoom.AotBlocks[0x1426c] = function(S)
        -- 0x0001426c JAL
        S.R1 = 0x14270
        S.pc = 0x442b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1426c] = 1

EsoDoom.AotBlocks[0x14270] = function(S)
        -- 0x00014270 LUI
        S.R10 = 0x64000
        -- 0x00014274 ADDI
        S.R10 = BitAnd((S.R10 + (956)), 0xFFFFFFFF)
        -- 0x00014278 JAL
        S.R1 = 0x1427c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14270] = 3

EsoDoom.AotBlocks[0x1427c] = function(S)
        -- 0x0001427c LUI
        S.R11 = 0x64000
        -- 0x00014280 LUI
        S.R10 = 0x64000
        -- 0x00014284 ADDI
        S.R11 = BitAnd((S.R11 + (996)), 0xFFFFFFFF)
        -- 0x00014288 ADDI
        S.R10 = BitAnd((S.R10 + (1016)), 0xFFFFFFFF)
        -- 0x0001428c JAL
        S.R1 = 0x14290
        S.pc = 0x1c448
        return
end
EsoDoom.AotBlockInsnCounts[0x1427c] = 5

EsoDoom.AotBlocks[0x14290] = function(S)
        -- 0x00014290 JAL
        S.R1 = 0x14294
        S.pc = 0x13898
        return
end
EsoDoom.AotBlockInsnCounts[0x14290] = 1

EsoDoom.AotBlocks[0x14294] = function(S)
        -- 0x00014294 JAL
        S.R1 = 0x14298
        S.pc = 0x1c458
        return
end
EsoDoom.AotBlockInsnCounts[0x14294] = 1

EsoDoom.AotBlocks[0x14298] = function(S)
        -- 0x00014298 LUI
        S.R10 = 0x1c000
        -- 0x0001429c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000142a0 ADDI
        S.R10 = BitAnd((S.R10 + (1108)), 0xFFFFFFFF)
        -- 0x000142a4 JAL
        S.R1 = 0x142a8
        S.pc = 0x1b9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14298] = 4

EsoDoom.AotBlocks[0x142a4] = function(S)
        -- 0x000142a4 JAL
        S.R1 = 0x142a8
        S.pc = 0x1b9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x142a4] = 1

EsoDoom.AotBlocks[0x142a8] = function(S)
        -- 0x000142a8 LUI
        S.R15 = 0x64000
        -- 0x000142ac LUI
        S.R10 = 0x64000
        -- 0x000142b0 ADDI
        S.R15 = BitAnd((S.R15 + (-392)), 0xFFFFFFFF)
        -- 0x000142b4 ADDI
        S.R10 = BitAnd((S.R10 + (1028)), 0xFFFFFFFF)
        -- 0x000142b8 SW
        S.mem[(S.R3 + (-1008))] = S.R15
        -- 0x000142bc SW
        S.mem[(S.R3 + (-1156))] = S.R0
        -- 0x000142c0 SW
        S.mem[(S.R3 + (-1164))] = S.R0
        -- 0x000142c4 JAL
        S.R1 = 0x142c8
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x142a8] = 8

EsoDoom.AotBlocks[0x142c8] = function(S)
        -- 0x000142c8 LW
        S.R15 = S.mem[(S.R3 + (-1804))] or 0
        -- 0x000142cc LUI
        S.R10 = 0x64000
        -- 0x000142d0 ADDI
        S.R10 = BitAnd((S.R10 + (1052)), 0xFFFFFFFF)
        -- 0x000142d4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000142d8 JAL
        S.R1 = 0x142dc
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x142c8] = 5

EsoDoom.AotBlocks[0x142dc] = function(S)
        -- 0x000142dc LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000142e0 LUI
        S.R10 = 0x7c000
        -- 0x000142e4 ADDI
        S.R10 = BitAnd((S.R10 + (-348)), 0xFFFFFFFF)
        -- 0x000142e8 JAL
        S.R1 = 0x142ec
        S.pc = 0x4a060
        return
end
EsoDoom.AotBlockInsnCounts[0x142dc] = 4

EsoDoom.AotBlocks[0x142ec] = function(S)
        -- 0x000142ec ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000142f0 JAL
        S.R1 = 0x142f4
        S.pc = 0x4acf0
        return
end
EsoDoom.AotBlockInsnCounts[0x142ec] = 2

EsoDoom.AotBlocks[0x142f4] = function(S)
        -- 0x000142f4 JAL
        S.R1 = 0x142f8
        S.pc = 0x13d44
        return
end
EsoDoom.AotBlockInsnCounts[0x142f4] = 1

EsoDoom.AotBlocks[0x142f8] = function(S)
        -- 0x000142f8 LUI
        S.R10 = 0x64000
        -- 0x000142fc ADDI
        S.R10 = BitAnd((S.R10 + (1080)), 0xFFFFFFFF)
        -- 0x00014300 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014304 JAL
        S.R1 = 0x14308
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x142f8] = 4

EsoDoom.AotBlocks[0x14308] = function(S)
        -- 0x00014308 BEQ
        if S.R10 == S.R0 then S.pc = 0x14430 else S.pc = 0x1430c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14308] = 1

EsoDoom.AotBlocks[0x1430c] = function(S)
        -- 0x0001430c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014310 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00014314 SLLI
        S.R9 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014318 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0001431c LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014320 LUI
        S.R11 = 0x64000
        -- 0x00014324 ADDI
        S.R11 = BitAnd((S.R11 + (1096)), 0xFFFFFFFF)
        -- 0x00014328 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001432c JAL
        S.R1 = 0x14330
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x1430c] = 9

EsoDoom.AotBlocks[0x14330] = function(S)
        -- 0x00014330 BEQ
        if S.R10 == S.R0 then S.pc = 0x14898 else S.pc = 0x14334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14330] = 1

EsoDoom.AotBlocks[0x14334] = function(S)
        -- 0x00014334 LUI
        S.R11 = 0x64000
        -- 0x00014338 ADDI
        S.R11 = BitAnd((S.R11 + (1104)), 0xFFFFFFFF)
        -- 0x0001433c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014340 JAL
        S.R1 = 0x14344
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14334] = 4

EsoDoom.AotBlocks[0x14344] = function(S)
        -- 0x00014344 BEQ
        if S.R10 == S.R0 then S.pc = 0x14894 else S.pc = 0x14348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14344] = 1

EsoDoom.AotBlocks[0x14348] = function(S)
        -- 0x00014348 LUI
        S.R11 = 0x64000
        -- 0x0001434c ADDI
        S.R11 = BitAnd((S.R11 + (1108)), 0xFFFFFFFF)
        -- 0x00014350 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014354 JAL
        S.R1 = 0x14358
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14348] = 4

EsoDoom.AotBlocks[0x14358] = function(S)
        -- 0x00014358 BEQ
        if S.R10 == S.R0 then S.pc = 0x14b20 else S.pc = 0x1435c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14358] = 1

EsoDoom.AotBlocks[0x1435c] = function(S)
        -- 0x0001435c LUI
        S.R11 = 0x64000
        -- 0x00014360 ADDI
        S.R11 = BitAnd((S.R11 + (1112)), 0xFFFFFFFF)
        -- 0x00014364 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014368 JAL
        S.R1 = 0x1436c
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x1435c] = 4

EsoDoom.AotBlocks[0x1436c] = function(S)
        -- 0x0001436c BEQ
        if S.R10 == S.R0 then S.pc = 0x14b28 else S.pc = 0x14370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1436c] = 1

EsoDoom.AotBlocks[0x14370] = function(S)
        -- 0x00014370 LUI
        S.R11 = 0x64000
        -- 0x00014374 ADDI
        S.R11 = BitAnd((S.R11 + (1116)), 0xFFFFFFFF)
        -- 0x00014378 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001437c JAL
        S.R1 = 0x14380
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14370] = 4

EsoDoom.AotBlocks[0x14380] = function(S)
        -- 0x00014380 BEQ
        if S.R10 == S.R0 then S.pc = 0x14b30 else S.pc = 0x14384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14380] = 1

EsoDoom.AotBlocks[0x14384] = function(S)
        -- 0x00014384 LUI
        S.R11 = 0x64000
        -- 0x00014388 ADDI
        S.R11 = BitAnd((S.R11 + (1124)), 0xFFFFFFFF)
        -- 0x0001438c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00014390 JAL
        S.R1 = 0x14394
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14384] = 4

EsoDoom.AotBlocks[0x14394] = function(S)
        -- 0x00014394 BEQ
        if S.R10 == S.R0 then S.pc = 0x14b38 else S.pc = 0x14398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14394] = 1

EsoDoom.AotBlocks[0x14398] = function(S)
        -- 0x00014398 LUI
        S.R11 = 0x64000
        -- 0x0001439c ADDI
        S.R11 = BitAnd((S.R11 + (1136)), 0xFFFFFFFF)
        -- 0x000143a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000143a4 JAL
        S.R1 = 0x143a8
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x14398] = 4

EsoDoom.AotBlocks[0x143a8] = function(S)
        -- 0x000143a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x14b40 else S.pc = 0x143ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x143a8] = 1

EsoDoom.AotBlocks[0x143ac] = function(S)
        -- 0x000143ac LUI
        S.R11 = 0x64000
        -- 0x000143b0 ADDI
        S.R11 = BitAnd((S.R11 + (1144)), 0xFFFFFFFF)
        -- 0x000143b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000143b8 JAL
        S.R1 = 0x143bc
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x143ac] = 4

EsoDoom.AotBlocks[0x143bc] = function(S)
        -- 0x000143bc BEQ
        if S.R10 == S.R0 then S.pc = 0x14b48 else S.pc = 0x143c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x143bc] = 1

EsoDoom.AotBlocks[0x143c0] = function(S)
        -- 0x000143c0 LUI
        S.R11 = 0x64000
        -- 0x000143c4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000143c8 ADDI
        S.R11 = BitAnd((S.R11 + (1152)), 0xFFFFFFFF)
        -- 0x000143cc JAL
        S.R1 = 0x143d0
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x143c0] = 4

EsoDoom.AotBlocks[0x143d0] = function(S)
        -- 0x000143d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x14a9c else S.pc = 0x143d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x143d0] = 1

EsoDoom.AotBlocks[0x143d4] = function(S)
        -- 0x000143d4 LUI
        S.R10 = 0x64000
        -- 0x000143d8 ADDI
        S.R10 = BitAnd((S.R10 + (1160)), 0xFFFFFFFF)
        -- 0x000143dc JAL
        S.R1 = 0x143e0
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x143d4] = 3

EsoDoom.AotBlocks[0x143e0] = function(S)
        -- 0x000143e0 LUI
        S.R8 = 0x6b000
        -- 0x000143e4 LUI
        S.R12 = 0x64000
        -- 0x000143e8 LUI
        S.R21 = 0x64000
        -- 0x000143ec ADDI
        S.R8 = BitAnd((S.R8 + (-876)), 0xFFFFFFFF)
        -- 0x000143f0 ADDI
        S.R12 = BitAnd((S.R12 + (592)), 0xFFFFFFFF)
        -- 0x000143f4 ADDI
        S.R21 = BitAnd((S.R21 + (1188)), 0xFFFFFFFF)
        -- 0x000143f8 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000143fc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00014400 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00014404 JAL
        S.R1 = 0x14408
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x143e0] = 10

EsoDoom.AotBlocks[0x143f8] = function(S)
        -- 0x000143f8 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x000143fc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00014400 ADDI
        S.R8 = BitAnd((S.R8 + (12)), 0xFFFFFFFF)
        -- 0x00014404 JAL
        S.R1 = 0x14408
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x143f8] = 4

EsoDoom.AotBlocks[0x14408] = function(S)
        -- 0x00014408 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0001440c BNE
        if S.R12 ~= S.R0 then S.pc = 0x143f8 else S.pc = 0x14410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14408] = 2

EsoDoom.AotBlocks[0x14410] = function(S)
        -- 0x00014410 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014414 LUI
        S.R10 = 0x64000
        -- 0x00014418 ADDI
        S.R10 = BitAnd((S.R10 + (1200)), 0xFFFFFFFF)
        -- 0x0001441c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00014420 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014424 JAL
        S.R1 = 0x14428
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x14410] = 6

EsoDoom.AotBlocks[0x14428] = function(S)
        -- 0x00014428 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001442c JAL
        S.pc = 0x148b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14428] = 2

EsoDoom.AotBlocks[0x14430] = function(S)
        -- 0x00014430 LW
        S.R14 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00014434 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014438 BEQ
        if S.R14 == S.R13 then S.pc = 0x14a08 else S.pc = 0x1443c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14430] = 3

EsoDoom.AotBlocks[0x1443c] = function(S)
        -- 0x0001443c ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00014440 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014444 BEQ
        if S.R14 == S.R12 then S.pc = 0x14a68 else S.pc = 0x14448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1443c] = 3

EsoDoom.AotBlocks[0x14448] = function(S)
        -- 0x00014448 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001444c BGEU
        if S.R11 >= S.R15 then S.pc = 0x14a44 else S.pc = 0x14450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14448] = 2

EsoDoom.AotBlocks[0x14450] = function(S)
        -- 0x00014450 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014454 BEQ
        if S.R15 == S.R10 then S.pc = 0x14ab0 else S.pc = 0x14458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14450] = 2

EsoDoom.AotBlocks[0x14458] = function(S)
        -- 0x00014458 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001445c BEQ
        if S.R15 == S.R10 then S.pc = 0x14aec else S.pc = 0x14460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14458] = 2

EsoDoom.AotBlocks[0x14460] = function(S)
        -- 0x00014460 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014464 BGEU
        if S.R12 >= S.R15 then S.pc = 0x14470 else S.pc = 0x14468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14460] = 2

EsoDoom.AotBlocks[0x14468] = function(S)
        -- 0x00014468 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001446c BEQ
        if S.R15 == S.R14 then S.pc = 0x14b50 else S.pc = 0x14470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14468] = 2

EsoDoom.AotBlocks[0x14470] = function(S)
        -- 0x00014470 LUI
        S.R10 = 0x64000
        -- 0x00014474 ADDI
        S.R10 = BitAnd((S.R10 + (1228)), 0xFFFFFFFF)
        -- 0x00014478 JAL
        S.R1 = 0x1447c
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14470] = 3

EsoDoom.AotBlocks[0x1447c] = function(S)
        -- 0x0001447c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14494 else S.pc = 0x14480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1447c] = 1

EsoDoom.AotBlocks[0x14480] = function(S)
        -- 0x00014480 LUI
        S.R10 = 0x64000
        -- 0x00014484 ADDI
        S.R10 = BitAnd((S.R10 + (1240)), 0xFFFFFFFF)
        -- 0x00014488 JAL
        S.R1 = 0x1448c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14480] = 3

EsoDoom.AotBlocks[0x1448c] = function(S)
        -- 0x0001448c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014490 SW
        S.mem[(S.R3 + (-1056))] = S.R14
        -- 0x00014494 LUI
        S.R10 = 0x19000
        -- 0x00014498 ADDI
        S.R10 = BitAnd((S.R10 + (900)), 0xFFFFFFFF)
        -- 0x0001449c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000144a0 JAL
        S.R1 = 0x144a4
        S.pc = 0x1b9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1448c] = 6

EsoDoom.AotBlocks[0x14494] = function(S)
        -- 0x00014494 LUI
        S.R10 = 0x19000
        -- 0x00014498 ADDI
        S.R10 = BitAnd((S.R10 + (900)), 0xFFFFFFFF)
        -- 0x0001449c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000144a0 JAL
        S.R1 = 0x144a4
        S.pc = 0x1b9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x14494] = 4

EsoDoom.AotBlocks[0x144a4] = function(S)
        -- 0x000144a4 JAL
        S.R1 = 0x144a8
        S.pc = 0x4aae0
        return
end
EsoDoom.AotBlockInsnCounts[0x144a4] = 1

EsoDoom.AotBlocks[0x144a8] = function(S)
        -- 0x000144a8 JAL
        S.R1 = 0x144ac
        S.pc = 0x13fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x144a8] = 1

EsoDoom.AotBlocks[0x144ac] = function(S)
        -- 0x000144ac LUI
        S.R15 = 0x66000
        -- 0x000144b0 LW
        S.R14 = S.mem[(S.R3 + (-1164))] or 0
        -- 0x000144b4 ADDI
        S.R15 = BitAnd((S.R15 + (-1252)), 0xFFFFFFFF)
        -- 0x000144b8 SW
        S.mem[(S.R3 + (-1004))] = S.R15
        -- 0x000144bc BEQ
        if S.R14 == S.R0 then S.pc = 0x14564 else S.pc = 0x144c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x144ac] = 5

EsoDoom.AotBlocks[0x144b8] = function(S)
        -- 0x000144b8 SW
        S.mem[(S.R3 + (-1004))] = S.R15
        -- 0x000144bc BEQ
        if S.R14 == S.R0 then S.pc = 0x14564 else S.pc = 0x144c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x144b8] = 2

EsoDoom.AotBlocks[0x144c0] = function(S)
        -- 0x000144c0 LUI
        S.R15 = 0x6b000
        -- 0x000144c4 ADDI
        S.R15 = BitAnd((S.R15 + (-760)), 0xFFFFFFFF)
        -- 0x000144c8 ADDI
        S.R13 = BitAnd((S.R15 + (180)), 0xFFFFFFFF)
        -- 0x000144cc ADDI
        S.R14 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000144d0 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x000144d4 LW
        S.R16 = S.mem[(S.R15 + (4))] or 0
        -- 0x000144d8 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x000144dc LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x000144e0 LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x000144e4 SW
        S.mem[(S.R14 + (0))] = S.R17
        -- 0x000144e8 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x000144ec SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x000144f0 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000144f4 SW
        S.mem[(S.R14 + (16))] = S.R12
        -- 0x000144f8 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000144fc ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x00014500 BNE
        if S.R15 ~= S.R13 then S.pc = 0x144d0 else S.pc = 0x14504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x144c0] = 17

EsoDoom.AotBlocks[0x144d0] = function(S)
        -- 0x000144d0 LW
        S.R17 = S.mem[(S.R15 + (0))] or 0
        -- 0x000144d4 LW
        S.R16 = S.mem[(S.R15 + (4))] or 0
        -- 0x000144d8 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x000144dc LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x000144e0 LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x000144e4 SW
        S.mem[(S.R14 + (0))] = S.R17
        -- 0x000144e8 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x000144ec SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x000144f0 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000144f4 SW
        S.mem[(S.R14 + (16))] = S.R12
        -- 0x000144f8 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000144fc ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x00014500 BNE
        if S.R15 ~= S.R13 then S.pc = 0x144d0 else S.pc = 0x14504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x144d0] = 13

EsoDoom.AotBlocks[0x14504] = function(S)
        -- 0x00014504 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014508 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0001450c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00014510 BNE
        if S.R13 ~= S.R0 then S.pc = 0x14524 else S.pc = 0x14514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14504] = 4

EsoDoom.AotBlocks[0x14514] = function(S)
        -- 0x00014514 LUI
        S.R10 = 0x64000
        -- 0x00014518 ADDI
        S.R10 = BitAnd((S.R10 + (1284)), 0xFFFFFFFF)
        -- 0x0001451c JAL
        S.R1 = 0x14520
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x14514] = 3

EsoDoom.AotBlocks[0x14520] = function(S)
        -- 0x00014520 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014524 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014528 BNE
        if S.R13 ~= S.R15 then S.pc = 0x14564 else S.pc = 0x1452c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14520] = 3

EsoDoom.AotBlocks[0x14524] = function(S)
        -- 0x00014524 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014528 BNE
        if S.R13 ~= S.R15 then S.pc = 0x14564 else S.pc = 0x1452c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14524] = 2

EsoDoom.AotBlocks[0x1452c] = function(S)
        -- 0x0001452c LUI
        S.R20 = 0x64000
        -- 0x00014530 ADDI
        S.R20 = BitAnd((S.R20 + (1340)), 0xFFFFFFFF)
        -- 0x00014534 ADDI
        S.R8 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014538 ADDI
        S.R19 = BitAnd((S.R2 + (200)), 0xFFFFFFFF)
        -- 0x0001453c JAL
        S.pc = 0x14548
        return
end
EsoDoom.AotBlockInsnCounts[0x1452c] = 5

EsoDoom.AotBlocks[0x14540] = function(S)
        -- 0x00014540 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00014544 BEQ
        if S.R19 == S.R8 then S.pc = 0x14564 else S.pc = 0x14548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14540] = 2

EsoDoom.AotBlocks[0x14548] = function(S)
        -- 0x00014548 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0001454c JAL
        S.R1 = 0x14550
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14548] = 2

EsoDoom.AotBlocks[0x14550] = function(S)
        -- 0x00014550 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14540 else S.pc = 0x14554 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14550] = 1

EsoDoom.AotBlocks[0x14554] = function(S)
        -- 0x00014554 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00014558 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0001455c JAL
        S.R1 = 0x14560
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x14554] = 3

EsoDoom.AotBlocks[0x14560] = function(S)
        -- 0x00014560 BNE
        if S.R19 ~= S.R8 then S.pc = 0x14548 else S.pc = 0x14564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14560] = 1

EsoDoom.AotBlocks[0x14564] = function(S)
        -- 0x00014564 LUI
        S.R10 = 0x64000
        -- 0x00014568 ADDI
        S.R10 = BitAnd((S.R10 + (1380)), 0xFFFFFFFF)
        -- 0x0001456c JAL
        S.R1 = 0x14570
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14564] = 3

EsoDoom.AotBlocks[0x14570] = function(S)
        -- 0x00014570 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14910 else S.pc = 0x14574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14570] = 1

EsoDoom.AotBlocks[0x14574] = function(S)
        -- 0x00014574 JAL
        S.R1 = 0x14578
        S.pc = 0x1ba48
        return
end
EsoDoom.AotBlockInsnCounts[0x14574] = 1

EsoDoom.AotBlocks[0x14578] = function(S)
        -- 0x00014578 LUI
        S.R10 = 0x64000
        -- 0x0001457c ADDI
        S.R10 = BitAnd((S.R10 + (1392)), 0xFFFFFFFF)
        -- 0x00014580 JAL
        S.R1 = 0x14584
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14578] = 3

EsoDoom.AotBlocks[0x14584] = function(S)
        -- 0x00014584 LW
        S.R10 = S.mem[(S.R3 + (-1160))] or 0
        -- 0x00014588 JAL
        S.R1 = 0x1458c
        S.pc = 0x1ba7c
        return
end
EsoDoom.AotBlockInsnCounts[0x14584] = 2

EsoDoom.AotBlocks[0x1458c] = function(S)
        -- 0x0001458c LUI
        S.R10 = 0x64000
        -- 0x00014590 ADDI
        S.R10 = BitAnd((S.R10 + (436)), 0xFFFFFFFF)
        -- 0x00014594 JAL
        S.R1 = 0x14598
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1458c] = 3

EsoDoom.AotBlocks[0x14598] = function(S)
        -- 0x00014598 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x148ec else S.pc = 0x1459c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14598] = 1

EsoDoom.AotBlocks[0x1459c] = function(S)
        -- 0x0001459c LUI
        S.R10 = 0x64000
        -- 0x000145a0 ADDI
        S.R10 = BitAnd((S.R10 + (1776)), 0xFFFFFFFF)
        -- 0x000145a4 JAL
        S.R1 = 0x145a8
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1459c] = 3

EsoDoom.AotBlocks[0x145a8] = function(S)
        -- 0x000145a8 JAL
        S.R1 = 0x145ac
        S.pc = 0x4b848
        return
end
EsoDoom.AotBlockInsnCounts[0x145a8] = 1

EsoDoom.AotBlocks[0x145ac] = function(S)
        -- 0x000145ac JAL
        S.R1 = 0x145b0
        S.pc = 0x1c108
        return
end
EsoDoom.AotBlockInsnCounts[0x145ac] = 1

EsoDoom.AotBlocks[0x145b0] = function(S)
        -- 0x000145b0 JAL
        S.R1 = 0x145b4
        S.pc = 0x1b8a8
        return
end
EsoDoom.AotBlockInsnCounts[0x145b0] = 1

EsoDoom.AotBlocks[0x145b4] = function(S)
        -- 0x000145b4 JAL
        S.R1 = 0x145b8
        S.pc = 0x14e34
        return
end
EsoDoom.AotBlockInsnCounts[0x145b4] = 1

EsoDoom.AotBlocks[0x145b8] = function(S)
        -- 0x000145b8 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000145bc LUI
        S.R10 = 0x64000
        -- 0x000145c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000145c4 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000145c8 ADDI
        S.R10 = BitAnd((S.R10 + (1812)), 0xFFFFFFFF)
        -- 0x000145cc SW
        S.mem[(S.R3 + (-1032))] = S.R22
        -- 0x000145d0 SW
        S.mem[(S.R3 + (-1036))] = S.R22
        -- 0x000145d4 SW
        S.mem[(S.R3 + (-1028))] = S.R15
        -- 0x000145d8 SW
        S.mem[(S.R3 + (-1040))] = S.R0
        -- 0x000145dc JAL
        S.R1 = 0x145e0
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x145b8] = 10

EsoDoom.AotBlocks[0x145e0] = function(S)
        -- 0x000145e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x14608 else S.pc = 0x145e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x145e0] = 1

EsoDoom.AotBlocks[0x145e4] = function(S)
        -- 0x000145e4 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000145e8 ADD
        S.R10 = BitAnd((S.R10 + S.R22), 0xFFFFFFFF)
        -- 0x000145ec SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000145f0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000145f4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000145f8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000145fc SW
        S.mem[(S.R3 + (-1040))] = S.R22
        -- 0x00014600 ADDI
        S.R15 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x00014604 SW
        S.mem[(S.R3 + (-1028))] = S.R15
        -- 0x00014608 LUI
        S.R10 = 0x64000
        -- 0x0001460c ADDI
        S.R10 = BitAnd((S.R10 + (1820)), 0xFFFFFFFF)
        -- 0x00014610 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014614 JAL
        S.R1 = 0x14618
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x145e4] = 13

EsoDoom.AotBlocks[0x14608] = function(S)
        -- 0x00014608 LUI
        S.R10 = 0x64000
        -- 0x0001460c ADDI
        S.R10 = BitAnd((S.R10 + (1820)), 0xFFFFFFFF)
        -- 0x00014610 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014614 JAL
        S.R1 = 0x14618
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x14608] = 4

EsoDoom.AotBlocks[0x14618] = function(S)
        -- 0x00014618 BEQ
        if S.R10 == S.R0 then S.pc = 0x14644 else S.pc = 0x1461c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14618] = 1

EsoDoom.AotBlocks[0x1461c] = function(S)
        -- 0x0001461c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014620 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014624 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014628 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0001462c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014630 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014634 SW
        S.mem[(S.R3 + (-1036))] = S.R14
        -- 0x00014638 SW
        S.mem[(S.R3 + (-1040))] = S.R14
        -- 0x0001463c ADDI
        S.R15 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x00014640 SW
        S.mem[(S.R3 + (-1032))] = S.R15
        -- 0x00014644 LUI
        S.R10 = 0x64000
        -- 0x00014648 ADDI
        S.R10 = BitAnd((S.R10 + (1832)), 0xFFFFFFFF)
        -- 0x0001464c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014650 SW
        S.mem[(S.R3 + (-732))] = S.R0
        -- 0x00014654 JAL
        S.R1 = 0x14658
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1461c] = 15

EsoDoom.AotBlocks[0x14644] = function(S)
        -- 0x00014644 LUI
        S.R10 = 0x64000
        -- 0x00014648 ADDI
        S.R10 = BitAnd((S.R10 + (1832)), 0xFFFFFFFF)
        -- 0x0001464c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014650 SW
        S.mem[(S.R3 + (-732))] = S.R0
        -- 0x00014654 JAL
        S.R1 = 0x14658
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x14644] = 5

EsoDoom.AotBlocks[0x14658] = function(S)
        -- 0x00014658 BNE
        if S.R10 ~= S.R0 then S.pc = 0x149a8 else S.pc = 0x1465c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14658] = 1

EsoDoom.AotBlocks[0x1465c] = function(S)
        -- 0x0001465c LUI
        S.R10 = 0x64000
        -- 0x00014660 ADDI
        S.R10 = BitAnd((S.R10 + (1840)), 0xFFFFFFFF)
        -- 0x00014664 JAL
        S.R1 = 0x14668
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x1465c] = 3

EsoDoom.AotBlocks[0x14668] = function(S)
        -- 0x00014668 BEQ
        if S.R10 == S.R0 then S.pc = 0x14674 else S.pc = 0x1466c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14668] = 1

EsoDoom.AotBlocks[0x1466c] = function(S)
        -- 0x0001466c ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00014670 SW
        S.mem[(S.R3 + (-732))] = S.R15
        -- 0x00014674 LUI
        S.R10 = 0x64000
        -- 0x00014678 ADDI
        S.R10 = BitAnd((S.R10 + (1848)), 0xFFFFFFFF)
        -- 0x0001467c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014680 JAL
        S.R1 = 0x14684
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x1466c] = 6

EsoDoom.AotBlocks[0x14674] = function(S)
        -- 0x00014674 LUI
        S.R10 = 0x64000
        -- 0x00014678 ADDI
        S.R10 = BitAnd((S.R10 + (1848)), 0xFFFFFFFF)
        -- 0x0001467c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014680 JAL
        S.R1 = 0x14684
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x14674] = 4

EsoDoom.AotBlocks[0x14684] = function(S)
        -- 0x00014684 BEQ
        if S.R10 == S.R0 then S.pc = 0x146d0 else S.pc = 0x14688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14684] = 1

EsoDoom.AotBlocks[0x14688] = function(S)
        -- 0x00014688 LW
        S.R14 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0001468c LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014690 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00014694 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00014698 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0001469c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000146a0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000146a4 BEQ
        if S.R13 == S.R14 then S.pc = 0x14a70 else S.pc = 0x146a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14688] = 8

EsoDoom.AotBlocks[0x146a8] = function(S)
        -- 0x000146a8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000146ac LW
        S.R13 = S.mem[(S.R3 + (-612))] or 0
        -- 0x000146b0 ADDI
        S.R14 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x000146b4 SW
        S.mem[(S.R3 + (-1032))] = S.R14
        -- 0x000146b8 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x000146bc BLT
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x149e0 else S.pc = 0x146c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x146a8] = 6

EsoDoom.AotBlocks[0x146c0] = function(S)
        -- 0x000146c0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000146c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000146c8 SW
        S.mem[(S.R3 + (-1036))] = S.R10
        -- 0x000146cc SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x000146d0 LUI
        S.R10 = 0x64000
        -- 0x000146d4 ADDI
        S.R10 = BitAnd((S.R10 + (-216)), 0xFFFFFFFF)
        -- 0x000146d8 JAL
        S.R1 = 0x146dc
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x146c0] = 7

EsoDoom.AotBlocks[0x146c4] = function(S)
        -- 0x000146c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000146c8 SW
        S.mem[(S.R3 + (-1036))] = S.R10
        -- 0x000146cc SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x000146d0 LUI
        S.R10 = 0x64000
        -- 0x000146d4 ADDI
        S.R10 = BitAnd((S.R10 + (-216)), 0xFFFFFFFF)
        -- 0x000146d8 JAL
        S.R1 = 0x146dc
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x146c4] = 6

EsoDoom.AotBlocks[0x146d0] = function(S)
        -- 0x000146d0 LUI
        S.R10 = 0x64000
        -- 0x000146d4 ADDI
        S.R10 = BitAnd((S.R10 + (-216)), 0xFFFFFFFF)
        -- 0x000146d8 JAL
        S.R1 = 0x146dc
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x146d0] = 3

EsoDoom.AotBlocks[0x146dc] = function(S)
        -- 0x000146dc BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x146f4 else S.pc = 0x146e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x146dc] = 1

EsoDoom.AotBlocks[0x146e0] = function(S)
        -- 0x000146e0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000146e4 SW
        S.mem[(S.R3 + (-1032))] = S.R15
        -- 0x000146e8 SW
        S.mem[(S.R3 + (-1036))] = S.R15
        -- 0x000146ec SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x000146f0 SW
        S.mem[(S.R3 + (-840))] = S.R15
        -- 0x000146f4 LUI
        S.R10 = 0x64000
        -- 0x000146f8 ADDI
        S.R10 = BitAnd((S.R10 + (1856)), 0xFFFFFFFF)
        -- 0x000146fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014700 JAL
        S.R1 = 0x14704
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x146e0] = 9

EsoDoom.AotBlocks[0x146f4] = function(S)
        -- 0x000146f4 LUI
        S.R10 = 0x64000
        -- 0x000146f8 ADDI
        S.R10 = BitAnd((S.R10 + (1856)), 0xFFFFFFFF)
        -- 0x000146fc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014700 JAL
        S.R1 = 0x14704
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x146f4] = 4

EsoDoom.AotBlocks[0x14704] = function(S)
        -- 0x00014704 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1498c else S.pc = 0x14708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14704] = 1

EsoDoom.AotBlocks[0x14708] = function(S)
        -- 0x00014708 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001470c LUI
        S.R10 = 0x64000
        -- 0x00014710 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00014714 SW
        S.mem[(S.R3 + (-1044))] = S.R15
        -- 0x00014718 JAL
        S.R1 = 0x1471c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14708] = 5

EsoDoom.AotBlocks[0x1470c] = function(S)
        -- 0x0001470c LUI
        S.R10 = 0x64000
        -- 0x00014710 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00014714 SW
        S.mem[(S.R3 + (-1044))] = S.R15
        -- 0x00014718 JAL
        S.R1 = 0x1471c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1470c] = 4

EsoDoom.AotBlocks[0x1471c] = function(S)
        -- 0x0001471c JAL
        S.R1 = 0x14720
        S.pc = 0x1f198
        return
end
EsoDoom.AotBlockInsnCounts[0x1471c] = 1

EsoDoom.AotBlocks[0x14720] = function(S)
        -- 0x00014720 LUI
        S.R10 = 0x64000
        -- 0x00014724 ADDI
        S.R10 = BitAnd((S.R10 + (1904)), 0xFFFFFFFF)
        -- 0x00014728 JAL
        S.R1 = 0x1472c
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x14720] = 3

EsoDoom.AotBlocks[0x1472c] = function(S)
        -- 0x0001472c JAL
        S.R1 = 0x14730
        S.pc = 0x3cb0c
        return
end
EsoDoom.AotBlockInsnCounts[0x1472c] = 1

EsoDoom.AotBlocks[0x14730] = function(S)
        -- 0x00014730 LUI
        S.R10 = 0x64000
        -- 0x00014734 ADDI
        S.R10 = BitAnd((S.R10 + (1940)), 0xFFFFFFFF)
        -- 0x00014738 JAL
        S.R1 = 0x1473c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14730] = 3

EsoDoom.AotBlocks[0x1473c] = function(S)
        -- 0x0001473c JAL
        S.R1 = 0x14740
        S.pc = 0x34fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x1473c] = 1

EsoDoom.AotBlocks[0x14740] = function(S)
        -- 0x00014740 LUI
        S.R10 = 0x64000
        -- 0x00014744 ADDI
        S.R10 = BitAnd((S.R10 + (1972)), 0xFFFFFFFF)
        -- 0x00014748 JAL
        S.R1 = 0x1474c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x14740] = 3

EsoDoom.AotBlocks[0x1474c] = function(S)
        -- 0x0001474c JAL
        S.R1 = 0x14750
        S.pc = 0x14f20
        return
end
EsoDoom.AotBlockInsnCounts[0x1474c] = 1

EsoDoom.AotBlocks[0x14750] = function(S)
        -- 0x00014750 LW
        S.R15 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014754 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014758 BEQ
        if S.R15 == S.R14 then S.pc = 0x14a84 else S.pc = 0x1475c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14750] = 3

EsoDoom.AotBlocks[0x1475c] = function(S)
        -- 0x0001475c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00014760 BEQ
        if S.R15 == S.R14 then S.pc = 0x14aa4 else S.pc = 0x14764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1475c] = 2

EsoDoom.AotBlocks[0x14764] = function(S)
        -- 0x00014764 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014768 BEQ
        if S.R15 == S.R14 then S.pc = 0x14abc else S.pc = 0x1476c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14764] = 2

EsoDoom.AotBlocks[0x1476c] = function(S)
        -- 0x0001476c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014770 BEQ
        if S.R15 == S.R14 then S.pc = 0x14ac8 else S.pc = 0x14774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1476c] = 2

EsoDoom.AotBlocks[0x14774] = function(S)
        -- 0x00014774 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00014778 BEQ
        if S.R15 == S.R14 then S.pc = 0x14ad4 else S.pc = 0x1477c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14774] = 2

EsoDoom.AotBlocks[0x1477c] = function(S)
        -- 0x0001477c ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00014780 BEQ
        if S.R15 == S.R14 then S.pc = 0x14ae0 else S.pc = 0x14784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1477c] = 2

EsoDoom.AotBlocks[0x14784] = function(S)
        -- 0x00014784 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00014788 BEQ
        if S.R15 == S.R14 then S.pc = 0x14afc else S.pc = 0x1478c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14784] = 2

EsoDoom.AotBlocks[0x1478c] = function(S)
        -- 0x0001478c ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00014790 BEQ
        if S.R15 == S.R14 then S.pc = 0x14b08 else S.pc = 0x14794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1478c] = 2

EsoDoom.AotBlocks[0x14794] = function(S)
        -- 0x00014794 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00014798 BEQ
        if S.R15 == S.R14 then S.pc = 0x14b14 else S.pc = 0x1479c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14794] = 2

EsoDoom.AotBlocks[0x1479c] = function(S)
        -- 0x0001479c LUI
        S.R10 = 0x64000
        -- 0x000147a0 ADDI
        S.R10 = BitAnd((S.R10 + (2020)), 0xFFFFFFFF)
        -- 0x000147a4 JAL
        S.R1 = 0x147a8
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1479c] = 3

EsoDoom.AotBlocks[0x147a8] = function(S)
        -- 0x000147a8 JAL
        S.R1 = 0x147ac
        S.pc = 0x1aa34
        return
end
EsoDoom.AotBlockInsnCounts[0x147a8] = 1

EsoDoom.AotBlocks[0x147ac] = function(S)
        -- 0x000147ac LUI
        S.R10 = 0x65000
        -- 0x000147b0 ADDI
        S.R10 = BitAnd((S.R10 + (-2036)), 0xFFFFFFFF)
        -- 0x000147b4 JAL
        S.R1 = 0x147b8
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x147ac] = 3

EsoDoom.AotBlocks[0x147b8] = function(S)
        -- 0x000147b8 JAL
        S.R1 = 0x147bc
        S.pc = 0x43920
        return
end
EsoDoom.AotBlockInsnCounts[0x147b8] = 1

EsoDoom.AotBlocks[0x147bc] = function(S)
        -- 0x000147bc LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000147c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000147c4 BEQ
        if S.R14 == S.R15 then S.pc = 0x149c4 else S.pc = 0x147c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x147bc] = 3

EsoDoom.AotBlocks[0x147c8] = function(S)
        -- 0x000147c8 LUI
        S.R10 = 0x65000
        -- 0x000147cc ADDI
        S.R10 = BitAnd((S.R10 + (-2000)), 0xFFFFFFFF)
        -- 0x000147d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000147d4 JAL
        S.R1 = 0x147d8
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x147c8] = 4

EsoDoom.AotBlocks[0x147d8] = function(S)
        -- 0x000147d8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1496c else S.pc = 0x147dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x147d8] = 1

EsoDoom.AotBlocks[0x147dc] = function(S)
        -- 0x000147dc LUI
        S.R10 = 0x65000
        -- 0x000147e0 ADDI
        S.R10 = BitAnd((S.R10 + (-1956)), 0xFFFFFFFF)
        -- 0x000147e4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000147e8 JAL
        S.R1 = 0x147ec
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x147dc] = 4

EsoDoom.AotBlocks[0x147ec] = function(S)
        -- 0x000147ec BNE
        if S.R10 ~= S.R0 then S.pc = 0x1493c else S.pc = 0x147f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x147ec] = 1

EsoDoom.AotBlocks[0x147f0] = function(S)
        -- 0x000147f0 LUI
        S.R10 = 0x65000
        -- 0x000147f4 ADDI
        S.R10 = BitAnd((S.R10 + (-1948)), 0xFFFFFFFF)
        -- 0x000147f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000147fc JAL
        S.R1 = 0x14800
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x147f0] = 4

EsoDoom.AotBlocks[0x14800] = function(S)
        -- 0x00014800 BNE
        if S.R10 ~= S.R0 then S.pc = 0x14924 else S.pc = 0x14804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14800] = 1

EsoDoom.AotBlocks[0x14804] = function(S)
        -- 0x00014804 LUI
        S.R10 = 0x65000
        -- 0x00014808 ADDI
        S.R10 = BitAnd((S.R10 + (-1936)), 0xFFFFFFFF)
        -- 0x0001480c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014810 JAL
        S.R1 = 0x14814
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x14804] = 4

EsoDoom.AotBlocks[0x14814] = function(S)
        -- 0x00014814 BNE
        if S.R10 ~= S.R0 then S.pc = 0x14a58 else S.pc = 0x14818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14814] = 1

EsoDoom.AotBlocks[0x14818] = function(S)
        -- 0x00014818 LW
        S.R10 = S.mem[(S.R3 + (-1044))] or 0
        -- 0x0001481c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1483c else S.pc = 0x14820 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14818] = 2

EsoDoom.AotBlocks[0x14820] = function(S)
        -- 0x00014820 JAL
        S.R1 = 0x14824
        S.pc = 0x2db8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14820] = 1

EsoDoom.AotBlocks[0x14824] = function(S)
        -- 0x00014824 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014828 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0001482c ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014830 JAL
        S.R1 = 0x14834
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x14824] = 4

EsoDoom.AotBlocks[0x14834] = function(S)
        -- 0x00014834 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014838 JAL
        S.R1 = 0x1483c
        S.pc = 0x18790
        return
end
EsoDoom.AotBlockInsnCounts[0x14834] = 2

EsoDoom.AotBlocks[0x1483c] = function(S)
        -- 0x0001483c LW
        S.R13 = S.mem[(S.R3 + (-708))] or 0
        -- 0x00014840 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014844 BEQ
        if S.R13 == S.R15 then S.pc = 0x14868 else S.pc = 0x14848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1483c] = 3

EsoDoom.AotBlocks[0x14848] = function(S)
        -- 0x00014848 LW
        S.R15 = S.mem[(S.R3 + (-1040))] or 0
        -- 0x0001484c LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00014850 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00014854 BEQ
        if S.R15 == S.R0 then S.pc = 0x149f0 else S.pc = 0x14858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14848] = 4

EsoDoom.AotBlocks[0x14858] = function(S)
        -- 0x00014858 LW
        S.R12 = S.mem[(S.R3 + (-1036))] or 0
        -- 0x0001485c LW
        S.R11 = S.mem[(S.R3 + (-1032))] or 0
        -- 0x00014860 LW
        S.R10 = S.mem[(S.R3 + (-1028))] or 0
        -- 0x00014864 JAL
        S.R1 = 0x14868
        S.pc = 0x189c8
        return
end
EsoDoom.AotBlockInsnCounts[0x14858] = 4

EsoDoom.AotBlocks[0x14868] = function(S)
        -- 0x00014868 JAL
        S.R1 = 0x1486c
        S.pc = 0x13a04
        return
end
EsoDoom.AotBlockInsnCounts[0x14868] = 1

EsoDoom.AotBlocks[0x1486c] = function(S)
        -- 0x0001486c LW
        S.R1 = S.mem[(S.R2 + (300))] or 0
        -- 0x00014870 LW
        S.R8 = S.mem[(S.R2 + (296))] or 0
        -- 0x00014874 LW
        S.R9 = S.mem[(S.R2 + (292))] or 0
        -- 0x00014878 LW
        S.R18 = S.mem[(S.R2 + (288))] or 0
        -- 0x0001487c LW
        S.R19 = S.mem[(S.R2 + (284))] or 0
        -- 0x00014880 LW
        S.R20 = S.mem[(S.R2 + (280))] or 0
        -- 0x00014884 LW
        S.R21 = S.mem[(S.R2 + (276))] or 0
        -- 0x00014888 LW
        S.R22 = S.mem[(S.R2 + (272))] or 0
        -- 0x0001488c ADDI
        S.R2 = BitAnd((S.R2 + (304)), 0xFFFFFFFF)
        -- 0x00014890 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1486c] = 10

EsoDoom.AotBlocks[0x14894] = function(S)
        -- 0x00014894 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014898 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001489c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000148a0 LUI
        S.R15 = 0x6b000
        -- 0x000148a4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000148a8 ADDI
        S.R15 = BitAnd((S.R15 + (-880)), 0xFFFFFFFF)
        -- 0x000148ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000148b0 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x000148b4 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x000148b8 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000148bc BLTU
        if S.R14 < S.R15 then S.pc = 0x14468 else S.pc = 0x148c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14894] = 11

EsoDoom.AotBlocks[0x14898] = function(S)
        -- 0x00014898 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001489c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000148a0 LUI
        S.R15 = 0x6b000
        -- 0x000148a4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000148a8 ADDI
        S.R15 = BitAnd((S.R15 + (-880)), 0xFFFFFFFF)
        -- 0x000148ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000148b0 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x000148b4 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x000148b8 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000148bc BLTU
        if S.R14 < S.R15 then S.pc = 0x14468 else S.pc = 0x148c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14898] = 10

EsoDoom.AotBlocks[0x148b8] = function(S)
        -- 0x000148b8 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000148bc BLTU
        if S.R14 < S.R15 then S.pc = 0x14468 else S.pc = 0x148c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x148b8] = 2

EsoDoom.AotBlocks[0x148c0] = function(S)
        -- 0x000148c0 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000148c4 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000148c8 BEQ
        if S.R15 == S.R14 then S.pc = 0x14a4c else S.pc = 0x148cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x148c0] = 3

EsoDoom.AotBlocks[0x148c4] = function(S)
        -- 0x000148c4 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000148c8 BEQ
        if S.R15 == S.R14 then S.pc = 0x14a4c else S.pc = 0x148cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x148c4] = 2

EsoDoom.AotBlocks[0x148cc] = function(S)
        -- 0x000148cc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000148d0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x14470 else S.pc = 0x148d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x148cc] = 2

EsoDoom.AotBlocks[0x148d0] = function(S)
        -- 0x000148d0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x14470 else S.pc = 0x148d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x148d0] = 1

EsoDoom.AotBlocks[0x148d4] = function(S)
        -- 0x000148d4 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x000148d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000148dc ADDI
        S.R15 = BitAnd((S.R15 + (-2)), 0xFFFFFFFF)
        -- 0x000148e0 BLTU
        if S.R14 < S.R15 then S.pc = 0x14470 else S.pc = 0x148e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x148d4] = 4

EsoDoom.AotBlocks[0x148e4] = function(S)
        -- 0x000148e4 SW
        S.mem[(S.R3 + (-1156))] = S.R14
        -- 0x000148e8 JAL
        S.pc = 0x14470
        return
end
EsoDoom.AotBlockInsnCounts[0x148e4] = 2

EsoDoom.AotBlocks[0x148ec] = function(S)
        -- 0x000148ec LUI
        S.R10 = 0x64000
        -- 0x000148f0 ADDI
        S.R10 = BitAnd((S.R10 + (448)), 0xFFFFFFFF)
        -- 0x000148f4 JAL
        S.R1 = 0x148f8
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x148ec] = 3

EsoDoom.AotBlocks[0x148f8] = function(S)
        -- 0x000148f8 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1459c else S.pc = 0x148fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x148f8] = 1

EsoDoom.AotBlocks[0x148fc] = function(S)
        -- 0x000148fc LUI
        S.R10 = 0x64000
        -- 0x00014900 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x00014904 JAL
        S.R1 = 0x14908
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x148fc] = 3

EsoDoom.AotBlocks[0x14908] = function(S)
        -- 0x00014908 JAL
        S.R1 = 0x1490c
        S.pc = 0x1ba48
        return
end
EsoDoom.AotBlockInsnCounts[0x14908] = 1

EsoDoom.AotBlocks[0x1490c] = function(S)
        -- 0x0001490c JAL
        S.pc = 0x1459c
        return
end
EsoDoom.AotBlockInsnCounts[0x1490c] = 1

EsoDoom.AotBlocks[0x14910] = function(S)
        -- 0x00014910 LUI
        S.R10 = 0x64000
        -- 0x00014914 ADDI
        S.R10 = BitAnd((S.R10 + (1544)), 0xFFFFFFFF)
        -- 0x00014918 JAL
        S.R1 = 0x1491c
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14910] = 3

EsoDoom.AotBlocks[0x1491c] = function(S)
        -- 0x0001491c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14574 else S.pc = 0x14920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1491c] = 1

EsoDoom.AotBlocks[0x14920] = function(S)
        -- 0x00014920 JAL
        S.pc = 0x14584
        return
end
EsoDoom.AotBlockInsnCounts[0x14920] = 1

EsoDoom.AotBlocks[0x14924] = function(S)
        -- 0x00014924 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014928 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001492c SW
        S.mem[(S.R3 + (-836))] = S.R14
        -- 0x00014930 JAL
        S.R1 = 0x14934
        S.pc = 0x190b4
        return
end
EsoDoom.AotBlockInsnCounts[0x14924] = 4

EsoDoom.AotBlocks[0x14934] = function(S)
        -- 0x00014934 JAL
        S.R1 = 0x14938
        S.pc = 0x13a04
        return
end
EsoDoom.AotBlockInsnCounts[0x14934] = 1

EsoDoom.AotBlocks[0x14938] = function(S)
        -- 0x00014938 JAL
        S.pc = 0x1486c
        return
end
EsoDoom.AotBlockInsnCounts[0x14938] = 1

EsoDoom.AotBlocks[0x1493c] = function(S)
        -- 0x0001493c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014940 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014944 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014948 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001494c JAL
        S.R1 = 0x14950
        S.pc = 0x18e04
        return
end
EsoDoom.AotBlockInsnCounts[0x1493c] = 5

EsoDoom.AotBlocks[0x14950] = function(S)
        -- 0x00014950 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014954 SW
        S.mem[(S.R3 + (-1040))] = S.R15
        -- 0x00014958 JAL
        S.pc = 0x147f0
        return
end
EsoDoom.AotBlockInsnCounts[0x14950] = 3

EsoDoom.AotBlocks[0x1495c] = function(S)
        -- 0x0001495c LUI
        S.R10 = 0x64000
        -- 0x00014960 ADDI
        S.R10 = BitAnd((S.R10 + (876)), 0xFFFFFFFF)
        -- 0x00014964 JAL
        S.R1 = 0x14968
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1495c] = 3

EsoDoom.AotBlocks[0x14968] = function(S)
        -- 0x00014968 JAL
        S.pc = 0x141b0
        return
end
EsoDoom.AotBlockInsnCounts[0x14968] = 1

EsoDoom.AotBlocks[0x1496c] = function(S)
        -- 0x0001496c LUI
        S.R10 = 0x42000
        -- 0x00014970 ADDI
        S.R10 = BitAnd((S.R10 + (-1292)), 0xFFFFFFFF)
        -- 0x00014974 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014978 JAL
        S.R1 = 0x1497c
        S.pc = 0x1b9a4
        return
end
EsoDoom.AotBlockInsnCounts[0x1496c] = 4

EsoDoom.AotBlocks[0x1497c] = function(S)
        -- 0x0001497c LUI
        S.R10 = 0x65000
        -- 0x00014980 ADDI
        S.R10 = BitAnd((S.R10 + (-1988)), 0xFFFFFFFF)
        -- 0x00014984 JAL
        S.R1 = 0x14988
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1497c] = 3

EsoDoom.AotBlocks[0x14988] = function(S)
        -- 0x00014988 JAL
        S.pc = 0x147dc
        return
end
EsoDoom.AotBlockInsnCounts[0x14988] = 1

EsoDoom.AotBlocks[0x1498c] = function(S)
        -- 0x0001498c LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014990 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014994 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014998 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001499c JAL
        S.R1 = 0x149a0
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x1498c] = 5

EsoDoom.AotBlocks[0x149a0] = function(S)
        -- 0x000149a0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000149a4 JAL
        S.pc = 0x1470c
        return
end
EsoDoom.AotBlockInsnCounts[0x149a0] = 2

EsoDoom.AotBlocks[0x149a8] = function(S)
        -- 0x000149a8 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000149ac SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000149b0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000149b4 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000149b8 JAL
        S.R1 = 0x149bc
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x149a8] = 5

EsoDoom.AotBlocks[0x149bc] = function(S)
        -- 0x000149bc SW
        S.mem[(S.R3 + (-732))] = S.R10
        -- 0x000149c0 JAL
        S.pc = 0x1465c
        return
end
EsoDoom.AotBlockInsnCounts[0x149bc] = 2

EsoDoom.AotBlocks[0x149c4] = function(S)
        -- 0x000149c4 LUI
        S.R10 = 0x65000
        -- 0x000149c8 ADDI
        S.R10 = BitAnd((S.R10 + (-2008)), 0xFFFFFFFF)
        -- 0x000149cc JAL
        S.R1 = 0x149d0
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x149c4] = 3

EsoDoom.AotBlocks[0x149d0] = function(S)
        -- 0x000149d0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x147c8 else S.pc = 0x149d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x149d0] = 1

EsoDoom.AotBlocks[0x149d4] = function(S)
        -- 0x000149d4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000149d8 SW
        S.mem[(S.R3 + (-1052))] = S.R14
        -- 0x000149dc JAL
        S.pc = 0x147c8
        return
end
EsoDoom.AotBlockInsnCounts[0x149d4] = 3

EsoDoom.AotBlocks[0x149e0] = function(S)
        -- 0x000149e0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000149e4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000149e8 ADDI
        S.R10 = BitAnd((S.R10 + (-48)), 0xFFFFFFFF)
        -- 0x000149ec JAL
        S.pc = 0x146c4
        return
end
EsoDoom.AotBlockInsnCounts[0x149e0] = 4

EsoDoom.AotBlocks[0x149f0] = function(S)
        -- 0x000149f0 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x000149f4 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000149f8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000149fc SW
        S.mem[(S.R3 + (-1064))] = S.R12
        -- 0x00014a00 SW
        S.mem[(S.R3 + (-1048))] = S.R14
        -- 0x00014a04 JAL
        S.pc = 0x14868
        return
end
EsoDoom.AotBlockInsnCounts[0x149f0] = 6

EsoDoom.AotBlocks[0x14a08] = function(S)
        -- 0x00014a08 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00014a0c SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x00014a10 JAL
        S.pc = 0x14470
        return
end
EsoDoom.AotBlockInsnCounts[0x14a08] = 3

EsoDoom.AotBlocks[0x14a14] = function(S)
        -- 0x00014a14 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x00014a18 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014a1c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014a20 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014a24 JAL
        S.R1 = 0x14a28
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x14a14] = 5

EsoDoom.AotBlocks[0x14a28] = function(S)
        -- 0x00014a28 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00014a2c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14a7c else S.pc = 0x14a30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14a28] = 2

EsoDoom.AotBlocks[0x14a30] = function(S)
        -- 0x00014a30 ADDI
        S.R15 = BitAnd((S.R0 + (400)), 0xFFFFFFFF)
        -- 0x00014a34 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014a38 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x141d0 else S.pc = 0x14a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14a30] = 3

EsoDoom.AotBlocks[0x14a3c] = function(S)
        -- 0x00014a3c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00014a40 JAL
        S.pc = 0x141d0
        return
end
EsoDoom.AotBlockInsnCounts[0x14a3c] = 2

EsoDoom.AotBlocks[0x14a44] = function(S)
        -- 0x00014a44 SW
        S.mem[(S.R3 + (-1780))] = S.R13
        -- 0x00014a48 JAL
        S.pc = 0x14470
        return
end
EsoDoom.AotBlockInsnCounts[0x14a44] = 2

EsoDoom.AotBlocks[0x14a4c] = function(S)
        -- 0x00014a4c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014a50 SW
        S.mem[(S.R3 + (-1776))] = S.R15
        -- 0x00014a54 JAL
        S.pc = 0x14470
        return
end
EsoDoom.AotBlockInsnCounts[0x14a4c] = 3

EsoDoom.AotBlocks[0x14a58] = function(S)
        -- 0x00014a58 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00014a5c JAL
        S.R1 = 0x14a60
        S.pc = 0x1933c
        return
end
EsoDoom.AotBlockInsnCounts[0x14a58] = 2

EsoDoom.AotBlocks[0x14a60] = function(S)
        -- 0x00014a60 JAL
        S.R1 = 0x14a64
        S.pc = 0x13a04
        return
end
EsoDoom.AotBlockInsnCounts[0x14a60] = 1

EsoDoom.AotBlocks[0x14a64] = function(S)
        -- 0x00014a64 JAL
        S.pc = 0x1486c
        return
end
EsoDoom.AotBlockInsnCounts[0x14a64] = 1

EsoDoom.AotBlocks[0x14a68] = function(S)
        -- 0x00014a68 SW
        S.mem[(S.R3 + (-1780))] = S.R14
        -- 0x00014a6c JAL
        S.pc = 0x148c4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a68] = 2

EsoDoom.AotBlocks[0x14a70] = function(S)
        -- 0x00014a70 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00014a74 JAL
        S.R1 = 0x14a78
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x14a70] = 2

EsoDoom.AotBlocks[0x14a78] = function(S)
        -- 0x00014a78 JAL
        S.pc = 0x146c4
        return
end
EsoDoom.AotBlockInsnCounts[0x14a78] = 1

EsoDoom.AotBlocks[0x14a7c] = function(S)
        -- 0x00014a7c ADDI
        S.R8 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00014a80 JAL
        S.pc = 0x141d0
        return
end
EsoDoom.AotBlockInsnCounts[0x14a7c] = 2

EsoDoom.AotBlocks[0x14a84] = function(S)
        -- 0x00014a84 LUI
        S.R11 = 0x64000
        -- 0x00014a88 ADDI
        S.R11 = BitAnd((S.R11 + (592)), 0xFFFFFFFF)
        -- 0x00014a8c LUI
        S.R10 = 0x64000
        -- 0x00014a90 ADDI
        S.R10 = BitAnd((S.R10 + (692)), 0xFFFFFFFF)
        -- 0x00014a94 JAL
        S.R1 = 0x14a98
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x14a84] = 5

EsoDoom.AotBlocks[0x14a8c] = function(S)
        -- 0x00014a8c LUI
        S.R10 = 0x64000
        -- 0x00014a90 ADDI
        S.R10 = BitAnd((S.R10 + (692)), 0xFFFFFFFF)
        -- 0x00014a94 JAL
        S.R1 = 0x14a98
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x14a8c] = 3

EsoDoom.AotBlocks[0x14a98] = function(S)
        -- 0x00014a98 JAL
        S.pc = 0x1479c
        return
end
EsoDoom.AotBlockInsnCounts[0x14a98] = 1

EsoDoom.AotBlocks[0x14a9c] = function(S)
        -- 0x00014a9c ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00014aa0 JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14a9c] = 2

EsoDoom.AotBlocks[0x14aa4] = function(S)
        -- 0x00014aa4 LUI
        S.R11 = 0x64000
        -- 0x00014aa8 ADDI
        S.R11 = BitAnd((S.R11 + (604)), 0xFFFFFFFF)
        -- 0x00014aac JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14aa4] = 3

EsoDoom.AotBlocks[0x14ab0] = function(S)
        -- 0x00014ab0 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00014ab4 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x00014ab8 JAL
        S.pc = 0x14470
        return
end
EsoDoom.AotBlockInsnCounts[0x14ab0] = 3

EsoDoom.AotBlocks[0x14abc] = function(S)
        -- 0x00014abc LUI
        S.R11 = 0x64000
        -- 0x00014ac0 ADDI
        S.R11 = BitAnd((S.R11 + (620)), 0xFFFFFFFF)
        -- 0x00014ac4 JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14abc] = 3

EsoDoom.AotBlocks[0x14ac8] = function(S)
        -- 0x00014ac8 LUI
        S.R11 = 0x64000
        -- 0x00014acc ADDI
        S.R11 = BitAnd((S.R11 + (632)), 0xFFFFFFFF)
        -- 0x00014ad0 JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14ac8] = 3

EsoDoom.AotBlocks[0x14ad4] = function(S)
        -- 0x00014ad4 LUI
        S.R11 = 0x64000
        -- 0x00014ad8 ADDI
        S.R11 = BitAnd((S.R11 + (-460)), 0xFFFFFFFF)
        -- 0x00014adc JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14ad4] = 3

EsoDoom.AotBlocks[0x14ae0] = function(S)
        -- 0x00014ae0 LUI
        S.R11 = 0x64000
        -- 0x00014ae4 ADDI
        S.R11 = BitAnd((S.R11 + (644)), 0xFFFFFFFF)
        -- 0x00014ae8 JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14ae0] = 3

EsoDoom.AotBlocks[0x14aec] = function(S)
        -- 0x00014aec BEQ
        if S.R14 == S.R11 then S.pc = 0x14a44 else S.pc = 0x14af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14aec] = 1

EsoDoom.AotBlocks[0x14af0] = function(S)
        -- 0x00014af0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00014af4 SW
        S.mem[(S.R3 + (-1780))] = S.R15
        -- 0x00014af8 JAL
        S.pc = 0x14470
        return
end
EsoDoom.AotBlockInsnCounts[0x14af0] = 3

EsoDoom.AotBlocks[0x14afc] = function(S)
        -- 0x00014afc LUI
        S.R11 = 0x64000
        -- 0x00014b00 ADDI
        S.R11 = BitAnd((S.R11 + (660)), 0xFFFFFFFF)
        -- 0x00014b04 JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14afc] = 3

EsoDoom.AotBlocks[0x14b00] = function(S)
        -- 0x00014b00 ADDI
        S.R11 = BitAnd((S.R11 + (660)), 0xFFFFFFFF)
        -- 0x00014b04 JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14b00] = 2

EsoDoom.AotBlocks[0x14b08] = function(S)
        -- 0x00014b08 LUI
        S.R11 = 0x64000
        -- 0x00014b0c ADDI
        S.R11 = BitAnd((S.R11 + (672)), 0xFFFFFFFF)
        -- 0x00014b10 JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14b08] = 3

EsoDoom.AotBlocks[0x14b14] = function(S)
        -- 0x00014b14 LUI
        S.R11 = 0x64000
        -- 0x00014b18 ADDI
        S.R11 = BitAnd((S.R11 + (-484)), 0xFFFFFFFF)
        -- 0x00014b1c JAL
        S.pc = 0x14a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x14b14] = 3

EsoDoom.AotBlocks[0x14b20] = function(S)
        -- 0x00014b20 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00014b24 JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14b20] = 2

EsoDoom.AotBlocks[0x14b28] = function(S)
        -- 0x00014b28 ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00014b2c JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14b28] = 2

EsoDoom.AotBlocks[0x14b30] = function(S)
        -- 0x00014b30 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014b34 JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14b30] = 2

EsoDoom.AotBlocks[0x14b38] = function(S)
        -- 0x00014b38 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00014b3c JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14b38] = 2

EsoDoom.AotBlocks[0x14b40] = function(S)
        -- 0x00014b40 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00014b44 JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14b40] = 2

EsoDoom.AotBlocks[0x14b48] = function(S)
        -- 0x00014b48 ADDI
        S.R10 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00014b4c JAL
        S.pc = 0x14898
        return
end
EsoDoom.AotBlockInsnCounts[0x14b48] = 2

EsoDoom.AotBlocks[0x14b50] = function(S)
        -- 0x00014b50 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014b54 JAL
        S.pc = 0x148cc
        return
end
EsoDoom.AotBlockInsnCounts[0x14b50] = 2

EsoDoom.AotBlocks[0x14b58] = function(S)
        -- 0x00014b58 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00014b5c BLTU
        if S.R15 < S.R10 then S.pc = 0x14b78 else S.pc = 0x14b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b58] = 2

EsoDoom.AotBlocks[0x14b60] = function(S)
        -- 0x00014b60 LUI
        S.R15 = 0x6b000
        -- 0x00014b64 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00014b68 ADDI
        S.R15 = BitAnd((S.R15 + (-576)), 0xFFFFFFFF)
        -- 0x00014b6c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00014b70 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014b74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b60] = 6

EsoDoom.AotBlocks[0x14b78] = function(S)
        -- 0x00014b78 LUI
        S.R10 = 0x65000
        -- 0x00014b7c ADDI
        S.R10 = BitAnd((S.R10 + (-1924)), 0xFFFFFFFF)
        -- 0x00014b80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b78] = 3

EsoDoom.AotBlocks[0x14b84] = function(S)
        -- 0x00014b84 LW
        S.R15 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014b88 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00014b8c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00014b90 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014b94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x14c44 else S.pc = 0x14b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b84] = 5

EsoDoom.AotBlocks[0x14b98] = function(S)
        -- 0x00014b98 LUI
        S.R15 = 0x498000
        -- 0x00014b9c ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014ba0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00014ba4 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00014ba8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14c5c else S.pc = 0x14bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x14b98] = 5

EsoDoom.AotBlocks[0x14bac] = function(S)
        -- 0x00014bac LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00014bb0 BEQ
        if S.R14 == S.R0 then S.pc = 0x14bbc else S.pc = 0x14bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bac] = 2

EsoDoom.AotBlocks[0x14bb4] = function(S)
        -- 0x00014bb4 LW
        S.R14 = S.mem[(S.R17 + (4))] or 0
        -- 0x00014bb8 BEQ
        if S.R14 == S.R0 then S.pc = 0x14d70 else S.pc = 0x14bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bb4] = 2

EsoDoom.AotBlocks[0x14bbc] = function(S)
        -- 0x00014bbc LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00014bc0 BEQ
        if S.R14 == S.R0 then S.pc = 0x14cec else S.pc = 0x14bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bbc] = 2

EsoDoom.AotBlocks[0x14bc4] = function(S)
        -- 0x00014bc4 LW
        S.R14 = S.mem[(S.R17 + (8))] or 0
        -- 0x00014bc8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14cec else S.pc = 0x14bcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bc4] = 2

EsoDoom.AotBlocks[0x14bcc] = function(S)
        -- 0x00014bcc LUI
        S.R14 = 0x497000
        -- 0x00014bd0 LUI
        S.R11 = 0x65000
        -- 0x00014bd4 ADDI
        S.R11 = BitAnd((S.R11 + (-1884)), 0xFFFFFFFF)
        -- 0x00014bd8 ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014bdc ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014be0 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00014be4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014be8 JAL
        S.R1 = 0x14bec
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x14bcc] = 8

EsoDoom.AotBlocks[0x14bec] = function(S)
        -- 0x00014bec LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014bf0 LUI
        S.R14 = 0x497000
        -- 0x00014bf4 ADDI
        S.R14 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014bf8 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014bfc SLLI
        S.R11 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00014c00 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00014c04 LUI
        S.R12 = 0x498000
        -- 0x00014c08 SLLI
        S.R11 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00014c0c ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x00014c10 LUI
        S.R15 = 0x498000
        -- 0x00014c14 LW
        S.R6 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014c18 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x00014c1c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014c20 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014c24 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00014c28 SB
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
        -- 0x00014c2c SW
        S.mem[(S.R12 + (224))] = S.R14
        -- 0x00014c30 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014c34 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014c38 BNE
        if S.R6 ~= S.R0 then S.pc = 0x14e1c else S.pc = 0x14c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bec] = 20

EsoDoom.AotBlocks[0x14bf4] = function(S)
        -- 0x00014bf4 ADDI
        S.R14 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014bf8 LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014bfc SLLI
        S.R11 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00014c00 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00014c04 LUI
        S.R12 = 0x498000
        -- 0x00014c08 SLLI
        S.R11 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00014c0c ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x00014c10 LUI
        S.R15 = 0x498000
        -- 0x00014c14 LW
        S.R6 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014c18 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x00014c1c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014c20 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014c24 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00014c28 SB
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
        -- 0x00014c2c SW
        S.mem[(S.R12 + (224))] = S.R14
        -- 0x00014c30 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014c34 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014c38 BNE
        if S.R6 ~= S.R0 then S.pc = 0x14e1c else S.pc = 0x14c3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x14bf4] = 18

EsoDoom.AotBlocks[0x14c3c] = function(S)
        -- 0x00014c3c LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014c40 BEQ
        if S.R14 == S.R0 then S.pc = 0x14cec else S.pc = 0x14c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c3c] = 2

EsoDoom.AotBlocks[0x14c44] = function(S)
        -- 0x00014c44 LW
        S.R15 = S.mem[(S.R3 + (-1048))] or 0
        -- 0x00014c48 SW
        S.mem[(S.R3 + (-1000))] = S.R16
        -- 0x00014c4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x14cdc else S.pc = 0x14c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c44] = 3

EsoDoom.AotBlocks[0x14c4c] = function(S)
        -- 0x00014c4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x14cdc else S.pc = 0x14c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c4c] = 1

EsoDoom.AotBlocks[0x14c50] = function(S)
        -- 0x00014c50 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00014c54 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00014c58 JAL
        S.pc = 0x196c4
        return
end
EsoDoom.AotBlockInsnCounts[0x14c50] = 3

EsoDoom.AotBlocks[0x14c5c] = function(S)
        -- 0x00014c5c LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x00014c60 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14bac else S.pc = 0x14c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c5c] = 2

EsoDoom.AotBlocks[0x14c64] = function(S)
        -- 0x00014c64 LUI
        S.R6 = 0x497000
        -- 0x00014c68 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00014c6c LUI
        S.R11 = 0x65000
        -- 0x00014c70 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00014c74 ADDI
        S.R11 = BitAnd((S.R11 + (-1884)), 0xFFFFFFFF)
        -- 0x00014c78 ADDI
        S.R10 = BitAnd((S.R6 + (1460)), 0xFFFFFFFF)
        -- 0x00014c7c ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014c80 JAL
        S.R1 = 0x14c84
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x14c64] = 8

EsoDoom.AotBlocks[0x14c84] = function(S)
        -- 0x00014c84 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014c88 LUI
        S.R14 = 0x498000
        -- 0x00014c8c SLLI
        S.R12 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00014c90 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014c94 SLLI
        S.R12 = BitAnd((S.R12 * 32), 0xFFFFFFFF)
        -- 0x00014c98 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00014c9c LUI
        S.R6 = 0x497000
        -- 0x00014ca0 LUI
        S.R15 = 0x498000
        -- 0x00014ca4 LW
        S.R11 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014ca8 ADDI
        S.R6 = BitAnd((S.R6 + (1460)), 0xFFFFFFFF)
        -- 0x00014cac ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00014cb0 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014cb4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00014cb8 SW
        S.mem[(S.R14 + (224))] = S.R6
        -- 0x00014cbc LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014cc0 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014cc4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x14dec else S.pc = 0x14cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14c84] = 17

EsoDoom.AotBlocks[0x14cc8] = function(S)
        -- 0x00014cc8 LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014ccc BEQ
        if S.R14 == S.R0 then S.pc = 0x14bac else S.pc = 0x14cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14cc8] = 2

EsoDoom.AotBlocks[0x14cd0] = function(S)
        -- 0x00014cd0 LW
        S.R15 = S.mem[(S.R3 + (-1048))] or 0
        -- 0x00014cd4 SW
        S.mem[(S.R3 + (-1000))] = S.R16
        -- 0x00014cd8 BEQ
        if S.R15 == S.R0 then S.pc = 0x14c50 else S.pc = 0x14cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x14cd0] = 3

EsoDoom.AotBlocks[0x14cdc] = function(S)
        -- 0x00014cdc JAL
        S.R1 = 0x14ce0
        S.pc = 0x13b10
        return
end
EsoDoom.AotBlockInsnCounts[0x14cdc] = 1

EsoDoom.AotBlocks[0x14ce0] = function(S)
        -- 0x00014ce0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00014ce4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00014ce8 JAL
        S.pc = 0x196c4
        return
end
EsoDoom.AotBlockInsnCounts[0x14ce0] = 3

EsoDoom.AotBlocks[0x14cec] = function(S)
        -- 0x00014cec LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00014cf0 BEQ
        if S.R14 == S.R0 then S.pc = 0x14c44 else S.pc = 0x14cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14cec] = 2

EsoDoom.AotBlocks[0x14cf4] = function(S)
        -- 0x00014cf4 LW
        S.R14 = S.mem[(S.R17 + (12))] or 0
        -- 0x00014cf8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14c44 else S.pc = 0x14cfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x14cf4] = 2

EsoDoom.AotBlocks[0x14cfc] = function(S)
        -- 0x00014cfc LUI
        S.R14 = 0x497000
        -- 0x00014d00 LUI
        S.R11 = 0x65000
        -- 0x00014d04 ADDI
        S.R11 = BitAnd((S.R11 + (-1884)), 0xFFFFFFFF)
        -- 0x00014d08 ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014d0c ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014d10 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014d14 JAL
        S.R1 = 0x14d18
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x14cfc] = 7

EsoDoom.AotBlocks[0x14d00] = function(S)
        -- 0x00014d00 LUI
        S.R11 = 0x65000
        -- 0x00014d04 ADDI
        S.R11 = BitAnd((S.R11 + (-1884)), 0xFFFFFFFF)
        -- 0x00014d08 ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014d0c ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014d10 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014d14 JAL
        S.R1 = 0x14d18
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x14d00] = 6

EsoDoom.AotBlocks[0x14d18] = function(S)
        -- 0x00014d18 LUI
        S.R15 = 0x498000
        -- 0x00014d1c ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014d20 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00014d24 LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014d28 LUI
        S.R14 = 0x497000
        -- 0x00014d2c ADDI
        S.R15 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014d30 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014d34 SLLI
        S.R13 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00014d38 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00014d3c LUI
        S.R14 = 0x498000
        -- 0x00014d40 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00014d44 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00014d48 LW
        S.R11 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014d4c ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x00014d50 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00014d54 SB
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
        -- 0x00014d58 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00014d5c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014d60 BEQ
        if S.R11 == S.R0 then S.pc = 0x14c44 else S.pc = 0x14d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14d18] = 19

EsoDoom.AotBlocks[0x14d4c] = function(S)
        -- 0x00014d4c ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x00014d50 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00014d54 SB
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
        -- 0x00014d58 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00014d5c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014d60 BEQ
        if S.R11 == S.R0 then S.pc = 0x14c44 else S.pc = 0x14d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14d4c] = 6

EsoDoom.AotBlocks[0x14d64] = function(S)
        -- 0x00014d64 JAL
        S.R1 = 0x14d68
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x14d64] = 1

EsoDoom.AotBlocks[0x14d68] = function(S)
        -- 0x00014d68 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014d6c JAL
        S.pc = 0x14c44
        return
end
EsoDoom.AotBlockInsnCounts[0x14d68] = 2

EsoDoom.AotBlocks[0x14d70] = function(S)
        -- 0x00014d70 LUI
        S.R14 = 0x497000
        -- 0x00014d74 LUI
        S.R11 = 0x65000
        -- 0x00014d78 ADDI
        S.R11 = BitAnd((S.R11 + (-1884)), 0xFFFFFFFF)
        -- 0x00014d7c ADDI
        S.R10 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014d80 ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00014d84 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00014d88 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00014d8c JAL
        S.R1 = 0x14d90
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x14d70] = 8

EsoDoom.AotBlocks[0x14d90] = function(S)
        -- 0x00014d90 LW
        S.R12 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00014d94 LUI
        S.R14 = 0x497000
        -- 0x00014d98 ADDI
        S.R14 = BitAnd((S.R14 + (1460)), 0xFFFFFFFF)
        -- 0x00014d9c LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00014da0 SLLI
        S.R11 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00014da4 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00014da8 LUI
        S.R12 = 0x498000
        -- 0x00014dac SLLI
        S.R11 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00014db0 ADDI
        S.R12 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x00014db4 LUI
        S.R15 = 0x498000
        -- 0x00014db8 LW
        S.R6 = S.mem[(S.R3 + (-804))] or 0
        -- 0x00014dbc ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00014dc0 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00014dc4 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014dc8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00014dcc SB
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
        -- 0x00014dd0 SW
        S.mem[(S.R12 + (224))] = S.R14
        -- 0x00014dd4 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014dd8 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014ddc BNE
        if S.R6 ~= S.R0 then S.pc = 0x14e04 else S.pc = 0x14de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14d90] = 20

EsoDoom.AotBlocks[0x14de0] = function(S)
        -- 0x00014de0 LW
        S.R14 = S.mem[(S.R3 + (-816))] or 0
        -- 0x00014de4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x14c44 else S.pc = 0x14de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14de0] = 2

EsoDoom.AotBlocks[0x14de8] = function(S)
        -- 0x00014de8 JAL
        S.pc = 0x14bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x14de8] = 1

EsoDoom.AotBlocks[0x14dec] = function(S)
        -- 0x00014dec JAL
        S.R1 = 0x14df0
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x14dec] = 1

EsoDoom.AotBlocks[0x14df0] = function(S)
        -- 0x00014df0 LUI
        S.R15 = 0x498000
        -- 0x00014df4 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014df8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014dfc ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014e00 JAL
        S.pc = 0x14cc8
        return
end
EsoDoom.AotBlockInsnCounts[0x14df0] = 5

EsoDoom.AotBlocks[0x14e00] = function(S)
        -- 0x00014e00 JAL
        S.pc = 0x14cc8
        return
end
EsoDoom.AotBlockInsnCounts[0x14e00] = 1

EsoDoom.AotBlocks[0x14e04] = function(S)
        -- 0x00014e04 JAL
        S.R1 = 0x14e08
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x14e04] = 1

EsoDoom.AotBlocks[0x14e08] = function(S)
        -- 0x00014e08 LUI
        S.R15 = 0x498000
        -- 0x00014e0c LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014e10 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014e14 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014e18 JAL
        S.pc = 0x14de0
        return
end
EsoDoom.AotBlockInsnCounts[0x14e08] = 5

EsoDoom.AotBlocks[0x14e1c] = function(S)
        -- 0x00014e1c JAL
        S.R1 = 0x14e20
        S.pc = 0x19384
        return
end
EsoDoom.AotBlockInsnCounts[0x14e1c] = 1

EsoDoom.AotBlocks[0x14e20] = function(S)
        -- 0x00014e20 LUI
        S.R15 = 0x498000
        -- 0x00014e24 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00014e28 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00014e2c ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00014e30 JAL
        S.pc = 0x14c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x14e20] = 5

EsoDoom.AotBlocks[0x14e34] = function(S)
        -- 0x00014e34 LUI
        S.R10 = 0x65000
        -- 0x00014e38 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x00014e3c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00014e40 ADDI
        S.R10 = BitAnd((S.R10 + (-1860)), 0xFFFFFFFF)
        -- 0x00014e44 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x00014e48 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00014e4c SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00014e50 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00014e54 JAL
        S.R1 = 0x14e58
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14e34] = 9

EsoDoom.AotBlocks[0x14e58] = function(S)
        -- 0x00014e58 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14e6c else S.pc = 0x14e5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e58] = 1

EsoDoom.AotBlocks[0x14e5c] = function(S)
        -- 0x00014e5c LUI
        S.R13 = 0x40000000
        -- 0x00014e60 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014e64 SW
        S.mem[(S.R3 + (224))] = S.R13
        -- 0x00014e68 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00014e6c LUI
        S.R10 = 0x65000
        -- 0x00014e70 ADDI
        S.R10 = BitAnd((S.R10 + (-1852)), 0xFFFFFFFF)
        -- 0x00014e74 JAL
        S.R1 = 0x14e78
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14e5c] = 7

EsoDoom.AotBlocks[0x14e6c] = function(S)
        -- 0x00014e6c LUI
        S.R10 = 0x65000
        -- 0x00014e70 ADDI
        S.R10 = BitAnd((S.R10 + (-1852)), 0xFFFFFFFF)
        -- 0x00014e74 JAL
        S.R1 = 0x14e78
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14e6c] = 3

EsoDoom.AotBlocks[0x14e78] = function(S)
        -- 0x00014e78 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14e8c else S.pc = 0x14e7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14e78] = 1

EsoDoom.AotBlocks[0x14e7c] = function(S)
        -- 0x00014e7c LUI
        S.R13 = 0xc0000000
        -- 0x00014e80 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014e84 SW
        S.mem[(S.R3 + (224))] = S.R13
        -- 0x00014e88 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00014e8c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014e90 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00014e94 LUI
        S.R10 = 0x65000
        -- 0x00014e98 ADDI
        S.R10 = BitAnd((S.R10 + (-1956)), 0xFFFFFFFF)
        -- 0x00014e9c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00014ea0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00014ea4 JAL
        S.R1 = 0x14ea8
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14e7c] = 11

EsoDoom.AotBlocks[0x14e8c] = function(S)
        -- 0x00014e8c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00014e90 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00014e94 LUI
        S.R10 = 0x65000
        -- 0x00014e98 ADDI
        S.R10 = BitAnd((S.R10 + (-1956)), 0xFFFFFFFF)
        -- 0x00014e9c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00014ea0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00014ea4 JAL
        S.R1 = 0x14ea8
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14e8c] = 7

EsoDoom.AotBlocks[0x14ea8] = function(S)
        -- 0x00014ea8 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x14f0c else S.pc = 0x14eac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ea8] = 1

EsoDoom.AotBlocks[0x14eac] = function(S)
        -- 0x00014eac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014eb0 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00014eb4 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00014eb8 JAL
        S.R1 = 0x14ebc
        S.pc = 0x49d6c
        return
end
EsoDoom.AotBlockInsnCounts[0x14eac] = 4

EsoDoom.AotBlocks[0x14eb0] = function(S)
        -- 0x00014eb0 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00014eb4 ADDI
        S.R10 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00014eb8 JAL
        S.R1 = 0x14ebc
        S.pc = 0x49d6c
        return
end
EsoDoom.AotBlockInsnCounts[0x14eb0] = 3

EsoDoom.AotBlocks[0x14ebc] = function(S)
        -- 0x00014ebc LUI
        S.R10 = 0x64000
        -- 0x00014ec0 ADDI
        S.R10 = BitAnd((S.R10 + (436)), 0xFFFFFFFF)
        -- 0x00014ec4 JAL
        S.R1 = 0x14ec8
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x14ebc] = 3

EsoDoom.AotBlocks[0x14ec8] = function(S)
        -- 0x00014ec8 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x00014ecc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00014ed0 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00014ed4 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00014ed8 JAL
        S.R1 = 0x14edc
        S.pc = 0x12ce0
        return
end
EsoDoom.AotBlockInsnCounts[0x14ec8] = 5

EsoDoom.AotBlocks[0x14edc] = function(S)
        -- 0x00014edc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00014ee0 LUI
        S.R10 = 0x65000
        -- 0x00014ee4 ADDI
        S.R10 = BitAnd((S.R10 + (-1832)), 0xFFFFFFFF)
        -- 0x00014ee8 SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x00014eec JAL
        S.R1 = 0x14ef0
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14edc] = 5

EsoDoom.AotBlocks[0x14ef0] = function(S)
        -- 0x00014ef0 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x14efc else S.pc = 0x14ef4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ef0] = 1

EsoDoom.AotBlocks[0x14ef4] = function(S)
        -- 0x00014ef4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014ef8 SW
        S.mem[(S.R3 + (-772))] = S.R15
        -- 0x00014efc LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x00014f00 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00014f04 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00014f08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14ef4] = 6

EsoDoom.AotBlocks[0x14efc] = function(S)
        -- 0x00014efc LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x00014f00 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00014f04 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00014f08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14efc] = 4

EsoDoom.AotBlocks[0x14f00] = function(S)
        -- 0x00014f00 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00014f04 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x00014f08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14f00] = 3

EsoDoom.AotBlocks[0x14f0c] = function(S)
        -- 0x00014f0c LUI
        S.R10 = 0x65000
        -- 0x00014f10 ADDI
        S.R10 = BitAnd((S.R10 + (-1844)), 0xFFFFFFFF)
        -- 0x00014f14 JAL
        S.R1 = 0x14f18
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14f0c] = 3

EsoDoom.AotBlocks[0x14f18] = function(S)
        -- 0x00014f18 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00014f1c JAL
        S.pc = 0x14eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x14f18] = 2

EsoDoom.AotBlocks[0x14f20] = function(S)
        -- 0x00014f20 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00014f24 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x00014f28 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x00014f2c SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x00014f30 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x00014f34 SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x00014f38 SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x00014f3c SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x00014f40 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x00014f44 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x00014f48 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x00014f4c SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x00014f50 BEQ
        if S.R15 == S.R0 then S.pc = 0x14f5c else S.pc = 0x14f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14f20] = 13

EsoDoom.AotBlocks[0x14f54] = function(S)
        -- 0x00014f54 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00014f58 SW
        S.mem[(S.R3 + (-1040))] = S.R14
        -- 0x00014f5c LUI
        S.R10 = 0x484000
        -- 0x00014f60 ADDI
        S.R10 = BitAnd((S.R10 + (804)), 0xFFFFFFFF)
        -- 0x00014f64 JAL
        S.R1 = 0x14f68
        S.pc = 0x133b0
        return
end
EsoDoom.AotBlockInsnCounts[0x14f54] = 5

EsoDoom.AotBlocks[0x14f5c] = function(S)
        -- 0x00014f5c LUI
        S.R10 = 0x484000
        -- 0x00014f60 ADDI
        S.R10 = BitAnd((S.R10 + (804)), 0xFFFFFFFF)
        -- 0x00014f64 JAL
        S.R1 = 0x14f68
        S.pc = 0x133b0
        return
end
EsoDoom.AotBlockInsnCounts[0x14f5c] = 3

EsoDoom.AotBlocks[0x14f68] = function(S)
        -- 0x00014f68 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00014f6c LW
        S.R12 = S.mem[(S.R3 + (-1032))] or 0
        -- 0x00014f70 LW
        S.R13 = S.mem[(S.R3 + (-1036))] or 0
        -- 0x00014f74 LW
        S.R14 = S.mem[(S.R3 + (-1028))] or 0
        -- 0x00014f78 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x00014f7c LW
        S.R15 = S.mem[(S.R3 + (-1044))] or 0
        -- 0x00014f80 LW
        S.R11 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00014f84 SW
        S.mem[(S.R2 + (24))] = S.R12
        -- 0x00014f88 SW
        S.mem[(S.R2 + (40))] = S.R13
        -- 0x00014f8c LW
        S.R12 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x00014f90 LW
        S.R13 = S.mem[(S.R3 + (-1024))] or 0
        -- 0x00014f94 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00014f98 SW
        S.mem[(S.R2 + (64))] = S.R15
        -- 0x00014f9c LW
        S.R14 = S.mem[(S.R3 + (-1020))] or 0
        -- 0x00014fa0 LW
        S.R15 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00014fa4 LUI
        S.R10 = 0x65000
        -- 0x00014fa8 ADDI
        S.R10 = BitAnd((S.R10 + (-1956)), 0xFFFFFFFF)
        -- 0x00014fac SW
        S.mem[(S.R2 + (48))] = S.R11
        -- 0x00014fb0 SW
        S.mem[(S.R2 + (28))] = S.R12
        -- 0x00014fb4 SW
        S.mem[(S.R2 + (32))] = S.R13
        -- 0x00014fb8 SW
        S.mem[(S.R2 + (36))] = S.R14
        -- 0x00014fbc SW
        S.mem[(S.R2 + (60))] = S.R15
        -- 0x00014fc0 JAL
        S.R1 = 0x14fc4
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x14f68] = 23

EsoDoom.AotBlocks[0x14fc4] = function(S)
        -- 0x00014fc4 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15104 else S.pc = 0x14fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x14fc4] = 1

EsoDoom.AotBlocks[0x14fc8] = function(S)
        -- 0x00014fc8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014fcc SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x00014fd0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014fd4 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00014fd8 JAL
        S.R1 = 0x14fdc
        S.pc = 0x12cb4
        return
end
EsoDoom.AotBlockInsnCounts[0x14fc8] = 5

EsoDoom.AotBlocks[0x14fcc] = function(S)
        -- 0x00014fcc SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x00014fd0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00014fd4 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x00014fd8 JAL
        S.R1 = 0x14fdc
        S.pc = 0x12cb4
        return
end
EsoDoom.AotBlockInsnCounts[0x14fcc] = 4

EsoDoom.AotBlocks[0x14fdc] = function(S)
        -- 0x00014fdc LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00014fe0 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00014fe4 LW
        S.R12 = S.mem[(S.R2 + (20))] or 0
        -- 0x00014fe8 SW
        S.mem[(S.R3 + (-1016))] = S.R15
        -- 0x00014fec LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00014ff0 SW
        S.mem[(S.R3 + (-1044))] = S.R14
        -- 0x00014ff4 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x00014ff8 SW
        S.mem[(S.R3 + (-1020))] = S.R15
        -- 0x00014ffc LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00015000 LW
        S.R13 = S.mem[(S.R2 + (40))] or 0
        -- 0x00015004 LW
        S.R11 = S.mem[(S.R2 + (44))] or 0
        -- 0x00015008 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0001500c SW
        S.mem[(S.R3 + (-1024))] = S.R14
        -- 0x00015010 SW
        S.mem[(S.R3 + (-732))] = S.R15
        -- 0x00015014 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015018 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001501c SW
        S.mem[(S.R3 + (-768))] = S.R12
        -- 0x00015020 SW
        S.mem[(S.R3 + (-1032))] = S.R14
        -- 0x00015024 SW
        S.mem[(S.R3 + (-1036))] = S.R13
        -- 0x00015028 SW
        S.mem[(S.R3 + (-1028))] = S.R11
        -- 0x0001502c SW
        S.mem[(S.R3 + (-812))] = S.R15
        -- 0x00015030 SW
        S.mem[(S.R3 + (-776))] = S.R10
        -- 0x00015034 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15118 else S.pc = 0x15038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x14fdc] = 23

EsoDoom.AotBlocks[0x15038] = function(S)
        -- 0x00015038 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0001503c LUI
        S.R15 = 0x498000
        -- 0x00015040 LUI
        S.R10 = 0x65000
        -- 0x00015044 SLTIU
        S.R28 = (S.R16 < 0x2) and 1 or 0
        -- 0x00015048 SLTIU
        S.R6 = (S.R16 < 0x3) and 1 or 0
        -- 0x0001504c SLTIU
        S.R17 = (S.R16 < 0x4) and 1 or 0
        -- 0x00015050 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00015054 SLTIU
        S.R28 = (S.R28 < 0x1) and 1 or 0
        -- 0x00015058 SLTU
        S.R16 = (S.R0 < S.R16) and 1 or 0
        -- 0x0001505c SLTIU
        S.R6 = (S.R6 < 0x1) and 1 or 0
        -- 0x00015060 SLTIU
        S.R17 = (S.R17 < 0x1) and 1 or 0
        -- 0x00015064 ADDI
        S.R10 = BitAnd((S.R10 + (-1712)), 0xFFFFFFFF)
        -- 0x00015068 SW
        S.mem[(S.R15 + (4))] = S.R28
        -- 0x0001506c SW
        S.mem[(S.R15 + (0))] = S.R16
        -- 0x00015070 SW
        S.mem[(S.R15 + (8))] = S.R6
        -- 0x00015074 SW
        S.mem[(S.R15 + (12))] = S.R17
        -- 0x00015078 JAL
        S.R1 = 0x1507c
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x15038] = 17

EsoDoom.AotBlocks[0x1507c] = function(S)
        -- 0x0001507c LW
        S.R11 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00015080 LW
        S.R13 = S.mem[(S.R2 + (72))] or 0
        -- 0x00015084 LUI
        S.R10 = 0x65000
        -- 0x00015088 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0001508c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00015090 ADDI
        S.R10 = BitAnd((S.R10 + (-1648)), 0xFFFFFFFF)
        -- 0x00015094 JAL
        S.R1 = 0x15098
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1507c] = 7

EsoDoom.AotBlocks[0x15098] = function(S)
        -- 0x00015098 LW
        S.R11 = S.mem[(S.R3 + (-732))] or 0
        -- 0x0001509c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x150d4 else S.pc = 0x150a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15098] = 2

EsoDoom.AotBlocks[0x150a0] = function(S)
        -- 0x000150a0 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x000150a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x150d4 else S.pc = 0x150a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150a0] = 2

EsoDoom.AotBlocks[0x150a8] = function(S)
        -- 0x000150a8 ADDI
        S.R15 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x000150ac BEQ
        if S.R11 == S.R15 then S.pc = 0x15150 else S.pc = 0x150b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150a8] = 2

EsoDoom.AotBlocks[0x150b0] = function(S)
        -- 0x000150b0 LUI
        S.R10 = 0x65000
        -- 0x000150b4 ADDI
        S.R10 = BitAnd((S.R10 + (-1564)), 0xFFFFFFFF)
        -- 0x000150b8 JAL
        S.R1 = 0x150bc
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x150b0] = 3

EsoDoom.AotBlocks[0x150bc] = function(S)
        -- 0x000150bc LW
        S.R14 = S.mem[(S.R3 + (-732))] or 0
        -- 0x000150c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000150c4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15138 else S.pc = 0x150c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x150bc] = 3

EsoDoom.AotBlocks[0x150c8] = function(S)
        -- 0x000150c8 LUI
        S.R10 = 0x68000
        -- 0x000150cc ADDI
        S.R10 = BitAnd((S.R10 + (-1612)), 0xFFFFFFFF)
        -- 0x000150d0 JAL
        S.R1 = 0x150d4
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x150c8] = 3

EsoDoom.AotBlocks[0x150d4] = function(S)
        -- 0x000150d4 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x000150d8 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x000150dc LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x000150e0 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x000150e4 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x000150e8 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x000150ec LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x000150f0 LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x000150f4 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x000150f8 LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x000150fc ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00015100 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x150d4] = 12

EsoDoom.AotBlocks[0x15104] = function(S)
        -- 0x00015104 LUI
        S.R10 = 0x65000
        -- 0x00015108 ADDI
        S.R10 = BitAnd((S.R10 + (-1844)), 0xFFFFFFFF)
        -- 0x0001510c JAL
        S.R1 = 0x15110
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x15104] = 3

EsoDoom.AotBlocks[0x15110] = function(S)
        -- 0x00015110 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00015114 JAL
        S.pc = 0x14fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x15110] = 2

EsoDoom.AotBlocks[0x15118] = function(S)
        -- 0x00015118 LUI
        S.R10 = 0x65000
        -- 0x0001511c ADDI
        S.R10 = BitAnd((S.R10 + (-1820)), 0xFFFFFFFF)
        -- 0x00015120 JAL
        S.R1 = 0x15124
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x15118] = 3

EsoDoom.AotBlocks[0x15124] = function(S)
        -- 0x00015124 LW
        S.R11 = S.mem[(S.R3 + (-1028))] or 0
        -- 0x00015128 LW
        S.R13 = S.mem[(S.R3 + (-1036))] or 0
        -- 0x0001512c LW
        S.R14 = S.mem[(S.R3 + (-1032))] or 0
        -- 0x00015130 LW
        S.R12 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00015134 JAL
        S.pc = 0x15038
        return
end
EsoDoom.AotBlockInsnCounts[0x15124] = 5

EsoDoom.AotBlocks[0x15138] = function(S)
        -- 0x00015138 ADDI
        S.R10 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0001513c JAL
        S.R1 = 0x15140
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x15138] = 2

EsoDoom.AotBlocks[0x15140] = function(S)
        -- 0x00015140 LUI
        S.R10 = 0x68000
        -- 0x00015144 ADDI
        S.R10 = BitAnd((S.R10 + (-1612)), 0xFFFFFFFF)
        -- 0x00015148 JAL
        S.R1 = 0x1514c
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x15140] = 3

EsoDoom.AotBlocks[0x1514c] = function(S)
        -- 0x0001514c JAL
        S.pc = 0x150d4
        return
end
EsoDoom.AotBlockInsnCounts[0x1514c] = 1

EsoDoom.AotBlocks[0x15150] = function(S)
        -- 0x00015150 LUI
        S.R10 = 0x64000
        -- 0x00015154 ADDI
        S.R10 = BitAnd((S.R10 + (1840)), 0xFFFFFFFF)
        -- 0x00015158 JAL
        S.R1 = 0x1515c
        S.pc = 0x1c244
        return
end
EsoDoom.AotBlockInsnCounts[0x15150] = 3

EsoDoom.AotBlocks[0x1515c] = function(S)
        -- 0x0001515c BNE
        if S.R10 ~= S.R0 then S.pc = 0x15168 else S.pc = 0x15160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1515c] = 1

EsoDoom.AotBlocks[0x15160] = function(S)
        -- 0x00015160 LW
        S.R11 = S.mem[(S.R3 + (-732))] or 0
        -- 0x00015164 JAL
        S.pc = 0x150b0
        return
end
EsoDoom.AotBlockInsnCounts[0x15160] = 2

EsoDoom.AotBlocks[0x15168] = function(S)
        -- 0x00015168 LUI
        S.R10 = 0x65000
        -- 0x0001516c ADDI
        S.R10 = BitAnd((S.R10 + (-1620)), 0xFFFFFFFF)
        -- 0x00015170 JAL
        S.R1 = 0x15174
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x15168] = 3

EsoDoom.AotBlocks[0x15174] = function(S)
        -- 0x00015174 JAL
        S.pc = 0x150d4
        return
end
EsoDoom.AotBlockInsnCounts[0x15174] = 1

EsoDoom.AotBlocks[0x15178] = function(S)
        -- 0x00015178 LW
        S.R14 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0001517c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015180 SW
        S.mem[(S.R3 + (-708))] = S.R0
        -- 0x00015184 SW
        S.mem[(S.R3 + (-712))] = S.R13
        -- 0x00015188 SW
        S.mem[(S.R3 + (-764))] = S.R0
        -- 0x0001518c SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00015190 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00015194 LW
        S.R13 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00015198 LW
        S.R16 = S.mem[(S.R3 + (-724))] or 0
        -- 0x0001519c LW
        S.R10 = S.mem[(S.R3 + (-728))] or 0
        -- 0x000151a0 BEQ
        if S.R14 == S.R15 then S.pc = 0x1525c else S.pc = 0x151a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15178] = 11

EsoDoom.AotBlocks[0x151a4] = function(S)
        -- 0x000151a4 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000151a8 BEQ
        if S.R13 == S.R15 then S.pc = 0x15218 else S.pc = 0x151ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x151a4] = 2

EsoDoom.AotBlocks[0x151ac] = function(S)
        -- 0x000151ac ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000151b0 BEQ
        if S.R13 == S.R15 then S.pc = 0x15344 else S.pc = 0x151b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151ac] = 2

EsoDoom.AotBlocks[0x151b4] = function(S)
        -- 0x000151b4 LUI
        S.R15 = 0x484000
        -- 0x000151b8 ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x000151bc BNE
        if S.R13 ~= S.R0 then S.pc = 0x15384 else S.pc = 0x151c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151b4] = 3

EsoDoom.AotBlocks[0x151c0] = function(S)
        -- 0x000151c0 ADDI
        S.R13 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x000151c4 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000151c8 JAL
        S.pc = 0x151d4
        return
end
EsoDoom.AotBlockInsnCounts[0x151c0] = 3

EsoDoom.AotBlocks[0x151cc] = function(S)
        -- 0x000151cc ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000151d0 BEQ
        if S.R13 == S.R15 then S.pc = 0x15200 else S.pc = 0x151d4 end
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
        -- 0x000151dc LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000151e0 BNE
        if S.R16 ~= S.R14 then S.pc = 0x151cc else S.pc = 0x151e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151dc] = 2

EsoDoom.AotBlocks[0x151e4] = function(S)
        -- 0x000151e4 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000151e8 BNE
        if S.R10 ~= S.R14 then S.pc = 0x151cc else S.pc = 0x151ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x151e4] = 2

EsoDoom.AotBlocks[0x151ec] = function(S)
        -- 0x000151ec LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x000151f0 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000151f4 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000151f8 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000151fc BNE
        if S.R13 ~= S.R15 then S.pc = 0x151d4 else S.pc = 0x15200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x151ec] = 5

EsoDoom.AotBlocks[0x15200] = function(S)
        -- 0x00015200 BEQ
        if S.R17 == S.R0 then S.pc = 0x1520c else S.pc = 0x15204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15200] = 1

EsoDoom.AotBlocks[0x15204] = function(S)
        -- 0x00015204 SW
        S.mem[(S.R3 + (-964))] = S.R28
        -- 0x00015208 SW
        S.mem[(S.R3 + (-960))] = S.R6
        -- 0x0001520c SW
        S.mem[(S.R3 + (-952))] = S.R0
        -- 0x00015210 SW
        S.mem[(S.R3 + (-956))] = S.R0
        -- 0x00015214 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15204] = 5

EsoDoom.AotBlocks[0x1520c] = function(S)
        -- 0x0001520c SW
        S.mem[(S.R3 + (-952))] = S.R0
        -- 0x00015210 SW
        S.mem[(S.R3 + (-956))] = S.R0
        -- 0x00015214 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1520c] = 3

EsoDoom.AotBlocks[0x15218] = function(S)
        -- 0x00015218 LUI
        S.R15 = 0x484000
        -- 0x0001521c ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x00015220 ADDI
        S.R13 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x00015224 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015228 JAL
        S.pc = 0x15234
        return
end
EsoDoom.AotBlockInsnCounts[0x15218] = 5

EsoDoom.AotBlocks[0x1522c] = function(S)
        -- 0x0001522c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015230 BEQ
        if S.R13 == S.R15 then S.pc = 0x15200 else S.pc = 0x15234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1522c] = 2

EsoDoom.AotBlocks[0x15234] = function(S)
        -- 0x00015234 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015238 BNE
        if S.R14 ~= S.R0 then S.pc = 0x1522c else S.pc = 0x1523c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15234] = 2

EsoDoom.AotBlocks[0x1523c] = function(S)
        -- 0x0001523c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00015240 BNE
        if S.R16 ~= S.R14 then S.pc = 0x1522c else S.pc = 0x15244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1523c] = 2

EsoDoom.AotBlocks[0x15244] = function(S)
        -- 0x00015244 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015248 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1522c else S.pc = 0x1524c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15244] = 2

EsoDoom.AotBlocks[0x1524c] = function(S)
        -- 0x0001524c LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x00015250 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015254 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015258 JAL
        S.pc = 0x1522c
        return
end
EsoDoom.AotBlockInsnCounts[0x1524c] = 4

EsoDoom.AotBlocks[0x15258] = function(S)
        -- 0x00015258 JAL
        S.pc = 0x1522c
        return
end
EsoDoom.AotBlockInsnCounts[0x15258] = 1

EsoDoom.AotBlocks[0x1525c] = function(S)
        -- 0x0001525c LUI
        S.R15 = 0x484000
        -- 0x00015260 ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x00015264 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015268 ADDI
        S.R12 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x0001526c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015270 ADDI
        S.R30 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015274 BNE
        if S.R14 ~= S.R0 then S.pc = 0x152a8 else S.pc = 0x15278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1525c] = 7

EsoDoom.AotBlocks[0x15278] = function(S)
        -- 0x00015278 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0001527c SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x00015280 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00015284 BEQ
        if S.R13 == S.R14 then S.pc = 0x15290 else S.pc = 0x15288 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15278] = 4

EsoDoom.AotBlocks[0x15288] = function(S)
        -- 0x00015288 BEQ
        if S.R13 == S.R30 then S.pc = 0x152e8 else S.pc = 0x1528c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15288] = 1

EsoDoom.AotBlocks[0x1528c] = function(S)
        -- 0x0001528c BNE
        if S.R13 ~= S.R0 then S.pc = 0x153b8 else S.pc = 0x15290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1528c] = 1

EsoDoom.AotBlocks[0x15290] = function(S)
        -- 0x00015290 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00015294 BEQ
        if S.R14 == S.R16 then S.pc = 0x152d0 else S.pc = 0x15298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15290] = 2

EsoDoom.AotBlocks[0x15298] = function(S)
        -- 0x00015298 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x0001529c BEQ
        if S.R12 == S.R15 then S.pc = 0x15200 else S.pc = 0x152a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15298] = 2

EsoDoom.AotBlocks[0x152a0] = function(S)
        -- 0x000152a0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000152a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x15278 else S.pc = 0x152a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152a0] = 2

EsoDoom.AotBlocks[0x152a8] = function(S)
        -- 0x000152a8 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000152ac BNE
        if S.R13 ~= S.R11 then S.pc = 0x15300 else S.pc = 0x152b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152a8] = 2

EsoDoom.AotBlocks[0x152b0] = function(S)
        -- 0x000152b0 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000152b4 BEQ
        if S.R15 == S.R12 then S.pc = 0x15200 else S.pc = 0x152b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152b0] = 2

EsoDoom.AotBlocks[0x152b8] = function(S)
        -- 0x000152b8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000152bc BNE
        if S.R14 ~= S.R0 then S.pc = 0x152b0 else S.pc = 0x152c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152b8] = 2

EsoDoom.AotBlocks[0x152c0] = function(S)
        -- 0x000152c0 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000152c4 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x000152c8 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000152cc BNE
        if S.R14 ~= S.R16 then S.pc = 0x15298 else S.pc = 0x152d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152c0] = 4

EsoDoom.AotBlocks[0x152d0] = function(S)
        -- 0x000152d0 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000152d4 BNE
        if S.R14 ~= S.R10 then S.pc = 0x15298 else S.pc = 0x152d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152d0] = 2

EsoDoom.AotBlocks[0x152d8] = function(S)
        -- 0x000152d8 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x000152dc LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000152e0 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000152e4 JAL
        S.pc = 0x15298
        return
end
EsoDoom.AotBlockInsnCounts[0x152d8] = 4

EsoDoom.AotBlocks[0x152e8] = function(S)
        -- 0x000152e8 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000152ec BEQ
        if S.R12 == S.R15 then S.pc = 0x15200 else S.pc = 0x152f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152e8] = 2

EsoDoom.AotBlocks[0x152f0] = function(S)
        -- 0x000152f0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000152f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15300 else S.pc = 0x152f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x152f0] = 2

EsoDoom.AotBlocks[0x152f8] = function(S)
        -- 0x000152f8 SW
        S.mem[(S.R15 + (8))] = S.R13
        -- 0x000152fc JAL
        S.pc = 0x15288
        return
end
EsoDoom.AotBlockInsnCounts[0x152f8] = 2

EsoDoom.AotBlocks[0x15300] = function(S)
        -- 0x00015300 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015304 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015308 BEQ
        if S.R13 == S.R11 then S.pc = 0x15328 else S.pc = 0x1530c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15300] = 3

EsoDoom.AotBlocks[0x15308] = function(S)
        -- 0x00015308 BEQ
        if S.R13 == S.R11 then S.pc = 0x15328 else S.pc = 0x1530c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15308] = 1

EsoDoom.AotBlocks[0x1530c] = function(S)
        -- 0x0001530c BEQ
        if S.R13 == S.R14 then S.pc = 0x152d0 else S.pc = 0x15310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1530c] = 1

EsoDoom.AotBlocks[0x15310] = function(S)
        -- 0x00015310 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015314 BEQ
        if S.R12 == S.R15 then S.pc = 0x15200 else S.pc = 0x15318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15310] = 2

EsoDoom.AotBlocks[0x15318] = function(S)
        -- 0x00015318 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001531c BNE
        if S.R14 ~= S.R0 then S.pc = 0x15308 else S.pc = 0x15320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15318] = 2

EsoDoom.AotBlocks[0x15320] = function(S)
        -- 0x00015320 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00015324 JAL
        S.pc = 0x15288
        return
end
EsoDoom.AotBlockInsnCounts[0x15320] = 2

EsoDoom.AotBlocks[0x15328] = function(S)
        -- 0x00015328 BEQ
        if S.R14 == S.R29 then S.pc = 0x152d0 else S.pc = 0x1532c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15328] = 1

EsoDoom.AotBlocks[0x1532c] = function(S)
        -- 0x0001532c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015330 BEQ
        if S.R12 == S.R15 then S.pc = 0x15200 else S.pc = 0x15334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1532c] = 2

EsoDoom.AotBlocks[0x15334] = function(S)
        -- 0x00015334 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015338 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15308 else S.pc = 0x1533c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15334] = 2

EsoDoom.AotBlocks[0x1533c] = function(S)
        -- 0x0001533c SW
        S.mem[(S.R15 + (8))] = S.R13
        -- 0x00015340 JAL
        S.pc = 0x15288
        return
end
EsoDoom.AotBlockInsnCounts[0x1533c] = 2

EsoDoom.AotBlocks[0x15344] = function(S)
        -- 0x00015344 LUI
        S.R15 = 0x484000
        -- 0x00015348 ADDI
        S.R15 = BitAnd((S.R15 + (964)), 0xFFFFFFFF)
        -- 0x0001534c ADDI
        S.R12 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x00015350 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015354 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015358 JAL
        S.pc = 0x15364
        return
end
EsoDoom.AotBlockInsnCounts[0x15344] = 6

EsoDoom.AotBlocks[0x1535c] = function(S)
        -- 0x0001535c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015360 BEQ
        if S.R15 == S.R12 then S.pc = 0x15200 else S.pc = 0x15364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1535c] = 2

EsoDoom.AotBlocks[0x15364] = function(S)
        -- 0x00015364 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015368 BNE
        if S.R14 ~= S.R13 then S.pc = 0x1535c else S.pc = 0x1536c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15364] = 2

EsoDoom.AotBlocks[0x1536c] = function(S)
        -- 0x0001536c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015370 BNE
        if S.R10 ~= S.R14 then S.pc = 0x1535c else S.pc = 0x15374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1536c] = 2

EsoDoom.AotBlocks[0x15374] = function(S)
        -- 0x00015374 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x00015378 LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001537c ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00015380 JAL
        S.pc = 0x1535c
        return
end
EsoDoom.AotBlockInsnCounts[0x15374] = 4

EsoDoom.AotBlocks[0x15384] = function(S)
        -- 0x00015384 ADDI
        S.R12 = BitAnd((S.R15 + (440)), 0xFFFFFFFF)
        -- 0x00015388 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001538c JAL
        S.pc = 0x15398
        return
end
EsoDoom.AotBlockInsnCounts[0x15384] = 3

EsoDoom.AotBlocks[0x15390] = function(S)
        -- 0x00015390 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00015394 BEQ
        if S.R15 == S.R12 then S.pc = 0x15200 else S.pc = 0x15398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15390] = 2

EsoDoom.AotBlocks[0x15398] = function(S)
        -- 0x00015398 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001539c BNE
        if S.R13 ~= S.R14 then S.pc = 0x15390 else S.pc = 0x153a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15398] = 2

EsoDoom.AotBlocks[0x153a0] = function(S)
        -- 0x000153a0 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000153a4 BNE
        if S.R10 ~= S.R14 then S.pc = 0x15390 else S.pc = 0x153a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153a0] = 2

EsoDoom.AotBlocks[0x153a8] = function(S)
        -- 0x000153a8 LW
        S.R6 = S.mem[(S.R15 + (16))] or 0
        -- 0x000153ac LW
        S.R28 = S.mem[(S.R15 + (12))] or 0
        -- 0x000153b0 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000153b4 JAL
        S.pc = 0x15390
        return
end
EsoDoom.AotBlockInsnCounts[0x153a8] = 4

EsoDoom.AotBlocks[0x153b8] = function(S)
        -- 0x000153b8 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000153bc BEQ
        if S.R12 == S.R15 then S.pc = 0x15200 else S.pc = 0x153c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153b8] = 2

EsoDoom.AotBlocks[0x153c0] = function(S)
        -- 0x000153c0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000153c4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15300 else S.pc = 0x153c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153c0] = 2

EsoDoom.AotBlocks[0x153c8] = function(S)
        -- 0x000153c8 SW
        S.mem[(S.R15 + (8))] = S.R30
        -- 0x000153cc JAL
        S.pc = 0x15288
        return
end
EsoDoom.AotBlockInsnCounts[0x153c8] = 2

EsoDoom.AotBlocks[0x153d0] = function(S)
        -- 0x000153d0 LW
        S.R14 = S.mem[(S.R3 + (-952))] or 0
        -- 0x000153d4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000153d8 BEQ
        if S.R14 == S.R15 then S.pc = 0x153e4 else S.pc = 0x153dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x153d0] = 3

EsoDoom.AotBlocks[0x153dc] = function(S)
        -- 0x000153dc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000153e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153dc] = 2

EsoDoom.AotBlocks[0x153e4] = function(S)
        -- 0x000153e4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x000153e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x153dc else S.pc = 0x153ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x153e4] = 2

EsoDoom.AotBlocks[0x153ec] = function(S)
        -- 0x000153ec LW
        S.R15 = S.mem[(S.R3 + (-980))] or 0
        -- 0x000153f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15458 else S.pc = 0x153f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153ec] = 2

EsoDoom.AotBlocks[0x153f4] = function(S)
        -- 0x000153f4 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x000153f8 LUI
        S.R15 = 0x484000
        -- 0x000153fc ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x00015400 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015404 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00015408 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001540c ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015410 LUI
        S.R15 = 0x485000
        -- 0x00015414 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015418 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x0001541c ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015420 SW
        S.mem[(S.R3 + (-980))] = S.R6
        -- 0x00015424 LUI
        S.R13 = 0x488000
        -- 0x00015428 ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x0001542c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00015430 LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x00015434 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x00015438 SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x0001543c SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00015440 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00015444 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015448 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001544c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015450 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015454 SW
        S.mem[(S.R3 + (-972))] = S.R14
        -- 0x00015458 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001545c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153f4] = 27

EsoDoom.AotBlocks[0x153f8] = function(S)
        -- 0x000153f8 LUI
        S.R15 = 0x484000
        -- 0x000153fc ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x00015400 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015404 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00015408 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001540c ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015410 LUI
        S.R15 = 0x485000
        -- 0x00015414 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015418 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x0001541c ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015420 SW
        S.mem[(S.R3 + (-980))] = S.R6
        -- 0x00015424 LUI
        S.R13 = 0x488000
        -- 0x00015428 ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x0001542c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00015430 LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x00015434 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x00015438 SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x0001543c SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00015440 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00015444 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015448 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001544c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015450 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015454 SW
        S.mem[(S.R3 + (-972))] = S.R14
        -- 0x00015458 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001545c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x153f8] = 26

EsoDoom.AotBlocks[0x15458] = function(S)
        -- 0x00015458 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001545c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15458] = 2

EsoDoom.AotBlocks[0x15460] = function(S)
        -- 0x00015460 LW
        S.R12 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015464 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00015468 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001546c ADDI
        S.R13 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00015470 BEQ
        if S.R11 == S.R14 then S.pc = 0x154cc else S.pc = 0x15474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15460] = 5

EsoDoom.AotBlocks[0x15474] = function(S)
        -- 0x00015474 LW
        S.R12 = S.mem[(S.R3 + (-952))] or 0
        -- 0x00015478 SW
        S.mem[(S.R3 + (-956))] = S.R13
        -- 0x0001547c BEQ
        if S.R12 == S.R14 then S.pc = 0x15530 else S.pc = 0x15480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15474] = 3

EsoDoom.AotBlocks[0x15480] = function(S)
        -- 0x00015480 BNE
        if S.R12 ~= S.R0 then S.pc = 0x154e0 else S.pc = 0x15484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15480] = 1

EsoDoom.AotBlocks[0x15484] = function(S)
        -- 0x00015484 LW
        S.R10 = S.mem[(S.R3 + (-960))] or 0
        -- 0x00015488 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001548c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00015490 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00015494 JAL
        S.R1 = 0x15498
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x15484] = 5

EsoDoom.AotBlocks[0x15498] = function(S)
        -- 0x00015498 SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0001549c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000154a0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000154a4 ADDI
        S.R14 = BitAnd((S.R14 + (250)), 0xFFFFFFFF)
        -- 0x000154a8 BGEU
        if S.R14 >= S.R13 then S.pc = 0x154c0 else S.pc = 0x154ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x15498] = 5

EsoDoom.AotBlocks[0x154ac] = function(S)
        -- 0x000154ac ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000154b0 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000154b4 SW
        S.mem[(S.R3 + (-956))] = S.R0
        -- 0x000154b8 SW
        S.mem[(S.R3 + (-952))] = S.R12
        -- 0x000154bc SW
        S.mem[(S.R3 + (-1764))] = S.R13
        -- 0x000154c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000154c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000154c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154ac] = 8

EsoDoom.AotBlocks[0x154c0] = function(S)
        -- 0x000154c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000154c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000154c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154c0] = 3

EsoDoom.AotBlocks[0x154cc] = function(S)
        -- 0x000154cc ADDI
        S.R14 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000154d0 BLTU
        if S.R14 < S.R12 then S.pc = 0x154e4 else S.pc = 0x154d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154cc] = 2

EsoDoom.AotBlocks[0x154d4] = function(S)
        -- 0x000154d4 LW
        S.R14 = S.mem[(S.R3 + (-952))] or 0
        -- 0x000154d8 SW
        S.mem[(S.R3 + (-956))] = S.R13
        -- 0x000154dc BEQ
        if S.R14 == S.R11 then S.pc = 0x15530 else S.pc = 0x154e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154d4] = 3

EsoDoom.AotBlocks[0x154e0] = function(S)
        -- 0x000154e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154e0] = 1

EsoDoom.AotBlocks[0x154e4] = function(S)
        -- 0x000154e4 LUI
        S.R14 = 0x498000
        -- 0x000154e8 ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x000154ec LBU
        do local a = S.R14 + (13); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000154f0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1550c else S.pc = 0x154f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154e4] = 4

EsoDoom.AotBlocks[0x154f4] = function(S)
        -- 0x000154f4 LBU
        do local a = S.R14 + (301); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000154f8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1550c else S.pc = 0x154fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x154f4] = 2

EsoDoom.AotBlocks[0x154fc] = function(S)
        -- 0x000154fc LBU
        do local a = S.R14 + (589); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015500 BNE
        if S.R12 ~= S.R0 then S.pc = 0x1550c else S.pc = 0x15504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x154fc] = 2

EsoDoom.AotBlocks[0x15504] = function(S)
        -- 0x00015504 LBU
        do local a = S.R14 + (877); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015508 BEQ
        if S.R14 == S.R0 then S.pc = 0x154d4 else S.pc = 0x1550c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15504] = 2

EsoDoom.AotBlocks[0x1550c] = function(S)
        -- 0x0001550c LW
        S.R12 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00015510 SW
        S.mem[(S.R3 + (-956))] = S.R13
        -- 0x00015514 ADDI
        S.R14 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00015518 BEQ
        if S.R12 == S.R14 then S.pc = 0x156c0 else S.pc = 0x1551c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1550c] = 4

EsoDoom.AotBlocks[0x1551c] = function(S)
        -- 0x0001551c LW
        S.R14 = S.mem[(S.R3 + (-952))] or 0
        -- 0x00015520 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015524 SW
        S.mem[(S.R3 + (-708))] = S.R13
        -- 0x00015528 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001552c BNE
        if S.R14 ~= S.R15 then S.pc = 0x154e0 else S.pc = 0x15530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1551c] = 5

EsoDoom.AotBlocks[0x15530] = function(S)
        -- 0x00015530 LW
        S.R15 = S.mem[(S.R3 + (-972))] or 0
        -- 0x00015534 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00015538 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x0001553c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x154e0 else S.pc = 0x15540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15530] = 4

EsoDoom.AotBlocks[0x15534] = function(S)
        -- 0x00015534 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00015538 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x0001553c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x154e0 else S.pc = 0x15540 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15534] = 3

EsoDoom.AotBlocks[0x15540] = function(S)
        -- 0x00015540 LW
        S.R15 = S.mem[(S.R3 + (-976))] or 0
        -- 0x00015544 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00015548 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001554c BEQ
        if S.R12 == S.R13 then S.pc = 0x1563c else S.pc = 0x15550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15540] = 4

EsoDoom.AotBlocks[0x15550] = function(S)
        -- 0x00015550 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00015554 BEQ
        if S.R13 == S.R0 then S.pc = 0x1563c else S.pc = 0x15558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15550] = 2

EsoDoom.AotBlocks[0x15558] = function(S)
        -- 0x00015558 LUI
        S.R12 = 0x489000
        -- 0x0001555c ADDI
        S.R12 = BitAnd((S.R12 + (-1240)), 0xFFFFFFFF)
        -- 0x00015560 BEQ
        if S.R15 == S.R12 then S.pc = 0x15784 else S.pc = 0x15564 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15558] = 3

EsoDoom.AotBlocks[0x15564] = function(S)
        -- 0x00015564 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015568 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0001556c LW
        S.R13 = S.mem[(S.R3 + (-984))] or 0
        -- 0x00015570 LUI
        S.R11 = 0x488000
        -- 0x00015574 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015578 ADDI
        S.R17 = BitAnd((S.R11 + (-1456)), 0xFFFFFFFF)
        -- 0x0001557c ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00015580 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00015584 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015588 SW
        S.mem[(S.R3 + (-984))] = S.R13
        -- 0x0001558c ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00015590 BNE
        if S.R13 ~= S.R12 then S.pc = 0x157f4 else S.pc = 0x15594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15564] = 12

EsoDoom.AotBlocks[0x15594] = function(S)
        -- 0x00015594 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015598 LUI
        S.R15 = 0x484000
        -- 0x0001559c LW
        S.R30 = S.mem[(S.R3 + (-988))] or 0
        -- 0x000155a0 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000155a4 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x000155a8 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000155ac ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000155b0 SW
        S.mem[(S.R3 + (-992))] = S.R29
        -- 0x000155b4 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x000155b8 BEQ
        if S.R30 == S.R0 then S.pc = 0x15734 else S.pc = 0x155bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x15594] = 10

EsoDoom.AotBlocks[0x155bc] = function(S)
        -- 0x000155bc ADDI
        S.R28 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000155c0 MUL
        do local a = S.R12; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R28 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000155c4 LUI
        S.R13 = 0x485000
        -- 0x000155c8 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x000155cc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R30, S.R29), 0xFFFFFFFF)
        -- 0x000155d0 SW
        S.mem[(S.R3 + (-988))] = S.R15
        -- 0x000155d4 ADD
        S.R28 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x000155d8 LW
        S.R15 = S.mem[(S.R28 + (40))] or 0
        -- 0x000155dc SLLI
        S.R11 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000155e0 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000155e4 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000155e8 ADD
        S.R15 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000155ec SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x000155f0 BEQ
        if S.R11 == S.R0 then S.pc = 0x157d0 else S.pc = 0x155f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x155bc] = 14

EsoDoom.AotBlocks[0x155f4] = function(S)
        -- 0x000155f4 ADDI
        S.R11 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000155f8 MUL
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000155fc ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00015600 LW
        S.R12 = S.mem[(S.R13 + (12))] or 0
        -- 0x00015604 SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x00015608 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0001560c SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00015610 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00015614 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15624 else S.pc = 0x15618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x155f4] = 9

EsoDoom.AotBlocks[0x15618] = function(S)
        -- 0x00015618 SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x0001561c SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x00015620 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015624 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015628 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001562c BNE
        if S.R15 ~= S.R13 then S.pc = 0x15634 else S.pc = 0x15630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15618] = 6

EsoDoom.AotBlocks[0x15624] = function(S)
        -- 0x00015624 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00015628 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0001562c BNE
        if S.R15 ~= S.R13 then S.pc = 0x15634 else S.pc = 0x15630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15624] = 3

EsoDoom.AotBlocks[0x15630] = function(S)
        -- 0x00015630 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00015634 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x00015638 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15630] = 3

EsoDoom.AotBlocks[0x15634] = function(S)
        -- 0x00015634 SW
        S.mem[(S.R3 + (-972))] = S.R15
        -- 0x00015638 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15634] = 2

EsoDoom.AotBlocks[0x1563c] = function(S)
        -- 0x0001563c LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015640 LUI
        S.R12 = 0x484000
        -- 0x00015644 ADDI
        S.R12 = BitAnd((S.R12 + (820)), 0xFFFFFFFF)
        -- 0x00015648 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0001564c SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015650 SW
        S.mem[(S.R3 + (-968))] = S.R13
        -- 0x00015654 ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00015658 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0001565c SW
        S.mem[(S.R3 + (-980))] = S.R0
        -- 0x00015660 BEQ
        if S.R13 == S.R0 then S.pc = 0x15728 else S.pc = 0x15664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1563c] = 10

EsoDoom.AotBlocks[0x15664] = function(S)
        -- 0x00015664 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00015668 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001566c ADDI
        S.R11 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015670 LUI
        S.R13 = 0x485000
        -- 0x00015674 MUL
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015678 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x0001567c LUI
        S.R11 = 0x488000
        -- 0x00015680 ADDI
        S.R17 = BitAnd((S.R11 + (-1456)), 0xFFFFFFFF)
        -- 0x00015684 LW
        S.R29 = S.mem[(S.R3 + (-992))] or 0
        -- 0x00015688 SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x0001568c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00015690 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015694 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00015698 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0001569c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000156a0 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000156a4 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x000156a8 BEQ
        if S.R29 == S.R0 then S.pc = 0x15624 else S.pc = 0x156ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x15664] = 18

EsoDoom.AotBlocks[0x156ac] = function(S)
        -- 0x000156ac LW
        S.R11 = S.mem[(S.R3 + (-968))] or 0
        -- 0x000156b0 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000156b4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000156b8 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x000156bc JAL
        S.pc = 0x155f4
        return
end
EsoDoom.AotBlockInsnCounts[0x156ac] = 5

EsoDoom.AotBlocks[0x156c0] = function(S)
        -- 0x000156c0 LUI
        S.R15 = 0x484000
        -- 0x000156c4 LW
        S.R15 = S.mem[(S.R15 + (824))] or 0
        -- 0x000156c8 ADDI
        S.R14 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000156cc LUI
        S.R13 = 0x485000
        -- 0x000156d0 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000156d4 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x000156d8 LUI
        S.R14 = 0x488000
        -- 0x000156dc ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x000156e0 ADDI
        S.R29 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000156e4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000156e8 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x000156ec ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000156f0 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000156f4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000156f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000156fc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00015700 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015704 SW
        S.mem[(S.R3 + (-988))] = S.R0
        -- 0x00015708 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x0001570c SW
        S.mem[(S.R3 + (-1764))] = S.R29
        -- 0x00015710 SW
        S.mem[(S.R3 + (-968))] = S.R0
        -- 0x00015714 SW
        S.mem[(S.R3 + (-980))] = S.R0
        -- 0x00015718 SW
        S.mem[(S.R3 + (-952))] = S.R11
        -- 0x0001571c SW
        S.mem[(S.R3 + (-984))] = S.R0
        -- 0x00015720 SW
        S.mem[(S.R3 + (-992))] = S.R0
        -- 0x00015724 JAL
        S.pc = 0x15534
        return
end
EsoDoom.AotBlockInsnCounts[0x156c0] = 26

EsoDoom.AotBlocks[0x15728] = function(S)
        -- 0x00015728 SW
        S.mem[(S.R3 + (-968))] = S.R0
        -- 0x0001572c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015730 JAL
        S.pc = 0x15664
        return
end
EsoDoom.AotBlockInsnCounts[0x15728] = 3

EsoDoom.AotBlocks[0x15734] = function(S)
        -- 0x00015734 ADDI
        S.R28 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015738 MUL
        do local a = S.R12; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R28 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001573c LUI
        S.R13 = 0x485000
        -- 0x00015740 ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00015744 SW
        S.mem[(S.R3 + (-988))] = S.R29
        -- 0x00015748 ADD
        S.R28 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x0001574c LW
        S.R15 = S.mem[(S.R28 + (44))] or 0
        -- 0x00015750 SLLI
        S.R11 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00015754 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00015758 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0001575c ADD
        S.R15 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00015760 SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015764 BNE
        if S.R11 ~= S.R0 then S.pc = 0x155f4 else S.pc = 0x15768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15734] = 13

EsoDoom.AotBlocks[0x15768] = function(S)
        -- 0x00015768 LW
        S.R11 = S.mem[(S.R28 + (40))] or 0
        -- 0x0001576c SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00015770 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00015774 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015778 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0001577c SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015780 JAL
        S.pc = 0x155f4
        return
end
EsoDoom.AotBlockInsnCounts[0x15768] = 7

EsoDoom.AotBlocks[0x1577c] = function(S)
        -- 0x0001577c SW
        S.mem[(S.R3 + (-976))] = S.R15
        -- 0x00015780 JAL
        S.pc = 0x155f4
        return
end
EsoDoom.AotBlockInsnCounts[0x1577c] = 2

EsoDoom.AotBlocks[0x15784] = function(S)
        -- 0x00015784 LW
        S.R13 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015788 LUI
        S.R15 = 0x484000
        -- 0x0001578c ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x00015790 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015794 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00015798 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0001579c ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000157a0 LUI
        S.R15 = 0x485000
        -- 0x000157a4 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000157a8 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x000157ac LUI
        S.R13 = 0x488000
        -- 0x000157b0 ADDI
        S.R13 = BitAnd((S.R13 + (-1456)), 0xFFFFFFFF)
        -- 0x000157b4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000157b8 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000157bc SLLI
        S.R15 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x000157c0 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000157c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000157c8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000157cc JAL
        S.pc = 0x15618
        return
end
EsoDoom.AotBlockInsnCounts[0x15784] = 19

EsoDoom.AotBlocks[0x157d0] = function(S)
        -- 0x000157d0 BNE
        if S.R30 ~= S.R29 then S.pc = 0x157ec else S.pc = 0x157d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x157d0] = 1

EsoDoom.AotBlocks[0x157d4] = function(S)
        -- 0x000157d4 LW
        S.R11 = S.mem[(S.R28 + (44))] or 0
        -- 0x000157d8 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000157dc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000157e0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000157e4 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000157e8 JAL
        S.pc = 0x1577c
        return
end
EsoDoom.AotBlockInsnCounts[0x157d4] = 6

EsoDoom.AotBlocks[0x157ec] = function(S)
        -- 0x000157ec ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000157f0 JAL
        S.pc = 0x1577c
        return
end
EsoDoom.AotBlockInsnCounts[0x157ec] = 2

EsoDoom.AotBlocks[0x157f4] = function(S)
        -- 0x000157f4 LW
        S.R12 = S.mem[(S.R3 + (-992))] or 0
        -- 0x000157f8 BEQ
        if S.R12 == S.R0 then S.pc = 0x15624 else S.pc = 0x157fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x157f4] = 2

EsoDoom.AotBlocks[0x157fc] = function(S)
        -- 0x000157fc LW
        S.R11 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015800 LUI
        S.R12 = 0x484000
        -- 0x00015804 ADDI
        S.R12 = BitAnd((S.R12 + (820)), 0xFFFFFFFF)
        -- 0x00015808 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0001580c ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00015810 ADDI
        S.R11 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00015814 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00015818 BNE
        if S.R13 ~= S.R11 then S.pc = 0x15848 else S.pc = 0x1581c end
        return
end
EsoDoom.AotBlockInsnCounts[0x157fc] = 8

EsoDoom.AotBlocks[0x1581c] = function(S)
        -- 0x0001581c ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00015820 MUL
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015824 LUI
        S.R15 = 0x485000
        -- 0x00015828 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x0001582c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00015830 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00015834 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015838 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0001583c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015840 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00015844 JAL
        S.pc = 0x15618
        return
end
EsoDoom.AotBlockInsnCounts[0x1581c] = 11

EsoDoom.AotBlocks[0x15848] = function(S)
        -- 0x00015848 LUI
        S.R13 = 0x485000
        -- 0x0001584c ADDI
        S.R13 = BitAnd((S.R13 + (-1772)), 0xFFFFFFFF)
        -- 0x00015850 JAL
        S.pc = 0x155f4
        return
end
EsoDoom.AotBlockInsnCounts[0x15848] = 3

EsoDoom.AotBlocks[0x15854] = function(S)
        -- 0x00015854 LW
        S.R10 = S.mem[(S.R3 + (-964))] or 0
        -- 0x00015858 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001585c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015860 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00015864 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00015868 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001586c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00015870 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00015874 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00015878 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001587c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00015880 JAL
        S.R1 = 0x15884
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15854] = 12

EsoDoom.AotBlocks[0x15858] = function(S)
        -- 0x00015858 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001585c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015860 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00015864 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00015868 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001586c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00015870 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00015874 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00015878 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001587c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00015880 JAL
        S.R1 = 0x15884
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15858] = 11

EsoDoom.AotBlocks[0x15884] = function(S)
        -- 0x00015884 LW
        S.R18 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015888 LUI
        S.R21 = 0x1000
        -- 0x0001588c LUI
        S.R20 = 0x3000
        -- 0x00015890 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015894 ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x00015898 ADDI
        S.R21 = BitAnd((S.R21 + (-64)), 0xFFFFFFFF)
        -- 0x0001589c ADDI
        S.R20 = BitAnd((S.R20 + (512)), 0xFFFFFFFF)
        -- 0x000158a0 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000158a4 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x000158a8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x000158ac ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x000158b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000158b4 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000158b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000158bc ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000158c0 JAL
        S.R1 = 0x158c4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x15884] = 16

EsoDoom.AotBlocks[0x158a4] = function(S)
        -- 0x000158a4 AND
        S.R9 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x000158a8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x000158ac ADDI
        S.R8 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x000158b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000158b4 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000158b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000158bc ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000158c0 JAL
        S.R1 = 0x158c4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x158a4] = 8

EsoDoom.AotBlocks[0x158b0] = function(S)
        -- 0x000158b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000158b4 ADDI
        S.R12 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000158b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000158bc ADDI
        S.R8 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000158c0 JAL
        S.R1 = 0x158c4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x158b0] = 5

EsoDoom.AotBlocks[0x158c4] = function(S)
        -- 0x000158c4 BNE
        if S.R8 ~= S.R18 then S.pc = 0x158b0 else S.pc = 0x158c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158c4] = 1

EsoDoom.AotBlocks[0x158c8] = function(S)
        -- 0x000158c8 ADDI
        S.R19 = BitAnd((S.R19 + (64)), 0xFFFFFFFF)
        -- 0x000158cc ADDI
        S.R18 = BitAnd((S.R8 + (320)), 0xFFFFFFFF)
        -- 0x000158d0 BNE
        if S.R19 ~= S.R20 then S.pc = 0x158a4 else S.pc = 0x158d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158c8] = 3

EsoDoom.AotBlocks[0x158d4] = function(S)
        -- 0x000158d4 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000158d8 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x000158dc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000158e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000158e4 JAL
        S.R1 = 0x158e8
        S.pc = 0x43998
        return
end
EsoDoom.AotBlockInsnCounts[0x158d4] = 5

EsoDoom.AotBlocks[0x158e8] = function(S)
        -- 0x000158e8 LW
        S.R15 = S.mem[(S.R3 + (-956))] or 0
        -- 0x000158ec ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000158f0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x159dc else S.pc = 0x158f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x158e8] = 3

EsoDoom.AotBlocks[0x158f4] = function(S)
        -- 0x000158f4 LUI
        S.R14 = 0x55555000
        -- 0x000158f8 ADDI
        S.R15 = BitAnd((S.R15 + (-10)), 0xFFFFFFFF)
        -- 0x000158fc ADDI
        S.R14 = BitAnd((S.R14 + (1366)), 0xFFFFFFFF)
        -- 0x00015900 MULH
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00015904 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00015908 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0001590c SUB
        S.R25 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00015910 BEQ
        if S.R14 == S.R15 then S.pc = 0x159d8 else S.pc = 0x15914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x158f4] = 8

EsoDoom.AotBlocks[0x15914] = function(S)
        -- 0x00015914 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00015918 LW
        S.R24 = S.mem[(S.R3 + (-960))] or 0
        -- 0x0001591c ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00015920 LUI
        S.R22 = 0x47c000
        -- 0x00015924 LUI
        S.R18 = 0x499000
        -- 0x00015928 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0001592c ADDI
        S.R9 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00015930 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00015934 ADDI
        S.R23 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00015938 ADDI
        S.R22 = BitAnd((S.R22 + (1657)), 0xFFFFFFFF)
        -- 0x0001593c ADDI
        S.R18 = BitAnd((S.R18 + (-1732)), 0xFFFFFFFF)
        -- 0x00015940 ADDI
        S.R20 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015944 ADDI
        S.R19 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00015948 JAL
        S.pc = 0x15984
        return
end
EsoDoom.AotBlockInsnCounts[0x15914] = 14

EsoDoom.AotBlocks[0x1594c] = function(S)
        -- 0x0001594c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00015950 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015954 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015958 SLLI
        S.R8 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0001595c OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x00015960 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00015964 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00015968 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x0001596c BLT
        do local a = S.R16; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x159d0 else S.pc = 0x15970 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1594c] = 9

EsoDoom.AotBlocks[0x15970] = function(S)
        -- 0x00015970 JAL
        S.R1 = 0x15974
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15970] = 1

EsoDoom.AotBlocks[0x15974] = function(S)
        -- 0x00015974 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00015978 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001597c ADD
        S.R15 = BitAnd((S.R24 + S.R25), 0xFFFFFFFF)
        -- 0x00015980 BEQ
        if S.R9 == S.R15 then S.pc = 0x159d0 else S.pc = 0x15984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15974] = 4

EsoDoom.AotBlocks[0x15978] = function(S)
        -- 0x00015978 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0001597c ADD
        S.R15 = BitAnd((S.R24 + S.R25), 0xFFFFFFFF)
        -- 0x00015980 BEQ
        if S.R9 == S.R15 then S.pc = 0x159d0 else S.pc = 0x15984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15978] = 3

EsoDoom.AotBlocks[0x15984] = function(S)
        -- 0x00015984 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015988 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001598c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00015990 ADD
        S.R14 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00015994 ADDI
        S.R16 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015998 BEQ
        if S.R15 == S.R0 then S.pc = 0x159d0 else S.pc = 0x1599c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15984] = 6

EsoDoom.AotBlocks[0x1599c] = function(S)
        -- 0x0001599c BEQ
        if S.R15 == S.R23 then S.pc = 0x15a04 else S.pc = 0x159a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1599c] = 1

EsoDoom.AotBlocks[0x159a0] = function(S)
        -- 0x000159a0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000159a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x000159a8 BNE
        if S.R14 ~= S.R20 then S.pc = 0x159b0 else S.pc = 0x159ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x159a0] = 3

EsoDoom.AotBlocks[0x159ac] = function(S)
        -- 0x000159ac ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x000159b0 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x000159b4 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000159b8 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000159bc BGEU
        if S.R19 >= S.R15 then S.pc = 0x1594c else S.pc = 0x159c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159ac] = 5

EsoDoom.AotBlocks[0x159b0] = function(S)
        -- 0x000159b0 ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x000159b4 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000159b8 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000159bc BGEU
        if S.R19 >= S.R15 then S.pc = 0x1594c else S.pc = 0x159c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159b0] = 4

EsoDoom.AotBlocks[0x159c0] = function(S)
        -- 0x000159c0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000159c4 ADD
        S.R15 = BitAnd((S.R24 + S.R25), 0xFFFFFFFF)
        -- 0x000159c8 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x000159cc BNE
        if S.R9 ~= S.R15 then S.pc = 0x15984 else S.pc = 0x159d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159c0] = 4

EsoDoom.AotBlocks[0x159d0] = function(S)
        -- 0x000159d0 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000159d4 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x000159d8 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x000159dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000159e0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000159e4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000159e8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000159ec LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000159f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000159f4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000159f8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000159fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00015a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159d0] = 13

EsoDoom.AotBlocks[0x159d8] = function(S)
        -- 0x000159d8 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x000159dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000159e0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000159e4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000159e8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000159ec LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000159f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000159f4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000159f8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000159fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00015a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159d8] = 11

EsoDoom.AotBlocks[0x159dc] = function(S)
        -- 0x000159dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000159e0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000159e4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000159e8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000159ec LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000159f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000159f4 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000159f8 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000159fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00015a00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x159dc] = 10

EsoDoom.AotBlocks[0x15a04] = function(S)
        -- 0x00015a04 ADDI
        S.R21 = BitAnd((S.R21 + (11)), 0xFFFFFFFF)
        -- 0x00015a08 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00015a0c JAL
        S.pc = 0x15978
        return
end
EsoDoom.AotBlockInsnCounts[0x15a04] = 3

EsoDoom.AotBlocks[0x15a10] = function(S)
        -- 0x00015a10 BEQ
        if S.R10 == S.R0 then S.pc = 0x15bb0 else S.pc = 0x15a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a10] = 1

EsoDoom.AotBlocks[0x15a14] = function(S)
        -- 0x00015a14 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00015a18 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00015a1c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00015a20 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a24 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015a28 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00015a2c BEQ
        if S.R12 == S.R0 then S.pc = 0x15b54 else S.pc = 0x15a30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a14] = 7

EsoDoom.AotBlocks[0x15a30] = function(S)
        -- 0x00015a30 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00015a34 LUI
        S.R16 = 0x499000
        -- 0x00015a38 LUI
        S.R19 = 0x47c000
        -- 0x00015a3c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015a40 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00015a44 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00015a48 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00015a4c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00015a50 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00015a54 ADDI
        S.R19 = BitAnd((S.R19 + (1657)), 0xFFFFFFFF)
        -- 0x00015a58 ADDI
        S.R16 = BitAnd((S.R16 + (-1732)), 0xFFFFFFFF)
        -- 0x00015a5c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00015a60 ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00015a64 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015a68 ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015a6c ADDI
        S.R17 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00015a70 JAL
        S.pc = 0x15aa0
        return
end
EsoDoom.AotBlockInsnCounts[0x15a30] = 17

EsoDoom.AotBlocks[0x15a74] = function(S)
        -- 0x00015a74 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00015a78 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a7c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a80 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00015a84 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00015a88 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00015a8c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00015a90 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015a94 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a98 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00015a9c BEQ
        if S.R14 == S.R0 then S.pc = 0x15ad8 else S.pc = 0x15aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a74] = 11

EsoDoom.AotBlocks[0x15a90] = function(S)
        -- 0x00015a90 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015a94 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015a98 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00015a9c BEQ
        if S.R14 == S.R0 then S.pc = 0x15ad8 else S.pc = 0x15aa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15a90] = 4

EsoDoom.AotBlocks[0x15aa0] = function(S)
        -- 0x00015aa0 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x00015aa4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015aa8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00015aac ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00015ab0 BNE
        if S.R14 ~= S.R6 then S.pc = 0x15ab8 else S.pc = 0x15ab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15aa0] = 5

EsoDoom.AotBlocks[0x15ab4] = function(S)
        -- 0x00015ab4 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00015ab8 ADDI
        S.R14 = BitAnd((S.R13 + (-33)), 0xFFFFFFFF)
        -- 0x00015abc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00015ac0 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00015ac4 BGEU
        if S.R17 >= S.R14 then S.pc = 0x15a74 else S.pc = 0x15ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ab4] = 5

EsoDoom.AotBlocks[0x15ab8] = function(S)
        -- 0x00015ab8 ADDI
        S.R14 = BitAnd((S.R13 + (-33)), 0xFFFFFFFF)
        -- 0x00015abc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00015ac0 ADD
        S.R13 = BitAnd((S.R16 + S.R13), 0xFFFFFFFF)
        -- 0x00015ac4 BGEU
        if S.R17 >= S.R14 then S.pc = 0x15a74 else S.pc = 0x15ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ab8] = 4

EsoDoom.AotBlocks[0x15ac8] = function(S)
        -- 0x00015ac8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015acc ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00015ad0 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00015ad4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x15aa0 else S.pc = 0x15ad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ac8] = 4

EsoDoom.AotBlocks[0x15ad8] = function(S)
        -- 0x00015ad8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00015adc ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00015ae0 SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 1), 0xFFFFFFFF)
        -- 0x00015ae4 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00015ae8 LUI
        S.R20 = 0x499000
        -- 0x00015aec ADDI
        S.R9 = BitAnd((S.R9 + (160)), 0xFFFFFFFF)
        -- 0x00015af0 ADDI
        S.R20 = BitAnd((S.R20 + (-1732)), 0xFFFFFFFF)
        -- 0x00015af4 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015af8 ADDI
        S.R21 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00015afc ADD
        S.R12 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x00015b00 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b04 ADDI
        S.R11 = BitAnd((S.R0 + (180)), 0xFFFFFFFF)
        -- 0x00015b08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00015b0c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00015b10 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00015b14 BNE
        if S.R14 ~= S.R22 then S.pc = 0x15b1c else S.pc = 0x15b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ad8] = 16

EsoDoom.AotBlocks[0x15afc] = function(S)
        -- 0x00015afc ADD
        S.R12 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x00015b00 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b04 ADDI
        S.R11 = BitAnd((S.R0 + (180)), 0xFFFFFFFF)
        -- 0x00015b08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00015b0c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00015b10 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00015b14 BNE
        if S.R14 ~= S.R22 then S.pc = 0x15b1c else S.pc = 0x15b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15afc] = 7

EsoDoom.AotBlocks[0x15b18] = function(S)
        -- 0x00015b18 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x00015b1c ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x00015b20 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015b24 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00015b28 BGEU
        if S.R21 >= S.R15 then S.pc = 0x15b64 else S.pc = 0x15b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b18] = 5

EsoDoom.AotBlocks[0x15b1c] = function(S)
        -- 0x00015b1c ADDI
        S.R15 = BitAnd((S.R15 + (-33)), 0xFFFFFFFF)
        -- 0x00015b20 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015b24 ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00015b28 BGEU
        if S.R21 >= S.R15 then S.pc = 0x15b64 else S.pc = 0x15b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b1c] = 4

EsoDoom.AotBlocks[0x15b2c] = function(S)
        -- 0x00015b2c LBU
        do local a = S.R18 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b30 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00015b34 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015b38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15afc else S.pc = 0x15b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b2c] = 4

EsoDoom.AotBlocks[0x15b3c] = function(S)
        -- 0x00015b3c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015b40 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015b44 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015b48 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015b4c LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00015b50 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00015b54 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015b58 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015b5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015b60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b3c] = 10

EsoDoom.AotBlocks[0x15b54] = function(S)
        -- 0x00015b54 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015b58 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00015b5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015b60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b54] = 4

EsoDoom.AotBlocks[0x15b64] = function(S)
        -- 0x00015b64 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00015b68 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b6c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b70 SLLI
        S.R8 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00015b74 OR
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, S.R14), 0xFFFFFFFF)
        -- 0x00015b78 JAL
        S.R1 = 0x15b7c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15b64] = 6

EsoDoom.AotBlocks[0x15b7c] = function(S)
        -- 0x00015b7c LBU
        do local a = S.R18 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015b80 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00015b84 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00015b88 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00015b8c ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015b90 BNE
        if S.R15 ~= S.R0 then S.pc = 0x15afc else S.pc = 0x15b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15b7c] = 6

EsoDoom.AotBlocks[0x15b94] = function(S)
        -- 0x00015b94 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015b98 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015b9c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015ba0 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015ba4 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00015ba8 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x00015bac JAL
        S.pc = 0x15b54
        return
end
EsoDoom.AotBlockInsnCounts[0x15b94] = 7

EsoDoom.AotBlocks[0x15bb0] = function(S)
        -- 0x00015bb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15bb0] = 1

EsoDoom.AotBlocks[0x15bb4] = function(S)
        -- 0x00015bb4 LUI
        S.R10 = 0x65000
        -- 0x00015bb8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00015bbc ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015bc0 ADDI
        S.R10 = BitAnd((S.R10 + (-1532)), 0xFFFFFFFF)
        -- 0x00015bc4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015bc8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00015bcc JAL
        S.R1 = 0x15bd0
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15bb4] = 7

EsoDoom.AotBlocks[0x15bd0] = function(S)
        -- 0x00015bd0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015bd4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015bd8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015bdc JAL
        S.R1 = 0x15be0
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15bd0] = 4

EsoDoom.AotBlocks[0x15be0] = function(S)
        -- 0x00015be0 LW
        S.R14 = S.mem[(S.R3 + (-968))] or 0
        -- 0x00015be4 LUI
        S.R15 = 0x484000
        -- 0x00015be8 ADDI
        S.R15 = BitAnd((S.R15 + (820)), 0xFFFFFFFF)
        -- 0x00015bec SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00015bf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00015bf4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015bf8 JAL
        S.R1 = 0x15bfc
        S.pc = 0x15a10
        return
end
EsoDoom.AotBlockInsnCounts[0x15be0] = 7

EsoDoom.AotBlocks[0x15bfc] = function(S)
        -- 0x00015bfc LW
        S.R15 = S.mem[(S.R3 + (-976))] or 0
        -- 0x00015c00 LW
        S.R14 = S.mem[(S.R3 + (436))] or 0
        -- 0x00015c04 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00015c08 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00015c0c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00015c10 SLLI
        S.R15 = BitAnd((S.R15 * 131072), 0xFFFFFFFF)
        -- 0x00015c14 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00015c18 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00015c1c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 17), 0xFFFFFFFF)
        -- 0x00015c20 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 14), 0xFFFFFFFF)
        -- 0x00015c24 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00015c28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015c2c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00015c30 LH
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
        -- 0x00015c34 LW
        S.R14 = S.mem[(S.R3 + (4))] or 0
        -- 0x00015c38 LBU
        do local a = S.R15 + (20); local m = a % 4
          S.R8 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015c3c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015c40 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015c44 JAL
        S.R1 = 0x15c48
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x15bfc] = 19

EsoDoom.AotBlocks[0x15c3c] = function(S)
        -- 0x00015c3c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015c40 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015c44 JAL
        S.R1 = 0x15c48
        S.pc = 0x4a6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x15c3c] = 3

EsoDoom.AotBlocks[0x15c48] = function(S)
        -- 0x00015c48 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015c4c ADDI
        S.R11 = BitAnd((S.R0 + (170)), 0xFFFFFFFF)
        -- 0x00015c50 ADDI
        S.R10 = BitAnd((S.R0 + (160)), 0xFFFFFFFF)
        -- 0x00015c54 BEQ
        if S.R8 == S.R0 then S.pc = 0x15c68 else S.pc = 0x15c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15c48] = 4

EsoDoom.AotBlocks[0x15c58] = function(S)
        -- 0x00015c58 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015c5c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015c60 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00015c64 JAL
        S.pc = 0x43d84
        return
end
EsoDoom.AotBlockInsnCounts[0x15c58] = 4

EsoDoom.AotBlocks[0x15c68] = function(S)
        -- 0x00015c68 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00015c6c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015c70 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00015c74 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15c68] = 4

EsoDoom.AotBlocks[0x15c78] = function(S)
        -- 0x00015c78 LUI
        S.R10 = 0x65000
        -- 0x00015c7c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00015c80 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015c84 ADDI
        S.R10 = BitAnd((S.R10 + (-1520)), 0xFFFFFFFF)
        -- 0x00015c88 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00015c8c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00015c90 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00015c94 JAL
        S.R1 = 0x15c98
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15c78] = 8

EsoDoom.AotBlocks[0x15c98] = function(S)
        -- 0x00015c98 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015c9c LUI
        S.R10 = 0x65000
        -- 0x00015ca0 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00015ca4 ADDI
        S.R10 = BitAnd((S.R10 + (-1512)), 0xFFFFFFFF)
        -- 0x00015ca8 JAL
        S.R1 = 0x15cac
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15c98] = 5

EsoDoom.AotBlocks[0x15cac] = function(S)
        -- 0x00015cac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015cb0 ADDI
        S.R13 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00015cb4 ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015cb8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015cbc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015cc0 JAL
        S.R1 = 0x15cc4
        S.pc = 0x43998
        return
end
EsoDoom.AotBlockInsnCounts[0x15cac] = 6

EsoDoom.AotBlocks[0x15cc4] = function(S)
        -- 0x00015cc4 LW
        S.R15 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015cc8 ADDI
        S.R15 = BitAnd((S.R15 + (-230)), 0xFFFFFFFF)
        -- 0x00015ccc SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00015cd0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00015cd4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00015cd8 SUB
        S.R16 = BitAnd((S.R0 - S.R16), 0xFFFFFFFF)
        -- 0x00015cdc ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x00015ce0 BGE
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15ce8 else S.pc = 0x15ce4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cc4] = 8

EsoDoom.AotBlocks[0x15ccc] = function(S)
        -- 0x00015ccc SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00015cd0 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00015cd4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 1), 0xFFFFFFFF)
        -- 0x00015cd8 SUB
        S.R16 = BitAnd((S.R0 - S.R16), 0xFFFFFFFF)
        -- 0x00015cdc ADDI
        S.R16 = BitAnd((S.R16 + (320)), 0xFFFFFFFF)
        -- 0x00015ce0 BGE
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15ce8 else S.pc = 0x15ce4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ccc] = 6

EsoDoom.AotBlocks[0x15ce4] = function(S)
        -- 0x00015ce4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015ce8 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015cec BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15cf4 else S.pc = 0x15cf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ce4] = 3

EsoDoom.AotBlocks[0x15ce8] = function(S)
        -- 0x00015ce8 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015cec BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15cf4 else S.pc = 0x15cf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ce8] = 2

EsoDoom.AotBlocks[0x15cf0] = function(S)
        -- 0x00015cf0 ADDI
        S.R16 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015cf4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015cf8 ADDI
        S.R6 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00015cfc ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00015d00 ADDI
        S.R17 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015d04 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015d08 BLT
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15e20 else S.pc = 0x15d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cf0] = 7

EsoDoom.AotBlocks[0x15cf4] = function(S)
        -- 0x00015cf4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015cf8 ADDI
        S.R6 = BitAnd((S.R0 + (319)), 0xFFFFFFFF)
        -- 0x00015cfc ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00015d00 ADDI
        S.R17 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00015d04 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015d08 BLT
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15e20 else S.pc = 0x15d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15cf4] = 6

EsoDoom.AotBlocks[0x15d04] = function(S)
        -- 0x00015d04 LW
        S.R10 = S.mem[(S.R3 + (752))] or 0
        -- 0x00015d08 BLT
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15e20 else S.pc = 0x15d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d04] = 2

EsoDoom.AotBlocks[0x15d0c] = function(S)
        -- 0x00015d0c SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00015d10 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00015d14 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d18 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d1c LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d20 LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d24 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00015d28 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R30), 0xFFFFFFFF)
        -- 0x00015d2c SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00015d30 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00015d34 SLLI
        S.R31 = BitAnd((S.R31 * 16777216), 0xFFFFFFFF)
        -- 0x00015d38 OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00015d3c ADD
        S.R31 = BitAnd((S.R8 + S.R31), 0xFFFFFFFF)
        -- 0x00015d40 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d44 BEQ
        if S.R15 == S.R11 then S.pc = 0x15d98 else S.pc = 0x15d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d0c] = 15

EsoDoom.AotBlocks[0x15d48] = function(S)
        -- 0x00015d48 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d4c BEQ
        if S.R13 == S.R0 then S.pc = 0x15d88 else S.pc = 0x15d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d48] = 2

EsoDoom.AotBlocks[0x15d50] = function(S)
        -- 0x00015d50 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015d54 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00015d58 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00015d5c ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00015d60 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00015d64 ADD
        S.R13 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015d68 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015d6c ADDI
        S.R15 = BitAnd((S.R31 + (3)), 0xFFFFFFFF)
        -- 0x00015d70 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d74 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015d78 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015d7c SB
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
        -- 0x00015d80 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15d70 else S.pc = 0x15d84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d50] = 13

EsoDoom.AotBlocks[0x15d70] = function(S)
        -- 0x00015d70 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d74 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015d78 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015d7c SB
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
        -- 0x00015d80 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15d70 else S.pc = 0x15d84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d70] = 5

EsoDoom.AotBlocks[0x15d84] = function(S)
        -- 0x00015d84 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d88 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015d8c ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015d90 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d94 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15d48 else S.pc = 0x15d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d84] = 5

EsoDoom.AotBlocks[0x15d88] = function(S)
        -- 0x00015d88 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015d8c ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015d90 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015d94 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15d48 else S.pc = 0x15d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d88] = 4

EsoDoom.AotBlocks[0x15d98] = function(S)
        -- 0x00015d98 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00015d9c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015da0 BNE
        if S.R12 ~= S.R17 then S.pc = 0x15d04 else S.pc = 0x15da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15d98] = 3

EsoDoom.AotBlocks[0x15da4] = function(S)
        -- 0x00015da4 LW
        S.R15 = S.mem[(S.R3 + (-956))] or 0
        -- 0x00015da8 ADDI
        S.R14 = BitAnd((S.R0 + (1129)), 0xFFFFFFFF)
        -- 0x00015dac BGEU
        if S.R14 >= S.R15 then S.pc = 0x15e0c else S.pc = 0x15db0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15da4] = 3

EsoDoom.AotBlocks[0x15db0] = function(S)
        -- 0x00015db0 ADDI
        S.R14 = BitAnd((S.R0 + (1179)), 0xFFFFFFFF)
        -- 0x00015db4 BGEU
        if S.R14 >= S.R15 then S.pc = 0x15ed4 else S.pc = 0x15db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15db0] = 2

EsoDoom.AotBlocks[0x15db8] = function(S)
        -- 0x00015db8 LUI
        S.R14 = 0xccccd000
        -- 0x00015dbc ADDI
        S.R14 = BitAnd((S.R14 + (-819)), 0xFFFFFFFF)
        -- 0x00015dc0 MULHU
        S.R13 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x00015dc4 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00015dc8 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00015dcc ADDI
        S.R13 = BitAnd((S.R13 + (-236)), 0xFFFFFFFF)
        -- 0x00015dd0 BLTU
        if S.R15 < S.R13 then S.pc = 0x15ec4 else S.pc = 0x15dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15db8] = 7

EsoDoom.AotBlocks[0x15dd4] = function(S)
        -- 0x00015dd4 LW
        S.R14 = S.mem[(S.R3 + (-996))] or 0
        -- 0x00015dd8 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15ebc else S.pc = 0x15ddc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15dd4] = 2

EsoDoom.AotBlocks[0x15ddc] = function(S)
        -- 0x00015ddc LUI
        S.R12 = 0x65000
        -- 0x00015de0 ADDI
        S.R12 = BitAnd((S.R12 + (-1496)), 0xFFFFFFFF)
        -- 0x00015de4 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00015de8 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00015dec JAL
        S.R1 = 0x15df0
        S.pc = 0x533c8
        return
end
EsoDoom.AotBlockInsnCounts[0x15ddc] = 5

EsoDoom.AotBlocks[0x15df0] = function(S)
        -- 0x00015df0 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015df4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00015df8 JAL
        S.R1 = 0x15dfc
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15df0] = 3

EsoDoom.AotBlocks[0x15dfc] = function(S)
        -- 0x00015dfc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015e00 ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x00015e04 ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00015e08 JAL
        S.R1 = 0x15e0c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15dfc] = 4

EsoDoom.AotBlocks[0x15e0c] = function(S)
        -- 0x00015e0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015e10 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015e14 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015e18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015e1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e0c] = 5

EsoDoom.AotBlocks[0x15e20] = function(S)
        -- 0x00015e20 SLLI
        S.R15 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00015e24 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00015e28 LBU
        do local a = S.R15 + (-1271); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e2c LBU
        do local a = S.R15 + (-1272); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e30 LBU
        do local a = S.R15 + (-1270); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e34 LBU
        do local a = S.R15 + (-1269); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e38 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00015e3c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R30), 0xFFFFFFFF)
        -- 0x00015e40 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00015e44 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00015e48 SLLI
        S.R31 = BitAnd((S.R31 * 16777216), 0xFFFFFFFF)
        -- 0x00015e4c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00015e50 ADD
        S.R31 = BitAnd((S.R9 + S.R31), 0xFFFFFFFF)
        -- 0x00015e54 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e58 BEQ
        if S.R15 == S.R11 then S.pc = 0x15d98 else S.pc = 0x15e5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e20] = 15

EsoDoom.AotBlocks[0x15e5c] = function(S)
        -- 0x00015e5c LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e60 BEQ
        if S.R13 == S.R0 then S.pc = 0x15e9c else S.pc = 0x15e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e5c] = 2

EsoDoom.AotBlocks[0x15e64] = function(S)
        -- 0x00015e64 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00015e68 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00015e6c SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00015e70 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00015e74 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00015e78 ADD
        S.R13 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015e7c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015e80 ADDI
        S.R15 = BitAnd((S.R31 + (3)), 0xFFFFFFFF)
        -- 0x00015e84 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e88 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015e8c ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015e90 SB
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
        -- 0x00015e94 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15e84 else S.pc = 0x15e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e64] = 13

EsoDoom.AotBlocks[0x15e7c] = function(S)
        -- 0x00015e7c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00015e80 ADDI
        S.R15 = BitAnd((S.R31 + (3)), 0xFFFFFFFF)
        -- 0x00015e84 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e88 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015e8c ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015e90 SB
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
        -- 0x00015e94 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15e84 else S.pc = 0x15e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e7c] = 7

EsoDoom.AotBlocks[0x15e84] = function(S)
        -- 0x00015e84 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e88 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015e8c ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00015e90 SB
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
        -- 0x00015e94 BNE
        if S.R15 ~= S.R13 then S.pc = 0x15e84 else S.pc = 0x15e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e84] = 5

EsoDoom.AotBlocks[0x15e98] = function(S)
        -- 0x00015e98 LBU
        do local a = S.R31 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015e9c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015ea0 ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015ea4 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015ea8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15e5c else S.pc = 0x15eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e98] = 5

EsoDoom.AotBlocks[0x15e9c] = function(S)
        -- 0x00015e9c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00015ea0 ADD
        S.R31 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x00015ea4 LBU
        do local a = S.R31 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015ea8 BNE
        if S.R15 ~= S.R11 then S.pc = 0x15e5c else S.pc = 0x15eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x15e9c] = 4

EsoDoom.AotBlocks[0x15eac] = function(S)
        -- 0x00015eac ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00015eb0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015eb4 BNE
        if S.R12 ~= S.R17 then S.pc = 0x15d04 else S.pc = 0x15eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15eac] = 3

EsoDoom.AotBlocks[0x15eb8] = function(S)
        -- 0x00015eb8 JAL
        S.pc = 0x15da4
        return
end
EsoDoom.AotBlockInsnCounts[0x15eb8] = 1

EsoDoom.AotBlocks[0x15ebc] = function(S)
        -- 0x00015ebc SW
        S.mem[(S.R3 + (-996))] = S.R13
        -- 0x00015ec0 JAL
        S.pc = 0x15ddc
        return
end
EsoDoom.AotBlockInsnCounts[0x15ebc] = 2

EsoDoom.AotBlocks[0x15ec4] = function(S)
        -- 0x00015ec4 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00015ec8 LW
        S.R14 = S.mem[(S.R3 + (-996))] or 0
        -- 0x00015ecc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x15ddc else S.pc = 0x15ed0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ec4] = 3

EsoDoom.AotBlocks[0x15ed0] = function(S)
        -- 0x00015ed0 JAL
        S.pc = 0x15ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x15ed0] = 1

EsoDoom.AotBlocks[0x15ed4] = function(S)
        -- 0x00015ed4 LUI
        S.R10 = 0x65000
        -- 0x00015ed8 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015edc ADDI
        S.R10 = BitAnd((S.R10 + (-1504)), 0xFFFFFFFF)
        -- 0x00015ee0 JAL
        S.R1 = 0x15ee4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15ed4] = 4

EsoDoom.AotBlocks[0x15ee4] = function(S)
        -- 0x00015ee4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015ee8 ADDI
        S.R11 = BitAnd((S.R0 + (68)), 0xFFFFFFFF)
        -- 0x00015eec ADDI
        S.R10 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00015ef0 JAL
        S.R1 = 0x15ef4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15ee4] = 4

EsoDoom.AotBlocks[0x15ef4] = function(S)
        -- 0x00015ef4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00015ef8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00015efc SW
        S.mem[(S.R3 + (-996))] = S.R0
        -- 0x00015f00 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00015f04 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00015f08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ef4] = 6

EsoDoom.AotBlocks[0x15f0c] = function(S)
        -- 0x00015f0c LW
        S.R15 = S.mem[(S.R3 + (-952))] or 0
        -- 0x00015f10 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015f14 BEQ
        if S.R15 == S.R14 then S.pc = 0x15f2c else S.pc = 0x15f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f0c] = 3

EsoDoom.AotBlocks[0x15f18] = function(S)
        -- 0x00015f18 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015f1c BEQ
        if S.R15 == S.R14 then S.pc = 0x15f28 else S.pc = 0x15f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f18] = 2

EsoDoom.AotBlocks[0x15f20] = function(S)
        -- 0x00015f20 BEQ
        if S.R15 == S.R0 then S.pc = 0x15f84 else S.pc = 0x15f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f20] = 1

EsoDoom.AotBlocks[0x15f24] = function(S)
        -- 0x00015f24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f24] = 1

EsoDoom.AotBlocks[0x15f28] = function(S)
        -- 0x00015f28 JAL
        S.pc = 0x15bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x15f28] = 1

EsoDoom.AotBlocks[0x15f2c] = function(S)
        -- 0x00015f2c LW
        S.R14 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00015f30 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00015f34 BEQ
        if S.R14 == S.R13 then S.pc = 0x15f8c else S.pc = 0x15f38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f2c] = 3

EsoDoom.AotBlocks[0x15f38] = function(S)
        -- 0x00015f38 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00015f3c BEQ
        if S.R14 == S.R12 then S.pc = 0x15f9c else S.pc = 0x15f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f38] = 2

EsoDoom.AotBlocks[0x15f40] = function(S)
        -- 0x00015f40 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00015f44 BEQ
        if S.R14 == S.R12 then S.pc = 0x15f90 else S.pc = 0x15f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f40] = 2

EsoDoom.AotBlocks[0x15f48] = function(S)
        -- 0x00015f48 BNE
        if S.R14 ~= S.R15 then S.pc = 0x15f88 else S.pc = 0x15f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f48] = 1

EsoDoom.AotBlocks[0x15f4c] = function(S)
        -- 0x00015f4c LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00015f50 BEQ
        if S.R15 == S.R13 then S.pc = 0x15fa8 else S.pc = 0x15f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f4c] = 2

EsoDoom.AotBlocks[0x15f54] = function(S)
        -- 0x00015f54 LUI
        S.R10 = 0x64000
        -- 0x00015f58 ADDI
        S.R10 = BitAnd((S.R10 + (212)), 0xFFFFFFFF)
        -- 0x00015f5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00015f60 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015f64 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015f68 JAL
        S.R1 = 0x15f6c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15f54] = 6

EsoDoom.AotBlocks[0x15f5c] = function(S)
        -- 0x00015f5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00015f60 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00015f64 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00015f68 JAL
        S.R1 = 0x15f6c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x15f5c] = 4

EsoDoom.AotBlocks[0x15f6c] = function(S)
        -- 0x00015f6c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00015f70 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00015f74 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015f78 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015f7c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00015f80 JAL
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x15f6c] = 6

EsoDoom.AotBlocks[0x15f84] = function(S)
        -- 0x00015f84 JAL
        S.pc = 0x15854
        return
end
EsoDoom.AotBlockInsnCounts[0x15f84] = 1

EsoDoom.AotBlocks[0x15f88] = function(S)
        -- 0x00015f88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15f88] = 1

EsoDoom.AotBlocks[0x15f8c] = function(S)
        -- 0x00015f8c JAL
        S.pc = 0x15c78
        return
end
EsoDoom.AotBlockInsnCounts[0x15f8c] = 1

EsoDoom.AotBlocks[0x15f90] = function(S)
        -- 0x00015f90 LUI
        S.R10 = 0x65000
        -- 0x00015f94 ADDI
        S.R10 = BitAnd((S.R10 + (-1476)), 0xFFFFFFFF)
        -- 0x00015f98 JAL
        S.pc = 0x15f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x15f90] = 3

EsoDoom.AotBlocks[0x15f9c] = function(S)
        -- 0x00015f9c LUI
        S.R10 = 0x65000
        -- 0x00015fa0 ADDI
        S.R10 = BitAnd((S.R10 + (-1488)), 0xFFFFFFFF)
        -- 0x00015fa4 JAL
        S.pc = 0x15f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x15f9c] = 3

EsoDoom.AotBlocks[0x15fa8] = function(S)
        -- 0x00015fa8 LUI
        S.R10 = 0x64000
        -- 0x00015fac ADDI
        S.R10 = BitAnd((S.R10 + (196)), 0xFFFFFFFF)
        -- 0x00015fb0 JAL
        S.pc = 0x15f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x15fa8] = 3

EsoDoom.AotBlocks[0x15fb4] = function(S)
        -- 0x00015fb4 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00015fb8 BEQ
        if S.R11 == S.R0 then S.pc = 0x16018 else S.pc = 0x15fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fb4] = 2

EsoDoom.AotBlocks[0x15fbc] = function(S)
        -- 0x00015fbc LW
        S.R15 = S.mem[(S.R3 + (-944))] or 0
        -- 0x00015fc0 LW
        S.R16 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00015fc4 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00015fc8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00015fcc JAL
        S.pc = 0x15fec
        return
end
EsoDoom.AotBlockInsnCounts[0x15fbc] = 5

EsoDoom.AotBlocks[0x15fd0] = function(S)
        -- 0x00015fd0 BLT
        do local a = S.R17; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15fd8 else S.pc = 0x15fd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fd0] = 1

EsoDoom.AotBlocks[0x15fd4] = function(S)
        -- 0x00015fd4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R17, 0xff)
        -- 0x00015fd8 SB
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
        -- 0x00015fdc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015fe0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015fe4 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fe8 BEQ
        if S.R15 == S.R11 then S.pc = 0x16010 else S.pc = 0x15fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fd4] = 6

EsoDoom.AotBlocks[0x15fd8] = function(S)
        -- 0x00015fd8 SB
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
        -- 0x00015fdc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00015fe0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015fe4 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fe8 BEQ
        if S.R15 == S.R11 then S.pc = 0x16010 else S.pc = 0x15fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fd8] = 5

EsoDoom.AotBlocks[0x15fe0] = function(S)
        -- 0x00015fe0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00015fe4 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00015fe8 BEQ
        if S.R15 == S.R11 then S.pc = 0x16010 else S.pc = 0x15fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fe0] = 3

EsoDoom.AotBlocks[0x15fec] = function(S)
        -- 0x00015fec LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015ff0 LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00015ff4 BEQ
        if S.R13 == S.R14 then S.pc = 0x15fe0 else S.pc = 0x15ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15fec] = 3

EsoDoom.AotBlocks[0x15ff8] = function(S)
        -- 0x00015ff8 SUB
        S.R17 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00015ffc ADD
        S.R10 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00016000 BLTU
        if S.R14 < S.R13 then S.pc = 0x15fd0 else S.pc = 0x16004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x15ff8] = 3

EsoDoom.AotBlocks[0x16004] = function(S)
        -- 0x00016004 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x15fd8 else S.pc = 0x16008 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16004] = 1

EsoDoom.AotBlocks[0x16008] = function(S)
        -- 0x00016008 ANDI
        S.R14 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x0001600c JAL
        S.pc = 0x15fd8
        return
end
EsoDoom.AotBlockInsnCounts[0x16008] = 2

EsoDoom.AotBlocks[0x16010] = function(S)
        -- 0x00016010 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x00016014 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16010] = 2

EsoDoom.AotBlocks[0x16018] = function(S)
        -- 0x00016018 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001601c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16018] = 2

EsoDoom.AotBlocks[0x16020] = function(S)
        -- 0x00016020 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016024 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16020] = 2

EsoDoom.AotBlocks[0x16028] = function(S)
        -- 0x00016028 BEQ
        if S.R12 == S.R0 then S.pc = 0x161a4 else S.pc = 0x1602c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16028] = 1

EsoDoom.AotBlocks[0x1602c] = function(S)
        -- 0x0001602c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016030 ADDI
        S.R31 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00016034 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x161ac else S.pc = 0x16038 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1602c] = 3

EsoDoom.AotBlocks[0x16038] = function(S)
        -- 0x00016038 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0001603c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00016040 ADD
        S.R17 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x00016044 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00016048 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x0001604c LW
        S.R10 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016050 LW
        S.R18 = S.mem[(S.R3 + (-948))] or 0
        -- 0x00016054 LW
        S.R5 = S.mem[(S.R3 + (-944))] or 0
        -- 0x00016058 LW
        S.R9 = S.mem[(S.R3 + (-936))] or 0
        -- 0x0001605c SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00016060 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 1), 0xFFFFFFFF)
        -- 0x00016064 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x00016068 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x0001606c SW
        S.mem[(S.R2 + (8))] = S.R21
        -- 0x00016070 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0xfffffffe)
        -- 0x00016074 SLLI
        S.R30 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00016078 ADDI
        S.R7 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0001607c ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00016080 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016084 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00016088 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001608c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016090 JAL
        S.pc = 0x160ac
        return
end
EsoDoom.AotBlockInsnCounts[0x16038] = 23

EsoDoom.AotBlocks[0x16080] = function(S)
        -- 0x00016080 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016084 ADDI
        S.R6 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00016088 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001608c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016090 JAL
        S.pc = 0x160ac
        return
end
EsoDoom.AotBlockInsnCounts[0x16080] = 5

EsoDoom.AotBlocks[0x16094] = function(S)
        -- 0x00016094 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16100 else S.pc = 0x16098 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16094] = 1

EsoDoom.AotBlocks[0x16098] = function(S)
        -- 0x00016098 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0001609c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000160a0 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x000160a4 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x000160a8 BGE
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x160d4 else S.pc = 0x160ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16098] = 5

EsoDoom.AotBlocks[0x160ac] = function(S)
        -- 0x000160ac LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x000160b0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16094 else S.pc = 0x160b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x160ac] = 2

EsoDoom.AotBlocks[0x160b4] = function(S)
        -- 0x000160b4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000160b8 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000160bc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000160c0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000160c4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000160c8 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x000160cc ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x000160d0 BLT
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x160ac else S.pc = 0x160d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x160b4] = 8

EsoDoom.AotBlocks[0x160bc] = function(S)
        -- 0x000160bc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000160c0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000160c4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000160c8 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x000160cc ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x000160d0 BLT
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x160ac else S.pc = 0x160d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x160bc] = 6

EsoDoom.AotBlocks[0x160c0] = function(S)
        -- 0x000160c0 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000160c4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000160c8 ADD
        S.R6 = BitAnd((S.R6 + S.R30), 0xFFFFFFFF)
        -- 0x000160cc ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x000160d0 BLT
        do local a = S.R16; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x160ac else S.pc = 0x160d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x160c0] = 5

EsoDoom.AotBlocks[0x160d4] = function(S)
        -- 0x000160d4 ADDI
        S.R31 = BitAnd((S.R31 + (-1)), 0xFFFFFFFF)
        -- 0x000160d8 BNE
        if S.R31 ~= S.R8 then S.pc = 0x16080 else S.pc = 0x160dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x160d4] = 2

EsoDoom.AotBlocks[0x160dc] = function(S)
        -- 0x000160dc LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000160e0 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000160e4 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000160e8 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000160ec LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000160f0 LW
        S.R21 = S.mem[(S.R2 + (8))] or 0
        -- 0x000160f4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000160f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000160fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x160dc] = 9

EsoDoom.AotBlocks[0x16100] = function(S)
        -- 0x00016100 BLT
        do local a = S.R7; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1619c else S.pc = 0x16104 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16100] = 1

EsoDoom.AotBlocks[0x16104] = function(S)
        -- 0x00016104 ADDI
        S.R21 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016108 ADD
        S.R14 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0001610c BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1618c else S.pc = 0x16110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16104] = 3

EsoDoom.AotBlocks[0x16108] = function(S)
        -- 0x00016108 ADD
        S.R14 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0001610c BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1618c else S.pc = 0x16110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16108] = 2

EsoDoom.AotBlocks[0x16110] = function(S)
        -- 0x00016110 SUB
        S.R20 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00016114 MUL
        do local a = S.R15; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016118 ADD
        S.R15 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001611c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00016120 SLLI
        S.R21 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x00016124 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00016128 ADD
        S.R21 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0001612c ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00016130 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00016134 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x00016138 LH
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
        -- 0x0001613c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00016140 SH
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
        -- 0x00016144 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00016148 BNE
        if S.R15 ~= S.R21 then S.pc = 0x16138 else S.pc = 0x1614c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16110] = 15

EsoDoom.AotBlocks[0x16114] = function(S)
        -- 0x00016114 MUL
        do local a = S.R15; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016118 ADD
        S.R15 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0001611c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00016120 SLLI
        S.R21 = BitAnd((S.R21 * 2), 0xFFFFFFFF)
        -- 0x00016124 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00016128 ADD
        S.R21 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x0001612c ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00016130 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00016134 ADD
        S.R13 = BitAnd((S.R13 + S.R5), 0xFFFFFFFF)
        -- 0x00016138 LH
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
        -- 0x0001613c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00016140 SH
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
        -- 0x00016144 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00016148 BNE
        if S.R15 ~= S.R21 then S.pc = 0x16138 else S.pc = 0x1614c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16114] = 14

EsoDoom.AotBlocks[0x16138] = function(S)
        -- 0x00016138 LH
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
        -- 0x0001613c ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x00016140 SH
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
        -- 0x00016144 ADD
        S.R13 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x00016148 BNE
        if S.R15 ~= S.R21 then S.pc = 0x16138 else S.pc = 0x1614c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16138] = 5

EsoDoom.AotBlocks[0x1614c] = function(S)
        -- 0x0001614c SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x00016150 BEQ
        if S.R20 == S.R0 then S.pc = 0x160bc else S.pc = 0x16154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1614c] = 2

EsoDoom.AotBlocks[0x16154] = function(S)
        -- 0x00016154 MUL
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016158 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x0001615c ADD
        S.R20 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x00016160 ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00016164 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00016168 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0001616c ADD
        S.R15 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00016170 LH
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
        -- 0x00016174 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00016178 SH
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
        -- 0x0001617c ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00016180 BNE
        if S.R14 ~= S.R20 then S.pc = 0x16170 else S.pc = 0x16184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16154] = 12

EsoDoom.AotBlocks[0x16170] = function(S)
        -- 0x00016170 LH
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
        -- 0x00016174 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00016178 SH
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
        -- 0x0001617c ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00016180 BNE
        if S.R14 ~= S.R20 then S.pc = 0x16170 else S.pc = 0x16184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16170] = 5

EsoDoom.AotBlocks[0x16184] = function(S)
        -- 0x00016184 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016188 JAL
        S.pc = 0x160c0
        return
end
EsoDoom.AotBlockInsnCounts[0x16184] = 2

EsoDoom.AotBlocks[0x1618c] = function(S)
        -- 0x0001618c SUB
        S.R21 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x00016190 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00016194 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016198 JAL
        S.pc = 0x16114
        return
end
EsoDoom.AotBlockInsnCounts[0x1618c] = 4

EsoDoom.AotBlocks[0x1619c] = function(S)
        -- 0x0001619c ADDI
        S.R21 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000161a0 JAL
        S.pc = 0x16108
        return
end
EsoDoom.AotBlockInsnCounts[0x1619c] = 2

EsoDoom.AotBlocks[0x161a4] = function(S)
        -- 0x000161a4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000161a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x161a4] = 2

EsoDoom.AotBlocks[0x161ac] = function(S)
        -- 0x000161ac ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000161b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x161ac] = 2

EsoDoom.AotBlocks[0x161b4] = function(S)
        -- 0x000161b4 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000161b8 LW
        S.R11 = S.mem[(S.R3 + (-936))] or 0
        -- 0x000161bc LW
        S.R10 = S.mem[(S.R3 + (-944))] or 0
        -- 0x000161c0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000161c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000161c8 JAL
        S.R1 = 0x161cc
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x161b4] = 6

EsoDoom.AotBlocks[0x161cc] = function(S)
        -- 0x000161cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000161d0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000161d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000161d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x161cc] = 4

EsoDoom.AotBlocks[0x161dc] = function(S)
        -- 0x000161dc LW
        S.R10 = S.mem[(S.R3 + (-948))] or 0
        -- 0x000161e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000161e4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000161e8 JAL
        S.R1 = 0x161ec
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x161dc] = 4

EsoDoom.AotBlocks[0x161e4] = function(S)
        -- 0x000161e4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000161e8 JAL
        S.R1 = 0x161ec
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x161e4] = 2

EsoDoom.AotBlocks[0x161ec] = function(S)
        -- 0x000161ec LW
        S.R10 = S.mem[(S.R3 + (-936))] or 0
        -- 0x000161f0 JAL
        S.R1 = 0x161f4
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x161ec] = 2

EsoDoom.AotBlocks[0x161f4] = function(S)
        -- 0x000161f4 LW
        S.R10 = S.mem[(S.R3 + (-940))] or 0
        -- 0x000161f8 JAL
        S.R1 = 0x161fc
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x161f4] = 2

EsoDoom.AotBlocks[0x161fc] = function(S)
        -- 0x000161fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016200 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016204 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00016208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x161fc] = 4

EsoDoom.AotBlocks[0x16200] = function(S)
        -- 0x00016200 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016204 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00016208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16200] = 3

EsoDoom.AotBlocks[0x1620c] = function(S)
        -- 0x0001620c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00016210 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00016214 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016218 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0001621c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00016220 ADD
        S.R8 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00016224 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00016228 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x0001622c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00016230 MUL
        do local a = S.R10; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016234 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00016238 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0001623c LW
        S.R11 = S.mem[(S.R3 + (-936))] or 0
        -- 0x00016240 LW
        S.R10 = S.mem[(S.R3 + (-944))] or 0
        -- 0x00016244 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00016248 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001624c MUL
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R18 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00016250 JAL
        S.R1 = 0x16254
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1620c] = 18

EsoDoom.AotBlocks[0x16254] = function(S)
        -- 0x00016254 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016258 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001625c LW
        S.R19 = S.mem[(S.R3 + (-936))] or 0
        -- 0x00016260 SLLI
        S.R18 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x00016264 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016268 JAL
        S.R1 = 0x1626c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x16254] = 6

EsoDoom.AotBlocks[0x1626c] = function(S)
        -- 0x0001626c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016270 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1643c else S.pc = 0x16274 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1626c] = 2

EsoDoom.AotBlocks[0x16274] = function(S)
        -- 0x00016274 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016278 BGE
        do local a = S.R21; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x164d0 else S.pc = 0x1627c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16274] = 2

EsoDoom.AotBlocks[0x1627c] = function(S)
        -- 0x0001627c ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016280 SLLI
        S.R21 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x00016284 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016288 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001628c SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00016290 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016294 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00016298 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001629c LH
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
        -- 0x000162a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000162a4 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000162a8 SH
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
        -- 0x000162ac ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x000162b0 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1629c else S.pc = 0x162b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1627c] = 14

EsoDoom.AotBlocks[0x1628c] = function(S)
        -- 0x0001628c SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00016290 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016294 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00016298 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001629c LH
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
        -- 0x000162a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000162a4 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000162a8 SH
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
        -- 0x000162ac ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x000162b0 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1629c else S.pc = 0x162b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1628c] = 10

EsoDoom.AotBlocks[0x1629c] = function(S)
        -- 0x0001629c LH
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
        -- 0x000162a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000162a4 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x000162a8 SH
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
        -- 0x000162ac ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x000162b0 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1629c else S.pc = 0x162b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1629c] = 6

EsoDoom.AotBlocks[0x162b4] = function(S)
        -- 0x000162b4 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000162b8 ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x000162bc ADD
        S.R16 = BitAnd((S.R16 + S.R8), 0xFFFFFFFF)
        -- 0x000162c0 BNE
        if S.R20 ~= S.R10 then S.pc = 0x1628c else S.pc = 0x162c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x162b4] = 4

EsoDoom.AotBlocks[0x162c4] = function(S)
        -- 0x000162c4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000162c8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000162cc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000162d0 JAL
        S.R1 = 0x162d4
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x162c4] = 4

EsoDoom.AotBlocks[0x162d4] = function(S)
        -- 0x000162d4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000162d8 JAL
        S.R1 = 0x162dc
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x162d4] = 2

EsoDoom.AotBlocks[0x162dc] = function(S)
        -- 0x000162dc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000162e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000162e4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000162e8 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x000162ec JAL
        S.R1 = 0x162f0
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x162dc] = 5

EsoDoom.AotBlocks[0x162f0] = function(S)
        -- 0x000162f0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000162f4 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000162f8 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000162fc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016300 SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00016304 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016308 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0001630c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016310 LH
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
        -- 0x00016314 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00016318 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0001631c SH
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
        -- 0x00016320 ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x00016324 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16310 else S.pc = 0x16328 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x162f0] = 14

EsoDoom.AotBlocks[0x16300] = function(S)
        -- 0x00016300 SLLI
        S.R15 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00016304 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016308 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0001630c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016310 LH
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
        -- 0x00016314 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00016318 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0001631c SH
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
        -- 0x00016320 ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x00016324 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16310 else S.pc = 0x16328 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16300] = 10

EsoDoom.AotBlocks[0x16310] = function(S)
        -- 0x00016310 LH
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
        -- 0x00016314 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00016318 ADDI
        S.R15 = BitAnd((S.R15 + (2)), 0xFFFFFFFF)
        -- 0x0001631c SH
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
        -- 0x00016320 ADD
        S.R13 = BitAnd((S.R13 + S.R21), 0xFFFFFFFF)
        -- 0x00016324 BLT
        do local a = S.R14; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16310 else S.pc = 0x16328 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16310] = 6

EsoDoom.AotBlocks[0x16328] = function(S)
        -- 0x00016328 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0001632c ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x00016330 ADD
        S.R16 = BitAnd((S.R16 + S.R8), 0xFFFFFFFF)
        -- 0x00016334 BNE
        if S.R20 ~= S.R10 then S.pc = 0x16300 else S.pc = 0x16338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16328] = 4

EsoDoom.AotBlocks[0x16338] = function(S)
        -- 0x00016338 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0001633c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016340 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00016344 JAL
        S.R1 = 0x16348
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x16338] = 4

EsoDoom.AotBlocks[0x16348] = function(S)
        -- 0x00016348 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001634c JAL
        S.R1 = 0x16350
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x16348] = 2

EsoDoom.AotBlocks[0x16350] = function(S)
        -- 0x00016350 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016354 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016358 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0001635c JAL
        S.R1 = 0x16360
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x16350] = 4

EsoDoom.AotBlocks[0x16360] = function(S)
        -- 0x00016360 SW
        S.mem[(S.R3 + (-948))] = S.R10
        -- 0x00016364 JAL
        S.R1 = 0x16368
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x16360] = 2

EsoDoom.AotBlocks[0x16368] = function(S)
        -- 0x00016368 LUI
        S.R15 = 0x80000000
        -- 0x0001636c ADDI
        S.R15 = BitAnd((S.R15 + (15)), 0xFFFFFFFF)
        -- 0x00016370 AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00016374 LW
        S.R14 = S.mem[(S.R3 + (-948))] or 0
        -- 0x00016378 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1642c else S.pc = 0x1637c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16368] = 5

EsoDoom.AotBlocks[0x1637c] = function(S)
        -- 0x0001637c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00016380 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00016384 LUI
        S.R18 = 0x55555000
        -- 0x00016388 ADDI
        S.R18 = BitAnd((S.R18 + (1366)), 0xFFFFFFFF)
        -- 0x0001638c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016390 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016394 ADDI
        S.R19 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x00016398 JAL
        S.pc = 0x163b0
        return
end
EsoDoom.AotBlockInsnCounts[0x1637c] = 8

EsoDoom.AotBlocks[0x16384] = function(S)
        -- 0x00016384 LUI
        S.R18 = 0x55555000
        -- 0x00016388 ADDI
        S.R18 = BitAnd((S.R18 + (1366)), 0xFFFFFFFF)
        -- 0x0001638c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016390 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016394 ADDI
        S.R19 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x00016398 JAL
        S.pc = 0x163b0
        return
end
EsoDoom.AotBlockInsnCounts[0x16384] = 6

EsoDoom.AotBlocks[0x1639c] = function(S)
        -- 0x0001639c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000163a0 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000163a4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000163a8 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x000163ac BEQ
        if S.R9 == S.R8 then S.pc = 0x16404 else S.pc = 0x163b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1639c] = 5

EsoDoom.AotBlocks[0x163a0] = function(S)
        -- 0x000163a0 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000163a4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000163a8 ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x000163ac BEQ
        if S.R9 == S.R8 then S.pc = 0x16404 else S.pc = 0x163b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x163a0] = 4

EsoDoom.AotBlocks[0x163b0] = function(S)
        -- 0x000163b0 JAL
        S.R1 = 0x163b4
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x163b0] = 1

EsoDoom.AotBlocks[0x163b4] = function(S)
        -- 0x000163b4 MULH
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x000163b8 LW
        S.R15 = S.mem[(S.R3 + (-948))] or 0
        -- 0x000163bc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000163c0 SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000163c4 ADD
        S.R12 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x000163c8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000163cc LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x000163d0 SUB
        S.R15 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x000163d4 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000163d8 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000163dc SUB
        S.R15 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x000163e0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000163e4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000163e8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1639c else S.pc = 0x163ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x163b4] = 14

EsoDoom.AotBlocks[0x163ec] = function(S)
        -- 0x000163ec BNE
        if S.R15 ~= S.R19 then S.pc = 0x163a0 else S.pc = 0x163f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x163ec] = 1

EsoDoom.AotBlocks[0x163f0] = function(S)
        -- 0x000163f0 ADDI
        S.R15 = BitAnd((S.R0 + (-15)), 0xFFFFFFFF)
        -- 0x000163f4 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000163f8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000163fc ADDI
        S.R20 = BitAnd((S.R20 + (4)), 0xFFFFFFFF)
        -- 0x00016400 BNE
        if S.R9 ~= S.R8 then S.pc = 0x163b0 else S.pc = 0x16404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x163f0] = 5

EsoDoom.AotBlocks[0x16404] = function(S)
        -- 0x00016404 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00016408 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0001640c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00016410 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00016414 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016418 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001641c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016420 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016424 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00016428 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16404] = 10

EsoDoom.AotBlocks[0x1642c] = function(S)
        -- 0x0001642c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00016430 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x00016434 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016438 JAL
        S.pc = 0x1637c
        return
end
EsoDoom.AotBlockInsnCounts[0x1642c] = 4

EsoDoom.AotBlocks[0x16430] = function(S)
        -- 0x00016430 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x00016434 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016438 JAL
        S.pc = 0x1637c
        return
end
EsoDoom.AotBlockInsnCounts[0x16430] = 3

EsoDoom.AotBlocks[0x1643c] = function(S)
        -- 0x0001643c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016440 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016444 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00016448 JAL
        S.R1 = 0x1644c
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1643c] = 4

EsoDoom.AotBlocks[0x1644c] = function(S)
        -- 0x0001644c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016450 JAL
        S.R1 = 0x16454
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x1644c] = 2

EsoDoom.AotBlocks[0x16454] = function(S)
        -- 0x00016454 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x00016458 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001645c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016460 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016464 JAL
        S.R1 = 0x16468
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x16454] = 5

EsoDoom.AotBlocks[0x16468] = function(S)
        -- 0x00016468 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001646c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016470 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016474 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016478 JAL
        S.R1 = 0x1647c
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x16468] = 5

EsoDoom.AotBlocks[0x1647c] = function(S)
        -- 0x0001647c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00016480 JAL
        S.R1 = 0x16484
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x1647c] = 2

EsoDoom.AotBlocks[0x16484] = function(S)
        -- 0x00016484 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016488 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001648c SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00016490 JAL
        S.R1 = 0x16494
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x16484] = 4

EsoDoom.AotBlocks[0x16494] = function(S)
        -- 0x00016494 SW
        S.mem[(S.R3 + (-948))] = S.R10
        -- 0x00016498 JAL
        S.R1 = 0x1649c
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x16494] = 2

EsoDoom.AotBlocks[0x1649c] = function(S)
        -- 0x0001649c LUI
        S.R15 = 0x80000000
        -- 0x000164a0 ADDI
        S.R15 = BitAnd((S.R15 + (15)), 0xFFFFFFFF)
        -- 0x000164a4 AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x000164a8 LW
        S.R14 = S.mem[(S.R3 + (-948))] or 0
        -- 0x000164ac BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x164bc else S.pc = 0x164b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1649c] = 5

EsoDoom.AotBlocks[0x164b0] = function(S)
        -- 0x000164b0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000164b4 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x000164b8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000164bc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000164c0 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000164c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000164c8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16384 else S.pc = 0x164cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x164b0] = 7

EsoDoom.AotBlocks[0x164bc] = function(S)
        -- 0x000164bc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000164c0 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x000164c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000164c8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16384 else S.pc = 0x164cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x164bc] = 4

EsoDoom.AotBlocks[0x164c4] = function(S)
        -- 0x000164c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000164c8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16384 else S.pc = 0x164cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x164c4] = 2

EsoDoom.AotBlocks[0x164cc] = function(S)
        -- 0x000164cc JAL
        S.pc = 0x16404
        return
end
EsoDoom.AotBlockInsnCounts[0x164cc] = 1

EsoDoom.AotBlocks[0x164d0] = function(S)
        -- 0x000164d0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000164d4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000164d8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000164dc JAL
        S.R1 = 0x164e0
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x164d0] = 4

EsoDoom.AotBlocks[0x164e0] = function(S)
        -- 0x000164e0 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000164e4 JAL
        S.R1 = 0x164e8
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x164e0] = 2

EsoDoom.AotBlocks[0x164e8] = function(S)
        -- 0x000164e8 LW
        S.R19 = S.mem[(S.R3 + (-940))] or 0
        -- 0x000164ec ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000164f0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000164f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000164f8 JAL
        S.R1 = 0x164fc
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x164e8] = 5

EsoDoom.AotBlocks[0x164fc] = function(S)
        -- 0x000164fc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016500 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016504 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016508 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001650c JAL
        S.R1 = 0x16510
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x164fc] = 5

EsoDoom.AotBlocks[0x16500] = function(S)
        -- 0x00016500 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016504 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016508 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001650c JAL
        S.R1 = 0x16510
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x16500] = 4

EsoDoom.AotBlocks[0x16510] = function(S)
        -- 0x00016510 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00016514 JAL
        S.R1 = 0x16518
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x16510] = 2

EsoDoom.AotBlocks[0x16518] = function(S)
        -- 0x00016518 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001651c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016520 SLLI
        S.R10 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00016524 JAL
        S.R1 = 0x16528
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x16518] = 4

EsoDoom.AotBlocks[0x16528] = function(S)
        -- 0x00016528 SW
        S.mem[(S.R3 + (-948))] = S.R10
        -- 0x0001652c JAL
        S.R1 = 0x16530
        S.pc = 0x1f62c
        return
end
EsoDoom.AotBlockInsnCounts[0x16528] = 2

EsoDoom.AotBlocks[0x16530] = function(S)
        -- 0x00016530 LUI
        S.R15 = 0x80000000
        -- 0x00016534 ADDI
        S.R15 = BitAnd((S.R15 + (15)), 0xFFFFFFFF)
        -- 0x00016538 AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0001653c LW
        S.R14 = S.mem[(S.R3 + (-948))] or 0
        -- 0x00016540 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16550 else S.pc = 0x16544 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16530] = 5

EsoDoom.AotBlocks[0x16544] = function(S)
        -- 0x00016544 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00016548 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xfffffff0), 0xFFFFFFFF)
        -- 0x0001654c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016550 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00016554 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00016558 JAL
        S.pc = 0x16404
        return
end
EsoDoom.AotBlockInsnCounts[0x16544] = 6

EsoDoom.AotBlocks[0x16550] = function(S)
        -- 0x00016550 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00016554 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00016558 JAL
        S.pc = 0x16404
        return
end
EsoDoom.AotBlockInsnCounts[0x16550] = 3

EsoDoom.AotBlocks[0x16558] = function(S)
        -- 0x00016558 JAL
        S.pc = 0x16404
        return
end
EsoDoom.AotBlockInsnCounts[0x16558] = 1

EsoDoom.AotBlocks[0x1655c] = function(S)
        -- 0x0001655c LUI
        S.R10 = 0x10000
        -- 0x00016560 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00016564 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016568 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0001656c ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x00016570 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00016574 JAL
        S.R1 = 0x16578
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x1655c] = 7

EsoDoom.AotBlocks[0x16578] = function(S)
        -- 0x00016578 SW
        S.mem[(S.R3 + (-936))] = S.R10
        -- 0x0001657c JAL
        S.R1 = 0x16580
        S.pc = 0x4b71c
        return
end
EsoDoom.AotBlockInsnCounts[0x16578] = 2

EsoDoom.AotBlocks[0x16580] = function(S)
        -- 0x00016580 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016584 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016588 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001658c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16580] = 4

EsoDoom.AotBlocks[0x16590] = function(S)
        -- 0x00016590 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00016594 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00016598 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001659c LUI
        S.R10 = 0x10000
        -- 0x000165a0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000165a4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000165a8 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000165ac ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000165b0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000165b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000165b8 ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x000165bc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000165c0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000165c4 JAL
        S.R1 = 0x165c8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x16590] = 14

EsoDoom.AotBlocks[0x165c0] = function(S)
        -- 0x000165c0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000165c4 JAL
        S.R1 = 0x165c8
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x165c0] = 2

EsoDoom.AotBlocks[0x165c8] = function(S)
        -- 0x000165c8 SW
        S.mem[(S.R3 + (-940))] = S.R10
        -- 0x000165cc JAL
        S.R1 = 0x165d0
        S.pc = 0x4b71c
        return
end
EsoDoom.AotBlockInsnCounts[0x165c8] = 2

EsoDoom.AotBlocks[0x165d0] = function(S)
        -- 0x000165d0 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000165d4 LW
        S.R14 = S.mem[(S.R3 + (-936))] or 0
        -- 0x000165d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000165dc ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000165e0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000165e4 JAL
        S.R1 = 0x165e8
        S.pc = 0x441ac
        return
end
EsoDoom.AotBlockInsnCounts[0x165d0] = 6

EsoDoom.AotBlocks[0x165e8] = function(S)
        -- 0x000165e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000165ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000165f0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000165f4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000165f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000165fc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00016600 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x165e8] = 7

EsoDoom.AotBlocks[0x165ec] = function(S)
        -- 0x000165ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000165f0 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000165f4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000165f8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000165fc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00016600 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x165ec] = 6

EsoDoom.AotBlocks[0x16604] = function(S)
        -- 0x00016604 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00016608 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001660c LW
        S.R12 = S.mem[(S.R3 + (-932))] or 0
        -- 0x00016610 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00016614 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00016618 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0001661c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00016620 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00016624 SLLI
        S.R8 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00016628 LUI
        S.R9 = 0x6b000
        -- 0x0001662c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00016630 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00016634 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00016638 ADDI
        S.R21 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001663c ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00016640 ADDI
        S.R9 = BitAnd((S.R9 + (-540)), 0xFFFFFFFF)
        -- 0x00016644 BNE
        if S.R12 ~= S.R0 then S.pc = 0x16674 else S.pc = 0x16648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16604] = 17

EsoDoom.AotBlocks[0x16648] = function(S)
        -- 0x00016648 SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0001664c LW
        S.R13 = S.mem[(S.R3 + (752))] or 0
        -- 0x00016650 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00016654 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016658 SW
        S.mem[(S.R3 + (-944))] = S.R13
        -- 0x0001665c ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00016660 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016664 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00016668 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001666c SW
        S.mem[(S.R3 + (-932))] = S.R14
        -- 0x00016670 JALR
        do local t = S.R15 + (0); S.R1 = 0x16674; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16648] = 11

EsoDoom.AotBlocks[0x16674] = function(S)
        -- 0x00016674 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00016678 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001667c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016680 ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00016684 JAL
        S.R1 = 0x16688
        S.pc = 0x43998
        return
end
EsoDoom.AotBlockInsnCounts[0x16674] = 5

EsoDoom.AotBlocks[0x16688] = function(S)
        -- 0x00016688 ADDI
        S.R15 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0001668c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016690 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00016694 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016698 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001669c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000166a0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000166a4 JALR
        do local t = S.R15 + (0); S.R1 = 0x166a8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16688] = 8

EsoDoom.AotBlocks[0x166fc] = function(S)
        -- 0x000166fc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00016700 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00016704 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00016708 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0001670c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016710 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00016714 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00016718 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0001671c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00016720 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00016724 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00016728 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0001672c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00016730 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00016734 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00016738 JAL
        S.R1 = 0x1673c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x166fc] = 16

EsoDoom.AotBlocks[0x1673c] = function(S)
        -- 0x0001673c LUI
        S.R15 = 0x80000000
        -- 0x00016740 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x00016744 LUI
        S.R11 = 0x498000
        -- 0x00016748 AND
        S.R15 = EsoDoom.BitAnd(S.R8, S.R15)
        -- 0x0001674c LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00016750 ADDI
        S.R11 = BitAnd((S.R11 + (-900)), 0xFFFFFFFF)
        -- 0x00016754 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16764 else S.pc = 0x16758 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1673c] = 7

EsoDoom.AotBlocks[0x16758] = function(S)
        -- 0x00016758 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001675c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffff80), 0xFFFFFFFF)
        -- 0x00016760 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00016764 SLLI
        S.R14 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00016768 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0001676c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00016770 LW
        S.R15 = S.mem[(S.R3 + (-1448))] or 0
        -- 0x00016774 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016778 LUI
        S.R8 = 0x498000
        -- 0x0001677c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016780 ADDI
        S.R8 = BitAnd((S.R8 + (-1924)), 0xFFFFFFFF)
        -- 0x00016784 SB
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
        -- 0x00016788 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001678c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016790 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16834 else S.pc = 0x16794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16758] = 15

EsoDoom.AotBlocks[0x16764] = function(S)
        -- 0x00016764 SLLI
        S.R14 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x00016768 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0001676c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00016770 LW
        S.R15 = S.mem[(S.R3 + (-1448))] or 0
        -- 0x00016774 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016778 LUI
        S.R8 = 0x498000
        -- 0x0001677c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016780 ADDI
        S.R8 = BitAnd((S.R8 + (-1924)), 0xFFFFFFFF)
        -- 0x00016784 SB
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
        -- 0x00016788 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001678c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016790 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16834 else S.pc = 0x16794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16764] = 12

EsoDoom.AotBlocks[0x16794] = function(S)
        -- 0x00016794 LW
        S.R15 = S.mem[(S.R3 + (-1456))] or 0
        -- 0x00016798 LUI
        S.R21 = 0x498000
        -- 0x0001679c ADDI
        S.R21 = BitAnd((S.R21 + (-1956)), 0xFFFFFFFF)
        -- 0x000167a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000167a4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000167a8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000167ac BEQ
        if S.R15 == S.R0 then S.pc = 0x16d38 else S.pc = 0x167b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16794] = 7

EsoDoom.AotBlocks[0x167b0] = function(S)
        -- 0x000167b0 LW
        S.R15 = S.mem[(S.R3 + (-1452))] or 0
        -- 0x000167b4 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000167b8 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000167bc BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1684c else S.pc = 0x167c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x167b0] = 4

EsoDoom.AotBlocks[0x167c0] = function(S)
        -- 0x000167c0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000167c4 LW
        S.R14 = S.mem[(S.R3 + (-1416))] or 0
        -- 0x000167c8 LW
        S.R15 = S.mem[(S.R3 + (-1420))] or 0
        -- 0x000167cc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000167d0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000167d4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000167d8 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000167dc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x000167e0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000167e4 LW
        S.R13 = S.mem[(S.R3 + (-888))] or 0
        -- 0x000167e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000167ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000167f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16884 else S.pc = 0x167f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167c0] = 13

EsoDoom.AotBlocks[0x167c4] = function(S)
        -- 0x000167c4 LW
        S.R14 = S.mem[(S.R3 + (-1416))] or 0
        -- 0x000167c8 LW
        S.R15 = S.mem[(S.R3 + (-1420))] or 0
        -- 0x000167cc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000167d0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000167d4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000167d8 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000167dc LW
        S.R10 = S.mem[(S.R14 + (0))] or 0
        -- 0x000167e0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000167e4 LW
        S.R13 = S.mem[(S.R3 + (-888))] or 0
        -- 0x000167e8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000167ec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000167f0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16884 else S.pc = 0x167f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167c4] = 12

EsoDoom.AotBlocks[0x167f4] = function(S)
        -- 0x000167f4 SW
        S.mem[(S.R3 + (-852))] = S.R0
        -- 0x000167f8 BEQ
        if S.R23 == S.R0 then S.pc = 0x168bc else S.pc = 0x167fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x167f4] = 2

EsoDoom.AotBlocks[0x167fc] = function(S)
        -- 0x000167fc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016800 BEQ
        if S.R11 == S.R0 then S.pc = 0x16818 else S.pc = 0x16804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x167fc] = 2

EsoDoom.AotBlocks[0x16800] = function(S)
        -- 0x00016800 BEQ
        if S.R11 == S.R0 then S.pc = 0x16818 else S.pc = 0x16804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16800] = 1

EsoDoom.AotBlocks[0x16804] = function(S)
        -- 0x00016804 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00016808 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0001680c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016810 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016814 SUB
        S.R20 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00016818 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16e50 else S.pc = 0x1681c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16804] = 6

EsoDoom.AotBlocks[0x16818] = function(S)
        -- 0x00016818 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16e50 else S.pc = 0x1681c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16818] = 1

EsoDoom.AotBlocks[0x1681c] = function(S)
        -- 0x0001681c ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00016820 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016824 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016828 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001682c ADD
        S.R20 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00016830 JAL
        S.pc = 0x1690c
        return
end
EsoDoom.AotBlockInsnCounts[0x1681c] = 6

EsoDoom.AotBlocks[0x16834] = function(S)
        -- 0x00016834 LUI
        S.R21 = 0x498000
        -- 0x00016838 ADDI
        S.R21 = BitAnd((S.R21 + (-1956)), 0xFFFFFFFF)
        -- 0x0001683c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016840 LW
        S.R15 = S.mem[(S.R3 + (-1452))] or 0
        -- 0x00016844 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00016848 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x167c0 else S.pc = 0x1684c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16834] = 6

EsoDoom.AotBlocks[0x16840] = function(S)
        -- 0x00016840 LW
        S.R15 = S.mem[(S.R3 + (-1452))] or 0
        -- 0x00016844 ADDI
        S.R14 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00016848 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x167c0 else S.pc = 0x1684c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16840] = 3

EsoDoom.AotBlocks[0x1684c] = function(S)
        -- 0x0001684c LW
        S.R14 = S.mem[(S.R3 + (-1684))] or 0
        -- 0x00016850 ADDI
        S.R13 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00016854 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x167c0 else S.pc = 0x16858 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1684c] = 3

EsoDoom.AotBlocks[0x16858] = function(S)
        -- 0x00016858 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001685c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016860 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016864 BNE
        if S.R15 ~= S.R0 then S.pc = 0x167c0 else S.pc = 0x16868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16858] = 4

EsoDoom.AotBlocks[0x16868] = function(S)
        -- 0x00016868 LUI
        S.R15 = 0x498000
        -- 0x0001686c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016870 ADDI
        S.R15 = BitAnd((S.R15 + (-2040)), 0xFFFFFFFF)
        -- 0x00016874 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00016878 LW
        S.R18 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001687c SLTU
        S.R18 = (S.R0 < S.R18) and 1 or 0
        -- 0x00016880 JAL
        S.pc = 0x167c4
        return
end
EsoDoom.AotBlockInsnCounts[0x16868] = 7

EsoDoom.AotBlocks[0x16884] = function(S)
        -- 0x00016884 LW
        S.R15 = S.mem[(S.R3 + (-852))] or 0
        -- 0x00016888 LW
        S.R17 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x0001688c ADDI
        S.R16 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00016890 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00016894 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00016898 SW
        S.mem[(S.R3 + (-852))] = S.R15
        -- 0x0001689c BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x171d4 else S.pc = 0x168a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16884] = 7

EsoDoom.AotBlocks[0x168a0] = function(S)
        -- 0x000168a0 BEQ
        if S.R23 == S.R0 then S.pc = 0x16e28 else S.pc = 0x168a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168a0] = 1

EsoDoom.AotBlocks[0x168a4] = function(S)
        -- 0x000168a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x167fc else S.pc = 0x168a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168a4] = 1

EsoDoom.AotBlocks[0x168a8] = function(S)
        -- 0x000168a8 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x000168ac SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000168b0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000168b4 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168b8 JAL
        S.pc = 0x16800
        return
end
EsoDoom.AotBlockInsnCounts[0x168a8] = 5

EsoDoom.AotBlocks[0x168bc] = function(S)
        -- 0x000168bc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000168c0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000168c4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000168c8 BEQ
        if S.R11 == S.R0 then S.pc = 0x168e8 else S.pc = 0x168cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x168bc] = 4

EsoDoom.AotBlocks[0x168c8] = function(S)
        -- 0x000168c8 BEQ
        if S.R11 == S.R0 then S.pc = 0x168e8 else S.pc = 0x168cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x168c8] = 1

EsoDoom.AotBlocks[0x168cc] = function(S)
        -- 0x000168cc LUI
        S.R15 = 0x484000
        -- 0x000168d0 ADDI
        S.R15 = BitAnd((S.R15 + (1692)), 0xFFFFFFFF)
        -- 0x000168d4 SLLI
        S.R11 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000168d8 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000168dc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000168e0 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000168e4 SH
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
        -- 0x000168e8 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16e6c else S.pc = 0x168ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x168cc] = 8

EsoDoom.AotBlocks[0x168e8] = function(S)
        -- 0x000168e8 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16e6c else S.pc = 0x168ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x168e8] = 1

EsoDoom.AotBlocks[0x168ec] = function(S)
        -- 0x000168ec LUI
        S.R13 = 0x484000
        -- 0x000168f0 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000168f4 ADDI
        S.R14 = BitAnd((S.R13 + (1692)), 0xFFFFFFFF)
        -- 0x000168f8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000168fc LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00016900 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00016904 SH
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
        -- 0x00016908 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001690c LW
        S.R15 = S.mem[(S.R3 + (-1424))] or 0
        -- 0x00016910 ADDI
        S.R22 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00016914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016918 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001691c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016920 BEQ
        if S.R15 == S.R0 then S.pc = 0x16df0 else S.pc = 0x16924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x168ec] = 14

EsoDoom.AotBlocks[0x16908] = function(S)
        -- 0x00016908 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001690c LW
        S.R15 = S.mem[(S.R3 + (-1424))] or 0
        -- 0x00016910 ADDI
        S.R22 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00016914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016918 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001691c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016920 BEQ
        if S.R15 == S.R0 then S.pc = 0x16df0 else S.pc = 0x16924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16908] = 7

EsoDoom.AotBlocks[0x1690c] = function(S)
        -- 0x0001690c LW
        S.R15 = S.mem[(S.R3 + (-1424))] or 0
        -- 0x00016910 ADDI
        S.R22 = BitAnd((S.R3 + (-1740)), 0xFFFFFFFF)
        -- 0x00016914 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016918 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001691c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016920 BEQ
        if S.R15 == S.R0 then S.pc = 0x16df0 else S.pc = 0x16924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1690c] = 6

EsoDoom.AotBlocks[0x16924] = function(S)
        -- 0x00016924 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016928 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0001692c LW
        S.R19 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016930 LW
        S.R15 = S.mem[(S.R3 + (-1428))] or 0
        -- 0x00016934 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016938 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001693c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016940 BEQ
        if S.R15 == S.R0 then S.pc = 0x16954 else S.pc = 0x16944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16924] = 8

EsoDoom.AotBlocks[0x16930] = function(S)
        -- 0x00016930 LW
        S.R15 = S.mem[(S.R3 + (-1428))] or 0
        -- 0x00016934 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016938 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001693c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016940 BEQ
        if S.R15 == S.R0 then S.pc = 0x16954 else S.pc = 0x16944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16930] = 5

EsoDoom.AotBlocks[0x16944] = function(S)
        -- 0x00016944 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016948 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0001694c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016950 SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00016954 LW
        S.R15 = S.mem[(S.R3 + (-892))] or 0
        -- 0x00016958 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16df8 else S.pc = 0x1695c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16944] = 6

EsoDoom.AotBlocks[0x16954] = function(S)
        -- 0x00016954 LW
        S.R15 = S.mem[(S.R3 + (-892))] or 0
        -- 0x00016958 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16df8 else S.pc = 0x1695c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16954] = 2

EsoDoom.AotBlocks[0x1695c] = function(S)
        -- 0x0001695c BEQ
        if S.R15 == S.R0 then S.pc = 0x16970 else S.pc = 0x16960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1695c] = 1

EsoDoom.AotBlocks[0x16960] = function(S)
        -- 0x00016960 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016964 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016968 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001696c SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00016970 LW
        S.R15 = S.mem[(S.R3 + (-1432))] or 0
        -- 0x00016974 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016978 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001697c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016980 BNE
        if S.R15 ~= S.R0 then S.pc = 0x169b4 else S.pc = 0x16984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16960] = 9

EsoDoom.AotBlocks[0x16970] = function(S)
        -- 0x00016970 LW
        S.R15 = S.mem[(S.R3 + (-1432))] or 0
        -- 0x00016974 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016978 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0001697c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016980 BNE
        if S.R15 ~= S.R0 then S.pc = 0x169b4 else S.pc = 0x16984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16970] = 5

EsoDoom.AotBlocks[0x16984] = function(S)
        -- 0x00016984 LW
        S.R15 = S.mem[(S.R3 + (-1688))] or 0
        -- 0x00016988 LUI
        S.R14 = 0x498000
        -- 0x0001698c ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016990 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016994 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016998 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001699c BNE
        if S.R15 ~= S.R0 then S.pc = 0x169b4 else S.pc = 0x169a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16984] = 7

EsoDoom.AotBlocks[0x1699c] = function(S)
        -- 0x0001699c BNE
        if S.R15 ~= S.R0 then S.pc = 0x169b4 else S.pc = 0x169a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1699c] = 1

EsoDoom.AotBlocks[0x169a0] = function(S)
        -- 0x000169a0 LW
        S.R15 = S.mem[(S.R3 + (-1464))] or 0
        -- 0x000169a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169a8 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000169ac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x16e90 else S.pc = 0x169b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x169a0] = 5

EsoDoom.AotBlocks[0x169b4] = function(S)
        -- 0x000169b4 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x000169b8 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000169bc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000169c0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169c4 SUB
        S.R20 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x000169c8 LW
        S.R15 = S.mem[(S.R3 + (-1436))] or 0
        -- 0x000169cc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169d0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000169d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16a0c else S.pc = 0x169dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x169b4] = 10

EsoDoom.AotBlocks[0x169c8] = function(S)
        -- 0x000169c8 LW
        S.R15 = S.mem[(S.R3 + (-1436))] or 0
        -- 0x000169cc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169d0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000169d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169d8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16a0c else S.pc = 0x169dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x169c8] = 5

EsoDoom.AotBlocks[0x169dc] = function(S)
        -- 0x000169dc LW
        S.R15 = S.mem[(S.R3 + (-1692))] or 0
        -- 0x000169e0 LUI
        S.R14 = 0x498000
        -- 0x000169e4 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x000169e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000169ec ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000169f0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000169f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16a0c else S.pc = 0x169f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x169dc] = 7

EsoDoom.AotBlocks[0x169f8] = function(S)
        -- 0x000169f8 LW
        S.R15 = S.mem[(S.R3 + (-1468))] or 0
        -- 0x000169fc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a00 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016a04 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a08 BEQ
        if S.R15 == S.R0 then S.pc = 0x16e9c else S.pc = 0x16a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x169f8] = 5

EsoDoom.AotBlocks[0x16a0c] = function(S)
        -- 0x00016a0c ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00016a10 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016a14 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016a18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a1c ADD
        S.R20 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00016a20 JAL
        S.R1 = 0x16a24
        S.pc = 0x1b224
        return
end
EsoDoom.AotBlockInsnCounts[0x16a0c] = 6

EsoDoom.AotBlocks[0x16a20] = function(S)
        -- 0x00016a20 JAL
        S.R1 = 0x16a24
        S.pc = 0x1b224
        return
end
EsoDoom.AotBlockInsnCounts[0x16a20] = 1

EsoDoom.AotBlocks[0x16a24] = function(S)
        -- 0x00016a24 LW
        S.R15 = S.mem[(S.R3 + (-1440))] or 0
        -- 0x00016a28 SB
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
        -- 0x00016a2c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a30 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a34 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a38 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d8c else S.pc = 0x16a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a24] = 6

EsoDoom.AotBlocks[0x16a3c] = function(S)
        -- 0x00016a3c LW
        S.R15 = S.mem[(S.R3 + (-584))] or 0
        -- 0x00016a40 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a44 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016a48 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d8c else S.pc = 0x16a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a3c] = 5

EsoDoom.AotBlocks[0x16a50] = function(S)
        -- 0x00016a50 LW
        S.R15 = S.mem[(S.R3 + (-600))] or 0
        -- 0x00016a54 LUI
        S.R14 = 0x498000
        -- 0x00016a58 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016a5c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a60 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016a64 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d8c else S.pc = 0x16a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a50] = 7

EsoDoom.AotBlocks[0x16a6c] = function(S)
        -- 0x00016a6c LW
        S.R15 = S.mem[(S.R3 + (-1444))] or 0
        -- 0x00016a70 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a74 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016a78 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d78 else S.pc = 0x16a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a6c] = 5

EsoDoom.AotBlocks[0x16a80] = function(S)
        -- 0x00016a80 LW
        S.R15 = S.mem[(S.R3 + (-1680))] or 0
        -- 0x00016a84 LUI
        S.R14 = 0x498000
        -- 0x00016a88 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016a8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016a90 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016a94 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016a98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d78 else S.pc = 0x16a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a80] = 7

EsoDoom.AotBlocks[0x16a9c] = function(S)
        -- 0x00016a9c LW
        S.R15 = S.mem[(S.R3 + (-1476))] or 0
        -- 0x00016aa0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016aa4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016aa8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016aac BNE
        if S.R15 ~= S.R0 then S.pc = 0x16d78 else S.pc = 0x16ab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16a9c] = 5

EsoDoom.AotBlocks[0x16ab0] = function(S)
        -- 0x00016ab0 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x00016ab4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16ac0 else S.pc = 0x16ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ab0] = 2

EsoDoom.AotBlocks[0x16ab8] = function(S)
        -- 0x00016ab8 LW
        S.R11 = S.mem[(S.R3 + (-848))] or 0
        -- 0x00016abc BNE
        if S.R11 ~= S.R0 then S.pc = 0x16eb4 else S.pc = 0x16ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ab8] = 2

EsoDoom.AotBlocks[0x16ac0] = function(S)
        -- 0x00016ac0 LW
        S.R15 = S.mem[(S.R3 + (-1508))] or 0
        -- 0x00016ac4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016ac8 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016acc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016ad0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16e0c else S.pc = 0x16ad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ac0] = 5

EsoDoom.AotBlocks[0x16ad4] = function(S)
        -- 0x00016ad4 LW
        S.R15 = S.mem[(S.R3 + (-1512))] or 0
        -- 0x00016ad8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016adc ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016ae0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016ae4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x170b0 else S.pc = 0x16ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ad4] = 5

EsoDoom.AotBlocks[0x16ae8] = function(S)
        -- 0x00016ae8 LW
        S.R15 = S.mem[(S.R3 + (-1516))] or 0
        -- 0x00016aec SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016af0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016af4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016af8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x170b8 else S.pc = 0x16afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ae8] = 5

EsoDoom.AotBlocks[0x16afc] = function(S)
        -- 0x00016afc LW
        S.R15 = S.mem[(S.R3 + (-1520))] or 0
        -- 0x00016b00 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b04 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016b08 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b0c BNE
        if S.R15 ~= S.R0 then S.pc = 0x170c0 else S.pc = 0x16b10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16afc] = 5

EsoDoom.AotBlocks[0x16b10] = function(S)
        -- 0x00016b10 LW
        S.R15 = S.mem[(S.R3 + (-1524))] or 0
        -- 0x00016b14 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b18 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016b1c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b20 BNE
        if S.R15 ~= S.R0 then S.pc = 0x170c8 else S.pc = 0x16b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b10] = 5

EsoDoom.AotBlocks[0x16b24] = function(S)
        -- 0x00016b24 LW
        S.R15 = S.mem[(S.R3 + (-1528))] or 0
        -- 0x00016b28 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b2c ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016b30 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x170d0 else S.pc = 0x16b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b24] = 5

EsoDoom.AotBlocks[0x16b38] = function(S)
        -- 0x00016b38 LW
        S.R15 = S.mem[(S.R3 + (-1532))] or 0
        -- 0x00016b3c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b40 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016b44 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b48 BNE
        if S.R15 ~= S.R0 then S.pc = 0x170d8 else S.pc = 0x16b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b38] = 5

EsoDoom.AotBlocks[0x16b4c] = function(S)
        -- 0x00016b4c LW
        S.R15 = S.mem[(S.R3 + (-1536))] or 0
        -- 0x00016b50 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00016b54 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b58 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00016b5c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00016b60 BNE
        if S.R15 ~= S.R0 then S.pc = 0x16e10 else S.pc = 0x16b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b4c] = 6

EsoDoom.AotBlocks[0x16b64] = function(S)
        -- 0x00016b64 LW
        S.R15 = S.mem[(S.R3 + (-1460))] or 0
        -- 0x00016b68 SW
        S.mem[(S.R3 + (-848))] = S.R0
        -- 0x00016b6c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b70 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016b74 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b78 BEQ
        if S.R11 == S.R0 then S.pc = 0x16b8c else S.pc = 0x16b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b64] = 6

EsoDoom.AotBlocks[0x16b7c] = function(S)
        -- 0x00016b7c SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016b80 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016b84 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b88 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016b8c LW
        S.R15 = S.mem[(S.R3 + (-1472))] or 0
        -- 0x00016b90 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b94 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016b98 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b9c BEQ
        if S.R15 == S.R0 then S.pc = 0x16bb0 else S.pc = 0x16ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b7c] = 9

EsoDoom.AotBlocks[0x16b8c] = function(S)
        -- 0x00016b8c LW
        S.R15 = S.mem[(S.R3 + (-1472))] or 0
        -- 0x00016b90 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016b94 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016b98 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016b9c BEQ
        if S.R15 == S.R0 then S.pc = 0x16bb0 else S.pc = 0x16ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16b8c] = 5

EsoDoom.AotBlocks[0x16ba0] = function(S)
        -- 0x00016ba0 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016ba4 ADD
        S.R18 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00016ba8 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x00016bac SUB
        S.R19 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00016bb0 LW
        S.R15 = S.mem[(S.R3 + (-1708))] or 0
        -- 0x00016bb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16c4c else S.pc = 0x16bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ba0] = 6

EsoDoom.AotBlocks[0x16bb0] = function(S)
        -- 0x00016bb0 LW
        S.R15 = S.mem[(S.R3 + (-1708))] or 0
        -- 0x00016bb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16c4c else S.pc = 0x16bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bb0] = 2

EsoDoom.AotBlocks[0x16bb8] = function(S)
        -- 0x00016bb8 LW
        S.R12 = S.mem[(S.R3 + (-868))] or 0
        -- 0x00016bbc LW
        S.R15 = S.mem[(S.R3 + (-864))] or 0
        -- 0x00016bc0 BEQ
        if S.R11 == S.R12 then S.pc = 0x16d58 else S.pc = 0x16bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bb8] = 3

EsoDoom.AotBlocks[0x16bc4] = function(S)
        -- 0x00016bc4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016bc8 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16d58 else S.pc = 0x16bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bc4] = 2

EsoDoom.AotBlocks[0x16bcc] = function(S)
        -- 0x00016bcc SW
        S.mem[(S.R3 + (-868))] = S.R11
        -- 0x00016bd0 LW
        S.R15 = S.mem[(S.R3 + (-872))] or 0
        -- 0x00016bd4 BEQ
        if S.R11 == S.R0 then S.pc = 0x16be0 else S.pc = 0x16bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bcc] = 3

EsoDoom.AotBlocks[0x16bd8] = function(S)
        -- 0x00016bd8 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00016bdc SW
        S.mem[(S.R3 + (-872))] = S.R15
        -- 0x00016be0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016be4 BEQ
        if S.R15 == S.R12 then S.pc = 0x1703c else S.pc = 0x16be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bd8] = 4

EsoDoom.AotBlocks[0x16be0] = function(S)
        -- 0x00016be0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016be4 BEQ
        if S.R15 == S.R12 then S.pc = 0x1703c else S.pc = 0x16be8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16be0] = 2

EsoDoom.AotBlocks[0x16be8] = function(S)
        -- 0x00016be8 SW
        S.mem[(S.R3 + (-864))] = S.R0
        -- 0x00016bec LW
        S.R15 = S.mem[(S.R3 + (-1456))] or 0
        -- 0x00016bf0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016bf4 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016bf8 LW
        S.R14 = S.mem[(S.R21 + (0))] or 0
        -- 0x00016bfc LW
        S.R15 = S.mem[(S.R3 + (-876))] or 0
        -- 0x00016c00 LW
        S.R13 = S.mem[(S.R3 + (-880))] or 0
        -- 0x00016c04 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16c24 else S.pc = 0x16c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16be8] = 8

EsoDoom.AotBlocks[0x16bec] = function(S)
        -- 0x00016bec LW
        S.R15 = S.mem[(S.R3 + (-1456))] or 0
        -- 0x00016bf0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016bf4 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00016bf8 LW
        S.R14 = S.mem[(S.R21 + (0))] or 0
        -- 0x00016bfc LW
        S.R15 = S.mem[(S.R3 + (-876))] or 0
        -- 0x00016c00 LW
        S.R13 = S.mem[(S.R3 + (-880))] or 0
        -- 0x00016c04 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16c24 else S.pc = 0x16c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16bec] = 7

EsoDoom.AotBlocks[0x16c00] = function(S)
        -- 0x00016c00 LW
        S.R13 = S.mem[(S.R3 + (-880))] or 0
        -- 0x00016c04 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16c24 else S.pc = 0x16c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c00] = 2

EsoDoom.AotBlocks[0x16c08] = function(S)
        -- 0x00016c08 LW
        S.R14 = S.mem[(S.R3 + (-1676))] or 0
        -- 0x00016c0c LUI
        S.R12 = 0x498000
        -- 0x00016c10 ADDI
        S.R12 = BitAnd((S.R12 + (-2040)), 0xFFFFFFFF)
        -- 0x00016c14 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016c18 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00016c1c LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00016c20 BEQ
        if S.R14 == S.R0 then S.pc = 0x16d9c else S.pc = 0x16c24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c08] = 7

EsoDoom.AotBlocks[0x16c24] = function(S)
        -- 0x00016c24 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016c28 BEQ
        if S.R13 == S.R14 then S.pc = 0x16da8 else S.pc = 0x16c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c24] = 2

EsoDoom.AotBlocks[0x16c2c] = function(S)
        -- 0x00016c2c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16da8 else S.pc = 0x16c30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c2c] = 1

EsoDoom.AotBlocks[0x16c30] = function(S)
        -- 0x00016c30 LW
        S.R15 = S.mem[(S.R3 + (-884))] or 0
        -- 0x00016c34 SW
        S.mem[(S.R3 + (-880))] = S.R14
        -- 0x00016c38 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016c3c SW
        S.mem[(S.R3 + (-884))] = S.R15
        -- 0x00016c40 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016c44 BEQ
        if S.R15 == S.R14 then S.pc = 0x17028 else S.pc = 0x16c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c30] = 6

EsoDoom.AotBlocks[0x16c40] = function(S)
        -- 0x00016c40 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016c44 BEQ
        if S.R15 == S.R14 then S.pc = 0x17028 else S.pc = 0x16c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c40] = 2

EsoDoom.AotBlocks[0x16c48] = function(S)
        -- 0x00016c48 SW
        S.mem[(S.R3 + (-876))] = S.R0
        -- 0x00016c4c LW
        S.R15 = S.mem[(S.R3 + (-860))] or 0
        -- 0x00016c50 LW
        S.R14 = S.mem[(S.R3 + (-856))] or 0
        -- 0x00016c54 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016c58 BEQ
        if S.R23 == S.R0 then S.pc = 0x16dd4 else S.pc = 0x16c5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c48] = 5

EsoDoom.AotBlocks[0x16c4c] = function(S)
        -- 0x00016c4c LW
        S.R15 = S.mem[(S.R3 + (-860))] or 0
        -- 0x00016c50 LW
        S.R14 = S.mem[(S.R3 + (-856))] or 0
        -- 0x00016c54 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016c58 BEQ
        if S.R23 == S.R0 then S.pc = 0x16dd4 else S.pc = 0x16c5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c4c] = 4

EsoDoom.AotBlocks[0x16c5c] = function(S)
        -- 0x00016c5c SLLI
        S.R11 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00016c60 ADD
        S.R20 = BitAnd((S.R20 + S.R11), 0xFFFFFFFF)
        -- 0x00016c64 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16c6c else S.pc = 0x16c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c5c] = 3

EsoDoom.AotBlocks[0x16c64] = function(S)
        -- 0x00016c64 BNE
        if S.R14 ~= S.R0 then S.pc = 0x16c6c else S.pc = 0x16c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c64] = 1

EsoDoom.AotBlocks[0x16c68] = function(S)
        -- 0x00016c68 SW
        S.mem[(S.R3 + (-844))] = S.R0
        -- 0x00016c6c LW
        S.R14 = S.mem[(S.R22 + (4))] or 0
        -- 0x00016c70 SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00016c74 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x00016c78 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16de8 else S.pc = 0x16c7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c68] = 5

EsoDoom.AotBlocks[0x16c6c] = function(S)
        -- 0x00016c6c LW
        S.R14 = S.mem[(S.R22 + (4))] or 0
        -- 0x00016c70 SW
        S.mem[(S.R3 + (-860))] = S.R0
        -- 0x00016c74 SW
        S.mem[(S.R3 + (-856))] = S.R0
        -- 0x00016c78 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16de8 else S.pc = 0x16c7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c6c] = 4

EsoDoom.AotBlocks[0x16c7c] = function(S)
        -- 0x00016c7c SUB
        S.R12 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00016c80 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16c88 else S.pc = 0x16c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c7c] = 2

EsoDoom.AotBlocks[0x16c84] = function(S)
        -- 0x00016c84 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00016c88 BLT
        do local a = S.R14; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16c98 else S.pc = 0x16c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c84] = 2

EsoDoom.AotBlocks[0x16c88] = function(S)
        -- 0x00016c88 BLT
        do local a = S.R14; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16c98 else S.pc = 0x16c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c88] = 1

EsoDoom.AotBlocks[0x16c8c] = function(S)
        -- 0x00016c8c SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00016c90 BGE
        do local a = S.R14; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16c98 else S.pc = 0x16c94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c8c] = 2

EsoDoom.AotBlocks[0x16c94] = function(S)
        -- 0x00016c94 ADDI
        S.R14 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00016c98 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016c9c LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016ca0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00016ca4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016ca8 SB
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
        -- 0x00016cac SB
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
        -- 0x00016cb0 LW
        S.R15 = S.mem[(S.R3 + (-740))] or 0
        -- 0x00016cb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16cc4 else S.pc = 0x16cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c94] = 9

EsoDoom.AotBlocks[0x16c98] = function(S)
        -- 0x00016c98 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016c9c LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016ca0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00016ca4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016ca8 SB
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
        -- 0x00016cac SB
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
        -- 0x00016cb0 LW
        S.R15 = S.mem[(S.R3 + (-740))] or 0
        -- 0x00016cb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16cc4 else S.pc = 0x16cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16c98] = 8

EsoDoom.AotBlocks[0x16cb8] = function(S)
        -- 0x00016cb8 ADDI
        S.R15 = BitAnd((S.R0 + (-127)), 0xFFFFFFFF)
        -- 0x00016cbc SW
        S.mem[(S.R3 + (-740))] = S.R0
        -- 0x00016cc0 SB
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
        -- 0x00016cc4 LW
        S.R15 = S.mem[(S.R3 + (-744))] or 0
        -- 0x00016cc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x16ce0 else S.pc = 0x16ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16cb8] = 5

EsoDoom.AotBlocks[0x16cc4] = function(S)
        -- 0x00016cc4 LW
        S.R15 = S.mem[(S.R3 + (-744))] or 0
        -- 0x00016cc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x16ce0 else S.pc = 0x16ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16cc4] = 2

EsoDoom.AotBlocks[0x16ccc] = function(S)
        -- 0x00016ccc LW
        S.R15 = S.mem[(S.R3 + (-900))] or 0
        -- 0x00016cd0 SW
        S.mem[(S.R3 + (-744))] = S.R0
        -- 0x00016cd4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016cd8 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffff82), 0xFFFFFFFF)
        -- 0x00016cdc SB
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
        -- 0x00016ce0 LW
        S.R15 = S.mem[(S.R3 + (-812))] or 0
        -- 0x00016ce4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16d08 else S.pc = 0x16ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ccc] = 7

EsoDoom.AotBlocks[0x16ce0] = function(S)
        -- 0x00016ce0 LW
        S.R15 = S.mem[(S.R3 + (-812))] or 0
        -- 0x00016ce4 BEQ
        if S.R15 == S.R0 then S.pc = 0x16d08 else S.pc = 0x16ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ce0] = 2

EsoDoom.AotBlocks[0x16ce8] = function(S)
        -- 0x00016ce8 LHU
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
        -- 0x00016cec LHU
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
        -- 0x00016cf0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016cf4 ADDI
        S.R14 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x00016cf8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffff00)
        -- 0x00016cfc SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00016d00 SH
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
        -- 0x00016d04 SH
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
        -- 0x00016d08 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00016d0c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00016d10 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00016d14 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00016d18 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016d1c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00016d20 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016d24 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016d28 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016d2c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00016d30 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00016d34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ce8] = 20

EsoDoom.AotBlocks[0x16d08] = function(S)
        -- 0x00016d08 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00016d0c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00016d10 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00016d14 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00016d18 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00016d1c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00016d20 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00016d24 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00016d28 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00016d2c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00016d30 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00016d34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16d08] = 12

EsoDoom.AotBlocks[0x16d38] = function(S)
        -- 0x00016d38 LW
        S.R15 = S.mem[(S.R3 + (-1676))] or 0
        -- 0x00016d3c LUI
        S.R14 = 0x498000
        -- 0x00016d40 ADDI
        S.R14 = BitAnd((S.R14 + (-2040)), 0xFFFFFFFF)
        -- 0x00016d44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00016d48 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016d4c LW
        S.R23 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016d50 SLTU
        S.R23 = (S.R0 < S.R23) and 1 or 0
        -- 0x00016d54 JAL
        S.pc = 0x16840
        return
end
EsoDoom.AotBlockInsnCounts[0x16d38] = 8

EsoDoom.AotBlocks[0x16d58] = function(S)
        -- 0x00016d58 LW
        S.R11 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00016d5c ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00016d60 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00016d64 SW
        S.mem[(S.R3 + (-864))] = S.R15
        -- 0x00016d68 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16bec else S.pc = 0x16d6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16d58] = 5

EsoDoom.AotBlocks[0x16d6c] = function(S)
        -- 0x00016d6c SW
        S.mem[(S.R3 + (-868))] = S.R0
        -- 0x00016d70 SW
        S.mem[(S.R3 + (-872))] = S.R0
        -- 0x00016d74 JAL
        S.pc = 0x16bec
        return
end
EsoDoom.AotBlockInsnCounts[0x16d6c] = 3

EsoDoom.AotBlocks[0x16d78] = function(S)
        -- 0x00016d78 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016d7c SW
        S.mem[(S.R3 + (-872))] = S.R0
        -- 0x00016d80 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x00016d84 SB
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
        -- 0x00016d88 JAL
        S.pc = 0x16ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x16d78] = 5

EsoDoom.AotBlocks[0x16d8c] = function(S)
        -- 0x00016d8c LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016d90 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00016d94 SB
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
        -- 0x00016d98 JAL
        S.pc = 0x16a6c
        return
end
EsoDoom.AotBlockInsnCounts[0x16d8c] = 4

EsoDoom.AotBlocks[0x16d9c] = function(S)
        -- 0x00016d9c BEQ
        if S.R13 == S.R0 then S.pc = 0x16da8 else S.pc = 0x16da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16d9c] = 1

EsoDoom.AotBlocks[0x16da0] = function(S)
        -- 0x00016da0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016da4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x170a4 else S.pc = 0x16da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16da0] = 2

EsoDoom.AotBlocks[0x16da8] = function(S)
        -- 0x00016da8 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00016dac ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00016db0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00016db4 SW
        S.mem[(S.R3 + (-876))] = S.R15
        -- 0x00016db8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x16c4c else S.pc = 0x16dbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16da8] = 5

EsoDoom.AotBlocks[0x16dbc] = function(S)
        -- 0x00016dbc SW
        S.mem[(S.R3 + (-884))] = S.R0
        -- 0x00016dc0 LW
        S.R15 = S.mem[(S.R3 + (-860))] or 0
        -- 0x00016dc4 SW
        S.mem[(S.R3 + (-880))] = S.R0
        -- 0x00016dc8 LW
        S.R14 = S.mem[(S.R3 + (-856))] or 0
        -- 0x00016dcc ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016dd0 BNE
        if S.R23 ~= S.R0 then S.pc = 0x16c5c else S.pc = 0x16dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16dbc] = 6

EsoDoom.AotBlocks[0x16dd4] = function(S)
        -- 0x00016dd4 LHU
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
        -- 0x00016dd8 SLLI
        S.R10 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00016ddc SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00016de0 SH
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
        -- 0x00016de4 JAL
        S.pc = 0x16c64
        return
end
EsoDoom.AotBlockInsnCounts[0x16dd4] = 5

EsoDoom.AotBlocks[0x16de8] = function(S)
        -- 0x00016de8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00016dec JAL
        S.pc = 0x16c88
        return
end
EsoDoom.AotBlockInsnCounts[0x16de8] = 2

EsoDoom.AotBlocks[0x16df0] = function(S)
        -- 0x00016df0 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016df4 JAL
        S.pc = 0x16930
        return
end
EsoDoom.AotBlockInsnCounts[0x16df0] = 2

EsoDoom.AotBlocks[0x16df8] = function(S)
        -- 0x00016df8 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016dfc ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x00016e00 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016e04 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00016e08 JAL
        S.pc = 0x16970
        return
end
EsoDoom.AotBlockInsnCounts[0x16df8] = 5

EsoDoom.AotBlocks[0x16e0c] = function(S)
        -- 0x00016e0c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016e10 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016e14 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016e18 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00016e1c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00016e20 SB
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
        -- 0x00016e24 JAL
        S.pc = 0x16b64
        return
end
EsoDoom.AotBlockInsnCounts[0x16e0c] = 7

EsoDoom.AotBlocks[0x16e10] = function(S)
        -- 0x00016e10 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016e14 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00016e18 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00016e1c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00016e20 SB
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
        -- 0x00016e24 JAL
        S.pc = 0x16b64
        return
end
EsoDoom.AotBlockInsnCounts[0x16e10] = 6

EsoDoom.AotBlocks[0x16e28] = function(S)
        -- 0x00016e28 BEQ
        if S.R10 == S.R0 then S.pc = 0x16ea8 else S.pc = 0x16e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e28] = 1

EsoDoom.AotBlocks[0x16e2c] = function(S)
        -- 0x00016e2c LUI
        S.R15 = 0x484000
        -- 0x00016e30 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016e34 ADDI
        S.R15 = BitAnd((S.R15 + (1692)), 0xFFFFFFFF)
        -- 0x00016e38 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00016e3c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016e40 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00016e44 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00016e48 SH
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
        -- 0x00016e4c JAL
        S.pc = 0x168c8
        return
end
EsoDoom.AotBlockInsnCounts[0x16e2c] = 9

EsoDoom.AotBlocks[0x16e50] = function(S)
        -- 0x00016e50 BEQ
        if S.R13 == S.R0 then S.pc = 0x1690c else S.pc = 0x16e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e50] = 1

EsoDoom.AotBlocks[0x16e54] = function(S)
        -- 0x00016e54 ADDI
        S.R15 = BitAnd((S.R3 + (-1748)), 0xFFFFFFFF)
        -- 0x00016e58 SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00016e5c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00016e60 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00016e64 SUB
        S.R20 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00016e68 JAL
        S.pc = 0x1690c
        return
end
EsoDoom.AotBlockInsnCounts[0x16e54] = 6

EsoDoom.AotBlocks[0x16e68] = function(S)
        -- 0x00016e68 JAL
        S.pc = 0x1690c
        return
end
EsoDoom.AotBlockInsnCounts[0x16e68] = 1

EsoDoom.AotBlocks[0x16e6c] = function(S)
        -- 0x00016e6c BEQ
        if S.R13 == S.R0 then S.pc = 0x16908 else S.pc = 0x16e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e6c] = 1

EsoDoom.AotBlocks[0x16e70] = function(S)
        -- 0x00016e70 LUI
        S.R13 = 0x484000
        -- 0x00016e74 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00016e78 ADDI
        S.R13 = BitAnd((S.R13 + (1692)), 0xFFFFFFFF)
        -- 0x00016e7c ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00016e80 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00016e84 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00016e88 SH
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
        -- 0x00016e8c JAL
        S.pc = 0x16908
        return
end
EsoDoom.AotBlockInsnCounts[0x16e70] = 8

EsoDoom.AotBlocks[0x16e90] = function(S)
        -- 0x00016e90 LW
        S.R15 = S.mem[(S.R3 + (-896))] or 0
        -- 0x00016e94 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x169c8 else S.pc = 0x16e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e90] = 2

EsoDoom.AotBlocks[0x16e98] = function(S)
        -- 0x00016e98 JAL
        S.pc = 0x169b4
        return
end
EsoDoom.AotBlockInsnCounts[0x16e98] = 1

EsoDoom.AotBlocks[0x16e9c] = function(S)
        -- 0x00016e9c LW
        S.R15 = S.mem[(S.R3 + (-896))] or 0
        -- 0x00016ea0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x16a0c else S.pc = 0x16ea4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x16e9c] = 2

EsoDoom.AotBlocks[0x16ea4] = function(S)
        -- 0x00016ea4 JAL
        S.pc = 0x16a20
        return
end
EsoDoom.AotBlockInsnCounts[0x16ea4] = 1

EsoDoom.AotBlocks[0x16ea8] = function(S)
        -- 0x00016ea8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016eac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00016eb0 JAL
        S.pc = 0x168c8
        return
end
EsoDoom.AotBlockInsnCounts[0x16ea8] = 3

EsoDoom.AotBlocks[0x16eb4] = function(S)
        -- 0x00016eb4 LW
        S.R29 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00016eb8 LUI
        S.R17 = 0x498000
        -- 0x00016ebc ADDI
        S.R17 = BitAnd((S.R17 + (-172)), 0xFFFFFFFF)
        -- 0x00016ec0 SLLI
        S.R6 = BitAnd((S.R29 * 8), 0xFFFFFFFF)
        -- 0x00016ec4 ADD
        S.R13 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016ec8 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00016ecc ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016ed0 LW
        S.R15 = S.mem[(S.R13 + (124))] or 0
        -- 0x00016ed4 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00016ed8 BEQ
        if S.R15 == S.R12 then S.pc = 0x16fdc else S.pc = 0x16edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16eb4] = 10

EsoDoom.AotBlocks[0x16ec4] = function(S)
        -- 0x00016ec4 ADD
        S.R13 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016ec8 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00016ecc ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016ed0 LW
        S.R15 = S.mem[(S.R13 + (124))] or 0
        -- 0x00016ed4 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00016ed8 BEQ
        if S.R15 == S.R12 then S.pc = 0x16fdc else S.pc = 0x16edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ec4] = 6

EsoDoom.AotBlocks[0x16edc] = function(S)
        -- 0x00016edc BEQ
        if S.R15 == S.R0 then S.pc = 0x17050 else S.pc = 0x16ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16edc] = 1

EsoDoom.AotBlocks[0x16ee0] = function(S)
        -- 0x00016ee0 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00016ee4 BEQ
        if S.R15 == S.R13 then S.pc = 0x1719c else S.pc = 0x16ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ee0] = 2

EsoDoom.AotBlocks[0x16ee8] = function(S)
        -- 0x00016ee8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016eec BEQ
        if S.R15 == S.R12 then S.pc = 0x171a4 else S.pc = 0x16ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ee8] = 2

EsoDoom.AotBlocks[0x16ef0] = function(S)
        -- 0x00016ef0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00016ef4 BEQ
        if S.R15 == S.R12 then S.pc = 0x171ac else S.pc = 0x16ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ef0] = 2

EsoDoom.AotBlocks[0x16ef8] = function(S)
        -- 0x00016ef8 ADDI
        S.R16 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00016efc BEQ
        if S.R15 == S.R16 then S.pc = 0x171b4 else S.pc = 0x16f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ef8] = 2

EsoDoom.AotBlocks[0x16f00] = function(S)
        -- 0x00016f00 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00016f04 BEQ
        if S.R15 == S.R12 then S.pc = 0x171bc else S.pc = 0x16f08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f00] = 2

EsoDoom.AotBlocks[0x16f08] = function(S)
        -- 0x00016f08 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00016f0c BEQ
        if S.R15 == S.R12 then S.pc = 0x171cc else S.pc = 0x16f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f08] = 2

EsoDoom.AotBlocks[0x16f10] = function(S)
        -- 0x00016f10 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00016f14 BEQ
        if S.R15 == S.R12 then S.pc = 0x171c4 else S.pc = 0x16f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f10] = 2

EsoDoom.AotBlocks[0x16f18] = function(S)
        -- 0x00016f18 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00016f1c BEQ
        if S.R15 == S.R13 then S.pc = 0x17054 else S.pc = 0x16f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f18] = 2

EsoDoom.AotBlocks[0x16f20] = function(S)
        -- 0x00016f20 LUI
        S.R15 = 0x38e39000
        -- 0x00016f24 ADDI
        S.R12 = BitAnd((S.R11 + (18)), 0xFFFFFFFF)
        -- 0x00016f28 ADDI
        S.R15 = BitAnd((S.R15 + (-455)), 0xFFFFFFFF)
        -- 0x00016f2c MULHU
        S.R15 = math.floor((S.R12 * S.R15) / 0x100000000)
        -- 0x00016f30 ADDI
        S.R16 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00016f34 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00016f38 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016f3c ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00016f40 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00016f44 LW
        S.R28 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00016f48 ANDI
        S.R13 = EsoDoom.BitAnd(S.R28, 0xfffffffb)
        -- 0x00016f4c BEQ
        if S.R13 == S.R0 then S.pc = 0x170e0 else S.pc = 0x16f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f20] = 12

EsoDoom.AotBlocks[0x16f44] = function(S)
        -- 0x00016f44 LW
        S.R28 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00016f48 ANDI
        S.R13 = EsoDoom.BitAnd(S.R28, 0xfffffffb)
        -- 0x00016f4c BEQ
        if S.R13 == S.R0 then S.pc = 0x170e0 else S.pc = 0x16f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f44] = 3

EsoDoom.AotBlocks[0x16f50] = function(S)
        -- 0x00016f50 ADD
        S.R30 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016f54 SLLI
        S.R5 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00016f58 LUI
        S.R10 = 0x6b000
        -- 0x00016f5c LUI
        S.R28 = 0x38e39000
        -- 0x00016f60 ADD
        S.R5 = BitAnd((S.R17 + S.R5), 0xFFFFFFFF)
        -- 0x00016f64 SLLI
        S.R30 = BitAnd((S.R30 * 8), 0xFFFFFFFF)
        -- 0x00016f68 ADDI
        S.R10 = BitAnd((S.R10 + (-456)), 0xFFFFFFFF)
        -- 0x00016f6c ADDI
        S.R28 = BitAnd((S.R28 + (-455)), 0xFFFFFFFF)
        -- 0x00016f70 ADDI
        S.R31 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00016f74 ADDI
        S.R7 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00016f78 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016f7c ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00016f80 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00016f84 BEQ
        if S.R13 == S.R31 then S.pc = 0x1708c else S.pc = 0x16f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f50] = 14

EsoDoom.AotBlocks[0x16f78] = function(S)
        -- 0x00016f78 SLLI
        S.R12 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016f7c ADD
        S.R13 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00016f80 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00016f84 BEQ
        if S.R13 == S.R31 then S.pc = 0x1708c else S.pc = 0x16f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f78] = 4

EsoDoom.AotBlocks[0x16f88] = function(S)
        -- 0x00016f88 ADDI
        S.R8 = BitAnd((S.R13 + (-5)), 0xFFFFFFFF)
        -- 0x00016f8c BGEU
        if S.R7 >= S.R8 then S.pc = 0x16fe4 else S.pc = 0x16f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f88] = 2

EsoDoom.AotBlocks[0x16f90] = function(S)
        -- 0x00016f90 ADD
        S.R8 = BitAnd((S.R30 + S.R13), 0xFFFFFFFF)
        -- 0x00016f94 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x00016f98 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00016f9c ADD
        S.R8 = BitAnd((S.R17 + S.R8), 0xFFFFFFFF)
        -- 0x00016fa0 LW
        S.R8 = S.mem[(S.R8 + (0))] or 0
        -- 0x00016fa4 BEQ
        if S.R8 == S.R0 then S.pc = 0x17000 else S.pc = 0x16fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16f90] = 6

EsoDoom.AotBlocks[0x16fa8] = function(S)
        -- 0x00016fa8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x16fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x16fa8] = 1

EsoDoom.AotBlocks[0x16fac] = function(S)
        -- 0x00016fac LW
        S.R13 = S.mem[(S.R5 + (156))] or 0
        -- 0x00016fb0 BEQ
        if S.R13 == S.R0 then S.pc = 0x16fbc else S.pc = 0x16fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16fac] = 2

EsoDoom.AotBlocks[0x16fb4] = function(S)
        -- 0x00016fb4 LW
        S.R13 = S.mem[(S.R5 + (56))] or 0
        -- 0x00016fb8 BEQ
        if S.R13 == S.R0 then S.pc = 0x17000 else S.pc = 0x16fbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x16fb4] = 2

EsoDoom.AotBlocks[0x16fbc] = function(S)
        -- 0x00016fbc ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00016fc0 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00016fc4 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00016fc8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00016fcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00016fd0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00016fd4 SB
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
        -- 0x00016fd8 JAL
        S.pc = 0x16b64
        return
end
EsoDoom.AotBlockInsnCounts[0x16fbc] = 8

EsoDoom.AotBlocks[0x16fdc] = function(S)
        -- 0x00016fdc LW
        S.R15 = S.mem[(S.R13 + (120))] or 0
        -- 0x00016fe0 JAL
        S.pc = 0x16edc
        return
end
EsoDoom.AotBlockInsnCounts[0x16fdc] = 2

EsoDoom.AotBlocks[0x16fe4] = function(S)
        -- 0x00016fe4 ADD
        S.R8 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00016fe8 SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00016fec ADD
        S.R13 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x00016ff0 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00016ff4 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00016ff8 LW
        S.R13 = S.mem[(S.R13 + (128))] or 0
        -- 0x00016ffc BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x17000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16fe4] = 7

EsoDoom.AotBlocks[0x16ff8] = function(S)
        -- 0x00016ff8 LW
        S.R13 = S.mem[(S.R13 + (128))] or 0
        -- 0x00016ffc BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x17000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x16ff8] = 2

EsoDoom.AotBlocks[0x17000] = function(S)
        -- 0x00017000 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00017004 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00017008 MULHU
        S.R13 = math.floor((S.R15 * S.R28) / 0x100000000)
        -- 0x0001700c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00017010 SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00017014 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00017018 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0001701c BNE
        if S.R16 ~= S.R15 then S.pc = 0x16f78 else S.pc = 0x17020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x17000] = 8

EsoDoom.AotBlocks[0x17020] = function(S)
        -- 0x00017020 SLLI
        S.R12 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x00017024 JAL
        S.pc = 0x16fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x17020] = 2

EsoDoom.AotBlocks[0x17028] = function(S)
        -- 0x00017028 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0001702c SW
        S.mem[(S.R3 + (-884))] = S.R0
        -- 0x00017030 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00017034 SB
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
        -- 0x00017038 JAL
        S.pc = 0x16c4c
        return
end
EsoDoom.AotBlockInsnCounts[0x17028] = 5

EsoDoom.AotBlocks[0x1703c] = function(S)
        -- 0x0001703c LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00017040 SW
        S.mem[(S.R3 + (-872))] = S.R0
        -- 0x00017044 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00017048 SB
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
        -- 0x0001704c JAL
        S.pc = 0x16bec
        return
end
EsoDoom.AotBlockInsnCounts[0x1703c] = 5

EsoDoom.AotBlocks[0x17050] = function(S)
        -- 0x00017050 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00017054 ADD
        S.R15 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00017058 LUI
        S.R13 = 0x38e39000
        -- 0x0001705c ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00017060 ADDI
        S.R13 = BitAnd((S.R13 + (-455)), 0xFFFFFFFF)
        -- 0x00017064 MULHU
        S.R13 = math.floor((S.R15 * S.R13) / 0x100000000)
        -- 0x00017068 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0001706c SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00017070 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00017074 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00017078 BNE
        if S.R15 ~= S.R16 then S.pc = 0x16f44 else S.pc = 0x1707c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17050] = 11

EsoDoom.AotBlocks[0x17054] = function(S)
        -- 0x00017054 ADD
        S.R15 = BitAnd((S.R11 + S.R16), 0xFFFFFFFF)
        -- 0x00017058 LUI
        S.R13 = 0x38e39000
        -- 0x0001705c ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00017060 ADDI
        S.R13 = BitAnd((S.R13 + (-455)), 0xFFFFFFFF)
        -- 0x00017064 MULHU
        S.R13 = math.floor((S.R15 * S.R13) / 0x100000000)
        -- 0x00017068 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0001706c SLLI
        S.R12 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00017070 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00017074 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00017078 BNE
        if S.R15 ~= S.R16 then S.pc = 0x16f44 else S.pc = 0x1707c end
        return
end
EsoDoom.AotBlockInsnCounts[0x17054] = 10

EsoDoom.AotBlocks[0x1707c] = function(S)
        -- 0x0001707c LUI
        S.R10 = 0x6b000
        -- 0x00017080 SLLI
        S.R12 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x00017084 ADDI
        S.R10 = BitAnd((S.R10 + (-456)), 0xFFFFFFFF)
        -- 0x00017088 JAL
        S.pc = 0x16fbc
        return
end
EsoDoom.AotBlockInsnCounts[0x1707c] = 4

EsoDoom.AotBlocks[0x1708c] = function(S)
        -- 0x0001708c ADD
        S.R13 = BitAnd((S.R6 + S.R29), 0xFFFFFFFF)
        -- 0x00017090 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00017094 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00017098 LW
        S.R13 = S.mem[(S.R13 + (160))] or 0
        -- 0x0001709c BNE
        if S.R13 ~= S.R0 then S.pc = 0x16fbc else S.pc = 0x170a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1708c] = 5

EsoDoom.AotBlocks[0x170a0] = function(S)
        -- 0x000170a0 JAL
        S.pc = 0x17000
        return
end
EsoDoom.AotBlockInsnCounts[0x170a0] = 1

EsoDoom.AotBlocks[0x170a4] = function(S)
        -- 0x000170a4 LW
        S.R15 = S.mem[(S.R3 + (-884))] or 0
        -- 0x000170a8 SW
        S.mem[(S.R3 + (-880))] = S.R0
        -- 0x000170ac JAL
        S.pc = 0x16c40
        return
end
EsoDoom.AotBlockInsnCounts[0x170a4] = 3

EsoDoom.AotBlocks[0x170b0] = function(S)
        -- 0x000170b0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000170b4 JAL
        S.pc = 0x16e10
        return
end
EsoDoom.AotBlockInsnCounts[0x170b0] = 2

EsoDoom.AotBlocks[0x170b8] = function(S)
        -- 0x000170b8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000170bc JAL
        S.pc = 0x16e10
        return
end
EsoDoom.AotBlockInsnCounts[0x170b8] = 2

EsoDoom.AotBlocks[0x170c0] = function(S)
        -- 0x000170c0 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000170c4 JAL
        S.pc = 0x16e10
        return
end
EsoDoom.AotBlockInsnCounts[0x170c0] = 2

EsoDoom.AotBlocks[0x170c8] = function(S)
        -- 0x000170c8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000170cc JAL
        S.pc = 0x16e10
        return
end
EsoDoom.AotBlockInsnCounts[0x170c8] = 2

EsoDoom.AotBlocks[0x170d0] = function(S)
        -- 0x000170d0 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000170d4 JAL
        S.pc = 0x16e10
        return
end
EsoDoom.AotBlockInsnCounts[0x170d0] = 2

EsoDoom.AotBlocks[0x170d8] = function(S)
        -- 0x000170d8 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000170dc JAL
        S.pc = 0x16e10
        return
end
EsoDoom.AotBlockInsnCounts[0x170d8] = 2

