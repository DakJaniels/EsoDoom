-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x29500] = function(S)
        -- 0x00029500 LW
        S.R18 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00029504 SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00029508 SLLI
        S.R15 = BitAnd((S.R25 * 512), 0xFFFFFFFF)
        -- 0x0002950c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2951c else S.pc = 0x29510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29500] = 4

EsoDoom.AotBlocks[0x29504] = function(S)
        -- 0x00029504 SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x00029508 SLLI
        S.R15 = BitAnd((S.R25 * 512), 0xFFFFFFFF)
        -- 0x0002950c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2951c else S.pc = 0x29510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29504] = 3

EsoDoom.AotBlocks[0x29510] = function(S)
        -- 0x00029510 LUI
        S.R15 = 0x10000
        -- 0x00029514 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00029518 SUB
        S.R25 = BitAnd((S.R11 - S.R18), 0xFFFFFFFF)
        -- 0x0002951c LUI
        S.R15 = 0x499000
        -- 0x00029520 ADDI
        S.R15 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x00029524 SUB
        S.R14 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x00029528 SUB
        S.R6 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x0002952c SUB
        S.R27 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00029530 SUB
        S.R18 = BitAnd((S.R13 - S.R18), 0xFFFFFFFF)
        -- 0x00029534 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 23), 0xFFFFFFFF)
        -- 0x00029538 SRAI
        S.R23 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 23), 0xFFFFFFFF)
        -- 0x0002953c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00029540 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x00029544 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x00029548 SW
        S.mem[(S.R15 + (8))] = S.R27
        -- 0x0002954c SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00029550 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00029554 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 7), 0xFFFFFFFF)
        -- 0x00029558 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 23), 0xFFFFFFFF)
        -- 0x0002955c BLT
        do local a = S.R21; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x298a4 else S.pc = 0x29560 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29510] = 20

EsoDoom.AotBlocks[0x2951c] = function(S)
        -- 0x0002951c LUI
        S.R15 = 0x499000
        -- 0x00029520 ADDI
        S.R15 = BitAnd((S.R15 + (-588)), 0xFFFFFFFF)
        -- 0x00029524 SUB
        S.R14 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x00029528 SUB
        S.R6 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x0002952c SUB
        S.R27 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00029530 SUB
        S.R18 = BitAnd((S.R13 - S.R18), 0xFFFFFFFF)
        -- 0x00029534 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 23), 0xFFFFFFFF)
        -- 0x00029538 SRAI
        S.R23 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 23), 0xFFFFFFFF)
        -- 0x0002953c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00029540 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x00029544 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x00029548 SW
        S.mem[(S.R15 + (8))] = S.R27
        -- 0x0002954c SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x00029550 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 23), 0xFFFFFFFF)
        -- 0x00029554 SRAI
        S.R22 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 7), 0xFFFFFFFF)
        -- 0x00029558 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 23), 0xFFFFFFFF)
        -- 0x0002955c BLT
        do local a = S.R21; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x298a4 else S.pc = 0x29560 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2951c] = 17

EsoDoom.AotBlocks[0x29560] = function(S)
        -- 0x00029560 BLT
        do local a = S.R23; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29770 else S.pc = 0x29564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29560] = 1

EsoDoom.AotBlocks[0x29564] = function(S)
        -- 0x00029564 LUI
        S.R15 = 0x1000000
        -- 0x00029568 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0002956c LUI
        S.R24 = 0x10000
        -- 0x00029570 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x00029574 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029578 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0002957c SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 7), 0xFFFFFFFF)
        -- 0x00029580 JAL
        S.R1 = 0x29584
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x29564] = 8

EsoDoom.AotBlocks[0x29578] = function(S)
        -- 0x00029578 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0002957c SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 7), 0xFFFFFFFF)
        -- 0x00029580 JAL
        S.R1 = 0x29584
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x29578] = 3

EsoDoom.AotBlocks[0x29584] = function(S)
        -- 0x00029584 ADD
        S.R24 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00029588 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x297ac else S.pc = 0x2958c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29584] = 2

EsoDoom.AotBlocks[0x2958c] = function(S)
        -- 0x0002958c BLT
        do local a = S.R18; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x298d8 else S.pc = 0x29590 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2958c] = 1

EsoDoom.AotBlocks[0x29590] = function(S)
        -- 0x00029590 LUI
        S.R15 = 0x1000000
        -- 0x00029594 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00029598 LUI
        S.R25 = 0x10000
        -- 0x0002959c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000295a0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000295a4 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000295a8 JAL
        S.R1 = 0x295ac
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x29590] = 7

EsoDoom.AotBlocks[0x295a4] = function(S)
        -- 0x000295a4 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000295a8 JAL
        S.R1 = 0x295ac
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x295a4] = 2

EsoDoom.AotBlocks[0x295ac] = function(S)
        -- 0x000295ac ADD
        S.R11 = BitAnd((S.R10 + S.R22), 0xFFFFFFFF)
        -- 0x000295b0 LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x000295b4 LW
        S.R10 = S.mem[(S.R2 + (20))] or 0
        -- 0x000295b8 ANDI
        S.R28 = EsoDoom.BitAnd(S.R9, 0x1)
        -- 0x000295bc ANDI
        S.R30 = EsoDoom.BitAnd(S.R9, 0x2)
        -- 0x000295c0 ADDI
        S.R13 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000295c4 ADDI
        S.R16 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000295c8 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000295cc SW
        S.mem[(S.R2 + (44))] = S.R26
        -- 0x000295d0 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000295d4 ADDI
        S.R18 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x000295d8 ADDI
        S.R20 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000295dc ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000295e0 ADDI
        S.R26 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000295e4 BNE
        if S.R26 ~= S.R0 then S.pc = 0x297e0 else S.pc = 0x295e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295ac] = 15

EsoDoom.AotBlocks[0x295e4] = function(S)
        -- 0x000295e4 BNE
        if S.R26 ~= S.R0 then S.pc = 0x297e0 else S.pc = 0x295e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295e4] = 1

EsoDoom.AotBlocks[0x295e8] = function(S)
        -- 0x000295e8 BNE
        if S.R18 ~= S.R0 then S.pc = 0x296d4 else S.pc = 0x295ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x295e8] = 1

EsoDoom.AotBlocks[0x295ec] = function(S)
        -- 0x000295ec BEQ
        if S.R12 == S.R21 then S.pc = 0x29758 else S.pc = 0x295f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295ec] = 1

EsoDoom.AotBlocks[0x295f0] = function(S)
        -- 0x000295f0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000295f4 BEQ
        if S.R15 == S.R24 then S.pc = 0x29764 else S.pc = 0x295f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295f0] = 2

EsoDoom.AotBlocks[0x295f8] = function(S)
        -- 0x000295f8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000295fc BNE
        if S.R15 ~= S.R21 then S.pc = 0x29610 else S.pc = 0x29600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x295f8] = 2

EsoDoom.AotBlocks[0x29600] = function(S)
        -- 0x00029600 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029604 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00029608 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002960c ADD
        S.R24 = BitAnd((S.R24 + S.R15), 0xFFFFFFFF)
        -- 0x00029610 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00029614 BNE
        if S.R20 ~= S.R0 then S.pc = 0x295e4 else S.pc = 0x29618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29600] = 6

EsoDoom.AotBlocks[0x29610] = function(S)
        -- 0x00029610 ADDI
        S.R20 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00029614 BNE
        if S.R20 ~= S.R0 then S.pc = 0x295e4 else S.pc = 0x29618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29610] = 2

EsoDoom.AotBlocks[0x29618] = function(S)
        -- 0x00029618 LW
        S.R12 = S.mem[(S.R3 + (-320))] or 0
        -- 0x0002961c LW
        S.R26 = S.mem[(S.R2 + (44))] or 0
        -- 0x00029620 BEQ
        if S.R12 == S.R19 then S.pc = 0x29694 else S.pc = 0x29624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29618] = 3

EsoDoom.AotBlocks[0x29624] = function(S)
        -- 0x00029624 SUB
        S.R9 = BitAnd((S.R12 - S.R19), 0xFFFFFFFF)
        -- 0x00029628 LUI
        S.R15 = 0xaaaab000
        -- 0x0002962c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 2), 0xFFFFFFFF)
        -- 0x00029630 ADDI
        S.R15 = BitAnd((S.R15 + (-1365)), 0xFFFFFFFF)
        -- 0x00029634 MUL
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029638 LUI
        S.R18 = 0x80000000
        -- 0x0002963c ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00029640 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029644 LUI
        S.R20 = 0x10000
        -- 0x00029648 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0002964c BGEU
        if S.R19 >= S.R12 then S.pc = 0x29694 else S.pc = 0x29650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29624] = 11

EsoDoom.AotBlocks[0x29650] = function(S)
        -- 0x00029650 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029654 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00029658 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002965c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29668 else S.pc = 0x29660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29650] = 4

EsoDoom.AotBlocks[0x29658] = function(S)
        -- 0x00029658 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002965c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29668 else S.pc = 0x29660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29658] = 2

EsoDoom.AotBlocks[0x29660] = function(S)
        -- 0x00029660 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00029664 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00029668 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x0002966c BLTU
        if S.R15 < S.R12 then S.pc = 0x29658 else S.pc = 0x29670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29660] = 4

EsoDoom.AotBlocks[0x29668] = function(S)
        -- 0x00029668 ADDI
        S.R15 = BitAnd((S.R15 + (12)), 0xFFFFFFFF)
        -- 0x0002966c BLTU
        if S.R15 < S.R12 then S.pc = 0x29658 else S.pc = 0x29670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29668] = 2

EsoDoom.AotBlocks[0x29670] = function(S)
        -- 0x00029670 BLT
        do local a = S.R20; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29694 else S.pc = 0x29674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29670] = 1

EsoDoom.AotBlocks[0x29674] = function(S)
        -- 0x00029674 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029678 JALR
        do local t = S.R26 + (0); S.R1 = 0x2967c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29674] = 2

EsoDoom.AotBlocks[0x29694] = function(S)
        -- 0x00029694 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029698 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0002969c LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x000296a0 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x000296a4 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x000296a8 LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x000296ac LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x000296b0 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x000296b4 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x000296b8 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x000296bc LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x000296c0 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x000296c4 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x000296c8 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x000296cc ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000296d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29694] = 16

EsoDoom.AotBlocks[0x29698] = function(S)
        -- 0x00029698 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0002969c LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x000296a0 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x000296a4 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x000296a8 LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x000296ac LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x000296b0 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x000296b4 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x000296b8 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x000296bc LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x000296c0 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x000296c4 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x000296c8 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x000296cc ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000296d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29698] = 15

EsoDoom.AotBlocks[0x296d4] = function(S)
        -- 0x000296d4 BLT
        do local a = S.R21; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x295ec else S.pc = 0x296d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x296d4] = 1

EsoDoom.AotBlocks[0x296d8] = function(S)
        -- 0x000296d8 BLT
        do local a = S.R24; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x295ec else S.pc = 0x296dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x296d8] = 1

EsoDoom.AotBlocks[0x296dc] = function(S)
        -- 0x000296dc LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x000296e0 BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x295ec else S.pc = 0x296e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x296dc] = 2

EsoDoom.AotBlocks[0x296e4] = function(S)
        -- 0x000296e4 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x000296e8 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x295ec else S.pc = 0x296ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x296e4] = 2

EsoDoom.AotBlocks[0x296ec] = function(S)
        -- 0x000296ec MUL
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000296f0 LW
        S.R14 = S.mem[(S.R3 + (-256))] or 0
        -- 0x000296f4 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000296f8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000296fc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00029700 LW
        S.R23 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029704 BEQ
        if S.R23 == S.R0 then S.pc = 0x295ec else S.pc = 0x29708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x296ec] = 7

EsoDoom.AotBlocks[0x29708] = function(S)
        -- 0x00029708 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x0002970c ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029710 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029714 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00029718 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0002971c SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00029720 SW
        S.mem[(S.R2 + (36))] = S.R12
        -- 0x00029724 ADDI
        S.R23 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00029728 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002972c JAL
        S.R1 = 0x29730
        S.pc = 0x2915c
        return
end
EsoDoom.AotBlockInsnCounts[0x29708] = 10

EsoDoom.AotBlocks[0x29728] = function(S)
        -- 0x00029728 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002972c JAL
        S.R1 = 0x29730
        S.pc = 0x2915c
        return
end
EsoDoom.AotBlockInsnCounts[0x29728] = 2

EsoDoom.AotBlocks[0x29730] = function(S)
        -- 0x00029730 LW
        S.R18 = S.mem[(S.R18 + (44))] or 0
        -- 0x00029734 BNE
        if S.R18 ~= S.R0 then S.pc = 0x29728 else S.pc = 0x29738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29730] = 2

EsoDoom.AotBlocks[0x29738] = function(S)
        -- 0x00029738 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002973c LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029740 LW
        S.R11 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029744 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029748 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002974c ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00029750 ADDI
        S.R16 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029754 BNE
        if S.R12 ~= S.R21 then S.pc = 0x295f0 else S.pc = 0x29758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29738] = 8

EsoDoom.AotBlocks[0x2974c] = function(S)
        -- 0x0002974c ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00029750 ADDI
        S.R16 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029754 BNE
        if S.R12 ~= S.R21 then S.pc = 0x295f0 else S.pc = 0x29758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2974c] = 3

EsoDoom.AotBlocks[0x29758] = function(S)
        -- 0x00029758 BEQ
        if S.R16 == S.R24 then S.pc = 0x29618 else S.pc = 0x2975c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29758] = 1

EsoDoom.AotBlocks[0x2975c] = function(S)
        -- 0x0002975c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00029760 BNE
        if S.R15 ~= S.R24 then S.pc = 0x295f8 else S.pc = 0x29764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2975c] = 2

EsoDoom.AotBlocks[0x29764] = function(S)
        -- 0x00029764 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00029768 ADD
        S.R21 = BitAnd((S.R21 + S.R6), 0xFFFFFFFF)
        -- 0x0002976c JAL
        S.pc = 0x29610
        return
end
EsoDoom.AotBlockInsnCounts[0x29764] = 3

EsoDoom.AotBlocks[0x29770] = function(S)
        -- 0x00029770 SLLI
        S.R24 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00029774 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00029778 ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0002977c BLT
        do local a = S.R27; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29944 else S.pc = 0x29780 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29770] = 4

EsoDoom.AotBlocks[0x29780] = function(S)
        -- 0x00029780 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029784 SRAI
        S.R25 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 7), 0xFFFFFFFF)
        -- 0x00029788 JAL
        S.R1 = 0x2978c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x29780] = 3

EsoDoom.AotBlocks[0x2978c] = function(S)
        -- 0x0002978c SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00029790 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00029794 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029798 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0002979c SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000297a0 JAL
        S.R1 = 0x297a4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2978c] = 6

EsoDoom.AotBlocks[0x297a4] = function(S)
        -- 0x000297a4 ADD
        S.R24 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x000297a8 BGE
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2958c else S.pc = 0x297ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297a4] = 2

EsoDoom.AotBlocks[0x297ac] = function(S)
        -- 0x000297ac LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000297b0 SLLI
        S.R25 = BitAnd((S.R25 * 65536), 0xFFFFFFFF)
        -- 0x000297b4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R25, 16), 0xFFFFFFFF)
        -- 0x000297b8 LUI
        S.R15 = 0x10000
        -- 0x000297bc SUB
        S.R25 = BitAnd((S.R15 - S.R25), 0xFFFFFFFF)
        -- 0x000297c0 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29904 else S.pc = 0x297c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297ac] = 6

EsoDoom.AotBlocks[0x297c4] = function(S)
        -- 0x000297c4 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000297c8 JAL
        S.R1 = 0x297cc
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x297c4] = 2

EsoDoom.AotBlocks[0x297cc] = function(S)
        -- 0x000297cc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000297d0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000297d4 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000297d8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000297dc JAL
        S.pc = 0x295a4
        return
end
EsoDoom.AotBlockInsnCounts[0x297cc] = 5

EsoDoom.AotBlocks[0x297e0] = function(S)
        -- 0x000297e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R24, S.R21), 0xFFFFFFFF)
        -- 0x000297e4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x295ec else S.pc = 0x297e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297e0] = 2

EsoDoom.AotBlocks[0x297e8] = function(S)
        -- 0x000297e8 LW
        S.R15 = S.mem[(S.R3 + (-232))] or 0
        -- 0x000297ec BGE
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x295ec else S.pc = 0x297f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297e8] = 2

EsoDoom.AotBlocks[0x297f0] = function(S)
        -- 0x000297f0 LW
        S.R14 = S.mem[(S.R3 + (-236))] or 0
        -- 0x000297f4 BGE
        do local a = S.R24; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2989c else S.pc = 0x297f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x297f0] = 2

EsoDoom.AotBlocks[0x297f8] = function(S)
        -- 0x000297f8 MUL
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000297fc LW
        S.R14 = S.mem[(S.R3 + (-240))] or 0
        -- 0x00029800 LW
        S.R23 = S.mem[(S.R3 + (-244))] or 0
        -- 0x00029804 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x00029808 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002980c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00029810 LH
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
          S.R15 = h end
        -- 0x00029814 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00029818 ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x0002981c LH
        do local a = S.R23 + (0); local m = a % 4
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
        -- 0x00029820 BEQ
        if S.R14 == S.R9 then S.pc = 0x29894 else S.pc = 0x29824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x297f8] = 11

EsoDoom.AotBlocks[0x29824] = function(S)
        -- 0x00029824 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x00029828 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002982c SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00029830 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x00029834 SW
        S.mem[(S.R2 + (32))] = S.R6
        -- 0x00029838 SW
        S.mem[(S.R2 + (36))] = S.R12
        -- 0x0002983c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00029840 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029844 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00029848 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x0002984c LW
        S.R12 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00029850 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029854 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x00029858 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002985c BEQ
        if S.R14 == S.R12 then S.pc = 0x2986c else S.pc = 0x29860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29824] = 15

EsoDoom.AotBlocks[0x29844] = function(S)
        -- 0x00029844 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00029848 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x0002984c LW
        S.R12 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00029850 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029854 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x00029858 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002985c BEQ
        if S.R14 == S.R12 then S.pc = 0x2986c else S.pc = 0x29860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29844] = 7

EsoDoom.AotBlocks[0x29860] = function(S)
        -- 0x00029860 SW
        S.mem[(S.R15 + (56))] = S.R12
        -- 0x00029864 JAL
        S.R1 = 0x29868
        S.pc = 0x28cd4
        return
end
EsoDoom.AotBlockInsnCounts[0x29860] = 2

EsoDoom.AotBlocks[0x29868] = function(S)
        -- 0x00029868 BEQ
        if S.R10 == S.R0 then S.pc = 0x29698 else S.pc = 0x2986c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29868] = 1

EsoDoom.AotBlocks[0x2986c] = function(S)
        -- 0x0002986c LH
        do local a = S.R18 + (2); local m = a % 4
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
        -- 0x00029870 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x00029874 BNE
        if S.R14 ~= S.R9 then S.pc = 0x29844 else S.pc = 0x29878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2986c] = 3

EsoDoom.AotBlocks[0x29878] = function(S)
        -- 0x00029878 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002987c LW
        S.R11 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029880 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029884 LW
        S.R6 = S.mem[(S.R2 + (32))] or 0
        -- 0x00029888 LW
        S.R12 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002988c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00029890 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00029894 BEQ
        if S.R18 == S.R0 then S.pc = 0x295ec else S.pc = 0x29898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29878] = 8

EsoDoom.AotBlocks[0x29894] = function(S)
        -- 0x00029894 BEQ
        if S.R18 == S.R0 then S.pc = 0x295ec else S.pc = 0x29898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29894] = 1

EsoDoom.AotBlocks[0x29898] = function(S)
        -- 0x00029898 JAL
        S.pc = 0x296dc
        return
end
EsoDoom.AotBlockInsnCounts[0x29898] = 1

EsoDoom.AotBlocks[0x2989c] = function(S)
        -- 0x0002989c BEQ
        if S.R18 == S.R0 then S.pc = 0x295ec else S.pc = 0x298a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2989c] = 1

EsoDoom.AotBlocks[0x298a0] = function(S)
        -- 0x000298a0 JAL
        S.pc = 0x296e4
        return
end
EsoDoom.AotBlockInsnCounts[0x298a0] = 1

EsoDoom.AotBlocks[0x298a4] = function(S)
        -- 0x000298a4 SLLI
        S.R14 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x000298a8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000298ac LUI
        S.R15 = 0x10000
        -- 0x000298b0 ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000298b4 SUB
        S.R24 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000298b8 BLT
        do local a = S.R27; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29924 else S.pc = 0x298bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x298a4] = 6

EsoDoom.AotBlocks[0x298bc] = function(S)
        -- 0x000298bc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000298c0 JAL
        S.R1 = 0x298c4
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x298bc] = 2

EsoDoom.AotBlocks[0x298c4] = function(S)
        -- 0x000298c4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000298c8 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x000298cc SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000298d0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000298d4 JAL
        S.pc = 0x29578
        return
end
EsoDoom.AotBlockInsnCounts[0x298c4] = 5

EsoDoom.AotBlocks[0x298d8] = function(S)
        -- 0x000298d8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x000298dc SLLI
        S.R25 = BitAnd((S.R25 * 65536), 0xFFFFFFFF)
        -- 0x000298e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R25, 16), 0xFFFFFFFF)
        -- 0x000298e4 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2994c else S.pc = 0x298e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x298d8] = 4

EsoDoom.AotBlocks[0x298e8] = function(S)
        -- 0x000298e8 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000298ec JAL
        S.R1 = 0x298f0
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x298e8] = 2

EsoDoom.AotBlocks[0x298f0] = function(S)
        -- 0x000298f0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000298f4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000298f8 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000298fc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029900 JAL
        S.pc = 0x295a4
        return
end
EsoDoom.AotBlockInsnCounts[0x298f0] = 5

EsoDoom.AotBlocks[0x29904] = function(S)
        -- 0x00029904 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00029908 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0002990c JAL
        S.R1 = 0x29910
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x29904] = 3

EsoDoom.AotBlocks[0x29910] = function(S)
        -- 0x00029910 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029914 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00029918 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0002991c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029920 JAL
        S.pc = 0x295a4
        return
end
EsoDoom.AotBlockInsnCounts[0x29910] = 5

EsoDoom.AotBlocks[0x29924] = function(S)
        -- 0x00029924 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029928 SUB
        S.R11 = BitAnd((S.R0 - S.R27), 0xFFFFFFFF)
        -- 0x0002992c JAL
        S.R1 = 0x29930
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x29924] = 3

EsoDoom.AotBlocks[0x29930] = function(S)
        -- 0x00029930 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029934 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00029938 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0002993c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029940 JAL
        S.pc = 0x29578
        return
end
EsoDoom.AotBlockInsnCounts[0x29930] = 5

EsoDoom.AotBlocks[0x29944] = function(S)
        -- 0x00029944 SUB
        S.R11 = BitAnd((S.R0 - S.R27), 0xFFFFFFFF)
        -- 0x00029948 JAL
        S.pc = 0x29780
        return
end
EsoDoom.AotBlockInsnCounts[0x29944] = 2

EsoDoom.AotBlocks[0x2994c] = function(S)
        -- 0x0002994c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00029950 JAL
        S.pc = 0x298e8
        return
end
EsoDoom.AotBlockInsnCounts[0x2994c] = 2

EsoDoom.AotBlocks[0x29954] = function(S)
        -- 0x00029954 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00029958 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002995c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00029960 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00029964 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00029968 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002996c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029970 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00029974 ADDI
        S.R10 = BitAnd((S.R0 + (156)), 0xFFFFFFFF)
        -- 0x00029978 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002997c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00029980 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00029984 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00029988 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002998c JAL
        S.R1 = 0x29990
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x29954] = 15

EsoDoom.AotBlocks[0x29990] = function(S)
        -- 0x00029990 ADDI
        S.R12 = BitAnd((S.R0 + (156)), 0xFFFFFFFF)
        -- 0x00029994 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029998 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002999c JAL
        S.R1 = 0x299a0
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x29990] = 4

EsoDoom.AotBlocks[0x299a0] = function(S)
        -- 0x000299a0 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x000299a4 MUL
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000299a8 SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x000299ac LUI
        S.R9 = 0x485000
        -- 0x000299b0 ADDI
        S.R9 = BitAnd((S.R9 + (-1772)), 0xFFFFFFFF)
        -- 0x000299b4 SW
        S.mem[(S.R8 + (12))] = S.R20
        -- 0x000299b8 SW
        S.mem[(S.R8 + (88))] = S.R19
        -- 0x000299bc LW
        S.R12 = S.mem[(S.R3 + (-716))] or 0
        -- 0x000299c0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000299c4 ADD
        S.R14 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000299c8 LW
        S.R11 = S.mem[(S.R14 + (64))] or 0
        -- 0x000299cc LW
        S.R14 = S.mem[(S.R14 + (68))] or 0
        -- 0x000299d0 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000299d4 SW
        S.mem[(S.R8 + (64))] = S.R11
        -- 0x000299d8 SW
        S.mem[(S.R8 + (68))] = S.R14
        -- 0x000299dc LW
        S.R11 = S.mem[(S.R15 + (84))] or 0
        -- 0x000299e0 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000299e4 SW
        S.mem[(S.R8 + (92))] = S.R15
        -- 0x000299e8 SW
        S.mem[(S.R8 + (104))] = S.R11
        -- 0x000299ec SW
        S.mem[(S.R8 + (108))] = S.R14
        -- 0x000299f0 BEQ
        if S.R12 == S.R13 then S.pc = 0x299fc else S.pc = 0x299f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x299a0] = 21

EsoDoom.AotBlocks[0x299f4] = function(S)
        -- 0x000299f4 LW
        S.R15 = S.mem[(S.R15 + (20))] or 0
        -- 0x000299f8 SW
        S.mem[(S.R8 + (124))] = S.R15
        -- 0x000299fc JAL
        S.R1 = 0x29a00
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x299f4] = 3

EsoDoom.AotBlocks[0x299fc] = function(S)
        -- 0x000299fc JAL
        S.R1 = 0x29a00
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x299fc] = 1

EsoDoom.AotBlocks[0x29a00] = function(S)
        -- 0x00029a00 LUI
        S.R15 = 0x80000000
        -- 0x00029a04 ADDI
        S.R15 = BitAnd((S.R15 + (3)), 0xFFFFFFFF)
        -- 0x00029a08 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00029a0c BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29a1c else S.pc = 0x29a10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29a00] = 4

EsoDoom.AotBlocks[0x29a10] = function(S)
        -- 0x00029a10 ADDI
        S.R10 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x00029a14 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0xfffffffc), 0xFFFFFFFF)
        -- 0x00029a18 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00029a1c ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029a20 MUL
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R19 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029a24 LUI
        S.R14 = 0x488000
        -- 0x00029a28 ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x00029a2c SW
        S.mem[(S.R8 + (136))] = S.R10
        -- 0x00029a30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029a34 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00029a38 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00029a3c SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00029a40 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00029a44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029a48 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029a4c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029a50 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029a54 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029a58 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00029a5c SW
        S.mem[(S.R8 + (36))] = S.R13
        -- 0x00029a60 SW
        S.mem[(S.R8 + (40))] = S.R14
        -- 0x00029a64 SW
        S.mem[(S.R8 + (96))] = S.R12
        -- 0x00029a68 JAL
        S.R1 = 0x29a6c
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x29a10] = 23

EsoDoom.AotBlocks[0x29a1c] = function(S)
        -- 0x00029a1c ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029a20 MUL
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R19 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029a24 LUI
        S.R14 = 0x488000
        -- 0x00029a28 ADDI
        S.R14 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x00029a2c SW
        S.mem[(S.R8 + (136))] = S.R10
        -- 0x00029a30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029a34 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00029a38 LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00029a3c SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00029a40 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00029a44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029a48 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029a4c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029a50 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x00029a54 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00029a58 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00029a5c SW
        S.mem[(S.R8 + (36))] = S.R13
        -- 0x00029a60 SW
        S.mem[(S.R8 + (40))] = S.R14
        -- 0x00029a64 SW
        S.mem[(S.R8 + (96))] = S.R12
        -- 0x00029a68 JAL
        S.R1 = 0x29a6c
        S.pc = 0x28a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x29a1c] = 20

EsoDoom.AotBlocks[0x29a6c] = function(S)
        -- 0x00029a6c LW
        S.R14 = S.mem[(S.R8 + (52))] or 0
        -- 0x00029a70 LUI
        S.R15 = 0x80000000
        -- 0x00029a74 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029a78 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00029a7c LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00029a80 SW
        S.mem[(S.R8 + (56))] = S.R13
        -- 0x00029a84 SW
        S.mem[(S.R8 + (60))] = S.R14
        -- 0x00029a88 BEQ
        if S.R18 == S.R15 then S.pc = 0x29ae0 else S.pc = 0x29a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29a6c] = 8

EsoDoom.AotBlocks[0x29a8c] = function(S)
        -- 0x00029a8c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00029a90 BEQ
        if S.R18 == S.R15 then S.pc = 0x29ad0 else S.pc = 0x29a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29a8c] = 2

EsoDoom.AotBlocks[0x29a94] = function(S)
        -- 0x00029a94 LUI
        S.R15 = 0x2a000
        -- 0x00029a98 ADDI
        S.R15 = BitAnd((S.R15 + (1948)), 0xFFFFFFFF)
        -- 0x00029a9c SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00029aa0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029aa4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00029aa8 JAL
        S.R1 = 0x29aac
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x29a94] = 6

EsoDoom.AotBlocks[0x29aac] = function(S)
        -- 0x00029aac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029ab0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029ab4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00029ab8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00029abc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00029ac0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029ac4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029ac8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00029acc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29aac] = 9

EsoDoom.AotBlocks[0x29ad0] = function(S)
        -- 0x00029ad0 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00029ad4 LW
        S.R18 = S.mem[(S.R15 + (68))] or 0
        -- 0x00029ad8 SUB
        S.R18 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00029adc JAL
        S.pc = 0x29a94
        return
end
EsoDoom.AotBlockInsnCounts[0x29ad0] = 4

EsoDoom.AotBlocks[0x29ae0] = function(S)
        -- 0x00029ae0 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00029ae4 JAL
        S.pc = 0x29a94
        return
end
EsoDoom.AotBlockInsnCounts[0x29ae0] = 2

EsoDoom.AotBlocks[0x29ae8] = function(S)
        -- 0x00029ae8 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00029aec LUI
        S.R14 = 0x20000
        -- 0x00029af0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00029af4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00029af8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029afc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00029b00 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029b04 BEQ
        if S.R15 == S.R14 then S.pc = 0x29b20 else S.pc = 0x29b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ae8] = 8

EsoDoom.AotBlocks[0x29b08] = function(S)
        -- 0x00029b08 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00029b0c JAL
        S.R1 = 0x29b10
        S.pc = 0x289c4
        return
end
EsoDoom.AotBlockInsnCounts[0x29b08] = 2

EsoDoom.AotBlocks[0x29b10] = function(S)
        -- 0x00029b10 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029b14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00029b18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00029b1c JAL
        S.pc = 0x38f50
        return
end
EsoDoom.AotBlockInsnCounts[0x29b10] = 4

EsoDoom.AotBlocks[0x29b20] = function(S)
        -- 0x00029b20 LW
        S.R15 = S.mem[(S.R10 + (88))] or 0
        -- 0x00029b24 ADDI
        S.R14 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00029b28 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00029b2c BEQ
        if S.R15 == S.R14 then S.pc = 0x29b08 else S.pc = 0x29b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b20] = 4

EsoDoom.AotBlocks[0x29b30] = function(S)
        -- 0x00029b30 LW
        S.R15 = S.mem[(S.R3 + (-296))] or 0
        -- 0x00029b34 LHU
        do local a = S.R10 + (140); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R28 = h end
        -- 0x00029b38 LHU
        do local a = S.R10 + (142); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R6 = h end
        -- 0x00029b3c SLLI
        S.R11 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00029b40 LHU
        do local a = S.R10 + (144); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R17 = h end
        -- 0x00029b44 LHU
        do local a = S.R10 + (146); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R16 = h end
        -- 0x00029b48 ADD
        S.R13 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00029b4c LUI
        S.R14 = 0x49a000
        -- 0x00029b50 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00029b54 ADDI
        S.R14 = BitAnd((S.R14 + (-1732)), 0xFFFFFFFF)
        -- 0x00029b58 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00029b5c SH
        do local a = S.R14 + (2)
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
        -- 0x00029b60 SH
        do local a = S.R14 + (4)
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
        -- 0x00029b64 SH
        do local a = S.R14 + (6)
          local v = S.R16; local m = a % 4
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
        -- 0x00029b68 SH
        do local a = S.R14 + (0)
          local v = S.R28; local m = a % 4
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
        -- 0x00029b6c LHU
        do local a = S.R10 + (148); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R28 = h end
        -- 0x00029b70 LW
        S.R6 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00029b74 LUI
        S.R13 = 0x499000
        -- 0x00029b78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00029b7c ADDI
        S.R13 = BitAnd((S.R13 + (1852)), 0xFFFFFFFF)
        -- 0x00029b80 LW
        S.R17 = S.mem[(S.R3 + (-300))] or 0
        -- 0x00029b84 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x00029b88 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00029b8c SW
        S.mem[(S.R3 + (-296))] = S.R15
        -- 0x00029b90 SH
        do local a = S.R14 + (8)
          local v = S.R28; local m = a % 4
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
        -- 0x00029b94 SW
        S.mem[(S.R13 + (0))] = S.R6
        -- 0x00029b98 BNE
        if S.R15 ~= S.R17 then S.pc = 0x29b08 else S.pc = 0x29b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b30] = 27

EsoDoom.AotBlocks[0x29b54] = function(S)
        -- 0x00029b54 ADDI
        S.R14 = BitAnd((S.R14 + (-1732)), 0xFFFFFFFF)
        -- 0x00029b58 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00029b5c SH
        do local a = S.R14 + (2)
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
        -- 0x00029b60 SH
        do local a = S.R14 + (4)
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
        -- 0x00029b64 SH
        do local a = S.R14 + (6)
          local v = S.R16; local m = a % 4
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
        -- 0x00029b68 SH
        do local a = S.R14 + (0)
          local v = S.R28; local m = a % 4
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
        -- 0x00029b6c LHU
        do local a = S.R10 + (148); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R28 = h end
        -- 0x00029b70 LW
        S.R6 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00029b74 LUI
        S.R13 = 0x499000
        -- 0x00029b78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00029b7c ADDI
        S.R13 = BitAnd((S.R13 + (1852)), 0xFFFFFFFF)
        -- 0x00029b80 LW
        S.R17 = S.mem[(S.R3 + (-300))] or 0
        -- 0x00029b84 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x00029b88 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00029b8c SW
        S.mem[(S.R3 + (-296))] = S.R15
        -- 0x00029b90 SH
        do local a = S.R14 + (8)
          local v = S.R28; local m = a % 4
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
        -- 0x00029b94 SW
        S.mem[(S.R13 + (0))] = S.R6
        -- 0x00029b98 BNE
        if S.R15 ~= S.R17 then S.pc = 0x29b08 else S.pc = 0x29b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b54] = 18

