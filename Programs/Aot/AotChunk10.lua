-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x3481c] = function(S)
        -- 0x0003481c SW
        S.mem[(S.R3 + (-228))] = S.R14
        -- 0x00034820 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034824 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034828 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003482c JAL
        S.R1 = 0x34830
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3481c] = 5

EsoDoom.AotBlocks[0x34824] = function(S)
        -- 0x00034824 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034828 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003482c JAL
        S.R1 = 0x34830
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x34824] = 3

EsoDoom.AotBlocks[0x34830] = function(S)
        -- 0x00034830 LW
        S.R17 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034834 LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00034838 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34a5c else S.pc = 0x3483c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34830] = 3

EsoDoom.AotBlocks[0x3483c] = function(S)
        -- 0x0003483c ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00034840 MUL
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00034844 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00034848 ADDI
        S.R15 = BitAnd((S.R9 + (80)), 0xFFFFFFFF)
        -- 0x0003484c ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00034850 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034854 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00034858 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003485c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034860 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00034864 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00034868 BNE
        if S.R15 ~= S.R13 then S.pc = 0x34850 else S.pc = 0x3486c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3483c] = 12

EsoDoom.AotBlocks[0x34850] = function(S)
        -- 0x00034850 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034854 SW
        S.mem[(S.R15 + (4))] = S.R10
        -- 0x00034858 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003485c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034860 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00034864 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00034868 BNE
        if S.R15 ~= S.R13 then S.pc = 0x34850 else S.pc = 0x3486c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34850] = 7

EsoDoom.AotBlocks[0x3486c] = function(S)
        -- 0x0003486c BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x348e8 else S.pc = 0x34870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3486c] = 1

EsoDoom.AotBlocks[0x34870] = function(S)
        -- 0x00034870 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034874 JAL
        S.pc = 0x348c0
        return
end
EsoDoom.AotBlockInsnCounts[0x34870] = 2

EsoDoom.AotBlocks[0x34878] = function(S)
        -- 0x00034878 LW
        S.R11 = S.mem[(S.R14 + (80))] or 0
        -- 0x0003487c LW
        S.R10 = S.mem[(S.R14 + (84))] or 0
        -- 0x00034880 SLLI
        S.R6 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00034884 ADD
        S.R10 = BitAnd((S.R10 + S.R6), 0xFFFFFFFF)
        -- 0x00034888 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0003488c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00034890 SW
        S.mem[(S.R14 + (80))] = S.R11
        -- 0x00034894 BEQ
        if S.R12 == S.R0 then S.pc = 0x348b8 else S.pc = 0x34898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34878] = 8

EsoDoom.AotBlocks[0x34898] = function(S)
        -- 0x00034898 BEQ
        if S.R14 == S.R12 then S.pc = 0x348b8 else S.pc = 0x3489c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34898] = 1

EsoDoom.AotBlocks[0x3489c] = function(S)
        -- 0x0003489c LW
        S.R14 = S.mem[(S.R12 + (80))] or 0
        -- 0x000348a0 LW
        S.R11 = S.mem[(S.R12 + (84))] or 0
        -- 0x000348a4 SLLI
        S.R10 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000348a8 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x000348ac ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000348b0 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000348b4 SW
        S.mem[(S.R12 + (80))] = S.R14
        -- 0x000348b8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000348bc BGE
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x348e4 else S.pc = 0x348c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3489c] = 9

EsoDoom.AotBlocks[0x348b8] = function(S)
        -- 0x000348b8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000348bc BGE
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x348e4 else S.pc = 0x348c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x348b8] = 2

EsoDoom.AotBlocks[0x348c0] = function(S)
        -- 0x000348c0 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000348c4 SLLI
        S.R14 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x000348c8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000348cc LW
        S.R14 = S.mem[(S.R15 + (48))] or 0
        -- 0x000348d0 LW
        S.R12 = S.mem[(S.R15 + (52))] or 0
        -- 0x000348d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x34878 else S.pc = 0x348d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x348c0] = 6

EsoDoom.AotBlocks[0x348d8] = function(S)
        -- 0x000348d8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x3489c else S.pc = 0x348dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x348d8] = 1

EsoDoom.AotBlocks[0x348dc] = function(S)
        -- 0x000348dc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000348e0 BLT
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x348c0 else S.pc = 0x348e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x348dc] = 2

EsoDoom.AotBlocks[0x348e4] = function(S)
        -- 0x000348e4 BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34a44 else S.pc = 0x348e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x348e4] = 1

EsoDoom.AotBlocks[0x348e8] = function(S)
        -- 0x000348e8 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000348ec SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000348f0 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000348f4 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000348f8 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000348fc SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00034900 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00034904 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00034908 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003490c LUI
        S.R20 = 0x200000
        -- 0x00034910 LUI
        S.R19 = 0xffe00000
        -- 0x00034914 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00034918 JAL
        S.R1 = 0x3491c
        S.pc = 0x1c200
        return
end
EsoDoom.AotBlockInsnCounts[0x348e8] = 13

EsoDoom.AotBlocks[0x34914] = function(S)
        -- 0x00034914 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00034918 JAL
        S.R1 = 0x3491c
        S.pc = 0x1c200
        return
end
EsoDoom.AotBlockInsnCounts[0x34914] = 2

EsoDoom.AotBlocks[0x3491c] = function(S)
        -- 0x0003491c LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00034920 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034924 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3496c else S.pc = 0x34928 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3491c] = 3

EsoDoom.AotBlocks[0x34928] = function(S)
        -- 0x00034928 LW
        S.R15 = S.mem[(S.R9 + (84))] or 0
        -- 0x0003492c SLLI
        S.R14 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00034930 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00034934 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00034938 LW
        S.R26 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003493c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034940 LW
        S.R15 = S.mem[(S.R26 + (0))] or 0
        -- 0x00034944 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00034948 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003494c JAL
        S.R1 = 0x34950
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x34928] = 10

EsoDoom.AotBlocks[0x34950] = function(S)
        -- 0x00034950 LW
        S.R15 = S.mem[(S.R26 + (4))] or 0
        -- 0x00034954 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00034958 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0003495c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034960 JAL
        S.R1 = 0x34964
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x34950] = 5

EsoDoom.AotBlocks[0x34964] = function(S)
        -- 0x00034964 LW
        S.R15 = S.mem[(S.R9 + (80))] or 0
        -- 0x00034968 BLT
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34928 else S.pc = 0x3496c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34964] = 2

EsoDoom.AotBlocks[0x3496c] = function(S)
        -- 0x0003496c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034970 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00034974 ADD
        S.R12 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00034978 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0003497c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00034980 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00034984 SW
        S.mem[(S.R9 + (56))] = S.R14
        -- 0x00034988 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003498c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00034990 ADD
        S.R10 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00034994 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00034998 ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0003499c SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000349a0 SW
        S.mem[(S.R9 + (60))] = S.R11
        -- 0x000349a4 LW
        S.R11 = S.mem[(S.R3 + (-252))] or 0
        -- 0x000349a8 LW
        S.R10 = S.mem[(S.R3 + (-236))] or 0
        -- 0x000349ac SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x000349b0 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x000349b4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x000349b8 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x349c0 else S.pc = 0x349bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3496c] = 20

EsoDoom.AotBlocks[0x349bc] = function(S)
        -- 0x000349bc ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x000349c0 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x000349c4 ADD
        S.R12 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x000349c8 SW
        S.mem[(S.R9 + (28))] = S.R14
        -- 0x000349cc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 23), 0xFFFFFFFF)
        -- 0x000349d0 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x349d8 else S.pc = 0x349d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349bc] = 6

EsoDoom.AotBlocks[0x349c0] = function(S)
        -- 0x000349c0 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x000349c4 ADD
        S.R12 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x000349c8 SW
        S.mem[(S.R9 + (28))] = S.R14
        -- 0x000349cc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 23), 0xFFFFFFFF)
        -- 0x000349d0 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x349d8 else S.pc = 0x349d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349c0] = 5

EsoDoom.AotBlocks[0x349d4] = function(S)
        -- 0x000349d4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000349d8 SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x000349dc LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x000349e0 LW
        S.R12 = S.mem[(S.R3 + (-232))] or 0
        -- 0x000349e4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000349e8 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x000349ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x000349f0 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x349f8 else S.pc = 0x349f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349d4] = 8

EsoDoom.AotBlocks[0x349d8] = function(S)
        -- 0x000349d8 SW
        S.mem[(S.R9 + (32))] = S.R14
        -- 0x000349dc LW
        S.R14 = S.mem[(S.R3 + (-248))] or 0
        -- 0x000349e0 LW
        S.R12 = S.mem[(S.R3 + (-232))] or 0
        -- 0x000349e4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000349e8 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x000349ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 23), 0xFFFFFFFF)
        -- 0x000349f0 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x349f8 else S.pc = 0x349f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349d8] = 7

EsoDoom.AotBlocks[0x349f4] = function(S)
        -- 0x000349f4 ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000349f8 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000349fc ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00034a00 SW
        S.mem[(S.R9 + (40))] = S.R15
        -- 0x00034a04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00034a08 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34a10 else S.pc = 0x34a0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349f4] = 6

EsoDoom.AotBlocks[0x349f8] = function(S)
        -- 0x000349f8 SUB
        S.R14 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000349fc ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00034a00 SW
        S.mem[(S.R9 + (40))] = S.R15
        -- 0x00034a04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 23), 0xFFFFFFFF)
        -- 0x00034a08 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34a10 else S.pc = 0x34a0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x349f8] = 5

EsoDoom.AotBlocks[0x34a0c] = function(S)
        -- 0x00034a0c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034a10 SW
        S.mem[(S.R9 + (36))] = S.R15
        -- 0x00034a14 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034a18 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00034a1c ADDI
        S.R9 = BitAnd((S.R9 + (88)), 0xFFFFFFFF)
        -- 0x00034a20 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34914 else S.pc = 0x34a24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a0c] = 6

EsoDoom.AotBlocks[0x34a10] = function(S)
        -- 0x00034a10 SW
        S.mem[(S.R9 + (36))] = S.R15
        -- 0x00034a14 LW
        S.R15 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034a18 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00034a1c ADDI
        S.R9 = BitAnd((S.R9 + (88)), 0xFFFFFFFF)
        -- 0x00034a20 BLT
        do local a = S.R18; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34914 else S.pc = 0x34a24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a10] = 5

EsoDoom.AotBlocks[0x34a24] = function(S)
        -- 0x00034a24 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00034a28 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034a2c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034a30 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00034a34 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00034a38 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00034a3c LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00034a40 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00034a44 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034a48 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034a4c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034a50 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034a54 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034a58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a24] = 14

EsoDoom.AotBlocks[0x34a44] = function(S)
        -- 0x00034a44 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034a48 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034a4c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034a50 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034a54 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034a58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a44] = 6

EsoDoom.AotBlocks[0x34a4c] = function(S)
        -- 0x00034a4c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034a50 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00034a54 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034a58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a4c] = 4

EsoDoom.AotBlocks[0x34a5c] = function(S)
        -- 0x00034a5c BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34a44 else S.pc = 0x34a60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34a5c] = 1

EsoDoom.AotBlocks[0x34a60] = function(S)
        -- 0x00034a60 LW
        S.R9 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00034a64 JAL
        S.pc = 0x34870
        return
end
EsoDoom.AotBlockInsnCounts[0x34a60] = 2

EsoDoom.AotBlocks[0x34a68] = function(S)
        -- 0x00034a68 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00034a6c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00034a70 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00034a74 SLLI
        S.R15 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00034a78 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00034a7c LUI
        S.R18 = 0x498000
        -- 0x00034a80 ADDI
        S.R18 = BitAnd((S.R18 + (-172)), 0xFFFFFFFF)
        -- 0x00034a84 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00034a88 LUI
        S.R14 = 0x498000
        -- 0x00034a8c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00034a90 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00034a94 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00034a98 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00034a9c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00034aa0 ADDI
        S.R14 = BitAnd((S.R14 + (-388)), 0xFFFFFFFF)
        -- 0x00034aa4 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00034aa8 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034aac ADDI
        S.R17 = BitAnd((S.R0 + (180)), 0xFFFFFFFF)
        -- 0x00034ab0 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034ab4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00034ab8 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034abc ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00034ac0 SW
        S.mem[(S.R15 + (24))] = S.R6
        -- 0x00034ac4 SW
        S.mem[(S.R14 + (28))] = S.R0
        -- 0x00034ac8 SW
        S.mem[(S.R14 + (32))] = S.R17
        -- 0x00034acc SW
        S.mem[(S.R3 + (-796))] = S.R0
        -- 0x00034ad0 SW
        S.mem[(S.R3 + (-792))] = S.R0
        -- 0x00034ad4 SW
        S.mem[(S.R3 + (-788))] = S.R0
        -- 0x00034ad8 SW
        S.mem[(S.R18 + (216))] = S.R0
        -- 0x00034adc SW
        S.mem[(S.R18 + (220))] = S.R0
        -- 0x00034ae0 SW
        S.mem[(S.R18 + (212))] = S.R0
        -- 0x00034ae4 SW
        S.mem[(S.R18 + (504))] = S.R0
        -- 0x00034ae8 SW
        S.mem[(S.R18 + (508))] = S.R0
        -- 0x00034aec SW
        S.mem[(S.R18 + (500))] = S.R0
        -- 0x00034af0 SW
        S.mem[(S.R18 + (792))] = S.R0
        -- 0x00034af4 SW
        S.mem[(S.R18 + (796))] = S.R0
        -- 0x00034af8 SW
        S.mem[(S.R18 + (788))] = S.R0
        -- 0x00034afc SW
        S.mem[(S.R18 + (1080))] = S.R0
        -- 0x00034b00 SW
        S.mem[(S.R18 + (1084))] = S.R0
        -- 0x00034b04 SW
        S.mem[(S.R18 + (1076))] = S.R0
        -- 0x00034b08 JAL
        S.R1 = 0x34b0c
        S.pc = 0x4b0d8
        return
end
EsoDoom.AotBlockInsnCounts[0x34a68] = 41

EsoDoom.AotBlocks[0x34b0c] = function(S)
        -- 0x00034b0c JAL
        S.R1 = 0x34b10
        S.pc = 0x38f1c
        return
end
EsoDoom.AotBlockInsnCounts[0x34b0c] = 1

EsoDoom.AotBlocks[0x34b10] = function(S)
        -- 0x00034b10 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00034b14 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034b18 BEQ
        if S.R14 == S.R15 then S.pc = 0x34e20 else S.pc = 0x34b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34b10] = 3

EsoDoom.AotBlocks[0x34b1c] = function(S)
        -- 0x00034b1c ADDI
        S.R9 = BitAnd((S.R9 + (48)), 0xFFFFFFFF)
        -- 0x00034b20 ADDI
        S.R8 = BitAnd((S.R8 + (48)), 0xFFFFFFFF)
        -- 0x00034b24 ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x00034b28 ADDI
        S.R15 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x00034b2c SB
        do local a = S.R2 + (21)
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
        -- 0x00034b30 SB
        do local a = S.R2 + (23)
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
        -- 0x00034b34 SB
        do local a = S.R2 + (24)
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
        -- 0x00034b38 SB
        do local a = S.R2 + (20)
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
        -- 0x00034b3c SB
        do local a = S.R2 + (22)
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
        -- 0x00034b40 ADDI
        S.R9 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00034b44 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034b48 JAL
        S.R1 = 0x34b4c
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x34b1c] = 12

EsoDoom.AotBlocks[0x34b44] = function(S)
        -- 0x00034b44 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034b48 JAL
        S.R1 = 0x34b4c
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x34b44] = 2

EsoDoom.AotBlocks[0x34b4c] = function(S)
        -- 0x00034b4c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034b50 ADDI
        S.R10 = BitAnd((S.R10 + (10)), 0xFFFFFFFF)
        -- 0x00034b54 SW
        S.mem[(S.R3 + (-112))] = S.R0
        -- 0x00034b58 ADDI
        S.R9 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x00034b5c JAL
        S.R1 = 0x34b60
        S.pc = 0x346cc
        return
end
EsoDoom.AotBlockInsnCounts[0x34b4c] = 5

EsoDoom.AotBlocks[0x34b60] = function(S)
        -- 0x00034b60 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034b64 JAL
        S.R1 = 0x34b68
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x34b60] = 2

EsoDoom.AotBlocks[0x34b68] = function(S)
        -- 0x00034b68 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00034b6c SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00034b70 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034b74 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034b78 SW
        S.mem[(S.R3 + (-172))] = S.R15
        -- 0x00034b7c JAL
        S.R1 = 0x34b80
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x34b68] = 6

EsoDoom.AotBlocks[0x34b80] = function(S)
        -- 0x00034b80 SW
        S.mem[(S.R3 + (-176))] = S.R10
        -- 0x00034b84 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034b88 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034b8c JAL
        S.R1 = 0x34b90
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x34b80] = 4

EsoDoom.AotBlocks[0x34b90] = function(S)
        -- 0x00034b90 LW
        S.R11 = S.mem[(S.R3 + (-172))] or 0
        -- 0x00034b94 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34be0 else S.pc = 0x34b98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34b90] = 2

EsoDoom.AotBlocks[0x34b98] = function(S)
        -- 0x00034b98 LW
        S.R14 = S.mem[(S.R3 + (-176))] or 0
        -- 0x00034b9c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034ba0 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ba4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ba8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034bac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034bb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034bb4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034bb8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00034bbc LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034bc0 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034bc4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00034bc8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034bcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034bd0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034bd4 SW
        S.mem[(S.R14 + (-4))] = S.R15
        -- 0x00034bd8 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00034bdc BNE
        if S.R13 ~= S.R11 then S.pc = 0x34ba0 else S.pc = 0x34be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34b98] = 18

EsoDoom.AotBlocks[0x34ba0] = function(S)
        -- 0x00034ba0 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ba4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034ba8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00034bac SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034bb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034bb4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034bb8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x00034bbc LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034bc0 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00034bc4 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00034bc8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00034bcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00034bd0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00034bd4 SW
        S.mem[(S.R14 + (-4))] = S.R15
        -- 0x00034bd8 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00034bdc BNE
        if S.R13 ~= S.R11 then S.pc = 0x34ba0 else S.pc = 0x34be0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ba0] = 16

EsoDoom.AotBlocks[0x34be0] = function(S)
        -- 0x00034be0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034be4 JAL
        S.R1 = 0x34be8
        S.pc = 0x4a908
        return
end
EsoDoom.AotBlockInsnCounts[0x34be0] = 2

EsoDoom.AotBlocks[0x34be8] = function(S)
        -- 0x00034be8 ADDI
        S.R10 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00034bec JAL
        S.R1 = 0x34bf0
        S.pc = 0x33e80
        return
end
EsoDoom.AotBlockInsnCounts[0x34be8] = 2

EsoDoom.AotBlocks[0x34bf0] = function(S)
        -- 0x00034bf0 ADDI
        S.R10 = BitAnd((S.R8 + (3)), 0xFFFFFFFF)
        -- 0x00034bf4 JAL
        S.R1 = 0x34bf8
        S.pc = 0x34578
        return
end
EsoDoom.AotBlockInsnCounts[0x34bf0] = 2

EsoDoom.AotBlocks[0x34bf8] = function(S)
        -- 0x00034bf8 ADDI
        S.R10 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00034bfc JAL
        S.R1 = 0x34c00
        S.pc = 0x342e0
        return
end
EsoDoom.AotBlockInsnCounts[0x34bf8] = 2

EsoDoom.AotBlocks[0x34c00] = function(S)
        -- 0x00034c00 ADDI
        S.R10 = BitAnd((S.R8 + (6)), 0xFFFFFFFF)
        -- 0x00034c04 JAL
        S.R1 = 0x34c08
        S.pc = 0x33db8
        return
end
EsoDoom.AotBlockInsnCounts[0x34c00] = 2

EsoDoom.AotBlocks[0x34c08] = function(S)
        -- 0x00034c08 ADDI
        S.R10 = BitAnd((S.R8 + (7)), 0xFFFFFFFF)
        -- 0x00034c0c JAL
        S.R1 = 0x34c10
        S.pc = 0x33fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x34c08] = 2

EsoDoom.AotBlocks[0x34c10] = function(S)
        -- 0x00034c10 ADDI
        S.R10 = BitAnd((S.R8 + (5)), 0xFFFFFFFF)
        -- 0x00034c14 JAL
        S.R1 = 0x34c18
        S.pc = 0x33b28
        return
end
EsoDoom.AotBlockInsnCounts[0x34c10] = 2

EsoDoom.AotBlocks[0x34c18] = function(S)
        -- 0x00034c18 JAL
        S.R1 = 0x34c1c
        S.pc = 0x34764
        return
end
EsoDoom.AotBlockInsnCounts[0x34c18] = 1

EsoDoom.AotBlocks[0x34c1c] = function(S)
        -- 0x00034c1c LW
        S.R9 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00034c20 ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00034c24 MUL
        do local a = S.R9; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R9 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00034c28 ADDI
        S.R9 = BitAnd((S.R9 + (7)), 0xFFFFFFFF)
        -- 0x00034c2c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 3), 0xFFFFFFFF)
        -- 0x00034c30 JAL
        S.R1 = 0x34c34
        S.pc = 0x4a51c
        return
end
EsoDoom.AotBlockInsnCounts[0x34c1c] = 6

EsoDoom.AotBlocks[0x34c34] = function(S)
        -- 0x00034c34 BLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34cc4 else S.pc = 0x34c38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c34] = 1

EsoDoom.AotBlocks[0x34c38] = function(S)
        -- 0x00034c38 ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00034c3c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034c40 JAL
        S.R1 = 0x34c44
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x34c38] = 3

EsoDoom.AotBlocks[0x34c44] = function(S)
        -- 0x00034c44 SW
        S.mem[(S.R3 + (-260))] = S.R10
        -- 0x00034c48 LUI
        S.R15 = 0x49a000
        -- 0x00034c4c ADDI
        S.R15 = BitAnd((S.R15 + (-204)), 0xFFFFFFFF)
        -- 0x00034c50 ADDI
        S.R10 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034c54 SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x00034c58 SW
        S.mem[(S.R3 + (-904))] = S.R0
        -- 0x00034c5c JAL
        S.R1 = 0x34c60
        S.pc = 0x3419c
        return
end
EsoDoom.AotBlockInsnCounts[0x34c44] = 7

EsoDoom.AotBlocks[0x34c48] = function(S)
        -- 0x00034c48 LUI
        S.R15 = 0x49a000
        -- 0x00034c4c ADDI
        S.R15 = BitAnd((S.R15 + (-204)), 0xFFFFFFFF)
        -- 0x00034c50 ADDI
        S.R10 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034c54 SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x00034c58 SW
        S.mem[(S.R3 + (-904))] = S.R0
        -- 0x00034c5c JAL
        S.R1 = 0x34c60
        S.pc = 0x3419c
        return
end
EsoDoom.AotBlockInsnCounts[0x34c48] = 6

EsoDoom.AotBlocks[0x34c4c] = function(S)
        -- 0x00034c4c ADDI
        S.R15 = BitAnd((S.R15 + (-204)), 0xFFFFFFFF)
        -- 0x00034c50 ADDI
        S.R10 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00034c54 SW
        S.mem[(S.R3 + (-264))] = S.R15
        -- 0x00034c58 SW
        S.mem[(S.R3 + (-904))] = S.R0
        -- 0x00034c5c JAL
        S.R1 = 0x34c60
        S.pc = 0x3419c
        return
end
EsoDoom.AotBlockInsnCounts[0x34c4c] = 5

EsoDoom.AotBlocks[0x34c60] = function(S)
        -- 0x00034c60 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00034c64 BEQ
        if S.R15 == S.R0 then S.pc = 0x34c90 else S.pc = 0x34c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c60] = 2

EsoDoom.AotBlocks[0x34c68] = function(S)
        -- 0x00034c68 LUI
        S.R8 = 0x498000
        -- 0x00034c6c ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00034c70 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00034c74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34e80 else S.pc = 0x34c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c68] = 4

EsoDoom.AotBlocks[0x34c78] = function(S)
        -- 0x00034c78 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00034c7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x34e94 else S.pc = 0x34c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c78] = 2

EsoDoom.AotBlocks[0x34c80] = function(S)
        -- 0x00034c80 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00034c84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34ea8 else S.pc = 0x34c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c80] = 2

EsoDoom.AotBlocks[0x34c88] = function(S)
        -- 0x00034c88 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00034c8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x34ebc else S.pc = 0x34c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c88] = 2

EsoDoom.AotBlocks[0x34c90] = function(S)
        -- 0x00034c90 SW
        S.mem[(S.R3 + (-296))] = S.R0
        -- 0x00034c94 SW
        S.mem[(S.R3 + (-300))] = S.R0
        -- 0x00034c98 JAL
        S.R1 = 0x34c9c
        S.pc = 0x36818
        return
end
EsoDoom.AotBlockInsnCounts[0x34c90] = 3

EsoDoom.AotBlocks[0x34c9c] = function(S)
        -- 0x00034c9c LW
        S.R15 = S.mem[(S.R3 + (-1732))] or 0
        -- 0x00034ca0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x34e44 else S.pc = 0x34ca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34c9c] = 2

EsoDoom.AotBlocks[0x34ca4] = function(S)
        -- 0x00034ca4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034ca8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034cac LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034cb0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00034cb4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034cb8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034cbc ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034cc0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ca4] = 8

EsoDoom.AotBlocks[0x34cc4] = function(S)
        -- 0x00034cc4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00034cc8 ADDI
        S.R12 = BitAnd((S.R3 + (-260)), 0xFFFFFFFF)
        -- 0x00034ccc ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034cd0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034cd4 JAL
        S.R1 = 0x34cd8
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x34cc4] = 5

EsoDoom.AotBlocks[0x34cd8] = function(S)
        -- 0x00034cd8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00034cdc ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00034ce0 SW
        S.mem[(S.R3 + (-260))] = S.R11
        -- 0x00034ce4 JAL
        S.R1 = 0x34ce8
        S.pc = 0x4a584
        return
end
EsoDoom.AotBlockInsnCounts[0x34cd8] = 4

EsoDoom.AotBlocks[0x34ce8] = function(S)
        -- 0x00034ce8 LW
        S.R14 = S.mem[(S.R3 + (-228))] or 0
        -- 0x00034cec LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034cf0 LW
        S.R15 = S.mem[(S.R3 + (-260))] or 0
        -- 0x00034cf4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00034cf8 ADDI
        S.R14 = BitAnd((S.R14 + (24)), 0xFFFFFFFF)
        -- 0x00034cfc ADD
        S.R19 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00034d00 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00034d04 SB
        do local a = S.R19 + (0)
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
        -- 0x00034d08 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034d0c BEQ
        if S.R9 == S.R13 then S.pc = 0x34c48 else S.pc = 0x34d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ce8] = 10

EsoDoom.AotBlocks[0x34d10] = function(S)
        -- 0x00034d10 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x00034d14 SB
        do local a = S.R19 + (1)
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
        -- 0x00034d18 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034d1c BEQ
        if S.R9 == S.R13 then S.pc = 0x34c48 else S.pc = 0x34d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d10] = 4

EsoDoom.AotBlocks[0x34d20] = function(S)
        -- 0x00034d20 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00034d24 SB
        do local a = S.R19 + (2)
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
        -- 0x00034d28 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00034d2c BEQ
        if S.R9 == S.R13 then S.pc = 0x34c48 else S.pc = 0x34d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d20] = 4

EsoDoom.AotBlocks[0x34d30] = function(S)
        -- 0x00034d30 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x00034d34 SB
        do local a = S.R19 + (3)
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
        -- 0x00034d38 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00034d3c BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d30] = 4

EsoDoom.AotBlocks[0x34d40] = function(S)
        -- 0x00034d40 SB
        do local a = S.R19 + (4)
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
        -- 0x00034d44 ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00034d48 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d40] = 3

EsoDoom.AotBlocks[0x34d4c] = function(S)
        -- 0x00034d4c SB
        do local a = S.R19 + (5)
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
        -- 0x00034d50 ADDI
        S.R14 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00034d54 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d4c] = 3

EsoDoom.AotBlocks[0x34d58] = function(S)
        -- 0x00034d58 SB
        do local a = S.R19 + (6)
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
        -- 0x00034d5c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00034d60 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d58] = 3

EsoDoom.AotBlocks[0x34d64] = function(S)
        -- 0x00034d64 SB
        do local a = S.R19 + (7)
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
        -- 0x00034d68 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00034d6c BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d64] = 3

EsoDoom.AotBlocks[0x34d70] = function(S)
        -- 0x00034d70 ADDI
        S.R14 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00034d74 SB
        do local a = S.R19 + (8)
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
        -- 0x00034d78 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00034d7c BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d70] = 4

EsoDoom.AotBlocks[0x34d80] = function(S)
        -- 0x00034d80 SB
        do local a = S.R19 + (9)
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
        -- 0x00034d84 ADDI
        S.R14 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00034d88 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d80] = 3

EsoDoom.AotBlocks[0x34d8c] = function(S)
        -- 0x00034d8c SB
        do local a = S.R19 + (10)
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
        -- 0x00034d90 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00034d94 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d8c] = 3

EsoDoom.AotBlocks[0x34d98] = function(S)
        -- 0x00034d98 SB
        do local a = S.R19 + (11)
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
        -- 0x00034d9c ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00034da0 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34d98] = 3

EsoDoom.AotBlocks[0x34da4] = function(S)
        -- 0x00034da4 ADDI
        S.R14 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00034da8 SB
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
        -- 0x00034dac ADDI
        S.R14 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00034db0 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34da4] = 4

EsoDoom.AotBlocks[0x34db4] = function(S)
        -- 0x00034db4 ADDI
        S.R14 = BitAnd((S.R0 + (74)), 0xFFFFFFFF)
        -- 0x00034db8 SB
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
        -- 0x00034dbc ADDI
        S.R14 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x00034dc0 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34db4] = 4

EsoDoom.AotBlocks[0x34dc4] = function(S)
        -- 0x00034dc4 ADDI
        S.R14 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00034dc8 SB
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
        -- 0x00034dcc ADDI
        S.R14 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00034dd0 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34dc4] = 4

EsoDoom.AotBlocks[0x34dd0] = function(S)
        -- 0x00034dd0 BEQ
        if S.R9 == S.R14 then S.pc = 0x34c48 else S.pc = 0x34dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34dd0] = 1

EsoDoom.AotBlocks[0x34dd4] = function(S)
        -- 0x00034dd4 SB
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
        -- 0x00034dd8 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00034ddc BEQ
        if S.R9 == S.R13 then S.pc = 0x34c48 else S.pc = 0x34de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34dd4] = 3

EsoDoom.AotBlocks[0x34de0] = function(S)
        -- 0x00034de0 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00034de4 LUI
        S.R11 = 0x6a000
        -- 0x00034de8 ADDI
        S.R11 = BitAnd((S.R11 + (-2032)), 0xFFFFFFFF)
        -- 0x00034dec LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00034df0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034df4 JAL
        S.R1 = 0x34df8
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x34de0] = 6

EsoDoom.AotBlocks[0x34df8] = function(S)
        -- 0x00034df8 LUI
        S.R10 = 0x6a000
        -- 0x00034dfc ADDI
        S.R10 = BitAnd((S.R10 + (-1972)), 0xFFFFFFFF)
        -- 0x00034e00 JAL
        S.R1 = 0x34e04
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x34df8] = 3

EsoDoom.AotBlocks[0x34e04] = function(S)
        -- 0x00034e04 BNE
        if S.R10 ~= S.R0 then S.pc = 0x34ecc else S.pc = 0x34e08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e04] = 1

EsoDoom.AotBlocks[0x34e08] = function(S)
        -- 0x00034e08 LUI
        S.R11 = 0x1000
        -- 0x00034e0c ADDI
        S.R11 = BitAnd((S.R11 + (-256)), 0xFFFFFFFF)
        -- 0x00034e10 ADDI
        S.R12 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00034e14 ADDI
        S.R10 = BitAnd((S.R19 + (16)), 0xFFFFFFFF)
        -- 0x00034e18 JAL
        S.R1 = 0x34e1c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x34e08] = 5

EsoDoom.AotBlocks[0x34e10] = function(S)
        -- 0x00034e10 ADDI
        S.R12 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00034e14 ADDI
        S.R10 = BitAnd((S.R19 + (16)), 0xFFFFFFFF)
        -- 0x00034e18 JAL
        S.R1 = 0x34e1c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x34e10] = 3

EsoDoom.AotBlocks[0x34e1c] = function(S)
        -- 0x00034e1c JAL
        S.pc = 0x34c48
        return
end
EsoDoom.AotBlockInsnCounts[0x34e1c] = 1

EsoDoom.AotBlocks[0x34e20] = function(S)
        -- 0x00034e20 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00034e24 ADDI
        S.R9 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00034e28 BLT
        do local a = S.R11; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34e68 else S.pc = 0x34e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e20] = 3

EsoDoom.AotBlocks[0x34e2c] = function(S)
        -- 0x00034e2c LUI
        S.R12 = 0x6a000
        -- 0x00034e30 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034e34 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034e38 ADDI
        S.R12 = BitAnd((S.R12 + (-2048)), 0xFFFFFFFF)
        -- 0x00034e3c JAL
        S.R1 = 0x34e40
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x34e2c] = 5

EsoDoom.AotBlocks[0x34e40] = function(S)
        -- 0x00034e40 JAL
        S.pc = 0x34b44
        return
end
EsoDoom.AotBlockInsnCounts[0x34e40] = 1

EsoDoom.AotBlocks[0x34e44] = function(S)
        -- 0x00034e44 JAL
        S.R1 = 0x34e48
        S.pc = 0x3ae64
        return
end
EsoDoom.AotBlockInsnCounts[0x34e44] = 1

EsoDoom.AotBlocks[0x34e48] = function(S)
        -- 0x00034e48 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00034e4c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00034e50 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00034e54 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00034e58 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00034e5c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00034e60 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00034e64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e48] = 8

EsoDoom.AotBlocks[0x34e68] = function(S)
        -- 0x00034e68 LUI
        S.R12 = 0x6a000
        -- 0x00034e6c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00034e70 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00034e74 ADDI
        S.R12 = BitAnd((S.R12 + (-2040)), 0xFFFFFFFF)
        -- 0x00034e78 JAL
        S.R1 = 0x34e7c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x34e68] = 5

EsoDoom.AotBlocks[0x34e7c] = function(S)
        -- 0x00034e7c JAL
        S.pc = 0x34b44
        return
end
EsoDoom.AotBlockInsnCounts[0x34e7c] = 1

EsoDoom.AotBlocks[0x34e80] = function(S)
        -- 0x00034e80 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00034e84 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x00034e88 JAL
        S.R1 = 0x34e8c
        S.pc = 0x17cec
        return
end
EsoDoom.AotBlockInsnCounts[0x34e80] = 3

EsoDoom.AotBlocks[0x34e8c] = function(S)
        -- 0x00034e8c LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00034e90 BEQ
        if S.R15 == S.R0 then S.pc = 0x34c80 else S.pc = 0x34e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34e8c] = 2

EsoDoom.AotBlocks[0x34e94] = function(S)
        -- 0x00034e94 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00034e98 SW
        S.mem[(S.R18 + (288))] = S.R0
        -- 0x00034e9c JAL
        S.R1 = 0x34ea0
        S.pc = 0x17cec
        return
end
EsoDoom.AotBlockInsnCounts[0x34e94] = 3

EsoDoom.AotBlocks[0x34ea0] = function(S)
        -- 0x00034ea0 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00034ea4 BEQ
        if S.R15 == S.R0 then S.pc = 0x34c88 else S.pc = 0x34ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ea0] = 2

EsoDoom.AotBlocks[0x34ea8] = function(S)
        -- 0x00034ea8 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00034eac SW
        S.mem[(S.R18 + (576))] = S.R0
        -- 0x00034eb0 JAL
        S.R1 = 0x34eb4
        S.pc = 0x17cec
        return
end
EsoDoom.AotBlockInsnCounts[0x34ea8] = 3

EsoDoom.AotBlocks[0x34eb4] = function(S)
        -- 0x00034eb4 LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00034eb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x34c90 else S.pc = 0x34ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x34eb4] = 2

EsoDoom.AotBlocks[0x34ebc] = function(S)
        -- 0x00034ebc ADDI
        S.R10 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00034ec0 SW
        S.mem[(S.R18 + (864))] = S.R0
        -- 0x00034ec4 JAL
        S.R1 = 0x34ec8
        S.pc = 0x17cec
        return
end
EsoDoom.AotBlockInsnCounts[0x34ebc] = 3

EsoDoom.AotBlocks[0x34ec8] = function(S)
        -- 0x00034ec8 JAL
        S.pc = 0x34c90
        return
end
EsoDoom.AotBlockInsnCounts[0x34ec8] = 1

EsoDoom.AotBlocks[0x34ecc] = function(S)
        -- 0x00034ecc ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00034ed0 JAL
        S.pc = 0x34e10
        return
end
EsoDoom.AotBlockInsnCounts[0x34ecc] = 2

EsoDoom.AotBlocks[0x34ed4] = function(S)
        -- 0x00034ed4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00034ed8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00034edc JAL
        S.R1 = 0x34ee0
        S.pc = 0x36b20
        return
end
EsoDoom.AotBlockInsnCounts[0x34ed4] = 3

EsoDoom.AotBlocks[0x34ee0] = function(S)
        -- 0x00034ee0 JAL
        S.R1 = 0x34ee4
        S.pc = 0x35634
        return
end
EsoDoom.AotBlockInsnCounts[0x34ee0] = 1

EsoDoom.AotBlocks[0x34ee4] = function(S)
        -- 0x00034ee4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00034ee8 LUI
        S.R10 = 0x48e000
        -- 0x00034eec ADDI
        S.R10 = BitAnd((S.R10 + (1044)), 0xFFFFFFFF)
        -- 0x00034ef0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00034ef4 JAL
        S.pc = 0x3ebd4
        return
end
EsoDoom.AotBlockInsnCounts[0x34ee4] = 5

EsoDoom.AotBlocks[0x34ef8] = function(S)
        -- 0x00034ef8 LW
        S.R15 = S.mem[(S.R3 + (-200))] or 0
        -- 0x00034efc SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00034f00 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00034f04 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00034f08 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00034f0c LH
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
        -- 0x00034f10 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00034f14 BEQ
        if S.R24 == S.R0 then S.pc = 0x35110 else S.pc = 0x34f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ef8] = 8

EsoDoom.AotBlocks[0x34f18] = function(S)
        -- 0x00034f18 LH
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
        -- 0x00034f1c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00034f20 LW
        S.R26 = S.mem[(S.R3 + (-184))] or 0
        -- 0x00034f24 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00034f28 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00034f2c LUI
        S.R9 = 0x49a000
        -- 0x00034f30 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00034f34 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00034f38 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00034f3c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00034f40 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00034f44 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00034f48 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00034f4c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00034f50 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00034f54 ADD
        S.R26 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00034f58 ADDI
        S.R9 = BitAnd((S.R9 + (-104)), 0xFFFFFFFF)
        -- 0x00034f5c LW
        S.R15 = S.mem[(S.R26 + (20))] or 0
        -- 0x00034f60 LW
        S.R14 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00034f64 LW
        S.R13 = S.mem[(S.R15 + (56))] or 0
        -- 0x00034f68 BEQ
        if S.R13 == S.R14 then S.pc = 0x350d8 else S.pc = 0x34f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f18] = 21

EsoDoom.AotBlocks[0x34f5c] = function(S)
        -- 0x00034f5c LW
        S.R15 = S.mem[(S.R26 + (20))] or 0
        -- 0x00034f60 LW
        S.R14 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x00034f64 LW
        S.R13 = S.mem[(S.R15 + (56))] or 0
        -- 0x00034f68 BEQ
        if S.R13 == S.R14 then S.pc = 0x350d8 else S.pc = 0x34f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f5c] = 4

EsoDoom.AotBlocks[0x34f6c] = function(S)
        -- 0x00034f6c SW
        S.mem[(S.R15 + (56))] = S.R14
        -- 0x00034f70 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00034f74 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00034f78 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00034f7c LW
        S.R8 = S.mem[(S.R14 + (0))] or 0
        -- 0x00034f80 LW
        S.R22 = S.mem[(S.R14 + (4))] or 0
        -- 0x00034f84 BNE
        if S.R11 ~= S.R0 then S.pc = 0x35124 else S.pc = 0x34f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f6c] = 7

EsoDoom.AotBlocks[0x34f88] = function(S)
        -- 0x00034f88 LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x00034f8c BEQ
        if S.R8 == S.R13 then S.pc = 0x3530c else S.pc = 0x34f90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f88] = 2

EsoDoom.AotBlocks[0x34f90] = function(S)
        -- 0x00034f90 LW
        S.R27 = S.mem[(S.R10 + (4))] or 0
        -- 0x00034f94 LW
        S.R14 = S.mem[(S.R9 + (12))] or 0
        -- 0x00034f98 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00034f9c BLT
        do local a = S.R13; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35240 else S.pc = 0x34fa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34f90] = 4

EsoDoom.AotBlocks[0x34fa0] = function(S)
        -- 0x00034fa0 BEQ
        if S.R13 == S.R10 then S.pc = 0x35328 else S.pc = 0x34fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fa0] = 1

EsoDoom.AotBlocks[0x34fa4] = function(S)
        -- 0x00034fa4 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = (a < b) and 1 or 0 end
        -- 0x00034fa8 BLT
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3524c else S.pc = 0x34fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fa4] = 2

EsoDoom.AotBlocks[0x34fac] = function(S)
        -- 0x00034fac SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00034fb0 BEQ
        if S.R14 == S.R17 then S.pc = 0x350d8 else S.pc = 0x34fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fac] = 2

EsoDoom.AotBlocks[0x34fb0] = function(S)
        -- 0x00034fb0 BEQ
        if S.R14 == S.R17 then S.pc = 0x350d8 else S.pc = 0x34fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fb0] = 1

EsoDoom.AotBlocks[0x34fb4] = function(S)
        -- 0x00034fb4 LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x00034fb8 SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00034fbc SUB
        S.R18 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x00034fc0 BNE
        if S.R10 ~= S.R8 then S.pc = 0x35154 else S.pc = 0x34fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fb4] = 4

EsoDoom.AotBlocks[0x34fc4] = function(S)
        -- 0x00034fc4 LW
        S.R14 = S.mem[(S.R3 + (-156))] or 0
        -- 0x00034fc8 BEQ
        if S.R8 == S.R13 then S.pc = 0x35338 else S.pc = 0x34fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fc4] = 2

EsoDoom.AotBlocks[0x34fcc] = function(S)
        -- 0x00034fcc BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352a8 else S.pc = 0x34fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fcc] = 1

EsoDoom.AotBlocks[0x34fd0] = function(S)
        -- 0x00034fd0 BEQ
        if S.R8 == S.R14 then S.pc = 0x34fe4 else S.pc = 0x34fd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fd0] = 1

EsoDoom.AotBlocks[0x34fd4] = function(S)
        -- 0x00034fd4 SLT
        do local a = S.R0; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x00034fd8 BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352b4 else S.pc = 0x34fdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fd4] = 2

EsoDoom.AotBlocks[0x34fdc] = function(S)
        -- 0x00034fdc SLT
        do local a = S.R0; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00034fe0 BEQ
        if S.R14 == S.R13 then S.pc = 0x350d8 else S.pc = 0x34fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fdc] = 2

EsoDoom.AotBlocks[0x34fe0] = function(S)
        -- 0x00034fe0 BEQ
        if S.R14 == S.R13 then S.pc = 0x350d8 else S.pc = 0x34fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fe0] = 1

EsoDoom.AotBlocks[0x34fe4] = function(S)
        -- 0x00034fe4 LW
        S.R14 = S.mem[(S.R15 + (52))] or 0
        -- 0x00034fe8 BEQ
        if S.R14 == S.R0 then S.pc = 0x351a8 else S.pc = 0x34fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fe4] = 2

EsoDoom.AotBlocks[0x34fec] = function(S)
        -- 0x00034fec LHU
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
        -- 0x00034ff0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00034ff4 BEQ
        if S.R15 == S.R0 then S.pc = 0x351a8 else S.pc = 0x34ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34fec] = 3

EsoDoom.AotBlocks[0x34ff8] = function(S)
        -- 0x00034ff8 LW
        S.R19 = S.mem[(S.R26 + (24))] or 0
        -- 0x00034ffc LW
        S.R23 = S.mem[(S.R26 + (28))] or 0
        -- 0x00035000 LW
        S.R25 = S.mem[(S.R19 + (0))] or 0
        -- 0x00035004 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x00035008 LW
        S.R10 = S.mem[(S.R19 + (4))] or 0
        -- 0x0003500c LW
        S.R14 = S.mem[(S.R23 + (4))] or 0
        -- 0x00035010 BEQ
        if S.R25 == S.R15 then S.pc = 0x35254 else S.pc = 0x35014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x34ff8] = 7

EsoDoom.AotBlocks[0x35014] = function(S)
        -- 0x00035014 ADDI
        S.R21 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035018 BGE
        do local a = S.R10; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35020 else S.pc = 0x3501c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35014] = 2

EsoDoom.AotBlocks[0x3501c] = function(S)
        -- 0x0003501c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035020 BGE
        do local a = S.R25; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35028 else S.pc = 0x35024 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3501c] = 2

EsoDoom.AotBlocks[0x35020] = function(S)
        -- 0x00035020 BGE
        do local a = S.R25; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35028 else S.pc = 0x35024 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35020] = 1

EsoDoom.AotBlocks[0x35024] = function(S)
        -- 0x00035024 ADDI
        S.R25 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035028 BGE
        do local a = S.R25; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x351a8 else S.pc = 0x3502c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35024] = 2

EsoDoom.AotBlocks[0x35028] = function(S)
        -- 0x00035028 BGE
        do local a = S.R25; local b = S.R21
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x351a8 else S.pc = 0x3502c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35028] = 1

EsoDoom.AotBlocks[0x3502c] = function(S)
        -- 0x0003502c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 8), 0xFFFFFFFF)
        -- 0x00035030 JAL
        S.R1 = 0x35034
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x3502c] = 2

EsoDoom.AotBlocks[0x35034] = function(S)
        -- 0x00035034 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x00035038 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0003503c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 8), 0xFFFFFFFF)
        -- 0x00035040 JAL
        S.R1 = 0x35044
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x35034] = 4

EsoDoom.AotBlocks[0x35044] = function(S)
        -- 0x00035044 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035048 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x0003504c BEQ
        if S.R6 == S.R10 then S.pc = 0x35090 else S.pc = 0x35050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35044] = 3

EsoDoom.AotBlocks[0x35050] = function(S)
        -- 0x00035050 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00035054 ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00035058 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003505c SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00035060 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x00035064 JAL
        S.R1 = 0x35068
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x35050] = 6

EsoDoom.AotBlocks[0x35068] = function(S)
        -- 0x00035068 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003506c LW
        S.R10 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035070 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00035074 SUB
        S.R10 = BitAnd((S.R10 - S.R22), 0xFFFFFFFF)
        -- 0x00035078 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x0003507c JAL
        S.R1 = 0x35080
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x35068] = 6

EsoDoom.AotBlocks[0x35080] = function(S)
        -- 0x00035080 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035084 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00035088 JAL
        S.R1 = 0x3508c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x35080] = 3

EsoDoom.AotBlocks[0x3508c] = function(S)
        -- 0x0003508c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035090 LW
        S.R10 = S.mem[(S.R19 + (0))] or 0
        -- 0x00035094 LW
        S.R11 = S.mem[(S.R23 + (0))] or 0
        -- 0x00035098 BEQ
        if S.R10 == S.R11 then S.pc = 0x350c0 else S.pc = 0x3509c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3508c] = 4

EsoDoom.AotBlocks[0x35090] = function(S)
        -- 0x00035090 LW
        S.R10 = S.mem[(S.R19 + (0))] or 0
        -- 0x00035094 LW
        S.R11 = S.mem[(S.R23 + (0))] or 0
        -- 0x00035098 BEQ
        if S.R10 == S.R11 then S.pc = 0x350c0 else S.pc = 0x3509c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35090] = 3

EsoDoom.AotBlocks[0x3509c] = function(S)
        -- 0x0003509c LW
        S.R10 = S.mem[(S.R3 + (-144))] or 0
        -- 0x000350a0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000350a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000350a8 SUB
        S.R10 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x000350ac JAL
        S.R1 = 0x350b0
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x3509c] = 5

EsoDoom.AotBlocks[0x350b0] = function(S)
        -- 0x000350b0 LW
        S.R11 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000350b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000350b8 BGE
        do local a = S.R11; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x350c0 else S.pc = 0x350bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x350b0] = 3

EsoDoom.AotBlocks[0x350bc] = function(S)
        -- 0x000350bc SW
        S.mem[(S.R3 + (-152))] = S.R10
        -- 0x000350c0 LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x000350c4 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000350c8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x35180 else S.pc = 0x350cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x350bc] = 4

EsoDoom.AotBlocks[0x350c0] = function(S)
        -- 0x000350c0 LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x000350c4 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000350c8 BNE
        if S.R11 ~= S.R13 then S.pc = 0x35180 else S.pc = 0x350cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x350c0] = 3

EsoDoom.AotBlocks[0x350cc] = function(S)
        -- 0x000350cc LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x000350d0 LW
        S.R14 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000350d4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x351a8 else S.pc = 0x350d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x350cc] = 3

EsoDoom.AotBlocks[0x350d0] = function(S)
        -- 0x000350d0 LW
        S.R14 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000350d4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x351a8 else S.pc = 0x350d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x350d0] = 2

EsoDoom.AotBlocks[0x350d8] = function(S)
        -- 0x000350d8 ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x000350dc ADDI
        S.R26 = BitAnd((S.R26 + (32)), 0xFFFFFFFF)
        -- 0x000350e0 BNE
        if S.R24 ~= S.R0 then S.pc = 0x34f5c else S.pc = 0x350e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350d8] = 3

EsoDoom.AotBlocks[0x350e4] = function(S)
        -- 0x000350e4 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000350e8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000350ec LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000350f0 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000350f4 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000350f8 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000350fc LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00035100 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00035104 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00035108 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003510c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035110 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00035114 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00035118 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003511c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00035120 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x350e4] = 16

EsoDoom.AotBlocks[0x35110] = function(S)
        -- 0x00035110 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00035114 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00035118 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003511c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00035120 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35110] = 5

EsoDoom.AotBlocks[0x35124] = function(S)
        -- 0x00035124 LW
        S.R28 = S.mem[(S.R9 + (12))] or 0
        -- 0x00035128 LW
        S.R27 = S.mem[(S.R10 + (4))] or 0
        -- 0x0003512c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035130 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00035134 BNE
        if S.R28 ~= S.R0 then S.pc = 0x351e8 else S.pc = 0x35138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35124] = 5

EsoDoom.AotBlocks[0x35138] = function(S)
        -- 0x00035138 BEQ
        if S.R8 == S.R14 then S.pc = 0x35340 else S.pc = 0x3513c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35138] = 1

EsoDoom.AotBlocks[0x3513c] = function(S)
        -- 0x0003513c BLT
        do local a = S.R14; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352bc else S.pc = 0x35140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3513c] = 1

EsoDoom.AotBlocks[0x35140] = function(S)
        -- 0x00035140 BEQ
        if S.R10 == S.R14 then S.pc = 0x35348 else S.pc = 0x35144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35140] = 1

EsoDoom.AotBlocks[0x35144] = function(S)
        -- 0x00035144 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00035148 BLT
        do local a = S.R14; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352c8 else S.pc = 0x3514c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35144] = 2

EsoDoom.AotBlocks[0x3514c] = function(S)
        -- 0x0003514c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00035150 JAL
        S.pc = 0x34fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3514c] = 2

EsoDoom.AotBlocks[0x35154] = function(S)
        -- 0x00035154 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00035158 LW
        S.R17 = S.mem[(S.R3 + (-160))] or 0
        -- 0x0003515c LW
        S.R10 = S.mem[(S.R3 + (-156))] or 0
        -- 0x00035160 BNE
        if S.R27 ~= S.R0 then S.pc = 0x3525c else S.pc = 0x35164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35154] = 4

EsoDoom.AotBlocks[0x35158] = function(S)
        -- 0x00035158 LW
        S.R17 = S.mem[(S.R3 + (-160))] or 0
        -- 0x0003515c LW
        S.R10 = S.mem[(S.R3 + (-156))] or 0
        -- 0x00035160 BNE
        if S.R27 ~= S.R0 then S.pc = 0x3525c else S.pc = 0x35164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35158] = 3

EsoDoom.AotBlocks[0x35164] = function(S)
        -- 0x00035164 BEQ
        if S.R22 == S.R13 then S.pc = 0x35358 else S.pc = 0x35168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35164] = 1

EsoDoom.AotBlocks[0x35168] = function(S)
        -- 0x00035168 BLT
        do local a = S.R22; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352d0 else S.pc = 0x3516c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35168] = 1

EsoDoom.AotBlocks[0x3516c] = function(S)
        -- 0x0003516c BEQ
        if S.R22 == S.R10 then S.pc = 0x34fe4 else S.pc = 0x35170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3516c] = 1

EsoDoom.AotBlocks[0x35170] = function(S)
        -- 0x00035170 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x00035174 BLT
        do local a = S.R22; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352dc else S.pc = 0x35178 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35170] = 2

EsoDoom.AotBlocks[0x35178] = function(S)
        -- 0x00035178 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x0003517c JAL
        S.pc = 0x34fe0
        return
end
EsoDoom.AotBlockInsnCounts[0x35178] = 2

EsoDoom.AotBlocks[0x35180] = function(S)
        -- 0x00035180 LW
        S.R10 = S.mem[(S.R3 + (-144))] or 0
        -- 0x00035184 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035188 SUB
        S.R10 = BitAnd((S.R21 - S.R10), 0xFFFFFFFF)
        -- 0x0003518c JAL
        S.R1 = 0x35190
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x35180] = 4

EsoDoom.AotBlocks[0x35190] = function(S)
        -- 0x00035190 LW
        S.R15 = S.mem[(S.R3 + (-148))] or 0
        -- 0x00035194 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x350d0 else S.pc = 0x35198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35190] = 2

EsoDoom.AotBlocks[0x35198] = function(S)
        -- 0x00035198 SW
        S.mem[(S.R3 + (-148))] = S.R10
        -- 0x0003519c LW
        S.R14 = S.mem[(S.R3 + (-152))] or 0
        -- 0x000351a0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000351a4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x350d8 else S.pc = 0x351a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35198] = 4

EsoDoom.AotBlocks[0x351a8] = function(S)
        -- 0x000351a8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000351ac LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000351b0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000351b4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000351b8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x000351bc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x000351c0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x000351c4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x000351c8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000351cc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000351d0 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x000351d4 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000351d8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000351dc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000351e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000351e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351a8] = 16

EsoDoom.AotBlocks[0x351c8] = function(S)
        -- 0x000351c8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x000351cc LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x000351d0 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x000351d4 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x000351d8 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x000351dc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000351e0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000351e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x351c8] = 8

EsoDoom.AotBlocks[0x351e8] = function(S)
        -- 0x000351e8 LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x000351ec SUB
        S.R13 = BitAnd((S.R22 - S.R14), 0xFFFFFFFF)
        -- 0x000351f0 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 16), 0xFFFFFFFF)
        -- 0x000351f4 SUB
        S.R17 = BitAnd((S.R8 - S.R6), 0xFFFFFFFF)
        -- 0x000351f8 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x000351fc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035200 SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00035204 MUL
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035208 MUL
        do local a = S.R13; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003520c BLT
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x352e4 else S.pc = 0x35210 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x351e8] = 10

EsoDoom.AotBlocks[0x35210] = function(S)
        -- 0x00035210 BEQ
        if S.R17 == S.R13 then S.pc = 0x35360 else S.pc = 0x35214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35210] = 1

EsoDoom.AotBlocks[0x35214] = function(S)
        -- 0x00035214 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035218 SUB
        S.R6 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x0003521c SUB
        S.R14 = BitAnd((S.R27 - S.R14), 0xFFFFFFFF)
        -- 0x00035220 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00035224 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00035228 MUL
        do local a = S.R6; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R6 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003522c MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035230 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34fb4 else S.pc = 0x35234 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35214] = 8

EsoDoom.AotBlocks[0x35218] = function(S)
        -- 0x00035218 SUB
        S.R6 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x0003521c SUB
        S.R14 = BitAnd((S.R27 - S.R14), 0xFFFFFFFF)
        -- 0x00035220 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x00035224 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00035228 MUL
        do local a = S.R6; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R6 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003522c MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035230 BLT
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34fb4 else S.pc = 0x35234 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35218] = 7

EsoDoom.AotBlocks[0x35234] = function(S)
        -- 0x00035234 BEQ
        if S.R14 == S.R6 then S.pc = 0x35374 else S.pc = 0x35238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35234] = 1

EsoDoom.AotBlocks[0x35238] = function(S)
        -- 0x00035238 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003523c JAL
        S.pc = 0x34fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x35238] = 2

EsoDoom.AotBlocks[0x35240] = function(S)
        -- 0x00035240 BEQ
        if S.R13 == S.R10 then S.pc = 0x35328 else S.pc = 0x35244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35240] = 1

EsoDoom.AotBlocks[0x35244] = function(S)
        -- 0x00035244 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00035248 BGE
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34fac else S.pc = 0x3524c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35244] = 2

EsoDoom.AotBlocks[0x3524c] = function(S)
        -- 0x0003524c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00035250 JAL
        S.pc = 0x34fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3524c] = 2

EsoDoom.AotBlocks[0x35254] = function(S)
        -- 0x00035254 BNE
        if S.R14 ~= S.R10 then S.pc = 0x35014 else S.pc = 0x35258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35254] = 1

EsoDoom.AotBlocks[0x35258] = function(S)
        -- 0x00035258 JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x35258] = 1

EsoDoom.AotBlocks[0x3525c] = function(S)
        -- 0x0003525c SUB
        S.R13 = BitAnd((S.R13 - S.R8), 0xFFFFFFFF)
        -- 0x00035260 SUB
        S.R14 = BitAnd((S.R14 - S.R22), 0xFFFFFFFF)
        -- 0x00035264 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00035268 SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x0003526c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035270 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00035274 MUL
        do local a = S.R13; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035278 SUB
        S.R10 = BitAnd((S.R10 - S.R8), 0xFFFFFFFF)
        -- 0x0003527c SUB
        S.R17 = BitAnd((S.R17 - S.R22), 0xFFFFFFFF)
        -- 0x00035280 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00035284 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00035288 MUL
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003528c MUL
        do local a = S.R10; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035290 MUL
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035294 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35304 else S.pc = 0x35298 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3525c] = 15

EsoDoom.AotBlocks[0x35298] = function(S)
        -- 0x00035298 BEQ
        if S.R13 == S.R14 then S.pc = 0x35368 else S.pc = 0x3529c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35298] = 1

EsoDoom.AotBlocks[0x3529c] = function(S)
        -- 0x0003529c BLT
        do local a = S.R17; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34fe4 else S.pc = 0x352a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3529c] = 1

EsoDoom.AotBlocks[0x352a0] = function(S)
        -- 0x000352a0 BNE
        if S.R17 ~= S.R10 then S.pc = 0x350d8 else S.pc = 0x352a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x352a0] = 1

EsoDoom.AotBlocks[0x352a4] = function(S)
        -- 0x000352a4 JAL
        S.pc = 0x34fe4
        return
end
EsoDoom.AotBlockInsnCounts[0x352a4] = 1

EsoDoom.AotBlocks[0x352a8] = function(S)
        -- 0x000352a8 BEQ
        if S.R8 == S.R14 then S.pc = 0x34fe4 else S.pc = 0x352ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x352a8] = 1

EsoDoom.AotBlocks[0x352ac] = function(S)
        -- 0x000352ac SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x000352b0 BGE
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34fdc else S.pc = 0x352b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352ac] = 2

EsoDoom.AotBlocks[0x352b4] = function(S)
        -- 0x000352b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x000352b8 JAL
        S.pc = 0x34fe0
        return
end
EsoDoom.AotBlockInsnCounts[0x352b4] = 2

EsoDoom.AotBlocks[0x352bc] = function(S)
        -- 0x000352bc BEQ
        if S.R10 == S.R14 then S.pc = 0x35348 else S.pc = 0x352c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x352bc] = 1

EsoDoom.AotBlocks[0x352c0] = function(S)
        -- 0x000352c0 SLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R17 = (a < b) and 1 or 0 end
        -- 0x000352c4 BGE
        do local a = S.R14; local b = S.R27
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3514c else S.pc = 0x352c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352c0] = 2

EsoDoom.AotBlocks[0x352c8] = function(S)
        -- 0x000352c8 SLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000352cc JAL
        S.pc = 0x34fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x352c8] = 2

EsoDoom.AotBlocks[0x352d0] = function(S)
        -- 0x000352d0 BEQ
        if S.R22 == S.R10 then S.pc = 0x34fe4 else S.pc = 0x352d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x352d0] = 1

EsoDoom.AotBlocks[0x352d4] = function(S)
        -- 0x000352d4 SLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x000352d8 BGE
        do local a = S.R22; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35178 else S.pc = 0x352dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352d4] = 2

EsoDoom.AotBlocks[0x352dc] = function(S)
        -- 0x000352dc SLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000352e0 JAL
        S.pc = 0x34fe0
        return
end
EsoDoom.AotBlockInsnCounts[0x352dc] = 2

EsoDoom.AotBlocks[0x352e4] = function(S)
        -- 0x000352e4 SUB
        S.R6 = BitAnd((S.R10 - S.R6), 0xFFFFFFFF)
        -- 0x000352e8 SUB
        S.R14 = BitAnd((S.R27 - S.R14), 0xFFFFFFFF)
        -- 0x000352ec SRAI
        S.R6 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R6, 16), 0xFFFFFFFF)
        -- 0x000352f0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000352f4 MUL
        do local a = S.R6; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R6 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000352f8 MUL
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000352fc BGE
        do local a = S.R14; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34fb4 else S.pc = 0x35300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x352e4] = 7

EsoDoom.AotBlocks[0x35300] = function(S)
        -- 0x00035300 JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x35300] = 1

EsoDoom.AotBlocks[0x35304] = function(S)
        -- 0x00035304 BGE
        do local a = S.R17; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x34fe4 else S.pc = 0x35308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35304] = 1

EsoDoom.AotBlocks[0x35308] = function(S)
        -- 0x00035308 JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x35308] = 1

EsoDoom.AotBlocks[0x3530c] = function(S)
        -- 0x0003530c LW
        S.R18 = S.mem[(S.R10 + (0))] or 0
        -- 0x00035310 BEQ
        if S.R8 == S.R18 then S.pc = 0x350d8 else S.pc = 0x35314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3530c] = 2

EsoDoom.AotBlocks[0x35314] = function(S)
        -- 0x00035314 LW
        S.R27 = S.mem[(S.R10 + (4))] or 0
        -- 0x00035318 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x0003531c SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x00035320 SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00035324 JAL
        S.pc = 0x35158
        return
end
EsoDoom.AotBlockInsnCounts[0x35314] = 5

EsoDoom.AotBlocks[0x35328] = function(S)
        -- 0x00035328 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x0003532c SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00035330 SUB
        S.R18 = BitAnd((S.R13 - S.R8), 0xFFFFFFFF)
        -- 0x00035334 JAL
        S.pc = 0x35158
        return
end
EsoDoom.AotBlockInsnCounts[0x35328] = 4

EsoDoom.AotBlocks[0x35338] = function(S)
        -- 0x00035338 BNE
        if S.R8 ~= S.R14 then S.pc = 0x34fe4 else S.pc = 0x3533c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35338] = 1

EsoDoom.AotBlocks[0x3533c] = function(S)
        -- 0x0003533c JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x3533c] = 1

EsoDoom.AotBlocks[0x35340] = function(S)
        -- 0x00035340 BNE
        if S.R10 ~= S.R8 then S.pc = 0x34fb4 else S.pc = 0x35344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35340] = 1

EsoDoom.AotBlocks[0x35344] = function(S)
        -- 0x00035344 JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x35344] = 1

EsoDoom.AotBlocks[0x35348] = function(S)
        -- 0x00035348 LW
        S.R13 = S.mem[(S.R9 + (0))] or 0
        -- 0x0003534c SUB
        S.R27 = BitAnd((S.R27 - S.R22), 0xFFFFFFFF)
        -- 0x00035350 SUB
        S.R18 = BitAnd((S.R14 - S.R8), 0xFFFFFFFF)
        -- 0x00035354 JAL
        S.pc = 0x35158
        return
end
EsoDoom.AotBlockInsnCounts[0x35348] = 4

EsoDoom.AotBlocks[0x35358] = function(S)
        -- 0x00035358 BNE
        if S.R10 ~= S.R22 then S.pc = 0x34fe4 else S.pc = 0x3535c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35358] = 1

EsoDoom.AotBlocks[0x3535c] = function(S)
        -- 0x0003535c JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x3535c] = 1

EsoDoom.AotBlocks[0x35360] = function(S)
        -- 0x00035360 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035364 JAL
        S.pc = 0x35218
        return
end
EsoDoom.AotBlockInsnCounts[0x35360] = 2

EsoDoom.AotBlocks[0x35368] = function(S)
        -- 0x00035368 BLT
        do local a = S.R17; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x34fe4 else S.pc = 0x3536c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35368] = 1

EsoDoom.AotBlocks[0x3536c] = function(S)
        -- 0x0003536c BNE
        if S.R17 ~= S.R10 then S.pc = 0x34fe4 else S.pc = 0x35370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3536c] = 1

EsoDoom.AotBlocks[0x35370] = function(S)
        -- 0x00035370 JAL
        S.pc = 0x350d8
        return
end
EsoDoom.AotBlockInsnCounts[0x35370] = 1

EsoDoom.AotBlocks[0x35374] = function(S)
        -- 0x00035374 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035378 JAL
        S.pc = 0x34fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x35374] = 2

EsoDoom.AotBlocks[0x3537c] = function(S)
        -- 0x0003537c SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00035380 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35508 else S.pc = 0x35384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3537c] = 2

EsoDoom.AotBlocks[0x35384] = function(S)
        -- 0x00035384 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00035388 LUI
        S.R11 = 0x49a000
        -- 0x0003538c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00035390 ADDI
        S.R11 = BitAnd((S.R11 + (-104)), 0xFFFFFFFF)
        -- 0x00035394 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00035398 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003539c LW
        S.R15 = S.mem[(S.R3 + (-208))] or 0
        -- 0x000353a0 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x000353a4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000353a8 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000353ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x3544c else S.pc = 0x353b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35384] = 11

EsoDoom.AotBlocks[0x35398] = function(S)
        -- 0x00035398 MUL
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003539c LW
        S.R15 = S.mem[(S.R3 + (-208))] or 0
        -- 0x000353a0 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x000353a4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000353a8 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x000353ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x3544c else S.pc = 0x353b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35398] = 6

EsoDoom.AotBlocks[0x353b0] = function(S)
        -- 0x000353b0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000353b4 BEQ
        if S.R13 == S.R12 then S.pc = 0x353c4 else S.pc = 0x353b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x353b0] = 2

EsoDoom.AotBlocks[0x353b8] = function(S)
        -- 0x000353b8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x000353bc BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35464 else S.pc = 0x353c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x353b8] = 2

EsoDoom.AotBlocks[0x353c0] = function(S)
        -- 0x000353c0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000353c4 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000353c8 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000353cc LHU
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
        -- 0x000353d0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000353d4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000353d8 JAL
        S.R1 = 0x353dc
        S.pc = 0x3537c
        return
end
EsoDoom.AotBlockInsnCounts[0x353c0] = 7

EsoDoom.AotBlocks[0x353c4] = function(S)
        -- 0x000353c4 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000353c8 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000353cc LHU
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
        -- 0x000353d0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000353d4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000353d8 JAL
        S.R1 = 0x353dc
        S.pc = 0x3537c
        return