EsoDoom.AotBlocks[0x29b98] = function(S)
        -- 0x00029b98 BNE
        if S.R15 ~= S.R17 then S.pc = 0x29b08 else S.pc = 0x29b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29b98] = 1

EsoDoom.AotBlocks[0x29b9c] = function(S)
        -- 0x00029b9c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00029ba0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7f)
        -- 0x00029ba4 SW
        S.mem[(S.R3 + (-300))] = S.R15
        -- 0x00029ba8 JAL
        S.pc = 0x29b08
        return
end
EsoDoom.AotBlockInsnCounts[0x29b9c] = 4

EsoDoom.AotBlocks[0x29bac] = function(S)
        -- 0x00029bac ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00029bb0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00029bb4 SLLI
        S.R8 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00029bb8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029bbc SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00029bc0 LUI
        S.R18 = 0x488000
        -- 0x00029bc4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029bc8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x00029bcc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029bd0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029bd4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029bd8 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029bdc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029be0 BEQ
        if S.R11 == S.R0 then S.pc = 0x29c30 else S.pc = 0x29be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29bac] = 14

EsoDoom.AotBlocks[0x29be4] = function(S)
        -- 0x00029be4 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00029be8 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x00029bec LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x00029bf0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00029bf4 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x00029bf8 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x00029bfc SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x00029c00 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x00029c04 BEQ
        if S.R15 == S.R0 then S.pc = 0x29c54 else S.pc = 0x29c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29be4] = 9

EsoDoom.AotBlocks[0x29c00] = function(S)
        -- 0x00029c00 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x00029c04 BEQ
        if S.R15 == S.R0 then S.pc = 0x29c54 else S.pc = 0x29c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c00] = 2

EsoDoom.AotBlocks[0x29c08] = function(S)
        -- 0x00029c08 JALR
        do local t = S.R15 + (0); S.R1 = 0x29c0c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c08] = 1

EsoDoom.AotBlocks[0x29c14] = function(S)
        -- 0x00029c14 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00029c18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029c1c SLLI
        S.R8 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00029c20 SUB
        S.R8 = BitAnd((S.R8 - S.R11), 0xFFFFFFFF)
        -- 0x00029c24 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029c28 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029c2c BNE
        if S.R11 ~= S.R0 then S.pc = 0x29be4 else S.pc = 0x29c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c14] = 7

EsoDoom.AotBlocks[0x29c30] = function(S)
        -- 0x00029c30 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x00029c34 JAL
        S.R1 = 0x29c38
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x29c30] = 2

EsoDoom.AotBlocks[0x29c38] = function(S)
        -- 0x00029c38 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029c3c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029c40 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029c44 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029c48 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029c4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029c50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c38] = 7

EsoDoom.AotBlocks[0x29c54] = function(S)
        -- 0x00029c54 BEQ
        if S.R14 == S.R0 then S.pc = 0x29c14 else S.pc = 0x29c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c54] = 1

EsoDoom.AotBlocks[0x29c58] = function(S)
        -- 0x00029c58 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029c5c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029c60 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029c64 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029c68 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029c6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029c70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29c58] = 7

EsoDoom.AotBlocks[0x29c74] = function(S)
        -- 0x00029c74 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00029c78 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029c7c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029c80 LH
        do local a = S.R10 + (140); local m = a % 4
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
        -- 0x00029c84 LH
        do local a = S.R10 + (142); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          if h >= 0x8000 then h = h + 0xFFFF0000 end
          S.R18 = h end
        -- 0x00029c88 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00029c8c SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00029c90 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00029c94 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029c98 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029c9c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029ca0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029ca4 JAL
        S.R1 = 0x29ca8
        S.pc = 0x279d0
        return
end
EsoDoom.AotBlockInsnCounts[0x29c74] = 13

EsoDoom.AotBlocks[0x29c9c] = function(S)
        -- 0x00029c9c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029ca0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029ca4 JAL
        S.R1 = 0x29ca8
        S.pc = 0x279d0
        return
end
EsoDoom.AotBlockInsnCounts[0x29c9c] = 3

EsoDoom.AotBlocks[0x29ca8] = function(S)
        -- 0x00029ca8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x29cc4 else S.pc = 0x29cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ca8] = 1

EsoDoom.AotBlocks[0x29cac] = function(S)
        -- 0x00029cac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029cb0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029cb4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029cb8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029cbc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029cc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29cac] = 6

EsoDoom.AotBlocks[0x29cc4] = function(S)
        -- 0x00029cc4 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x00029cc8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00029ccc LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x00029cd0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029cd4 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00029cd8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029cdc JAL
        S.R1 = 0x29ce0
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x29cc4] = 7

EsoDoom.AotBlocks[0x29ce0] = function(S)
        -- 0x00029ce0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029ce4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029ce8 JAL
        S.R1 = 0x29cec
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x29ce0] = 3

EsoDoom.AotBlocks[0x29cec] = function(S)
        -- 0x00029cec LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00029cf0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029cf4 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00029cf8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00029cfc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029d00 JAL
        S.R1 = 0x29d04
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x29cec] = 6

EsoDoom.AotBlocks[0x29d04] = function(S)
        -- 0x00029d04 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x00029d08 LW
        S.R13 = S.mem[(S.R8 + (88))] or 0
        -- 0x00029d0c LUI
        S.R12 = 0x80000000
        -- 0x00029d10 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x00029d14 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00029d18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029d1c SLLI
        S.R14 = BitAnd((S.R15 * 8388608), 0xFFFFFFFF)
        -- 0x00029d20 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00029d24 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00029d28 JAL
        S.R1 = 0x29d2c
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x29d04] = 10

EsoDoom.AotBlocks[0x29d2c] = function(S)
        -- 0x00029d2c LW
        S.R14 = S.mem[(S.R8 + (140))] or 0
        -- 0x00029d30 LUI
        S.R15 = 0xb60b6000
        -- 0x00029d34 ADDI
        S.R15 = BitAnd((S.R15 + (183)), 0xFFFFFFFF)
        -- 0x00029d38 SW
        S.mem[(S.R10 + (140))] = S.R14
        -- 0x00029d3c LW
        S.R14 = S.mem[(S.R8 + (144))] or 0
        -- 0x00029d40 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029d44 SW
        S.mem[(S.R10 + (144))] = S.R14
        -- 0x00029d48 LHU
        do local a = S.R8 + (148); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00029d4c SH
        do local a = S.R10 + (148)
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
        -- 0x00029d50 LBU
        do local a = S.R8 + (145); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029d54 LBU
        do local a = S.R8 + (144); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029d58 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00029d5c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00029d60 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00029d64 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00029d68 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00029d6c SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00029d70 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029d74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00029d78 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00029d7c SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x00029d80 SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x00029d84 LBU
        do local a = S.R8 + (148); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00029d88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x00029d8c BEQ
        if S.R15 == S.R0 then S.pc = 0x29d9c else S.pc = 0x29d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29d2c] = 25

EsoDoom.AotBlocks[0x29d90] = function(S)
        -- 0x00029d90 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x00029d94 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x20), 0xFFFFFFFF)
        -- 0x00029d98 SW
        S.mem[(S.R10 + (104))] = S.R15
        -- 0x00029d9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029da0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029da4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029da8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029dac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029db0 ADDI
        S.R15 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00029db4 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00029db8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029dbc JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x29d90] = 12

EsoDoom.AotBlocks[0x29d9c] = function(S)
        -- 0x00029d9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00029da0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029da4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029da8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029dac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029db0 ADDI
        S.R15 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00029db4 SW
        S.mem[(S.R13 + (124))] = S.R15
        -- 0x00029db8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029dbc JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x29d9c] = 9

EsoDoom.AotBlocks[0x29dc0] = function(S)
        -- 0x00029dc0 LW
        S.R14 = S.mem[(S.R10 + (88))] or 0
        -- 0x00029dc4 ADDI
        S.R13 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x00029dc8 LUI
        S.R15 = 0x485000
        -- 0x00029dcc MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00029dd0 ADDI
        S.R15 = BitAnd((S.R15 + (-1772)), 0xFFFFFFFF)
        -- 0x00029dd4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00029dd8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00029ddc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00029de0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00029de4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00029de8 LUI
        S.R18 = 0x488000
        -- 0x00029dec ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029df0 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x00029df4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00029df8 LW
        S.R15 = S.mem[(S.R15 + (48))] or 0
        -- 0x00029dfc SW
        S.mem[(S.R10 + (76))] = S.R0
        -- 0x00029e00 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00029e04 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00029e08 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00029e0c ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x00029e10 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029e14 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029e18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029e1c BEQ
        if S.R15 == S.R0 then S.pc = 0x29e6c else S.pc = 0x29e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29dc0] = 24

EsoDoom.AotBlocks[0x29e00] = function(S)
        -- 0x00029e00 SW
        S.mem[(S.R10 + (72))] = S.R0
        -- 0x00029e04 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00029e08 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00029e0c ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x00029e10 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029e14 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029e18 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029e1c BEQ
        if S.R15 == S.R0 then S.pc = 0x29e6c else S.pc = 0x29e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e00] = 8

EsoDoom.AotBlocks[0x29e20] = function(S)
        -- 0x00029e20 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00029e24 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x00029e28 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x00029e2c LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00029e30 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x00029e34 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x00029e38 SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x00029e3c SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x00029e40 BEQ
        if S.R15 == S.R0 then S.pc = 0x29ebc else S.pc = 0x29e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e20] = 9

EsoDoom.AotBlocks[0x29e44] = function(S)
        -- 0x00029e44 JALR
        do local t = S.R15 + (0); S.R1 = 0x29e48; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e44] = 1

EsoDoom.AotBlocks[0x29e54] = function(S)
        -- 0x00029e54 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00029e58 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00029e5c SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00029e60 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00029e64 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00029e68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29e20 else S.pc = 0x29e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e54] = 6

EsoDoom.AotBlocks[0x29e68] = function(S)
        -- 0x00029e68 BNE
        if S.R15 ~= S.R0 then S.pc = 0x29e20 else S.pc = 0x29e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e68] = 1

EsoDoom.AotBlocks[0x29e6c] = function(S)
        -- 0x00029e6c SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x00029e70 JAL
        S.R1 = 0x29e74
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x29e6c] = 2

EsoDoom.AotBlocks[0x29e74] = function(S)
        -- 0x00029e74 JAL
        S.R1 = 0x29e78
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x29e74] = 1

EsoDoom.AotBlocks[0x29e78] = function(S)
        -- 0x00029e78 LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x00029e7c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00029e80 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00029e84 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29e8c else S.pc = 0x29e88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e78] = 4

EsoDoom.AotBlocks[0x29e88] = function(S)
        -- 0x00029e88 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00029e8c SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x00029e90 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x00029e94 LUI
        S.R14 = 0xffff0000
        -- 0x00029e98 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029e9c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029ea0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00029ea4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029ea8 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00029eac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029eb0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029eb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029eb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e88] = 13

EsoDoom.AotBlocks[0x29e8c] = function(S)
        -- 0x00029e8c SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x00029e90 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x00029e94 LUI
        S.R14 = 0xffff0000
        -- 0x00029e98 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00029e9c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029ea0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00029ea4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029ea8 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00029eac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029eb0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029eb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029eb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e8c] = 12

EsoDoom.AotBlocks[0x29e9c] = function(S)
        -- 0x00029e9c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00029ea0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00029ea4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00029ea8 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x00029eac LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00029eb0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00029eb4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00029eb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29e9c] = 8

EsoDoom.AotBlocks[0x29ebc] = function(S)
        -- 0x00029ebc BNE
        if S.R14 ~= S.R0 then S.pc = 0x29e74 else S.pc = 0x29ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ebc] = 1

EsoDoom.AotBlocks[0x29ec0] = function(S)
        -- 0x00029ec0 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00029ec4 JAL
        S.pc = 0x29e54
        return
end
EsoDoom.AotBlockInsnCounts[0x29ec0] = 2

EsoDoom.AotBlocks[0x29ec8] = function(S)
        -- 0x00029ec8 LW
        S.R13 = S.mem[(S.R10 + (132))] or 0
        -- 0x00029ecc LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x00029ed0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029ed4 BEQ
        if S.R13 == S.R0 then S.pc = 0x29ee0 else S.pc = 0x29ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ec8] = 4

EsoDoom.AotBlocks[0x29ed8] = function(S)
        -- 0x00029ed8 LW
        S.R12 = S.mem[(S.R10 + (56))] or 0
        -- 0x00029edc BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29fcc else S.pc = 0x29ee0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ed8] = 2

EsoDoom.AotBlocks[0x29ee0] = function(S)
        -- 0x00029ee0 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00029ee4 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x00029ee8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00029eec SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00029ef0 SLLI
        S.R12 = BitAnd((S.R13 * 131072), 0xFFFFFFFF)
        -- 0x00029ef4 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f0c else S.pc = 0x29ef8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ee0] = 6

EsoDoom.AotBlocks[0x29ef8] = function(S)
        -- 0x00029ef8 LW
        S.R12 = S.mem[(S.R15 + (120))] or 0
        -- 0x00029efc BEQ
        if S.R12 == S.R0 then S.pc = 0x29f0c else S.pc = 0x29f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ef8] = 2

EsoDoom.AotBlocks[0x29f00] = function(S)
        -- 0x00029f00 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R13, 21), 0xFFFFFFFF)
        -- 0x00029f04 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x9)
        -- 0x00029f08 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a060 else S.pc = 0x29f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f00] = 3

EsoDoom.AotBlocks[0x29f04] = function(S)
        -- 0x00029f04 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x9)
        -- 0x00029f08 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a060 else S.pc = 0x29f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f04] = 2

EsoDoom.AotBlocks[0x29f0c] = function(S)
        -- 0x00029f0c LW
        S.R12 = S.mem[(S.R15 + (56))] or 0
        -- 0x00029f10 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x29f9c else S.pc = 0x29f14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f0c] = 2

EsoDoom.AotBlocks[0x29f14] = function(S)
        -- 0x00029f14 LW
        S.R10 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00029f18 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00029f1c LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x00029f20 BGEU
        if S.R11 >= S.R10 then S.pc = 0x29ff0 else S.pc = 0x29f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f14] = 4

EsoDoom.AotBlocks[0x29f24] = function(S)
        -- 0x00029f24 SLLI
        S.R11 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x00029f28 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a00c else S.pc = 0x29f2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f24] = 2

EsoDoom.AotBlocks[0x29f2c] = function(S)
        -- 0x00029f2c SUB
        S.R11 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00029f30 SW
        S.mem[(S.R15 + (80))] = S.R11
        -- 0x00029f34 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a178 else S.pc = 0x29f38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f2c] = 3

EsoDoom.AotBlocks[0x29f38] = function(S)
        -- 0x00029f38 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x00029f3c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00029f40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x00029f44 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00029f48 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a164 else S.pc = 0x29f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f38] = 5

EsoDoom.AotBlocks[0x29f3c] = function(S)
        -- 0x00029f3c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00029f40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x00029f44 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00029f48 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a164 else S.pc = 0x29f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f3c] = 4

EsoDoom.AotBlocks[0x29f4c] = function(S)
        -- 0x00029f4c LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00029f50 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x00029f54 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00029f58 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00029f5c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f98 else S.pc = 0x29f60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f4c] = 5

EsoDoom.AotBlocks[0x29f50] = function(S)
        -- 0x00029f50 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x00029f54 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00029f58 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00029f5c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f98 else S.pc = 0x29f60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f50] = 4

EsoDoom.AotBlocks[0x29f60] = function(S)
        -- 0x00029f60 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x00029f64 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f70 else S.pc = 0x29f68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f60] = 2

EsoDoom.AotBlocks[0x29f68] = function(S)
        -- 0x00029f68 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x00029f6c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00029f70 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00029f74 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x00029f78 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x00029f7c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f88 else S.pc = 0x29f80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f68] = 6

EsoDoom.AotBlocks[0x29f70] = function(S)
        -- 0x00029f70 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00029f74 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x00029f78 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x00029f7c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f88 else S.pc = 0x29f80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f70] = 4

EsoDoom.AotBlocks[0x29f80] = function(S)
        -- 0x00029f80 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00029f84 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x00029f88 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00029f8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x00029f90 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00029f94 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a164 else S.pc = 0x29f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f80] = 6

EsoDoom.AotBlocks[0x29f88] = function(S)
        -- 0x00029f88 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00029f8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x00029f90 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00029f94 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a164 else S.pc = 0x29f98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f88] = 4

EsoDoom.AotBlocks[0x29f98] = function(S)
        -- 0x00029f98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f98] = 1

EsoDoom.AotBlocks[0x29f9c] = function(S)
        -- 0x00029f9c ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00029fa0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x29f50 else S.pc = 0x29fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x29f9c] = 2

EsoDoom.AotBlocks[0x29fa4] = function(S)
        -- 0x00029fa4 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00029fa8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a034 else S.pc = 0x29fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fa4] = 2

EsoDoom.AotBlocks[0x29fac] = function(S)
        -- 0x00029fac LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x00029fb0 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00029fb4 LUI
        S.R10 = 0xfffe0000
        -- 0x00029fb8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x00029fbc SW
        S.mem[(S.R15 + (80))] = S.R10
        -- 0x00029fc0 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f98 else S.pc = 0x29fc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29fac] = 6

EsoDoom.AotBlocks[0x29fc4] = function(S)
        -- 0x00029fc4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00029fc8 JAL
        S.pc = 0x29f70
        return
end
EsoDoom.AotBlockInsnCounts[0x29fc4] = 2

EsoDoom.AotBlocks[0x29fcc] = function(S)
        -- 0x00029fcc LW
        S.R10 = S.mem[(S.R13 + (28))] or 0
        -- 0x00029fd0 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00029fd4 LUI
        S.R11 = 0x290000
        -- 0x00029fd8 SUB
        S.R10 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00029fdc SUB
        S.R12 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00029fe0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 3), 0xFFFFFFFF)
        -- 0x00029fe4 SW
        S.mem[(S.R13 + (28))] = S.R10
        -- 0x00029fe8 SW
        S.mem[(S.R13 + (32))] = S.R12
        -- 0x00029fec JAL
        S.pc = 0x29ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x29fcc] = 9

EsoDoom.AotBlocks[0x29ff0] = function(S)
        -- 0x00029ff0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a044 else S.pc = 0x29ff4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ff0] = 1

EsoDoom.AotBlocks[0x29ff4] = function(S)
        -- 0x00029ff4 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x00029ff8 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x00029ffc BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f3c else S.pc = 0x2a000 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x29ff4] = 3

EsoDoom.AotBlocks[0x2a000] = function(S)
        -- 0x0002a000 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a004 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a008 JAL
        S.pc = 0x29f3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a000] = 3

EsoDoom.AotBlocks[0x2a00c] = function(S)
        -- 0x0002a00c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x29f38 else S.pc = 0x2a010 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a00c] = 1

EsoDoom.AotBlocks[0x2a010] = function(S)
        -- 0x0002a010 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a014 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a16c else S.pc = 0x2a018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a010] = 2

EsoDoom.AotBlocks[0x2a018] = function(S)
        -- 0x0002a018 LUI
        S.R10 = 0xfff80000
        -- 0x0002a01c BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a16c else S.pc = 0x2a020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a018] = 2

EsoDoom.AotBlocks[0x2a020] = function(S)
        -- 0x0002a020 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a024 SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a028 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a02c SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a030 JAL
        S.pc = 0x29f3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a020] = 5

EsoDoom.AotBlocks[0x2a034] = function(S)
        -- 0x0002a034 LUI
        S.R11 = 0xffff0000
        -- 0x0002a038 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0002a03c SW
        S.mem[(S.R15 + (80))] = S.R12
        -- 0x0002a040 JAL
        S.pc = 0x29f50
        return
end
EsoDoom.AotBlockInsnCounts[0x2a034] = 4

EsoDoom.AotBlocks[0x2a044] = function(S)
        -- 0x0002a044 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a048 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a054 else S.pc = 0x2a04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a044] = 2

EsoDoom.AotBlocks[0x2a04c] = function(S)
        -- 0x0002a04c LUI
        S.R10 = 0xfff80000
        -- 0x0002a050 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a180 else S.pc = 0x2a054 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a04c] = 2

EsoDoom.AotBlocks[0x2a054] = function(S)
        -- 0x0002a054 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a058 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a05c JAL
        S.pc = 0x29ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a054] = 3

EsoDoom.AotBlocks[0x2a060] = function(S)
        -- 0x0002a060 LW
        S.R13 = S.mem[(S.R12 + (16))] or 0
        -- 0x0002a064 LW
        S.R14 = S.mem[(S.R12 + (12))] or 0
        -- 0x0002a068 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002a06c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002a070 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002a074 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0002a078 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x0002a07c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002a080 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002a084 JAL
        S.R1 = 0x2a088
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x2a060] = 10

EsoDoom.AotBlocks[0x2a088] = function(S)
        -- 0x0002a088 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a08c LW
        S.R12 = S.mem[(S.R15 + (120))] or 0
        -- 0x0002a090 LW
        S.R13 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a094 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002a098 LW
        S.R12 = S.mem[(S.R12 + (20))] or 0
        -- 0x0002a09c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0002a0a0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002a0a4 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x0002a0a8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a194 else S.pc = 0x2a0ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a088] = 9

EsoDoom.AotBlocks[0x2a0ac] = function(S)
        -- 0x0002a0ac BEQ
        if S.R13 == S.R0 then S.pc = 0x2a23c else S.pc = 0x2a0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0ac] = 1

EsoDoom.AotBlocks[0x2a0b0] = function(S)
        -- 0x0002a0b0 SLLI
        S.R12 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002a0b4 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002a0b8 BGE
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a23c else S.pc = 0x2a0bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0b0] = 3

EsoDoom.AotBlocks[0x2a0bc] = function(S)
        -- 0x0002a0bc LUI
        S.R12 = 0x40000
        -- 0x0002a0c0 LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002a0c4 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002a0c8 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0002a0cc LW
        S.R12 = S.mem[(S.R15 + (56))] or 0
        -- 0x0002a0d0 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a1d8 else S.pc = 0x2a0d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0bc] = 6

EsoDoom.AotBlocks[0x2a0cc] = function(S)
        -- 0x0002a0cc LW
        S.R12 = S.mem[(S.R15 + (56))] or 0
        -- 0x0002a0d0 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a1d8 else S.pc = 0x2a0d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0cc] = 2

EsoDoom.AotBlocks[0x2a0d4] = function(S)
        -- 0x0002a0d4 LW
        S.R10 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0002a0d8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002a0dc LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a0e0 BGEU
        if S.R11 >= S.R10 then S.pc = 0x2a208 else S.pc = 0x2a0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0d4] = 4

EsoDoom.AotBlocks[0x2a0e4] = function(S)
        -- 0x0002a0e4 SLLI
        S.R11 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a0e8 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a224 else S.pc = 0x2a0ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0e4] = 2

EsoDoom.AotBlocks[0x2a0ec] = function(S)
        -- 0x0002a0ec SUB
        S.R11 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a0f0 SW
        S.mem[(S.R15 + (80))] = S.R11
        -- 0x0002a0f4 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a1b4 else S.pc = 0x2a0f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0ec] = 3

EsoDoom.AotBlocks[0x2a0f8] = function(S)
        -- 0x0002a0f8 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a0fc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a100 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a104 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a108 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a268 else S.pc = 0x2a10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0f8] = 5

EsoDoom.AotBlocks[0x2a0fc] = function(S)
        -- 0x0002a0fc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a100 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a104 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a108 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a268 else S.pc = 0x2a10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a0fc] = 4

EsoDoom.AotBlocks[0x2a10c] = function(S)
        -- 0x0002a10c LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002a110 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a114 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a118 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002a11c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a158 else S.pc = 0x2a120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a10c] = 5

EsoDoom.AotBlocks[0x2a110] = function(S)
        -- 0x0002a110 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a114 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a118 ADD
        S.R14 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002a11c BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a158 else S.pc = 0x2a120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a110] = 4

EsoDoom.AotBlocks[0x2a120] = function(S)
        -- 0x0002a120 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a124 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a130 else S.pc = 0x2a128 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a120] = 2

EsoDoom.AotBlocks[0x2a128] = function(S)
        -- 0x0002a128 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a12c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a130 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0002a134 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a138 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a13c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a148 else S.pc = 0x2a140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a128] = 6

EsoDoom.AotBlocks[0x2a130] = function(S)
        -- 0x0002a130 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x0002a134 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a138 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a13c BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a148 else S.pc = 0x2a140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a130] = 4

EsoDoom.AotBlocks[0x2a140] = function(S)
        -- 0x0002a140 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a144 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a148 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a14c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a150 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a154 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a268 else S.pc = 0x2a158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a140] = 6

EsoDoom.AotBlocks[0x2a148] = function(S)
        -- 0x0002a148 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0002a14c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x11)
        -- 0x0002a150 ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0002a154 BEQ
        if S.R14 == S.R12 then S.pc = 0x2a268 else S.pc = 0x2a158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a148] = 4

EsoDoom.AotBlocks[0x2a158] = function(S)
        -- 0x0002a158 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a15c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002a160 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a158] = 3

EsoDoom.AotBlocks[0x2a164] = function(S)
        -- 0x0002a164 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a168 JAL
        S.pc = 0x29dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a164] = 2

EsoDoom.AotBlocks[0x2a16c] = function(S)
        -- 0x0002a16c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a170 SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a174 JAL
        S.pc = 0x29f3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a16c] = 3

EsoDoom.AotBlocks[0x2a178] = function(S)
        -- 0x0002a178 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002a17c JAL
        S.pc = 0x2a010
        return
end
EsoDoom.AotBlockInsnCounts[0x2a178] = 2

EsoDoom.AotBlocks[0x2a180] = function(S)
        -- 0x0002a180 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a184 SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a188 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a18c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a190 JAL
        S.pc = 0x29ff4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a180] = 5

EsoDoom.AotBlocks[0x2a194] = function(S)
        -- 0x0002a194 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002a198 SUB
        S.R12 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0002a19c LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002a1a0 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a0cc else S.pc = 0x2a1a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a194] = 4

EsoDoom.AotBlocks[0x2a1a4] = function(S)
        -- 0x0002a1a4 LUI
        S.R12 = 0xfffc0000
        -- 0x0002a1a8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002a1ac SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0002a1b0 JAL
        S.pc = 0x2a0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1a4] = 4

EsoDoom.AotBlocks[0x2a1b4] = function(S)
        -- 0x0002a1b4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002a1b8 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a1bc BEQ
        if S.R11 == S.R0 then S.pc = 0x2a1d0 else S.pc = 0x2a1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1b4] = 3

EsoDoom.AotBlocks[0x2a1b8] = function(S)
        -- 0x0002a1b8 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a1bc BEQ
        if S.R11 == S.R0 then S.pc = 0x2a1d0 else S.pc = 0x2a1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1b8] = 2

EsoDoom.AotBlocks[0x2a1c0] = function(S)
        -- 0x0002a1c0 LUI
        S.R10 = 0xfff80000
        -- 0x0002a1c4 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a1d0 else S.pc = 0x2a1c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1c0] = 2

EsoDoom.AotBlocks[0x2a1c8] = function(S)
        -- 0x0002a1c8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a1cc SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a1d0 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a1d4 JAL
        S.pc = 0x2a0f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1c8] = 4

EsoDoom.AotBlocks[0x2a1d0] = function(S)
        -- 0x0002a1d0 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a1d4 JAL
        S.pc = 0x2a0f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1d0] = 2

EsoDoom.AotBlocks[0x2a1d8] = function(S)
        -- 0x0002a1d8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x0002a1dc BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a110 else S.pc = 0x2a1e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1d8] = 2

EsoDoom.AotBlocks[0x2a1e0] = function(S)
        -- 0x0002a1e0 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x0002a1e4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2a22c else S.pc = 0x2a1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1e0] = 2

EsoDoom.AotBlocks[0x2a1e8] = function(S)
        -- 0x0002a1e8 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002a1ec LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002a1f0 LUI
        S.R10 = 0xfffe0000
        -- 0x0002a1f4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0002a1f8 SW
        S.mem[(S.R15 + (80))] = S.R10
        -- 0x0002a1fc BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a158 else S.pc = 0x2a200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a1e8] = 6

EsoDoom.AotBlocks[0x2a200] = function(S)
        -- 0x0002a200 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a204 JAL
        S.pc = 0x2a130
        return
end
EsoDoom.AotBlockInsnCounts[0x2a200] = 2

EsoDoom.AotBlocks[0x2a208] = function(S)
        -- 0x0002a208 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a244 else S.pc = 0x2a20c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a208] = 1

EsoDoom.AotBlocks[0x2a20c] = function(S)
        -- 0x0002a20c SW
        S.mem[(S.R15 + (20))] = S.R12
        -- 0x0002a210 SLLI
        S.R12 = BitAnd((S.R13 * 128), 0xFFFFFFFF)
        -- 0x0002a214 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a0fc else S.pc = 0x2a218 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a20c] = 3

EsoDoom.AotBlocks[0x2a218] = function(S)
        -- 0x0002a218 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0002a21c SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002a220 JAL
        S.pc = 0x2a0fc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a218] = 3

EsoDoom.AotBlocks[0x2a224] = function(S)
        -- 0x0002a224 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a0f8 else S.pc = 0x2a228 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a224] = 1

EsoDoom.AotBlocks[0x2a228] = function(S)
        -- 0x0002a228 JAL
        S.pc = 0x2a1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a228] = 1

EsoDoom.AotBlocks[0x2a22c] = function(S)
        -- 0x0002a22c LUI
        S.R11 = 0xffff0000
        -- 0x0002a230 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0002a234 SW
        S.mem[(S.R15 + (80))] = S.R12
        -- 0x0002a238 JAL
        S.pc = 0x2a110
        return
end
EsoDoom.AotBlockInsnCounts[0x2a22c] = 4

EsoDoom.AotBlocks[0x2a23c] = function(S)
        -- 0x0002a23c LW
        S.R13 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002a240 JAL
        S.pc = 0x2a0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a23c] = 2

EsoDoom.AotBlocks[0x2a244] = function(S)
        -- 0x0002a244 LW
        S.R11 = S.mem[(S.R15 + (132))] or 0
        -- 0x0002a248 BEQ
        if S.R11 == S.R0 then S.pc = 0x2a278 else S.pc = 0x2a24c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a244] = 2

EsoDoom.AotBlocks[0x2a24c] = function(S)
        -- 0x0002a24c LUI
        S.R10 = 0xfff80000
        -- 0x0002a250 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a278 else S.pc = 0x2a254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a24c] = 2

EsoDoom.AotBlocks[0x2a254] = function(S)
        -- 0x0002a254 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0002a258 SW
        S.mem[(S.R11 + (32))] = S.R14
        -- 0x0002a25c SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a260 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a264 JAL
        S.pc = 0x2a20c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a254] = 5

EsoDoom.AotBlocks[0x2a268] = function(S)
        -- 0x0002a268 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a26c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a270 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002a274 JAL
        S.pc = 0x29dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a268] = 4

EsoDoom.AotBlocks[0x2a278] = function(S)
        -- 0x0002a278 SW
        S.mem[(S.R15 + (80))] = S.R0
        -- 0x0002a27c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a280 JAL
        S.pc = 0x2a20c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a278] = 3

EsoDoom.AotBlocks[0x2a284] = function(S)
        -- 0x0002a284 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002a288 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002a28c LW
        S.R18 = S.mem[(S.R10 + (72))] or 0
        -- 0x0002a290 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002a294 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002a298 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002a29c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002a2a0 LW
        S.R19 = S.mem[(S.R10 + (76))] or 0
        -- 0x0002a2a4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a2a8 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2a400 else S.pc = 0x2a2ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a284] = 10

EsoDoom.AotBlocks[0x2a2ac] = function(S)
        -- 0x0002a2ac BEQ
        if S.R19 == S.R0 then S.pc = 0x2a5e8 else S.pc = 0x2a2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2ac] = 1

EsoDoom.AotBlocks[0x2a2b0] = function(S)
        -- 0x0002a2b0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002a2b4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002a2b8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002a2bc SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002a2c0 LUI
        S.R15 = 0x1e0000
        -- 0x0002a2c4 LW
        S.R23 = S.mem[(S.R10 + (132))] or 0
        -- 0x0002a2c8 BGE
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a42c else S.pc = 0x2a2cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2b0] = 7

EsoDoom.AotBlocks[0x2a2cc] = function(S)
        -- 0x0002a2cc SW
        S.mem[(S.R9 + (76))] = S.R15
        -- 0x0002a2d0 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a2d4 LUI
        S.R22 = 0x485000
        -- 0x0002a2d8 LUI
        S.R21 = 0x488000
        -- 0x0002a2dc ADDI
        S.R22 = BitAnd((S.R22 + (-1772)), 0xFFFFFFFF)
        -- 0x0002a2e0 ADDI
        S.R21 = BitAnd((S.R21 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a2e4 LUI
        S.R20 = 0xf0000
        -- 0x0002a2e8 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002a2ec LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002a2f0 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2f8 else S.pc = 0x2a2f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2cc] = 10

EsoDoom.AotBlocks[0x2a2d4] = function(S)
        -- 0x0002a2d4 LUI
        S.R22 = 0x485000
        -- 0x0002a2d8 LUI
        S.R21 = 0x488000
        -- 0x0002a2dc ADDI
        S.R22 = BitAnd((S.R22 + (-1772)), 0xFFFFFFFF)
        -- 0x0002a2e0 ADDI
        S.R21 = BitAnd((S.R21 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a2e4 LUI
        S.R20 = 0xf0000
        -- 0x0002a2e8 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002a2ec LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002a2f0 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2f8 else S.pc = 0x2a2f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2d4] = 8

EsoDoom.AotBlocks[0x2a2e8] = function(S)
        -- 0x0002a2e8 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002a2ec LW
        S.R12 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002a2f0 BLT
        do local a = S.R20; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2f8 else S.pc = 0x2a2f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2e8] = 3

EsoDoom.AotBlocks[0x2a2f4] = function(S)
        -- 0x0002a2f4 BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a534 else S.pc = 0x2a2f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2f4] = 1