end
EsoDoom.AotBlockInsnCounts[0x353c4] = 6

EsoDoom.AotBlocks[0x353dc] = function(S)
        -- 0x000353dc BEQ
        if S.R10 == S.R0 then S.pc = 0x3548c else S.pc = 0x353e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x353dc] = 1

EsoDoom.AotBlocks[0x353e0] = function(S)
        -- 0x000353e0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000353e4 LUI
        S.R11 = 0x49a000
        -- 0x000353e8 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000353ec LW
        S.R12 = S.mem[(S.R3 + (-156))] or 0
        -- 0x000353f0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000353f4 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x000353f8 ADDI
        S.R11 = BitAnd((S.R11 + (-104)), 0xFFFFFFFF)
        -- 0x000353fc BNE
        if S.R13 ~= S.R0 then S.pc = 0x3546c else S.pc = 0x35400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x353e0] = 8

EsoDoom.AotBlocks[0x35400] = function(S)
        -- 0x00035400 LW
        S.R29 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035404 BEQ
        if S.R12 == S.R29 then S.pc = 0x35418 else S.pc = 0x35408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35400] = 2

EsoDoom.AotBlocks[0x35408] = function(S)
        -- 0x00035408 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x0003540c BLT
        do local a = S.R29; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35484 else S.pc = 0x35410 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35408] = 2

EsoDoom.AotBlocks[0x35410] = function(S)
        -- 0x00035410 SLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x00035414 BEQ
        if S.R14 == S.R13 then S.pc = 0x3548c else S.pc = 0x35418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35410] = 2

EsoDoom.AotBlocks[0x35414] = function(S)
        -- 0x00035414 BEQ
        if S.R14 == S.R13 then S.pc = 0x3548c else S.pc = 0x35418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35414] = 1

EsoDoom.AotBlocks[0x35418] = function(S)
        -- 0x00035418 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0003541c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00035420 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035424 LHU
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
        -- 0x00035428 SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0003542c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00035430 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35398 else S.pc = 0x35434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35418] = 7

EsoDoom.AotBlocks[0x35434] = function(S)
        -- 0x00035434 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035438 LUI
        S.R15 = 0xffff8000
        -- 0x0003543c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00035440 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00035444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035448 JAL
        S.pc = 0x34ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x35434] = 6

EsoDoom.AotBlocks[0x3544c] = function(S)
        -- 0x0003544c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00035450 LW
        S.R12 = S.mem[(S.R11 + (4))] or 0
        -- 0x00035454 LW
        S.R29 = S.mem[(S.R15 + (4))] or 0
        -- 0x00035458 BNE
        if S.R10 ~= S.R0 then S.pc = 0x35498 else S.pc = 0x3545c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3544c] = 4

EsoDoom.AotBlocks[0x3545c] = function(S)
        -- 0x0003545c BEQ
        if S.R13 == S.R29 then S.pc = 0x35500 else S.pc = 0x35460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3545c] = 1

EsoDoom.AotBlocks[0x35460] = function(S)
        -- 0x00035460 BGE
        do local a = S.R29; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x353c0 else S.pc = 0x35464 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35460] = 1

EsoDoom.AotBlocks[0x35464] = function(S)
        -- 0x00035464 SLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00035468 JAL
        S.pc = 0x353c4
        return
end
EsoDoom.AotBlockInsnCounts[0x35464] = 2

EsoDoom.AotBlocks[0x3546c] = function(S)
        -- 0x0003546c LW
        S.R30 = S.mem[(S.R15 + (12))] or 0
        -- 0x00035470 LW
        S.R29 = S.mem[(S.R3 + (-160))] or 0
        -- 0x00035474 LW
        S.R31 = S.mem[(S.R15 + (4))] or 0
        -- 0x00035478 BNE
        if S.R30 ~= S.R0 then S.pc = 0x354c4 else S.pc = 0x3547c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3546c] = 4

EsoDoom.AotBlocks[0x3547c] = function(S)
        -- 0x0003547c BEQ
        if S.R12 == S.R31 then S.pc = 0x35418 else S.pc = 0x35480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3547c] = 1

EsoDoom.AotBlocks[0x35480] = function(S)
        -- 0x00035480 BLT
        do local a = S.R31; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35410 else S.pc = 0x35484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35480] = 1

EsoDoom.AotBlocks[0x35484] = function(S)
        -- 0x00035484 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00035488 BNE
        if S.R14 ~= S.R13 then S.pc = 0x35418 else S.pc = 0x3548c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35484] = 2

EsoDoom.AotBlocks[0x3548c] = function(S)
        -- 0x0003548c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035490 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035494 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3548c] = 3

EsoDoom.AotBlocks[0x35498] = function(S)
        -- 0x00035498 LW
        S.R30 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003549c SUB
        S.R12 = BitAnd((S.R12 - S.R29), 0xFFFFFFFF)
        -- 0x000354a0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000354a4 SUB
        S.R13 = BitAnd((S.R13 - S.R30), 0xFFFFFFFF)
        -- 0x000354a8 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000354ac SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000354b0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000354b4 MUL
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000354b8 MUL
        do local a = S.R13; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000354bc SLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000354c0 JAL
        S.pc = 0x353c4
        return
end
EsoDoom.AotBlockInsnCounts[0x35498] = 11

EsoDoom.AotBlocks[0x354c4] = function(S)
        -- 0x000354c4 LW
        S.R5 = S.mem[(S.R15 + (0))] or 0
        -- 0x000354c8 SUB
        S.R29 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x000354cc SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R29, 16), 0xFFFFFFFF)
        -- 0x000354d0 SUB
        S.R12 = BitAnd((S.R12 - S.R5), 0xFFFFFFFF)
        -- 0x000354d4 SRAI
        S.R30 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R30, 16), 0xFFFFFFFF)
        -- 0x000354d8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000354dc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x000354e0 MUL
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R29 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000354e4 MUL
        do local a = S.R12; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000354e8 BLT
        do local a = S.R29; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x354f8 else S.pc = 0x354ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x354c4] = 10

EsoDoom.AotBlocks[0x354ec] = function(S)
        -- 0x000354ec BEQ
        if S.R12 == S.R29 then S.pc = 0x35418 else S.pc = 0x354f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x354ec] = 1

EsoDoom.AotBlocks[0x354f0] = function(S)
        -- 0x000354f0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000354f4 JAL
        S.pc = 0x35414
        return
end
EsoDoom.AotBlockInsnCounts[0x354f0] = 2

EsoDoom.AotBlocks[0x354f8] = function(S)
        -- 0x000354f8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000354fc JAL
        S.pc = 0x35414
        return
end
EsoDoom.AotBlockInsnCounts[0x354f8] = 2

EsoDoom.AotBlocks[0x35500] = function(S)
        -- 0x00035500 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035504 JAL
        S.pc = 0x353c4
        return
end
EsoDoom.AotBlockInsnCounts[0x35500] = 2

EsoDoom.AotBlocks[0x35508] = function(S)
        -- 0x00035508 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003550c BNE
        if S.R10 ~= S.R15 then S.pc = 0x35518 else S.pc = 0x35510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35508] = 2

EsoDoom.AotBlocks[0x35510] = function(S)
        -- 0x00035510 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035514 JAL
        S.pc = 0x34ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x35510] = 2

EsoDoom.AotBlocks[0x35518] = function(S)
        -- 0x00035518 LUI
        S.R15 = 0xffff8000
        -- 0x0003551c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00035520 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x00035524 JAL
        S.pc = 0x34ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x35518] = 4

EsoDoom.AotBlocks[0x35528] = function(S)
        -- 0x00035528 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0003552c LW
        S.R16 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00035530 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035534 LUI
        S.R13 = 0xba2e9000
        -- 0x00035538 ADDI
        S.R13 = BitAnd((S.R13 + (-1117)), 0xFFFFFFFF)
        -- 0x0003553c SUB
        S.R15 = BitAnd((S.R15 - S.R16), 0xFFFFFFFF)
        -- 0x00035540 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00035544 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035548 LW
        S.R14 = S.mem[(S.R11 + (52))] or 0
        -- 0x0003554c LW
        S.R17 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00035550 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035554 LW
        S.R12 = S.mem[(S.R3 + (-260))] or 0
        -- 0x00035558 SUB
        S.R14 = BitAnd((S.R14 - S.R16), 0xFFFFFFFF)
        -- 0x0003555c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00035560 MUL
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035564 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035568 MUL
        do local a = S.R15; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003556c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035570 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00035574 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00035578 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0003557c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x00035580 SLL
        S.R15 = BitAnd((S.R13 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00035584 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00035588 BEQ
        if S.R15 == S.R0 then S.pc = 0x355a0 else S.pc = 0x3558c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35528] = 25

EsoDoom.AotBlocks[0x3558c] = function(S)
        -- 0x0003558c LW
        S.R15 = S.mem[(S.R3 + (-168))] or 0
        -- 0x00035590 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035594 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00035598 SW
        S.mem[(S.R3 + (-168))] = S.R15
        -- 0x0003559c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3558c] = 5

EsoDoom.AotBlocks[0x355a0] = function(S)
        -- 0x000355a0 LW
        S.R14 = S.mem[(S.R10 + (68))] or 0
        -- 0x000355a4 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x000355a8 LW
        S.R12 = S.mem[(S.R11 + (20))] or 0
        -- 0x000355ac ADDI
        S.R16 = BitAnd((S.R3 + (-168)), 0xFFFFFFFF)
        -- 0x000355b0 LW
        S.R13 = S.mem[(S.R11 + (68))] or 0
        -- 0x000355b4 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x000355b8 LW
        S.R7 = S.mem[(S.R3 + (-204))] or 0
        -- 0x000355bc LW
        S.R31 = S.mem[(S.R10 + (12))] or 0
        -- 0x000355c0 LW
        S.R29 = S.mem[(S.R11 + (12))] or 0
        -- 0x000355c4 LW
        S.R30 = S.mem[(S.R10 + (16))] or 0
        -- 0x000355c8 LW
        S.R28 = S.mem[(S.R11 + (16))] or 0
        -- 0x000355cc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000355d0 LW
        S.R11 = S.mem[(S.R3 + (-1384))] or 0
        -- 0x000355d4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x000355d8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000355dc ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000355e0 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000355e4 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000355e8 LUI
        S.R14 = 0x49a000
        -- 0x000355ec ADDI
        S.R10 = BitAnd((S.R7 + (-1)), 0xFFFFFFFF)
        -- 0x000355f0 ADDI
        S.R14 = BitAnd((S.R14 + (-104)), 0xFFFFFFFF)
        -- 0x000355f4 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x000355f8 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x000355fc SW
        S.mem[(S.R3 + (-144))] = S.R15
        -- 0x00035600 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00035604 SUB
        S.R17 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x00035608 SUB
        S.R16 = BitAnd((S.R28 - S.R30), 0xFFFFFFFF)
        -- 0x0003560c SW
        S.mem[(S.R3 + (-148))] = S.R13
        -- 0x00035610 SW
        S.mem[(S.R3 + (-152))] = S.R12
        -- 0x00035614 SW
        S.mem[(S.R3 + (-1384))] = S.R11
        -- 0x00035618 SW
        S.mem[(S.R14 + (8))] = S.R17
        -- 0x0003561c SW
        S.mem[(S.R14 + (0))] = S.R31
        -- 0x00035620 SW
        S.mem[(S.R14 + (4))] = S.R30
        -- 0x00035624 SW
        S.mem[(S.R14 + (12))] = S.R16
        -- 0x00035628 SW
        S.mem[(S.R3 + (-156))] = S.R29
        -- 0x0003562c SW
        S.mem[(S.R3 + (-160))] = S.R28
        -- 0x00035630 JAL
        S.pc = 0x3537c
        return
end
EsoDoom.AotBlockInsnCounts[0x355a0] = 37

EsoDoom.AotBlocks[0x35634] = function(S)
        -- 0x00035634 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00035638 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0003563c LUI
        S.R8 = 0x490000
        -- 0x00035640 ADDI
        S.R8 = BitAnd((S.R8 + (-556)), 0xFFFFFFFF)
        -- 0x00035644 LUI
        S.R14 = 0x49a000
        -- 0x00035648 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0003564c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00035650 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x00035654 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00035658 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003565c SW
        S.mem[(S.R3 + (-120))] = S.R14
        -- 0x00035660 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00035664 BEQ
        if S.R15 == S.R18 then S.pc = 0x3575c else S.pc = 0x35668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35634] = 13

EsoDoom.AotBlocks[0x35668] = function(S)
        -- 0x00035668 LUI
        S.R14 = 0x6a000
        -- 0x0003566c SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00035670 SW
        S.mem[(S.R2 + (0))] = S.R22
        -- 0x00035674 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00035678 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0003567c ADDI
        S.R8 = BitAnd((S.R8 + (13)), 0xFFFFFFFF)
        -- 0x00035680 ADDI
        S.R22 = BitAnd((S.R14 + (-1952)), 0xFFFFFFFF)
        -- 0x00035684 ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035688 JAL
        S.pc = 0x356f8
        return
end
EsoDoom.AotBlockInsnCounts[0x35668] = 9

EsoDoom.AotBlocks[0x3568c] = function(S)
        -- 0x0003568c JAL
        S.R1 = 0x35690
        S.pc = 0x3ad2c
        return
end
EsoDoom.AotBlockInsnCounts[0x3568c] = 1

EsoDoom.AotBlocks[0x35690] = function(S)
        -- 0x00035690 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035694 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00035698 BEQ
        if S.R15 == S.R18 then S.pc = 0x356ec else S.pc = 0x3569c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35690] = 3

EsoDoom.AotBlocks[0x3569c] = function(S)
        -- 0x0003569c LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000356a0 JAL
        S.R1 = 0x356a4
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x3569c] = 2

EsoDoom.AotBlocks[0x356a4] = function(S)
        -- 0x000356a4 SW
        S.mem[(S.R21 + (4))] = S.R10
        -- 0x000356a8 LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000356ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000356b0 JAL
        S.R1 = 0x356b4
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x356a4] = 4

EsoDoom.AotBlocks[0x356b4] = function(S)
        -- 0x000356b4 SW
        S.mem[(S.R21 + (8))] = S.R10
        -- 0x000356b8 LW
        S.R15 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000356bc LW
        S.R12 = S.mem[(S.R8 + (-13))] or 0
        -- 0x000356c0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000356c4 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000356c8 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000356cc SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000356d0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000356d4 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x000356d8 BGE
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35734 else S.pc = 0x356dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x356b4] = 10

EsoDoom.AotBlocks[0x356b8] = function(S)
        -- 0x000356b8 LW
        S.R15 = S.mem[(S.R3 + (-120))] or 0
        -- 0x000356bc LW
        S.R12 = S.mem[(S.R8 + (-13))] or 0
        -- 0x000356c0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000356c4 LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x000356c8 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x000356cc SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000356d0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000356d4 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x000356d8 BGE
        do local a = S.R20; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35734 else S.pc = 0x356dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x356b8] = 9

EsoDoom.AotBlocks[0x356dc] = function(S)
        -- 0x000356dc LW
        S.R13 = S.mem[(S.R8 + (11))] or 0
        -- 0x000356e0 ADDI
        S.R14 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x000356e4 SW
        S.mem[(S.R3 + (-120))] = S.R14
        -- 0x000356e8 SW
        S.mem[(S.R15 + (16))] = S.R13
        -- 0x000356ec LW
        S.R15 = S.mem[(S.R8 + (15))] or 0
        -- 0x000356f0 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x000356f4 BEQ
        if S.R15 == S.R18 then S.pc = 0x3574c else S.pc = 0x356f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x356dc] = 7

EsoDoom.AotBlocks[0x356ec] = function(S)
        -- 0x000356ec LW
        S.R15 = S.mem[(S.R8 + (15))] or 0
        -- 0x000356f0 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x000356f4 BEQ
        if S.R15 == S.R18 then S.pc = 0x3574c else S.pc = 0x356f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x356ec] = 3

EsoDoom.AotBlocks[0x356f8] = function(S)
        -- 0x000356f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000356fc ADDI
        S.R19 = BitAnd((S.R8 + (-9)), 0xFFFFFFFF)
        -- 0x00035700 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3568c else S.pc = 0x35704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x356f8] = 3

EsoDoom.AotBlocks[0x35704] = function(S)
        -- 0x00035704 JAL
        S.R1 = 0x35708
        S.pc = 0x4a1fc
        return
end
EsoDoom.AotBlockInsnCounts[0x35704] = 1

EsoDoom.AotBlocks[0x35708] = function(S)
        -- 0x00035708 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0003570c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00035710 BEQ
        if S.R15 == S.R18 then S.pc = 0x356ec else S.pc = 0x35714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35708] = 3

EsoDoom.AotBlocks[0x35714] = function(S)
        -- 0x00035714 LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00035718 JAL
        S.R1 = 0x3571c
        S.pc = 0x3acb0
        return
end
EsoDoom.AotBlockInsnCounts[0x35714] = 2

EsoDoom.AotBlocks[0x3571c] = function(S)
        -- 0x0003571c SW
        S.mem[(S.R21 + (4))] = S.R10
        -- 0x00035720 LW
        S.R21 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00035724 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00035728 JAL
        S.R1 = 0x3572c
        S.pc = 0x3acb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3571c] = 4

EsoDoom.AotBlocks[0x3572c] = function(S)
        -- 0x0003572c SW
        S.mem[(S.R21 + (8))] = S.R10
        -- 0x00035730 JAL
        S.pc = 0x356b8
        return
end
EsoDoom.AotBlockInsnCounts[0x3572c] = 2

EsoDoom.AotBlocks[0x35734] = function(S)
        -- 0x00035734 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00035738 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003573c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00035740 JAL
        S.R1 = 0x35744
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x35734] = 4

EsoDoom.AotBlocks[0x35744] = function(S)
        -- 0x00035744 LW
        S.R15 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00035748 JAL
        S.pc = 0x356dc
        return
end
EsoDoom.AotBlockInsnCounts[0x35744] = 2

EsoDoom.AotBlocks[0x3574c] = function(S)
        -- 0x0003574c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035750 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00035754 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00035758 LW
        S.R22 = S.mem[(S.R2 + (0))] or 0
        -- 0x0003575c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035760 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00035764 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00035768 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003576c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035770 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3574c] = 10

EsoDoom.AotBlocks[0x3575c] = function(S)
        -- 0x0003575c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035760 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00035764 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00035768 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003576c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035770 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3575c] = 6

EsoDoom.AotBlocks[0x35774] = function(S)
        -- 0x00035774 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00035778 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0003577c LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00035780 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00035784 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00035788 LW
        S.R10 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003578c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00035790 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x00035794 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00035798 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003579c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000357a0 LH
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
        -- 0x000357a4 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000357a8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000357ac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000357b0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000357b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35774] = 17

EsoDoom.AotBlocks[0x357b8] = function(S)
        -- 0x000357b8 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000357bc MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000357c0 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000357c4 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000357c8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000357cc LW
        S.R14 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000357d0 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000357d4 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x000357d8 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000357dc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000357e0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000357e4 LH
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
        -- 0x000357e8 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000357ec ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000357f0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000357f4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000357f8 LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x000357fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x357b8] = 18

EsoDoom.AotBlocks[0x35800] = function(S)
        -- 0x00035800 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00035804 MUL
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035808 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003580c SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00035810 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00035814 LW
        S.R15 = S.mem[(S.R15 + (84))] or 0
        -- 0x00035818 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0003581c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035820 LHU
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
        -- 0x00035824 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x4)
        -- 0x00035828 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35800] = 11

EsoDoom.AotBlocks[0x3582c] = function(S)
        -- 0x0003582c LHU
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
        -- 0x00035830 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035834 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00035838 BEQ
        if S.R15 == S.R0 then S.pc = 0x35850 else S.pc = 0x3583c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3582c] = 4

EsoDoom.AotBlocks[0x3583c] = function(S)
        -- 0x0003583c LW
        S.R10 = S.mem[(S.R10 + (48))] or 0
        -- 0x00035840 BEQ
        if S.R10 == S.R11 then S.pc = 0x35848 else S.pc = 0x35844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3583c] = 2

EsoDoom.AotBlocks[0x35844] = function(S)
        -- 0x00035844 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35844] = 1

EsoDoom.AotBlocks[0x35848] = function(S)
        -- 0x00035848 LW
        S.R10 = S.mem[(S.R14 + (52))] or 0
        -- 0x0003584c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35848] = 2

EsoDoom.AotBlocks[0x35850] = function(S)
        -- 0x00035850 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035854 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35850] = 2

EsoDoom.AotBlocks[0x35858] = function(S)
        -- 0x00035858 LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x0003585c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035860 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00035864 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x358a4 else S.pc = 0x35868 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35858] = 4

EsoDoom.AotBlocks[0x35868] = function(S)
        -- 0x00035868 LW
        S.R15 = S.mem[(S.R11 + (84))] or 0
        -- 0x0003586c SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035870 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035874 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035878 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003587c LHU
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
        -- 0x00035880 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035884 BEQ
        if S.R14 == S.R0 then S.pc = 0x358a0 else S.pc = 0x35888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35868] = 8

EsoDoom.AotBlocks[0x35874] = function(S)
        -- 0x00035874 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035878 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0003587c LHU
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
        -- 0x00035880 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035884 BEQ
        if S.R14 == S.R0 then S.pc = 0x358a0 else S.pc = 0x35888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35874] = 5

EsoDoom.AotBlocks[0x35888] = function(S)
        -- 0x00035888 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x0003588c BEQ
        if S.R11 == S.R14 then S.pc = 0x358a8 else S.pc = 0x35890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35888] = 2

EsoDoom.AotBlocks[0x35890] = function(S)
        -- 0x00035890 BEQ
        if S.R14 == S.R0 then S.pc = 0x358a0 else S.pc = 0x35894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35890] = 1

EsoDoom.AotBlocks[0x35894] = function(S)
        -- 0x00035894 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035898 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x358a0 else S.pc = 0x3589c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35894] = 2

EsoDoom.AotBlocks[0x3589c] = function(S)
        -- 0x0003589c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000358a0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35874 else S.pc = 0x358a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3589c] = 2

EsoDoom.AotBlocks[0x358a0] = function(S)
        -- 0x000358a0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35874 else S.pc = 0x358a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358a0] = 1

EsoDoom.AotBlocks[0x358a4] = function(S)
        -- 0x000358a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358a4] = 1

EsoDoom.AotBlocks[0x358a8] = function(S)
        -- 0x000358a8 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x000358ac JAL
        S.pc = 0x35890
        return
end
EsoDoom.AotBlockInsnCounts[0x358a8] = 2

EsoDoom.AotBlocks[0x358b0] = function(S)
        -- 0x000358b0 LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x000358b4 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35908 else S.pc = 0x358b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x358b0] = 2

EsoDoom.AotBlocks[0x358b8] = function(S)
        -- 0x000358b8 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x000358bc SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000358c0 LUI
        S.R11 = 0xfe0c0000
        -- 0x000358c4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000358c8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000358cc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000358d0 LHU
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
        -- 0x000358d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000358d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x358f4 else S.pc = 0x358dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x358b8] = 9

EsoDoom.AotBlocks[0x358c8] = function(S)
        -- 0x000358c8 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000358cc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000358d0 LHU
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
        -- 0x000358d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000358d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x358f4 else S.pc = 0x358dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x358c8] = 5

EsoDoom.AotBlocks[0x358dc] = function(S)
        -- 0x000358dc LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x000358e0 BEQ
        if S.R10 == S.R14 then S.pc = 0x35900 else S.pc = 0x358e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358dc] = 2

EsoDoom.AotBlocks[0x358e4] = function(S)
        -- 0x000358e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x358f4 else S.pc = 0x358e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358e4] = 1

EsoDoom.AotBlocks[0x358e8] = function(S)
        -- 0x000358e8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000358ec BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x358f4 else S.pc = 0x358f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x358e8] = 2

EsoDoom.AotBlocks[0x358f0] = function(S)
        -- 0x000358f0 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000358f4 BNE
        if S.R12 ~= S.R15 then S.pc = 0x358c8 else S.pc = 0x358f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358f0] = 2

EsoDoom.AotBlocks[0x358f4] = function(S)
        -- 0x000358f4 BNE
        if S.R12 ~= S.R15 then S.pc = 0x358c8 else S.pc = 0x358f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358f4] = 1

EsoDoom.AotBlocks[0x358f8] = function(S)
        -- 0x000358f8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000358fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x358f8] = 2

EsoDoom.AotBlocks[0x35900] = function(S)
        -- 0x00035900 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035904 JAL
        S.pc = 0x358e4
        return
end
EsoDoom.AotBlockInsnCounts[0x35900] = 2

EsoDoom.AotBlocks[0x35908] = function(S)
        -- 0x00035908 LUI
        S.R11 = 0xfe0c0000
        -- 0x0003590c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035910 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35908] = 3

EsoDoom.AotBlocks[0x35914] = function(S)
        -- 0x00035914 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00035918 LW
        S.R10 = S.mem[(S.R10 + (80))] or 0
        -- 0x0003591c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35a44 else S.pc = 0x35920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35914] = 3

EsoDoom.AotBlocks[0x35920] = function(S)
        -- 0x00035920 ADDI
        S.R2 = BitAnd((S.R2 + (-144)), 0xFFFFFFFF)
        -- 0x00035924 SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x00035928 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003592c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035930 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035934 ADDI
        S.R28 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00035938 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x0003593c ADDI
        S.R29 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00035940 LW
        S.R14 = S.mem[(S.R16 + (84))] or 0
        -- 0x00035944 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00035948 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003594c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035950 LHU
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
        -- 0x00035954 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035958 BEQ
        if S.R14 == S.R0 then S.pc = 0x35988 else S.pc = 0x3595c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35920] = 15

EsoDoom.AotBlocks[0x35940] = function(S)
        -- 0x00035940 LW
        S.R14 = S.mem[(S.R16 + (84))] or 0
        -- 0x00035944 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00035948 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003594c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035950 LHU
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
        -- 0x00035954 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035958 BEQ
        if S.R14 == S.R0 then S.pc = 0x35988 else S.pc = 0x3595c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35940] = 7

EsoDoom.AotBlocks[0x3595c] = function(S)
        -- 0x0003595c LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035960 BEQ
        if S.R16 == S.R14 then S.pc = 0x359d0 else S.pc = 0x35964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3595c] = 2

EsoDoom.AotBlocks[0x35964] = function(S)
        -- 0x00035964 BEQ
        if S.R14 == S.R0 then S.pc = 0x35988 else S.pc = 0x35968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35964] = 1

EsoDoom.AotBlocks[0x35968] = function(S)
        -- 0x00035968 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0003596c BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35988 else S.pc = 0x35970 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35968] = 2

EsoDoom.AotBlocks[0x35970] = function(S)
        -- 0x00035970 BEQ
        if S.R12 == S.R28 then S.pc = 0x359d8 else S.pc = 0x35974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35970] = 1

EsoDoom.AotBlocks[0x35974] = function(S)
        -- 0x00035974 BEQ
        if S.R12 == S.R29 then S.pc = 0x359e0 else S.pc = 0x35978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35974] = 1

EsoDoom.AotBlocks[0x35978] = function(S)
        -- 0x00035978 SLLI
        S.R14 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0003597c ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00035980 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00035984 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00035988 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003598c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35940 else S.pc = 0x35990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35978] = 6

EsoDoom.AotBlocks[0x35988] = function(S)
        -- 0x00035988 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003598c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35940 else S.pc = 0x35990 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35988] = 2

EsoDoom.AotBlocks[0x35990] = function(S)
        -- 0x00035990 BEQ
        if S.R12 == S.R0 then S.pc = 0x35a34 else S.pc = 0x35994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35990] = 1

EsoDoom.AotBlocks[0x35994] = function(S)
        -- 0x00035994 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035998 LW
        S.R10 = S.mem[(S.R2 + (40))] or 0
        -- 0x0003599c BEQ
        if S.R12 == S.R15 then S.pc = 0x359c4 else S.pc = 0x359a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35994] = 3

EsoDoom.AotBlocks[0x359a0] = function(S)
        -- 0x000359a0 ADDI
        S.R15 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x000359a4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000359a8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000359ac ADDI
        S.R15 = BitAnd((S.R2 + (44)), 0xFFFFFFFF)
        -- 0x000359b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000359b4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000359b8 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x359c0 else S.pc = 0x359bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x359a0] = 7

EsoDoom.AotBlocks[0x359b0] = function(S)
        -- 0x000359b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000359b4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000359b8 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x359c0 else S.pc = 0x359bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x359b0] = 3

EsoDoom.AotBlocks[0x359bc] = function(S)
        -- 0x000359bc ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000359c0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x359b0 else S.pc = 0x359c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359bc] = 2

EsoDoom.AotBlocks[0x359c0] = function(S)
        -- 0x000359c0 BNE
        if S.R12 ~= S.R15 then S.pc = 0x359b0 else S.pc = 0x359c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359c0] = 1

EsoDoom.AotBlocks[0x359c4] = function(S)
        -- 0x000359c4 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x000359c8 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x000359cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x359c4] = 3

EsoDoom.AotBlocks[0x359d0] = function(S)
        -- 0x000359d0 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x000359d4 JAL
        S.pc = 0x35964
        return
end
EsoDoom.AotBlockInsnCounts[0x359d0] = 2

EsoDoom.AotBlocks[0x359d8] = function(S)
        -- 0x000359d8 ADDI
        S.R17 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000359dc JAL
        S.pc = 0x35978
        return
end
EsoDoom.AotBlockInsnCounts[0x359d8] = 2

EsoDoom.AotBlocks[0x359e0] = function(S)
        -- 0x000359e0 LUI
        S.R10 = 0x6a000
        -- 0x000359e4 ADDI
        S.R10 = BitAnd((S.R10 + (-1912)), 0xFFFFFFFF)
        -- 0x000359e8 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x000359ec SW
        S.mem[(S.R2 + (24))] = S.R16
        -- 0x000359f0 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x000359f4 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000359f8 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x000359fc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00035a00 JAL
        S.R1 = 0x35a04
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x359e0] = 9

EsoDoom.AotBlocks[0x35a04] = function(S)
        -- 0x00035a04 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00035a08 LW
        S.R16 = S.mem[(S.R2 + (24))] or 0
        -- 0x00035a0c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00035a10 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035a14 LW
        S.R10 = S.mem[(S.R16 + (80))] or 0
        -- 0x00035a18 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035a1c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00035a20 LW
        S.R11 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035a24 ADDI
        S.R28 = BitAnd((S.R0 + (21)), 0xFFFFFFFF)
        -- 0x00035a28 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x00035a2c ADDI
        S.R29 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00035a30 JAL
        S.pc = 0x35978
        return
end
EsoDoom.AotBlockInsnCounts[0x35a04] = 12

EsoDoom.AotBlocks[0x35a34] = function(S)
        -- 0x00035a34 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00035a38 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035a3c ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00035a40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a34] = 4

EsoDoom.AotBlocks[0x35a44] = function(S)
        -- 0x00035a44 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035a48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a44] = 2

EsoDoom.AotBlocks[0x35a4c] = function(S)
        -- 0x00035a4c LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035a50 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35aa8 else S.pc = 0x35a54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a4c] = 2

EsoDoom.AotBlocks[0x35a54] = function(S)
        -- 0x00035a54 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x00035a58 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035a5c LUI
        S.R11 = 0x80000000
        -- 0x00035a60 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035a64 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00035a68 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035a6c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035a70 LHU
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
        -- 0x00035a74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035a78 BEQ
        if S.R14 == S.R0 then S.pc = 0x35a94 else S.pc = 0x35a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a54] = 10

EsoDoom.AotBlocks[0x35a68] = function(S)
        -- 0x00035a68 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035a6c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035a70 LHU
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
        -- 0x00035a74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035a78 BEQ
        if S.R14 == S.R0 then S.pc = 0x35a94 else S.pc = 0x35a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a68] = 5

EsoDoom.AotBlocks[0x35a7c] = function(S)
        -- 0x00035a7c LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035a80 BEQ
        if S.R10 == S.R14 then S.pc = 0x35aa0 else S.pc = 0x35a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a7c] = 2

EsoDoom.AotBlocks[0x35a84] = function(S)
        -- 0x00035a84 BEQ
        if S.R14 == S.R0 then S.pc = 0x35a94 else S.pc = 0x35a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a84] = 1

EsoDoom.AotBlocks[0x35a88] = function(S)
        -- 0x00035a88 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00035a8c BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35a94 else S.pc = 0x35a90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a88] = 2

EsoDoom.AotBlocks[0x35a90] = function(S)
        -- 0x00035a90 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035a94 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35a68 else S.pc = 0x35a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a90] = 2

EsoDoom.AotBlocks[0x35a94] = function(S)
        -- 0x00035a94 BNE
        if S.R12 ~= S.R15 then S.pc = 0x35a68 else S.pc = 0x35a98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a94] = 1

EsoDoom.AotBlocks[0x35a98] = function(S)
        -- 0x00035a98 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035a9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35a98] = 2

EsoDoom.AotBlocks[0x35aa0] = function(S)
        -- 0x00035aa0 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035aa4 JAL
        S.pc = 0x35a84
        return
end
EsoDoom.AotBlockInsnCounts[0x35aa0] = 2

EsoDoom.AotBlocks[0x35aa8] = function(S)
        -- 0x00035aa8 LUI
        S.R11 = 0x80000000
        -- 0x00035aac ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00035ab0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035ab4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35aa8] = 4

EsoDoom.AotBlocks[0x35ab8] = function(S)
        -- 0x00035ab8 LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035abc BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35b10 else S.pc = 0x35ac0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ab8] = 2

EsoDoom.AotBlocks[0x35ac0] = function(S)
        -- 0x00035ac0 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x00035ac4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035ac8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035acc ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035ad0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035ad4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035ad8 LHU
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
        -- 0x00035adc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035ae0 BEQ
        if S.R14 == S.R0 then S.pc = 0x35afc else S.pc = 0x35ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ac0] = 9

EsoDoom.AotBlocks[0x35ad0] = function(S)
        -- 0x00035ad0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035ad4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035ad8 LHU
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
        -- 0x00035adc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035ae0 BEQ
        if S.R14 == S.R0 then S.pc = 0x35afc else S.pc = 0x35ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ad0] = 5

EsoDoom.AotBlocks[0x35ae4] = function(S)
        -- 0x00035ae4 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035ae8 BEQ
        if S.R10 == S.R14 then S.pc = 0x35b08 else S.pc = 0x35aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ae4] = 2

EsoDoom.AotBlocks[0x35aec] = function(S)
        -- 0x00035aec BEQ
        if S.R14 == S.R0 then S.pc = 0x35afc else S.pc = 0x35af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35aec] = 1

EsoDoom.AotBlocks[0x35af0] = function(S)
        -- 0x00035af0 LW
        S.R14 = S.mem[(S.R14 + (4))] or 0
        -- 0x00035af4 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35afc else S.pc = 0x35af8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35af0] = 2

EsoDoom.AotBlocks[0x35af8] = function(S)
        -- 0x00035af8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035afc BNE
        if S.R12 ~= S.R15 then S.pc = 0x35ad0 else S.pc = 0x35b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35af8] = 2

EsoDoom.AotBlocks[0x35afc] = function(S)
        -- 0x00035afc BNE
        if S.R12 ~= S.R15 then S.pc = 0x35ad0 else S.pc = 0x35b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35afc] = 1

EsoDoom.AotBlocks[0x35b00] = function(S)
        -- 0x00035b00 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035b04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b00] = 2

EsoDoom.AotBlocks[0x35b08] = function(S)
        -- 0x00035b08 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035b0c JAL
        S.pc = 0x35aec
        return
end
EsoDoom.AotBlockInsnCounts[0x35b08] = 2

EsoDoom.AotBlocks[0x35b10] = function(S)
        -- 0x00035b10 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035b14 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035b18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b10] = 3

EsoDoom.AotBlocks[0x35b1c] = function(S)
        -- 0x00035b1c LW
        S.R12 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00035b20 ADDI
        S.R14 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00035b24 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35b60 else S.pc = 0x35b28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b1c] = 3

EsoDoom.AotBlocks[0x35b28] = function(S)
        -- 0x00035b28 ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00035b2c MUL
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00035b30 LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x00035b34 LH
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
        -- 0x00035b38 ADDI
        S.R15 = BitAnd((S.R15 + (104)), 0xFFFFFFFF)
        -- 0x00035b3c ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00035b40 JAL
        S.pc = 0x35b4c
        return
end
EsoDoom.AotBlockInsnCounts[0x35b28] = 7

EsoDoom.AotBlocks[0x35b44] = function(S)
        -- 0x00035b44 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00035b48 BEQ
        if S.R14 == S.R12 then S.pc = 0x35b60 else S.pc = 0x35b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b44] = 2

EsoDoom.AotBlocks[0x35b4c] = function(S)
        -- 0x00035b4c LH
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
        -- 0x00035b50 ADDI
        S.R15 = BitAnd((S.R15 + (88)), 0xFFFFFFFF)
        -- 0x00035b54 BNE
        if S.R13 ~= S.R10 then S.pc = 0x35b44 else S.pc = 0x35b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b4c] = 3

EsoDoom.AotBlocks[0x35b58] = function(S)
        -- 0x00035b58 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035b5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b58] = 2

EsoDoom.AotBlocks[0x35b60] = function(S)
        -- 0x00035b60 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00035b64 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035b68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b60] = 3

EsoDoom.AotBlocks[0x35b6c] = function(S)
        -- 0x00035b6c LW
        S.R12 = S.mem[(S.R10 + (80))] or 0
        -- 0x00035b70 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35bb0 else S.pc = 0x35b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b6c] = 2

EsoDoom.AotBlocks[0x35b74] = function(S)
        -- 0x00035b74 LW
        S.R15 = S.mem[(S.R10 + (84))] or 0
        -- 0x00035b78 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00035b7c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00035b80 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035b84 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035b88 LHU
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
        -- 0x00035b8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035b90 BEQ
        if S.R14 == S.R0 then S.pc = 0x35bac else S.pc = 0x35b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b74] = 8

EsoDoom.AotBlocks[0x35b80] = function(S)
        -- 0x00035b80 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00035b84 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00035b88 LHU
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
        -- 0x00035b8c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00035b90 BEQ
        if S.R14 == S.R0 then S.pc = 0x35bac else S.pc = 0x35b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b80] = 5

EsoDoom.AotBlocks[0x35b94] = function(S)
        -- 0x00035b94 LW
        S.R14 = S.mem[(S.R13 + (48))] or 0
        -- 0x00035b98 BEQ
        if S.R10 == S.R14 then S.pc = 0x35bb8 else S.pc = 0x35b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b94] = 2

EsoDoom.AotBlocks[0x35b9c] = function(S)
        -- 0x00035b9c BEQ
        if S.R14 == S.R0 then S.pc = 0x35bac else S.pc = 0x35ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35b9c] = 1

EsoDoom.AotBlocks[0x35ba0] = function(S)
        -- 0x00035ba0 LH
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
        -- 0x00035ba4 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x35bac else S.pc = 0x35ba8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ba0] = 2

EsoDoom.AotBlocks[0x35ba8] = function(S)
        -- 0x00035ba8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00035bac BNE
        if S.R12 ~= S.R15 then S.pc = 0x35b80 else S.pc = 0x35bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35ba8] = 2

EsoDoom.AotBlocks[0x35bac] = function(S)
        -- 0x00035bac BNE
        if S.R12 ~= S.R15 then S.pc = 0x35b80 else S.pc = 0x35bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bac] = 1

EsoDoom.AotBlocks[0x35bb0] = function(S)
        -- 0x00035bb0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00035bb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bb0] = 2

EsoDoom.AotBlocks[0x35bb8] = function(S)
        -- 0x00035bb8 LW
        S.R14 = S.mem[(S.R13 + (52))] or 0
        -- 0x00035bbc JAL
        S.pc = 0x35b9c
        return
end
EsoDoom.AotBlockInsnCounts[0x35bb8] = 2

EsoDoom.AotBlocks[0x35bc0] = function(S)
        -- 0x00035bc0 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00035bc4 LW
        S.R16 = S.mem[(S.R12 + (132))] or 0
        -- 0x00035bc8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00035bcc SLLI
        S.R10 = BitAnd((S.R10 * 64), 0xFFFFFFFF)
        -- 0x00035bd0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00035bd4 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00035bd8 BEQ
        if S.R16 == S.R0 then S.pc = 0x35c08 else S.pc = 0x35bdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bc0] = 7

EsoDoom.AotBlocks[0x35bdc] = function(S)
        -- 0x00035bdc LH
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
        -- 0x00035be0 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00035be4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035be8 ADDI
        S.R10 = BitAnd((S.R0 + (141)), 0xFFFFFFFF)
        -- 0x00035bec BLTU
        if S.R10 < S.R13 then S.pc = 0x35c20 else S.pc = 0x35bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bdc] = 5

EsoDoom.AotBlocks[0x35be0] = function(S)
        -- 0x00035be0 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00035be4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035be8 ADDI
        S.R10 = BitAnd((S.R0 + (141)), 0xFFFFFFFF)
        -- 0x00035bec BLTU
        if S.R10 < S.R13 then S.pc = 0x35c20 else S.pc = 0x35bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35be0] = 4

EsoDoom.AotBlocks[0x35bf0] = function(S)
        -- 0x00035bf0 LUI
        S.R13 = 0x6b000
        -- 0x00035bf4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00035bf8 ADDI
        S.R13 = BitAnd((S.R13 + (300)), 0xFFFFFFFF)
        -- 0x00035bfc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00035c00 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00035c04 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35bf0] = 6

EsoDoom.AotBlocks[0x35c08] = function(S)
        -- 0x00035c08 LW
        S.R14 = S.mem[(S.R12 + (88))] or 0
        -- 0x00035c0c ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00035c10 BEQ
        if S.R14 == S.R13 then S.pc = 0x35c20 else S.pc = 0x35c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c08] = 3

EsoDoom.AotBlocks[0x35c14] = function(S)
        -- 0x00035c14 ADDI
        S.R14 = BitAnd((S.R14 + (-31)), 0xFFFFFFFF)
        -- 0x00035c18 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035c1c BLTU
        if S.R10 < S.R14 then S.pc = 0x35c2c else S.pc = 0x35c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c14] = 3

EsoDoom.AotBlocks[0x35c20] = function(S)
        -- 0x00035c20 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035c24 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035c28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c20] = 3

EsoDoom.AotBlocks[0x35c2c] = function(S)
        -- 0x00035c2c LH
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
        -- 0x00035c30 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x00035c34 BEQ
        if S.R14 == S.R13 then S.pc = 0x36104 else S.pc = 0x35c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c2c] = 3

EsoDoom.AotBlocks[0x35c38] = function(S)
        -- 0x00035c38 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x35c6c else S.pc = 0x35c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c38] = 1

EsoDoom.AotBlocks[0x35c3c] = function(S)
        -- 0x00035c3c ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00035c40 BEQ
        if S.R14 == S.R13 then S.pc = 0x3611c else S.pc = 0x35c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c3c] = 2

EsoDoom.AotBlocks[0x35c44] = function(S)
        -- 0x00035c44 ADDI
        S.R13 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00035c48 BEQ
        if S.R14 == S.R13 then S.pc = 0x35d0c else S.pc = 0x35c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c44] = 2

EsoDoom.AotBlocks[0x35c4c] = function(S)
        -- 0x00035c4c BNE
        if S.R14 ~= S.R10 then S.pc = 0x35c20 else S.pc = 0x35c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c4c] = 1

EsoDoom.AotBlocks[0x35c50] = function(S)
        -- 0x00035c50 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035c54 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035c58 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035c5c JAL
        S.R1 = 0x35c60
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35c50] = 4

EsoDoom.AotBlocks[0x35c54] = function(S)
        -- 0x00035c54 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035c58 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035c5c JAL
        S.R1 = 0x35c60
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35c54] = 3

EsoDoom.AotBlocks[0x35c60] = function(S)
        -- 0x00035c60 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035c64 SH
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
        -- 0x00035c68 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35c60] = 3

EsoDoom.AotBlocks[0x35c6c] = function(S)
        -- 0x00035c6c ADDI
        S.R13 = BitAnd((S.R0 + (97)), 0xFFFFFFFF)
        -- 0x00035c70 BEQ
        if S.R14 == S.R13 then S.pc = 0x35cf8 else S.pc = 0x35c74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c6c] = 2

EsoDoom.AotBlocks[0x35c74] = function(S)
        -- 0x00035c74 ADDI
        S.R13 = BitAnd((S.R14 + (-125)), 0xFFFFFFFF)
        -- 0x00035c78 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00035c7c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00035c80 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035c84 BGEU
        if S.R10 >= S.R13 then S.pc = 0x35be0 else S.pc = 0x35c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35c74] = 5

EsoDoom.AotBlocks[0x35c88] = function(S)
        -- 0x00035c88 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35c88] = 1

EsoDoom.AotBlocks[0x35c8c] = function(S)
        -- 0x00035c8c ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035c90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035c94 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035c98 JAL
        S.R1 = 0x35c9c
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x35c8c] = 4

EsoDoom.AotBlocks[0x35c90] = function(S)
        -- 0x00035c90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035c94 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035c98 JAL
        S.R1 = 0x35c9c
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x35c90] = 3

EsoDoom.AotBlocks[0x35c9c] = function(S)
        -- 0x00035c9c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035ca0 SH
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
        -- 0x00035ca4 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35c9c] = 3

EsoDoom.AotBlocks[0x35ca8] = function(S)
        -- 0x00035ca8 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00035cac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035cb0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035cb4 JAL
        S.R1 = 0x35cb8
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35ca8] = 4

EsoDoom.AotBlocks[0x35cac] = function(S)
        -- 0x00035cac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035cb0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035cb4 JAL
        S.R1 = 0x35cb8
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35cac] = 3

EsoDoom.AotBlocks[0x35cb8] = function(S)
        -- 0x00035cb8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035cbc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035cc0 SH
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
        -- 0x00035cc4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035cc8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cb8] = 5

EsoDoom.AotBlocks[0x35ccc] = function(S)
        -- 0x00035ccc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035cd0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035cd4 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00035cd8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035cdc JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35ccc] = 5

EsoDoom.AotBlocks[0x35ce0] = function(S)
        -- 0x00035ce0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ce4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ce8 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035cec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035cf0 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35ce0] = 5

EsoDoom.AotBlocks[0x35cf4] = function(S)
        -- 0x00035cf4 BNE
        if S.R16 ~= S.R0 then S.pc = 0x35c20 else S.pc = 0x35cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x35cf4] = 1

EsoDoom.AotBlocks[0x35cf8] = function(S)
        -- 0x00035cf8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035cfc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d00 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035d04 JAL
        S.pc = 0x38d08
        return
end
EsoDoom.AotBlockInsnCounts[0x35cf8] = 4

EsoDoom.AotBlocks[0x35d08] = function(S)
        -- 0x00035d08 BNE
        if S.R16 ~= S.R0 then S.pc = 0x35c20 else S.pc = 0x35d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x35d08] = 1

EsoDoom.AotBlocks[0x35d0c] = function(S)
        -- 0x00035d0c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d10 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d14 JAL
        S.R1 = 0x35d18
        S.pc = 0x38d08
        return
end
EsoDoom.AotBlockInsnCounts[0x35d0c] = 3

EsoDoom.AotBlocks[0x35d18] = function(S)
        -- 0x00035d18 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035d1c SH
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
        -- 0x00035d20 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35d18] = 3

EsoDoom.AotBlocks[0x35d24] = function(S)
        -- 0x00035d24 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035d28 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035d2c JAL
        S.pc = 0x17fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x35d24] = 3

EsoDoom.AotBlocks[0x35d30] = function(S)
        -- 0x00035d30 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035d34 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035d38 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d3c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d40 JAL
        S.R1 = 0x35d44
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x35d30] = 5

EsoDoom.AotBlocks[0x35d38] = function(S)
        -- 0x00035d38 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d3c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035d40 JAL
        S.R1 = 0x35d44
        S.pc = 0x2b868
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
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35d44] = 3

EsoDoom.AotBlocks[0x35d50] = function(S)
        -- 0x00035d50 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035d54 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d58 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035d5c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035d60 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035d64 JAL
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x35d50] = 6

EsoDoom.AotBlocks[0x35d68] = function(S)
        -- 0x00035d68 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035d6c JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x35d68] = 2

EsoDoom.AotBlocks[0x35d70] = function(S)
        -- 0x00035d70 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035d74 JAL
        S.pc = 0x35c54
        return
end
EsoDoom.AotBlockInsnCounts[0x35d70] = 2

EsoDoom.AotBlocks[0x35d78] = function(S)
        -- 0x00035d78 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00035d7c JAL
        S.pc = 0x35c54
        return
end
EsoDoom.AotBlockInsnCounts[0x35d78] = 2

EsoDoom.AotBlocks[0x35d80] = function(S)
        -- 0x00035d80 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035d84 JAL
        S.pc = 0x35c54
        return
end
EsoDoom.AotBlockInsnCounts[0x35d80] = 2

EsoDoom.AotBlocks[0x35d88] = function(S)
        -- 0x00035d88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035d8c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035d90 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035d94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035d98 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35d88] = 5

EsoDoom.AotBlocks[0x35d9c] = function(S)
        -- 0x00035d9c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035da0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035da4 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00035da8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035dac JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35d9c] = 5

EsoDoom.AotBlocks[0x35db0] = function(S)
        -- 0x00035db0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035db4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035db8 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035dbc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035dc0 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35db0] = 5

EsoDoom.AotBlocks[0x35dc4] = function(S)
        -- 0x00035dc4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035dc8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035dcc JAL
        S.R1 = 0x35dd0
        S.pc = 0x2685c
        return
end
EsoDoom.AotBlockInsnCounts[0x35dc4] = 3

EsoDoom.AotBlocks[0x35dd0] = function(S)
        -- 0x00035dd0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035dd4 SH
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
        -- 0x00035dd8 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35dd0] = 3

EsoDoom.AotBlocks[0x35ddc] = function(S)
        -- 0x00035ddc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035de0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035de4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035de8 JAL
        S.R1 = 0x35dec
        S.pc = 0x24ce4
        return
end
EsoDoom.AotBlockInsnCounts[0x35ddc] = 4

EsoDoom.AotBlocks[0x35de0] = function(S)
        -- 0x00035de0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035de4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035de8 JAL
        S.R1 = 0x35dec
        S.pc = 0x24ce4
        return
end
EsoDoom.AotBlockInsnCounts[0x35de0] = 3

EsoDoom.AotBlocks[0x35dec] = function(S)
        -- 0x00035dec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035df0 SH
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
        -- 0x00035df4 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35dec] = 3

EsoDoom.AotBlocks[0x35df8] = function(S)
        -- 0x00035df8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035dfc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e00 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035e04 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e08 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35df8] = 5

EsoDoom.AotBlocks[0x35e0c] = function(S)
        -- 0x00035e0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e10 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e14 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00035e18 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e1c JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35e0c] = 5

EsoDoom.AotBlocks[0x35e20] = function(S)
        -- 0x00035e20 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e24 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e28 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035e2c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035e30 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e34 JAL
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x35e20] = 6

EsoDoom.AotBlocks[0x35e38] = function(S)
        -- 0x00035e38 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e3c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e40 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00035e44 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e48 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35e38] = 5

EsoDoom.AotBlocks[0x35e4c] = function(S)
        -- 0x00035e4c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e50 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e54 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00035e58 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e5c JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35e4c] = 5

EsoDoom.AotBlocks[0x35e60] = function(S)
        -- 0x00035e60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e64 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e68 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035e6c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e70 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35e60] = 5

EsoDoom.AotBlocks[0x35e74] = function(S)
        -- 0x00035e74 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e78 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e7c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035e80 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e84 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35e74] = 5

EsoDoom.AotBlocks[0x35e88] = function(S)
        -- 0x00035e88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035e8c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035e90 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035e94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035e98 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35e88] = 5

EsoDoom.AotBlocks[0x35e9c] = function(S)
        -- 0x00035e9c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ea0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ea4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ea8 JAL
        S.pc = 0x2bb40
        return
end
EsoDoom.AotBlockInsnCounts[0x35e9c] = 4

EsoDoom.AotBlocks[0x35eac] = function(S)
        -- 0x00035eac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035eb0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035eb4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035eb8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035ebc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ec0 JAL
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x35eac] = 6

EsoDoom.AotBlocks[0x35ec4] = function(S)
        -- 0x00035ec4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ec8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ecc ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035ed0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ed4 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35ec4] = 5

EsoDoom.AotBlocks[0x35ed8] = function(S)
        -- 0x00035ed8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035edc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ee0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00035ee4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035ee8 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35ed8] = 5

EsoDoom.AotBlocks[0x35eec] = function(S)
        -- 0x00035eec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035ef0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ef4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035ef8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035efc JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35eec] = 5

EsoDoom.AotBlocks[0x35f00] = function(S)
        -- 0x00035f00 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f04 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035f0c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f10 JAL
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x35f00] = 5

EsoDoom.AotBlocks[0x35f14] = function(S)
        -- 0x00035f14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f18 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f1c ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00035f20 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f24 JAL
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x35f14] = 5

EsoDoom.AotBlocks[0x35f28] = function(S)
        -- 0x00035f28 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f2c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f30 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00035f34 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f38 JAL
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x35f28] = 5

EsoDoom.AotBlocks[0x35f3c] = function(S)
        -- 0x00035f3c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f40 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f44 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00035f48 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f4c JAL
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x35f3c] = 5

EsoDoom.AotBlocks[0x35f50] = function(S)
        -- 0x00035f50 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f54 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f58 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00035f5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f60 JAL
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x35f50] = 5

EsoDoom.AotBlocks[0x35f64] = function(S)
        -- 0x00035f64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f68 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00035f70 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f74 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35f64] = 5

EsoDoom.AotBlocks[0x35f78] = function(S)
        -- 0x00035f78 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f7c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f80 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035f84 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f88 JAL
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x35f78] = 5

EsoDoom.AotBlocks[0x35f8c] = function(S)
        -- 0x00035f8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035f90 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035f94 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035f98 JAL
        S.pc = 0x1f974
        return
end
EsoDoom.AotBlockInsnCounts[0x35f8c] = 4

EsoDoom.AotBlocks[0x35f9c] = function(S)
        -- 0x00035f9c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035fa0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fa4 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00035fa8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035fac JAL
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x35f9c] = 5

EsoDoom.AotBlocks[0x35fb0] = function(S)
        -- 0x00035fb0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00035fb4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fb8 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00035fbc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00035fc0 JAL
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x35fb0] = 5

EsoDoom.AotBlocks[0x35fc4] = function(S)
        -- 0x00035fc4 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00035fc8 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x35fc4] = 2

EsoDoom.AotBlocks[0x35fcc] = function(S)
        -- 0x00035fcc ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00035fd0 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x35fcc] = 2

EsoDoom.AotBlocks[0x35fd4] = function(S)
        -- 0x00035fd4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035fd8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035fdc JAL
        S.R1 = 0x35fe0
        S.pc = 0x1f974
        return
end
EsoDoom.AotBlockInsnCounts[0x35fd4] = 3

EsoDoom.AotBlocks[0x35fe0] = function(S)
        -- 0x00035fe0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00035fe4 SH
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
        -- 0x00035fe8 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x35fe0] = 3

EsoDoom.AotBlocks[0x35fec] = function(S)
        -- 0x00035fec ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00035ff0 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x35fec] = 2

EsoDoom.AotBlocks[0x35ff4] = function(S)
        -- 0x00035ff4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00035ff8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00035ffc JAL
        S.R1 = 0x36000
        S.pc = 0x2bb40
        return
end
EsoDoom.AotBlockInsnCounts[0x35ff4] = 3

EsoDoom.AotBlocks[0x36000] = function(S)
        -- 0x00036000 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036004 SH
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
        -- 0x00036008 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x36000] = 3

EsoDoom.AotBlocks[0x3600c] = function(S)
        -- 0x0003600c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036010 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036014 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x3600c] = 3

EsoDoom.AotBlocks[0x36018] = function(S)
        -- 0x00036018 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003601c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036020 JAL
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x36018] = 3

EsoDoom.AotBlocks[0x36024] = function(S)
        -- 0x00036024 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036028 JAL
        S.pc = 0x35c90
        return
end
EsoDoom.AotBlockInsnCounts[0x36024] = 2

EsoDoom.AotBlocks[0x3602c] = function(S)
        -- 0x0003602c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036030 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036034 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036038 JAL
        S.R1 = 0x3603c
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x3602c] = 4

EsoDoom.AotBlocks[0x3603c] = function(S)
        -- 0x0003603c LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036040 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036044 JAL
        S.R1 = 0x36048
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x3603c] = 3

EsoDoom.AotBlocks[0x36048] = function(S)
        -- 0x00036048 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003604c SH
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
        -- 0x00036050 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x36048] = 3

EsoDoom.AotBlocks[0x36054] = function(S)
        -- 0x00036054 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036058 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x36054] = 2

EsoDoom.AotBlocks[0x3605c] = function(S)
        -- 0x0003605c ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00036060 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x3605c] = 2

EsoDoom.AotBlocks[0x36064] = function(S)
        -- 0x00036064 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036068 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x36064] = 2

EsoDoom.AotBlocks[0x3606c] = function(S)
        -- 0x0003606c ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00036070 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036074 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036078 JAL
        S.R1 = 0x3607c
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x3606c] = 4

EsoDoom.AotBlocks[0x36070] = function(S)
        -- 0x00036070 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036074 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036078 JAL
        S.R1 = 0x3607c
        S.pc = 0x26930
        return
end
EsoDoom.AotBlockInsnCounts[0x36070] = 3

EsoDoom.AotBlocks[0x3607c] = function(S)
        -- 0x0003607c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036080 SH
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
        -- 0x00036084 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x3607c] = 3

EsoDoom.AotBlocks[0x36088] = function(S)
        -- 0x00036088 ADDI
        S.R11 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003608c JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x36088] = 2

EsoDoom.AotBlocks[0x36090] = function(S)
        -- 0x00036090 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036094 JAL
        S.pc = 0x35c90
        return
end
EsoDoom.AotBlockInsnCounts[0x36090] = 2

EsoDoom.AotBlocks[0x36098] = function(S)
        -- 0x00036098 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003609c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000360a0 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x36098] = 3

EsoDoom.AotBlocks[0x360a4] = function(S)
        -- 0x000360a4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000360a8 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x360a4] = 2

EsoDoom.AotBlocks[0x360ac] = function(S)
        -- 0x000360ac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000360b0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000360b4 JAL
        S.R1 = 0x360b8
        S.pc = 0x26754
        return
end
EsoDoom.AotBlockInsnCounts[0x360ac] = 3

EsoDoom.AotBlocks[0x360b8] = function(S)
        -- 0x000360b8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000360bc SH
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
        -- 0x000360c0 JAL
        S.pc = 0x35c20
        return
end
EsoDoom.AotBlockInsnCounts[0x360b8] = 3

EsoDoom.AotBlocks[0x360c4] = function(S)
        -- 0x000360c4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000360c8 JAL
        S.pc = 0x35c54
        return
end
EsoDoom.AotBlockInsnCounts[0x360c4] = 2

EsoDoom.AotBlocks[0x360cc] = function(S)
        -- 0x000360cc ADDI
        S.R11 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000360d0 JAL
        S.pc = 0x36070
        return
end
EsoDoom.AotBlockInsnCounts[0x360cc] = 2

EsoDoom.AotBlocks[0x360d4] = function(S)
        -- 0x000360d4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000360d8 JAL
        S.pc = 0x36070
        return
end
EsoDoom.AotBlockInsnCounts[0x360d4] = 2

EsoDoom.AotBlocks[0x360dc] = function(S)
        -- 0x000360dc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000360e0 JAL
        S.pc = 0x35de0
        return
end
EsoDoom.AotBlockInsnCounts[0x360dc] = 2

EsoDoom.AotBlocks[0x360e4] = function(S)
        -- 0x000360e4 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000360e8 JAL
        S.pc = 0x35c90
        return
end
EsoDoom.AotBlockInsnCounts[0x360e4] = 2

EsoDoom.AotBlocks[0x360ec] = function(S)
        -- 0x000360ec ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000360f0 JAL
        S.pc = 0x35cac
        return
end
EsoDoom.AotBlockInsnCounts[0x360ec] = 2

EsoDoom.AotBlocks[0x360f4] = function(S)
        -- 0x000360f4 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000360f8 JAL
        S.pc = 0x35c54
        return
end
EsoDoom.AotBlockInsnCounts[0x360f4] = 2

EsoDoom.AotBlocks[0x360fc] = function(S)
        -- 0x000360fc ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036100 JAL
        S.pc = 0x35c54
        return
end
EsoDoom.AotBlockInsnCounts[0x360fc] = 2

EsoDoom.AotBlocks[0x36104] = function(S)
        -- 0x00036104 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036108 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0003610c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036110 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036114 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036118 JAL
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x36104] = 6

EsoDoom.AotBlocks[0x3611c] = function(S)
        -- 0x0003611c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036120 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036124 JAL
        S.pc = 0x35d38
        return
end
EsoDoom.AotBlockInsnCounts[0x3611c] = 3

EsoDoom.AotBlocks[0x36128] = function(S)
        -- 0x00036128 LW
        S.R13 = S.mem[(S.R10 + (132))] or 0
        -- 0x0003612c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036130 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00036134 LH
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
        -- 0x00036138 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0003613c BEQ
        if S.R13 == S.R0 then S.pc = 0x361a4 else S.pc = 0x36140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36128] = 6

EsoDoom.AotBlocks[0x36140] = function(S)
        -- 0x00036140 ADDI
        S.R13 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x00036144 BEQ
        if S.R14 == S.R13 then S.pc = 0x361b8 else S.pc = 0x36148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36140] = 2

EsoDoom.AotBlocks[0x36148] = function(S)
        -- 0x00036148 ADDI
        S.R13 = BitAnd((S.R0 + (47)), 0xFFFFFFFF)
        -- 0x0003614c BEQ
        if S.R14 == S.R13 then S.pc = 0x3617c else S.pc = 0x36150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36148] = 2

EsoDoom.AotBlocks[0x36150] = function(S)
        -- 0x00036150 ADDI
        S.R13 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00036154 BNE
        if S.R14 ~= S.R13 then S.pc = 0x361ac else S.pc = 0x36158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36150] = 2

EsoDoom.AotBlocks[0x36158] = function(S)
        -- 0x00036158 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0003615c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036160 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00036164 JAL
        S.R1 = 0x36168
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x36158] = 4

EsoDoom.AotBlocks[0x36168] = function(S)
        -- 0x00036168 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0003616c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036170 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036174 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036178 JAL
        S.pc = 0x36c2c
        return
end
EsoDoom.AotBlockInsnCounts[0x36168] = 5

EsoDoom.AotBlocks[0x3617c] = function(S)
        -- 0x0003617c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036180 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036184 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036188 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0003618c JAL
        S.R1 = 0x36190
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x3617c] = 5

EsoDoom.AotBlocks[0x36190] = function(S)
        -- 0x00036190 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036194 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036198 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003619c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000361a0 JAL
        S.pc = 0x36c2c
        return
end
EsoDoom.AotBlockInsnCounts[0x36190] = 5

EsoDoom.AotBlocks[0x361a4] = function(S)
        -- 0x000361a4 ADDI
        S.R13 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x000361a8 BEQ
        if S.R14 == S.R13 then S.pc = 0x361b8 else S.pc = 0x361ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x361a4] = 2

EsoDoom.AotBlocks[0x361ac] = function(S)
        -- 0x000361ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000361b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000361b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x361ac] = 3

EsoDoom.AotBlocks[0x361b8] = function(S)
        -- 0x000361b8 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000361bc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000361c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000361c4 JAL
        S.R1 = 0x361c8
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x361b8] = 4

EsoDoom.AotBlocks[0x361c8] = function(S)
        -- 0x000361c8 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x000361cc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000361d0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000361d4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000361d8 JAL
        S.pc = 0x36c2c
        return
end
EsoDoom.AotBlockInsnCounts[0x361c8] = 5

EsoDoom.AotBlocks[0x361dc] = function(S)
        -- 0x000361dc LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x000361e0 LW
        S.R15 = S.mem[(S.R13 + (52))] or 0
        -- 0x000361e4 LW
        S.R12 = S.mem[(S.R13 + (20))] or 0
        -- 0x000361e8 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000361ec LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x000361f0 BEQ
        if S.R12 == S.R15 then S.pc = 0x361f8 else S.pc = 0x361f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x361dc] = 6

EsoDoom.AotBlocks[0x361f4] = function(S)
        -- 0x000361f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x361f4] = 1

EsoDoom.AotBlocks[0x361f8] = function(S)
        -- 0x000361f8 LH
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
        -- 0x000361fc ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00036200 ADDI
        S.R15 = BitAnd((S.R11 + (-4)), 0xFFFFFFFF)
        -- 0x00036204 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00036208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0003620c BLTU
        if S.R12 < S.R15 then S.pc = 0x362fc else S.pc = 0x36210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x361f8] = 6

EsoDoom.AotBlocks[0x36210] = function(S)
        -- 0x00036210 LUI
        S.R12 = 0x6b000
        -- 0x00036214 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00036218 ADDI
        S.R12 = BitAnd((S.R12 + (868)), 0xFFFFFFFF)
        -- 0x0003621c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00036220 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036224 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036228 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0003622c ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00036230 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36210] = 9

EsoDoom.AotBlocks[0x36234] = function(S)
        -- 0x00036234 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036238 LUI
        S.R10 = 0x6a000
        -- 0x0003623c ADDI
        S.R10 = BitAnd((S.R10 + (-1844)), 0xFFFFFFFF)
        -- 0x00036240 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036244 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x36234] = 5

EsoDoom.AotBlocks[0x36248] = function(S)
        -- 0x00036248 LW
        S.R15 = S.mem[(S.R10 + (64))] or 0
        -- 0x0003624c BNE
        if S.R15 ~= S.R0 then S.pc = 0x36334 else S.pc = 0x36250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36248] = 2

EsoDoom.AotBlocks[0x36250] = function(S)
        -- 0x00036250 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00036254 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x00036258 BEQ
        if S.R15 == S.R0 then S.pc = 0x36308 else S.pc = 0x3625c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36250] = 3

EsoDoom.AotBlocks[0x3625c] = function(S)
        -- 0x0003625c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036260 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036264 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3625c] = 3

EsoDoom.AotBlocks[0x36268] = function(S)
        -- 0x00036268 LW
        S.R14 = S.mem[(S.R10 + (204))] or 0
        -- 0x0003626c LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x00036270 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffd)
        -- 0x00036274 SW
        S.mem[(S.R10 + (204))] = S.R14
        -- 0x00036278 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x0003627c BEQ
        if S.R15 == S.R0 then S.pc = 0x36314 else S.pc = 0x36280 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36268] = 6

EsoDoom.AotBlocks[0x36280] = function(S)
        -- 0x00036280 LW
        S.R14 = S.mem[(S.R16 + (40))] or 0
        -- 0x00036284 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00036288 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3625c else S.pc = 0x3628c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36280] = 3

EsoDoom.AotBlocks[0x3628c] = function(S)
        -- 0x0003628c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036290 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036294 JAL
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x3628c] = 3

EsoDoom.AotBlocks[0x36298] = function(S)
        -- 0x00036298 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x0003629c LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x000362a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000362a4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000362a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x3625c else S.pc = 0x362ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x36298] = 5

EsoDoom.AotBlocks[0x362ac] = function(S)
        -- 0x000362ac ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000362b0 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000362b4 JAL
        S.pc = 0x362e8
        return
end
EsoDoom.AotBlockInsnCounts[0x362ac] = 3