EsoDoom.AotBlocks[0x2a2f8] = function(S)
        -- 0x0002a2f8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x0002a2fc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R19, 31), 0xFFFFFFFF)
        -- 0x0002a300 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x0002a304 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0002a308 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002a30c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0002a310 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0002a314 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002a318 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a31c SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x0002a320 SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 1), 0xFFFFFFFF)
        -- 0x0002a324 JAL
        S.R1 = 0x2a328
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2a2f8] = 12

EsoDoom.AotBlocks[0x2a328] = function(S)
        -- 0x0002a328 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2a33c else S.pc = 0x2a32c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a328] = 1

EsoDoom.AotBlocks[0x2a32c] = function(S)
        -- 0x0002a32c LW
        S.R15 = S.mem[(S.R9 + (132))] or 0
        -- 0x0002a330 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a440 else S.pc = 0x2a334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a32c] = 2

EsoDoom.AotBlocks[0x2a334] = function(S)
        -- 0x0002a334 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a338 JAL
        S.R1 = 0x2a33c
        S.pc = 0x27f30
        return
end
EsoDoom.AotBlockInsnCounts[0x2a334] = 2

EsoDoom.AotBlocks[0x2a33c] = function(S)
        -- 0x0002a33c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R19), 0xFFFFFFFF)
        -- 0x0002a340 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a2e8 else S.pc = 0x2a344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a33c] = 2

EsoDoom.AotBlocks[0x2a344] = function(S)
        -- 0x0002a344 BEQ
        if S.R23 == S.R0 then S.pc = 0x2a354 else S.pc = 0x2a348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a344] = 1

EsoDoom.AotBlocks[0x2a348] = function(S)
        -- 0x0002a348 LW
        S.R15 = S.mem[(S.R23 + (204))] or 0
        -- 0x0002a34c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0002a350 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a5b4 else S.pc = 0x2a354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a348] = 3

EsoDoom.AotBlocks[0x2a354] = function(S)
        -- 0x0002a354 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a358 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002a35c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x101)
        -- 0x0002a360 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2a588 else S.pc = 0x2a364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a354] = 4

EsoDoom.AotBlocks[0x2a364] = function(S)
        -- 0x0002a364 LW
        S.R14 = S.mem[(S.R9 + (56))] or 0
        -- 0x0002a368 LW
        S.R13 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002a36c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a588 else S.pc = 0x2a370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a364] = 3

EsoDoom.AotBlocks[0x2a370] = function(S)
        -- 0x0002a370 SLLI
        S.R13 = BitAnd((S.R15 * 2048), 0xFFFFFFFF)
        -- 0x0002a374 LW
        S.R10 = S.mem[(S.R9 + (72))] or 0
        -- 0x0002a378 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a568 else S.pc = 0x2a37c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a370] = 3

EsoDoom.AotBlocks[0x2a37c] = function(S)
        -- 0x0002a37c LUI
        S.R14 = 0x1000
        -- 0x0002a380 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002a384 LUI
        S.R15 = 0x2000
        -- 0x0002a388 ADD
        S.R13 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002a38c ADDI
        S.R15 = BitAnd((S.R15 + (-2)), 0xFFFFFFFF)
        -- 0x0002a390 BLTU
        if S.R15 < S.R13 then S.pc = 0x2a678 else S.pc = 0x2a394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a37c] = 6

EsoDoom.AotBlocks[0x2a394] = function(S)
        -- 0x0002a394 LW
        S.R13 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002a398 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0002a39c BLTU
        if S.R15 < S.R14 then S.pc = 0x2a678 else S.pc = 0x2a3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a394] = 3

EsoDoom.AotBlocks[0x2a3a0] = function(S)
        -- 0x0002a3a0 BEQ
        if S.R23 == S.R0 then S.pc = 0x2a3e4 else S.pc = 0x2a3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3a0] = 1

EsoDoom.AotBlocks[0x2a3a4] = function(S)
        -- 0x0002a3a4 LB
        do local a = S.R23 + (8); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R15 = v end
        -- 0x0002a3a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a678 else S.pc = 0x2a3ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3a4] = 2

EsoDoom.AotBlocks[0x2a3ac] = function(S)
        -- 0x0002a3ac LB
        do local a = S.R23 + (9); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R15 = v end
        -- 0x0002a3b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a678 else S.pc = 0x2a3b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3ac] = 2

EsoDoom.AotBlocks[0x2a3b4] = function(S)
        -- 0x0002a3b4 LW
        S.R8 = S.mem[(S.R23 + (0))] or 0
        -- 0x0002a3b8 LUI
        S.R20 = 0x488000
        -- 0x0002a3bc ADDI
        S.R20 = BitAnd((S.R20 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a3c0 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0002a3c4 LUI
        S.R14 = 0xb6db7000
        -- 0x0002a3c8 ADDI
        S.R14 = BitAnd((S.R14 + (-585)), 0xFFFFFFFF)
        -- 0x0002a3cc SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x0002a3d0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002a3d4 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002a3d8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002a3dc ADDI
        S.R15 = BitAnd((S.R15 + (-150)), 0xFFFFFFFF)
        -- 0x0002a3e0 BGEU
        if S.R14 >= S.R15 then S.pc = 0x2a730 else S.pc = 0x2a3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3b4] = 12

EsoDoom.AotBlocks[0x2a3e4] = function(S)
        -- 0x0002a3e4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a3e8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a3ec LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a3f0 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a3f4 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a3f8 SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a3fc JAL
        S.pc = 0x2a598
        return
end
EsoDoom.AotBlockInsnCounts[0x2a3e4] = 7

EsoDoom.AotBlocks[0x2a400] = function(S)
        -- 0x0002a400 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002a404 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002a408 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002a40c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002a410 LUI
        S.R15 = 0x1e0000
        -- 0x0002a414 LW
        S.R23 = S.mem[(S.R10 + (132))] or 0
        -- 0x0002a418 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a66c else S.pc = 0x2a41c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a400] = 7

EsoDoom.AotBlocks[0x2a41c] = function(S)
        -- 0x0002a41c SW
        S.mem[(S.R9 + (72))] = S.R15
        -- 0x0002a420 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002a424 LUI
        S.R15 = 0x1e0000
        -- 0x0002a428 BLT
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2cc else S.pc = 0x2a42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a41c] = 4

EsoDoom.AotBlocks[0x2a424] = function(S)
        -- 0x0002a424 LUI
        S.R15 = 0x1e0000
        -- 0x0002a428 BLT
        do local a = S.R15; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a2cc else S.pc = 0x2a42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a424] = 2

EsoDoom.AotBlocks[0x2a42c] = function(S)
        -- 0x0002a42c LUI
        S.R15 = 0xffe20000
        -- 0x0002a430 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a2d4 else S.pc = 0x2a434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a42c] = 2

EsoDoom.AotBlocks[0x2a434] = function(S)
        -- 0x0002a434 JAL
        S.pc = 0x2a2cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2a434] = 1

EsoDoom.AotBlocks[0x2a438] = function(S)
        -- 0x0002a438 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a43c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a440 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a444 SLLI
        S.R14 = BitAnd((S.R15 * 32768), 0xFFFFFFFF)
        -- 0x0002a448 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a55c else S.pc = 0x2a44c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a438] = 5

EsoDoom.AotBlocks[0x2a440] = function(S)
        -- 0x0002a440 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a444 SLLI
        S.R14 = BitAnd((S.R15 * 32768), 0xFFFFFFFF)
        -- 0x0002a448 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a55c else S.pc = 0x2a44c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a440] = 3

EsoDoom.AotBlocks[0x2a44c] = function(S)
        -- 0x0002a44c LW
        S.R15 = S.mem[(S.R3 + (-360))] or 0
        -- 0x0002a450 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a468 else S.pc = 0x2a454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a44c] = 2

EsoDoom.AotBlocks[0x2a454] = function(S)
        -- 0x0002a454 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x0002a458 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a468 else S.pc = 0x2a45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a454] = 2

EsoDoom.AotBlocks[0x2a45c] = function(S)
        -- 0x0002a45c LH
        do local a = S.R15 + (10); local m = a % 4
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
        -- 0x0002a460 LW
        S.R15 = S.mem[(S.R3 + (400))] or 0
        -- 0x0002a464 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a6d4 else S.pc = 0x2a468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a45c] = 3

EsoDoom.AotBlocks[0x2a468] = function(S)
        -- 0x0002a468 LW
        S.R15 = S.mem[(S.R9 + (88))] or 0
        -- 0x0002a46c ADDI
        S.R14 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002a470 SW
        S.mem[(S.R9 + (80))] = S.R0
        -- 0x0002a474 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002a478 SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a47c SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a480 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a484 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0002a488 LW
        S.R15 = S.mem[(S.R15 + (48))] or 0
        -- 0x0002a48c SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a490 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a494 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a498 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x0002a49c BEQ
        if S.R15 == S.R0 then S.pc = 0x2a4ec else S.pc = 0x2a4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a468] = 14

EsoDoom.AotBlocks[0x2a4a0] = function(S)
        -- 0x0002a4a0 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002a4a4 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002a4a8 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002a4ac LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002a4b0 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x0002a4b4 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002a4b8 SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x0002a4bc SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x0002a4c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a528 else S.pc = 0x2a4c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4a0] = 9

EsoDoom.AotBlocks[0x2a4c4] = function(S)
        -- 0x0002a4c4 JALR
        do local t = S.R15 + (0); S.R1 = 0x2a4c8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4c4] = 1

EsoDoom.AotBlocks[0x2a4d4] = function(S)
        -- 0x0002a4d4 SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a4d8 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a4dc SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a4e0 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x0002a4e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a4e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a4a0 else S.pc = 0x2a4ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4d4] = 6

EsoDoom.AotBlocks[0x2a4ec] = function(S)
        -- 0x0002a4ec SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002a4f0 JAL
        S.R1 = 0x2a4f4
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4ec] = 2

EsoDoom.AotBlocks[0x2a4f4] = function(S)
        -- 0x0002a4f4 JAL
        S.R1 = 0x2a4f8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4f4] = 1

EsoDoom.AotBlocks[0x2a4f8] = function(S)
        -- 0x0002a4f8 LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x0002a4fc ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002a500 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002a504 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a50c else S.pc = 0x2a508 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a4f8] = 4

EsoDoom.AotBlocks[0x2a508] = function(S)
        -- 0x0002a508 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002a50c SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002a510 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a514 LUI
        S.R14 = 0xffff0000
        -- 0x0002a518 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002a51c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002a520 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x0002a524 JAL
        S.pc = 0x2a33c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a508] = 8

EsoDoom.AotBlocks[0x2a50c] = function(S)
        -- 0x0002a50c SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002a510 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a514 LUI
        S.R14 = 0xffff0000
        -- 0x0002a518 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002a51c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002a520 SW
        S.mem[(S.R9 + (104))] = S.R15
        -- 0x0002a524 JAL
        S.pc = 0x2a33c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a50c] = 7

EsoDoom.AotBlocks[0x2a528] = function(S)
        -- 0x0002a528 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2a4f4 else S.pc = 0x2a52c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a528] = 1

EsoDoom.AotBlocks[0x2a52c] = function(S)
        -- 0x0002a52c LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002a530 JAL
        S.pc = 0x2a4d4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a52c] = 2

EsoDoom.AotBlocks[0x2a534] = function(S)
        -- 0x0002a534 ADD
        S.R12 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002a538 ADD
        S.R11 = BitAnd((S.R18 + S.R11), 0xFFFFFFFF)
        -- 0x0002a53c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a540 JAL
        S.R1 = 0x2a544
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2a534] = 4

EsoDoom.AotBlocks[0x2a544] = function(S)
        -- 0x0002a544 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2a344 else S.pc = 0x2a548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a544] = 1

EsoDoom.AotBlocks[0x2a548] = function(S)
        -- 0x0002a548 LW
        S.R15 = S.mem[(S.R9 + (132))] or 0
        -- 0x0002a54c BEQ
        if S.R15 == S.R0 then S.pc = 0x2a438 else S.pc = 0x2a550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a548] = 2

EsoDoom.AotBlocks[0x2a550] = function(S)
        -- 0x0002a550 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a554 JAL
        S.R1 = 0x2a558
        S.pc = 0x27f30
        return
end
EsoDoom.AotBlockInsnCounts[0x2a550] = 2

EsoDoom.AotBlocks[0x2a558] = function(S)
        -- 0x0002a558 JAL
        S.pc = 0x2a344
        return
end
EsoDoom.AotBlockInsnCounts[0x2a558] = 1

EsoDoom.AotBlocks[0x2a55c] = function(S)
        -- 0x0002a55c SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a560 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a564 JAL
        S.pc = 0x2a33c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a55c] = 3

EsoDoom.AotBlocks[0x2a568] = function(S)
        -- 0x0002a568 LUI
        S.R13 = 0x4000
        -- 0x0002a56c ADD
        S.R12 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0002a570 LUI
        S.R15 = 0x8000
        -- 0x0002a574 BGEU
        if S.R15 >= S.R12 then S.pc = 0x2a704 else S.pc = 0x2a578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a568] = 4

EsoDoom.AotBlocks[0x2a578] = function(S)
        -- 0x0002a578 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x0002a57c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a580 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a584 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a678 else S.pc = 0x2a588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a578] = 4

EsoDoom.AotBlocks[0x2a588] = function(S)
        -- 0x0002a588 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a58c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a590 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a594 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a598 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a59c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a5a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a5a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a5a8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a5ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a5b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a588] = 11

EsoDoom.AotBlocks[0x2a598] = function(S)
        -- 0x0002a598 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a59c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a5a0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a5a4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a5a8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a5ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a5b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a598] = 7

EsoDoom.AotBlocks[0x2a5b4] = function(S)
        -- 0x0002a5b4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a5b8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a5bc SW
        S.mem[(S.R9 + (76))] = S.R0
        -- 0x0002a5c0 SW
        S.mem[(S.R9 + (72))] = S.R0
        -- 0x0002a5c4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a5c8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a5cc LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a5d0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a5d4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a5d8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a5dc LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a5e0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a5e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5b4] = 13

EsoDoom.AotBlocks[0x2a5e8] = function(S)
        -- 0x0002a5e8 LW
        S.R14 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002a5ec SLLI
        S.R15 = BitAnd((S.R14 * 128), 0xFFFFFFFF)
        -- 0x0002a5f0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a598 else S.pc = 0x2a5f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5e8] = 3

EsoDoom.AotBlocks[0x2a5f4] = function(S)
        -- 0x0002a5f4 LW
        S.R15 = S.mem[(S.R10 + (92))] or 0
        -- 0x0002a5f8 LUI
        S.R13 = 0xff000000
        -- 0x0002a5fc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0002a600 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002a604 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0002a608 LUI
        S.R18 = 0x488000
        -- 0x0002a60c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002a610 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a614 SW
        S.mem[(S.R10 + (80))] = S.R0
        -- 0x0002a618 SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x0002a61c SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a620 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a624 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a628 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0002a62c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a630 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a724 else S.pc = 0x2a634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a5f4] = 16

EsoDoom.AotBlocks[0x2a61c] = function(S)
        -- 0x0002a61c SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a620 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a624 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a628 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x0002a62c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a630 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a724 else S.pc = 0x2a634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a61c] = 6

EsoDoom.AotBlocks[0x2a634] = function(S)
        -- 0x0002a634 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002a638 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002a63c LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002a640 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002a644 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x0002a648 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002a64c SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x0002a650 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x0002a654 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a6c8 else S.pc = 0x2a658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a634] = 9

EsoDoom.AotBlocks[0x2a658] = function(S)
        -- 0x0002a658 JALR
        do local t = S.R15 + (0); S.R1 = 0x2a65c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a658] = 1

EsoDoom.AotBlocks[0x2a664] = function(S)
        -- 0x0002a664 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002a668 JAL
        S.pc = 0x2a61c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a664] = 2

EsoDoom.AotBlocks[0x2a66c] = function(S)
        -- 0x0002a66c LUI
        S.R15 = 0xffe20000
        -- 0x0002a670 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a41c else S.pc = 0x2a674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a66c] = 2

EsoDoom.AotBlocks[0x2a674] = function(S)
        -- 0x0002a674 JAL
        S.pc = 0x2a424
        return
end
EsoDoom.AotBlockInsnCounts[0x2a674] = 1

EsoDoom.AotBlocks[0x2a678] = function(S)
        -- 0x0002a678 LUI
        S.R11 = 0xf000
        -- 0x0002a67c ADDI
        S.R11 = BitAnd((S.R11 + (-2048)), 0xFFFFFFFF)
        -- 0x0002a680 JAL
        S.R1 = 0x2a684
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a678] = 3

EsoDoom.AotBlocks[0x2a684] = function(S)
        -- 0x0002a684 SW
        S.mem[(S.R9 + (72))] = S.R10
        -- 0x0002a688 LW
        S.R10 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002a68c LUI
        S.R11 = 0xf000
        -- 0x0002a690 ADDI
        S.R11 = BitAnd((S.R11 + (-2048)), 0xFFFFFFFF)
        -- 0x0002a694 JAL
        S.R1 = 0x2a698
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a684] = 5

EsoDoom.AotBlocks[0x2a698] = function(S)
        -- 0x0002a698 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a69c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a6a0 SW
        S.mem[(S.R9 + (76))] = S.R10
        -- 0x0002a6a4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a6a8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a6ac LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a6b0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a6b4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a6b8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a6bc LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a6c0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a6c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a698] = 12

EsoDoom.AotBlocks[0x2a6c8] = function(S)
        -- 0x0002a6c8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2a664 else S.pc = 0x2a6cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a6c8] = 1

EsoDoom.AotBlocks[0x2a6cc] = function(S)
        -- 0x0002a6cc LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a6d0 JAL
        S.pc = 0x2a598
        return
end
EsoDoom.AotBlockInsnCounts[0x2a6cc] = 2

EsoDoom.AotBlocks[0x2a6d4] = function(S)
        -- 0x0002a6d4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a6d8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002a6dc LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002a6e0 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002a6e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a6e8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a6ec LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a6f0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a6f4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a6f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a6fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a700 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a6d4] = 12

EsoDoom.AotBlocks[0x2a6e8] = function(S)
        -- 0x0002a6e8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002a6ec LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002a6f0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002a6f4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002a6f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a6fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002a700 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a6e8] = 7

EsoDoom.AotBlocks[0x2a704] = function(S)
        -- 0x0002a704 LW
        S.R12 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002a708 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002a70c BGEU
        if S.R15 >= S.R13 then S.pc = 0x2a37c else S.pc = 0x2a710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a704] = 3

EsoDoom.AotBlocks[0x2a710] = function(S)
        -- 0x0002a710 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x0002a714 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a718 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a71c BNE
        if S.R14 ~= S.R15 then S.pc = 0x2a588 else S.pc = 0x2a720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a710] = 4

EsoDoom.AotBlocks[0x2a720] = function(S)
        -- 0x0002a720 JAL
        S.pc = 0x2a37c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a720] = 1

EsoDoom.AotBlocks[0x2a724] = function(S)
        -- 0x0002a724 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002a728 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002a72c JAL
        S.pc = 0x2a6e8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a724] = 3

EsoDoom.AotBlocks[0x2a730] = function(S)
        -- 0x0002a730 ADDI
        S.R19 = BitAnd((S.R0 + (149)), 0xFFFFFFFF)
        -- 0x0002a734 SLLI
        S.R18 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0002a738 SUB
        S.R15 = BitAnd((S.R18 - S.R19), 0xFFFFFFFF)
        -- 0x0002a73c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002a740 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002a744 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002a748 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a74c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002a750 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002a754 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002a758 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002a75c SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002a760 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002a764 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a768 BEQ
        if S.R13 == S.R0 then S.pc = 0x2a774 else S.pc = 0x2a76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a730] = 15

EsoDoom.AotBlocks[0x2a734] = function(S)
        -- 0x0002a734 SLLI
        S.R18 = BitAnd((S.R19 * 8), 0xFFFFFFFF)
        -- 0x0002a738 SUB
        S.R15 = BitAnd((S.R18 - S.R19), 0xFFFFFFFF)
        -- 0x0002a73c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002a740 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002a744 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002a748 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a74c LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002a750 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002a754 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002a758 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002a75c SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002a760 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002a764 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a768 BEQ
        if S.R13 == S.R0 then S.pc = 0x2a774 else S.pc = 0x2a76c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a734] = 14

EsoDoom.AotBlocks[0x2a76c] = function(S)
        -- 0x0002a76c JALR
        do local t = S.R13 + (0); S.R1 = 0x2a770; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a76c] = 1

EsoDoom.AotBlocks[0x2a774] = function(S)
        -- 0x0002a774 SUB
        S.R15 = BitAnd((S.R18 - S.R19), 0xFFFFFFFF)
        -- 0x0002a778 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002a77c ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002a780 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2a3e4 else S.pc = 0x2a784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a774] = 4

EsoDoom.AotBlocks[0x2a784] = function(S)
        -- 0x0002a784 LW
        S.R19 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002a788 BNE
        if S.R19 ~= S.R0 then S.pc = 0x2a734 else S.pc = 0x2a78c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a784] = 2

EsoDoom.AotBlocks[0x2a78c] = function(S)
        -- 0x0002a78c SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x0002a790 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a794 JAL
        S.R1 = 0x2a798
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a78c] = 3

EsoDoom.AotBlocks[0x2a798] = function(S)
        -- 0x0002a798 JAL
        S.pc = 0x2a3e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a798] = 1

EsoDoom.AotBlocks[0x2a79c] = function(S)
        -- 0x0002a79c LW
        S.R15 = S.mem[(S.R10 + (72))] or 0
        -- 0x0002a7a0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002a7a4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002a7a8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002a7ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002a7b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a7bc else S.pc = 0x2a7b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a79c] = 6

EsoDoom.AotBlocks[0x2a7b4] = function(S)
        -- 0x0002a7b4 LW
        S.R15 = S.mem[(S.R10 + (76))] or 0
        -- 0x0002a7b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a820 else S.pc = 0x2a7bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7b4] = 2

EsoDoom.AotBlocks[0x2a7bc] = function(S)
        -- 0x0002a7bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a7c0 JAL
        S.R1 = 0x2a7c4
        S.pc = 0x2a284
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7bc] = 2

EsoDoom.AotBlocks[0x2a7c4] = function(S)
        -- 0x0002a7c4 LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0002a7c8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002a7cc BEQ
        if S.R14 == S.R15 then S.pc = 0x2a810 else S.pc = 0x2a7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7c4] = 3

EsoDoom.AotBlocks[0x2a7d0] = function(S)
        -- 0x0002a7d0 LW
        S.R14 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002a7d4 LW
        S.R15 = S.mem[(S.R9 + (56))] or 0
        -- 0x0002a7d8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2a7e4 else S.pc = 0x2a7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7d0] = 3

EsoDoom.AotBlocks[0x2a7dc] = function(S)
        -- 0x0002a7dc LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x0002a7e0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a7f8 else S.pc = 0x2a7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7dc] = 2

EsoDoom.AotBlocks[0x2a7e4] = function(S)
        -- 0x0002a7e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a7e8 JAL
        S.R1 = 0x2a7ec
        S.pc = 0x29ec8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7e4] = 2

EsoDoom.AotBlocks[0x2a7ec] = function(S)
        -- 0x0002a7ec LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0002a7f0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002a7f4 BEQ
        if S.R14 == S.R15 then S.pc = 0x2a810 else S.pc = 0x2a7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7ec] = 3

EsoDoom.AotBlocks[0x2a7f8] = function(S)
        -- 0x0002a7f8 LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x0002a7fc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002a800 BEQ
        if S.R15 == S.R14 then S.pc = 0x2a830 else S.pc = 0x2a804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a7f8] = 3

EsoDoom.AotBlocks[0x2a804] = function(S)
        -- 0x0002a804 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002a808 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002a80c BEQ
        if S.R15 == S.R0 then S.pc = 0x2a884 else S.pc = 0x2a810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a804] = 3

EsoDoom.AotBlocks[0x2a810] = function(S)
        -- 0x0002a810 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a814 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a818 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002a81c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a810] = 4

EsoDoom.AotBlocks[0x2a820] = function(S)
        -- 0x0002a820 LW
        S.R15 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002a824 SLLI
        S.R14 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0002a828 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a7bc else S.pc = 0x2a82c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a820] = 3

EsoDoom.AotBlocks[0x2a82c] = function(S)
        -- 0x0002a82c JAL
        S.pc = 0x2a7d0
        return
end
EsoDoom.AotBlockInsnCounts[0x2a82c] = 1

EsoDoom.AotBlocks[0x2a830] = function(S)
        -- 0x0002a830 LW
        S.R15 = S.mem[(S.R9 + (104))] or 0
        -- 0x0002a834 SLLI
        S.R14 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x0002a838 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a810 else S.pc = 0x2a83c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a830] = 3

EsoDoom.AotBlocks[0x2a83c] = function(S)
        -- 0x0002a83c LW
        S.R15 = S.mem[(S.R3 + (-720))] or 0
        -- 0x0002a840 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a810 else S.pc = 0x2a844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a83c] = 2

EsoDoom.AotBlocks[0x2a844] = function(S)
        -- 0x0002a844 LW
        S.R15 = S.mem[(S.R9 + (116))] or 0
        -- 0x0002a848 ADDI
        S.R14 = BitAnd((S.R0 + (419)), 0xFFFFFFFF)
        -- 0x0002a84c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002a850 SW
        S.mem[(S.R9 + (116))] = S.R15
        -- 0x0002a854 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2a810 else S.pc = 0x2a858 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a844] = 5

EsoDoom.AotBlocks[0x2a858] = function(S)
        -- 0x0002a858 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002a85c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x0002a860 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2a810 else S.pc = 0x2a864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a858] = 3

EsoDoom.AotBlocks[0x2a864] = function(S)
        -- 0x0002a864 JAL
        S.R1 = 0x2a868
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2a864] = 1

EsoDoom.AotBlocks[0x2a868] = function(S)
        -- 0x0002a868 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002a86c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a810 else S.pc = 0x2a870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a868] = 2

EsoDoom.AotBlocks[0x2a870] = function(S)
        -- 0x0002a870 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a874 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a878 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a87c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002a880 JAL
        S.pc = 0x29c74
        return
end
EsoDoom.AotBlockInsnCounts[0x2a870] = 5

EsoDoom.AotBlocks[0x2a884] = function(S)
        -- 0x0002a884 LW
        S.R15 = S.mem[(S.R9 + (100))] or 0
        -- 0x0002a888 LUI
        S.R14 = 0x488000
        -- 0x0002a88c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002a890 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002a894 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002a898 ADDI
        S.R18 = BitAnd((S.R14 + (-1456)), 0xFFFFFFFF)
        -- 0x0002a89c SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a8a0 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a8a4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a8a8 ADD
        S.R8 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0002a8ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a8b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a8fc else S.pc = 0x2a8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a884] = 12

EsoDoom.AotBlocks[0x2a89c] = function(S)
        -- 0x0002a89c SLLI
        S.R8 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002a8a0 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002a8a4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002a8a8 ADD
        S.R8 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0002a8ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002a8b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a8fc else S.pc = 0x2a8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a89c] = 6

EsoDoom.AotBlocks[0x2a8b4] = function(S)
        -- 0x0002a8b4 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0002a8b8 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002a8bc LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0002a8c0 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002a8c4 SW
        S.mem[(S.R9 + (100))] = S.R8
        -- 0x0002a8c8 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002a8cc SW
        S.mem[(S.R9 + (36))] = S.R12
        -- 0x0002a8d0 SW
        S.mem[(S.R9 + (40))] = S.R13
        -- 0x0002a8d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2a8ec else S.pc = 0x2a8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8b4] = 9

EsoDoom.AotBlocks[0x2a8d8] = function(S)
        -- 0x0002a8d8 JALR
        do local t = S.R15 + (0); S.R1 = 0x2a8dc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8d8] = 1

EsoDoom.AotBlocks[0x2a8e4] = function(S)
        -- 0x0002a8e4 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002a8e8 JAL
        S.pc = 0x2a89c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8e4] = 2

EsoDoom.AotBlocks[0x2a8ec] = function(S)
        -- 0x0002a8ec BEQ
        if S.R14 == S.R0 then S.pc = 0x2a8e4 else S.pc = 0x2a8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8ec] = 1

EsoDoom.AotBlocks[0x2a8f0] = function(S)
        -- 0x0002a8f0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002a8f4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002a8f8 JAL
        S.pc = 0x2a810
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8f0] = 3

EsoDoom.AotBlocks[0x2a8fc] = function(S)
        -- 0x0002a8fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002a900 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002a904 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a908 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002a90c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a910 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002a914 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2a8fc] = 7

EsoDoom.AotBlocks[0x2a918] = function(S)
        -- 0x0002a918 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002a91c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002a920 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2a954 else S.pc = 0x2a924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a918] = 3

EsoDoom.AotBlocks[0x2a924] = function(S)
        -- 0x0002a924 LW
        S.R6 = S.mem[(S.R3 + (-300))] or 0
        -- 0x0002a928 LW
        S.R15 = S.mem[(S.R3 + (-296))] or 0
        -- 0x0002a92c BEQ
        if S.R15 == S.R6 then S.pc = 0x2a954 else S.pc = 0x2a930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a924] = 3

EsoDoom.AotBlocks[0x2a930] = function(S)
        -- 0x0002a930 LUI
        S.R15 = 0x499000
        -- 0x0002a934 ADDI
        S.R15 = BitAnd((S.R15 + (1852)), 0xFFFFFFFF)
        -- 0x0002a938 SLLI
        S.R17 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0002a93c ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0002a940 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a944 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002a948 ADDI
        S.R14 = BitAnd((S.R0 + (1049)), 0xFFFFFFFF)
        -- 0x0002a94c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002a950 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2a958 else S.pc = 0x2a954 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a930] = 9

EsoDoom.AotBlocks[0x2a954] = function(S)
        -- 0x0002a954 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a954] = 1

EsoDoom.AotBlocks[0x2a958] = function(S)
        -- 0x0002a958 ADD
        S.R15 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x0002a95c LUI
        S.R14 = 0x49a000
        -- 0x0002a960 ADDI
        S.R14 = BitAnd((S.R14 + (-1732)), 0xFFFFFFFF)
        -- 0x0002a964 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002a968 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002a96c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002a970 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002a974 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002a978 LH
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
          S.R14 = h end
        -- 0x0002a97c LH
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
          S.R11 = h end
        -- 0x0002a980 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002a984 SLLI
        S.R8 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0002a988 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002a98c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a990 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002a994 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0002a998 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002a99c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002a9a0 SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x0002a9a4 JAL
        S.R1 = 0x2a9a8
        S.pc = 0x3cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x2a958] = 20

EsoDoom.AotBlocks[0x2a9a8] = function(S)
        -- 0x0002a9a8 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002a9ac LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002a9b0 ADDI
        S.R13 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002a9b4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002a9b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002a9bc JAL
        S.R1 = 0x2a9c0
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9a8] = 6

EsoDoom.AotBlocks[0x2a9c0] = function(S)
        -- 0x0002a9c0 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002a9c4 LUI
        S.R29 = 0x485000
        -- 0x0002a9c8 ADDI
        S.R29 = BitAnd((S.R29 + (-1772)), 0xFFFFFFFF)
        -- 0x0002a9cc LH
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
          S.R12 = h end
        -- 0x0002a9d0 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002a9d4 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002a9d8 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002a9dc ADDI
        S.R15 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0002a9e0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002a9e4 ADDI
        S.R16 = BitAnd((S.R0 + (137)), 0xFFFFFFFF)
        -- 0x0002a9e8 JAL
        S.pc = 0x2a9f4
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9c0] = 11

EsoDoom.AotBlocks[0x2a9ec] = function(S)
        -- 0x0002a9ec ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0002a9f0 BEQ
        if S.R13 == S.R16 then S.pc = 0x2aa00 else S.pc = 0x2a9f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9ec] = 2

EsoDoom.AotBlocks[0x2a9f4] = function(S)
        -- 0x0002a9f4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002a9f8 ADDI
        S.R15 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0002a9fc BNE
        if S.R12 ~= S.R14 then S.pc = 0x2a9ec else S.pc = 0x2aa00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2a9f4] = 3

EsoDoom.AotBlocks[0x2aa00] = function(S)
        -- 0x0002aa00 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002aa04 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002aa08 LUI
        S.R12 = 0x80000000
        -- 0x0002aa0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002aa10 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0002aa14 SW
        S.mem[(S.R2 + (0))] = S.R6
        -- 0x0002aa18 ADD
        S.R29 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x0002aa1c LW
        S.R15 = S.mem[(S.R29 + (84))] or 0
        -- 0x0002aa20 SLLI
        S.R14 = BitAnd((S.R15 * 8388608), 0xFFFFFFFF)
        -- 0x0002aa24 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0002aa28 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0002aa2c JAL
        S.R1 = 0x2aa30
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa00] = 12

EsoDoom.AotBlocks[0x2aa30] = function(S)
        -- 0x0002aa30 LW
        S.R6 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002aa34 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002aa38 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002aa3c ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x0002aa40 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0002aa44 ADD
        S.R14 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x0002aa48 LHU
        do local a = S.R14 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x0002aa4c LHU
        do local a = S.R14 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0002aa50 LHU
        do local a = S.R14 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0002aa54 LHU
        do local a = S.R14 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0002aa58 SH
        do local a = S.R10 + (142)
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
        -- 0x0002aa5c SH
        do local a = S.R10 + (146)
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
        -- 0x0002aa60 SH
        do local a = S.R10 + (140)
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
        -- 0x0002aa64 SH
        do local a = S.R10 + (144)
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
        -- 0x0002aa68 LHU
        do local a = S.R14 + (8); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0002aa6c LUI
        S.R15 = 0xb60b6000
        -- 0x0002aa70 ADDI
        S.R15 = BitAnd((S.R15 + (183)), 0xFFFFFFFF)
        -- 0x0002aa74 SH
        do local a = S.R10 + (148)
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
        -- 0x0002aa78 LH
        do local a = S.R14 + (4); local m = a % 4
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
        -- 0x0002aa7c LW
        S.R14 = S.mem[(S.R3 + (-300))] or 0
        -- 0x0002aa80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002aa84 MULH
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002aa88 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002aa8c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002aa90 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7f)
        -- 0x0002aa94 SW
        S.mem[(S.R3 + (-300))] = S.R14
        -- 0x0002aa98 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002aa9c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002aaa0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x0002aaa4 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0002aaa8 SLLI
        S.R15 = BitAnd((S.R15 * 536870912), 0xFFFFFFFF)
        -- 0x0002aaac SW
        S.mem[(S.R10 + (32))] = S.R15
        -- 0x0002aab0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002aab4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aa30] = 34

EsoDoom.AotBlocks[0x2aab8] = function(S)
        -- 0x0002aab8 LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aabc LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aac0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002aac4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0002aac8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2ac94 else S.pc = 0x2aacc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aab8] = 5