EsoDoom.AotBlocks[0x362b8] = function(S)
        -- 0x000362b8 LW
        S.R15 = S.mem[(S.R10 + (220))] or 0
        -- 0x000362bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000362c0 SW
        S.mem[(S.R10 + (220))] = S.R15
        -- 0x000362c4 SH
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
        -- 0x000362c8 JAL
        S.pc = 0x3625c
        return
end
EsoDoom.AotBlockInsnCounts[0x362b8] = 5

EsoDoom.AotBlocks[0x362cc] = function(S)
        -- 0x000362cc LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000362d0 LW
        S.R14 = S.mem[(S.R10 + (64))] or 0
        -- 0x000362d4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x000362d8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000362dc BNE
        if S.R15 ~= S.R0 then S.pc = 0x3625c else S.pc = 0x362e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x362cc] = 5

EsoDoom.AotBlocks[0x362e0] = function(S)
        -- 0x000362e0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000362e4 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000362e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000362ec ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000362f0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000362f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000362f8 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x362e0] = 7

EsoDoom.AotBlocks[0x362e8] = function(S)
        -- 0x000362e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000362ec ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000362f0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000362f4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000362f8 JAL
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x362e8] = 5

EsoDoom.AotBlocks[0x362fc] = function(S)
        -- 0x000362fc LUI
        S.R10 = 0x6a000
        -- 0x00036300 ADDI
        S.R10 = BitAnd((S.R10 + (-1844)), 0xFFFFFFFF)
        -- 0x00036304 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x362fc] = 3

EsoDoom.AotBlocks[0x36308] = function(S)
        -- 0x00036308 LW
        S.R10 = S.mem[(S.R16 + (0))] or 0
        -- 0x0003630c ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00036310 JAL
        S.pc = 0x362e8
        return
end
EsoDoom.AotBlockInsnCounts[0x36308] = 3

EsoDoom.AotBlocks[0x36314] = function(S)
        -- 0x00036314 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00036318 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003631c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00036320 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036324 ADDI
        S.R13 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00036328 JAL
        S.R1 = 0x3632c
        S.pc = 0x25fcc
        return
end
EsoDoom.AotBlockInsnCounts[0x36314] = 6

EsoDoom.AotBlocks[0x3632c] = function(S)
        -- 0x0003632c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036330 JAL
        S.pc = 0x36280
        return
end
EsoDoom.AotBlockInsnCounts[0x3632c] = 2

EsoDoom.AotBlocks[0x36334] = function(S)
        -- 0x00036334 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00036338 JAL
        S.R1 = 0x3633c
        S.pc = 0x1f524
        return
end
EsoDoom.AotBlockInsnCounts[0x36334] = 2

EsoDoom.AotBlocks[0x3633c] = function(S)
        -- 0x0003633c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00036340 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036344 BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36250 else S.pc = 0x36348 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3633c] = 3

EsoDoom.AotBlocks[0x36348] = function(S)
        -- 0x00036348 JAL
        S.pc = 0x3625c
        return
end
EsoDoom.AotBlockInsnCounts[0x36348] = 1

EsoDoom.AotBlocks[0x3634c] = function(S)
        -- 0x0003634c LW
        S.R14 = S.mem[(S.R3 + (-124))] or 0
        -- 0x00036350 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00036354 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00036358 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003635c BEQ
        if S.R14 == S.R15 then S.pc = 0x36534 else S.pc = 0x36360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3634c] = 5

EsoDoom.AotBlocks[0x36360] = function(S)
        -- 0x00036360 LW
        S.R29 = S.mem[(S.R3 + (-120))] or 0
        -- 0x00036364 LUI
        S.R14 = 0x49a000
        -- 0x00036368 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x0003636c BGEU
        if S.R14 >= S.R29 then S.pc = 0x363fc else S.pc = 0x36370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36360] = 4

EsoDoom.AotBlocks[0x36370] = function(S)
        -- 0x00036370 LW
        S.R31 = S.mem[(S.R3 + (-44))] or 0
        -- 0x00036374 LW
        S.R30 = S.mem[(S.R3 + (-48))] or 0
        -- 0x00036378 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x0003637c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x363f4 else S.pc = 0x36380 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36370] = 4

EsoDoom.AotBlocks[0x36378] = function(S)
        -- 0x00036378 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x0003637c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x363f4 else S.pc = 0x36380 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36378] = 2

EsoDoom.AotBlocks[0x36380] = function(S)
        -- 0x00036380 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00036384 SLLI
        S.R10 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00036388 ADD
        S.R16 = BitAnd((S.R30 + S.R10), 0xFFFFFFFF)
        -- 0x0003638c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00036390 ADD
        S.R10 = BitAnd((S.R31 + S.R10), 0xFFFFFFFF)
        -- 0x00036394 JAL
        S.pc = 0x363b8
        return
end
EsoDoom.AotBlockInsnCounts[0x36380] = 6

EsoDoom.AotBlocks[0x36398] = function(S)
        -- 0x00036398 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x0003639c LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x000363a0 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x000363a4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000363a8 ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x000363ac ADD
        S.R15 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000363b0 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x363f4 else S.pc = 0x363b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36398] = 7

EsoDoom.AotBlocks[0x363b4] = function(S)
        -- 0x000363b4 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000363b8 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000363bc LW
        S.R6 = S.mem[(S.R14 + (16))] or 0
        -- 0x000363c0 LW
        S.R17 = S.mem[(S.R14 + (0))] or 0
        -- 0x000363c4 DIV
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
        -- 0x000363c8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000363cc REM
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
        -- 0x000363d0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000363d4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x36398 else S.pc = 0x363d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x363b4] = 9

EsoDoom.AotBlocks[0x363b8] = function(S)
        -- 0x000363b8 LW
        S.R15 = S.mem[(S.R3 + (-112))] or 0
        -- 0x000363bc LW
        S.R6 = S.mem[(S.R14 + (16))] or 0
        -- 0x000363c0 LW
        S.R17 = S.mem[(S.R14 + (0))] or 0
        -- 0x000363c4 DIV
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
        -- 0x000363c8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000363cc REM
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
        -- 0x000363d0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000363d4 BNE
        if S.R17 ~= S.R0 then S.pc = 0x36398 else S.pc = 0x363d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x363b8] = 8

EsoDoom.AotBlocks[0x363d8] = function(S)
        -- 0x000363d8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000363dc LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x000363e0 LW
        S.R11 = S.mem[(S.R14 + (12))] or 0
        -- 0x000363e4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000363e8 ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x000363ec ADD
        S.R15 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000363f0 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x363b4 else S.pc = 0x363f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x363d8] = 7

EsoDoom.AotBlocks[0x363f4] = function(S)
        -- 0x000363f4 ADDI
        S.R14 = BitAnd((S.R14 + (20)), 0xFFFFFFFF)
        -- 0x000363f8 BLTU
        if S.R14 < S.R29 then S.pc = 0x36378 else S.pc = 0x363fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x363f4] = 2

EsoDoom.AotBlocks[0x363fc] = function(S)
        -- 0x000363fc LH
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
        -- 0x00036400 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36434 else S.pc = 0x36404 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x363fc] = 2

EsoDoom.AotBlocks[0x36404] = function(S)
        -- 0x00036404 LUI
        S.R15 = 0x49a000
        -- 0x00036408 LW
        S.R16 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003640c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036410 ADDI
        S.R15 = BitAnd((S.R15 + (-88)), 0xFFFFFFFF)
        -- 0x00036414 ADD
        S.R12 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00036418 ADDI
        S.R11 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0003641c LUI
        S.R10 = 0x10000
        -- 0x00036420 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036424 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00036428 LH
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
        -- 0x0003642c BEQ
        if S.R13 == S.R11 then S.pc = 0x364d8 else S.pc = 0x36430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36404] = 11

EsoDoom.AotBlocks[0x36420] = function(S)
        -- 0x00036420 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036424 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00036428 LH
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
        -- 0x0003642c BEQ
        if S.R13 == S.R11 then S.pc = 0x364d8 else S.pc = 0x36430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36420] = 4

EsoDoom.AotBlocks[0x36430] = function(S)
        -- 0x00036430 BNE
        if S.R12 ~= S.R15 then S.pc = 0x36420 else S.pc = 0x36434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36430] = 1

EsoDoom.AotBlocks[0x36434] = function(S)
        -- 0x00036434 LUI
        S.R15 = 0x49a000
        -- 0x00036438 ADDI
        S.R15 = BitAnd((S.R15 + (808)), 0xFFFFFFFF)
        -- 0x0003643c ADDI
        S.R12 = BitAnd((S.R15 + (320)), 0xFFFFFFFF)
        -- 0x00036440 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036444 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036448 JAL
        S.pc = 0x36494
        return
end
EsoDoom.AotBlockInsnCounts[0x36434] = 6

EsoDoom.AotBlocks[0x3644c] = function(S)
        -- 0x0003644c BEQ
        if S.R14 == S.R10 then S.pc = 0x3650c else S.pc = 0x36450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3644c] = 1

EsoDoom.AotBlocks[0x36450] = function(S)
        -- 0x00036450 BNE
        if S.R14 ~= S.R0 then S.pc = 0x36478 else S.pc = 0x36454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36450] = 1

EsoDoom.AotBlocks[0x36454] = function(S)
        -- 0x00036454 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036458 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x0003645c LW
        S.R6 = S.mem[(S.R15 + (8))] or 0
        -- 0x00036460 LH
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
        -- 0x00036464 SLLI
        S.R14 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00036468 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0003646c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036470 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00036474 SH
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
        -- 0x00036478 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003647c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036480 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00036484 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00036488 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x0003648c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036490 BEQ
        if S.R12 == S.R15 then S.pc = 0x36500 else S.pc = 0x36494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36454] = 16

EsoDoom.AotBlocks[0x36478] = function(S)
        -- 0x00036478 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0003647c SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036480 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x00036484 SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00036488 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x0003648c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036490 BEQ
        if S.R12 == S.R15 then S.pc = 0x36500 else S.pc = 0x36494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36478] = 7

EsoDoom.AotBlocks[0x3648c] = function(S)
        -- 0x0003648c ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036490 BEQ
        if S.R12 == S.R15 then S.pc = 0x36500 else S.pc = 0x36494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3648c] = 2

EsoDoom.AotBlocks[0x36494] = function(S)
        -- 0x00036494 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00036498 ADDI
        S.R13 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0003649c BEQ
        if S.R14 == S.R0 then S.pc = 0x3648c else S.pc = 0x364a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36494] = 3

EsoDoom.AotBlocks[0x364a0] = function(S)
        -- 0x000364a0 SW
        S.mem[(S.R15 + (12))] = S.R13
        -- 0x000364a4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x3648c else S.pc = 0x364a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x364a0] = 2

EsoDoom.AotBlocks[0x364a8] = function(S)
        -- 0x000364a8 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000364ac BNE
        if S.R14 ~= S.R11 then S.pc = 0x3644c else S.pc = 0x364b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x364a8] = 2

EsoDoom.AotBlocks[0x364b0] = function(S)
        -- 0x000364b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000364b4 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000364b8 LW
        S.R6 = S.mem[(S.R15 + (8))] or 0
        -- 0x000364bc LH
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
        -- 0x000364c0 SLLI
        S.R14 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x000364c4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000364c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000364cc ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000364d0 SH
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
        -- 0x000364d4 JAL
        S.pc = 0x36478
        return
end
EsoDoom.AotBlockInsnCounts[0x364b0] = 10

EsoDoom.AotBlocks[0x364d8] = function(S)
        -- 0x000364d8 LH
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
        -- 0x000364dc SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000364e0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000364e4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000364e8 ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x000364ec LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x000364f0 ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x000364f4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x000364f8 BNE
        if S.R12 ~= S.R15 then S.pc = 0x36420 else S.pc = 0x364fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x364d8] = 9

EsoDoom.AotBlocks[0x364fc] = function(S)
        -- 0x000364fc JAL
        S.pc = 0x36434
        return
end
EsoDoom.AotBlockInsnCounts[0x364fc] = 1

EsoDoom.AotBlocks[0x36500] = function(S)
        -- 0x00036500 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036504 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00036508 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36500] = 3

EsoDoom.AotBlocks[0x3650c] = function(S)
        -- 0x0003650c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036510 LW
        S.R13 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00036514 LW
        S.R6 = S.mem[(S.R15 + (8))] or 0
        -- 0x00036518 LH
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
        -- 0x0003651c SLLI
        S.R14 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00036520 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00036524 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036528 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0003652c SH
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
        -- 0x00036530 JAL
        S.pc = 0x36478
        return
end
EsoDoom.AotBlockInsnCounts[0x3650c] = 10

EsoDoom.AotBlocks[0x36534] = function(S)
        -- 0x00036534 LW
        S.R15 = S.mem[(S.R3 + (-128))] or 0
        -- 0x00036538 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0003653c SW
        S.mem[(S.R3 + (-128))] = S.R15
        -- 0x00036540 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36360 else S.pc = 0x36544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36534] = 4

EsoDoom.AotBlocks[0x36544] = function(S)
        -- 0x00036544 JAL
        S.R1 = 0x36548
        S.pc = 0x17fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x36544] = 1

EsoDoom.AotBlocks[0x36548] = function(S)
        -- 0x00036548 JAL
        S.pc = 0x36360
        return
end
EsoDoom.AotBlockInsnCounts[0x36548] = 1

EsoDoom.AotBlocks[0x3654c] = function(S)
        -- 0x0003654c ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00036550 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00036554 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036558 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0003655c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00036560 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00036564 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00036568 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0003656c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00036570 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00036574 LUI
        S.R18 = 0x24000
        -- 0x00036578 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0003657c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00036580 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00036584 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00036588 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0003658c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00036590 ADDI
        S.R9 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00036594 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00036598 ADDI
        S.R18 = BitAnd((S.R18 + (-528)), 0xFFFFFFFF)
        -- 0x0003659c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000365a0 ADDI
        S.R23 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x000365a4 ADDI
        S.R19 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x000365a8 BGE
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x365f0 else S.pc = 0x365ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3654c] = 24

EsoDoom.AotBlocks[0x365ac] = function(S)
        -- 0x000365ac MUL
        do local a = S.R15; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000365b0 LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000365b4 LH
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
        -- 0x000365b8 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000365bc ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000365c0 JAL
        S.pc = 0x365d0
        return
end
EsoDoom.AotBlockInsnCounts[0x365ac] = 6

EsoDoom.AotBlocks[0x365c4] = function(S)
        -- 0x000365c4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000365c8 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000365cc BEQ
        if S.R9 == S.R14 then S.pc = 0x365f0 else S.pc = 0x365d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x365c4] = 3

EsoDoom.AotBlocks[0x365d0] = function(S)
        -- 0x000365d0 LH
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
        -- 0x000365d4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x365c4 else S.pc = 0x365d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x365d0] = 2

EsoDoom.AotBlocks[0x365d8] = function(S)
        -- 0x000365d8 LW
        S.R15 = S.mem[(S.R8 + (76))] or 0
        -- 0x000365dc BEQ
        if S.R15 == S.R0 then S.pc = 0x3662c else S.pc = 0x365e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x365d8] = 2

EsoDoom.AotBlocks[0x365e0] = function(S)
        -- 0x000365e0 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000365e4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000365e8 ADDI
        S.R9 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000365ec BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x365ac else S.pc = 0x365f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x365e0] = 4

EsoDoom.AotBlocks[0x365e4] = function(S)
        -- 0x000365e4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000365e8 ADDI
        S.R9 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000365ec BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x365ac else S.pc = 0x365f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x365e4] = 3

EsoDoom.AotBlocks[0x365f0] = function(S)
        -- 0x000365f0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000365f4 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x000365f8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000365fc LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00036600 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00036604 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00036608 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0003660c LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00036610 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00036614 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00036618 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0003661c LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00036620 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036624 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00036628 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x365f0] = 15

EsoDoom.AotBlocks[0x3662c] = function(S)
        -- 0x0003662c LW
        S.R15 = S.mem[(S.R8 + (84))] or 0
        -- 0x00036630 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036634 LHU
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
        -- 0x00036638 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0003663c BEQ
        if S.R15 == S.R0 then S.pc = 0x36704 else S.pc = 0x36640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3662c] = 5

EsoDoom.AotBlocks[0x36640] = function(S)
        -- 0x00036640 LW
        S.R21 = S.mem[(S.R14 + (48))] or 0
        -- 0x00036644 BEQ
        if S.R21 == S.R8 then S.pc = 0x36728 else S.pc = 0x36648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36640] = 2

EsoDoom.AotBlocks[0x36648] = function(S)
        -- 0x00036648 BEQ
        if S.R21 == S.R0 then S.pc = 0x36704 else S.pc = 0x3664c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36648] = 1

EsoDoom.AotBlocks[0x3664c] = function(S)
        -- 0x0003664c LW
        S.R13 = S.mem[(S.R21 + (80))] or 0
        -- 0x00036650 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x366f8 else S.pc = 0x36654 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3664c] = 2

EsoDoom.AotBlocks[0x36654] = function(S)
        -- 0x00036654 LW
        S.R14 = S.mem[(S.R21 + (84))] or 0
        -- 0x00036658 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003665c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036660 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00036664 BEQ
        if S.R15 == S.R8 then S.pc = 0x36730 else S.pc = 0x36668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36654] = 5

EsoDoom.AotBlocks[0x3665c] = function(S)
        -- 0x0003665c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036660 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00036664 BEQ
        if S.R15 == S.R8 then S.pc = 0x36730 else S.pc = 0x36668 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3665c] = 3

EsoDoom.AotBlocks[0x36668] = function(S)
        -- 0x00036668 BEQ
        if S.R15 == S.R0 then S.pc = 0x36744 else S.pc = 0x3666c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36668] = 1

EsoDoom.AotBlocks[0x3666c] = function(S)
        -- 0x0003666c LW
        S.R26 = S.mem[(S.R15 + (0))] or 0
        -- 0x00036670 LH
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
        -- 0x00036674 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036678 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0003667c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00036680 JAL
        S.R1 = 0x36684
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3666c] = 6

EsoDoom.AotBlocks[0x36674] = function(S)
        -- 0x00036674 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036678 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0003667c ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00036680 JAL
        S.R1 = 0x36684
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x36674] = 4

EsoDoom.AotBlocks[0x36684] = function(S)
        -- 0x00036684 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00036688 JAL
        S.R1 = 0x3668c
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x36684] = 2

EsoDoom.AotBlocks[0x3668c] = function(S)
        -- 0x0003668c SW
        S.mem[(S.R21 + (76))] = S.R20
        -- 0x00036690 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036694 SW
        S.mem[(S.R20 + (20))] = S.R21
        -- 0x00036698 LUI
        S.R21 = 0x8000
        -- 0x0003669c SW
        S.mem[(S.R20 + (24))] = S.R15
        -- 0x000366a0 SH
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
        -- 0x000366a4 SW
        S.mem[(S.R20 + (8))] = S.R18
        -- 0x000366a8 SW
        S.mem[(S.R20 + (12))] = S.R19
        -- 0x000366ac SW
        S.mem[(S.R20 + (16))] = S.R0
        -- 0x000366b0 SW
        S.mem[(S.R20 + (28))] = S.R0
        -- 0x000366b4 SW
        S.mem[(S.R20 + (36))] = S.R26
        -- 0x000366b8 SW
        S.mem[(S.R20 + (40))] = S.R21
        -- 0x000366bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000366c0 ADDI
        S.R11 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000366c4 ADDI
        S.R10 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000366c8 JAL
        S.R1 = 0x366cc
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x3668c] = 16

EsoDoom.AotBlocks[0x366cc] = function(S)
        -- 0x000366cc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000366d0 JAL
        S.R1 = 0x366d4
        S.pc = 0x38f30
        return
end
EsoDoom.AotBlockInsnCounts[0x366cc] = 2

EsoDoom.AotBlocks[0x366d4] = function(S)
        -- 0x000366d4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000366d8 SW
        S.mem[(S.R8 + (76))] = S.R20
        -- 0x000366dc SW
        S.mem[(S.R20 + (8))] = S.R18
        -- 0x000366e0 SW
        S.mem[(S.R20 + (12))] = S.R0
        -- 0x000366e4 SW
        S.mem[(S.R20 + (16))] = S.R0
        -- 0x000366e8 SW
        S.mem[(S.R20 + (20))] = S.R8
        -- 0x000366ec SW
        S.mem[(S.R20 + (40))] = S.R21
        -- 0x000366f0 SW
        S.mem[(S.R20 + (36))] = S.R26
        -- 0x000366f4 SW
        S.mem[(S.R20 + (24))] = S.R15
        -- 0x000366f8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000366fc ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00036700 JAL
        S.pc = 0x365e4
        return
end
EsoDoom.AotBlockInsnCounts[0x366d4] = 12

EsoDoom.AotBlocks[0x366f8] = function(S)
        -- 0x000366f8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000366fc ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00036700 JAL
        S.pc = 0x365e4
        return
end
EsoDoom.AotBlockInsnCounts[0x366f8] = 3

EsoDoom.AotBlocks[0x366fc] = function(S)
        -- 0x000366fc ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00036700 JAL
        S.pc = 0x365e4
        return
end
EsoDoom.AotBlockInsnCounts[0x366fc] = 2

EsoDoom.AotBlocks[0x36704] = function(S)
        -- 0x00036704 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00036708 LUI
        S.R10 = 0x6a000
        -- 0x0003670c ADDI
        S.R10 = BitAnd((S.R10 + (-1800)), 0xFFFFFFFF)
        -- 0x00036710 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00036714 ADDI
        S.R12 = BitAnd((S.R0 + (91)), 0xFFFFFFFF)
        -- 0x00036718 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003671c JAL
        S.R1 = 0x36720
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x36704] = 7

EsoDoom.AotBlocks[0x36720] = function(S)
        -- 0x00036720 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036724 JAL
        S.pc = 0x365f0
        return
end
EsoDoom.AotBlockInsnCounts[0x36720] = 2

EsoDoom.AotBlocks[0x36728] = function(S)
        -- 0x00036728 LW
        S.R21 = S.mem[(S.R14 + (52))] or 0
        -- 0x0003672c JAL
        S.pc = 0x36648
        return
end
EsoDoom.AotBlockInsnCounts[0x36728] = 2

EsoDoom.AotBlocks[0x36730] = function(S)
        -- 0x00036730 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00036734 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00036738 BNE
        if S.R12 ~= S.R13 then S.pc = 0x3665c else S.pc = 0x3673c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36730] = 3

EsoDoom.AotBlocks[0x3673c] = function(S)
        -- 0x0003673c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036740 JAL
        S.pc = 0x366fc
        return
end
EsoDoom.AotBlockInsnCounts[0x3673c] = 2

EsoDoom.AotBlocks[0x36744] = function(S)
        -- 0x00036744 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00036748 LUI
        S.R10 = 0x6a000
        -- 0x0003674c ADDI
        S.R10 = BitAnd((S.R10 + (-1708)), 0xFFFFFFFF)
        -- 0x00036750 LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00036754 ADDI
        S.R12 = BitAnd((S.R0 + (118)), 0xFFFFFFFF)
        -- 0x00036758 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003675c JAL
        S.R1 = 0x36760
        S.pc = 0x52f04
        return
end
EsoDoom.AotBlockInsnCounts[0x36744] = 7

EsoDoom.AotBlocks[0x36760] = function(S)
        -- 0x00036760 LW
        S.R13 = S.mem[(S.R3 + (-1388))] or 0
        -- 0x00036764 BNE
        if S.R13 ~= S.R0 then S.pc = 0x36774 else S.pc = 0x36768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36760] = 2

EsoDoom.AotBlocks[0x36768] = function(S)
        -- 0x00036768 LH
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
        -- 0x0003676c LW
        S.R26 = S.mem[(S.R3 + (-136))] or 0
        -- 0x00036770 JAL
        S.pc = 0x36674
        return
end
EsoDoom.AotBlockInsnCounts[0x36768] = 3

EsoDoom.AotBlocks[0x3676c] = function(S)
        -- 0x0003676c LW
        S.R26 = S.mem[(S.R3 + (-136))] or 0
        -- 0x00036770 JAL
        S.pc = 0x36674
        return
end
EsoDoom.AotBlockInsnCounts[0x3676c] = 2

EsoDoom.AotBlocks[0x36774] = function(S)
        -- 0x00036774 LUI
        S.R10 = 0x6a000
        -- 0x00036778 SW
        S.mem[(S.R3 + (-1388))] = S.R0
        -- 0x0003677c ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00036780 ADDI
        S.R10 = BitAnd((S.R10 + (-1588)), 0xFFFFFFFF)
        -- 0x00036784 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036788 SW
        S.mem[(S.R3 + (-136))] = S.R0
        -- 0x0003678c SW
        S.mem[(S.R3 + (-140))] = S.R15
        -- 0x00036790 JAL
        S.R1 = 0x36794
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x36774] = 8

EsoDoom.AotBlocks[0x36784] = function(S)
        -- 0x00036784 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036788 SW
        S.mem[(S.R3 + (-136))] = S.R0
        -- 0x0003678c SW
        S.mem[(S.R3 + (-140))] = S.R15
        -- 0x00036790 JAL
        S.R1 = 0x36794
        S.pc = 0x1c028
        return
end
EsoDoom.AotBlockInsnCounts[0x36784] = 4

EsoDoom.AotBlocks[0x36794] = function(S)
        -- 0x00036794 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x367a0 else S.pc = 0x36798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36794] = 1

EsoDoom.AotBlocks[0x36798] = function(S)
        -- 0x00036798 LH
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
        -- 0x0003679c JAL
        S.pc = 0x3676c
        return
end
EsoDoom.AotBlockInsnCounts[0x36798] = 2

EsoDoom.AotBlocks[0x367a0] = function(S)
        -- 0x000367a0 LW
        S.R13 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000367a4 ADDI
        S.R15 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000367a8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000367ac ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000367b0 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x000367b4 ADDI
        S.R11 = BitAnd((S.R3 + (-136)), 0xFFFFFFFF)
        -- 0x000367b8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000367bc JAL
        S.R1 = 0x367c0
        S.pc = 0x1f1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x367a0] = 8

EsoDoom.AotBlocks[0x367c0] = function(S)
        -- 0x000367c0 LW
        S.R13 = S.mem[(S.R3 + (-616))] or 0
        -- 0x000367c4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000367c8 ADDI
        S.R11 = BitAnd((S.R3 + (-140)), 0xFFFFFFFF)
        -- 0x000367cc ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000367d0 LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x000367d4 JAL
        S.R1 = 0x367d8
        S.pc = 0x1f1f4
        return
end
EsoDoom.AotBlockInsnCounts[0x367c0] = 6

EsoDoom.AotBlocks[0x367d8] = function(S)
        -- 0x000367d8 LW
        S.R15 = S.mem[(S.R3 + (-140))] or 0
        -- 0x000367dc LW
        S.R12 = S.mem[(S.R3 + (8))] or 0
        -- 0x000367e0 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x367f0 else S.pc = 0x367e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x367d8] = 3

EsoDoom.AotBlocks[0x367e4] = function(S)
        -- 0x000367e4 SLLI
        S.R27 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000367e8 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x000367ec JAL
        S.pc = 0x3676c
        return
end
EsoDoom.AotBlockInsnCounts[0x367e4] = 3

EsoDoom.AotBlocks[0x367f0] = function(S)
        -- 0x000367f0 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000367f4 LUI
        S.R11 = 0x6a000
        -- 0x000367f8 ADDI
        S.R11 = BitAnd((S.R11 + (-1580)), 0xFFFFFFFF)
        -- 0x000367fc LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00036800 ADDI
        S.R13 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00036804 JAL
        S.R1 = 0x36808
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x367f0] = 6

EsoDoom.AotBlocks[0x36800] = function(S)
        -- 0x00036800 ADDI
        S.R13 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00036804 JAL
        S.R1 = 0x36808
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x36800] = 2

EsoDoom.AotBlocks[0x36808] = function(S)
        -- 0x00036808 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0003680c SW
        S.mem[(S.R3 + (-140))] = S.R15
        -- 0x00036810 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00036814 JAL
        S.pc = 0x3676c
        return
end
EsoDoom.AotBlockInsnCounts[0x36808] = 4

EsoDoom.AotBlocks[0x36818] = function(S)
        -- 0x00036818 LW
        S.R15 = S.mem[(S.R3 + (-732))] or 0
        -- 0x0003681c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00036820 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00036824 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00036828 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0003682c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00036830 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00036834 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00036838 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0003683c BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36848 else S.pc = 0x36840 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36818] = 10

EsoDoom.AotBlocks[0x36840] = function(S)
        -- 0x00036840 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00036844 BNE
        if S.R14 ~= S.R0 then S.pc = 0x36b08 else S.pc = 0x36848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36840] = 2

EsoDoom.AotBlocks[0x36848] = function(S)
        -- 0x00036848 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003684c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036850 SW
        S.mem[(S.R3 + (-124))] = S.R13
        -- 0x00036854 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x368a8 else S.pc = 0x36858 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36848] = 4

EsoDoom.AotBlocks[0x3684c] = function(S)
        -- 0x0003684c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036850 SW
        S.mem[(S.R3 + (-124))] = S.R13
        -- 0x00036854 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x368a8 else S.pc = 0x36858 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3684c] = 3

EsoDoom.AotBlocks[0x36858] = function(S)
        -- 0x00036858 LW
        S.R8 = S.mem[(S.R3 + (-192))] or 0
        -- 0x0003685c LUI
        S.R18 = 0x6b000
        -- 0x00036860 ADDI
        S.R18 = BitAnd((S.R18 + (920)), 0xFFFFFFFF)
        -- 0x00036864 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036868 ADDI
        S.R20 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x0003686c LH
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
        -- 0x00036870 BEQ
        if S.R15 == S.R0 then S.pc = 0x3689c else S.pc = 0x36874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36858] = 7

EsoDoom.AotBlocks[0x3686c] = function(S)
        -- 0x0003686c LH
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
        -- 0x00036870 BEQ
        if S.R15 == S.R0 then S.pc = 0x3689c else S.pc = 0x36874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3686c] = 2

EsoDoom.AotBlocks[0x36874] = function(S)
        -- 0x00036874 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00036878 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x0003687c BLTU
        if S.R20 < S.R13 then S.pc = 0x3689c else S.pc = 0x36880 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36874] = 3

EsoDoom.AotBlocks[0x36880] = function(S)
        -- 0x00036880 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00036884 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00036888 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003688c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36880] = 4

EsoDoom.AotBlocks[0x36890] = function(S)
        -- 0x00036890 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036894 JAL
        S.R1 = 0x36898
        S.pc = 0x26a1c
        return
end
EsoDoom.AotBlockInsnCounts[0x36890] = 2

EsoDoom.AotBlocks[0x36898] = function(S)
        -- 0x00036898 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x0003689c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000368a0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000368a4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x368a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36898] = 4

EsoDoom.AotBlocks[0x3689c] = function(S)
        -- 0x0003689c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000368a0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000368a4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x368a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3689c] = 3

EsoDoom.AotBlocks[0x368a8] = function(S)
        -- 0x000368a8 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x000368ac SH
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
        -- 0x000368b0 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3692c else S.pc = 0x368b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x368a8] = 3

EsoDoom.AotBlocks[0x368b4] = function(S)
        -- 0x000368b4 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000368b8 LUI
        S.R20 = 0x49a000
        -- 0x000368bc LUI
        S.R15 = 0x6a000
        -- 0x000368c0 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000368c4 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x000368c8 LW
        S.R11 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000368cc ADDI
        S.R20 = BitAnd((S.R20 + (-88)), 0xFFFFFFFF)
        -- 0x000368d0 ADDI
        S.R24 = BitAnd((S.R15 + (-1428)), 0xFFFFFFFF)
        -- 0x000368d4 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000368d8 ADDI
        S.R18 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x000368dc ADDI
        S.R21 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000368e0 JAL
        S.pc = 0x368ec
        return
end
EsoDoom.AotBlockInsnCounts[0x368b4] = 12

EsoDoom.AotBlocks[0x368e4] = function(S)
        -- 0x000368e4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000368e8 BGE
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36920 else S.pc = 0x368ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x368e4] = 2

EsoDoom.AotBlocks[0x368ec] = function(S)
        -- 0x000368ec SLLI
        S.R9 = BitAnd((S.R8 * 64), 0xFFFFFFFF)
        -- 0x000368f0 ADD
        S.R15 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000368f4 LH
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
        -- 0x000368f8 BNE
        if S.R14 ~= S.R18 then S.pc = 0x368e4 else S.pc = 0x368fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x368ec] = 4

EsoDoom.AotBlocks[0x368fc] = function(S)
        -- 0x000368fc LH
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
        -- 0x00036900 BLT
        do local a = S.R21; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x369a0 else S.pc = 0x36904 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x368fc] = 2

EsoDoom.AotBlocks[0x36904] = function(S)
        -- 0x00036904 SLLI
        S.R12 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036908 ADD
        S.R12 = BitAnd((S.R20 + S.R12), 0xFFFFFFFF)
        -- 0x0003690c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00036910 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00036914 SH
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
        -- 0x00036918 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0003691c BLT
        do local a = S.R8; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x368ec else S.pc = 0x36920 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36904] = 7

EsoDoom.AotBlocks[0x36920] = function(S)
        -- 0x00036920 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036924 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036928 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0003692c LUI
        S.R10 = 0x499000
        -- 0x00036930 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00036934 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036938 ADDI
        S.R10 = BitAnd((S.R10 + (-932)), 0xFFFFFFFF)
        -- 0x0003693c JAL
        S.R1 = 0x36940
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x36920] = 8

EsoDoom.AotBlocks[0x3692c] = function(S)
        -- 0x0003692c LUI
        S.R10 = 0x499000
        -- 0x00036930 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x00036934 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036938 ADDI
        S.R10 = BitAnd((S.R10 + (-932)), 0xFFFFFFFF)
        -- 0x0003693c JAL
        S.R1 = 0x36940
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3692c] = 5

EsoDoom.AotBlocks[0x36940] = function(S)
        -- 0x00036940 LUI
        S.R10 = 0x49a000
        -- 0x00036944 ADDI
        S.R10 = BitAnd((S.R10 + (-452)), 0xFFFFFFFF)
        -- 0x00036948 ADDI
        S.R12 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x0003694c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036950 JAL
        S.R1 = 0x36954
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x36940] = 5