EsoDoom.AotBlocks[0x2aacc] = function(S)
        -- 0x0002aacc SLLI
        S.R16 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002aad0 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x0002aad4 ADDI
        S.R16 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0002aad8 LUI
        S.R15 = 0x498000
        -- 0x0002aadc SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0002aae0 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x0002aae4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002aae8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002aaec BEQ
        if S.R15 == S.R0 then S.pc = 0x2ac94 else S.pc = 0x2aaf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aacc] = 9

EsoDoom.AotBlocks[0x2aaf0] = function(S)
        -- 0x0002aaf0 SLLI
        S.R6 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x0002aaf4 ADD
        S.R17 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0002aaf8 LUI
        S.R15 = 0x498000
        -- 0x0002aafc SLLI
        S.R17 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x0002ab00 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0002ab04 ADD
        S.R17 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0002ab08 LW
        S.R13 = S.mem[(S.R17 + (4))] or 0
        -- 0x0002ab0c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002ab10 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002ab14 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002ab18 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002ab1c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ab20 BEQ
        if S.R13 == S.R14 then S.pc = 0x2ac98 else S.pc = 0x2ab24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aaf0] = 13

EsoDoom.AotBlocks[0x2ab24] = function(S)
        -- 0x0002ab24 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002ab28 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0002ab2c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0002ab30 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ab34 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ab38 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ab3c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ab40 SLLI
        S.R11 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x0002ab44 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0002ab48 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0002ab4c OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0002ab50 SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002ab54 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ab58 LUI
        S.R12 = 0x80000000
        -- 0x0002ab5c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0002ab60 JAL
        S.R1 = 0x2ab64
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2ab24] = 16

EsoDoom.AotBlocks[0x2ab64] = function(S)
        -- 0x0002ab64 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ab68 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ab6c LUI
        S.R15 = 0x498000
        -- 0x0002ab70 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0002ab74 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0002ab78 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x0002ab7c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ab80 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0002ab84 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ab88 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ab8c LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ab90 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ab94 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x0002ab98 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2abb0 else S.pc = 0x2ab9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ab64] = 14

EsoDoom.AotBlocks[0x2ab9c] = function(S)
        -- 0x0002ab9c LW
        S.R13 = S.mem[(S.R10 + (104))] or 0
        -- 0x0002aba0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002aba4 SLLI
        S.R14 = BitAnd((S.R14 * 67108864), 0xFFFFFFFF)
        -- 0x0002aba8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0002abac SW
        S.mem[(S.R10 + (104))] = S.R14
        -- 0x0002abb0 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002abb4 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002abb8 LUI
        S.R14 = 0xb60b6000
        -- 0x0002abbc SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002abc0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002abc4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002abc8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002abcc ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002abd0 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002abd4 ADD
        S.R6 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0002abd8 SLLI
        S.R6 = BitAnd((S.R6 * 32), 0xFFFFFFFF)
        -- 0x0002abdc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0002abe0 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x0002abe4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002abe8 SW
        S.mem[(S.R12 + (132))] = S.R17
        -- 0x0002abec SW
        S.mem[(S.R12 + (108))] = S.R11
        -- 0x0002abf0 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002abf4 LUI
        S.R11 = 0x290000
        -- 0x0002abf8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002abfc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002ac00 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0002ac04 SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002ac08 SW
        S.mem[(S.R12 + (32))] = S.R14
        -- 0x0002ac0c SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0002ac10 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0002ac14 SW
        S.mem[(S.R15 + (208))] = S.R0
        -- 0x0002ac18 SW
        S.mem[(S.R15 + (224))] = S.R0
        -- 0x0002ac1c SW
        S.mem[(S.R15 + (228))] = S.R0
        -- 0x0002ac20 SW
        S.mem[(S.R15 + (232))] = S.R0
        -- 0x0002ac24 SW
        S.mem[(S.R15 + (240))] = S.R0
        -- 0x0002ac28 SW
        S.mem[(S.R15 + (244))] = S.R0
        -- 0x0002ac2c SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x0002ac30 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002ac34 JAL
        S.R1 = 0x2ac38
        S.pc = 0x2d2c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ab9c] = 39

EsoDoom.AotBlocks[0x2abb0] = function(S)
        -- 0x0002abb0 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002abb4 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002abb8 LUI
        S.R14 = 0xb60b6000
        -- 0x0002abbc SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002abc0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002abc4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002abc8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002abcc ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002abd0 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002abd4 ADD
        S.R6 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x0002abd8 SLLI
        S.R6 = BitAnd((S.R6 * 32), 0xFFFFFFFF)
        -- 0x0002abdc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0002abe0 LW
        S.R11 = S.mem[(S.R15 + (40))] or 0
        -- 0x0002abe4 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002abe8 SW
        S.mem[(S.R12 + (132))] = S.R17
        -- 0x0002abec SW
        S.mem[(S.R12 + (108))] = S.R11
        -- 0x0002abf0 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002abf4 LUI
        S.R11 = 0x290000
        -- 0x0002abf8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002abfc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002ac00 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0002ac04 SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002ac08 SW
        S.mem[(S.R12 + (32))] = S.R14
        -- 0x0002ac0c SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0002ac10 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0002ac14 SW
        S.mem[(S.R15 + (208))] = S.R0
        -- 0x0002ac18 SW
        S.mem[(S.R15 + (224))] = S.R0
        -- 0x0002ac1c SW
        S.mem[(S.R15 + (228))] = S.R0
        -- 0x0002ac20 SW
        S.mem[(S.R15 + (232))] = S.R0
        -- 0x0002ac24 SW
        S.mem[(S.R15 + (240))] = S.R0
        -- 0x0002ac28 SW
        S.mem[(S.R15 + (244))] = S.R0
        -- 0x0002ac2c SW
        S.mem[(S.R15 + (28))] = S.R11
        -- 0x0002ac30 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x0002ac34 JAL
        S.R1 = 0x2ac38
        S.pc = 0x2d2c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2abb0] = 34

EsoDoom.AotBlocks[0x2ac38] = function(S)
        -- 0x0002ac38 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002ac3c BEQ
        if S.R14 == S.R0 then S.pc = 0x2ac60 else S.pc = 0x2ac40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac38] = 2

EsoDoom.AotBlocks[0x2ac40] = function(S)
        -- 0x0002ac40 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002ac44 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ac48 SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x0002ac4c SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x0002ac50 SW
        S.mem[(S.R15 + (84))] = S.R14
        -- 0x0002ac54 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x0002ac58 SW
        S.mem[(S.R15 + (92))] = S.R14
        -- 0x0002ac5c SW
        S.mem[(S.R15 + (96))] = S.R14
        -- 0x0002ac60 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac64 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002ac6c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0002ac70 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002ac74 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0002ac78 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002ac7c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002ac80 BEQ
        if S.R15 == S.R14 then S.pc = 0x2acbc else S.pc = 0x2ac84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac40] = 17

EsoDoom.AotBlocks[0x2ac60] = function(S)
        -- 0x0002ac60 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac64 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ac68 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002ac6c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0002ac70 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002ac74 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0002ac78 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002ac7c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0002ac80 BEQ
        if S.R15 == S.R14 then S.pc = 0x2acbc else S.pc = 0x2ac84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac60] = 9

EsoDoom.AotBlocks[0x2ac84] = function(S)
        -- 0x0002ac84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002ac88 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002ac8c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002ac90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac84] = 4

EsoDoom.AotBlocks[0x2ac94] = function(S)
        -- 0x0002ac94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac94] = 1

EsoDoom.AotBlocks[0x2ac98] = function(S)
        -- 0x0002ac98 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002ac9c SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002aca0 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0002aca4 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0002aca8 JAL
        S.R1 = 0x2acac
        S.pc = 0x177e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2ac98] = 5

EsoDoom.AotBlocks[0x2acac] = function(S)
        -- 0x0002acac LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002acb0 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002acb4 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002acb8 JAL
        S.pc = 0x2ab24
        return
end
EsoDoom.AotBlockInsnCounts[0x2acac] = 4

EsoDoom.AotBlocks[0x2acbc] = function(S)
        -- 0x0002acbc JAL
        S.R1 = 0x2acc0
        S.pc = 0x4373c
        return
end
EsoDoom.AotBlockInsnCounts[0x2acbc] = 1

EsoDoom.AotBlocks[0x2acc0] = function(S)
        -- 0x0002acc0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002acc4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002acc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002accc JAL
        S.pc = 0x1a9cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2acc0] = 4

EsoDoom.AotBlocks[0x2acd0] = function(S)
        -- 0x0002acd0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002acd4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002acd8 LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002acdc LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ace0 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0002ace4 SLLI
        S.R11 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0002ace8 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0002acec SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002acf0 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0002acf4 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002acf8 BEQ
        if S.R11 == S.R15 then S.pc = 0x2af14 else S.pc = 0x2acfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2acd0] = 11

EsoDoom.AotBlocks[0x2acfc] = function(S)
        -- 0x0002acfc BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af08 else S.pc = 0x2ad00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2acfc] = 1

EsoDoom.AotBlocks[0x2ad00] = function(S)
        -- 0x0002ad00 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ad04 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2af40 else S.pc = 0x2ad08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad00] = 2

EsoDoom.AotBlocks[0x2ad08] = function(S)
        -- 0x0002ad08 LBU
        do local a = S.R10 + (9); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ad0c LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ad10 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0002ad14 LW
        S.R14 = S.mem[(S.R3 + (-772))] or 0
        -- 0x0002ad18 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0002ad1c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0002ad20 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0002ad24 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2ad30 else S.pc = 0x2ad28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad08] = 8

EsoDoom.AotBlocks[0x2ad28] = function(S)
        -- 0x0002ad28 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x0002ad2c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2af08 else S.pc = 0x2ad30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad28] = 2

EsoDoom.AotBlocks[0x2ad30] = function(S)
        -- 0x0002ad30 LW
        S.R14 = S.mem[(S.R3 + (-716))] or 0
        -- 0x0002ad34 BEQ
        if S.R14 == S.R0 then S.pc = 0x2afb8 else S.pc = 0x2ad38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad30] = 2

EsoDoom.AotBlocks[0x2ad38] = function(S)
        -- 0x0002ad38 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002ad3c BEQ
        if S.R14 == S.R13 then S.pc = 0x2ad4c else S.pc = 0x2ad40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad38] = 2

EsoDoom.AotBlocks[0x2ad40] = function(S)
        -- 0x0002ad40 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002ad44 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ad48 SLL
        S.R14 = BitAnd((S.R13 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x0002ad4c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002ad50 BEQ
        if S.R15 == S.R0 then S.pc = 0x2af08 else S.pc = 0x2ad54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad40] = 5

EsoDoom.AotBlocks[0x2ad4c] = function(S)
        -- 0x0002ad4c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0002ad50 BEQ
        if S.R15 == S.R0 then S.pc = 0x2af08 else S.pc = 0x2ad54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad4c] = 2

EsoDoom.AotBlocks[0x2ad54] = function(S)
        -- 0x0002ad54 LUI
        S.R17 = 0x485000
        -- 0x0002ad58 ADDI
        S.R17 = BitAnd((S.R17 + (-1772)), 0xFFFFFFFF)
        -- 0x0002ad5c ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0002ad60 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002ad64 ADDI
        S.R13 = BitAnd((S.R0 + (137)), 0xFFFFFFFF)
        -- 0x0002ad68 JAL
        S.pc = 0x2ad74
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad54] = 6

EsoDoom.AotBlocks[0x2ad6c] = function(S)
        -- 0x0002ad6c ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0002ad70 BEQ
        if S.R6 == S.R13 then S.pc = 0x2afc0 else S.pc = 0x2ad74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad6c] = 2

EsoDoom.AotBlocks[0x2ad74] = function(S)
        -- 0x0002ad74 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002ad78 ADDI
        S.R15 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0002ad7c BNE
        if S.R14 ~= S.R11 then S.pc = 0x2ad6c else S.pc = 0x2ad80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad74] = 3

EsoDoom.AotBlocks[0x2ad80] = function(S)
        -- 0x0002ad80 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002ad84 BEQ
        if S.R15 == S.R0 then S.pc = 0x2ada0 else S.pc = 0x2ad88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad80] = 2

EsoDoom.AotBlocks[0x2ad88] = function(S)
        -- 0x0002ad88 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002ad8c MUL
        do local a = S.R6; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002ad90 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002ad94 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x0002ad98 SLLI
        S.R14 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0002ad9c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2af08 else S.pc = 0x2ada0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ad88] = 6

EsoDoom.AotBlocks[0x2ada0] = function(S)
        -- 0x0002ada0 LW
        S.R15 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x0002ada4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2b038 else S.pc = 0x2ada8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ada0] = 2

EsoDoom.AotBlocks[0x2ada8] = function(S)
        -- 0x0002ada8 ADDI
        S.R15 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x0002adac BEQ
        if S.R6 == S.R15 then S.pc = 0x2af08 else S.pc = 0x2adb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ada8] = 2

EsoDoom.AotBlocks[0x2adb0] = function(S)
        -- 0x0002adb0 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002adb4 MUL
        do local a = S.R6; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002adb8 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002adbc LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x0002adc0 SLLI
        S.R15 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0002adc4 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2af08 else S.pc = 0x2adc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2adb0] = 6

EsoDoom.AotBlocks[0x2adc8] = function(S)
        -- 0x0002adc8 LBU
        do local a = S.R16 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002adcc LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002add0 LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002add4 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002add8 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x0002addc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0002ade0 SLLI
        S.R11 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x0002ade4 SLLI
        S.R15 = BitAnd((S.R12 * 8388608), 0xFFFFFFFF)
        -- 0x0002ade8 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0002adec SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0002adf0 LUI
        S.R15 = 0x80000000
        -- 0x0002adf4 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x0002adf8 ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0002adfc SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x0002ae00 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0002ae04 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002ae08 JAL
        S.R1 = 0x2ae0c
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2adc8] = 17

EsoDoom.AotBlocks[0x2ae0c] = function(S)
        -- 0x0002ae0c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ae10 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ae14 LBU
        do local a = S.R16 + (7); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae18 LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae1c LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae20 LBU
        do local a = S.R16 + (1); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae24 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae28 LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae2c LBU
        do local a = S.R16 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae30 LBU
        do local a = S.R16 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae34 LBU
        do local a = S.R16 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae38 SB
        do local a = S.R15 + (148)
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
        -- 0x0002ae3c SB
        do local a = S.R15 + (140)
          local v = S.R29; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002ae40 SB
        do local a = S.R15 + (141)
          local v = S.R28; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002ae44 SB
        do local a = S.R15 + (142)
          local v = S.R6; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002ae48 SB
        do local a = S.R15 + (143)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002ae4c SB
        do local a = S.R15 + (144)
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
        -- 0x0002ae50 SB
        do local a = S.R15 + (145)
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
        -- 0x0002ae54 SB
        do local a = S.R15 + (146)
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
        -- 0x0002ae58 SB
        do local a = S.R15 + (147)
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
        -- 0x0002ae5c LBU
        do local a = S.R16 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002ae60 LW
        S.R14 = S.mem[(S.R15 + (96))] or 0
        -- 0x0002ae64 SB
        do local a = S.R15 + (149)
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
        -- 0x0002ae68 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2ae8c else S.pc = 0x2ae6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae0c] = 24

EsoDoom.AotBlocks[0x2ae6c] = function(S)
        -- 0x0002ae6c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002ae70 JAL
        S.R1 = 0x2ae74
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae6c] = 2

EsoDoom.AotBlocks[0x2ae74] = function(S)
        -- 0x0002ae74 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ae78 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ae7c LW
        S.R14 = S.mem[(S.R15 + (96))] or 0
        -- 0x0002ae80 REM
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = a
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local rem = a % b
            if rem < 0 then rem = rem + 0x100000000 end
            r = rem
          end
          S.R14 = r end
        -- 0x0002ae84 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002ae88 SW
        S.mem[(S.R15 + (96))] = S.R14
        -- 0x0002ae8c LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002ae90 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0002ae94 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2aea4 else S.pc = 0x2ae98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae74] = 9

EsoDoom.AotBlocks[0x2ae8c] = function(S)
        -- 0x0002ae8c LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x0002ae90 SLLI
        S.R14 = BitAnd((S.R12 * 512), 0xFFFFFFFF)
        -- 0x0002ae94 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2aea4 else S.pc = 0x2ae98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae8c] = 3

EsoDoom.AotBlocks[0x2ae98] = function(S)
        -- 0x0002ae98 LW
        S.R14 = S.mem[(S.R3 + (-788))] or 0
        -- 0x0002ae9c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002aea0 SW
        S.mem[(S.R3 + (-788))] = S.R14
        -- 0x0002aea4 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0002aea8 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2aeb8 else S.pc = 0x2aeac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ae98] = 5

EsoDoom.AotBlocks[0x2aea4] = function(S)
        -- 0x0002aea4 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0002aea8 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2aeb8 else S.pc = 0x2aeac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aea4] = 2

EsoDoom.AotBlocks[0x2aeac] = function(S)
        -- 0x0002aeac LW
        S.R14 = S.mem[(S.R3 + (-792))] or 0
        -- 0x0002aeb0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002aeb4 SW
        S.mem[(S.R3 + (-792))] = S.R14
        -- 0x0002aeb8 LBU
        do local a = S.R16 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aebc LBU
        do local a = S.R16 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aec0 LUI
        S.R14 = 0xb60b6000
        -- 0x0002aec4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002aec8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002aecc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002aed0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002aed4 ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002aed8 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002aedc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002aee0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002aee4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002aee8 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0002aeec SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002aef0 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x0002aef4 LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aef8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0002aefc BEQ
        if S.R14 == S.R0 then S.pc = 0x2af08 else S.pc = 0x2af00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aeac] = 21

EsoDoom.AotBlocks[0x2aeb8] = function(S)
        -- 0x0002aeb8 LBU
        do local a = S.R16 + (5); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aebc LBU
        do local a = S.R16 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aec0 LUI
        S.R14 = 0xb60b6000
        -- 0x0002aec4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002aec8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R11), 0xFFFFFFFF)
        -- 0x0002aecc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002aed0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002aed4 ADDI
        S.R14 = BitAnd((S.R14 + (183)), 0xFFFFFFFF)
        -- 0x0002aed8 MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x0002aedc SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0002aee0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002aee4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0002aee8 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0002aeec SLLI
        S.R14 = BitAnd((S.R14 * 536870912), 0xFFFFFFFF)
        -- 0x0002aef0 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x0002aef4 LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002aef8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0002aefc BEQ
        if S.R14 == S.R0 then S.pc = 0x2af08 else S.pc = 0x2af00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2aeb8] = 18

EsoDoom.AotBlocks[0x2af00] = function(S)
        -- 0x0002af00 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x20), 0xFFFFFFFF)
        -- 0x0002af04 SW
        S.mem[(S.R15 + (104))] = S.R12
        -- 0x0002af08 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002af0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002af10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af00] = 5

EsoDoom.AotBlocks[0x2af08] = function(S)
        -- 0x0002af08 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002af0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002af10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af08] = 3

EsoDoom.AotBlocks[0x2af14] = function(S)
        -- 0x0002af14 LW
        S.R10 = S.mem[(S.R3 + (-264))] or 0
        -- 0x0002af18 LUI
        S.R15 = 0x49a000
        -- 0x0002af1c ADDI
        S.R15 = BitAnd((S.R15 + (-104)), 0xFFFFFFFF)
        -- 0x0002af20 BGEU
        if S.R10 >= S.R15 then S.pc = 0x2af08 else S.pc = 0x2af24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af14] = 4

EsoDoom.AotBlocks[0x2af24] = function(S)
        -- 0x0002af24 ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002af28 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002af2c JAL
        S.R1 = 0x2af30
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x2af24] = 3

EsoDoom.AotBlocks[0x2af30] = function(S)
        -- 0x0002af30 LW
        S.R15 = S.mem[(S.R3 + (-264))] or 0
        -- 0x0002af34 ADDI
        S.R15 = BitAnd((S.R15 + (10)), 0xFFFFFFFF)
        -- 0x0002af38 SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x0002af3c JAL
        S.pc = 0x2af08
        return
end
EsoDoom.AotBlockInsnCounts[0x2af30] = 4

EsoDoom.AotBlocks[0x2af40] = function(S)
        -- 0x0002af40 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002af44 SLLI
        S.R12 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x0002af48 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af4c LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af50 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af54 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af58 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R6 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af5c LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af60 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x0002af64 LUI
        S.R15 = 0x49a000
        -- 0x0002af68 LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002af6c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002af70 ADDI
        S.R15 = BitAnd((S.R15 + (-244)), 0xFFFFFFFF)
        -- 0x0002af74 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002af78 SB
        do local a = S.R15 + (7)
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
        -- 0x0002af7c SB
        do local a = S.R15 + (0)
          local v = S.R31; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af80 SB
        do local a = S.R15 + (1)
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
        -- 0x0002af84 SB
        do local a = S.R15 + (2)
          local v = S.R29; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af88 SB
        do local a = S.R15 + (3)
          local v = S.R28; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af8c SB
        do local a = S.R15 + (4)
          local v = S.R6; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af90 SB
        do local a = S.R15 + (5)
          local v = S.R17; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x0002af94 SB
        do local a = S.R15 + (6)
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
        -- 0x0002af98 SB
        do local a = S.R15 + (8)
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
        -- 0x0002af9c LBU
        do local a = S.R10 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afa0 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002afa4 SB
        do local a = S.R15 + (9)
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
        -- 0x0002afa8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2af08 else S.pc = 0x2afac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2af40] = 27

EsoDoom.AotBlocks[0x2afac] = function(S)
        -- 0x0002afac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002afb0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002afb4 JAL
        S.pc = 0x2aab8
        return
end
EsoDoom.AotBlockInsnCounts[0x2afac] = 3

EsoDoom.AotBlocks[0x2afb8] = function(S)
        -- 0x0002afb8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002afbc JAL
        S.pc = 0x2ad4c
        return
end
EsoDoom.AotBlockInsnCounts[0x2afb8] = 2

EsoDoom.AotBlocks[0x2afc0] = function(S)
        -- 0x0002afc0 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0002afc4 LBU
        do local a = S.R16 + (3); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afc8 LBU
        do local a = S.R16 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afcc LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afd0 LBU
        do local a = S.R16 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002afd4 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x0002afd8 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0002afdc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0002afe0 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x0002afe4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002afe8 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0002afec LUI
        S.R10 = 0x69000
        -- 0x0002aff0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0002aff4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0002aff8 ADDI
        S.R10 = BitAnd((S.R10 + (1716)), 0xFFFFFFFF)
        -- 0x0002affc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002b000 JAL
        S.R1 = 0x2b004
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x2afc0] = 17

EsoDoom.AotBlocks[0x2b004] = function(S)
        -- 0x0002b004 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x0002b008 LUI
        S.R14 = 0x485000
        -- 0x0002b00c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b010 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b014 ADDI
        S.R17 = BitAnd((S.R14 + (-1772)), 0xFFFFFFFF)
        -- 0x0002b018 BEQ
        if S.R15 == S.R0 then S.pc = 0x2b04c else S.pc = 0x2b01c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b004] = 6

EsoDoom.AotBlocks[0x2b01c] = function(S)
        -- 0x0002b01c LUI
        S.R15 = 0x3000
        -- 0x0002b020 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002b024 LW
        S.R15 = S.mem[(S.R15 + (400))] or 0
        -- 0x0002b028 SLLI
        S.R14 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x0002b02c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2af08 else S.pc = 0x2b030 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b01c] = 5

EsoDoom.AotBlocks[0x2b030] = function(S)
        -- 0x0002b030 LW
        S.R15 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x0002b034 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2adb0 else S.pc = 0x2b038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b030] = 2

EsoDoom.AotBlocks[0x2b038] = function(S)
        -- 0x0002b038 ADDI
        S.R15 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002b03c MUL
        do local a = S.R6; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002b040 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002b044 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x0002b048 JAL
        S.pc = 0x2adc8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b038] = 5

EsoDoom.AotBlocks[0x2b04c] = function(S)
        -- 0x0002b04c LW
        S.R15 = S.mem[(S.R3 + (-1016))] or 0
        -- 0x0002b050 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2adb0 else S.pc = 0x2b054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b04c] = 2

EsoDoom.AotBlocks[0x2b054] = function(S)
        -- 0x0002b054 LUI
        S.R15 = 0x3000
        -- 0x0002b058 ADD
        S.R15 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x0002b05c LW
        S.R12 = S.mem[(S.R15 + (400))] or 0
        -- 0x0002b060 JAL
        S.pc = 0x2adc8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b054] = 4

EsoDoom.AotBlocks[0x2b064] = function(S)
        -- 0x0002b064 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002b068 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002b06c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002b070 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002b074 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002b078 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b07c ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b080 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002b084 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002b088 JAL
        S.R1 = 0x2b08c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b064] = 10

EsoDoom.AotBlocks[0x2b08c] = function(S)
        -- 0x0002b08c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b090 JAL
        S.R1 = 0x2b094
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b08c] = 2

EsoDoom.AotBlocks[0x2b094] = function(S)
        -- 0x0002b094 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002b098 SLLI
        S.R8 = BitAnd((S.R8 * 1024), 0xFFFFFFFF)
        -- 0x0002b09c ADD
        S.R12 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x0002b0a0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b0a4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b0a8 ADDI
        S.R13 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0002b0ac JAL
        S.R1 = 0x2b0b0
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2b094] = 7

EsoDoom.AotBlocks[0x2b0b0] = function(S)
        -- 0x0002b0b0 LUI
        S.R15 = 0x10000
        -- 0x0002b0b4 SW
        S.mem[(S.R10 + (80))] = S.R15
        -- 0x0002b0b8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b0bc JAL
        S.R1 = 0x2b0c0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0b0] = 4

EsoDoom.AotBlocks[0x2b0c0] = function(S)
        -- 0x0002b0c0 LW
        S.R15 = S.mem[(S.R9 + (96))] or 0
        -- 0x0002b0c4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b0c8 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b0cc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b0d4 else S.pc = 0x2b0d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0c0] = 4

EsoDoom.AotBlocks[0x2b0d0] = function(S)
        -- 0x0002b0d0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b0d4 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002b0d8 LW
        S.R14 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002b0dc LUI
        S.R15 = 0x400000
        -- 0x0002b0e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2b100 else S.pc = 0x2b0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0d0] = 5

EsoDoom.AotBlocks[0x2b0d4] = function(S)
        -- 0x0002b0d4 SW
        S.mem[(S.R9 + (96))] = S.R15
        -- 0x0002b0d8 LW
        S.R14 = S.mem[(S.R3 + (-412))] or 0
        -- 0x0002b0dc LUI
        S.R15 = 0x400000
        -- 0x0002b0e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2b100 else S.pc = 0x2b0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0d4] = 4

EsoDoom.AotBlocks[0x2b0e4] = function(S)
        -- 0x0002b0e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b0e8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b0ec LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002b0f0 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002b0f4 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b0f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b0fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b0e4] = 7

EsoDoom.AotBlocks[0x2b100] = function(S)
        -- 0x0002b100 LUI
        S.R19 = 0x488000
        -- 0x0002b104 ADDI
        S.R19 = BitAnd((S.R19 + (-1456)), 0xFFFFFFFF)
        -- 0x0002b108 ADDI
        S.R18 = BitAnd((S.R0 + (95)), 0xFFFFFFFF)
        -- 0x0002b10c SLLI
        S.R8 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b110 SUB
        S.R15 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0002b114 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b118 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b11c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b120 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b124 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b128 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b12c SW
        S.mem[(S.R9 + (100))] = S.R15
        -- 0x0002b130 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002b134 SW
        S.mem[(S.R9 + (36))] = S.R11
        -- 0x0002b138 SW
        S.mem[(S.R9 + (40))] = S.R12
        -- 0x0002b13c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b140 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b14c else S.pc = 0x2b144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b100] = 17

EsoDoom.AotBlocks[0x2b10c] = function(S)
        -- 0x0002b10c SLLI
        S.R8 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b110 SUB
        S.R15 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0002b114 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b118 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b11c LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b120 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b124 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b128 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b12c SW
        S.mem[(S.R9 + (100))] = S.R15
        -- 0x0002b130 SW
        S.mem[(S.R9 + (96))] = S.R14
        -- 0x0002b134 SW
        S.mem[(S.R9 + (36))] = S.R11
        -- 0x0002b138 SW
        S.mem[(S.R9 + (40))] = S.R12
        -- 0x0002b13c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b140 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b14c else S.pc = 0x2b144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b10c] = 14

EsoDoom.AotBlocks[0x2b144] = function(S)
        -- 0x0002b144 JALR
        do local t = S.R13 + (0); S.R1 = 0x2b148; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b144] = 1

EsoDoom.AotBlocks[0x2b14c] = function(S)
        -- 0x0002b14c SUB
        S.R8 = BitAnd((S.R8 - S.R18), 0xFFFFFFFF)
        -- 0x0002b150 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002b154 ADD
        S.R8 = BitAnd((S.R19 + S.R8), 0xFFFFFFFF)
        -- 0x0002b158 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b0e4 else S.pc = 0x2b15c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b14c] = 4

EsoDoom.AotBlocks[0x2b15c] = function(S)
        -- 0x0002b15c LW
        S.R18 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b160 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2b10c else S.pc = 0x2b164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b15c] = 2

EsoDoom.AotBlocks[0x2b164] = function(S)
        -- 0x0002b164 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b168 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b16c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002b170 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b174 SW
        S.mem[(S.R9 + (100))] = S.R0
        -- 0x0002b178 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b17c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002b180 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b184 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b164] = 9

EsoDoom.AotBlocks[0x2b184] = function(S)
        -- 0x0002b184 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b184] = 1

EsoDoom.AotBlocks[0x2b188] = function(S)
        -- 0x0002b188 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b18c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b190 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0002b194 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b198 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b19c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b1a0 ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0002b1a4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b1a8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b1ac ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b1b0 JAL
        S.R1 = 0x2b1b4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b188] = 11

EsoDoom.AotBlocks[0x2b1b4] = function(S)
        -- 0x0002b1b4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b1b8 JAL
        S.R1 = 0x2b1bc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1b4] = 2

EsoDoom.AotBlocks[0x2b1bc] = function(S)
        -- 0x0002b1bc LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b1c0 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002b1c4 SLLI
        S.R8 = BitAnd((S.R8 * 1024), 0xFFFFFFFF)
        -- 0x0002b1c8 ADD
        S.R12 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0002b1cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002b1d0 ADDI
        S.R13 = BitAnd((S.R0 + (38)), 0xFFFFFFFF)
        -- 0x0002b1d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b1d8 JAL
        S.R1 = 0x2b1dc
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1bc] = 8

EsoDoom.AotBlocks[0x2b1dc] = function(S)
        -- 0x0002b1dc LUI
        S.R15 = 0x20000
        -- 0x0002b1e0 SW
        S.mem[(S.R10 + (80))] = S.R15
        -- 0x0002b1e4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b1e8 JAL
        S.R1 = 0x2b1ec
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1dc] = 4

EsoDoom.AotBlocks[0x2b1ec] = function(S)
        -- 0x0002b1ec LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x0002b1f0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b1f4 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b1f8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b200 else S.pc = 0x2b1fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1ec] = 4

EsoDoom.AotBlocks[0x2b1fc] = function(S)
        -- 0x0002b1fc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b200 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b204 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b208 ADDI
        S.R15 = BitAnd((S.R9 + (-9)), 0xFFFFFFFF)
        -- 0x0002b20c BGEU
        if S.R14 >= S.R15 then S.pc = 0x2b2bc else S.pc = 0x2b210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b1fc] = 5

EsoDoom.AotBlocks[0x2b200] = function(S)
        -- 0x0002b200 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b204 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b208 ADDI
        S.R15 = BitAnd((S.R9 + (-9)), 0xFFFFFFFF)
        -- 0x0002b20c BGEU
        if S.R14 >= S.R15 then S.pc = 0x2b2bc else S.pc = 0x2b210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b200] = 4

EsoDoom.AotBlocks[0x2b210] = function(S)
        -- 0x0002b210 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0002b214 BGE
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2b234 else S.pc = 0x2b218 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b210] = 2

EsoDoom.AotBlocks[0x2b218] = function(S)
        -- 0x0002b218 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b21c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b220 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b224 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b228 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b22c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b230 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b218] = 7

EsoDoom.AotBlocks[0x2b234] = function(S)
        -- 0x0002b234 LUI
        S.R19 = 0x488000
        -- 0x0002b238 ADDI
        S.R19 = BitAnd((S.R19 + (-1456)), 0xFFFFFFFF)
        -- 0x0002b23c ADDI
        S.R18 = BitAnd((S.R0 + (92)), 0xFFFFFFFF)
        -- 0x0002b240 SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b244 SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b248 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b24c ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b250 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b254 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b258 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b25c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b260 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b264 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b268 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b26c SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b270 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b274 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b280 else S.pc = 0x2b278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b234] = 17

EsoDoom.AotBlocks[0x2b240] = function(S)
        -- 0x0002b240 SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b244 SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b248 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b24c ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b250 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b254 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b258 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b25c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b260 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b264 SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b268 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b26c SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b270 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b274 BEQ
        if S.R13 == S.R0 then S.pc = 0x2b280 else S.pc = 0x2b278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b240] = 14

EsoDoom.AotBlocks[0x2b278] = function(S)
        -- 0x0002b278 JALR
        do local t = S.R13 + (0); S.R1 = 0x2b27c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b278] = 1

EsoDoom.AotBlocks[0x2b280] = function(S)
        -- 0x0002b280 SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b284 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002b288 ADD
        S.R9 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0002b28c BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b218 else S.pc = 0x2b290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b280] = 4

EsoDoom.AotBlocks[0x2b290] = function(S)
        -- 0x0002b290 LW
        S.R18 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b294 BNE
        if S.R18 ~= S.R0 then S.pc = 0x2b240 else S.pc = 0x2b298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b290] = 2

EsoDoom.AotBlocks[0x2b298] = function(S)
        -- 0x0002b298 SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x0002b29c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b2a0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b2a4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b2a8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b2ac LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b2b0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b2b4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b2b8 JAL
        S.pc = 0x29ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b298] = 9

EsoDoom.AotBlocks[0x2b2bc] = function(S)
        -- 0x0002b2bc LUI
        S.R19 = 0x488000
        -- 0x0002b2c0 ADDI
        S.R19 = BitAnd((S.R19 + (-1456)), 0xFFFFFFFF)
        -- 0x0002b2c4 ADDI
        S.R18 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x0002b2c8 SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b2cc SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b2d0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b2d4 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b2d8 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b2dc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b2e0 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b2e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b2e8 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b2ec SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b2f0 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b2f4 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b2f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b2fc BEQ
        if S.R13 == S.R0 then S.pc = 0x2b308 else S.pc = 0x2b300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2bc] = 17