EsoDoom.AotBlocks[0x36954] = function(S)
        -- 0x00036954 LUI
        S.R15 = 0x49a000
        -- 0x00036958 ADDI
        S.R15 = BitAnd((S.R15 + (808)), 0xFFFFFFFF)
        -- 0x0003695c ADDI
        S.R14 = BitAnd((S.R15 + (320)), 0xFFFFFFFF)
        -- 0x00036960 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00036964 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036968 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0003696c SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00036970 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00036974 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036978 BNE
        if S.R14 ~= S.R15 then S.pc = 0x36960 else S.pc = 0x3697c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36954] = 10

EsoDoom.AotBlocks[0x36960] = function(S)
        -- 0x00036960 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00036964 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x00036968 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0003696c SW
        S.mem[(S.R15 + (12))] = S.R0
        -- 0x00036970 SW
        S.mem[(S.R15 + (16))] = S.R0
        -- 0x00036974 ADDI
        S.R15 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00036978 BNE
        if S.R14 ~= S.R15 then S.pc = 0x36960 else S.pc = 0x3697c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36960] = 7

EsoDoom.AotBlocks[0x3697c] = function(S)
        -- 0x0003697c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00036980 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00036984 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00036988 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0003698c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036990 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036994 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00036998 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0003699c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3697c] = 9

EsoDoom.AotBlocks[0x369a0] = function(S)
        -- 0x000369a0 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000369a4 JAL
        S.R1 = 0x369a8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x369a0] = 2

EsoDoom.AotBlocks[0x369a8] = function(S)
        -- 0x000369a8 LW
        S.R11 = S.mem[(S.R3 + (-216))] or 0
        -- 0x000369ac LH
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
        -- 0x000369b0 LW
        S.R13 = S.mem[(S.R3 + (-212))] or 0
        -- 0x000369b4 ADD
        S.R15 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000369b8 JAL
        S.pc = 0x36904
        return
end
EsoDoom.AotBlockInsnCounts[0x369a8] = 5

EsoDoom.AotBlocks[0x369bc] = function(S)
        -- 0x000369bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000369c0 JAL
        S.R1 = 0x369c4
        S.pc = 0x26584
        return
end
EsoDoom.AotBlockInsnCounts[0x369bc] = 2

EsoDoom.AotBlocks[0x369c4] = function(S)
        -- 0x000369c4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000369c8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000369cc ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000369d0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x369d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x369c4] = 4

EsoDoom.AotBlocks[0x369d4] = function(S)
        -- 0x000369d4 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x369d4] = 1

EsoDoom.AotBlocks[0x369d8] = function(S)
        -- 0x000369d8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000369dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000369e0 JAL
        S.R1 = 0x369e4
        S.pc = 0x201bc
        return
end
EsoDoom.AotBlockInsnCounts[0x369d8] = 3

EsoDoom.AotBlocks[0x369e4] = function(S)
        -- 0x000369e4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000369e8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000369ec ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000369f0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x369f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x369e4] = 4

EsoDoom.AotBlocks[0x369f4] = function(S)
        -- 0x000369f4 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x369f4] = 1

EsoDoom.AotBlocks[0x369f8] = function(S)
        -- 0x000369f8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000369fc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036a00 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00036a04 JAL
        S.R1 = 0x36a08
        S.pc = 0x26684
        return
end
EsoDoom.AotBlockInsnCounts[0x369f8] = 4

EsoDoom.AotBlocks[0x36a08] = function(S)
        -- 0x00036a08 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036a0c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036a10 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036a14 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a08] = 4

EsoDoom.AotBlocks[0x36a18] = function(S)
        -- 0x00036a18 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a18] = 1

EsoDoom.AotBlocks[0x36a1c] = function(S)
        -- 0x00036a1c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036a20 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036a24 ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00036a28 JAL
        S.R1 = 0x36a2c
        S.pc = 0x26684
        return
end
EsoDoom.AotBlockInsnCounts[0x36a1c] = 4

EsoDoom.AotBlocks[0x36a2c] = function(S)
        -- 0x00036a2c LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036a30 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036a34 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036a38 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a2c] = 4

EsoDoom.AotBlocks[0x36a3c] = function(S)
        -- 0x00036a3c JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a3c] = 1

EsoDoom.AotBlocks[0x36a40] = function(S)
        -- 0x00036a40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036a44 JAL
        S.R1 = 0x36a48
        S.pc = 0x20150
        return
end
EsoDoom.AotBlockInsnCounts[0x36a40] = 2

EsoDoom.AotBlocks[0x36a48] = function(S)
        -- 0x00036a48 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036a4c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036a50 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036a54 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36a58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a48] = 4

EsoDoom.AotBlocks[0x36a58] = function(S)
        -- 0x00036a58 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a58] = 1

EsoDoom.AotBlocks[0x36a5c] = function(S)
        -- 0x00036a5c LW
        S.R15 = S.mem[(S.R3 + (-796))] or 0
        -- 0x00036a60 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036a64 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036a68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00036a6c SW
        S.mem[(S.R3 + (-796))] = S.R15
        -- 0x00036a70 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a5c] = 6

EsoDoom.AotBlocks[0x36a74] = function(S)
        -- 0x00036a74 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36a74] = 1

EsoDoom.AotBlocks[0x36a78] = function(S)
        -- 0x00036a78 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036a7c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036a80 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00036a84 JAL
        S.R1 = 0x36a88
        S.pc = 0x26684
        return
end
EsoDoom.AotBlockInsnCounts[0x36a78] = 4

EsoDoom.AotBlocks[0x36a88] = function(S)
        -- 0x00036a88 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036a8c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00036a90 SH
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
        -- 0x00036a94 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036a98 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036a9c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36a88] = 6

EsoDoom.AotBlocks[0x36aa0] = function(S)
        -- 0x00036aa0 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36aa0] = 1

EsoDoom.AotBlocks[0x36aa4] = function(S)
        -- 0x00036aa4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036aa8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036aac ADDI
        S.R11 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00036ab0 JAL
        S.R1 = 0x36ab4
        S.pc = 0x26684
        return
end
EsoDoom.AotBlockInsnCounts[0x36aa4] = 4

EsoDoom.AotBlocks[0x36ab4] = function(S)
        -- 0x00036ab4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036ab8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036abc ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036ac0 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36ac4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ab4] = 4

EsoDoom.AotBlocks[0x36ac4] = function(S)
        -- 0x00036ac4 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36ac4] = 1

EsoDoom.AotBlocks[0x36ac8] = function(S)
        -- 0x00036ac8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036acc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036ad0 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00036ad4 JAL
        S.R1 = 0x36ad8
        S.pc = 0x26684
        return
end
EsoDoom.AotBlockInsnCounts[0x36ac8] = 4

EsoDoom.AotBlocks[0x36ad8] = function(S)
        -- 0x00036ad8 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036adc ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036ae0 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036ae4 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ad8] = 4

EsoDoom.AotBlocks[0x36ae8] = function(S)
        -- 0x00036ae8 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36ae8] = 1

EsoDoom.AotBlocks[0x36aec] = function(S)
        -- 0x00036aec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036af0 JAL
        S.R1 = 0x36af4
        S.pc = 0x265f8
        return
end
EsoDoom.AotBlockInsnCounts[0x36aec] = 2

EsoDoom.AotBlocks[0x36af4] = function(S)
        -- 0x00036af4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00036af8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00036afc ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036b00 BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3686c else S.pc = 0x36b04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36af4] = 4

EsoDoom.AotBlocks[0x36b04] = function(S)
        -- 0x00036b04 JAL
        S.pc = 0x368a8
        return
end
EsoDoom.AotBlockInsnCounts[0x36b04] = 1

EsoDoom.AotBlocks[0x36b08] = function(S)
        -- 0x00036b08 LUI
        S.R14 = 0x1000
        -- 0x00036b0c ADDI
        S.R14 = BitAnd((S.R14 + (-1996)), 0xFFFFFFFF)
        -- 0x00036b10 MUL
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00036b14 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036b18 SW
        S.mem[(S.R3 + (-128))] = S.R15
        -- 0x00036b1c JAL
        S.pc = 0x3684c
        return
end
EsoDoom.AotBlockInsnCounts[0x36b08] = 6

EsoDoom.AotBlocks[0x36b20] = function(S)
        -- 0x00036b20 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00036b24 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036b28 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00036b2c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00036b30 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00036b34 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00036b38 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00036b3c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00036b40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x00036b44 BEQ
        if S.R14 == S.R19 then S.pc = 0x36bfc else S.pc = 0x36b48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b20] = 10

EsoDoom.AotBlocks[0x36b48] = function(S)
        -- 0x00036b48 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036b4c BEQ
        if S.R15 == S.R14 then S.pc = 0x36c24 else S.pc = 0x36b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b48] = 2

EsoDoom.AotBlocks[0x36b50] = function(S)
        -- 0x00036b50 LUI
        S.R8 = 0x490000
        -- 0x00036b54 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036b58 LH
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
        -- 0x00036b5c BEQ
        if S.R15 == S.R0 then S.pc = 0x36c10 else S.pc = 0x36b60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b50] = 4

EsoDoom.AotBlocks[0x36b60] = function(S)
        -- 0x00036b60 LUI
        S.R20 = 0x49a000
        -- 0x00036b64 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00036b68 ADDI
        S.R20 = BitAnd((S.R20 + (1128)), 0xFFFFFFFF)
        -- 0x00036b6c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036b70 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36bb8 else S.pc = 0x36b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b60] = 5

EsoDoom.AotBlocks[0x36b70] = function(S)
        -- 0x00036b70 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x36bb8 else S.pc = 0x36b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b70] = 1

EsoDoom.AotBlocks[0x36b74] = function(S)
        -- 0x00036b74 LH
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
        -- 0x00036b78 ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x00036b7c BNE
        if S.R15 ~= S.R0 then S.pc = 0x36b70 else S.pc = 0x36b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b74] = 3

EsoDoom.AotBlocks[0x36b80] = function(S)
        -- 0x00036b80 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036b84 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00036b88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036b8c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036b90 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00036b94 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00036b98 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00036b9c SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00036ba0 SW
        S.mem[(S.R3 + (-116))] = S.R13
        -- 0x00036ba4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00036ba8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036bac LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00036bb0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036bb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b80] = 14

EsoDoom.AotBlocks[0x36b88] = function(S)
        -- 0x00036b88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036b8c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036b90 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00036b94 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00036b98 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00036b9c SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00036ba0 SW
        S.mem[(S.R3 + (-116))] = S.R13
        -- 0x00036ba4 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00036ba8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036bac LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00036bb0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036bb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36b88] = 12

EsoDoom.AotBlocks[0x36bb8] = function(S)
        -- 0x00036bb8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036bbc JAL
        S.R1 = 0x36bc0
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x36bb8] = 2

EsoDoom.AotBlocks[0x36bc0] = function(S)
        -- 0x00036bc0 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00036bc4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00036bc8 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00036bcc ADDI
        S.R10 = BitAnd((S.R8 + (9)), 0xFFFFFFFF)
        -- 0x00036bd0 ADDI
        S.R9 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00036bd4 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00036bd8 ADDI
        S.R8 = BitAnd((S.R8 + (20)), 0xFFFFFFFF)
        -- 0x00036bdc JAL
        S.R1 = 0x36be0
        S.pc = 0x3adc4
        return
end
EsoDoom.AotBlockInsnCounts[0x36bc0] = 8

EsoDoom.AotBlocks[0x36be0] = function(S)
        -- 0x00036be0 SLLI
        S.R9 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x00036be4 LH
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
        -- 0x00036be8 ADD
        S.R9 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x00036bec SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00036bf0 ADDI
        S.R18 = BitAnd((S.R18 + (2)), 0xFFFFFFFF)
        -- 0x00036bf4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x36b70 else S.pc = 0x36bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36be0] = 6

EsoDoom.AotBlocks[0x36bf8] = function(S)
        -- 0x00036bf8 JAL
        S.pc = 0x36b80
        return
end
EsoDoom.AotBlockInsnCounts[0x36bf8] = 1

EsoDoom.AotBlocks[0x36bfc] = function(S)
        -- 0x00036bfc LUI
        S.R8 = 0x490000
        -- 0x00036c00 ADDI
        S.R8 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x00036c04 LH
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
        -- 0x00036c08 ADDI
        S.R19 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00036c0c BNE
        if S.R15 ~= S.R0 then S.pc = 0x36b60 else S.pc = 0x36c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36bfc] = 5

EsoDoom.AotBlocks[0x36c10] = function(S)
        -- 0x00036c10 LUI
        S.R20 = 0x49a000
        -- 0x00036c14 ADDI
        S.R20 = BitAnd((S.R20 + (1128)), 0xFFFFFFFF)
        -- 0x00036c18 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036c1c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036c20 JAL
        S.pc = 0x36b88
        return
end
EsoDoom.AotBlockInsnCounts[0x36c10] = 5

EsoDoom.AotBlocks[0x36c24] = function(S)
        -- 0x00036c24 ADDI
        S.R19 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00036c28 JAL
        S.pc = 0x36b50
        return
end
EsoDoom.AotBlockInsnCounts[0x36c24] = 2

EsoDoom.AotBlocks[0x36c2c] = function(S)
        -- 0x00036c2c BNE
        if S.R11 ~= S.R0 then S.pc = 0x36c34 else S.pc = 0x36c30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c2c] = 1

EsoDoom.AotBlocks[0x36c30] = function(S)
        -- 0x00036c30 SH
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
        -- 0x00036c34 LW
        S.R12 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00036c38 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3728c else S.pc = 0x36c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c30] = 3

EsoDoom.AotBlocks[0x36c34] = function(S)
        -- 0x00036c34 LW
        S.R12 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00036c38 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3728c else S.pc = 0x36c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c34] = 2

EsoDoom.AotBlocks[0x36c3c] = function(S)
        -- 0x00036c3c LH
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
        -- 0x00036c40 LW
        S.R28 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00036c44 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036c48 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00036c4c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00036c50 LUI
        S.R29 = 0x49a000
        -- 0x00036c54 ADD
        S.R28 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x00036c58 ADDI
        S.R29 = BitAnd((S.R29 + (1128)), 0xFFFFFFFF)
        -- 0x00036c5c LH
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
        -- 0x00036c60 LH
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
        -- 0x00036c64 LH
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
        -- 0x00036c68 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00036c6c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00036c70 ADDI
        S.R13 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00036c74 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00036c78 JAL
        S.pc = 0x36c8c
        return
end
EsoDoom.AotBlockInsnCounts[0x36c3c] = 16

EsoDoom.AotBlocks[0x36c7c] = function(S)
        -- 0x00036c7c BEQ
        if S.R15 == S.R17 then S.pc = 0x36cb8 else S.pc = 0x36c80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c7c] = 1

EsoDoom.AotBlocks[0x36c80] = function(S)
        -- 0x00036c80 BEQ
        if S.R15 == S.R6 then S.pc = 0x36df8 else S.pc = 0x36c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c80] = 1

EsoDoom.AotBlocks[0x36c84] = function(S)
        -- 0x00036c84 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00036c88 BEQ
        if S.R14 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c84] = 2

EsoDoom.AotBlocks[0x36c8c] = function(S)
        -- 0x00036c8c LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00036c90 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00036c94 BNE
        if S.R15 ~= S.R16 then S.pc = 0x36c7c else S.pc = 0x36c98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c8c] = 3

EsoDoom.AotBlocks[0x36c98] = function(S)
        -- 0x00036c98 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00036c9c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036ca0 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x00036ca4 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00036ca8 SH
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
        -- 0x00036cac BNE
        if S.R11 ~= S.R0 then S.pc = 0x36ee4 else S.pc = 0x36cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36c98] = 6

EsoDoom.AotBlocks[0x36cb0] = function(S)
        -- 0x00036cb0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00036cb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36cb0] = 2

EsoDoom.AotBlocks[0x36cb8] = function(S)
        -- 0x00036cb8 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00036cbc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036cc0 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x00036cc4 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00036cc8 SH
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
        -- 0x00036ccc BEQ
        if S.R11 == S.R0 then S.pc = 0x36cb0 else S.pc = 0x36cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36cb8] = 6

EsoDoom.AotBlocks[0x36cd0] = function(S)
        -- 0x00036cd0 LUI
        S.R14 = 0x49a000
        -- 0x00036cd4 ADDI
        S.R14 = BitAnd((S.R14 + (808)), 0xFFFFFFFF)
        -- 0x00036cd8 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036cdc BEQ
        if S.R13 == S.R0 then S.pc = 0x36ce8 else S.pc = 0x36ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36cd0] = 4

EsoDoom.AotBlocks[0x36ce0] = function(S)
        -- 0x00036ce0 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036ce4 BEQ
        if S.R10 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ce0] = 2

EsoDoom.AotBlocks[0x36ce8] = function(S)
        -- 0x00036ce8 LW
        S.R11 = S.mem[(S.R14 + (32))] or 0
        -- 0x00036cec BEQ
        if S.R11 == S.R0 then S.pc = 0x36cf8 else S.pc = 0x36cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ce8] = 2

EsoDoom.AotBlocks[0x36cf0] = function(S)
        -- 0x00036cf0 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00036cf4 BEQ
        if S.R10 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36cf0] = 2

EsoDoom.AotBlocks[0x36cf8] = function(S)
        -- 0x00036cf8 LW
        S.R12 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036cfc BEQ
        if S.R12 == S.R0 then S.pc = 0x36d08 else S.pc = 0x36d00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36cf8] = 2

EsoDoom.AotBlocks[0x36d00] = function(S)
        -- 0x00036d00 LW
        S.R16 = S.mem[(S.R14 + (40))] or 0
        -- 0x00036d04 BEQ
        if S.R10 == S.R16 then S.pc = 0x36cb0 else S.pc = 0x36d08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d00] = 2

EsoDoom.AotBlocks[0x36d08] = function(S)
        -- 0x00036d08 LW
        S.R16 = S.mem[(S.R14 + (72))] or 0
        -- 0x00036d0c BEQ
        if S.R16 == S.R0 then S.pc = 0x36d18 else S.pc = 0x36d10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d08] = 2

EsoDoom.AotBlocks[0x36d10] = function(S)
        -- 0x00036d10 LW
        S.R17 = S.mem[(S.R14 + (60))] or 0
        -- 0x00036d14 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d10] = 2

EsoDoom.AotBlocks[0x36d18] = function(S)
        -- 0x00036d18 LW
        S.R29 = S.mem[(S.R14 + (92))] or 0
        -- 0x00036d1c BEQ
        if S.R29 == S.R0 then S.pc = 0x36d28 else S.pc = 0x36d20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d18] = 2

EsoDoom.AotBlocks[0x36d20] = function(S)
        -- 0x00036d20 LW
        S.R17 = S.mem[(S.R14 + (80))] or 0
        -- 0x00036d24 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36d28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d20] = 2

EsoDoom.AotBlocks[0x36d28] = function(S)
        -- 0x00036d28 LW
        S.R28 = S.mem[(S.R14 + (112))] or 0
        -- 0x00036d2c BEQ
        if S.R28 == S.R0 then S.pc = 0x36d38 else S.pc = 0x36d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d28] = 2

EsoDoom.AotBlocks[0x36d30] = function(S)
        -- 0x00036d30 LW
        S.R17 = S.mem[(S.R14 + (100))] or 0
        -- 0x00036d34 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36d38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d30] = 2

EsoDoom.AotBlocks[0x36d38] = function(S)
        -- 0x00036d38 LW
        S.R6 = S.mem[(S.R14 + (132))] or 0
        -- 0x00036d3c BEQ
        if S.R6 == S.R0 then S.pc = 0x36d48 else S.pc = 0x36d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d38] = 2

EsoDoom.AotBlocks[0x36d40] = function(S)
        -- 0x00036d40 LW
        S.R17 = S.mem[(S.R14 + (120))] or 0
        -- 0x00036d44 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d40] = 2

EsoDoom.AotBlocks[0x36d48] = function(S)
        -- 0x00036d48 LW
        S.R17 = S.mem[(S.R14 + (152))] or 0
        -- 0x00036d4c BEQ
        if S.R17 == S.R0 then S.pc = 0x36d58 else S.pc = 0x36d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d48] = 2

EsoDoom.AotBlocks[0x36d50] = function(S)
        -- 0x00036d50 LW
        S.R30 = S.mem[(S.R14 + (140))] or 0
        -- 0x00036d54 BEQ
        if S.R10 == S.R30 then S.pc = 0x36cb0 else S.pc = 0x36d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d50] = 2

EsoDoom.AotBlocks[0x36d58] = function(S)
        -- 0x00036d58 LW
        S.R30 = S.mem[(S.R14 + (172))] or 0
        -- 0x00036d5c SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00036d60 ADDI
        S.R9 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00036d64 BEQ
        if S.R30 == S.R0 then S.pc = 0x36d70 else S.pc = 0x36d68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d58] = 4

EsoDoom.AotBlocks[0x36d68] = function(S)
        -- 0x00036d68 LW
        S.R30 = S.mem[(S.R14 + (160))] or 0
        -- 0x00036d6c BEQ
        if S.R10 == S.R30 then S.pc = 0x37284 else S.pc = 0x36d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d68] = 2

EsoDoom.AotBlocks[0x36d70] = function(S)
        -- 0x00036d70 LW
        S.R7 = S.mem[(S.R14 + (192))] or 0
        -- 0x00036d74 BEQ
        if S.R7 == S.R0 then S.pc = 0x36d80 else S.pc = 0x36d78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d70] = 2

EsoDoom.AotBlocks[0x36d78] = function(S)
        -- 0x00036d78 LW
        S.R30 = S.mem[(S.R14 + (180))] or 0
        -- 0x00036d7c BEQ
        if S.R10 == S.R30 then S.pc = 0x37284 else S.pc = 0x36d80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d78] = 2

EsoDoom.AotBlocks[0x36d80] = function(S)
        -- 0x00036d80 LW
        S.R5 = S.mem[(S.R14 + (212))] or 0
        -- 0x00036d84 BEQ
        if S.R5 == S.R0 then S.pc = 0x36d90 else S.pc = 0x36d88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d80] = 2

EsoDoom.AotBlocks[0x36d88] = function(S)
        -- 0x00036d88 LW
        S.R30 = S.mem[(S.R14 + (200))] or 0
        -- 0x00036d8c BEQ
        if S.R10 == S.R30 then S.pc = 0x37284 else S.pc = 0x36d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d88] = 2

EsoDoom.AotBlocks[0x36d90] = function(S)
        -- 0x00036d90 LW
        S.R31 = S.mem[(S.R14 + (232))] or 0
        -- 0x00036d94 BEQ
        if S.R31 == S.R0 then S.pc = 0x36da0 else S.pc = 0x36d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d90] = 2

EsoDoom.AotBlocks[0x36d98] = function(S)
        -- 0x00036d98 LW
        S.R30 = S.mem[(S.R14 + (220))] or 0
        -- 0x00036d9c BEQ
        if S.R10 == S.R30 then S.pc = 0x37284 else S.pc = 0x36da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36d98] = 2

EsoDoom.AotBlocks[0x36da0] = function(S)
        -- 0x00036da0 LW
        S.R30 = S.mem[(S.R14 + (252))] or 0
        -- 0x00036da4 SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00036da8 BEQ
        if S.R30 == S.R0 then S.pc = 0x36db4 else S.pc = 0x36dac end
        return
end
EsoDoom.AotBlockInsnCounts[0x36da0] = 3

EsoDoom.AotBlocks[0x36dac] = function(S)
        -- 0x00036dac LW
        S.R8 = S.mem[(S.R14 + (240))] or 0
        -- 0x00036db0 BEQ
        if S.R10 == S.R8 then S.pc = 0x37280 else S.pc = 0x36db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dac] = 2

EsoDoom.AotBlocks[0x36db4] = function(S)
        -- 0x00036db4 LW
        S.R8 = S.mem[(S.R14 + (272))] or 0
        -- 0x00036db8 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x00036dbc ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036dc0 BEQ
        if S.R8 == S.R0 then S.pc = 0x36dcc else S.pc = 0x36dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36db4] = 4

EsoDoom.AotBlocks[0x36dc4] = function(S)
        -- 0x00036dc4 LW
        S.R8 = S.mem[(S.R14 + (260))] or 0
        -- 0x00036dc8 BEQ
        if S.R10 == S.R8 then S.pc = 0x36fe0 else S.pc = 0x36dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dc4] = 2

EsoDoom.AotBlocks[0x36dcc] = function(S)
        -- 0x00036dcc LW
        S.R8 = S.mem[(S.R14 + (292))] or 0
        -- 0x00036dd0 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x00036dd4 ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036dd8 BEQ
        if S.R8 == S.R0 then S.pc = 0x370f8 else S.pc = 0x36ddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36dcc] = 4

EsoDoom.AotBlocks[0x36ddc] = function(S)
        -- 0x00036ddc LW
        S.R8 = S.mem[(S.R14 + (280))] or 0
        -- 0x00036de0 BNE
        if S.R10 ~= S.R8 then S.pc = 0x370f8 else S.pc = 0x36de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ddc] = 2

EsoDoom.AotBlocks[0x36de4] = function(S)
        -- 0x00036de4 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036de8 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036dec LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036df0 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00036df4 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x36de4] = 5

EsoDoom.AotBlocks[0x36df8] = function(S)
        -- 0x00036df8 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00036dfc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00036e00 ADD
        S.R29 = BitAnd((S.R29 + S.R14), 0xFFFFFFFF)
        -- 0x00036e04 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x00036e08 SH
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
        -- 0x00036e0c BEQ
        if S.R11 == S.R0 then S.pc = 0x36cb0 else S.pc = 0x36e10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36df8] = 6

EsoDoom.AotBlocks[0x36e10] = function(S)
        -- 0x00036e10 LUI
        S.R14 = 0x49a000
        -- 0x00036e14 ADDI
        S.R14 = BitAnd((S.R14 + (808)), 0xFFFFFFFF)
        -- 0x00036e18 LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036e1c BEQ
        if S.R13 == S.R0 then S.pc = 0x36e28 else S.pc = 0x36e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e10] = 4

EsoDoom.AotBlocks[0x36e20] = function(S)
        -- 0x00036e20 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036e24 BEQ
        if S.R10 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e20] = 2

EsoDoom.AotBlocks[0x36e28] = function(S)
        -- 0x00036e28 LW
        S.R12 = S.mem[(S.R14 + (32))] or 0
        -- 0x00036e2c BEQ
        if S.R12 == S.R0 then S.pc = 0x36e38 else S.pc = 0x36e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e28] = 2

EsoDoom.AotBlocks[0x36e30] = function(S)
        -- 0x00036e30 LW
        S.R11 = S.mem[(S.R14 + (20))] or 0
        -- 0x00036e34 BEQ
        if S.R10 == S.R11 then S.pc = 0x36cb0 else S.pc = 0x36e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e30] = 2

EsoDoom.AotBlocks[0x36e38] = function(S)
        -- 0x00036e38 LW
        S.R11 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036e3c BEQ
        if S.R11 == S.R0 then S.pc = 0x36e48 else S.pc = 0x36e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e38] = 2

EsoDoom.AotBlocks[0x36e40] = function(S)
        -- 0x00036e40 LW
        S.R16 = S.mem[(S.R14 + (40))] or 0
        -- 0x00036e44 BEQ
        if S.R10 == S.R16 then S.pc = 0x36cb0 else S.pc = 0x36e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e40] = 2

EsoDoom.AotBlocks[0x36e48] = function(S)
        -- 0x00036e48 LW
        S.R28 = S.mem[(S.R14 + (72))] or 0
        -- 0x00036e4c BEQ
        if S.R28 == S.R0 then S.pc = 0x36e58 else S.pc = 0x36e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e48] = 2

EsoDoom.AotBlocks[0x36e50] = function(S)
        -- 0x00036e50 LW
        S.R16 = S.mem[(S.R14 + (60))] or 0
        -- 0x00036e54 BEQ
        if S.R10 == S.R16 then S.pc = 0x36cb0 else S.pc = 0x36e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e50] = 2

EsoDoom.AotBlocks[0x36e58] = function(S)
        -- 0x00036e58 LW
        S.R6 = S.mem[(S.R14 + (92))] or 0
        -- 0x00036e5c BEQ
        if S.R6 == S.R0 then S.pc = 0x36e68 else S.pc = 0x36e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e58] = 2

EsoDoom.AotBlocks[0x36e60] = function(S)
        -- 0x00036e60 LW
        S.R16 = S.mem[(S.R14 + (80))] or 0
        -- 0x00036e64 BEQ
        if S.R10 == S.R16 then S.pc = 0x36cb0 else S.pc = 0x36e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e60] = 2

EsoDoom.AotBlocks[0x36e68] = function(S)
        -- 0x00036e68 LW
        S.R17 = S.mem[(S.R14 + (112))] or 0
        -- 0x00036e6c BEQ
        if S.R17 == S.R0 then S.pc = 0x36e78 else S.pc = 0x36e70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e68] = 2

EsoDoom.AotBlocks[0x36e70] = function(S)
        -- 0x00036e70 LW
        S.R16 = S.mem[(S.R14 + (100))] or 0
        -- 0x00036e74 BEQ
        if S.R10 == S.R16 then S.pc = 0x36cb0 else S.pc = 0x36e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e70] = 2

EsoDoom.AotBlocks[0x36e78] = function(S)
        -- 0x00036e78 LW
        S.R16 = S.mem[(S.R14 + (132))] or 0
        -- 0x00036e7c BEQ
        if S.R16 == S.R0 then S.pc = 0x36e88 else S.pc = 0x36e80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e78] = 2

EsoDoom.AotBlocks[0x36e80] = function(S)
        -- 0x00036e80 LW
        S.R29 = S.mem[(S.R14 + (120))] or 0
        -- 0x00036e84 BEQ
        if S.R10 == S.R29 then S.pc = 0x36cb0 else S.pc = 0x36e88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e80] = 2

EsoDoom.AotBlocks[0x36e88] = function(S)
        -- 0x00036e88 LW
        S.R7 = S.mem[(S.R14 + (152))] or 0
        -- 0x00036e8c BEQ
        if S.R7 == S.R0 then S.pc = 0x36e98 else S.pc = 0x36e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e88] = 2

EsoDoom.AotBlocks[0x36e90] = function(S)
        -- 0x00036e90 LW
        S.R29 = S.mem[(S.R14 + (140))] or 0
        -- 0x00036e94 BEQ
        if S.R10 == S.R29 then S.pc = 0x36cb0 else S.pc = 0x36e98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e90] = 2

EsoDoom.AotBlocks[0x36e98] = function(S)
        -- 0x00036e98 LW
        S.R5 = S.mem[(S.R14 + (172))] or 0
        -- 0x00036e9c BEQ
        if S.R5 == S.R0 then S.pc = 0x36ea8 else S.pc = 0x36ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36e98] = 2

EsoDoom.AotBlocks[0x36ea0] = function(S)
        -- 0x00036ea0 LW
        S.R29 = S.mem[(S.R14 + (160))] or 0
        -- 0x00036ea4 BEQ
        if S.R10 == S.R29 then S.pc = 0x36cb0 else S.pc = 0x36ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ea0] = 2

EsoDoom.AotBlocks[0x36ea8] = function(S)
        -- 0x00036ea8 LW
        S.R31 = S.mem[(S.R14 + (192))] or 0
        -- 0x00036eac BEQ
        if S.R31 == S.R0 then S.pc = 0x36eb8 else S.pc = 0x36eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ea8] = 2

EsoDoom.AotBlocks[0x36eb0] = function(S)
        -- 0x00036eb0 LW
        S.R29 = S.mem[(S.R14 + (180))] or 0
        -- 0x00036eb4 BEQ
        if S.R10 == S.R29 then S.pc = 0x36cb0 else S.pc = 0x36eb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36eb0] = 2

EsoDoom.AotBlocks[0x36eb8] = function(S)
        -- 0x00036eb8 LW
        S.R30 = S.mem[(S.R14 + (212))] or 0
        -- 0x00036ebc BEQ
        if S.R30 == S.R0 then S.pc = 0x36ec8 else S.pc = 0x36ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36eb8] = 2

EsoDoom.AotBlocks[0x36ec0] = function(S)
        -- 0x00036ec0 LW
        S.R29 = S.mem[(S.R14 + (200))] or 0
        -- 0x00036ec4 BEQ
        if S.R10 == S.R29 then S.pc = 0x36cb0 else S.pc = 0x36ec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ec0] = 2

EsoDoom.AotBlocks[0x36ec8] = function(S)
        -- 0x00036ec8 LW
        S.R29 = S.mem[(S.R14 + (232))] or 0
        -- 0x00036ecc SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00036ed0 BEQ
        if S.R29 == S.R0 then S.pc = 0x36ff0 else S.pc = 0x36ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ec8] = 3

EsoDoom.AotBlocks[0x36ed4] = function(S)
        -- 0x00036ed4 LW
        S.R8 = S.mem[(S.R14 + (220))] or 0
        -- 0x00036ed8 BNE
        if S.R10 ~= S.R8 then S.pc = 0x36ff0 else S.pc = 0x36edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ed4] = 2

EsoDoom.AotBlocks[0x36edc] = function(S)
        -- 0x00036edc LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036ee0 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x36edc] = 2

EsoDoom.AotBlocks[0x36ee4] = function(S)
        -- 0x00036ee4 LUI
        S.R14 = 0x49a000
        -- 0x00036ee8 ADDI
        S.R14 = BitAnd((S.R14 + (808)), 0xFFFFFFFF)
        -- 0x00036eec LW
        S.R13 = S.mem[(S.R14 + (12))] or 0
        -- 0x00036ef0 BEQ
        if S.R13 == S.R0 then S.pc = 0x36efc else S.pc = 0x36ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ee4] = 4

EsoDoom.AotBlocks[0x36ef4] = function(S)
        -- 0x00036ef4 LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00036ef8 BEQ
        if S.R10 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ef4] = 2