EsoDoom.AotBlocks[0x2b2c8] = function(S)
        -- 0x0002b2c8 SLLI
        S.R9 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0002b2cc SUB
        S.R15 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b2d0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b2d4 ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002b2d8 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002b2dc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b2e0 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002b2e4 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002b2e8 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x0002b2ec SW
        S.mem[(S.R8 + (96))] = S.R14
        -- 0x0002b2f0 SW
        S.mem[(S.R8 + (36))] = S.R11
        -- 0x0002b2f4 SW
        S.mem[(S.R8 + (40))] = S.R12
        -- 0x0002b2f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b2fc BEQ
        if S.R13 == S.R0 then S.pc = 0x2b308 else S.pc = 0x2b300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b2c8] = 14

EsoDoom.AotBlocks[0x2b300] = function(S)
        -- 0x0002b300 JALR
        do local t = S.R13 + (0); S.R1 = 0x2b304; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b300] = 1

EsoDoom.AotBlocks[0x2b308] = function(S)
        -- 0x0002b308 SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x0002b30c SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002b310 ADD
        S.R9 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0002b314 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b218 else S.pc = 0x2b318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b308] = 4

EsoDoom.AotBlocks[0x2b318] = function(S)
        -- 0x0002b318 LW
        S.R18 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b31c BNE
        if S.R18 ~= S.R0 then S.pc = 0x2b2c8 else S.pc = 0x2b320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b318] = 2

EsoDoom.AotBlocks[0x2b320] = function(S)
        -- 0x0002b320 JAL
        S.pc = 0x2b298
        return
end
EsoDoom.AotBlockInsnCounts[0x2b320] = 1

EsoDoom.AotBlocks[0x2b324] = function(S)
        -- 0x0002b324 BEQ
        if S.R10 == S.R0 then S.pc = 0x2b32c else S.pc = 0x2b328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b324] = 1

EsoDoom.AotBlocks[0x2b328] = function(S)
        -- 0x0002b328 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b328] = 1

EsoDoom.AotBlocks[0x2b32c] = function(S)
        -- 0x0002b32c LUI
        S.R10 = 0x499000
        -- 0x0002b330 ADDI
        S.R10 = BitAnd((S.R10 + (1696)), 0xFFFFFFFF)
        -- 0x0002b334 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0002b338 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x0002b33c SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x0002b340 SW
        S.mem[(S.R10 + (104))] = S.R0
        -- 0x0002b344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b32c] = 7

EsoDoom.AotBlocks[0x2b348] = function(S)
        -- 0x0002b348 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b34c LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002b350 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b354 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b358 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b35c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b360 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b364 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b368 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002b36c LUI
        S.R12 = 0x200000
        -- 0x0002b370 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002b374 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b378 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b37c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b380 JAL
        S.R1 = 0x2b384
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2b348] = 15

EsoDoom.AotBlocks[0x2b384] = function(S)
        -- 0x0002b384 LW
        S.R13 = S.mem[(S.R18 + (16))] or 0
        -- 0x0002b388 LW
        S.R12 = S.mem[(S.R18 + (12))] or 0
        -- 0x0002b38c LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b390 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b394 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002b398 SW
        S.mem[(S.R8 + (120))] = S.R9
        -- 0x0002b39c JAL
        S.R1 = 0x2b3a0
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b384] = 7

EsoDoom.AotBlocks[0x2b3a0] = function(S)
        -- 0x0002b3a0 LW
        S.R14 = S.mem[(S.R18 + (104))] or 0
        -- 0x0002b3a4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b3a8 SLLI
        S.R13 = BitAnd((S.R14 * 8192), 0xFFFFFFFF)
        -- 0x0002b3ac BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b4c0 else S.pc = 0x2b3b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3a0] = 4

EsoDoom.AotBlocks[0x2b3b0] = function(S)
        -- 0x0002b3b0 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002b3b4 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b3b8 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R15, 19), 0xFFFFFFFF)
        -- 0x0002b3bc SLLI
        S.R19 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0002b3c0 SW
        S.mem[(S.R8 + (32))] = S.R15
        -- 0x0002b3c4 ADD
        S.R15 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x0002b3c8 LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002b3cc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b3d0 JAL
        S.R1 = 0x2b3d4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3b0] = 9

EsoDoom.AotBlocks[0x2b3d4] = function(S)
        -- 0x0002b3d4 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b3d8 LUI
        S.R15 = 0x6e000
        -- 0x0002b3dc ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x0002b3e0 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0002b3e4 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b3e8 SW
        S.mem[(S.R8 + (72))] = S.R10
        -- 0x0002b3ec LW
        S.R10 = S.mem[(S.R14 + (60))] or 0
        -- 0x0002b3f0 JAL
        S.R1 = 0x2b3f4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3d4] = 8

EsoDoom.AotBlocks[0x2b3f4] = function(S)
        -- 0x0002b3f4 LW
        S.R14 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b3f8 LW
        S.R15 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002b3fc LW
        S.R11 = S.mem[(S.R18 + (16))] or 0
        -- 0x0002b400 SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002b404 LW
        S.R10 = S.mem[(S.R18 + (12))] or 0
        -- 0x0002b408 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x0002b40c SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002b410 JAL
        S.R1 = 0x2b414
        S.pc = 0x28540
        return
end
EsoDoom.AotBlockInsnCounts[0x2b3f4] = 8

EsoDoom.AotBlocks[0x2b414] = function(S)
        -- 0x0002b414 LW
        S.R14 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b418 LW
        S.R15 = S.mem[(S.R18 + (20))] or 0
        -- 0x0002b41c LW
        S.R13 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002b420 LW
        S.R14 = S.mem[(S.R14 + (60))] or 0
        -- 0x0002b424 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0002b428 DIV
        do local a = S.R10; local b = S.R14; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x0002b42c BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b434 else S.pc = 0x2b430 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b414] = 7

EsoDoom.AotBlocks[0x2b430] = function(S)
        -- 0x0002b430 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b434 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0002b438 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x0002b43c JAL
        S.R1 = 0x2b440
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b430] = 4

EsoDoom.AotBlocks[0x2b434] = function(S)
        -- 0x0002b434 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0002b438 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x0002b43c JAL
        S.R1 = 0x2b440
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b434] = 3

EsoDoom.AotBlocks[0x2b440] = function(S)
        -- 0x0002b440 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x0002b444 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b448 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b44c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b454 else S.pc = 0x2b450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b440] = 4

EsoDoom.AotBlocks[0x2b450] = function(S)
        -- 0x0002b450 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b454 LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b458 LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b45c LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b460 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b464 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b468 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b46c LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b470 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b474 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b478 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b47c ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b480 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b484 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b488 SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b48c SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b490 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b494 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b498 JAL
        S.R1 = 0x2b49c
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2b450] = 19

EsoDoom.AotBlocks[0x2b454] = function(S)
        -- 0x0002b454 LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b458 LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b45c LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b460 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b464 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b468 SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b46c LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b470 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b474 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b478 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b47c ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b480 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b484 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b488 SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b48c SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b490 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b494 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b498 JAL
        S.R1 = 0x2b49c
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2b454] = 18

EsoDoom.AotBlocks[0x2b49c] = function(S)
        -- 0x0002b49c BEQ
        if S.R10 == S.R0 then S.pc = 0x2b4e4 else S.pc = 0x2b4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b49c] = 1

EsoDoom.AotBlocks[0x2b4a0] = function(S)
        -- 0x0002b4a0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b4a4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b4a8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b4ac LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b4b0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b4b4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b4b8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b4bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4a0] = 8

EsoDoom.AotBlocks[0x2b4c0] = function(S)
        -- 0x0002b4c0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002b4c4 JAL
        S.R1 = 0x2b4c8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4c0] = 2

EsoDoom.AotBlocks[0x2b4c8] = function(S)
        -- 0x0002b4c8 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b4cc JAL
        S.R1 = 0x2b4d0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4c8] = 2

EsoDoom.AotBlocks[0x2b4d0] = function(S)
        -- 0x0002b4d0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b4d4 SUB
        S.R19 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x0002b4d8 SLLI
        S.R19 = BitAnd((S.R19 * 1048576), 0xFFFFFFFF)
        -- 0x0002b4dc ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0002b4e0 JAL
        S.pc = 0x2b3b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4d0] = 5

EsoDoom.AotBlocks[0x2b4e4] = function(S)
        -- 0x0002b4e4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b4e8 JAL
        S.R1 = 0x2b4ec
        S.pc = 0x29dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4e4] = 2

EsoDoom.AotBlocks[0x2b4ec] = function(S)
        -- 0x0002b4ec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b4f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b4f4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b4f8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b4fc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b500 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b504 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b508 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b4ec] = 8

EsoDoom.AotBlocks[0x2b50c] = function(S)
        -- 0x0002b50c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b510 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b514 LW
        S.R19 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002b518 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002b51c LUI
        S.R12 = 0x4000000
        -- 0x0002b520 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b524 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002b528 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b52c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b530 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b534 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b538 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b53c JAL
        S.R1 = 0x2b540
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2b50c] = 13

EsoDoom.AotBlocks[0x2b540] = function(S)
        -- 0x0002b540 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002b544 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b548 BEQ
        if S.R15 == S.R0 then S.pc = 0x2b678 else S.pc = 0x2b54c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b540] = 3

EsoDoom.AotBlocks[0x2b54c] = function(S)
        -- 0x0002b54c LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002b550 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x0002b554 LW
        S.R10 = S.mem[(S.R9 + (12))] or 0
        -- 0x0002b558 LUI
        S.R15 = 0x200000
        -- 0x0002b55c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0002b560 ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002b564 JAL
        S.R1 = 0x2b568
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2b54c] = 7

EsoDoom.AotBlocks[0x2b568] = function(S)
        -- 0x0002b568 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002b56c LW
        S.R14 = S.mem[(S.R10 + (92))] or 0
        -- 0x0002b570 SW
        S.mem[(S.R10 + (120))] = S.R9
        -- 0x0002b574 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R19, 19), 0xFFFFFFFF)
        -- 0x0002b578 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002b57c SW
        S.mem[(S.R10 + (32))] = S.R19
        -- 0x0002b580 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0002b584 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b588 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b58c LW
        S.R10 = S.mem[(S.R14 + (60))] or 0
        -- 0x0002b590 JAL
        S.R1 = 0x2b594
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b568] = 11

EsoDoom.AotBlocks[0x2b594] = function(S)
        -- 0x0002b594 LW
        S.R13 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b598 LUI
        S.R15 = 0x6e000
        -- 0x0002b59c ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x0002b5a0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0002b5a4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b5a8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b5ac LW
        S.R10 = S.mem[(S.R13 + (60))] or 0
        -- 0x0002b5b0 SW
        S.mem[(S.R8 + (72))] = S.R14
        -- 0x0002b5b4 JAL
        S.R1 = 0x2b5b8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b594] = 9

EsoDoom.AotBlocks[0x2b5b8] = function(S)
        -- 0x0002b5b8 LW
        S.R15 = S.mem[(S.R8 + (92))] or 0
        -- 0x0002b5bc SW
        S.mem[(S.R8 + (76))] = S.R10
        -- 0x0002b5c0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b5c4 LW
        S.R10 = S.mem[(S.R15 + (60))] or 0
        -- 0x0002b5c8 JAL
        S.R1 = 0x2b5cc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5b8] = 5

EsoDoom.AotBlocks[0x2b5cc] = function(S)
        -- 0x0002b5cc SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x0002b5d0 JAL
        S.R1 = 0x2b5d4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5cc] = 2

EsoDoom.AotBlocks[0x2b5d4] = function(S)
        -- 0x0002b5d4 LW
        S.R15 = S.mem[(S.R8 + (96))] or 0
        -- 0x0002b5d8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0002b5dc SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0002b5e0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2b5e8 else S.pc = 0x2b5e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5d4] = 4

EsoDoom.AotBlocks[0x2b5e4] = function(S)
        -- 0x0002b5e4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b5e8 LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b5ec LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b5f0 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b5f4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b5f8 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b5fc SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b600 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b604 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b608 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b60c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b610 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b614 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b618 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b61c SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b620 SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b624 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b628 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b62c JAL
        S.R1 = 0x2b630
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5e4] = 19

EsoDoom.AotBlocks[0x2b5e8] = function(S)
        -- 0x0002b5e8 LW
        S.R11 = S.mem[(S.R8 + (72))] or 0
        -- 0x0002b5ec LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x0002b5f0 LW
        S.R14 = S.mem[(S.R8 + (80))] or 0
        -- 0x0002b5f4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002b5f8 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002b5fc SW
        S.mem[(S.R8 + (96))] = S.R15
        -- 0x0002b600 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0002b604 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x0002b608 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x0002b60c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0002b610 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0002b614 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0002b618 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002b61c SW
        S.mem[(S.R8 + (12))] = S.R11
        -- 0x0002b620 SW
        S.mem[(S.R8 + (16))] = S.R12
        -- 0x0002b624 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x0002b628 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b62c JAL
        S.R1 = 0x2b630
        S.pc = 0x27d68
        return
end
EsoDoom.AotBlockInsnCounts[0x2b5e8] = 18

EsoDoom.AotBlocks[0x2b630] = function(S)
        -- 0x0002b630 BEQ
        if S.R10 == S.R0 then S.pc = 0x2b654 else S.pc = 0x2b634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b630] = 1

EsoDoom.AotBlocks[0x2b634] = function(S)
        -- 0x0002b634 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b638 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b63c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b640 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b644 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b648 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b64c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b650 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b634] = 8

EsoDoom.AotBlocks[0x2b654] = function(S)
        -- 0x0002b654 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b658 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002b65c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002b660 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002b664 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002b668 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b66c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002b670 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002b674 JAL
        S.pc = 0x29dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b654] = 9

EsoDoom.AotBlocks[0x2b678] = function(S)
        -- 0x0002b678 LUI
        S.R12 = 0x4000000
        -- 0x0002b67c ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002b680 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b684 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002b688 JAL
        S.R1 = 0x2b68c
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2b678] = 5

EsoDoom.AotBlocks[0x2b68c] = function(S)
        -- 0x0002b68c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002b690 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b694 LUI
        S.R12 = 0x4000000
        -- 0x0002b698 BEQ
        if S.R15 == S.R0 then S.pc = 0x2b6a4 else S.pc = 0x2b69c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b68c] = 4

EsoDoom.AotBlocks[0x2b69c] = function(S)
        -- 0x0002b69c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b6a0 JAL
        S.pc = 0x2b54c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b69c] = 2

EsoDoom.AotBlocks[0x2b6a4] = function(S)
        -- 0x0002b6a4 SUB
        S.R19 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002b6a8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002b6ac ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b6b0 JAL
        S.R1 = 0x2b6b4
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6a4] = 4

EsoDoom.AotBlocks[0x2b6b4] = function(S)
        -- 0x0002b6b4 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002b6b8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b6bc BNE
        if S.R15 ~= S.R0 then S.pc = 0x2b54c else S.pc = 0x2b6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6b4] = 3

EsoDoom.AotBlocks[0x2b6c0] = function(S)
        -- 0x0002b6c0 LW
        S.R19 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002b6c4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b6c8 JAL
        S.pc = 0x2b54c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6c0] = 3

EsoDoom.AotBlocks[0x2b6cc] = function(S)
        -- 0x0002b6cc LW
        S.R14 = S.mem[(S.R10 + (36))] or 0
        -- 0x0002b6d0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002b6d4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002b6d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b6dc ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b6e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2b7c4 else S.pc = 0x2b6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6cc] = 6

EsoDoom.AotBlocks[0x2b6e4] = function(S)
        -- 0x0002b6e4 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002b6e8 BEQ
        if S.R14 == S.R17 then S.pc = 0x2b79c else S.pc = 0x2b6ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6e4] = 2

EsoDoom.AotBlocks[0x2b6ec] = function(S)
        -- 0x0002b6ec BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b790 else S.pc = 0x2b6f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6ec] = 1

EsoDoom.AotBlocks[0x2b6f0] = function(S)
        -- 0x0002b6f0 LW
        S.R13 = S.mem[(S.R10 + (44))] or 0
        -- 0x0002b6f4 LW
        S.R12 = S.mem[(S.R10 + (24))] or 0
        -- 0x0002b6f8 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002b6fc LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b700 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002b704 JAL
        S.R1 = 0x2b708
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b6f0] = 6

EsoDoom.AotBlocks[0x2b708] = function(S)
        -- 0x0002b708 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b70c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b710 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002b714 BEQ
        if S.R10 == S.R15 then S.pc = 0x2b808 else S.pc = 0x2b718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b708] = 4

EsoDoom.AotBlocks[0x2b718] = function(S)
        -- 0x0002b718 BNE
        if S.R10 ~= S.R17 then S.pc = 0x2b790 else S.pc = 0x2b71c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b718] = 1

EsoDoom.AotBlocks[0x2b71c] = function(S)
        -- 0x0002b71c LW
        S.R12 = S.mem[(S.R16 + (28))] or 0
        -- 0x0002b720 LW
        S.R14 = S.mem[(S.R16 + (52))] or 0
        -- 0x0002b724 SW
        S.mem[(S.R16 + (36))] = S.R10
        -- 0x0002b728 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b72c SW
        S.mem[(S.R16 + (32))] = S.R12
        -- 0x0002b730 BLTU
        if S.R13 < S.R14 then S.pc = 0x2b814 else S.pc = 0x2b734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b71c] = 6

EsoDoom.AotBlocks[0x2b734] = function(S)
        -- 0x0002b734 BGEU
        if S.R15 >= S.R14 then S.pc = 0x2b818 else S.pc = 0x2b738 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b734] = 1

EsoDoom.AotBlocks[0x2b738] = function(S)
        -- 0x0002b738 LUI
        S.R11 = 0x49a000
        -- 0x0002b73c ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b740 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b744 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b748 ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b74c JAL
        S.pc = 0x2b758
        return
end
EsoDoom.AotBlockInsnCounts[0x2b738] = 6

EsoDoom.AotBlocks[0x2b750] = function(S)
        -- 0x0002b750 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002b754 BEQ
        if S.R14 == S.R12 then S.pc = 0x2b854 else S.pc = 0x2b758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b750] = 2

EsoDoom.AotBlocks[0x2b758] = function(S)
        -- 0x0002b758 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b75c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b760 BNE
        if S.R16 ~= S.R13 then S.pc = 0x2b750 else S.pc = 0x2b764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b758] = 3

EsoDoom.AotBlocks[0x2b764] = function(S)
        -- 0x0002b764 LW
        S.R15 = S.mem[(S.R16 + (12))] or 0
        -- 0x0002b768 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002b76c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002b770 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0002b774 SW
        S.mem[(S.R15 + (76))] = S.R0
        -- 0x0002b778 JAL
        S.R1 = 0x2b77c
        S.pc = 0x38f50
        return
end
EsoDoom.AotBlockInsnCounts[0x2b764] = 6

EsoDoom.AotBlocks[0x2b77c] = function(S)
        -- 0x0002b77c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b780 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002b784 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002b788 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0002b78c SW
        S.mem[(S.R11 + (0))] = S.R0
        -- 0x0002b790 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b794 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b798 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b77c] = 8

EsoDoom.AotBlocks[0x2b790] = function(S)
        -- 0x0002b790 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b794 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b798 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b790] = 3

EsoDoom.AotBlocks[0x2b79c] = function(S)
        -- 0x0002b79c LW
        S.R14 = S.mem[(S.R10 + (32))] or 0
        -- 0x0002b7a0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002b7a4 SW
        S.mem[(S.R10 + (32))] = S.R14
        -- 0x0002b7a8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2b790 else S.pc = 0x2b7ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b79c] = 4

EsoDoom.AotBlocks[0x2b7ac] = function(S)
        -- 0x0002b7ac LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b7b0 LW
        S.R14 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002b7b4 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x0002b7b8 BEQ
        if S.R13 == S.R14 then S.pc = 0x2b84c else S.pc = 0x2b7bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7ac] = 4

EsoDoom.AotBlocks[0x2b7bc] = function(S)
        -- 0x0002b7bc SW
        S.mem[(S.R10 + (36))] = S.R15
        -- 0x0002b7c0 JAL
        S.pc = 0x2b790
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7bc] = 2

EsoDoom.AotBlocks[0x2b7c4] = function(S)
        -- 0x0002b7c4 LW
        S.R12 = S.mem[(S.R10 + (20))] or 0
        -- 0x0002b7c8 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x0002b7cc LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x0002b7d0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002b7d4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b7d8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b7dc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0002b7e0 JAL
        S.R1 = 0x2b7e4
        S.pc = 0x23fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7c4] = 8

EsoDoom.AotBlocks[0x2b7e4] = function(S)
        -- 0x0002b7e4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002b7e8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002b7ec BNE
        if S.R10 ~= S.R15 then S.pc = 0x2b790 else S.pc = 0x2b7f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7e4] = 3

EsoDoom.AotBlocks[0x2b7f0] = function(S)
        -- 0x0002b7f0 LW
        S.R15 = S.mem[(S.R16 + (28))] or 0
        -- 0x0002b7f4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b7f8 SW
        S.mem[(S.R16 + (36))] = S.R10
        -- 0x0002b7fc SW
        S.mem[(S.R16 + (32))] = S.R15
        -- 0x0002b800 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b804 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b7f0] = 6

EsoDoom.AotBlocks[0x2b808] = function(S)
        -- 0x0002b808 LW
        S.R15 = S.mem[(S.R16 + (44))] or 0
        -- 0x0002b80c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2b790 else S.pc = 0x2b810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b808] = 2

EsoDoom.AotBlocks[0x2b810] = function(S)
        -- 0x0002b810 JAL
        S.pc = 0x2b7f0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b810] = 1

EsoDoom.AotBlocks[0x2b814] = function(S)
        -- 0x0002b814 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002b818 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2b790 else S.pc = 0x2b81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b814] = 2

EsoDoom.AotBlocks[0x2b818] = function(S)
        -- 0x0002b818 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2b790 else S.pc = 0x2b81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b818] = 1

EsoDoom.AotBlocks[0x2b81c] = function(S)
        -- 0x0002b81c LUI
        S.R11 = 0x49a000
        -- 0x0002b820 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b824 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b828 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b82c ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b830 JAL
        S.pc = 0x2b83c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b81c] = 6

EsoDoom.AotBlocks[0x2b834] = function(S)
        -- 0x0002b834 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002b838 BEQ
        if S.R14 == S.R12 then S.pc = 0x2b854 else S.pc = 0x2b83c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b834] = 2

EsoDoom.AotBlocks[0x2b83c] = function(S)
        -- 0x0002b83c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b840 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b844 BNE
        if S.R16 ~= S.R13 then S.pc = 0x2b834 else S.pc = 0x2b848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b83c] = 3

EsoDoom.AotBlocks[0x2b848] = function(S)
        -- 0x0002b848 JAL
        S.pc = 0x2b764
        return
end
EsoDoom.AotBlockInsnCounts[0x2b848] = 1

EsoDoom.AotBlocks[0x2b84c] = function(S)
        -- 0x0002b84c SW
        S.mem[(S.R10 + (36))] = S.R0
        -- 0x0002b850 JAL
        S.pc = 0x2b790
        return
end
EsoDoom.AotBlockInsnCounts[0x2b84c] = 2

EsoDoom.AotBlocks[0x2b854] = function(S)
        -- 0x0002b854 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002b858 LUI
        S.R10 = 0x69000
        -- 0x0002b85c ADDI
        S.R10 = BitAnd((S.R10 + (1764)), 0xFFFFFFFF)
        -- 0x0002b860 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002b864 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x2b854] = 5

EsoDoom.AotBlocks[0x2b868] = function(S)
        -- 0x0002b868 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002b86c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002b870 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002b874 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0002b878 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002b87c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002b880 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002b884 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002b888 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002b88c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002b890 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002b894 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b898 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b89c ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002b8a0 BNE
        if S.R11 ~= S.R0 then S.pc = 0x2b8f8 else S.pc = 0x2b8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b868] = 15

EsoDoom.AotBlocks[0x2b8a4] = function(S)
        -- 0x0002b8a4 LUI
        S.R15 = 0x49a000
        -- 0x0002b8a8 ADDI
        S.R15 = BitAnd((S.R15 + (-452)), 0xFFFFFFFF)
        -- 0x0002b8ac LUI
        S.R16 = 0x2b000
        -- 0x0002b8b0 LH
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
          S.R11 = h end
        -- 0x0002b8b4 ADDI
        S.R12 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0002b8b8 ADDI
        S.R16 = BitAnd((S.R16 + (1740)), 0xFFFFFFFF)
        -- 0x0002b8bc ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002b8c0 JAL
        S.pc = 0x2b8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8a4] = 8

EsoDoom.AotBlocks[0x2b8c4] = function(S)
        -- 0x0002b8c4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b8c8 BEQ
        if S.R12 == S.R15 then S.pc = 0x2b8f8 else S.pc = 0x2b8cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8c4] = 2

EsoDoom.AotBlocks[0x2b8cc] = function(S)
        -- 0x0002b8cc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002b8d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2b8c4 else S.pc = 0x2b8d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8cc] = 2

EsoDoom.AotBlocks[0x2b8d4] = function(S)
        -- 0x0002b8d4 LW
        S.R13 = S.mem[(S.R14 + (48))] or 0
        -- 0x0002b8d8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x2b8c4 else S.pc = 0x2b8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8d4] = 2

EsoDoom.AotBlocks[0x2b8dc] = function(S)
        -- 0x0002b8dc LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0002b8e0 BNE
        if S.R13 ~= S.R10 then S.pc = 0x2b8c4 else S.pc = 0x2b8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8dc] = 2

EsoDoom.AotBlocks[0x2b8e4] = function(S)
        -- 0x0002b8e4 LW
        S.R13 = S.mem[(S.R14 + (40))] or 0
        -- 0x0002b8e8 SW
        S.mem[(S.R14 + (8))] = S.R16
        -- 0x0002b8ec ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002b8f0 SW
        S.mem[(S.R14 + (36))] = S.R13
        -- 0x0002b8f4 BNE
        if S.R12 ~= S.R15 then S.pc = 0x2b8cc else S.pc = 0x2b8f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8e4] = 5

EsoDoom.AotBlocks[0x2b8f8] = function(S)
        -- 0x0002b8f8 LUI
        S.R15 = 0x6b000
        -- 0x0002b8fc ADDI
        S.R15 = BitAnd((S.R15 + (248)), 0xFFFFFFFF)
        -- 0x0002b900 SLLI
        S.R22 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0002b904 LUI
        S.R21 = 0x2b000
        -- 0x0002b908 ADD
        S.R22 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0002b90c ADDI
        S.R21 = BitAnd((S.R21 + (1740)), 0xFFFFFFFF)
        -- 0x0002b910 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b914 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002b918 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b91c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b920 JAL
        S.R1 = 0x2b924
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b8f8] = 11

EsoDoom.AotBlocks[0x2b918] = function(S)
        -- 0x0002b918 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b91c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002b920 JAL
        S.R1 = 0x2b924
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b918] = 3

EsoDoom.AotBlocks[0x2b924] = function(S)
        -- 0x0002b924 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b928 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2ba0c else S.pc = 0x2b92c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b924] = 2

EsoDoom.AotBlocks[0x2b92c] = function(S)
        -- 0x0002b92c ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0002b930 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002b934 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0002b938 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002b93c LW
        S.R15 = S.mem[(S.R9 + (76))] or 0
        -- 0x0002b940 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2b918 else S.pc = 0x2b944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b92c] = 6

EsoDoom.AotBlocks[0x2b944] = function(S)
        -- 0x0002b944 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b948 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002b94c ADDI
        S.R10 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x0002b950 JAL
        S.R1 = 0x2b954
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x2b944] = 4

EsoDoom.AotBlocks[0x2b954] = function(S)
        -- 0x0002b954 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002b958 JAL
        S.R1 = 0x2b95c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x2b954] = 2

EsoDoom.AotBlocks[0x2b95c] = function(S)
        -- 0x0002b95c LH
        do local a = S.R18 + (20); local m = a % 4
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
        -- 0x0002b960 SW
        S.mem[(S.R23 + (52))] = S.R19
        -- 0x0002b964 SW
        S.mem[(S.R23 + (12))] = S.R9
        -- 0x0002b968 SW
        S.mem[(S.R9 + (76))] = S.R23
        -- 0x0002b96c SW
        S.mem[(S.R23 + (48))] = S.R15
        -- 0x0002b970 SW
        S.mem[(S.R23 + (8))] = S.R21
        -- 0x0002b974 SW
        S.mem[(S.R23 + (44))] = S.R0
        -- 0x0002b978 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002b97c BLTU
        if S.R15 < S.R19 then S.pc = 0x2b9bc else S.pc = 0x2b980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b95c] = 9

EsoDoom.AotBlocks[0x2b980] = function(S)
        -- 0x0002b980 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x0002b984 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b980] = 2

EsoDoom.AotBlocks[0x2b988] = function(S)
        -- 0x0002b988 LUI
        S.R15 = 0x40000
        -- 0x0002b98c SW
        S.mem[(S.R23 + (16))] = S.R15
        -- 0x0002b990 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b994 JAL
        S.R1 = 0x2b998
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x2b988] = 4

EsoDoom.AotBlocks[0x2b98c] = function(S)
        -- 0x0002b98c SW
        S.mem[(S.R23 + (16))] = S.R15
        -- 0x0002b990 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002b994 JAL
        S.R1 = 0x2b998
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x2b98c] = 3

EsoDoom.AotBlocks[0x2b998] = function(S)
        -- 0x0002b998 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002b99c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2b9a4 else S.pc = 0x2b9a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b998] = 2

EsoDoom.AotBlocks[0x2b9a0] = function(S)
        -- 0x0002b9a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002b9a4 ADDI
        S.R13 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002b9a8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b9ac SW
        S.mem[(S.R23 + (20))] = S.R10
        -- 0x0002b9b0 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002b9b4 SW
        S.mem[(S.R23 + (28))] = S.R13
        -- 0x0002b9b8 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0002b9bc LUI
        S.R11 = 0x49a000
        -- 0x0002b9c0 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b9c4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b9c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b9cc ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b9d0 JAL
        S.pc = 0x2b9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9a0] = 13

EsoDoom.AotBlocks[0x2b9a4] = function(S)
        -- 0x0002b9a4 ADDI
        S.R13 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002b9a8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b9ac SW
        S.mem[(S.R23 + (20))] = S.R10
        -- 0x0002b9b0 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002b9b4 SW
        S.mem[(S.R23 + (28))] = S.R13
        -- 0x0002b9b8 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0002b9bc LUI
        S.R11 = 0x49a000
        -- 0x0002b9c0 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b9c4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b9c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b9cc ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b9d0 JAL
        S.pc = 0x2b9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9a4] = 12

EsoDoom.AotBlocks[0x2b9b4] = function(S)
        -- 0x0002b9b4 SW
        S.mem[(S.R23 + (28))] = S.R13
        -- 0x0002b9b8 SW
        S.mem[(S.R23 + (36))] = S.R14
        -- 0x0002b9bc LUI
        S.R11 = 0x49a000
        -- 0x0002b9c0 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b9c4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b9c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b9cc ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b9d0 JAL
        S.pc = 0x2b9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9b4] = 8

EsoDoom.AotBlocks[0x2b9bc] = function(S)
        -- 0x0002b9bc LUI
        S.R11 = 0x49a000
        -- 0x0002b9c0 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002b9c4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002b9c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002b9cc ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002b9d0 JAL
        S.pc = 0x2b9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9bc] = 6

EsoDoom.AotBlocks[0x2b9d4] = function(S)
        -- 0x0002b9d4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002b9d8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0002b9dc BEQ
        if S.R15 == S.R12 then S.pc = 0x2ba40 else S.pc = 0x2b9e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9d4] = 3

EsoDoom.AotBlocks[0x2b9e0] = function(S)
        -- 0x0002b9e0 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002b9e4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2b9d4 else S.pc = 0x2b9e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9e0] = 2

EsoDoom.AotBlocks[0x2b9e8] = function(S)
        -- 0x0002b9e8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002b9ec ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002b9f0 SW
        S.mem[(S.R11 + (0))] = S.R23
        -- 0x0002b9f4 ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002b9f8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b9fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ba00 JAL
        S.R1 = 0x2ba04
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9e8] = 7

EsoDoom.AotBlocks[0x2b9f8] = function(S)
        -- 0x0002b9f8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002b9fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ba00 JAL
        S.R1 = 0x2ba04
        S.pc = 0x35b1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2b9f8] = 3

EsoDoom.AotBlocks[0x2ba04] = function(S)
        -- 0x0002ba04 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ba08 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2b92c else S.pc = 0x2ba0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba04] = 2

EsoDoom.AotBlocks[0x2ba0c] = function(S)
        -- 0x0002ba0c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002ba10 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002ba14 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002ba18 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002ba1c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002ba20 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002ba24 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002ba28 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002ba2c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002ba30 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002ba34 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002ba38 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002ba3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba0c] = 13

EsoDoom.AotBlocks[0x2ba40] = function(S)
        -- 0x0002ba40 LUI
        S.R10 = 0x69000
        -- 0x0002ba44 ADDI
        S.R10 = BitAnd((S.R10 + (1804)), 0xFFFFFFFF)
        -- 0x0002ba48 JAL
        S.R1 = 0x2ba4c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba40] = 3

EsoDoom.AotBlocks[0x2ba4c] = function(S)
        -- 0x0002ba4c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002ba50 JAL
        S.pc = 0x2b9f8
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba4c] = 2

EsoDoom.AotBlocks[0x2ba54] = function(S)
        -- 0x0002ba54 LH
        do local a = S.R18 + (22); local m = a % 4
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
        -- 0x0002ba58 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0002ba5c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002ba60 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002ba64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002ba68 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002ba6c LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002ba70 LW
        S.R11 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002ba74 LUI
        S.R14 = 0x8000
        -- 0x0002ba78 LH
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
          S.R15 = h end
        -- 0x0002ba7c SW
        S.mem[(S.R23 + (16))] = S.R14
        -- 0x0002ba80 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ba84 SH
        do local a = S.R9 + (8)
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
        -- 0x0002ba88 JAL
        S.R1 = 0x2ba8c
        S.pc = 0x35914
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba54] = 14

EsoDoom.AotBlocks[0x2ba8c] = function(S)
        -- 0x0002ba8c SW
        S.mem[(S.R23 + (24))] = S.R10
        -- 0x0002ba90 SW
        S.mem[(S.R23 + (28))] = S.R0
        -- 0x0002ba94 SW
        S.mem[(S.R23 + (36))] = S.R0
        -- 0x0002ba98 SH
        do local a = S.R9 + (14)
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
        -- 0x0002ba9c JAL
        S.pc = 0x2b9bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2ba8c] = 5

EsoDoom.AotBlocks[0x2baa0] = function(S)
        -- 0x0002baa0 LH
        do local a = S.R18 + (22); local m = a % 4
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
        -- 0x0002baa4 LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0002baa8 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0002baac ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002bab0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bab4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002bab8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002babc LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bac0 LUI
        S.R14 = 0x8000
        -- 0x0002bac4 LH
        do local a = S.R13 + (8); local m = a % 4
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
        -- 0x0002bac8 SW
        S.mem[(S.R23 + (16))] = S.R14
        -- 0x0002bacc SLLI
        S.R14 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x0002bad0 SH
        do local a = S.R9 + (8)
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
        -- 0x0002bad4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002bad8 SW
        S.mem[(S.R23 + (28))] = S.R0
        -- 0x0002badc SW
        S.mem[(S.R23 + (36))] = S.R0
        -- 0x0002bae0 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002bae4 JAL
        S.pc = 0x2b9bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2baa0] = 18

EsoDoom.AotBlocks[0x2bae8] = function(S)
        -- 0x0002bae8 LUI
        S.R15 = 0x10000
        -- 0x0002baec SW
        S.mem[(S.R23 + (16))] = S.R15
        -- 0x0002baf0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002baf4 JAL
        S.R1 = 0x2baf8
        S.pc = 0x35858
        return
end
EsoDoom.AotBlockInsnCounts[0x2bae8] = 4

EsoDoom.AotBlocks[0x2baf8] = function(S)
        -- 0x0002baf8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bafc BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bb04 else S.pc = 0x2bb00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2baf8] = 2

EsoDoom.AotBlocks[0x2bb00] = function(S)
        -- 0x0002bb00 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bb04 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0002bb08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bb0c JAL
        S.R1 = 0x2bb10
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb00] = 4

EsoDoom.AotBlocks[0x2bb04] = function(S)
        -- 0x0002bb04 SW
        S.mem[(S.R23 + (20))] = S.R15
        -- 0x0002bb08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bb0c JAL
        S.R1 = 0x2bb10
        S.pc = 0x358b0
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb04] = 3

EsoDoom.AotBlocks[0x2bb10] = function(S)
        -- 0x0002bb10 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002bb14 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bb1c else S.pc = 0x2bb18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb10] = 2

EsoDoom.AotBlocks[0x2bb18] = function(S)
        -- 0x0002bb18 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bb1c ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002bb20 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002bb24 SW
        S.mem[(S.R23 + (28))] = S.R14
        -- 0x0002bb28 JAL
        S.R1 = 0x2bb2c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb18] = 5

EsoDoom.AotBlocks[0x2bb1c] = function(S)
        -- 0x0002bb1c ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0002bb20 SW
        S.mem[(S.R23 + (24))] = S.R15
        -- 0x0002bb24 SW
        S.mem[(S.R23 + (28))] = S.R14
        -- 0x0002bb28 JAL
        S.R1 = 0x2bb2c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb1c] = 4

EsoDoom.AotBlocks[0x2bb2c] = function(S)
        -- 0x0002bb2c ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x0002bb30 SW
        S.mem[(S.R23 + (36))] = S.R15
        -- 0x0002bb34 JAL
        S.pc = 0x2b9bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb2c] = 3

EsoDoom.AotBlocks[0x2bb38] = function(S)
        -- 0x0002bb38 LUI
        S.R15 = 0x80000
        -- 0x0002bb3c JAL
        S.pc = 0x2b98c
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb38] = 2

EsoDoom.AotBlocks[0x2bb40] = function(S)
        -- 0x0002bb40 LUI
        S.R15 = 0x49a000
        -- 0x0002bb44 ADDI
        S.R15 = BitAnd((S.R15 + (-452)), 0xFFFFFFFF)
        -- 0x0002bb48 ADDI
        S.R12 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0002bb4c ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002bb50 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002bb54 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002bb58 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bb70 else S.pc = 0x2bb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb40] = 7

EsoDoom.AotBlocks[0x2bb50] = function(S)
        -- 0x0002bb50 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002bb54 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0002bb58 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bb70 else S.pc = 0x2bb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb50] = 3

EsoDoom.AotBlocks[0x2bb5c] = function(S)
        -- 0x0002bb5c LW
        S.R13 = S.mem[(S.R14 + (36))] or 0
        -- 0x0002bb60 BEQ
        if S.R13 == S.R17 then S.pc = 0x2bb70 else S.pc = 0x2bb64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb5c] = 2

EsoDoom.AotBlocks[0x2bb64] = function(S)
        -- 0x0002bb64 LH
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
          S.R11 = h end
        -- 0x0002bb68 LW
        S.R16 = S.mem[(S.R14 + (48))] or 0
        -- 0x0002bb6c BEQ
        if S.R16 == S.R11 then S.pc = 0x2bb78 else S.pc = 0x2bb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb64] = 3

EsoDoom.AotBlocks[0x2bb70] = function(S)
        -- 0x0002bb70 BNE
        if S.R12 ~= S.R15 then S.pc = 0x2bb50 else S.pc = 0x2bb74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb70] = 1

EsoDoom.AotBlocks[0x2bb74] = function(S)
        -- 0x0002bb74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb74] = 1

EsoDoom.AotBlocks[0x2bb78] = function(S)
        -- 0x0002bb78 SW
        S.mem[(S.R14 + (40))] = S.R13
        -- 0x0002bb7c SW
        S.mem[(S.R14 + (36))] = S.R17
        -- 0x0002bb80 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0002bb84 BNE
        if S.R12 ~= S.R15 then S.pc = 0x2bb50 else S.pc = 0x2bb88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb78] = 4

EsoDoom.AotBlocks[0x2bb88] = function(S)
        -- 0x0002bb88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb88] = 1

EsoDoom.AotBlocks[0x2bb8c] = function(S)
        -- 0x0002bb8c LUI
        S.R11 = 0x49a000
        -- 0x0002bb90 ADDI
        S.R11 = BitAnd((S.R11 + (-452)), 0xFFFFFFFF)
        -- 0x0002bb94 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002bb98 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bb9c ADDI
        S.R12 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x0002bba0 JAL
        S.pc = 0x2bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x2bb8c] = 6

EsoDoom.AotBlocks[0x2bba4] = function(S)
        -- 0x0002bba4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0002bba8 BEQ
        if S.R15 == S.R12 then S.pc = 0x2bbc8 else S.pc = 0x2bbac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bba4] = 2

EsoDoom.AotBlocks[0x2bbac] = function(S)
        -- 0x0002bbac LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002bbb0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0002bbb4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2bba4 else S.pc = 0x2bbb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbac] = 3

EsoDoom.AotBlocks[0x2bbb8] = function(S)
        -- 0x0002bbb8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bbbc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002bbc0 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0002bbc4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbb8] = 4

EsoDoom.AotBlocks[0x2bbc8] = function(S)
        -- 0x0002bbc8 LUI
        S.R10 = 0x69000
        -- 0x0002bbcc ADDI
        S.R10 = BitAnd((S.R10 + (1804)), 0xFFFFFFFF)
        -- 0x0002bbd0 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbc8] = 3

EsoDoom.AotBlocks[0x2bbd4] = function(S)
        -- 0x0002bbd4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002bbd8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002bbdc SLLI
        S.R8 = BitAnd((S.R11 * 16), 0xFFFFFFFF)
        -- 0x0002bbe0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002bbe4 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0002bbe8 ADDI
        S.R19 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002bbec LUI
        S.R20 = 0x488000
        -- 0x0002bbf0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002bbf4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002bbf8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002bbfc ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002bc00 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bc04 ADD
        S.R19 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0002bc08 ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x0002bc0c ADDI
        S.R20 = BitAnd((S.R20 + (-1456)), 0xFFFFFFFF)
        -- 0x0002bc10 JAL
        S.pc = 0x2bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x2bbd4] = 16

EsoDoom.AotBlocks[0x2bc14] = function(S)
        -- 0x0002bc14 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bc18 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002bc1c SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002bc20 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002bc24 SLLI
        S.R12 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bc28 BEQ
        if S.R13 == S.R0 then S.pc = 0x2bc3c else S.pc = 0x2bc2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc14] = 6

EsoDoom.AotBlocks[0x2bc2c] = function(S)
        -- 0x0002bc2c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002bc30 SW
        S.mem[(S.R8 + (260))] = S.R12
        -- 0x0002bc34 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bc38 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002bc3c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bc40 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bc50 else S.pc = 0x2bc44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc2c] = 6

EsoDoom.AotBlocks[0x2bc3c] = function(S)
        -- 0x0002bc3c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bc40 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bc50 else S.pc = 0x2bc44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc3c] = 2

EsoDoom.AotBlocks[0x2bc44] = function(S)
        -- 0x0002bc44 JALR
        do local t = S.R14 + (0); S.R1 = 0x2bc48; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc44] = 1

EsoDoom.AotBlocks[0x2bc50] = function(S)
        -- 0x0002bc50 LW
        S.R14 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002bc54 LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bc58 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2bc88 else S.pc = 0x2bc5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc50] = 3

EsoDoom.AotBlocks[0x2bc5c] = function(S)
        -- 0x0002bc5c SLLI
        S.R14 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0002bc60 SUB
        S.R15 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0002bc64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bc68 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x0002bc6c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002bc70 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002bc74 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002bc78 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2bc14 else S.pc = 0x2bc7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc5c] = 8

EsoDoom.AotBlocks[0x2bc7c] = function(S)
        -- 0x0002bc7c SLLI
        S.R18 = BitAnd((S.R18 * 16), 0xFFFFFFFF)
        -- 0x0002bc80 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x0002bc84 SW
        S.mem[(S.R9 + (252))] = S.R0
        -- 0x0002bc88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002bc8c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002bc90 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002bc94 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002bc98 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bc9c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bca0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002bca4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc7c] = 11

EsoDoom.AotBlocks[0x2bc88] = function(S)
        -- 0x0002bc88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002bc8c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002bc90 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002bc94 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002bc98 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bc9c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bca0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002bca4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bc88] = 8

EsoDoom.AotBlocks[0x2bca8] = function(S)
        -- 0x0002bca8 LW
        S.R12 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002bcac LUI
        S.R11 = 0x484000
        -- 0x0002bcb0 ADDI
        S.R11 = BitAnd((S.R11 + (588)), 0xFFFFFFFF)
        -- 0x0002bcb4 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002bcb8 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002bcbc SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002bcc0 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0002bcc4 ADDI
        S.R16 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002bcc8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002bccc BEQ
        if S.R12 == S.R16 then S.pc = 0x2be90 else S.pc = 0x2bcd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bca8] = 10

EsoDoom.AotBlocks[0x2bcd0] = function(S)
        -- 0x0002bcd0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0002bcd4 BEQ
        if S.R12 == S.R15 then S.pc = 0x2bdc4 else S.pc = 0x2bcd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcd0] = 2

EsoDoom.AotBlocks[0x2bcd8] = function(S)
        -- 0x0002bcd8 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002bcdc ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002bce0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2bdd0 else S.pc = 0x2bce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcd8] = 3

EsoDoom.AotBlocks[0x2bcdc] = function(S)
        -- 0x0002bcdc ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002bce0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2bdd0 else S.pc = 0x2bce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcdc] = 2

EsoDoom.AotBlocks[0x2bce4] = function(S)
        -- 0x0002bce4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002bce8 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002bcec LW
        S.R14 = S.mem[(S.R14 + (164))] or 0
        -- 0x0002bcf0 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bdd0 else S.pc = 0x2bcf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bce4] = 4

EsoDoom.AotBlocks[0x2bcf4] = function(S)
        -- 0x0002bcf4 LW
        S.R14 = S.mem[(S.R10 + (148))] or 0
        -- 0x0002bcf8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002bcfc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002bd00 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002bd04 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002bd08 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bdd8 else S.pc = 0x2bd0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bcf4] = 6

EsoDoom.AotBlocks[0x2bd0c] = function(S)
        -- 0x0002bd0c LW
        S.R14 = S.mem[(S.R10 + (172))] or 0
        -- 0x0002bd10 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bdd8 else S.pc = 0x2bd14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd0c] = 2

EsoDoom.AotBlocks[0x2bd14] = function(S)
        -- 0x0002bd14 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0002bd18 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bdd8 else S.pc = 0x2bd1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd14] = 2

EsoDoom.AotBlocks[0x2bd1c] = function(S)
        -- 0x0002bd1c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002bd20 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002bd24 ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x0002bd28 LUI
        S.R18 = 0x488000
        -- 0x0002bd2c LW
        S.R13 = S.mem[(S.R13 + (8))] or 0
        -- 0x0002bd30 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bd34 SW
        S.mem[(S.R10 + (124))] = S.R15
        -- 0x0002bd38 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002bd3c JAL
        S.pc = 0x2bd88
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd1c] = 9

EsoDoom.AotBlocks[0x2bd40] = function(S)
        -- 0x0002bd40 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bd44 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002bd48 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002bd4c SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002bd50 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bd54 BEQ
        if S.R13 == S.R0 then S.pc = 0x2bd68 else S.pc = 0x2bd58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd40] = 6

EsoDoom.AotBlocks[0x2bd58] = function(S)
        -- 0x0002bd58 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002bd5c SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002bd60 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bd64 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002bd68 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bd6c BEQ
        if S.R14 == S.R0 then S.pc = 0x2bd80 else S.pc = 0x2bd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd58] = 6

EsoDoom.AotBlocks[0x2bd68] = function(S)
        -- 0x0002bd68 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bd6c BEQ
        if S.R14 == S.R0 then S.pc = 0x2bd80 else S.pc = 0x2bd70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd68] = 2

EsoDoom.AotBlocks[0x2bd70] = function(S)
        -- 0x0002bd70 JALR
        do local t = S.R14 + (0); S.R1 = 0x2bd74; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd70] = 1

EsoDoom.AotBlocks[0x2bd80] = function(S)
        -- 0x0002bd80 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bd84 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2bdac else S.pc = 0x2bd88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd80] = 2

EsoDoom.AotBlocks[0x2bd88] = function(S)
        -- 0x0002bd88 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002bd8c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002bd90 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bd94 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002bd98 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002bd9c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002bda0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002bda4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2bd40 else S.pc = 0x2bda8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bd88] = 8

EsoDoom.AotBlocks[0x2bda8] = function(S)
        -- 0x0002bda8 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002bdac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bdb0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bdb4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002bdb8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bdbc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002bdc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bda8] = 7

EsoDoom.AotBlocks[0x2bdac] = function(S)
        -- 0x0002bdac LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bdb0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bdb4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002bdb8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002bdbc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002bdc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdac] = 6

EsoDoom.AotBlocks[0x2bdc4] = function(S)
        -- 0x0002bdc4 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0002bdc8 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002bdcc BNE
        if S.R14 ~= S.R15 then S.pc = 0x2bce4 else S.pc = 0x2bdd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdc4] = 3

EsoDoom.AotBlocks[0x2bdd0] = function(S)
        -- 0x0002bdd0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002bdd4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdd0] = 2

EsoDoom.AotBlocks[0x2bdd8] = function(S)
        -- 0x0002bdd8 LW
        S.R15 = S.mem[(S.R10 + (160))] or 0
        -- 0x0002bddc BEQ
        if S.R15 == S.R0 then S.pc = 0x2bdf4 else S.pc = 0x2bde0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdd8] = 2

EsoDoom.AotBlocks[0x2bde0] = function(S)
        -- 0x0002bde0 LW
        S.R14 = S.mem[(S.R10 + (168))] or 0
        -- 0x0002bde4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002bde8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bdf4 else S.pc = 0x2bdec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bde0] = 3

EsoDoom.AotBlocks[0x2bdec] = function(S)
        -- 0x0002bdec LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0002bdf0 BEQ
        if S.R14 == S.R15 then S.pc = 0x2be88 else S.pc = 0x2bdf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdec] = 2

EsoDoom.AotBlocks[0x2bdf4] = function(S)
        -- 0x0002bdf4 LW
        S.R15 = S.mem[(S.R10 + (140))] or 0
        -- 0x0002bdf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2be0c else S.pc = 0x2bdfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdf4] = 2

EsoDoom.AotBlocks[0x2bdfc] = function(S)
        -- 0x0002bdfc LW
        S.R15 = S.mem[(S.R10 + (164))] or 0
        -- 0x0002be00 BEQ
        if S.R15 == S.R0 then S.pc = 0x2be2c else S.pc = 0x2be04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bdfc] = 2

EsoDoom.AotBlocks[0x2be04] = function(S)
        -- 0x0002be04 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0002be08 JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be04] = 2

EsoDoom.AotBlocks[0x2be0c] = function(S)
        -- 0x0002be0c LW
        S.R15 = S.mem[(S.R10 + (136))] or 0
        -- 0x0002be10 BEQ
        if S.R15 == S.R0 then S.pc = 0x2be1c else S.pc = 0x2be14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be0c] = 2

EsoDoom.AotBlocks[0x2be14] = function(S)
        -- 0x0002be14 LW
        S.R15 = S.mem[(S.R10 + (168))] or 0
        -- 0x0002be18 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2be3c else S.pc = 0x2be1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be14] = 2

EsoDoom.AotBlocks[0x2be1c] = function(S)
        -- 0x0002be1c LW
        S.R15 = S.mem[(S.R10 + (164))] or 0
        -- 0x0002be20 BEQ
        if S.R15 == S.R0 then S.pc = 0x2be44 else S.pc = 0x2be24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be1c] = 2

EsoDoom.AotBlocks[0x2be24] = function(S)
        -- 0x0002be24 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002be28 JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be24] = 2

EsoDoom.AotBlocks[0x2be2c] = function(S)
        -- 0x0002be2c LW
        S.R15 = S.mem[(S.R10 + (136))] or 0
        -- 0x0002be30 BEQ
        if S.R15 == S.R0 then S.pc = 0x2be44 else S.pc = 0x2be34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be2c] = 2

EsoDoom.AotBlocks[0x2be34] = function(S)
        -- 0x0002be34 LW
        S.R15 = S.mem[(S.R10 + (168))] or 0
        -- 0x0002be38 BEQ
        if S.R15 == S.R0 then S.pc = 0x2be44 else S.pc = 0x2be3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be34] = 2

EsoDoom.AotBlocks[0x2be3c] = function(S)
        -- 0x0002be3c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002be40 JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be3c] = 2

EsoDoom.AotBlocks[0x2be44] = function(S)
        -- 0x0002be44 LW
        S.R15 = S.mem[(S.R10 + (156))] or 0
        -- 0x0002be48 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2be80 else S.pc = 0x2be4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be44] = 2

EsoDoom.AotBlocks[0x2be4c] = function(S)
        -- 0x0002be4c LW
        S.R14 = S.mem[(S.R10 + (144))] or 0
        -- 0x0002be50 BEQ
        if S.R14 == S.R0 then S.pc = 0x2be5c else S.pc = 0x2be54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be4c] = 2

EsoDoom.AotBlocks[0x2be54] = function(S)
        -- 0x0002be54 LW
        S.R14 = S.mem[(S.R10 + (176))] or 0
        -- 0x0002be58 BNE
        if S.R14 ~= S.R0 then S.pc = 0x2be98 else S.pc = 0x2be5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be54] = 2

EsoDoom.AotBlocks[0x2be5c] = function(S)
        -- 0x0002be5c LW
        S.R14 = S.mem[(S.R10 + (152))] or 0
        -- 0x0002be60 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bd1c else S.pc = 0x2be64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be5c] = 2

EsoDoom.AotBlocks[0x2be64] = function(S)
        -- 0x0002be64 LW
        S.R16 = S.mem[(S.R10 + (172))] or 0
        -- 0x0002be68 ADDI
        S.R14 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002be6c BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2bd1c else S.pc = 0x2be70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be64] = 3

EsoDoom.AotBlocks[0x2be70] = function(S)
        -- 0x0002be70 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x0002be74 BEQ
        if S.R14 == S.R0 then S.pc = 0x2bd1c else S.pc = 0x2be78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2be70] = 2

EsoDoom.AotBlocks[0x2be78] = function(S)
        -- 0x0002be78 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0002be7c JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be78] = 2

EsoDoom.AotBlocks[0x2be80] = function(S)
        -- 0x0002be80 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002be84 JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be80] = 2

EsoDoom.AotBlocks[0x2be88] = function(S)
        -- 0x0002be88 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0002be8c JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be88] = 2

EsoDoom.AotBlocks[0x2be90] = function(S)
        -- 0x0002be90 ADDI
        S.R16 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0002be94 JAL
        S.pc = 0x2bcdc
        return
end
EsoDoom.AotBlockInsnCounts[0x2be90] = 2

EsoDoom.AotBlocks[0x2be98] = function(S)
        -- 0x0002be98 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002be9c JAL
        S.pc = 0x2bd1c
        return
end
EsoDoom.AotBlockInsnCounts[0x2be98] = 2

EsoDoom.AotBlocks[0x2bea0] = function(S)
        -- 0x0002bea0 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002bea4 LUI
        S.R15 = 0x484000
        -- 0x0002bea8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002beac SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002beb0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002beb4 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002beb8 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002bebc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002bec0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002bec4 LUI
        S.R18 = 0x488000
        -- 0x0002bec8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002becc LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bed0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002bed4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bed8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002bedc JAL
        S.pc = 0x2bf28
        return
end
EsoDoom.AotBlockInsnCounts[0x2bea0] = 16

EsoDoom.AotBlocks[0x2bee0] = function(S)
        -- 0x0002bee0 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002bee4 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002bee8 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002beec SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002bef0 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bef4 BEQ
        if S.R13 == S.R0 then S.pc = 0x2bf08 else S.pc = 0x2bef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bee0] = 6

EsoDoom.AotBlocks[0x2bef8] = function(S)
        -- 0x0002bef8 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002befc SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002bf00 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002bf04 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002bf08 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bf0c BEQ
        if S.R14 == S.R0 then S.pc = 0x2bf20 else S.pc = 0x2bf10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bef8] = 6

EsoDoom.AotBlocks[0x2bf08] = function(S)
        -- 0x0002bf08 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002bf0c BEQ
        if S.R14 == S.R0 then S.pc = 0x2bf20 else S.pc = 0x2bf10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf08] = 2

EsoDoom.AotBlocks[0x2bf10] = function(S)
        -- 0x0002bf10 JALR
        do local t = S.R14 + (0); S.R1 = 0x2bf14; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf10] = 1

EsoDoom.AotBlocks[0x2bf1c] = function(S)
        -- 0x0002bf1c LW
        S.R12 = S.mem[(S.R8 + (256))] or 0
        -- 0x0002bf20 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bf24 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2bf4c else S.pc = 0x2bf28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf1c] = 3

EsoDoom.AotBlocks[0x2bf20] = function(S)
        -- 0x0002bf20 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002bf24 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2bf4c else S.pc = 0x2bf28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf20] = 2

EsoDoom.AotBlocks[0x2bf28] = function(S)
        -- 0x0002bf28 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002bf2c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002bf30 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002bf34 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002bf38 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002bf3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002bf40 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002bf44 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2bee0 else S.pc = 0x2bf48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf28] = 8

EsoDoom.AotBlocks[0x2bf48] = function(S)
        -- 0x0002bf48 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002bf4c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bf50 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bf54 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002bf58 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002bf5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf48] = 6

EsoDoom.AotBlocks[0x2bf4c] = function(S)
        -- 0x0002bf4c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002bf50 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002bf54 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002bf58 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002bf5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf4c] = 5

EsoDoom.AotBlocks[0x2bf60] = function(S)
        -- 0x0002bf60 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002bf64 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002bf68 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002bf6c LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002bf70 LUI
        S.R15 = 0x489000
        -- 0x0002bf74 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002bf78 LW
        S.R14 = S.mem[(S.R10 + (100))] or 0
        -- 0x0002bf7c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002bf80 ADDI
        S.R15 = BitAnd((S.R15 + (-1240)), 0xFFFFFFFF)
        -- 0x0002bf84 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002bf88 BEQ
        if S.R14 == S.R15 then S.pc = 0x2c150 else S.pc = 0x2bf8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf60] = 11

EsoDoom.AotBlocks[0x2bf8c] = function(S)
        -- 0x0002bf8c LUI
        S.R15 = 0x489000
        -- 0x0002bf90 ADDI
        S.R15 = BitAnd((S.R15 + (-1212)), 0xFFFFFFFF)
        -- 0x0002bf94 BEQ
        if S.R14 == S.R15 then S.pc = 0x2c150 else S.pc = 0x2bf98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf8c] = 3

EsoDoom.AotBlocks[0x2bf98] = function(S)
        -- 0x0002bf98 LW
        S.R14 = S.mem[(S.R8 + (124))] or 0
        -- 0x0002bf9c ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002bfa0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x2c0a4 else S.pc = 0x2bfa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bf98] = 3

EsoDoom.AotBlocks[0x2bfa4] = function(S)
        -- 0x0002bfa4 LW
        S.R15 = S.mem[(S.R8 + (40))] or 0
        -- 0x0002bfa8 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c0a4 else S.pc = 0x2bfac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfa4] = 2

EsoDoom.AotBlocks[0x2bfac] = function(S)
        -- 0x0002bfac LBU
        do local a = S.R8 + (13); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002bfb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0002bfb4 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c15c else S.pc = 0x2bfb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfac] = 3

EsoDoom.AotBlocks[0x2bfb8] = function(S)
        -- 0x0002bfb8 LW
        S.R15 = S.mem[(S.R8 + (196))] or 0
        -- 0x0002bfbc BEQ
        if S.R15 == S.R0 then S.pc = 0x2bfd0 else S.pc = 0x2bfc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfb8] = 2

EsoDoom.AotBlocks[0x2bfc0] = function(S)
        -- 0x0002bfc0 LW
        S.R15 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002bfc4 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0002bfc8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x0002bfcc BEQ
        if S.R15 == S.R14 then S.pc = 0x2c1e4 else S.pc = 0x2bfd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfc0] = 4

EsoDoom.AotBlocks[0x2bfd0] = function(S)
        -- 0x0002bfd0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002bfd4 SW
        S.mem[(S.R8 + (196))] = S.R15
        -- 0x0002bfd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002bfdc JAL
        S.R1 = 0x2bfe0
        S.pc = 0x2bca8
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfd0] = 4

EsoDoom.AotBlocks[0x2bfe0] = function(S)
        -- 0x0002bfe0 BEQ
        if S.R10 == S.R0 then S.pc = 0x2c13c else S.pc = 0x2bfe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfe0] = 1

EsoDoom.AotBlocks[0x2bfe4] = function(S)
        -- 0x0002bfe4 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002bfe8 ADDI
        S.R11 = BitAnd((S.R0 + (154)), 0xFFFFFFFF)
        -- 0x0002bfec LUI
        S.R18 = 0x488000
        -- 0x0002bff0 JAL
        S.R1 = 0x2bff4
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2bfe4] = 4

EsoDoom.AotBlocks[0x2bff4] = function(S)
        -- 0x0002bff4 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002bff8 LUI
        S.R15 = 0x484000
        -- 0x0002bffc ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c000 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c004 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c008 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c00c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c010 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c014 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c018 JAL
        S.pc = 0x2c064
        return
end
EsoDoom.AotBlockInsnCounts[0x2bff4] = 10

EsoDoom.AotBlocks[0x2c000] = function(S)
        -- 0x0002c000 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c004 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c008 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c00c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c010 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c014 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c018 JAL
        S.pc = 0x2c064
        return
end
EsoDoom.AotBlockInsnCounts[0x2c000] = 7

EsoDoom.AotBlocks[0x2c01c] = function(S)
        -- 0x0002c01c LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c020 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c024 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c028 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c02c SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c030 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c044 else S.pc = 0x2c034 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c01c] = 6

EsoDoom.AotBlocks[0x2c034] = function(S)
        -- 0x0002c034 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c038 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c03c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c040 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c044 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c048 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c05c else S.pc = 0x2c04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c034] = 6

EsoDoom.AotBlocks[0x2c044] = function(S)
        -- 0x0002c044 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c048 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c05c else S.pc = 0x2c04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c044] = 2

EsoDoom.AotBlocks[0x2c04c] = function(S)
        -- 0x0002c04c JALR
        do local t = S.R14 + (0); S.R1 = 0x2c050; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c04c] = 1

EsoDoom.AotBlocks[0x2c05c] = function(S)
        -- 0x0002c05c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c060 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c088 else S.pc = 0x2c064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c05c] = 2

EsoDoom.AotBlocks[0x2c064] = function(S)
        -- 0x0002c064 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c068 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c06c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c070 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c074 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c078 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c07c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c080 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c01c else S.pc = 0x2c084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c064] = 8

EsoDoom.AotBlocks[0x2c084] = function(S)
        -- 0x0002c084 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c088 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c08c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c090 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c094 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c098 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c09c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c0a0 JAL
        S.pc = 0x206c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c084] = 8

EsoDoom.AotBlocks[0x2c088] = function(S)
        -- 0x0002c088 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c08c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c090 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c094 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c098 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c09c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c0a0 JAL
        S.pc = 0x206c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c088] = 7

EsoDoom.AotBlocks[0x2c0a4] = function(S)
        -- 0x0002c0a4 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c0a8 LUI
        S.R15 = 0x484000
        -- 0x0002c0ac ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c0b0 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c0b4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c0b8 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c0bc ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c0c0 LUI
        S.R18 = 0x488000
        -- 0x0002c0c4 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c0c8 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c0cc JAL
        S.pc = 0x2c118
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0a4] = 11

EsoDoom.AotBlocks[0x2c0d0] = function(S)
        -- 0x0002c0d0 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c0d4 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c0d8 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c0dc SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c0e0 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c0e4 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c0f8 else S.pc = 0x2c0e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0d0] = 6

EsoDoom.AotBlocks[0x2c0e8] = function(S)
        -- 0x0002c0e8 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c0ec SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c0f0 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c0f4 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c0f8 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c0fc BEQ
        if S.R14 == S.R0 then S.pc = 0x2c110 else S.pc = 0x2c100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0e8] = 6

EsoDoom.AotBlocks[0x2c0f8] = function(S)
        -- 0x0002c0f8 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c0fc BEQ
        if S.R14 == S.R0 then S.pc = 0x2c110 else S.pc = 0x2c100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c0f8] = 2

EsoDoom.AotBlocks[0x2c100] = function(S)
        -- 0x0002c100 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c104; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c100] = 1

EsoDoom.AotBlocks[0x2c110] = function(S)
        -- 0x0002c110 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c114 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c13c else S.pc = 0x2c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c110] = 2

EsoDoom.AotBlocks[0x2c118] = function(S)
        -- 0x0002c118 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c11c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c120 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c124 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c128 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c12c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c130 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c134 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c0d0 else S.pc = 0x2c138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c118] = 8

EsoDoom.AotBlocks[0x2c138] = function(S)
        -- 0x0002c138 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c13c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c140 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c144 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c148 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c14c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c138] = 6

EsoDoom.AotBlocks[0x2c13c] = function(S)
        -- 0x0002c13c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c140 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c144 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c148 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c14c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c13c] = 5

EsoDoom.AotBlocks[0x2c150] = function(S)
        -- 0x0002c150 ADDI
        S.R11 = BitAnd((S.R0 + (149)), 0xFFFFFFFF)
        -- 0x0002c154 JAL
        S.R1 = 0x2c158
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2c150] = 2

EsoDoom.AotBlocks[0x2c158] = function(S)
        -- 0x0002c158 JAL
        S.pc = 0x2bf98
        return
end
EsoDoom.AotBlockInsnCounts[0x2c158] = 1

EsoDoom.AotBlocks[0x2c15c] = function(S)
        -- 0x0002c15c SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002c160 SW
        S.mem[(S.R8 + (196))] = S.R0
        -- 0x0002c164 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002c168 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002c16c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3f)
        -- 0x0002c170 SLLI
        S.R13 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x0002c174 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c178 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002c17c LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002c180 SLLI
        S.R9 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0002c184 JAL
        S.R1 = 0x2c188
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c15c] = 11

EsoDoom.AotBlocks[0x2c164] = function(S)
        -- 0x0002c164 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0002c168 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0002c16c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3f)
        -- 0x0002c170 SLLI
        S.R13 = BitAnd((S.R13 * 512), 0xFFFFFFFF)
        -- 0x0002c174 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c178 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0002c17c LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002c180 SLLI
        S.R9 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0002c184 JAL
        S.R1 = 0x2c188
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c164] = 9

EsoDoom.AotBlocks[0x2c188] = function(S)
        -- 0x0002c188 LUI
        S.R15 = 0x1000
        -- 0x0002c18c ADDI
        S.R15 = BitAnd((S.R15 + (-128)), 0xFFFFFFFF)
        -- 0x0002c190 AND
        S.R15 = EsoDoom.BitAnd(S.R9, S.R15)
        -- 0x0002c194 LUI
        S.R14 = 0x6e000
        -- 0x0002c198 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x0002c19c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c1a0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c1a4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c1a8 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c1ac LW
        S.R10 = S.mem[(S.R8 + (36))] or 0
        -- 0x0002c1b0 LUI
        S.R15 = 0x10000
        -- 0x0002c1b4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002c1b8 SW
        S.mem[(S.R18 + (8))] = S.R15
        -- 0x0002c1bc JAL
        S.R1 = 0x2c1c0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c188] = 14

EsoDoom.AotBlocks[0x2c1c0] = function(S)
        -- 0x0002c1c0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c1c4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c1c8 LUI
        S.R15 = 0x200000
        -- 0x0002c1cc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c1d0 SW
        S.mem[(S.R18 + (12))] = S.R10
        -- 0x0002c1d4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002c1d8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c1dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c1e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1c0] = 9

EsoDoom.AotBlocks[0x2c1e4] = function(S)
        -- 0x0002c1e4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002c1e8 JAL
        S.pc = 0x2c164
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1e4] = 2

EsoDoom.AotBlocks[0x2c1ec] = function(S)
        -- 0x0002c1ec LBU
        do local a = S.R10 + (13); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0002c1f0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c1f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0002c1f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c208 else S.pc = 0x2c1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1ec] = 4

EsoDoom.AotBlocks[0x2c1fc] = function(S)
        -- 0x0002c1fc LW
        S.R13 = S.mem[(S.R10 + (124))] or 0
        -- 0x0002c200 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002c204 BEQ
        if S.R13 == S.R14 then S.pc = 0x2c214 else S.pc = 0x2c208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c1fc] = 3

EsoDoom.AotBlocks[0x2c208] = function(S)
        -- 0x0002c208 SW
        S.mem[(S.R15 + (208))] = S.R0
        -- 0x0002c20c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c210 JAL
        S.pc = 0x2bca8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c208] = 3