EsoDoom.AotBlocks[0x36efc] = function(S)
        -- 0x00036efc LW
        S.R16 = S.mem[(S.R14 + (32))] or 0
        -- 0x00036f00 BEQ
        if S.R16 == S.R0 then S.pc = 0x36f0c else S.pc = 0x36f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36efc] = 2

EsoDoom.AotBlocks[0x36f04] = function(S)
        -- 0x00036f04 LW
        S.R12 = S.mem[(S.R14 + (20))] or 0
        -- 0x00036f08 BEQ
        if S.R10 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f04] = 2

EsoDoom.AotBlocks[0x36f0c] = function(S)
        -- 0x00036f0c LW
        S.R11 = S.mem[(S.R14 + (52))] or 0
        -- 0x00036f10 BEQ
        if S.R11 == S.R0 then S.pc = 0x36f1c else S.pc = 0x36f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f0c] = 2

EsoDoom.AotBlocks[0x36f14] = function(S)
        -- 0x00036f14 LW
        S.R12 = S.mem[(S.R14 + (40))] or 0
        -- 0x00036f18 BEQ
        if S.R10 == S.R12 then S.pc = 0x36cb0 else S.pc = 0x36f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f14] = 2

EsoDoom.AotBlocks[0x36f1c] = function(S)
        -- 0x00036f1c LW
        S.R12 = S.mem[(S.R14 + (72))] or 0
        -- 0x00036f20 BEQ
        if S.R12 == S.R0 then S.pc = 0x36f2c else S.pc = 0x36f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f1c] = 2

EsoDoom.AotBlocks[0x36f24] = function(S)
        -- 0x00036f24 LW
        S.R17 = S.mem[(S.R14 + (60))] or 0
        -- 0x00036f28 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f24] = 2

EsoDoom.AotBlocks[0x36f2c] = function(S)
        -- 0x00036f2c LW
        S.R29 = S.mem[(S.R14 + (92))] or 0
        -- 0x00036f30 BEQ
        if S.R29 == S.R0 then S.pc = 0x36f3c else S.pc = 0x36f34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f2c] = 2

EsoDoom.AotBlocks[0x36f34] = function(S)
        -- 0x00036f34 LW
        S.R17 = S.mem[(S.R14 + (80))] or 0
        -- 0x00036f38 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f34] = 2

EsoDoom.AotBlocks[0x36f3c] = function(S)
        -- 0x00036f3c LW
        S.R28 = S.mem[(S.R14 + (112))] or 0
        -- 0x00036f40 BEQ
        if S.R28 == S.R0 then S.pc = 0x36f4c else S.pc = 0x36f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f3c] = 2

EsoDoom.AotBlocks[0x36f44] = function(S)
        -- 0x00036f44 LW
        S.R17 = S.mem[(S.R14 + (100))] or 0
        -- 0x00036f48 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f44] = 2

EsoDoom.AotBlocks[0x36f4c] = function(S)
        -- 0x00036f4c LW
        S.R6 = S.mem[(S.R14 + (132))] or 0
        -- 0x00036f50 BEQ
        if S.R6 == S.R0 then S.pc = 0x36f5c else S.pc = 0x36f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f4c] = 2

EsoDoom.AotBlocks[0x36f54] = function(S)
        -- 0x00036f54 LW
        S.R17 = S.mem[(S.R14 + (120))] or 0
        -- 0x00036f58 BEQ
        if S.R10 == S.R17 then S.pc = 0x36cb0 else S.pc = 0x36f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f54] = 2

EsoDoom.AotBlocks[0x36f5c] = function(S)
        -- 0x00036f5c LW
        S.R17 = S.mem[(S.R14 + (152))] or 0
        -- 0x00036f60 BEQ
        if S.R17 == S.R0 then S.pc = 0x36f6c else S.pc = 0x36f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f5c] = 2

EsoDoom.AotBlocks[0x36f64] = function(S)
        -- 0x00036f64 LW
        S.R30 = S.mem[(S.R14 + (140))] or 0
        -- 0x00036f68 BEQ
        if S.R10 == S.R30 then S.pc = 0x36cb0 else S.pc = 0x36f6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f64] = 2

EsoDoom.AotBlocks[0x36f6c] = function(S)
        -- 0x00036f6c LW
        S.R30 = S.mem[(S.R14 + (172))] or 0
        -- 0x00036f70 BEQ
        if S.R30 == S.R0 then S.pc = 0x36f7c else S.pc = 0x36f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f6c] = 2

EsoDoom.AotBlocks[0x36f74] = function(S)
        -- 0x00036f74 LW
        S.R31 = S.mem[(S.R14 + (160))] or 0
        -- 0x00036f78 BEQ
        if S.R10 == S.R31 then S.pc = 0x36cb0 else S.pc = 0x36f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f74] = 2

EsoDoom.AotBlocks[0x36f7c] = function(S)
        -- 0x00036f7c LW
        S.R31 = S.mem[(S.R14 + (192))] or 0
        -- 0x00036f80 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00036f84 ADDI
        S.R9 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00036f88 BEQ
        if S.R31 == S.R0 then S.pc = 0x36f94 else S.pc = 0x36f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f7c] = 4

EsoDoom.AotBlocks[0x36f8c] = function(S)
        -- 0x00036f8c LW
        S.R31 = S.mem[(S.R14 + (180))] or 0
        -- 0x00036f90 BEQ
        if S.R10 == S.R31 then S.pc = 0x37284 else S.pc = 0x36f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f8c] = 2

EsoDoom.AotBlocks[0x36f94] = function(S)
        -- 0x00036f94 LW
        S.R7 = S.mem[(S.R14 + (212))] or 0
        -- 0x00036f98 BEQ
        if S.R7 == S.R0 then S.pc = 0x36fa4 else S.pc = 0x36f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f94] = 2

EsoDoom.AotBlocks[0x36f9c] = function(S)
        -- 0x00036f9c LW
        S.R31 = S.mem[(S.R14 + (200))] or 0
        -- 0x00036fa0 BEQ
        if S.R10 == S.R31 then S.pc = 0x37284 else S.pc = 0x36fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36f9c] = 2

EsoDoom.AotBlocks[0x36fa4] = function(S)
        -- 0x00036fa4 LW
        S.R5 = S.mem[(S.R14 + (232))] or 0
        -- 0x00036fa8 BEQ
        if S.R5 == S.R0 then S.pc = 0x36fb4 else S.pc = 0x36fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fa4] = 2

EsoDoom.AotBlocks[0x36fa8] = function(S)
        -- 0x00036fa8 BEQ
        if S.R5 == S.R0 then S.pc = 0x36fb4 else S.pc = 0x36fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fa8] = 1

EsoDoom.AotBlocks[0x36fac] = function(S)
        -- 0x00036fac LW
        S.R31 = S.mem[(S.R14 + (220))] or 0
        -- 0x00036fb0 BEQ
        if S.R10 == S.R31 then S.pc = 0x37284 else S.pc = 0x36fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fac] = 2

EsoDoom.AotBlocks[0x36fb4] = function(S)
        -- 0x00036fb4 LW
        S.R31 = S.mem[(S.R14 + (252))] or 0
        -- 0x00036fb8 SW
        S.mem[(S.R2 + (28))] = S.R8
        -- 0x00036fbc BEQ
        if S.R31 == S.R0 then S.pc = 0x36fc8 else S.pc = 0x36fc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fb4] = 3

EsoDoom.AotBlocks[0x36fc0] = function(S)
        -- 0x00036fc0 LW
        S.R8 = S.mem[(S.R14 + (240))] or 0
        -- 0x00036fc4 BEQ
        if S.R10 == S.R8 then S.pc = 0x37280 else S.pc = 0x36fc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fc0] = 2

EsoDoom.AotBlocks[0x36fc8] = function(S)
        -- 0x00036fc8 LW
        S.R8 = S.mem[(S.R14 + (272))] or 0
        -- 0x00036fcc SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x00036fd0 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036fd4 BEQ
        if S.R8 == S.R0 then S.pc = 0x37030 else S.pc = 0x36fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fc8] = 4

EsoDoom.AotBlocks[0x36fd8] = function(S)
        -- 0x00036fd8 LW
        S.R8 = S.mem[(S.R14 + (260))] or 0
        -- 0x00036fdc BNE
        if S.R10 ~= S.R8 then S.pc = 0x37030 else S.pc = 0x36fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36fd8] = 2

EsoDoom.AotBlocks[0x36fe0] = function(S)
        -- 0x00036fe0 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00036fe4 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00036fe8 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00036fec JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x36fe0] = 4

EsoDoom.AotBlocks[0x36ff0] = function(S)
        -- 0x00036ff0 LW
        S.R8 = S.mem[(S.R14 + (252))] or 0
        -- 0x00036ff4 SW
        S.mem[(S.R2 + (24))] = S.R9
        -- 0x00036ff8 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00036ffc BEQ
        if S.R8 == S.R0 then S.pc = 0x37008 else S.pc = 0x37000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x36ff0] = 4

EsoDoom.AotBlocks[0x37000] = function(S)
        -- 0x00037000 LW
        S.R8 = S.mem[(S.R14 + (240))] or 0
        -- 0x00037004 BEQ
        if S.R10 == S.R8 then S.pc = 0x37280 else S.pc = 0x37008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37000] = 2

EsoDoom.AotBlocks[0x37008] = function(S)
        -- 0x00037008 LW
        S.R8 = S.mem[(S.R14 + (272))] or 0
        -- 0x0003700c SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x00037010 ADDI
        S.R19 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00037014 BEQ
        if S.R8 == S.R0 then S.pc = 0x37184 else S.pc = 0x37018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37008] = 4

EsoDoom.AotBlocks[0x37018] = function(S)
        -- 0x00037018 LW
        S.R8 = S.mem[(S.R14 + (260))] or 0
        -- 0x0003701c BNE
        if S.R10 ~= S.R8 then S.pc = 0x37184 else S.pc = 0x37020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37018] = 2

EsoDoom.AotBlocks[0x37020] = function(S)
        -- 0x00037020 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037024 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00037028 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x0003702c JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x37020] = 4

EsoDoom.AotBlocks[0x37030] = function(S)
        -- 0x00037030 LW
        S.R8 = S.mem[(S.R14 + (292))] or 0
        -- 0x00037034 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x00037038 ADDI
        S.R19 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0003703c BEQ
        if S.R8 == S.R0 then S.pc = 0x3705c else S.pc = 0x37040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37030] = 4

EsoDoom.AotBlocks[0x37040] = function(S)
        -- 0x00037040 LW
        S.R8 = S.mem[(S.R14 + (280))] or 0
        -- 0x00037044 BNE
        if S.R10 ~= S.R8 then S.pc = 0x3705c else S.pc = 0x37048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37040] = 2

EsoDoom.AotBlocks[0x37048] = function(S)
        -- 0x00037048 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x0003704c LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00037050 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00037054 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x00037058 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x37048] = 5

EsoDoom.AotBlocks[0x3705c] = function(S)
        -- 0x0003705c LW
        S.R8 = S.mem[(S.R14 + (312))] or 0
        -- 0x00037060 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x00037064 ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00037068 BNE
        if S.R8 ~= S.R0 then S.pc = 0x37228 else S.pc = 0x3706c end
        return
end
EsoDoom.AotBlockInsnCounts[0x3705c] = 4

EsoDoom.AotBlocks[0x3706c] = function(S)
        -- 0x0003706c BEQ
        if S.R13 == S.R0 then S.pc = 0x370b0 else S.pc = 0x37070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3706c] = 1

EsoDoom.AotBlocks[0x37070] = function(S)
        -- 0x00037070 BEQ
        if S.R16 == S.R0 then S.pc = 0x37298 else S.pc = 0x37074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37070] = 1

EsoDoom.AotBlocks[0x37074] = function(S)
        -- 0x00037074 BEQ
        if S.R11 == S.R0 then S.pc = 0x3724c else S.pc = 0x37078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37074] = 1

EsoDoom.AotBlocks[0x37078] = function(S)
        -- 0x00037078 BEQ
        if S.R12 == S.R0 then S.pc = 0x372d8 else S.pc = 0x3707c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37078] = 1

EsoDoom.AotBlocks[0x3707c] = function(S)
        -- 0x0003707c BEQ
        if S.R29 == S.R0 then S.pc = 0x372d0 else S.pc = 0x37080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3707c] = 1

EsoDoom.AotBlocks[0x37080] = function(S)
        -- 0x00037080 BEQ
        if S.R28 == S.R0 then S.pc = 0x372c8 else S.pc = 0x37084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37080] = 1

EsoDoom.AotBlocks[0x37084] = function(S)
        -- 0x00037084 BEQ
        if S.R6 == S.R0 then S.pc = 0x372e0 else S.pc = 0x37088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37084] = 1

EsoDoom.AotBlocks[0x37088] = function(S)
        -- 0x00037088 BEQ
        if S.R17 == S.R0 then S.pc = 0x37300 else S.pc = 0x3708c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37088] = 1

EsoDoom.AotBlocks[0x3708c] = function(S)
        -- 0x0003708c BEQ
        if S.R30 == S.R0 then S.pc = 0x372f8 else S.pc = 0x37090 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3708c] = 1

EsoDoom.AotBlocks[0x37090] = function(S)
        -- 0x00037090 BEQ
        if S.R9 == S.R0 then S.pc = 0x372f0 else S.pc = 0x37094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37090] = 1

EsoDoom.AotBlocks[0x37094] = function(S)
        -- 0x00037094 BEQ
        if S.R7 == S.R0 then S.pc = 0x372e8 else S.pc = 0x37098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37094] = 1

EsoDoom.AotBlocks[0x37098] = function(S)
        -- 0x00037098 BEQ
        if S.R5 == S.R0 then S.pc = 0x37358 else S.pc = 0x3709c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37098] = 1

EsoDoom.AotBlocks[0x3709c] = function(S)
        -- 0x0003709c BEQ
        if S.R31 == S.R0 then S.pc = 0x37350 else S.pc = 0x370a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3709c] = 1

EsoDoom.AotBlocks[0x370a0] = function(S)
        -- 0x000370a0 BEQ
        if S.R18 == S.R0 then S.pc = 0x37348 else S.pc = 0x370a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370a0] = 1

EsoDoom.AotBlocks[0x370a4] = function(S)
        -- 0x000370a4 BEQ
        if S.R19 == S.R0 then S.pc = 0x37340 else S.pc = 0x370a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370a4] = 1

EsoDoom.AotBlocks[0x370a8] = function(S)
        -- 0x000370a8 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x000370ac BNE
        if S.R20 ~= S.R0 then S.pc = 0x37204 else S.pc = 0x370b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370a8] = 2

EsoDoom.AotBlocks[0x370b0] = function(S)
        -- 0x000370b0 LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x000370b4 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000370b8 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000370bc SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000370c0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000370c4 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000370c8 ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x000370cc SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x000370d0 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x000370d4 SW
        S.mem[(S.R14 + (8))] = S.R15
        -- 0x000370d8 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x000370dc SW
        S.mem[(S.R14 + (12))] = S.R12
        -- 0x000370e0 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000370e4 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000370e8 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000370ec LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000370f0 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000370f4 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x370b0] = 18

EsoDoom.AotBlocks[0x370e0] = function(S)
        -- 0x000370e0 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000370e4 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000370e8 LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x000370ec LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000370f0 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000370f4 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x370e0] = 6

EsoDoom.AotBlocks[0x370f8] = function(S)
        -- 0x000370f8 LW
        S.R8 = S.mem[(S.R14 + (312))] or 0
        -- 0x000370fc SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x00037100 ADDI
        S.R19 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00037104 BNE
        if S.R8 ~= S.R0 then S.pc = 0x37234 else S.pc = 0x37108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x370f8] = 4

EsoDoom.AotBlocks[0x37108] = function(S)
        -- 0x00037108 BEQ
        if S.R13 == S.R0 then S.pc = 0x3714c else S.pc = 0x3710c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37108] = 1

EsoDoom.AotBlocks[0x3710c] = function(S)
        -- 0x0003710c BEQ
        if S.R11 == S.R0 then S.pc = 0x37290 else S.pc = 0x37110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3710c] = 1

EsoDoom.AotBlocks[0x37110] = function(S)
        -- 0x00037110 BEQ
        if S.R12 == S.R0 then S.pc = 0x37278 else S.pc = 0x37114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37110] = 1

EsoDoom.AotBlocks[0x37114] = function(S)
        -- 0x00037114 BEQ
        if S.R16 == S.R0 then S.pc = 0x372c0 else S.pc = 0x37118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37114] = 1

EsoDoom.AotBlocks[0x37118] = function(S)
        -- 0x00037118 BEQ
        if S.R29 == S.R0 then S.pc = 0x372b8 else S.pc = 0x3711c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37118] = 1

EsoDoom.AotBlocks[0x3711c] = function(S)
        -- 0x0003711c BEQ
        if S.R28 == S.R0 then S.pc = 0x37318 else S.pc = 0x37120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3711c] = 1

EsoDoom.AotBlocks[0x37120] = function(S)
        -- 0x00037120 BEQ
        if S.R6 == S.R0 then S.pc = 0x37310 else S.pc = 0x37124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37120] = 1

EsoDoom.AotBlocks[0x37124] = function(S)
        -- 0x00037124 BEQ
        if S.R17 == S.R0 then S.pc = 0x37338 else S.pc = 0x37128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37124] = 1

EsoDoom.AotBlocks[0x37128] = function(S)
        -- 0x00037128 BEQ
        if S.R9 == S.R0 then S.pc = 0x37330 else S.pc = 0x3712c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37128] = 1

EsoDoom.AotBlocks[0x3712c] = function(S)
        -- 0x0003712c BEQ
        if S.R7 == S.R0 then S.pc = 0x37328 else S.pc = 0x37130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3712c] = 1

EsoDoom.AotBlocks[0x37130] = function(S)
        -- 0x00037130 BEQ
        if S.R5 == S.R0 then S.pc = 0x37320 else S.pc = 0x37134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37130] = 1

EsoDoom.AotBlocks[0x37134] = function(S)
        -- 0x00037134 BEQ
        if S.R31 == S.R0 then S.pc = 0x373b0 else S.pc = 0x37138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37134] = 1

EsoDoom.AotBlocks[0x37138] = function(S)
        -- 0x00037138 BEQ
        if S.R30 == S.R0 then S.pc = 0x373a8 else S.pc = 0x3713c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37138] = 1

EsoDoom.AotBlocks[0x3713c] = function(S)
        -- 0x0003713c BEQ
        if S.R18 == S.R0 then S.pc = 0x373a0 else S.pc = 0x37140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3713c] = 1

EsoDoom.AotBlocks[0x37140] = function(S)
        -- 0x00037140 BEQ
        if S.R20 == S.R0 then S.pc = 0x373c0 else S.pc = 0x37144 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37140] = 1

EsoDoom.AotBlocks[0x37144] = function(S)
        -- 0x00037144 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00037148 BNE
        if S.R19 ~= S.R0 then S.pc = 0x37204 else S.pc = 0x3714c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37144] = 2

EsoDoom.AotBlocks[0x3714c] = function(S)
        -- 0x0003714c LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x00037150 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037154 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00037158 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0003715c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037160 ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x00037164 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037168 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0003716c SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x00037170 SW
        S.mem[(S.R14 + (8))] = S.R15
        -- 0x00037174 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x00037178 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x0003717c SW
        S.mem[(S.R14 + (12))] = S.R12
        -- 0x00037180 JAL
        S.pc = 0x370e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3714c] = 14

EsoDoom.AotBlocks[0x37168] = function(S)
        -- 0x00037168 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x0003716c SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x00037170 SW
        S.mem[(S.R14 + (8))] = S.R15
        -- 0x00037174 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x00037178 SW
        S.mem[(S.R14 + (4))] = S.R11
        -- 0x0003717c SW
        S.mem[(S.R14 + (12))] = S.R12
        -- 0x00037180 JAL
        S.pc = 0x370e0
        return
end
EsoDoom.AotBlockInsnCounts[0x37168] = 7

EsoDoom.AotBlocks[0x37184] = function(S)
        -- 0x00037184 LW
        S.R8 = S.mem[(S.R14 + (292))] or 0
        -- 0x00037188 SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x0003718c ADDI
        S.R20 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00037190 BEQ
        if S.R8 == S.R0 then S.pc = 0x371b0 else S.pc = 0x37194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37184] = 4

EsoDoom.AotBlocks[0x37194] = function(S)
        -- 0x00037194 LW
        S.R8 = S.mem[(S.R14 + (280))] or 0
        -- 0x00037198 BNE
        if S.R10 ~= S.R8 then S.pc = 0x371b0 else S.pc = 0x3719c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37194] = 2

EsoDoom.AotBlocks[0x3719c] = function(S)
        -- 0x0003719c LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x000371a0 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x000371a4 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x000371a8 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x000371ac JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x3719c] = 5

EsoDoom.AotBlocks[0x371b0] = function(S)
        -- 0x000371b0 LW
        S.R8 = S.mem[(S.R14 + (312))] or 0
        -- 0x000371b4 SW
        S.mem[(S.R2 + (20))] = S.R18
        -- 0x000371b8 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000371bc BNE
        if S.R8 ~= S.R0 then S.pc = 0x37240 else S.pc = 0x371c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371b0] = 4

EsoDoom.AotBlocks[0x371c0] = function(S)
        -- 0x000371c0 BEQ
        if S.R13 == S.R0 then S.pc = 0x37258 else S.pc = 0x371c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371c0] = 1

EsoDoom.AotBlocks[0x371c4] = function(S)
        -- 0x000371c4 BEQ
        if S.R12 == S.R0 then S.pc = 0x37254 else S.pc = 0x371c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371c4] = 1

EsoDoom.AotBlocks[0x371c8] = function(S)
        -- 0x000371c8 BEQ
        if S.R11 == S.R0 then S.pc = 0x372b0 else S.pc = 0x371cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x371c8] = 1

EsoDoom.AotBlocks[0x371cc] = function(S)
        -- 0x000371cc BEQ
        if S.R28 == S.R0 then S.pc = 0x372a8 else S.pc = 0x371d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371cc] = 1

EsoDoom.AotBlocks[0x371d0] = function(S)
        -- 0x000371d0 BEQ
        if S.R6 == S.R0 then S.pc = 0x372a0 else S.pc = 0x371d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371d0] = 1

EsoDoom.AotBlocks[0x371d4] = function(S)
        -- 0x000371d4 BEQ
        if S.R17 == S.R0 then S.pc = 0x37308 else S.pc = 0x371d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371d4] = 1

EsoDoom.AotBlocks[0x371d8] = function(S)
        -- 0x000371d8 BEQ
        if S.R16 == S.R0 then S.pc = 0x37378 else S.pc = 0x371dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x371d8] = 1

EsoDoom.AotBlocks[0x371dc] = function(S)
        -- 0x000371dc BEQ
        if S.R7 == S.R0 then S.pc = 0x37370 else S.pc = 0x371e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371dc] = 1

EsoDoom.AotBlocks[0x371e0] = function(S)
        -- 0x000371e0 BEQ
        if S.R5 == S.R0 then S.pc = 0x37368 else S.pc = 0x371e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371e0] = 1

EsoDoom.AotBlocks[0x371e4] = function(S)
        -- 0x000371e4 BEQ
        if S.R31 == S.R0 then S.pc = 0x37360 else S.pc = 0x371e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371e4] = 1

EsoDoom.AotBlocks[0x371e8] = function(S)
        -- 0x000371e8 BEQ
        if S.R30 == S.R0 then S.pc = 0x37398 else S.pc = 0x371ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x371e8] = 1

EsoDoom.AotBlocks[0x371ec] = function(S)
        -- 0x000371ec BEQ
        if S.R29 == S.R0 then S.pc = 0x37390 else S.pc = 0x371f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371ec] = 1

EsoDoom.AotBlocks[0x371f0] = function(S)
        -- 0x000371f0 BEQ
        if S.R9 == S.R0 then S.pc = 0x37388 else S.pc = 0x371f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371f0] = 1

EsoDoom.AotBlocks[0x371f4] = function(S)
        -- 0x000371f4 BEQ
        if S.R19 == S.R0 then S.pc = 0x37380 else S.pc = 0x371f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371f4] = 1

EsoDoom.AotBlocks[0x371f8] = function(S)
        -- 0x000371f8 BEQ
        if S.R20 == S.R0 then S.pc = 0x373b8 else S.pc = 0x371fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x371f8] = 1

EsoDoom.AotBlocks[0x371fc] = function(S)
        -- 0x000371fc ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00037200 BEQ
        if S.R18 == S.R0 then S.pc = 0x37258 else S.pc = 0x37204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x371fc] = 2

EsoDoom.AotBlocks[0x37204] = function(S)
        -- 0x00037204 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037208 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x0003720c LW
        S.R18 = S.mem[(S.R2 + (20))] or 0
        -- 0x00037210 LW
        S.R19 = S.mem[(S.R2 + (16))] or 0
        -- 0x00037214 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037218 LUI
        S.R10 = 0x6a000
        -- 0x0003721c ADDI
        S.R10 = BitAnd((S.R10 + (-1372)), 0xFFFFFFFF)
        -- 0x00037220 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00037224 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x37204] = 9

EsoDoom.AotBlocks[0x37224] = function(S)
        -- 0x00037224 JAL
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x37224] = 1

EsoDoom.AotBlocks[0x37228] = function(S)
        -- 0x00037228 LW
        S.R8 = S.mem[(S.R14 + (300))] or 0
        -- 0x0003722c BNE
        if S.R10 ~= S.R8 then S.pc = 0x3706c else S.pc = 0x37230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37228] = 2

EsoDoom.AotBlocks[0x37230] = function(S)
        -- 0x00037230 JAL
        S.pc = 0x370e0
        return
end
EsoDoom.AotBlockInsnCounts[0x37230] = 1

EsoDoom.AotBlocks[0x37234] = function(S)
        -- 0x00037234 LW
        S.R8 = S.mem[(S.R14 + (300))] or 0
        -- 0x00037238 BNE
        if S.R10 ~= S.R8 then S.pc = 0x37108 else S.pc = 0x3723c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37234] = 2

EsoDoom.AotBlocks[0x3723c] = function(S)
        -- 0x0003723c JAL
        S.pc = 0x370e0
        return
end
EsoDoom.AotBlockInsnCounts[0x3723c] = 1

EsoDoom.AotBlocks[0x37240] = function(S)
        -- 0x00037240 LW
        S.R8 = S.mem[(S.R14 + (300))] or 0
        -- 0x00037244 BNE
        if S.R10 ~= S.R8 then S.pc = 0x371c0 else S.pc = 0x37248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37240] = 2

EsoDoom.AotBlocks[0x37248] = function(S)
        -- 0x00037248 JAL
        S.pc = 0x370e0
        return
end
EsoDoom.AotBlockInsnCounts[0x37248] = 1

EsoDoom.AotBlocks[0x3724c] = function(S)
        -- 0x0003724c ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037250 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3724c] = 2

EsoDoom.AotBlocks[0x37254] = function(S)
        -- 0x00037254 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037258 LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x0003725c SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037260 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00037264 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037268 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003726c ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x00037270 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037274 JAL
        S.pc = 0x37168
        return
end
EsoDoom.AotBlockInsnCounts[0x37254] = 9

EsoDoom.AotBlocks[0x37258] = function(S)
        -- 0x00037258 LW
        S.R11 = S.mem[(S.R10 + (48))] or 0
        -- 0x0003725c SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037260 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00037264 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037268 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0003726c ADDI
        S.R13 = BitAnd((S.R11 + (44)), 0xFFFFFFFF)
        -- 0x00037270 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037274 JAL
        S.pc = 0x37168
        return
end
EsoDoom.AotBlockInsnCounts[0x37258] = 8

EsoDoom.AotBlocks[0x37278] = function(S)
        -- 0x00037278 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003727c JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37278] = 2

EsoDoom.AotBlocks[0x37280] = function(S)
        -- 0x00037280 LW
        S.R8 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037284 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00037288 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x37280] = 3

EsoDoom.AotBlocks[0x37284] = function(S)
        -- 0x00037284 LW
        S.R9 = S.mem[(S.R2 + (24))] or 0
        -- 0x00037288 JAL
        S.pc = 0x36cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x37284] = 2

EsoDoom.AotBlocks[0x3728c] = function(S)
        -- 0x0003728c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3728c] = 1

EsoDoom.AotBlocks[0x37290] = function(S)
        -- 0x00037290 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037294 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37290] = 2

EsoDoom.AotBlocks[0x37298] = function(S)
        -- 0x00037298 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003729c JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37298] = 2

EsoDoom.AotBlocks[0x372a0] = function(S)
        -- 0x000372a0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000372a4 JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x372a0] = 2

EsoDoom.AotBlocks[0x372a8] = function(S)
        -- 0x000372a8 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000372ac JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x372a8] = 2

EsoDoom.AotBlocks[0x372b0] = function(S)
        -- 0x000372b0 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000372b4 JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x372b0] = 2

EsoDoom.AotBlocks[0x372b8] = function(S)
        -- 0x000372b8 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000372bc JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x372b8] = 2

EsoDoom.AotBlocks[0x372c0] = function(S)
        -- 0x000372c0 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000372c4 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x372c0] = 2

EsoDoom.AotBlocks[0x372c8] = function(S)
        -- 0x000372c8 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000372cc JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372c8] = 2

EsoDoom.AotBlocks[0x372d0] = function(S)
        -- 0x000372d0 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000372d4 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372d0] = 2

EsoDoom.AotBlocks[0x372d8] = function(S)
        -- 0x000372d8 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000372dc JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372d8] = 2

EsoDoom.AotBlocks[0x372e0] = function(S)
        -- 0x000372e0 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000372e4 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372e0] = 2

EsoDoom.AotBlocks[0x372e8] = function(S)
        -- 0x000372e8 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000372ec JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372e8] = 2

EsoDoom.AotBlocks[0x372f0] = function(S)
        -- 0x000372f0 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000372f4 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372f0] = 2

EsoDoom.AotBlocks[0x372f8] = function(S)
        -- 0x000372f8 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000372fc JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x372f8] = 2

EsoDoom.AotBlocks[0x37300] = function(S)
        -- 0x00037300 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00037304 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37300] = 2

EsoDoom.AotBlocks[0x37308] = function(S)
        -- 0x00037308 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003730c JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37308] = 2

EsoDoom.AotBlocks[0x37310] = function(S)
        -- 0x00037310 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00037314 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37310] = 2

EsoDoom.AotBlocks[0x37318] = function(S)
        -- 0x00037318 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0003731c JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37318] = 2

EsoDoom.AotBlocks[0x37320] = function(S)
        -- 0x00037320 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00037324 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37320] = 2

EsoDoom.AotBlocks[0x37328] = function(S)
        -- 0x00037328 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0003732c JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37328] = 2

EsoDoom.AotBlocks[0x37330] = function(S)
        -- 0x00037330 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00037334 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37330] = 2

EsoDoom.AotBlocks[0x37338] = function(S)
        -- 0x00037338 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0003733c JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x37338] = 2

EsoDoom.AotBlocks[0x37340] = function(S)
        -- 0x00037340 ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x00037344 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37340] = 2

EsoDoom.AotBlocks[0x37348] = function(S)
        -- 0x00037348 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x0003734c JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37348] = 2

EsoDoom.AotBlocks[0x37350] = function(S)
        -- 0x00037350 ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00037354 JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37350] = 2

EsoDoom.AotBlocks[0x37358] = function(S)
        -- 0x00037358 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x0003735c JAL
        S.pc = 0x370b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37358] = 2

EsoDoom.AotBlocks[0x37360] = function(S)
        -- 0x00037360 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00037364 JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37360] = 2

EsoDoom.AotBlocks[0x37368] = function(S)
        -- 0x00037368 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0003736c JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37368] = 2

EsoDoom.AotBlocks[0x37370] = function(S)
        -- 0x00037370 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00037374 JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37370] = 2

EsoDoom.AotBlocks[0x37378] = function(S)
        -- 0x00037378 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0003737c JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37378] = 2

EsoDoom.AotBlocks[0x37380] = function(S)
        -- 0x00037380 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00037384 JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37380] = 2

EsoDoom.AotBlocks[0x37388] = function(S)
        -- 0x00037388 ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0003738c JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37388] = 2

EsoDoom.AotBlocks[0x37390] = function(S)
        -- 0x00037390 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00037394 JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37390] = 2

EsoDoom.AotBlocks[0x37398] = function(S)
        -- 0x00037398 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0003739c JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x37398] = 2

EsoDoom.AotBlocks[0x373a0] = function(S)
        -- 0x000373a0 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x000373a4 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x373a0] = 2

EsoDoom.AotBlocks[0x373a8] = function(S)
        -- 0x000373a8 ADDI
        S.R13 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000373ac JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x373a8] = 2

EsoDoom.AotBlocks[0x373b0] = function(S)
        -- 0x000373b0 ADDI
        S.R13 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x000373b4 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x373b0] = 2

EsoDoom.AotBlocks[0x373b8] = function(S)
        -- 0x000373b8 ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x000373bc JAL
        S.pc = 0x37258
        return
end
EsoDoom.AotBlockInsnCounts[0x373b8] = 2

EsoDoom.AotBlocks[0x373c0] = function(S)
        -- 0x000373c0 ADDI
        S.R13 = BitAnd((S.R0 + (14)), 0xFFFFFFFF)
        -- 0x000373c4 JAL
        S.pc = 0x3714c
        return
end
EsoDoom.AotBlockInsnCounts[0x373c0] = 2

EsoDoom.AotBlocks[0x373c8] = function(S)
        -- 0x000373c8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000373cc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000373d0 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000373d4 BEQ
        if S.R12 == S.R0 then S.pc = 0x373f4 else S.pc = 0x373d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x373c8] = 4

EsoDoom.AotBlocks[0x373d8] = function(S)
        -- 0x000373d8 LH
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
        -- 0x000373dc ADDI
        S.R14 = BitAnd((S.R0 + (124)), 0xFFFFFFFF)
        -- 0x000373e0 BEQ
        if S.R15 == S.R14 then S.pc = 0x37438 else S.pc = 0x373e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x373d8] = 3