EsoDoom.AotBlocks[0x2c214] = function(S)
        -- 0x0002c214 LW
        S.R14 = S.mem[(S.R10 + (40))] or 0
        -- 0x0002c218 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c208 else S.pc = 0x2c21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c214] = 2

EsoDoom.AotBlocks[0x2c21c] = function(S)
        -- 0x0002c21c LW
        S.R14 = S.mem[(S.R10 + (208))] or 0
        -- 0x0002c220 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002c224 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002c228 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002c22c SW
        S.mem[(S.R10 + (208))] = S.R14
        -- 0x0002c230 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002c234 JAL
        S.R1 = 0x2c238
        S.pc = 0x2bca8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c21c] = 7

EsoDoom.AotBlocks[0x2c238] = function(S)
        -- 0x0002c238 BNE
        if S.R10 ~= S.R0 then S.pc = 0x2c248 else S.pc = 0x2c23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c238] = 1

EsoDoom.AotBlocks[0x2c23c] = function(S)
        -- 0x0002c23c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c240 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c244 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c23c] = 3

EsoDoom.AotBlocks[0x2c248] = function(S)
        -- 0x0002c248 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c24c ADDI
        S.R11 = BitAnd((S.R0 + (154)), 0xFFFFFFFF)
        -- 0x0002c250 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002c254 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c258 JAL
        S.R1 = 0x2c25c
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2c248] = 5

EsoDoom.AotBlocks[0x2c25c] = function(S)
        -- 0x0002c25c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c260 LUI
        S.R14 = 0x484000
        -- 0x0002c264 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002c268 LW
        S.R12 = S.mem[(S.R15 + (120))] or 0
        -- 0x0002c26c LUI
        S.R17 = 0x488000
        -- 0x0002c270 ADDI
        S.R8 = BitAnd((S.R15 + (252)), 0xFFFFFFFF)
        -- 0x0002c274 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c278 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c27c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c280 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c284 LW
        S.R12 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002c288 ADDI
        S.R17 = BitAnd((S.R17 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c28c JAL
        S.pc = 0x2c2e8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c25c] = 13

EsoDoom.AotBlocks[0x2c290] = function(S)
        -- 0x0002c290 LW
        S.R16 = S.mem[(S.R14 + (8))] or 0
        -- 0x0002c294 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002c298 SW
        S.mem[(S.R15 + (252))] = S.R14
        -- 0x0002c29c SW
        S.mem[(S.R15 + (256))] = S.R16
        -- 0x0002c2a0 SLLI
        S.R6 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0002c2a4 BEQ
        if S.R12 == S.R0 then S.pc = 0x2c2b8 else S.pc = 0x2c2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c290] = 6

EsoDoom.AotBlocks[0x2c2a8] = function(S)
        -- 0x0002c2a8 LW
        S.R12 = S.mem[(S.R14 + (24))] or 0
        -- 0x0002c2ac SW
        S.mem[(S.R15 + (260))] = S.R6
        -- 0x0002c2b0 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0002c2b4 SW
        S.mem[(S.R15 + (264))] = S.R12
        -- 0x0002c2b8 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x0002c2bc BEQ
        if S.R13 == S.R0 then S.pc = 0x2c2e0 else S.pc = 0x2c2c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2a8] = 6

EsoDoom.AotBlocks[0x2c2b8] = function(S)
        -- 0x0002c2b8 LW
        S.R13 = S.mem[(S.R13 + (12))] or 0
        -- 0x0002c2bc BEQ
        if S.R13 == S.R0 then S.pc = 0x2c2e0 else S.pc = 0x2c2c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2b8] = 2

EsoDoom.AotBlocks[0x2c2c0] = function(S)
        -- 0x0002c2c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002c2c4 JALR
        do local t = S.R13 + (0); S.R1 = 0x2c2c8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2c0] = 2

EsoDoom.AotBlocks[0x2c2e0] = function(S)
        -- 0x0002c2e0 LW
        S.R12 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002c2e4 BNE
        if S.R16 ~= S.R0 then S.pc = 0x2c30c else S.pc = 0x2c2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2e0] = 2

EsoDoom.AotBlocks[0x2c2e8] = function(S)
        -- 0x0002c2e8 SLLI
        S.R13 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0002c2ec SUB
        S.R14 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0002c2f0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0002c2f4 ADD
        S.R14 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x0002c2f8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c2fc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c300 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002c304 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c290 else S.pc = 0x2c308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c2e8] = 8

EsoDoom.AotBlocks[0x2c308] = function(S)
        -- 0x0002c308 SW
        S.mem[(S.R15 + (252))] = S.R0
        -- 0x0002c30c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c310 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c314 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c318 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c31c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c320 JAL
        S.pc = 0x206c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c308] = 7

EsoDoom.AotBlocks[0x2c30c] = function(S)
        -- 0x0002c30c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c310 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c314 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c318 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002c31c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c320 JAL
        S.pc = 0x206c4
        return
end
EsoDoom.AotBlockInsnCounts[0x2c30c] = 6

EsoDoom.AotBlocks[0x2c324] = function(S)
        -- 0x0002c324 JAL
        S.pc = 0x2bca8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c324] = 1

EsoDoom.AotBlocks[0x2c328] = function(S)
        -- 0x0002c328 LW
        S.R15 = S.mem[(S.R11 + (12))] or 0
        -- 0x0002c32c LUI
        S.R13 = 0x60000
        -- 0x0002c330 LUI
        S.R14 = 0x800000
        -- 0x0002c334 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002c338 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0002c33c BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2c438 else S.pc = 0x2c340 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c328] = 6

EsoDoom.AotBlocks[0x2c340] = function(S)
        -- 0x0002c340 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x0002c344 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002c348 BEQ
        if S.R13 == S.R15 then S.pc = 0x2c43c else S.pc = 0x2c34c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c340] = 3

EsoDoom.AotBlocks[0x2c34c] = function(S)
        -- 0x0002c34c LW
        S.R15 = S.mem[(S.R10 + (40))] or 0
        -- 0x0002c350 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c354 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c358 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c35c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c360 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c410 else S.pc = 0x2c364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c34c] = 6

EsoDoom.AotBlocks[0x2c364] = function(S)
        -- 0x0002c364 LW
        S.R12 = S.mem[(S.R10 + (124))] or 0
        -- 0x0002c368 LUI
        S.R15 = 0x484000
        -- 0x0002c36c ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c370 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c374 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c378 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c37c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c380 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002c384 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002c388 LUI
        S.R18 = 0x488000
        -- 0x0002c38c LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002c390 SW
        S.mem[(S.R10 + (120))] = S.R12
        -- 0x0002c394 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c398 SW
        S.mem[(S.R10 + (264))] = S.R14
        -- 0x0002c39c SW
        S.mem[(S.R10 + (124))] = S.R11
        -- 0x0002c3a0 JAL
        S.pc = 0x2c3ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2c364] = 16

EsoDoom.AotBlocks[0x2c3a4] = function(S)
        -- 0x0002c3a4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c3a8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c3ac SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c3b0 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c3b4 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c3b8 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c3cc else S.pc = 0x2c3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3a4] = 6

EsoDoom.AotBlocks[0x2c3bc] = function(S)
        -- 0x0002c3bc LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c3c0 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c3c4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c3c8 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c3cc LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c3d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c3e4 else S.pc = 0x2c3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3bc] = 6

EsoDoom.AotBlocks[0x2c3cc] = function(S)
        -- 0x0002c3cc LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c3d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c3e4 else S.pc = 0x2c3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3cc] = 2

EsoDoom.AotBlocks[0x2c3d4] = function(S)
        -- 0x0002c3d4 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c3d8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3d4] = 1

EsoDoom.AotBlocks[0x2c3e4] = function(S)
        -- 0x0002c3e4 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c3e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c424 else S.pc = 0x2c3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3e4] = 2

EsoDoom.AotBlocks[0x2c3ec] = function(S)
        -- 0x0002c3ec SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c3f0 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c3f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c3f8 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c3fc ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c400 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c404 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c408 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c3a4 else S.pc = 0x2c40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c3ec] = 8

EsoDoom.AotBlocks[0x2c40c] = function(S)
        -- 0x0002c40c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c410 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c414 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c418 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c41c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c420 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c40c] = 6

EsoDoom.AotBlocks[0x2c410] = function(S)
        -- 0x0002c410 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c414 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c418 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c41c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c420 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c410] = 5

EsoDoom.AotBlocks[0x2c424] = function(S)
        -- 0x0002c424 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c428 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c42c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c430 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c434 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c424] = 5

EsoDoom.AotBlocks[0x2c438] = function(S)
        -- 0x0002c438 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c438] = 1

EsoDoom.AotBlocks[0x2c43c] = function(S)
        -- 0x0002c43c SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0002c440 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c43c] = 2

EsoDoom.AotBlocks[0x2c444] = function(S)
        -- 0x0002c444 LW
        S.R15 = S.mem[(S.R11 + (12))] or 0
        -- 0x0002c448 LUI
        S.R13 = 0xfffa0000
        -- 0x0002c44c LUI
        S.R14 = 0x200000
        -- 0x0002c450 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0002c454 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x2c460 else S.pc = 0x2c458 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c444] = 5

EsoDoom.AotBlocks[0x2c458] = function(S)
        -- 0x0002c458 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0002c45c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c458] = 2

EsoDoom.AotBlocks[0x2c460] = function(S)
        -- 0x0002c460 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c464 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c468 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c46c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c470 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c474 SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0002c478 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c47c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c480 LUI
        S.R15 = 0x484000
        -- 0x0002c484 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c488 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c48c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c490 LUI
        S.R18 = 0x488000
        -- 0x0002c494 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c498 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c49c ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c4a0 JAL
        S.pc = 0x2c4ec
        return
end
EsoDoom.AotBlockInsnCounts[0x2c460] = 17

EsoDoom.AotBlocks[0x2c4a4] = function(S)
        -- 0x0002c4a4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c4a8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c4ac SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002c4b0 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002c4b4 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c4b8 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c4cc else S.pc = 0x2c4bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4a4] = 6

EsoDoom.AotBlocks[0x2c4bc] = function(S)
        -- 0x0002c4bc LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c4c0 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002c4c4 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c4c8 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002c4cc LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c4d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c4e4 else S.pc = 0x2c4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4bc] = 6

EsoDoom.AotBlocks[0x2c4cc] = function(S)
        -- 0x0002c4cc LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c4d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c4e4 else S.pc = 0x2c4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4cc] = 2

EsoDoom.AotBlocks[0x2c4d4] = function(S)
        -- 0x0002c4d4 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c4d8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4d4] = 1

EsoDoom.AotBlocks[0x2c4e4] = function(S)
        -- 0x0002c4e4 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c4e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c510 else S.pc = 0x2c4ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4e4] = 2

EsoDoom.AotBlocks[0x2c4ec] = function(S)
        -- 0x0002c4ec SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c4f0 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c4f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c4f8 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c4fc ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002c500 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c504 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c508 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c4a4 else S.pc = 0x2c50c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c4ec] = 8

EsoDoom.AotBlocks[0x2c504] = function(S)
        -- 0x0002c504 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c508 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c4a4 else S.pc = 0x2c50c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c504] = 2

EsoDoom.AotBlocks[0x2c50c] = function(S)
        -- 0x0002c50c SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002c510 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c514 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c518 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c51c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c520 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c50c] = 6

EsoDoom.AotBlocks[0x2c510] = function(S)
        -- 0x0002c510 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c514 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c518 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c51c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c520 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c510] = 5

EsoDoom.AotBlocks[0x2c524] = function(S)
        -- 0x0002c524 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c528 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c52c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c530 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c534 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002c538 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c53c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c540 JAL
        S.R1 = 0x2c544
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2c524] = 8

EsoDoom.AotBlocks[0x2c540] = function(S)
        -- 0x0002c540 JAL
        S.R1 = 0x2c544
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2c540] = 1

EsoDoom.AotBlocks[0x2c544] = function(S)
        -- 0x0002c544 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c548 LUI
        S.R15 = 0x484000
        -- 0x0002c54c ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c550 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c554 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c558 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c55c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c560 LUI
        S.R18 = 0x488000
        -- 0x0002c564 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c568 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c56c JAL
        S.pc = 0x2c5b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c544] = 11

EsoDoom.AotBlocks[0x2c55c] = function(S)
        -- 0x0002c55c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c560 LUI
        S.R18 = 0x488000
        -- 0x0002c564 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c568 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c56c JAL
        S.pc = 0x2c5b8
        return
end
EsoDoom.AotBlockInsnCounts[0x2c55c] = 5

EsoDoom.AotBlocks[0x2c570] = function(S)
        -- 0x0002c570 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c574 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c578 SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002c57c SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002c580 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c584 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c598 else S.pc = 0x2c588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c570] = 6

EsoDoom.AotBlocks[0x2c588] = function(S)
        -- 0x0002c588 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c58c SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002c590 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c594 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002c598 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c59c BEQ
        if S.R14 == S.R0 then S.pc = 0x2c5b0 else S.pc = 0x2c5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c588] = 6

EsoDoom.AotBlocks[0x2c598] = function(S)
        -- 0x0002c598 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c59c BEQ
        if S.R14 == S.R0 then S.pc = 0x2c5b0 else S.pc = 0x2c5a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c598] = 2

EsoDoom.AotBlocks[0x2c5a0] = function(S)
        -- 0x0002c5a0 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c5a4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5a0] = 1

EsoDoom.AotBlocks[0x2c5b0] = function(S)
        -- 0x0002c5b0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c5b4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c5dc else S.pc = 0x2c5b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5b0] = 2

EsoDoom.AotBlocks[0x2c5b8] = function(S)
        -- 0x0002c5b8 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c5bc SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c5c0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c5c4 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c5c8 ADDI
        S.R11 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002c5cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c5d0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c5d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c570 else S.pc = 0x2c5d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5b8] = 8

EsoDoom.AotBlocks[0x2c5d8] = function(S)
        -- 0x0002c5d8 SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002c5dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c5e0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c5e4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c5e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c5ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5d8] = 6

EsoDoom.AotBlocks[0x2c5dc] = function(S)
        -- 0x0002c5dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c5e0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c5e4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c5e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c5ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5dc] = 5

EsoDoom.AotBlocks[0x2c5f0] = function(S)
        -- 0x0002c5f0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002c5f4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002c5f8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002c5fc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c600 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002c604 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002c608 JAL
        S.R1 = 0x2c60c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c5f0] = 7

EsoDoom.AotBlocks[0x2c60c] = function(S)
        -- 0x0002c60c LUI
        S.R15 = 0x66666000
        -- 0x0002c610 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x0002c614 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002c618 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002c61c LW
        S.R13 = S.mem[(S.R8 + (56))] or 0
        -- 0x0002c620 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002c624 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002c628 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c62c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c630 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002c634 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002c638 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002c63c SLLI
        S.R14 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0002c640 BEQ
        if S.R13 == S.R0 then S.pc = 0x2c650 else S.pc = 0x2c644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c60c] = 14

EsoDoom.AotBlocks[0x2c644] = function(S)
        -- 0x0002c644 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0002c648 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0002c64c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002c650 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c654 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0002c658 LW
        S.R9 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002c65c JAL
        S.R1 = 0x2c660
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c644] = 7

EsoDoom.AotBlocks[0x2c650] = function(S)
        -- 0x0002c650 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c654 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0002c658 LW
        S.R9 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002c65c JAL
        S.R1 = 0x2c660
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c650] = 4

EsoDoom.AotBlocks[0x2c660] = function(S)
        -- 0x0002c660 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c664 JAL
        S.R1 = 0x2c668
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c660] = 2

EsoDoom.AotBlocks[0x2c668] = function(S)
        -- 0x0002c668 SUB
        S.R11 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0002c66c SLLI
        S.R11 = BitAnd((S.R11 * 262144), 0xFFFFFFFF)
        -- 0x0002c670 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c674 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x0002c678 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002c67c LUI
        S.R12 = 0x400000
        -- 0x0002c680 JAL
        S.R1 = 0x2c684
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2c668] = 7

EsoDoom.AotBlocks[0x2c684] = function(S)
        -- 0x0002c684 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c688 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c68c LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c690 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002c694 LUI
        S.R12 = 0x400000
        -- 0x0002c698 JAL
        S.R1 = 0x2c69c
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c684] = 6

EsoDoom.AotBlocks[0x2c69c] = function(S)
        -- 0x0002c69c LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002c6a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x2c6c0 else S.pc = 0x2c6a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c69c] = 2

EsoDoom.AotBlocks[0x2c6a4] = function(S)
        -- 0x0002c6a4 LW
        S.R8 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c6a8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c6ac LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c6b0 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x0002c6b4 LW
        S.R10 = S.mem[(S.R8 + (12))] or 0
        -- 0x0002c6b8 JAL
        S.R1 = 0x2c6bc
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6a4] = 6

EsoDoom.AotBlocks[0x2c6bc] = function(S)
        -- 0x0002c6bc SW
        S.mem[(S.R8 + (32))] = S.R10
        -- 0x0002c6c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c6c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c6c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c6cc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c6d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c6d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6bc] = 7

EsoDoom.AotBlocks[0x2c6c0] = function(S)
        -- 0x0002c6c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c6c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c6c8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c6cc LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c6d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c6d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6c0] = 6

EsoDoom.AotBlocks[0x2c6d8] = function(S)
        -- 0x0002c6d8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002c6dc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002c6e0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0002c6e4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0002c6e8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0002c6ec ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c6f0 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0002c6f4 JAL
        S.R1 = 0x2c6f8
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6d8] = 8

EsoDoom.AotBlocks[0x2c6f8] = function(S)
        -- 0x0002c6f8 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c6fc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c700 LW
        S.R18 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002c704 JAL
        S.R1 = 0x2c708
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c6f8] = 4

EsoDoom.AotBlocks[0x2c708] = function(S)
        -- 0x0002c708 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c70c JAL
        S.R1 = 0x2c710
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c708] = 2

EsoDoom.AotBlocks[0x2c710] = function(S)
        -- 0x0002c710 SUB
        S.R11 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x0002c714 SLLI
        S.R11 = BitAnd((S.R11 * 262144), 0xFFFFFFFF)
        -- 0x0002c718 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c71c ADD
        S.R18 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0002c720 LUI
        S.R12 = 0x400000
        -- 0x0002c724 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002c728 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0002c72c JAL
        S.R1 = 0x2c730
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2c710] = 8

EsoDoom.AotBlocks[0x2c730] = function(S)
        -- 0x0002c730 LUI
        S.R15 = 0x66666000
        -- 0x0002c734 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x0002c738 MULH
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002c73c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0002c740 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c744 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c748 LUI
        S.R12 = 0x400000
        -- 0x0002c74c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002c750 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0002c754 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0002c758 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002c75c SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c760 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c764 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002c768 SUB
        S.R14 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002c76c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0002c770 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002c774 JAL
        S.R1 = 0x2c778
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c730] = 18

EsoDoom.AotBlocks[0x2c778] = function(S)
        -- 0x0002c778 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002c77c BEQ
        if S.R15 == S.R0 then S.pc = 0x2c7cc else S.pc = 0x2c780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c778] = 2

EsoDoom.AotBlocks[0x2c780] = function(S)
        -- 0x0002c780 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c784 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c788 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002c78c LW
        S.R11 = S.mem[(S.R14 + (16))] or 0
        -- 0x0002c790 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c794 JAL
        S.R1 = 0x2c798
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x2c780] = 6

EsoDoom.AotBlocks[0x2c798] = function(S)
        -- 0x0002c798 LW
        S.R14 = S.mem[(S.R9 + (0))] or 0
        -- 0x0002c79c LUI
        S.R12 = 0x80000000
        -- 0x0002c7a0 LW
        S.R15 = S.mem[(S.R14 + (32))] or 0
        -- 0x0002c7a4 SUB
        S.R13 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002c7a8 BGEU
        if S.R12 >= S.R13 then S.pc = 0x2c7e8 else S.pc = 0x2c7ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c798] = 5

EsoDoom.AotBlocks[0x2c7ac] = function(S)
        -- 0x0002c7ac LUI
        S.R12 = 0xfcccd000
        -- 0x0002c7b0 ADDI
        S.R12 = BitAnd((S.R12 + (-819)), 0xFFFFFFFF)
        -- 0x0002c7b4 BLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x2c804 else S.pc = 0x2c7b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7ac] = 3

EsoDoom.AotBlocks[0x2c7b8] = function(S)
        -- 0x0002c7b8 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0002c7bc LW
        S.R13 = S.mem[(S.R14 + (104))] or 0
        -- 0x0002c7c0 SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x0002c7c4 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x0002c7c8 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x0002c7cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c7d0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c7d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c7d8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c7dc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c7e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c7e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7b8] = 12

EsoDoom.AotBlocks[0x2c7bc] = function(S)
        -- 0x0002c7bc LW
        S.R13 = S.mem[(S.R14 + (104))] or 0
        -- 0x0002c7c0 SW
        S.mem[(S.R14 + (32))] = S.R15
        -- 0x0002c7c4 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x80), 0xFFFFFFFF)
        -- 0x0002c7c8 SW
        S.mem[(S.R14 + (104))] = S.R15
        -- 0x0002c7cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c7d0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c7d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c7d8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c7dc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c7e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c7e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7bc] = 11

EsoDoom.AotBlocks[0x2c7cc] = function(S)
        -- 0x0002c7cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002c7d0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002c7d4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002c7d8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002c7dc LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c7e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002c7e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7cc] = 7

EsoDoom.AotBlocks[0x2c7e8] = function(S)
        -- 0x0002c7e8 LUI
        S.R12 = 0x3333000
        -- 0x0002c7ec ADDI
        S.R12 = BitAnd((S.R12 + (819)), 0xFFFFFFFF)
        -- 0x0002c7f0 BGEU
        if S.R12 >= S.R13 then S.pc = 0x2c7b8 else S.pc = 0x2c7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7e8] = 3

EsoDoom.AotBlocks[0x2c7f4] = function(S)
        -- 0x0002c7f4 LUI
        S.R15 = 0xfcf3d000
        -- 0x0002c7f8 ADDI
        S.R15 = BitAnd((S.R15 + (-195)), 0xFFFFFFFF)
        -- 0x0002c7fc ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c800 JAL
        S.pc = 0x2c7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c7f4] = 4

EsoDoom.AotBlocks[0x2c804] = function(S)
        -- 0x0002c804 LUI
        S.R15 = 0x30c3000
        -- 0x0002c808 ADDI
        S.R15 = BitAnd((S.R15 + (195)), 0xFFFFFFFF)
        -- 0x0002c80c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c810 JAL
        S.pc = 0x2c7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x2c804] = 4

EsoDoom.AotBlocks[0x2c814] = function(S)
        -- 0x0002c814 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c818 LUI
        S.R15 = 0x484000
        -- 0x0002c81c ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c820 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c824 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c828 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c82c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c830 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c834 ADDI
        S.R11 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0002c838 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c83c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c840 LW
        S.R14 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c844 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0002c848 SW
        S.mem[(S.R15 + (164))] = S.R14
        -- 0x0002c84c LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c850 JAL
        S.pc = 0x2b50c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c814] = 16

EsoDoom.AotBlocks[0x2c854] = function(S)
        -- 0x0002c854 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c858 LUI
        S.R15 = 0x484000
        -- 0x0002c85c ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002c860 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002c864 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c868 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002c86c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002c870 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c874 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0002c878 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c87c ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c880 LW
        S.R14 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c884 ADDI
        S.R14 = BitAnd((S.R14 + (-40)), 0xFFFFFFFF)
        -- 0x0002c888 SW
        S.mem[(S.R15 + (164))] = S.R14
        -- 0x0002c88c LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c890 JAL
        S.pc = 0x2b50c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c854] = 16

EsoDoom.AotBlocks[0x2c894] = function(S)
        -- 0x0002c894 LW
        S.R12 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002c898 LUI
        S.R14 = 0x484000
        -- 0x0002c89c ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002c8a0 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c8a4 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c8a8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002c8ac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c8b0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c8b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002c8b8 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c8bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c8c0 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002c8c4 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c8c8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002c8cc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0002c8d0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002c8d4 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c8d8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002c8dc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002c8e0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c8e4 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002c8e8 LW
        S.R9 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002c8ec ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c8f0 JAL
        S.R1 = 0x2c8f4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2c894] = 24

EsoDoom.AotBlocks[0x2c8f4] = function(S)
        -- 0x0002c8f4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x0002c8f8 LUI
        S.R18 = 0x488000
        -- 0x0002c8fc ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0002c900 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002c904 JAL
        S.pc = 0x2c950
        return
end
EsoDoom.AotBlockInsnCounts[0x2c8f4] = 5

EsoDoom.AotBlocks[0x2c908] = function(S)
        -- 0x0002c908 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002c90c LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002c910 SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002c914 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002c918 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c91c BEQ
        if S.R13 == S.R0 then S.pc = 0x2c930 else S.pc = 0x2c920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c908] = 6

EsoDoom.AotBlocks[0x2c920] = function(S)
        -- 0x0002c920 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002c924 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002c928 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002c92c SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002c930 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c934 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c948 else S.pc = 0x2c938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c920] = 6

EsoDoom.AotBlocks[0x2c930] = function(S)
        -- 0x0002c930 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002c934 BEQ
        if S.R14 == S.R0 then S.pc = 0x2c948 else S.pc = 0x2c938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c930] = 2

EsoDoom.AotBlocks[0x2c938] = function(S)
        -- 0x0002c938 JALR
        do local t = S.R14 + (0); S.R1 = 0x2c93c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c938] = 1

EsoDoom.AotBlocks[0x2c948] = function(S)
        -- 0x0002c948 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002c94c BNE
        if S.R12 ~= S.R0 then S.pc = 0x2c974 else S.pc = 0x2c950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c948] = 2

EsoDoom.AotBlocks[0x2c950] = function(S)
        -- 0x0002c950 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c954 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002c958 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c95c ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002c960 ADDI
        S.R11 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002c964 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002c968 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002c96c BNE
        if S.R13 ~= S.R0 then S.pc = 0x2c908 else S.pc = 0x2c970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2c950] = 8

EsoDoom.AotBlocks[0x2c970] = function(S)
        -- 0x0002c970 SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002c974 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c978 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c97c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c980 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002c984 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c988 ADDI
        S.R11 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0002c98c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c990 JAL
        S.pc = 0x2b50c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c970] = 9

EsoDoom.AotBlocks[0x2c974] = function(S)
        -- 0x0002c974 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002c978 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002c97c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002c980 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0002c984 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002c988 ADDI
        S.R11 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0002c98c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002c990 JAL
        S.pc = 0x2b50c
        return
end
EsoDoom.AotBlockInsnCounts[0x2c974] = 8

EsoDoom.AotBlocks[0x2c994] = function(S)
        -- 0x0002c994 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002c998 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002c99c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002c9a0 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002c9a4 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002c9a8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002c9ac SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002c9b0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002c9b4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002c9b8 JAL
        S.R1 = 0x2c9bc
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2c994] = 10

EsoDoom.AotBlocks[0x2c9bc] = function(S)
        -- 0x0002c9bc LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002c9c0 LUI
        S.R14 = 0x484000
        -- 0x0002c9c4 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002c9c8 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002c9cc ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c9d0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002c9d4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002c9d8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002c9dc ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002c9e0 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002c9e4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002c9e8 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002c9ec LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002c9f0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002c9f4 LUI
        S.R18 = 0x488000
        -- 0x0002c9f8 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002c9fc SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002ca00 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002ca04 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002ca08 ADDI
        S.R9 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002ca0c JAL
        S.pc = 0x2ca58
        return
end
EsoDoom.AotBlockInsnCounts[0x2c9bc] = 21

EsoDoom.AotBlocks[0x2ca10] = function(S)
        -- 0x0002ca10 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002ca14 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002ca18 SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002ca1c SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002ca20 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ca24 BEQ
        if S.R13 == S.R0 then S.pc = 0x2ca38 else S.pc = 0x2ca28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca10] = 6

EsoDoom.AotBlocks[0x2ca28] = function(S)
        -- 0x0002ca28 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002ca2c SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002ca30 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ca34 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002ca38 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002ca3c BEQ
        if S.R14 == S.R0 then S.pc = 0x2ca50 else S.pc = 0x2ca40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca28] = 6

EsoDoom.AotBlocks[0x2ca38] = function(S)
        -- 0x0002ca38 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002ca3c BEQ
        if S.R14 == S.R0 then S.pc = 0x2ca50 else S.pc = 0x2ca40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca38] = 2

EsoDoom.AotBlocks[0x2ca40] = function(S)
        -- 0x0002ca40 JALR
        do local t = S.R14 + (0); S.R1 = 0x2ca44; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca40] = 1

EsoDoom.AotBlocks[0x2ca50] = function(S)
        -- 0x0002ca50 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002ca54 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2ca7c else S.pc = 0x2ca58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca50] = 2

EsoDoom.AotBlocks[0x2ca58] = function(S)
        -- 0x0002ca58 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002ca5c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002ca60 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002ca64 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002ca68 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ca6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ca70 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ca74 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2ca10 else S.pc = 0x2ca78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca58] = 8

EsoDoom.AotBlocks[0x2ca78] = function(S)
        -- 0x0002ca78 SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002ca7c LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002ca80 LUI
        S.R12 = 0x4000000
        -- 0x0002ca84 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002ca88 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ca8c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ca90 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ca94 JAL
        S.R1 = 0x2ca98
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca78] = 8

EsoDoom.AotBlocks[0x2ca7c] = function(S)
        -- 0x0002ca7c LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002ca80 LUI
        S.R12 = 0x4000000
        -- 0x0002ca84 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002ca88 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ca8c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ca90 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ca94 JAL
        S.R1 = 0x2ca98
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca7c] = 7

EsoDoom.AotBlocks[0x2ca98] = function(S)
        -- 0x0002ca98 LW
        S.R14 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002ca9c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002caa0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cb38 else S.pc = 0x2caa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ca98] = 3

EsoDoom.AotBlocks[0x2caa4] = function(S)
        -- 0x0002caa4 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002caa8 LW
        S.R8 = S.mem[(S.R8 + (208))] or 0
        -- 0x0002caac JAL
        S.R1 = 0x2cab0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2caa4] = 3

EsoDoom.AotBlocks[0x2cab0] = function(S)
        -- 0x0002cab0 LUI
        S.R15 = 0x55555000
        -- 0x0002cab4 ADDI
        S.R15 = BitAnd((S.R15 + (1366)), 0xFFFFFFFF)
        -- 0x0002cab8 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002cabc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002cac0 LW
        S.R11 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cac4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002cac8 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002cacc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cad0 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002cad4 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002cad8 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002cadc ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002cae0 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2cb0c else S.pc = 0x2cae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cab0] = 13

EsoDoom.AotBlocks[0x2cae4] = function(S)
        -- 0x0002cae4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002cae8 LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002caec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002caf0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002caf4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002caf8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cafc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cb00 LUI
        S.R12 = 0x8000000
        -- 0x0002cb04 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002cb08 JAL
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2cae4] = 10

EsoDoom.AotBlocks[0x2cb0c] = function(S)
        -- 0x0002cb0c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002cb10 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002cb14 JAL
        S.R1 = 0x2cb18
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb0c] = 3

EsoDoom.AotBlocks[0x2cb18] = function(S)
        -- 0x0002cb18 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cb1c JAL
        S.R1 = 0x2cb20
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb18] = 2

EsoDoom.AotBlocks[0x2cb20] = function(S)
        -- 0x0002cb20 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002cb24 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002cb28 SLLI
        S.R8 = BitAnd((S.R8 * 262144), 0xFFFFFFFF)
        -- 0x0002cb2c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002cb30 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0002cb34 JAL
        S.pc = 0x2cae4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb20] = 6

EsoDoom.AotBlocks[0x2cb38] = function(S)
        -- 0x0002cb38 LUI
        S.R12 = 0x4000000
        -- 0x0002cb3c ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002cb40 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cb44 JAL
        S.R1 = 0x2cb48
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb38] = 4

EsoDoom.AotBlocks[0x2cb48] = function(S)
        -- 0x0002cb48 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cb4c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cb50 LUI
        S.R12 = 0x4000000
        -- 0x0002cb54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2caa4 else S.pc = 0x2cb58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb48] = 4

EsoDoom.AotBlocks[0x2cb58] = function(S)
        -- 0x0002cb58 SUB
        S.R11 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002cb5c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cb60 JAL
        S.R1 = 0x2cb64
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb58] = 3

EsoDoom.AotBlocks[0x2cb64] = function(S)
        -- 0x0002cb64 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cb68 JAL
        S.pc = 0x2caa4
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb64] = 2

EsoDoom.AotBlocks[0x2cb6c] = function(S)
        -- 0x0002cb6c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002cb70 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002cb74 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cb78 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002cb7c ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002cb80 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002cb84 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002cb88 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002cb8c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002cb90 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002cb94 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002cb98 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002cb9c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002cba0 JAL
        S.R1 = 0x2cba4
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2cb6c] = 14

EsoDoom.AotBlocks[0x2cba4] = function(S)
        -- 0x0002cba4 LW
        S.R12 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002cba8 LUI
        S.R14 = 0x484000
        -- 0x0002cbac ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002cbb0 SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002cbb4 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cbb8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002cbbc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cbc0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002cbc4 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cbc8 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cbcc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cbd0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002cbd4 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002cbd8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002cbdc LUI
        S.R18 = 0x488000
        -- 0x0002cbe0 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0002cbe4 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002cbe8 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002cbec ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002cbf0 JAL
        S.pc = 0x2cc3c
        return
end
EsoDoom.AotBlockInsnCounts[0x2cba4] = 20

EsoDoom.AotBlocks[0x2cbf4] = function(S)
        -- 0x0002cbf4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002cbf8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002cbfc SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002cc00 SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002cc04 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002cc08 BEQ
        if S.R13 == S.R0 then S.pc = 0x2cc1c else S.pc = 0x2cc0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cbf4] = 6

EsoDoom.AotBlocks[0x2cc0c] = function(S)
        -- 0x0002cc0c LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002cc10 SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002cc14 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002cc18 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002cc1c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cc20 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cc34 else S.pc = 0x2cc24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc0c] = 6

EsoDoom.AotBlocks[0x2cc1c] = function(S)
        -- 0x0002cc1c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002cc20 BEQ
        if S.R14 == S.R0 then S.pc = 0x2cc34 else S.pc = 0x2cc24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc1c] = 2

EsoDoom.AotBlocks[0x2cc24] = function(S)
        -- 0x0002cc24 JALR
        do local t = S.R14 + (0); S.R1 = 0x2cc28; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc24] = 1

EsoDoom.AotBlocks[0x2cc34] = function(S)
        -- 0x0002cc34 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002cc38 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2cc60 else S.pc = 0x2cc3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc34] = 2

EsoDoom.AotBlocks[0x2cc3c] = function(S)
        -- 0x0002cc3c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cc40 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002cc44 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cc48 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002cc4c ADDI
        S.R11 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002cc50 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cc54 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002cc58 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2cbf4 else S.pc = 0x2cc5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc3c] = 8

EsoDoom.AotBlocks[0x2cc5c] = function(S)
        -- 0x0002cc5c SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002cc60 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cc64 LUI
        S.R12 = 0x4000000
        -- 0x0002cc68 LW
        S.R18 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cc6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cc70 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002cc74 JAL
        S.R1 = 0x2cc78
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc5c] = 7

EsoDoom.AotBlocks[0x2cc60] = function(S)
        -- 0x0002cc60 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cc64 LUI
        S.R12 = 0x4000000
        -- 0x0002cc68 LW
        S.R18 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002cc6c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cc70 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002cc74 JAL
        S.R1 = 0x2cc78
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc60] = 6

EsoDoom.AotBlocks[0x2cc78] = function(S)
        -- 0x0002cc78 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cc7c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cc80 BEQ
        if S.R15 == S.R0 then S.pc = 0x2cd20 else S.pc = 0x2cc84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc78] = 3

EsoDoom.AotBlocks[0x2cc84] = function(S)
        -- 0x0002cc84 LUI
        S.R19 = 0x55555000
        -- 0x0002cc88 ADDI
        S.R19 = BitAnd((S.R19 + (1366)), 0xFFFFFFFF)
        -- 0x0002cc8c ADDI
        S.R21 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0002cc90 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cc94 JAL
        S.R1 = 0x2cc98
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc84] = 5

EsoDoom.AotBlocks[0x2cc90] = function(S)
        -- 0x0002cc90 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002cc94 JAL
        S.R1 = 0x2cc98
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc90] = 2

EsoDoom.AotBlocks[0x2cc98] = function(S)
        -- 0x0002cc98 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cc9c LW
        S.R23 = S.mem[(S.R22 + (32))] or 0
        -- 0x0002cca0 JAL
        S.R1 = 0x2cca4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cc98] = 3

EsoDoom.AotBlocks[0x2cca4] = function(S)
        -- 0x0002cca4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cca8 JAL
        S.R1 = 0x2ccac
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cca4] = 2

EsoDoom.AotBlocks[0x2ccac] = function(S)
        -- 0x0002ccac MULH
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002ccb0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x0002ccb4 SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0002ccb8 LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002ccbc SLLI
        S.R18 = BitAnd((S.R18 * 262144), 0xFFFFFFFF)
        -- 0x0002ccc0 ADD
        S.R11 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x0002ccc4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0002ccc8 LUI
        S.R12 = 0x8000000
        -- 0x0002cccc ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x0002ccd0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002ccd4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002ccd8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002ccdc SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x0002cce0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0002cce4 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0002cce8 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0002ccec JAL
        S.R1 = 0x2ccf0
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2ccac] = 17

EsoDoom.AotBlocks[0x2ccf0] = function(S)
        -- 0x0002ccf0 BNE
        if S.R21 ~= S.R0 then S.pc = 0x2cc90 else S.pc = 0x2ccf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ccf0] = 1

EsoDoom.AotBlocks[0x2ccf4] = function(S)
        -- 0x0002ccf4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002ccf8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002ccfc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cd00 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002cd04 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002cd08 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002cd0c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002cd10 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002cd14 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002cd18 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002cd1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ccf4] = 11

EsoDoom.AotBlocks[0x2cd20] = function(S)
        -- 0x0002cd20 LUI
        S.R21 = 0x4000000
        -- 0x0002cd24 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002cd28 ADD
        S.R11 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0002cd2c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cd30 JAL
        S.R1 = 0x2cd34
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd20] = 5

EsoDoom.AotBlocks[0x2cd34] = function(S)
        -- 0x0002cd34 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cd38 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cd3c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2cc84 else S.pc = 0x2cd40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd34] = 3

EsoDoom.AotBlocks[0x2cd40] = function(S)
        -- 0x0002cd40 SUB
        S.R11 = BitAnd((S.R18 - S.R21), 0xFFFFFFFF)
        -- 0x0002cd44 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0002cd48 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002cd4c JAL
        S.R1 = 0x2cd50
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd40] = 4

EsoDoom.AotBlocks[0x2cd50] = function(S)
        -- 0x0002cd50 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cd54 JAL
        S.pc = 0x2cc84
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd50] = 2

EsoDoom.AotBlocks[0x2cd58] = function(S)
        -- 0x0002cd58 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002cd5c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002cd60 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cd64 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002cd68 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002cd6c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002cd70 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002cd74 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002cd78 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002cd7c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002cd80 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002cd84 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002cd88 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002cd8c JAL
        S.R1 = 0x2cd90
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd58] = 14

EsoDoom.AotBlocks[0x2cd90] = function(S)
        -- 0x0002cd90 LW
        S.R12 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002cd94 LUI
        S.R14 = 0x484000
        -- 0x0002cd98 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x0002cd9c SLLI
        S.R13 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0002cda0 ADD
        S.R15 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cda4 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002cda8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002cdac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002cdb0 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x0002cdb4 SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002cdb8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cdbc ADD
        S.R15 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x0002cdc0 LW
        S.R11 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002cdc4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002cdc8 LUI
        S.R9 = 0x488000
        -- 0x0002cdcc ADDI
        S.R11 = BitAnd((S.R11 + (-2)), 0xFFFFFFFF)
        -- 0x0002cdd0 SW
        S.mem[(S.R15 + (164))] = S.R11
        -- 0x0002cdd4 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002cdd8 ADDI
        S.R9 = BitAnd((S.R9 + (-1456)), 0xFFFFFFFF)
        -- 0x0002cddc ADDI
        S.R8 = BitAnd((S.R19 + (268)), 0xFFFFFFFF)
        -- 0x0002cde0 JAL
        S.pc = 0x2ce2c
        return
end
EsoDoom.AotBlockInsnCounts[0x2cd90] = 21

EsoDoom.AotBlocks[0x2cdd4] = function(S)
        -- 0x0002cdd4 LW
        S.R13 = S.mem[(S.R14 + (20))] or 0
        -- 0x0002cdd8 ADDI
        S.R9 = BitAnd((S.R9 + (-1456)), 0xFFFFFFFF)
        -- 0x0002cddc ADDI
        S.R8 = BitAnd((S.R19 + (268)), 0xFFFFFFFF)
        -- 0x0002cde0 JAL
        S.pc = 0x2ce2c
        return
end
EsoDoom.AotBlockInsnCounts[0x2cdd4] = 4

EsoDoom.AotBlocks[0x2cde4] = function(S)
        -- 0x0002cde4 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002cde8 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002cdec SW
        S.mem[(S.R19 + (268))] = S.R15
        -- 0x0002cdf0 SW
        S.mem[(S.R19 + (272))] = S.R12
        -- 0x0002cdf4 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002cdf8 BEQ
        if S.R13 == S.R0 then S.pc = 0x2ce0c else S.pc = 0x2cdfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cde4] = 6

EsoDoom.AotBlocks[0x2cdfc] = function(S)
        -- 0x0002cdfc LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002ce00 SW
        S.mem[(S.R19 + (276))] = S.R16
        -- 0x0002ce04 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002ce08 SW
        S.mem[(S.R19 + (280))] = S.R13
        -- 0x0002ce0c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002ce10 BEQ
        if S.R14 == S.R0 then S.pc = 0x2ce24 else S.pc = 0x2ce14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cdfc] = 6

EsoDoom.AotBlocks[0x2ce0c] = function(S)
        -- 0x0002ce0c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002ce10 BEQ
        if S.R14 == S.R0 then S.pc = 0x2ce24 else S.pc = 0x2ce14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce0c] = 2

EsoDoom.AotBlocks[0x2ce14] = function(S)
        -- 0x0002ce14 JALR
        do local t = S.R14 + (0); S.R1 = 0x2ce18; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce14] = 1

EsoDoom.AotBlocks[0x2ce24] = function(S)
        -- 0x0002ce24 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002ce28 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2ce50 else S.pc = 0x2ce2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce24] = 2

EsoDoom.AotBlocks[0x2ce2c] = function(S)
        -- 0x0002ce2c SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002ce30 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002ce34 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002ce38 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002ce3c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ce40 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0002ce44 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002ce48 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2cde4 else S.pc = 0x2ce4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce2c] = 8

EsoDoom.AotBlocks[0x2ce4c] = function(S)
        -- 0x0002ce4c SW
        S.mem[(S.R19 + (268))] = S.R0
        -- 0x0002ce50 LW
        S.R8 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002ce54 LUI
        S.R12 = 0x4000000
        -- 0x0002ce58 LW
        S.R9 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002ce5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ce60 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ce64 JAL
        S.R1 = 0x2ce68
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce4c] = 7

EsoDoom.AotBlocks[0x2ce50] = function(S)
        -- 0x0002ce50 LW
        S.R8 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002ce54 LUI
        S.R12 = 0x4000000
        -- 0x0002ce58 LW
        S.R9 = S.mem[(S.R8 + (32))] or 0
        -- 0x0002ce5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002ce60 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002ce64 JAL
        S.R1 = 0x2ce68
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce50] = 6

EsoDoom.AotBlocks[0x2ce68] = function(S)
        -- 0x0002ce68 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002ce6c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002ce70 BEQ
        if S.R15 == S.R0 then S.pc = 0x2cf30 else S.pc = 0x2ce74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce68] = 3

EsoDoom.AotBlocks[0x2ce74] = function(S)
        -- 0x0002ce74 LUI
        S.R20 = 0x55555000
        -- 0x0002ce78 ADDI
        S.R20 = BitAnd((S.R20 + (1366)), 0xFFFFFFFF)
        -- 0x0002ce7c ADDI
        S.R22 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0002ce80 JAL
        S.R1 = 0x2ce84
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce74] = 4

EsoDoom.AotBlocks[0x2ce80] = function(S)
        -- 0x0002ce80 JAL
        S.R1 = 0x2ce84
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce80] = 1

EsoDoom.AotBlocks[0x2ce84] = function(S)
        -- 0x0002ce84 LW
        S.R15 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002ce88 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ce8c ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0002ce90 LW
        S.R23 = S.mem[(S.R15 + (32))] or 0
        -- 0x0002ce94 JAL
        S.R1 = 0x2ce98
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce84] = 5

EsoDoom.AotBlocks[0x2ce98] = function(S)
        -- 0x0002ce98 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ce9c JAL
        S.R1 = 0x2cea0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2ce98] = 2

EsoDoom.AotBlocks[0x2cea0] = function(S)
        -- 0x0002cea0 SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x0002cea4 SLLI
        S.R18 = BitAnd((S.R18 * 524288), 0xFFFFFFFF)
        -- 0x0002cea8 ADD
        S.R18 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x0002ceac LW
        S.R23 = S.mem[(S.R19 + (0))] or 0
        -- 0x0002ceb0 JAL
        S.R1 = 0x2ceb4
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2cea0] = 5

EsoDoom.AotBlocks[0x2ceb4] = function(S)
        -- 0x0002ceb4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002ceb8 JAL
        S.R1 = 0x2cebc
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2ceb4] = 2

EsoDoom.AotBlocks[0x2cebc] = function(S)
        -- 0x0002cebc MULH
        do local a = S.R8; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002cec0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0002cec4 LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002cec8 SUB
        S.R9 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x0002cecc SLLI
        S.R9 = BitAnd((S.R9 * 32), 0xFFFFFFFF)
        -- 0x0002ced0 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0002ced4 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0002ced8 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x0002cedc LUI
        S.R12 = 0x8000000
        -- 0x0002cee0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002cee4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002cee8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002ceec SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x0002cef0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0002cef4 SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0002cef8 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0002cefc JAL
        S.R1 = 0x2cf00
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2cebc] = 17

EsoDoom.AotBlocks[0x2cf00] = function(S)
        -- 0x0002cf00 BNE
        if S.R22 ~= S.R0 then S.pc = 0x2ce80 else S.pc = 0x2cf04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf00] = 1

EsoDoom.AotBlocks[0x2cf04] = function(S)
        -- 0x0002cf04 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002cf08 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002cf0c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cf10 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002cf14 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002cf18 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002cf1c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002cf20 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002cf24 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002cf28 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002cf2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf04] = 11

EsoDoom.AotBlocks[0x2cf30] = function(S)
        -- 0x0002cf30 LUI
        S.R20 = 0x4000000
        -- 0x0002cf34 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002cf38 ADD
        S.R11 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x0002cf3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cf40 JAL
        S.R1 = 0x2cf44
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf30] = 5

EsoDoom.AotBlocks[0x2cf44] = function(S)
        -- 0x0002cf44 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002cf48 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cf4c BNE
        if S.R15 ~= S.R0 then S.pc = 0x2ce74 else S.pc = 0x2cf50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf44] = 3

EsoDoom.AotBlocks[0x2cf50] = function(S)
        -- 0x0002cf50 SUB
        S.R11 = BitAnd((S.R9 - S.R20), 0xFFFFFFFF)
        -- 0x0002cf54 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0002cf58 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002cf5c JAL
        S.R1 = 0x2cf60
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf50] = 4

EsoDoom.AotBlocks[0x2cf60] = function(S)
        -- 0x0002cf60 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002cf64 JAL
        S.pc = 0x2ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf60] = 2

EsoDoom.AotBlocks[0x2cf68] = function(S)
        -- 0x0002cf68 LW
        S.R14 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002cf6c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002cf70 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002cf74 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0002cf78 LUI
        S.R9 = 0x484000
        -- 0x0002cf7c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002cf80 ADDI
        S.R9 = BitAnd((S.R9 + (588)), 0xFFFFFFFF)
        -- 0x0002cf84 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002cf88 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002cf8c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002cf90 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002cf94 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cf98 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0002cf9c LW
        S.R15 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002cfa0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2cfb4 else S.pc = 0x2cfa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cf68] = 15

EsoDoom.AotBlocks[0x2cfa4] = function(S)
        -- 0x0002cfa4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002cfa8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002cfac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002cfb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2cfa4] = 4

EsoDoom.AotBlocks[0x2cfb4] = function(S)
        -- 0x0002cfb4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002cfb8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002cfbc LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x0002cfc0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002cfc4 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0002cfc8 ADDI
        S.R11 = BitAnd((S.R0 + (155)), 0xFFFFFFFF)
        -- 0x0002cfcc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002cfd0 JAL
        S.R1 = 0x2cfd4
        S.pc = 0x29bac
        return
end
EsoDoom.AotBlockInsnCounts[0x2cfb4] = 8

EsoDoom.AotBlocks[0x2cfd4] = function(S)
        -- 0x0002cfd4 LW
        S.R13 = S.mem[(S.R8 + (120))] or 0
        -- 0x0002cfd8 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002cfdc ADD
        S.R15 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002cfe0 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0002cfe4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x0002cfe8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0002cfec ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002cff0 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002cff4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002cff8 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0002cffc LW
        S.R12 = S.mem[(S.R15 + (164))] or 0
        -- 0x0002d000 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x0002d004 LUI
        S.R14 = 0x488000
        -- 0x0002d008 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0002d00c SW
        S.mem[(S.R15 + (164))] = S.R12
        -- 0x0002d010 LW
        S.R12 = S.mem[(S.R9 + (20))] or 0
        -- 0x0002d014 LW
        S.R13 = S.mem[(S.R18 + (0))] or 0
        -- 0x0002d018 LUI
        S.R18 = 0x488000
        -- 0x0002d01c SLLI
        S.R15 = BitAnd((S.R12 * 8), 0xFFFFFFFF)
        -- 0x0002d020 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0002d024 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d028 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0002d02c ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0002d030 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0002d034 LUI
        S.R15 = 0xb6db7000
        -- 0x0002d038 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0002d03c ADDI
        S.R15 = BitAnd((S.R15 + (-585)), 0xFFFFFFFF)
        -- 0x0002d040 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0002d044 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002d048 ADDI
        S.R9 = BitAnd((S.R8 + (268)), 0xFFFFFFFF)
        -- 0x0002d04c JAL
        S.pc = 0x2d098
        return
end
EsoDoom.AotBlockInsnCounts[0x2cfd4] = 31

EsoDoom.AotBlocks[0x2d050] = function(S)
        -- 0x0002d050 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002d054 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d058 SW
        S.mem[(S.R8 + (268))] = S.R15
        -- 0x0002d05c SW
        S.mem[(S.R8 + (272))] = S.R12
        -- 0x0002d060 SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d064 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d078 else S.pc = 0x2d068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d050] = 6

EsoDoom.AotBlocks[0x2d068] = function(S)
        -- 0x0002d068 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002d06c SW
        S.mem[(S.R8 + (276))] = S.R16
        -- 0x0002d070 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d074 SW
        S.mem[(S.R8 + (280))] = S.R13
        -- 0x0002d078 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d07c BEQ
        if S.R14 == S.R0 then S.pc = 0x2d090 else S.pc = 0x2d080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d068] = 6

EsoDoom.AotBlocks[0x2d078] = function(S)
        -- 0x0002d078 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d07c BEQ
        if S.R14 == S.R0 then S.pc = 0x2d090 else S.pc = 0x2d080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d078] = 2

EsoDoom.AotBlocks[0x2d080] = function(S)
        -- 0x0002d080 JALR
        do local t = S.R14 + (0); S.R1 = 0x2d084; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d080] = 1

EsoDoom.AotBlocks[0x2d090] = function(S)
        -- 0x0002d090 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d094 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2d0bc else S.pc = 0x2d098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d090] = 2

EsoDoom.AotBlocks[0x2d098] = function(S)
        -- 0x0002d098 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002d09c SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002d0a0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d0a4 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002d0a8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d0ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d0b0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d0b4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2d050 else S.pc = 0x2d0b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d098] = 8

EsoDoom.AotBlocks[0x2d0b8] = function(S)
        -- 0x0002d0b8 SW
        S.mem[(S.R8 + (268))] = S.R0
        -- 0x0002d0bc LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d0c0 LUI
        S.R12 = 0x4000000
        -- 0x0002d0c4 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d0c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d0cc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d0d0 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d0d4 JAL
        S.R1 = 0x2d0d8
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2d0b8] = 8

EsoDoom.AotBlocks[0x2d0bc] = function(S)
        -- 0x0002d0bc LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d0c0 LUI
        S.R12 = 0x4000000
        -- 0x0002d0c4 LW
        S.R15 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d0c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d0cc ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d0d0 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d0d4 JAL
        S.R1 = 0x2d0d8
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2d0bc] = 7

EsoDoom.AotBlocks[0x2d0d8] = function(S)
        -- 0x0002d0d8 LW
        S.R14 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d0dc SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d0e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d178 else S.pc = 0x2d0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d0d8] = 3

EsoDoom.AotBlocks[0x2d0e4] = function(S)
        -- 0x0002d0e4 LW
        S.R9 = S.mem[(S.R8 + (0))] or 0
        -- 0x0002d0e8 LW
        S.R8 = S.mem[(S.R8 + (208))] or 0
        -- 0x0002d0ec JAL
        S.R1 = 0x2d0f0
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2d0e4] = 3

EsoDoom.AotBlocks[0x2d0f0] = function(S)
        -- 0x0002d0f0 LUI
        S.R15 = 0x55555000
        -- 0x0002d0f4 ADDI
        S.R15 = BitAnd((S.R15 + (1366)), 0xFFFFFFFF)
        -- 0x0002d0f8 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0002d0fc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0002d100 LW
        S.R11 = S.mem[(S.R9 + (32))] or 0
        -- 0x0002d104 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0002d108 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0002d10c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0002d110 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0002d114 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002d118 SLLI
        S.R14 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0002d11c ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0002d120 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2d14c else S.pc = 0x2d124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d0f0] = 13

EsoDoom.AotBlocks[0x2d124] = function(S)
        -- 0x0002d124 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d128 LW
        S.R13 = S.mem[(S.R3 + (-292))] or 0
        -- 0x0002d12c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d130 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d134 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d138 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d13c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d140 LUI
        S.R12 = 0x8000000
        -- 0x0002d144 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d148 JAL
        S.pc = 0x282e0
        return
end
EsoDoom.AotBlockInsnCounts[0x2d124] = 10

EsoDoom.AotBlocks[0x2d14c] = function(S)
        -- 0x0002d14c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0002d150 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0002d154 JAL
        S.R1 = 0x2d158
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2d14c] = 3

EsoDoom.AotBlocks[0x2d158] = function(S)
        -- 0x0002d158 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d15c JAL
        S.R1 = 0x2d160
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2d158] = 2

EsoDoom.AotBlocks[0x2d160] = function(S)
        -- 0x0002d160 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d164 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0002d168 SLLI
        S.R8 = BitAnd((S.R8 * 262144), 0xFFFFFFFF)
        -- 0x0002d16c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d170 ADD
        S.R11 = BitAnd((S.R11 + S.R8), 0xFFFFFFFF)
        -- 0x0002d174 JAL
        S.pc = 0x2d124
        return
end
EsoDoom.AotBlockInsnCounts[0x2d160] = 6

EsoDoom.AotBlocks[0x2d178] = function(S)
        -- 0x0002d178 LUI
        S.R12 = 0x4000000
        -- 0x0002d17c ADD
        S.R11 = BitAnd((S.R19 + S.R12), 0xFFFFFFFF)
        -- 0x0002d180 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d184 JAL
        S.R1 = 0x2d188
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2d178] = 4

EsoDoom.AotBlocks[0x2d188] = function(S)
        -- 0x0002d188 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d18c SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d190 LUI
        S.R12 = 0x4000000
        -- 0x0002d194 BNE
        if S.R15 ~= S.R0 then S.pc = 0x2d0e4 else S.pc = 0x2d198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d188] = 4

EsoDoom.AotBlocks[0x2d198] = function(S)
        -- 0x0002d198 SUB
        S.R11 = BitAnd((S.R19 - S.R12), 0xFFFFFFFF)
        -- 0x0002d19c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d1a0 JAL
        S.R1 = 0x2d1a4
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2d198] = 3

EsoDoom.AotBlocks[0x2d1a4] = function(S)
        -- 0x0002d1a4 SW
        S.mem[(S.R3 + (-292))] = S.R10
        -- 0x0002d1a8 JAL
        S.pc = 0x2d0e4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1a4] = 2

EsoDoom.AotBlocks[0x2d1ac] = function(S)
        -- 0x0002d1ac SW
        S.mem[(S.R10 + (240))] = S.R0
        -- 0x0002d1b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1ac] = 2

EsoDoom.AotBlocks[0x2d1b4] = function(S)
        -- 0x0002d1b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d1b8 SW
        S.mem[(S.R10 + (240))] = S.R15
        -- 0x0002d1bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1b4] = 3

EsoDoom.AotBlocks[0x2d1c0] = function(S)
        -- 0x0002d1c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0002d1c4 SW
        S.mem[(S.R10 + (240))] = S.R15
        -- 0x0002d1c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1c0] = 3

EsoDoom.AotBlocks[0x2d1cc] = function(S)
        -- 0x0002d1cc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0002d1d0 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0002d1d4 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0002d1d8 LUI
        S.R21 = 0x40000000
        -- 0x0002d1dc LUI
        S.R22 = 0x199a000
        -- 0x0002d1e0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0002d1e4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0002d1e8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0002d1ec SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0002d1f0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0002d1f4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0002d1f8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0002d1fc ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d200 ADDI
        S.R22 = BitAnd((S.R22 + (-1639)), 0xFFFFFFFF)
        -- 0x0002d204 ADDI
        S.R21 = BitAnd((S.R21 + (-24)), 0xFFFFFFFF)
        -- 0x0002d208 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d20c LUI
        S.R23 = 0xe0000000
        -- 0x0002d210 JAL
        S.pc = 0x2d21c
        return
end
EsoDoom.AotBlockInsnCounts[0x2d1cc] = 18

EsoDoom.AotBlocks[0x2d214] = function(S)
        -- 0x0002d214 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x0002d218 BEQ
        if S.R18 == S.R21 then S.pc = 0x2d298 else S.pc = 0x2d21c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d214] = 2

EsoDoom.AotBlocks[0x2d21c] = function(S)
        -- 0x0002d21c LW
        S.R11 = S.mem[(S.R19 + (32))] or 0
        -- 0x0002d220 LW
        S.R10 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002d224 LUI
        S.R12 = 0x4000000
        -- 0x0002d228 ADD
        S.R11 = BitAnd((S.R11 + S.R23), 0xFFFFFFFF)
        -- 0x0002d22c ADD
        S.R11 = BitAnd((S.R11 + S.R18), 0xFFFFFFFF)
        -- 0x0002d230 JAL
        S.R1 = 0x2d234
        S.pc = 0x28200
        return
end
EsoDoom.AotBlockInsnCounts[0x2d21c] = 6

EsoDoom.AotBlocks[0x2d234] = function(S)
        -- 0x0002d234 LW
        S.R15 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d238 BEQ
        if S.R15 == S.R0 then S.pc = 0x2d214 else S.pc = 0x2d23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d234] = 2

EsoDoom.AotBlocks[0x2d23c] = function(S)
        -- 0x0002d23c LW
        S.R14 = S.mem[(S.R15 + (68))] or 0
        -- 0x0002d240 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d244 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d248 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0002d24c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0002d250 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d254 ADDI
        S.R13 = BitAnd((S.R0 + (42)), 0xFFFFFFFF)
        -- 0x0002d258 JAL
        S.R1 = 0x2d25c
        S.pc = 0x29954
        return
end
EsoDoom.AotBlockInsnCounts[0x2d23c] = 8

EsoDoom.AotBlocks[0x2d25c] = function(S)
        -- 0x0002d25c ADDI
        S.R8 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0002d260 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d264 JAL
        S.R1 = 0x2d268
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2d25c] = 3

EsoDoom.AotBlocks[0x2d264] = function(S)
        -- 0x0002d264 JAL
        S.R1 = 0x2d268
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x2d264] = 1

EsoDoom.AotBlocks[0x2d268] = function(S)
        -- 0x0002d268 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x7)
        -- 0x0002d26c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0002d270 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0002d274 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0002d278 BNE
        if S.R8 ~= S.R0 then S.pc = 0x2d264 else S.pc = 0x2d27c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d268] = 5

EsoDoom.AotBlocks[0x2d27c] = function(S)
        -- 0x0002d27c LW
        S.R12 = S.mem[(S.R19 + (120))] or 0
        -- 0x0002d280 LW
        S.R10 = S.mem[(S.R3 + (-396))] or 0
        -- 0x0002d284 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0002d288 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0002d28c ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x0002d290 JAL
        S.R1 = 0x2d294
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x2d27c] = 6

EsoDoom.AotBlocks[0x2d294] = function(S)
        -- 0x0002d294 BNE
        if S.R18 ~= S.R21 then S.pc = 0x2d21c else S.pc = 0x2d298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d294] = 1

EsoDoom.AotBlocks[0x2d298] = function(S)
        -- 0x0002d298 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0002d29c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0002d2a0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0002d2a4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0002d2a8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d2ac LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0002d2b0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0002d2b4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0002d2b8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d2bc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0002d2c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d298] = 11

EsoDoom.AotBlocks[0x2d2c4] = function(S)
        -- 0x0002d2c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2c4] = 1

EsoDoom.AotBlocks[0x2d2c8] = function(S)
        -- 0x0002d2c8 LW
        S.R13 = S.mem[(S.R10 + (120))] or 0
        -- 0x0002d2cc LUI
        S.R15 = 0x484000
        -- 0x0002d2d0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0002d2d4 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0002d2d8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0002d2dc SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0002d2e0 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x0002d2e4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0002d2e8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0002d2ec SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0002d2f0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0002d2f4 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0002d2f8 LUI
        S.R14 = 0x800000
        -- 0x0002d2fc LUI
        S.R18 = 0x488000
        -- 0x0002d300 LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x0002d304 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d308 SW
        S.mem[(S.R10 + (268))] = S.R0
        -- 0x0002d30c SW
        S.mem[(S.R10 + (124))] = S.R12
        -- 0x0002d310 SW
        S.mem[(S.R10 + (264))] = S.R14
        -- 0x0002d314 ADDI
        S.R18 = BitAnd((S.R18 + (-1456)), 0xFFFFFFFF)
        -- 0x0002d318 JAL
        S.pc = 0x2d364
        return
end
EsoDoom.AotBlockInsnCounts[0x2d2c8] = 21

EsoDoom.AotBlocks[0x2d31c] = function(S)
        -- 0x0002d31c LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0002d320 LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x0002d324 SW
        S.mem[(S.R8 + (252))] = S.R15
        -- 0x0002d328 SW
        S.mem[(S.R8 + (256))] = S.R12
        -- 0x0002d32c SLLI
        S.R16 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d330 BEQ
        if S.R13 == S.R0 then S.pc = 0x2d344 else S.pc = 0x2d334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d31c] = 6

EsoDoom.AotBlocks[0x2d334] = function(S)
        -- 0x0002d334 LW
        S.R13 = S.mem[(S.R15 + (24))] or 0
        -- 0x0002d338 SW
        S.mem[(S.R8 + (260))] = S.R16
        -- 0x0002d33c SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0002d340 SW
        S.mem[(S.R8 + (264))] = S.R13
        -- 0x0002d344 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d348 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d35c else S.pc = 0x2d34c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d334] = 6

EsoDoom.AotBlocks[0x2d344] = function(S)
        -- 0x0002d344 LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0002d348 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d35c else S.pc = 0x2d34c end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d344] = 2

EsoDoom.AotBlocks[0x2d34c] = function(S)
        -- 0x0002d34c JALR
        do local t = S.R14 + (0); S.R1 = 0x2d350; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d34c] = 1

EsoDoom.AotBlocks[0x2d35c] = function(S)
        -- 0x0002d35c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0002d360 BNE
        if S.R12 ~= S.R0 then S.pc = 0x2d388 else S.pc = 0x2d364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d35c] = 2

EsoDoom.AotBlocks[0x2d364] = function(S)
        -- 0x0002d364 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x0002d368 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0002d36c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0002d370 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0002d374 ADDI
        S.R11 = BitAnd((S.R8 + (252)), 0xFFFFFFFF)
        -- 0x0002d378 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0002d37c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d380 BNE
        if S.R13 ~= S.R0 then S.pc = 0x2d31c else S.pc = 0x2d384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d364] = 8

EsoDoom.AotBlocks[0x2d384] = function(S)
        -- 0x0002d384 SW
        S.mem[(S.R8 + (252))] = S.R0
        -- 0x0002d388 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d38c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d390 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002d394 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002d398 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d384] = 6

EsoDoom.AotBlocks[0x2d388] = function(S)
        -- 0x0002d388 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d38c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0002d390 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0002d394 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0002d398 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d388] = 5

EsoDoom.AotBlocks[0x2d39c] = function(S)
        -- 0x0002d39c LW
        S.R13 = S.mem[(S.R10 + (252))] or 0
        -- 0x0002d3a0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0002d3a4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0002d3a8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0002d3ac BEQ
        if S.R13 == S.R0 then S.pc = 0x2d3c8 else S.pc = 0x2d3b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d39c] = 5

EsoDoom.AotBlocks[0x2d3b0] = function(S)
        -- 0x0002d3b0 LW
        S.R14 = S.mem[(S.R10 + (256))] or 0
        -- 0x0002d3b4 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002d3b8 BEQ
        if S.R14 == S.R12 then S.pc = 0x2d3c8 else S.pc = 0x2d3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3b0] = 3

EsoDoom.AotBlocks[0x2d3bc] = function(S)
        -- 0x0002d3bc ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d3c0 SW
        S.mem[(S.R10 + (256))] = S.R14
        -- 0x0002d3c4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d404 else S.pc = 0x2d3c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3bc] = 3

EsoDoom.AotBlocks[0x2d3c8] = function(S)
        -- 0x0002d3c8 LW
        S.R13 = S.mem[(S.R15 + (268))] or 0
        -- 0x0002d3cc BEQ
        if S.R13 == S.R0 then S.pc = 0x2d3e8 else S.pc = 0x2d3d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3c8] = 2

EsoDoom.AotBlocks[0x2d3d0] = function(S)
        -- 0x0002d3d0 LW
        S.R14 = S.mem[(S.R15 + (272))] or 0
        -- 0x0002d3d4 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0002d3d8 BEQ
        if S.R14 == S.R12 then S.pc = 0x2d3e8 else S.pc = 0x2d3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3d0] = 3

EsoDoom.AotBlocks[0x2d3dc] = function(S)
        -- 0x0002d3dc ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0002d3e0 SW
        S.mem[(S.R15 + (272))] = S.R14
        -- 0x0002d3e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x2d41c else S.pc = 0x2d3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3dc] = 3

EsoDoom.AotBlocks[0x2d3e8] = function(S)
        -- 0x0002d3e8 LW
        S.R13 = S.mem[(S.R15 + (264))] or 0
        -- 0x0002d3ec LW
        S.R14 = S.mem[(S.R15 + (260))] or 0
        -- 0x0002d3f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d3f4 SW
        S.mem[(S.R15 + (280))] = S.R13
        -- 0x0002d3f8 SW
        S.mem[(S.R15 + (276))] = S.R14
        -- 0x0002d3fc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d400 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d3e8] = 7

EsoDoom.AotBlocks[0x2d404] = function(S)
        -- 0x0002d404 LW
        S.R12 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002d408 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0002d40c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0002d410 JAL
        S.R1 = 0x2d414
        S.pc = 0x2bbd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d404] = 4

EsoDoom.AotBlocks[0x2d414] = function(S)
        -- 0x0002d414 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d418 JAL
        S.pc = 0x2d3c8
        return
end
EsoDoom.AotBlockInsnCounts[0x2d414] = 2

EsoDoom.AotBlocks[0x2d41c] = function(S)
        -- 0x0002d41c LW
        S.R12 = S.mem[(S.R13 + (16))] or 0
        -- 0x0002d420 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0002d424 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0002d428 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0002d42c JAL
        S.R1 = 0x2d430
        S.pc = 0x2bbd4
        return
end
EsoDoom.AotBlockInsnCounts[0x2d41c] = 5

EsoDoom.AotBlocks[0x2d430] = function(S)
        -- 0x0002d430 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0002d434 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0002d438 LW
        S.R13 = S.mem[(S.R15 + (264))] or 0
        -- 0x0002d43c LW
        S.R14 = S.mem[(S.R15 + (260))] or 0
        -- 0x0002d440 SW
        S.mem[(S.R15 + (280))] = S.R13
        -- 0x0002d444 SW
        S.mem[(S.R15 + (276))] = S.R14
        -- 0x0002d448 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0002d44c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x2d430] = 8