EsoDoom.AotBlocks[0x373e4] = function(S)
        -- 0x000373e4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000373e8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000373ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000373f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x373e4] = 4

EsoDoom.AotBlocks[0x373f4] = function(S)
        -- 0x000373f4 LW
        S.R14 = S.mem[(S.R10 + (132))] or 0
        -- 0x000373f8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x37400 else S.pc = 0x373fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x373f4] = 2

EsoDoom.AotBlocks[0x373fc] = function(S)
        -- 0x000373fc JAL
        S.pc = 0x38ce4
        return
end
EsoDoom.AotBlockInsnCounts[0x373fc] = 1

EsoDoom.AotBlocks[0x37400] = function(S)
        -- 0x00037400 LH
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
        -- 0x00037404 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00037408 ADDI
        S.R12 = BitAnd((S.R0 + (131)), 0xFFFFFFFF)
        -- 0x0003740c BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x3747c else S.pc = 0x37410 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37400] = 4

EsoDoom.AotBlocks[0x37410] = function(S)
        -- 0x00037410 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37414 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37410] = 1

EsoDoom.AotBlocks[0x37414] = function(S)
        -- 0x00037414 SLLI
        S.R11 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00037418 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0003741c BLTU
        if S.R12 < S.R11 then S.pc = 0x3746c else S.pc = 0x37420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37414] = 3

EsoDoom.AotBlocks[0x37420] = function(S)
        -- 0x00037420 LUI
        S.R12 = 0x6b000
        -- 0x00037424 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037428 ADDI
        S.R12 = BitAnd((S.R12 + (992)), 0xFFFFFFFF)
        -- 0x0003742c ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00037430 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00037434 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37420] = 6

EsoDoom.AotBlocks[0x37438] = function(S)
        -- 0x00037438 LW
        S.R14 = S.mem[(S.R10 + (132))] or 0
        -- 0x0003743c BNE
        if S.R14 ~= S.R0 then S.pc = 0x3746c else S.pc = 0x37440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37438] = 2

EsoDoom.AotBlocks[0x37440] = function(S)
        -- 0x00037440 LHU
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
        -- 0x00037444 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x00037448 BNE
        if S.R14 ~= S.R0 then S.pc = 0x373e4 else S.pc = 0x3744c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37440] = 3

EsoDoom.AotBlocks[0x3744c] = function(S)
        -- 0x0003744c ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x00037450 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00037454 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00037458 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003745c BLTU
        if S.R14 < S.R15 then S.pc = 0x373e4 else S.pc = 0x37460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3744c] = 5

EsoDoom.AotBlocks[0x37460] = function(S)
        -- 0x00037460 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00037464 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037468 JAL
        S.R1 = 0x3746c
        S.pc = 0x1fee4
        return
end
EsoDoom.AotBlockInsnCounts[0x37460] = 3

EsoDoom.AotBlocks[0x3746c] = function(S)
        -- 0x0003746c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037470 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037474 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00037478 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3746c] = 4

EsoDoom.AotBlocks[0x37470] = function(S)
        -- 0x00037470 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00037474 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00037478 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37470] = 3

EsoDoom.AotBlocks[0x3747c] = function(S)
        -- 0x0003747c ADDI
        S.R12 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x00037480 BNE
        if S.R14 ~= S.R12 then S.pc = 0x37488 else S.pc = 0x37484 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3747c] = 2

EsoDoom.AotBlocks[0x37484] = function(S)
        -- 0x00037484 JAL
        S.pc = 0x3863c
        return
end
EsoDoom.AotBlockInsnCounts[0x37484] = 1

EsoDoom.AotBlocks[0x37488] = function(S)
        -- 0x00037488 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x374d8 else S.pc = 0x3748c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37488] = 1

EsoDoom.AotBlocks[0x3748c] = function(S)
        -- 0x0003748c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037490 ADDI
        S.R14 = BitAnd((S.R14 + (-132)), 0xFFFFFFFF)
        -- 0x00037494 SLL
        S.R14 = BitAnd((S.R12 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00037498 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2a)
        -- 0x0003749c BEQ
        if S.R12 == S.R0 then S.pc = 0x374a4 else S.pc = 0x374a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3748c] = 5

EsoDoom.AotBlocks[0x374a0] = function(S)
        -- 0x000374a0 JAL
        S.pc = 0x38660
        return
end
EsoDoom.AotBlockInsnCounts[0x374a0] = 1

EsoDoom.AotBlocks[0x374a4] = function(S)
        -- 0x000374a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x14)
        -- 0x000374a8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x38348 else S.pc = 0x374ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x374a4] = 2

EsoDoom.AotBlocks[0x374ac] = function(S)
        -- 0x000374ac ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000374b0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000374b4 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000374b8 JAL
        S.R1 = 0x374bc
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x374ac] = 4

EsoDoom.AotBlocks[0x374b0] = function(S)
        -- 0x000374b0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000374b4 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000374b8 JAL
        S.R1 = 0x374bc
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x374b0] = 3

EsoDoom.AotBlocks[0x374bc] = function(S)
        -- 0x000374bc LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000374c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x374c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x374bc] = 2

EsoDoom.AotBlocks[0x374c4] = function(S)
        -- 0x000374c4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000374c8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000374cc JAL
        S.R1 = 0x374d0
        S.pc = 0x36c2c
        return
end
EsoDoom.AotBlockInsnCounts[0x374c4] = 3

EsoDoom.AotBlocks[0x374d0] = function(S)
        -- 0x000374d0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000374d4 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x374d0] = 2

EsoDoom.AotBlocks[0x374d8] = function(S)
        -- 0x000374d8 ADDI
        S.R12 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x000374dc BNE
        if S.R14 ~= S.R12 then S.pc = 0x374e4 else S.pc = 0x374e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x374d8] = 2

EsoDoom.AotBlocks[0x374e0] = function(S)
        -- 0x000374e0 JAL
        S.pc = 0x38618
        return
end
EsoDoom.AotBlockInsnCounts[0x374e0] = 1

EsoDoom.AotBlocks[0x374e4] = function(S)
        -- 0x000374e4 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x000374e8 BNE
        if S.R14 ~= S.R12 then S.pc = 0x3746c else S.pc = 0x374ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x374e4] = 2

EsoDoom.AotBlocks[0x374ec] = function(S)
        -- 0x000374ec ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000374f0 ADDI
        S.R11 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000374f4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000374f8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000374fc JAL
        S.R1 = 0x37500
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x374ec] = 5

EsoDoom.AotBlocks[0x37500] = function(S)
        -- 0x00037500 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037504 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037508 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x3750c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37500] = 3

EsoDoom.AotBlocks[0x3750c] = function(S)
        -- 0x0003750c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037510 SH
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
        -- 0x00037514 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37518 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3750c] = 3

EsoDoom.AotBlocks[0x37518] = function(S)
        -- 0x00037518 LH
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
        -- 0x0003751c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037520 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037524 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037528 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003752c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037530 LUI
        S.R14 = 0x49a000
        -- 0x00037534 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037538 LH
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
        -- 0x0003753c LH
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
        -- 0x00037540 LH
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
        -- 0x00037544 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037548 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003754c JAL
        S.pc = 0x3756c
        return
end
EsoDoom.AotBlockInsnCounts[0x37518] = 14

EsoDoom.AotBlocks[0x37550] = function(S)
        -- 0x00037550 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37558 else S.pc = 0x37554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37550] = 1

EsoDoom.AotBlocks[0x37554] = function(S)
        -- 0x00037554 JAL
        S.pc = 0x38a98
        return
end
EsoDoom.AotBlockInsnCounts[0x37554] = 1

EsoDoom.AotBlocks[0x37558] = function(S)
        -- 0x00037558 BNE
        if S.R17 ~= S.R13 then S.pc = 0x37560 else S.pc = 0x3755c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37558] = 1

EsoDoom.AotBlocks[0x3755c] = function(S)
        -- 0x0003755c JAL
        S.pc = 0x38a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x3755c] = 1

EsoDoom.AotBlocks[0x37560] = function(S)
        -- 0x00037560 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037564 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037568 BEQ
        if S.R11 == S.R15 then S.pc = 0x3746c else S.pc = 0x3756c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37560] = 3

EsoDoom.AotBlocks[0x3756c] = function(S)
        -- 0x0003756c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037570 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37550 else S.pc = 0x37574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3756c] = 2

EsoDoom.AotBlocks[0x37574] = function(S)
        -- 0x00037574 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037578 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003757c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037580 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037584 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037588 SH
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
        -- 0x0003758c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37574] = 7

EsoDoom.AotBlocks[0x37590] = function(S)
        -- 0x00037590 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037594 JAL
        S.pc = 0x374b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37590] = 2

EsoDoom.AotBlocks[0x37598] = function(S)
        -- 0x00037598 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003759c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000375a0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000375a4 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000375a8 JAL
        S.R1 = 0x375ac
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x37598] = 5

EsoDoom.AotBlocks[0x375ac] = function(S)
        -- 0x000375ac LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000375b0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000375b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x375b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x375ac] = 3

EsoDoom.AotBlocks[0x375b8] = function(S)
        -- 0x000375b8 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000375bc SH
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
        -- 0x000375c0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x375c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x375b8] = 3

EsoDoom.AotBlocks[0x375c4] = function(S)
        -- 0x000375c4 LH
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
        -- 0x000375c8 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000375cc SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000375d0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000375d4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000375d8 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000375dc LUI
        S.R14 = 0x49a000
        -- 0x000375e0 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000375e4 LH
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
        -- 0x000375e8 LH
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
        -- 0x000375ec LH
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
        -- 0x000375f0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000375f4 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000375f8 JAL
        S.pc = 0x37618
        return
end
EsoDoom.AotBlockInsnCounts[0x375c4] = 14

EsoDoom.AotBlocks[0x375fc] = function(S)
        -- 0x000375fc BNE
        if S.R16 ~= S.R13 then S.pc = 0x37604 else S.pc = 0x37600 end
        return
end
EsoDoom.AotBlockInsnCounts[0x375fc] = 1

EsoDoom.AotBlocks[0x37600] = function(S)
        -- 0x00037600 JAL
        S.pc = 0x38ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x37600] = 1

EsoDoom.AotBlocks[0x37604] = function(S)
        -- 0x00037604 BNE
        if S.R17 ~= S.R13 then S.pc = 0x3760c else S.pc = 0x37608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37604] = 1

EsoDoom.AotBlocks[0x37608] = function(S)
        -- 0x00037608 JAL
        S.pc = 0x38aec
        return
end
EsoDoom.AotBlockInsnCounts[0x37608] = 1

EsoDoom.AotBlocks[0x3760c] = function(S)
        -- 0x0003760c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037610 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037614 BEQ
        if S.R11 == S.R15 then S.pc = 0x3746c else S.pc = 0x37618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3760c] = 3

EsoDoom.AotBlocks[0x37618] = function(S)
        -- 0x00037618 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0003761c BNE
        if S.R10 ~= S.R13 then S.pc = 0x375fc else S.pc = 0x37620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37618] = 2

EsoDoom.AotBlocks[0x37620] = function(S)
        -- 0x00037620 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037624 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037628 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0003762c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037630 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037634 SH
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
        -- 0x00037638 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37620] = 7

EsoDoom.AotBlocks[0x3763c] = function(S)
        -- 0x0003763c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037640 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037644 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037648 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003764c JAL
        S.R1 = 0x37650
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x3763c] = 5

EsoDoom.AotBlocks[0x37650] = function(S)
        -- 0x00037650 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037654 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037658 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x3765c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37650] = 3

EsoDoom.AotBlocks[0x3765c] = function(S)
        -- 0x0003765c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037660 SH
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
        -- 0x00037664 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3765c] = 3

EsoDoom.AotBlocks[0x37668] = function(S)
        -- 0x00037668 LH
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
        -- 0x0003766c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037670 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037674 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037678 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003767c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037680 LUI
        S.R14 = 0x49a000
        -- 0x00037684 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037688 LH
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
        -- 0x0003768c LH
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
        -- 0x00037690 LH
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
        -- 0x00037694 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037698 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003769c JAL
        S.pc = 0x376bc
        return
end
EsoDoom.AotBlockInsnCounts[0x37668] = 14

EsoDoom.AotBlocks[0x376a0] = function(S)
        -- 0x000376a0 BNE
        if S.R16 ~= S.R13 then S.pc = 0x376a8 else S.pc = 0x376a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x376a0] = 1

EsoDoom.AotBlocks[0x376a4] = function(S)
        -- 0x000376a4 JAL
        S.pc = 0x38ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x376a4] = 1

EsoDoom.AotBlocks[0x376a8] = function(S)
        -- 0x000376a8 BNE
        if S.R17 ~= S.R13 then S.pc = 0x376b0 else S.pc = 0x376ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x376a8] = 1

EsoDoom.AotBlocks[0x376ac] = function(S)
        -- 0x000376ac JAL
        S.pc = 0x38b08
        return
end
EsoDoom.AotBlockInsnCounts[0x376ac] = 1

EsoDoom.AotBlocks[0x376b0] = function(S)
        -- 0x000376b0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000376b4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000376b8 BEQ
        if S.R11 == S.R15 then S.pc = 0x3746c else S.pc = 0x376bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x376b0] = 3

EsoDoom.AotBlocks[0x376bc] = function(S)
        -- 0x000376bc LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000376c0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x376a0 else S.pc = 0x376c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x376bc] = 2

EsoDoom.AotBlocks[0x376c4] = function(S)
        -- 0x000376c4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000376c8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000376cc ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000376d0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000376d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000376d8 SH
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
        -- 0x000376dc JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x376c4] = 7

EsoDoom.AotBlocks[0x376e0] = function(S)
        -- 0x000376e0 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000376e4 SH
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
        -- 0x000376e8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3775c else S.pc = 0x376ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x376e0] = 3

EsoDoom.AotBlocks[0x376ec] = function(S)
        -- 0x000376ec LH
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
        -- 0x000376f0 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000376f4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000376f8 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000376fc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037700 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037704 LUI
        S.R14 = 0x49a000
        -- 0x00037708 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x0003770c LH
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
        -- 0x00037710 LH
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
        -- 0x00037714 LH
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
        -- 0x00037718 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0003771c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037720 JAL
        S.pc = 0x37740
        return
end
EsoDoom.AotBlockInsnCounts[0x376ec] = 14

EsoDoom.AotBlocks[0x37724] = function(S)
        -- 0x00037724 BNE
        if S.R16 ~= S.R13 then S.pc = 0x3772c else S.pc = 0x37728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37724] = 1

EsoDoom.AotBlocks[0x37728] = function(S)
        -- 0x00037728 JAL
        S.pc = 0x38724
        return
end
EsoDoom.AotBlockInsnCounts[0x37728] = 1

EsoDoom.AotBlocks[0x3772c] = function(S)
        -- 0x0003772c BNE
        if S.R17 ~= S.R13 then S.pc = 0x37734 else S.pc = 0x37730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3772c] = 1

EsoDoom.AotBlocks[0x37730] = function(S)
        -- 0x00037730 JAL
        S.pc = 0x3873c
        return
end
EsoDoom.AotBlockInsnCounts[0x37730] = 1

EsoDoom.AotBlocks[0x37734] = function(S)
        -- 0x00037734 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037738 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0003773c BEQ
        if S.R11 == S.R15 then S.pc = 0x3775c else S.pc = 0x37740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37734] = 3

EsoDoom.AotBlocks[0x37740] = function(S)
        -- 0x00037740 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037744 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37724 else S.pc = 0x37748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37740] = 2

EsoDoom.AotBlocks[0x37748] = function(S)
        -- 0x00037748 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0003774c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037750 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037754 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037758 SH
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
        -- 0x0003775c JAL
        S.R1 = 0x37760
        S.pc = 0x17fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x37748] = 6

EsoDoom.AotBlocks[0x3775c] = function(S)
        -- 0x0003775c JAL
        S.R1 = 0x37760
        S.pc = 0x17fb4
        return
end
EsoDoom.AotBlockInsnCounts[0x3775c] = 1

EsoDoom.AotBlocks[0x37760] = function(S)
        -- 0x00037760 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037764 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37760] = 2

EsoDoom.AotBlocks[0x37768] = function(S)
        -- 0x00037768 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003776c JAL
        S.pc = 0x374b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37768] = 2

EsoDoom.AotBlocks[0x37770] = function(S)
        -- 0x00037770 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037774 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037778 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003777c JAL
        S.R1 = 0x37780
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x37770] = 4

EsoDoom.AotBlocks[0x37774] = function(S)
        -- 0x00037774 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037778 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003777c JAL
        S.R1 = 0x37780
        S.pc = 0x1fb50
        return
end
EsoDoom.AotBlockInsnCounts[0x37774] = 3

EsoDoom.AotBlocks[0x37780] = function(S)
        -- 0x00037780 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037784 BNE
        if S.R10 ~= S.R0 then S.pc = 0x374c4 else S.pc = 0x37788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37780] = 2

EsoDoom.AotBlocks[0x37788] = function(S)
        -- 0x00037788 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0003778c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37788] = 2

EsoDoom.AotBlocks[0x37790] = function(S)
        -- 0x00037790 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037794 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00037798 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003779c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000377a0 JAL
        S.R1 = 0x377a4
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x37790] = 5

EsoDoom.AotBlocks[0x37798] = function(S)
        -- 0x00037798 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003779c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000377a0 JAL
        S.R1 = 0x377a4
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x37798] = 3

EsoDoom.AotBlocks[0x377a4] = function(S)
        -- 0x000377a4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000377a8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x374c4 else S.pc = 0x377ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x377a4] = 2

EsoDoom.AotBlocks[0x377ac] = function(S)
        -- 0x000377ac ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000377b0 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x377ac] = 2

EsoDoom.AotBlocks[0x377b4] = function(S)
        -- 0x000377b4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000377b8 JAL
        S.pc = 0x37774
        return
end
EsoDoom.AotBlockInsnCounts[0x377b4] = 2

EsoDoom.AotBlocks[0x377bc] = function(S)
        -- 0x000377bc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000377c0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000377c4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000377c8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000377cc JAL
        S.R1 = 0x377d0
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x377bc] = 5

EsoDoom.AotBlocks[0x377d0] = function(S)
        -- 0x000377d0 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000377d4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000377d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x377dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x377d0] = 3

EsoDoom.AotBlocks[0x377dc] = function(S)
        -- 0x000377dc LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000377e0 SH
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
        -- 0x000377e4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x377e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x377dc] = 3

EsoDoom.AotBlocks[0x377e8] = function(S)
        -- 0x000377e8 LH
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
        -- 0x000377ec LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000377f0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000377f4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000377f8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000377fc ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037800 LUI
        S.R14 = 0x49a000
        -- 0x00037804 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037808 LH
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
        -- 0x0003780c LH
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
        -- 0x00037810 LH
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
        -- 0x00037814 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037818 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0003781c JAL
        S.pc = 0x3783c
        return
end
EsoDoom.AotBlockInsnCounts[0x377e8] = 14

EsoDoom.AotBlocks[0x37820] = function(S)
        -- 0x00037820 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37828 else S.pc = 0x37824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37820] = 1

EsoDoom.AotBlocks[0x37824] = function(S)
        -- 0x00037824 JAL
        S.pc = 0x38884
        return
end
EsoDoom.AotBlockInsnCounts[0x37824] = 1

EsoDoom.AotBlocks[0x37828] = function(S)
        -- 0x00037828 BNE
        if S.R17 ~= S.R13 then S.pc = 0x37830 else S.pc = 0x3782c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37828] = 1

EsoDoom.AotBlocks[0x3782c] = function(S)
        -- 0x0003782c JAL
        S.pc = 0x38830
        return
end
EsoDoom.AotBlockInsnCounts[0x3782c] = 1

EsoDoom.AotBlocks[0x37830] = function(S)
        -- 0x00037830 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037834 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037838 BEQ
        if S.R11 == S.R15 then S.pc = 0x3746c else S.pc = 0x3783c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37830] = 3

EsoDoom.AotBlocks[0x3783c] = function(S)
        -- 0x0003783c LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037840 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37820 else S.pc = 0x37844 end
        return
end
EsoDoom.AotBlockInsnCounts[0x3783c] = 2

EsoDoom.AotBlocks[0x37844] = function(S)
        -- 0x00037844 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037848 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0003784c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037850 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037854 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037858 SH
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
        -- 0x0003785c JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37844] = 7

EsoDoom.AotBlocks[0x37860] = function(S)
        -- 0x00037860 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037864 JAL
        S.pc = 0x374b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37860] = 2

EsoDoom.AotBlocks[0x37868] = function(S)
        -- 0x00037868 ADDI
        S.R12 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0003786c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00037870 JAL
        S.pc = 0x37798
        return
end
EsoDoom.AotBlockInsnCounts[0x37868] = 3

EsoDoom.AotBlocks[0x37874] = function(S)
        -- 0x00037874 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00037878 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0003787c JAL
        S.pc = 0x37798
        return
end
EsoDoom.AotBlockInsnCounts[0x37874] = 3

EsoDoom.AotBlocks[0x37880] = function(S)
        -- 0x00037880 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00037884 JAL
        S.pc = 0x374b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37880] = 2

EsoDoom.AotBlocks[0x37888] = function(S)
        -- 0x00037888 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0003788c ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037890 JAL
        S.pc = 0x37798
        return
end
EsoDoom.AotBlockInsnCounts[0x37888] = 3

EsoDoom.AotBlocks[0x37894] = function(S)
        -- 0x00037894 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00037898 JAL
        S.pc = 0x374b0
        return
end
EsoDoom.AotBlockInsnCounts[0x37894] = 2

EsoDoom.AotBlocks[0x3789c] = function(S)
        -- 0x0003789c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000378a0 JAL
        S.pc = 0x374b0
        return
end
EsoDoom.AotBlockInsnCounts[0x3789c] = 2

EsoDoom.AotBlocks[0x378a4] = function(S)
        -- 0x000378a4 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000378a8 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000378ac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000378b0 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000378b4 JAL
        S.R1 = 0x378b8
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x378a4] = 5

EsoDoom.AotBlocks[0x378b8] = function(S)
        -- 0x000378b8 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x000378bc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000378c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x378c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x378b8] = 3

EsoDoom.AotBlocks[0x378c4] = function(S)
        -- 0x000378c4 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x000378c8 SH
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
        -- 0x000378cc BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x378d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x378c4] = 3

EsoDoom.AotBlocks[0x378d0] = function(S)
        -- 0x000378d0 LH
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
        -- 0x000378d4 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x000378d8 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000378dc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000378e0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000378e4 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x000378e8 LUI
        S.R14 = 0x49a000
        -- 0x000378ec ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x000378f0 LH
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
        -- 0x000378f4 LH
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
        -- 0x000378f8 LH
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
        -- 0x000378fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037900 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037904 JAL
        S.pc = 0x37924
        return
end
EsoDoom.AotBlockInsnCounts[0x378d0] = 14

EsoDoom.AotBlocks[0x37908] = function(S)
        -- 0x00037908 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37910 else S.pc = 0x3790c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37908] = 1

EsoDoom.AotBlocks[0x3790c] = function(S)
        -- 0x0003790c JAL
        S.pc = 0x387f8
        return
end
EsoDoom.AotBlockInsnCounts[0x3790c] = 1

EsoDoom.AotBlocks[0x37910] = function(S)
        -- 0x00037910 BNE
        if S.R17 ~= S.R13 then S.pc = 0x37918 else S.pc = 0x37914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37910] = 1

EsoDoom.AotBlocks[0x37914] = function(S)
        -- 0x00037914 JAL
        S.pc = 0x38910
        return
end
EsoDoom.AotBlockInsnCounts[0x37914] = 1

EsoDoom.AotBlocks[0x37918] = function(S)
        -- 0x00037918 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0003791c ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037920 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37918] = 3

EsoDoom.AotBlocks[0x37924] = function(S)
        -- 0x00037924 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037928 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37908 else S.pc = 0x3792c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37924] = 2

EsoDoom.AotBlocks[0x3792c] = function(S)
        -- 0x0003792c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037930 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037934 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037938 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0003793c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037940 SH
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
        -- 0x00037944 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x3792c] = 7

EsoDoom.AotBlocks[0x37948] = function(S)
        -- 0x00037948 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0003794c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037950 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00037954 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037958 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x0003795c JAL
        S.R1 = 0x37960
        S.pc = 0x2b868
        return
end
EsoDoom.AotBlockInsnCounts[0x37948] = 6

EsoDoom.AotBlocks[0x37960] = function(S)
        -- 0x00037960 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037964 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037968 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x3796c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37960] = 3

EsoDoom.AotBlocks[0x3796c] = function(S)
        -- 0x0003796c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037970 SH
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
        -- 0x00037974 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37978 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x3796c] = 3

EsoDoom.AotBlocks[0x37978] = function(S)
        -- 0x00037978 LH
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
        -- 0x0003797c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037980 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037984 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037988 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0003798c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037990 LUI
        S.R14 = 0x49a000
        -- 0x00037994 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037998 LH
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
        -- 0x0003799c LH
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
        -- 0x000379a0 LH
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
        -- 0x000379a4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000379a8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000379ac JAL
        S.pc = 0x379c8
        return
end
EsoDoom.AotBlockInsnCounts[0x37978] = 14

EsoDoom.AotBlocks[0x379b0] = function(S)
        -- 0x000379b0 BEQ
        if S.R16 == S.R13 then S.pc = 0x387dc else S.pc = 0x379b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379b0] = 1

EsoDoom.AotBlocks[0x379b4] = function(S)
        -- 0x000379b4 BNE
        if S.R17 ~= S.R13 then S.pc = 0x379bc else S.pc = 0x379b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379b4] = 1

EsoDoom.AotBlocks[0x379b8] = function(S)
        -- 0x000379b8 JAL
        S.pc = 0x389b8
        return
end
EsoDoom.AotBlockInsnCounts[0x379b8] = 1

EsoDoom.AotBlocks[0x379bc] = function(S)
        -- 0x000379bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000379c0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000379c4 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x379c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379bc] = 3

EsoDoom.AotBlocks[0x379c8] = function(S)
        -- 0x000379c8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000379cc BNE
        if S.R10 ~= S.R13 then S.pc = 0x379b0 else S.pc = 0x379d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x379c8] = 2

EsoDoom.AotBlocks[0x379d0] = function(S)
        -- 0x000379d0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000379d4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000379d8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000379dc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000379e0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000379e4 SH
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
        -- 0x000379e8 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x379d0] = 7

EsoDoom.AotBlocks[0x379ec] = function(S)
        -- 0x000379ec ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000379f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000379f4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000379f8 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x000379fc JAL
        S.R1 = 0x37a00
        S.pc = 0x24200
        return
end
EsoDoom.AotBlockInsnCounts[0x379ec] = 5

EsoDoom.AotBlocks[0x37a00] = function(S)
        -- 0x00037a00 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037a04 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037a08 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a00] = 3

EsoDoom.AotBlocks[0x37a0c] = function(S)
        -- 0x00037a0c LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037a10 SH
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
        -- 0x00037a14 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37a18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a0c] = 3

EsoDoom.AotBlocks[0x37a18] = function(S)
        -- 0x00037a18 LH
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
        -- 0x00037a1c LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037a20 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037a24 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037a28 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037a2c ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037a30 LUI
        S.R14 = 0x49a000
        -- 0x00037a34 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037a38 LH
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
        -- 0x00037a3c LH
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
        -- 0x00037a40 LH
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
        -- 0x00037a44 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037a48 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037a4c JAL
        S.pc = 0x37a68
        return
end
EsoDoom.AotBlockInsnCounts[0x37a18] = 14

EsoDoom.AotBlocks[0x37a50] = function(S)
        -- 0x00037a50 BNE
        if S.R16 ~= S.R13 then S.pc = 0x37a58 else S.pc = 0x37a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a50] = 1

EsoDoom.AotBlocks[0x37a54] = function(S)
        -- 0x00037a54 JAL
        S.pc = 0x38c74
        return
end
EsoDoom.AotBlockInsnCounts[0x37a54] = 1

EsoDoom.AotBlocks[0x37a58] = function(S)
        -- 0x00037a58 BEQ
        if S.R17 == S.R13 then S.pc = 0x38948 else S.pc = 0x37a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a58] = 1

EsoDoom.AotBlocks[0x37a5c] = function(S)
        -- 0x00037a5c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037a60 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037a64 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a5c] = 3

EsoDoom.AotBlocks[0x37a68] = function(S)
        -- 0x00037a68 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037a6c BNE
        if S.R10 ~= S.R13 then S.pc = 0x37a50 else S.pc = 0x37a70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37a68] = 2

EsoDoom.AotBlocks[0x37a70] = function(S)
        -- 0x00037a70 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037a74 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037a78 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037a7c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037a80 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037a84 SH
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
        -- 0x00037a88 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37a70] = 7

EsoDoom.AotBlocks[0x37a8c] = function(S)
        -- 0x00037a8c ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037a90 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037a94 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037a98 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037a9c JAL
        S.R1 = 0x37aa0
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x37a8c] = 5

EsoDoom.AotBlocks[0x37aa0] = function(S)
        -- 0x00037aa0 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037aa4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037aa8 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x37aa0] = 3

EsoDoom.AotBlocks[0x37aac] = function(S)
        -- 0x00037aac LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037ab0 SH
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
        -- 0x00037ab4 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37ab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37aac] = 3

EsoDoom.AotBlocks[0x37ab8] = function(S)
        -- 0x00037ab8 LH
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
        -- 0x00037abc LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037ac0 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037ac4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037ac8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037acc ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037ad0 LUI
        S.R14 = 0x49a000
        -- 0x00037ad4 ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037ad8 LH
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
        -- 0x00037adc LH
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
        -- 0x00037ae0 LH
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
        -- 0x00037ae4 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037ae8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037aec JAL
        S.pc = 0x37b04
        return
end
EsoDoom.AotBlockInsnCounts[0x37ab8] = 14

EsoDoom.AotBlocks[0x37af0] = function(S)
        -- 0x00037af0 BEQ
        if S.R16 == S.R13 then S.pc = 0x38868 else S.pc = 0x37af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37af0] = 1

EsoDoom.AotBlocks[0x37af4] = function(S)
        -- 0x00037af4 BEQ
        if S.R17 == S.R13 then S.pc = 0x3884c else S.pc = 0x37af8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37af4] = 1

EsoDoom.AotBlocks[0x37af8] = function(S)
        -- 0x00037af8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037afc ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037b00 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37af8] = 3

EsoDoom.AotBlocks[0x37b04] = function(S)
        -- 0x00037b04 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037b08 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37af0 else S.pc = 0x37b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b04] = 2

EsoDoom.AotBlocks[0x37b0c] = function(S)
        -- 0x00037b0c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00037b10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00037b14 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00037b18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00037b1c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037b20 SH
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
        -- 0x00037b24 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37b0c] = 7

EsoDoom.AotBlocks[0x37b28] = function(S)
        -- 0x00037b28 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037b2c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00037b30 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037b34 JAL
        S.R1 = 0x37b38
        S.pc = 0x1f708
        return
end
EsoDoom.AotBlockInsnCounts[0x37b28] = 4

EsoDoom.AotBlocks[0x37b38] = function(S)
        -- 0x00037b38 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037b3c BNE
        if S.R10 ~= S.R0 then S.pc = 0x374c4 else S.pc = 0x37b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b38] = 2

EsoDoom.AotBlocks[0x37b40] = function(S)
        -- 0x00037b40 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00037b44 JAL
        S.pc = 0x37470
        return
end
EsoDoom.AotBlockInsnCounts[0x37b40] = 2

EsoDoom.AotBlocks[0x37b48] = function(S)
        -- 0x00037b48 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00037b4c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00037b50 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00037b54 JAL
        S.R1 = 0x37b58
        S.pc = 0x3654c
        return
end
EsoDoom.AotBlockInsnCounts[0x37b48] = 4

EsoDoom.AotBlocks[0x37b58] = function(S)
        -- 0x00037b58 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00037b5c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00037b60 BEQ
        if S.R10 == S.R0 then S.pc = 0x3746c else S.pc = 0x37b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b58] = 3

EsoDoom.AotBlocks[0x37b64] = function(S)
        -- 0x00037b64 LW
        S.R11 = S.mem[(S.R3 + (-116))] or 0
        -- 0x00037b68 SH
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
        -- 0x00037b6c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x3746c else S.pc = 0x37b70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x37b64] = 3

EsoDoom.AotBlocks[0x37b70] = function(S)
        -- 0x00037b70 LH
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
        -- 0x00037b74 LW
        S.R6 = S.mem[(S.R3 + (-224))] or 0
        -- 0x00037b78 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00037b7c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00037b80 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00037b84 ADD
        S.R6 = BitAnd((S.R6 + S.R14), 0xFFFFFFFF)
        -- 0x00037b88 LUI
        S.R14 = 0x49a000
        -- 0x00037b8c ADDI
        S.R14 = BitAnd((S.R14 + (1128)), 0xFFFFFFFF)
        -- 0x00037b90 LH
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
        -- 0x00037b94 LH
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
        -- 0x00037b98 LH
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
        -- 0x00037b9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00037ba0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00037ba4 JAL
        S.pc = 0x37bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x37b70] = 14

EsoDoom.AotBlocks[0x37ba8] = function(S)
        -- 0x00037ba8 BEQ
        if S.R16 == S.R13 then S.pc = 0x38980 else S.pc = 0x37bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x37ba8] = 1

EsoDoom.AotBlocks[0x37bac] = function(S)
        -- 0x00037bac BEQ
        if S.R17 == S.R13 then S.pc = 0x3892c else S.pc = 0x37bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bac] = 1

EsoDoom.AotBlocks[0x37bb0] = function(S)
        -- 0x00037bb0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00037bb4 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00037bb8 BEQ
        if S.R15 == S.R11 then S.pc = 0x3746c else S.pc = 0x37bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bb0] = 3

EsoDoom.AotBlocks[0x37bbc] = function(S)
        -- 0x00037bbc LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00037bc0 BNE
        if S.R10 ~= S.R13 then S.pc = 0x37ba8 else S.pc = 0x37bc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x37bbc] = 2

