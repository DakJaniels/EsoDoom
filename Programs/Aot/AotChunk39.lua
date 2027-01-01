-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x50654] = function(S)
        -- 0x00050654 BEQ
        if S.R22 == S.R0 then S.pc = 0x50870 else S.pc = 0x50658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50654] = 1

EsoDoom.AotBlocks[0x50658] = function(S)
        -- 0x00050658 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005065c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050660 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050664 JAL
        S.pc = 0x4e7a0
        return
end
EsoDoom.AotBlockInsnCounts[0x50658] = 4

EsoDoom.AotBlocks[0x50700] = function(S)
        -- 0x00050700 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00050704 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00050708 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x0005070c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050710 BEQ
        if S.R9 == S.R13 then S.pc = 0x509a0 else S.pc = 0x50714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50700] = 5

EsoDoom.AotBlocks[0x50714] = function(S)
        -- 0x00050714 FLD
        S.fpu.fld(10, S.R2 + (40))
        -- 0x00050718 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005071c BNE
        if S.R9 ~= S.R0 then S.pc = 0x50728 else S.pc = 0x50720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50714] = 3

EsoDoom.AotBlocks[0x50720] = function(S)
        -- 0x00050720 ADDI
        S.R13 = BitAnd((S.R22 + (-71)), 0xFFFFFFFF)
        -- 0x00050724 BEQ
        if S.R13 == S.R0 then S.pc = 0x50af0 else S.pc = 0x50728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50720] = 2

EsoDoom.AotBlocks[0x50728] = function(S)
        -- 0x00050728 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x509b0 else S.pc = 0x5072c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50728] = 1

EsoDoom.AotBlocks[0x5072c] = function(S)
        -- 0x0005072c OP_FP
        S.fpu.op_fp(10, 1, 10, 10, 17)
        -- 0x00050730 ADDI
        S.R29 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00050734 JAL
        S.pc = 0x509b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5072c] = 3

EsoDoom.AotBlocks[0x50738] = function(S)
        -- 0x00050738 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005073c LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050740 LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x00050744 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050748 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005074c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050750 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050754 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050758 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005075c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050760 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050764 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050768 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005076c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050770 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050774 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa70 else S.pc = 0x50778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50738] = 16

EsoDoom.AotBlocks[0x50754] = function(S)
        -- 0x00050754 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00050758 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005075c SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x00050760 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00050764 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050768 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005076c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050770 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00050774 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa70 else S.pc = 0x50778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50754] = 9

EsoDoom.AotBlocks[0x50778] = function(S)
        -- 0x00050778 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005077c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050780 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050784 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050788 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0005078c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x00050790 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050794 JAL
        S.R1 = 0x50798
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50778] = 8

EsoDoom.AotBlocks[0x50798] = function(S)
        -- 0x00050798 BEQ
        if S.R10 == S.R0 then S.pc = 0x507a0 else S.pc = 0x5079c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50798] = 1

EsoDoom.AotBlocks[0x5079c] = function(S)
        -- 0x0005079c JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5079c] = 1

EsoDoom.AotBlocks[0x507a0] = function(S)
        -- 0x000507a0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000507a4 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x000507a8 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x000507ac LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x000507b0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x000507b4 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000507b8 JAL
        S.pc = 0x4fa70
        return
end
EsoDoom.AotBlockInsnCounts[0x507a0] = 7

EsoDoom.AotBlocks[0x507bc] = function(S)
        -- 0x000507bc ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000507c0 JAL
        S.pc = 0x501c4
        return
end
EsoDoom.AotBlockInsnCounts[0x507bc] = 2

EsoDoom.AotBlocks[0x507d8] = function(S)
        -- 0x000507d8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x000507dc BNE
        if S.R14 ~= S.R0 then S.pc = 0x507e4 else S.pc = 0x507e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x507d8] = 2

EsoDoom.AotBlocks[0x507e0] = function(S)
        -- 0x000507e0 JAL
        S.pc = 0x4e80c
        return
end
EsoDoom.AotBlockInsnCounts[0x507e0] = 1

EsoDoom.AotBlocks[0x507e4] = function(S)
        -- 0x000507e4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000507e8 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x000507ec LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x000507f0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000507f4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000507f8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000507fc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050800 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00050804 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00050808 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005080c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51090 else S.pc = 0x50810 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x507e4] = 11

EsoDoom.AotBlocks[0x50808] = function(S)
        -- 0x00050808 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005080c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51090 else S.pc = 0x50810 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50808] = 2

EsoDoom.AotBlocks[0x50810] = function(S)
        -- 0x00050810 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050814 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050818 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005081c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050820 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050824 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050828 JAL
        S.R1 = 0x5082c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50810] = 7

EsoDoom.AotBlocks[0x5082c] = function(S)
        -- 0x0005082c BEQ
        if S.R10 == S.R0 then S.pc = 0x50834 else S.pc = 0x50830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5082c] = 1

EsoDoom.AotBlocks[0x50830] = function(S)
        -- 0x00050830 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x50830] = 1

EsoDoom.AotBlocks[0x50834] = function(S)
        -- 0x00050834 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x00050838 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005083c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050840 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050844 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050848 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005084c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050850 JAL
        S.pc = 0x4eb00
        return
end
EsoDoom.AotBlockInsnCounts[0x50834] = 8

EsoDoom.AotBlocks[0x50854] = function(S)
        -- 0x00050854 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050858 ADD
        S.R15 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0005085c SUB
        S.R24 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00050860 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00050864 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb10 else S.pc = 0x50868 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50854] = 5

EsoDoom.AotBlocks[0x50868] = function(S)
        -- 0x00050868 ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005086c JAL
        S.pc = 0x4fb10
        return
end
EsoDoom.AotBlockInsnCounts[0x50868] = 2

EsoDoom.AotBlocks[0x50870] = function(S)
        -- 0x00050870 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050874 JAL
        S.pc = 0x4e7d4
        return
end
EsoDoom.AotBlockInsnCounts[0x50870] = 2

EsoDoom.AotBlocks[0x508b4] = function(S)
        -- 0x000508b4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x000508b8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000508bc JAL
        S.pc = 0x50024
        return
end
EsoDoom.AotBlockInsnCounts[0x508b4] = 3

EsoDoom.AotBlocks[0x50930] = function(S)
        -- 0x00050930 LW
        S.R12 = S.mem[(S.R2 + (80))] or 0
        -- 0x00050934 LW
        S.R11 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050938 SUB
        S.R8 = BitAnd((S.R26 - S.R12), 0xFFFFFFFF)
        -- 0x0005093c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050940 JAL
        S.R1 = 0x50944
        S.pc = 0x541f0
        return
end
EsoDoom.AotBlockInsnCounts[0x50930] = 5

EsoDoom.AotBlocks[0x50944] = function(S)
        -- 0x00050944 LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050948 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005094c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050950 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050954 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050958 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005095c SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x00050960 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00050964 SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x00050968 JAL
        S.R1 = 0x5096c
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x50944] = 10

EsoDoom.AotBlocks[0x5096c] = function(S)
        -- 0x0005096c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050970 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050974 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050978 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005097c JAL
        S.R1 = 0x50980
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5096c] = 5

EsoDoom.AotBlocks[0x50980] = function(S)
        -- 0x00050980 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050984 ADDI
        S.R26 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00050988 SB
        do local a = S.R8 + (-1)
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
        -- 0x0005098c ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050990 JAL
        S.pc = 0x5017c
        return
end
EsoDoom.AotBlockInsnCounts[0x50980] = 5

EsoDoom.AotBlocks[0x50994] = function(S)
        -- 0x00050994 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x00050998 JAL
        S.R1 = 0x5099c
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x50994] = 2

EsoDoom.AotBlocks[0x5099c] = function(S)
        -- 0x0005099c JAL
        S.pc = 0x4e898
        return
end
EsoDoom.AotBlockInsnCounts[0x5099c] = 1

EsoDoom.AotBlocks[0x509a0] = function(S)
        -- 0x000509a0 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5167c else S.pc = 0x509a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x509a0] = 1

EsoDoom.AotBlocks[0x509a4] = function(S)
        -- 0x000509a4 FLD
        S.fpu.fld(10, S.R2 + (40))
        -- 0x000509a8 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000509ac ADDI
        S.R9 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000509b0 ADDI
        S.R15 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x000509b4 BNE
        if S.R22 ~= S.R15 then S.pc = 0x510d8 else S.pc = 0x509b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x509a4] = 5

EsoDoom.AotBlocks[0x509b0] = function(S)
        -- 0x000509b0 ADDI
        S.R15 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x000509b4 BNE
        if S.R22 ~= S.R15 then S.pc = 0x510d8 else S.pc = 0x509b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x509b0] = 2

EsoDoom.AotBlocks[0x509b8] = function(S)
        -- 0x000509b8 ADDI
        S.R14 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x000509bc ADDI
        S.R13 = BitAnd((S.R2 + (132)), 0xFFFFFFFF)
        -- 0x000509c0 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000509c4 ADDI
        S.R15 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000509c8 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000509cc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000509d0 SW
        S.mem[(S.R2 + (64))] = S.R29
        -- 0x000509d4 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000509d8 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x000509dc FSD
        S.fpu.fsd(10, S.R2 + (16))
        -- 0x000509e0 JAL
        S.R1 = 0x509e4
        S.pc = 0x5516c
        return
end
EsoDoom.AotBlockInsnCounts[0x509b8] = 11

EsoDoom.AotBlocks[0x509e4] = function(S)
        -- 0x000509e4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000509e8 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x000509ec FLD
        S.fpu.fld(10, S.R2 + (16))
        -- 0x000509f0 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x000509f4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000509f8 LW
        S.R29 = S.mem[(S.R2 + (64))] or 0
        -- 0x000509fc ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050a00 ADD
        S.R12 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00050a04 BEQ
        if S.R13 == S.R14 then S.pc = 0x514c8 else S.pc = 0x50a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x509e4] = 9

EsoDoom.AotBlocks[0x50a08] = function(S)
        -- 0x00050a08 LW
        S.R14 = S.mem[(S.R2 + (132))] or 0
        -- 0x00050a0c OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00050a10 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00050a14 OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x00050a18 BNE
        if S.R14 ~= S.R0 then S.pc = 0x514a0 else S.pc = 0x50a1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a08] = 5

EsoDoom.AotBlocks[0x50a0c] = function(S)
        -- 0x00050a0c OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00050a10 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00050a14 OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x00050a18 BNE
        if S.R14 ~= S.R0 then S.pc = 0x514a0 else S.pc = 0x50a1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a0c] = 4

EsoDoom.AotBlocks[0x50a1c] = function(S)
        -- 0x00050a1c LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x00050a20 BGEU
        if S.R14 >= S.R12 then S.pc = 0x5174c else S.pc = 0x50a24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a1c] = 2

EsoDoom.AotBlocks[0x50a24] = function(S)
        -- 0x00050a24 ADDI
        S.R11 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00050a28 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00050a2c SW
        S.mem[(S.R2 + (168))] = S.R15
        -- 0x00050a30 SB
        do local a = S.R14 + (0)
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
        -- 0x00050a34 LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x00050a38 BLTU
        if S.R14 < S.R12 then S.pc = 0x50a28 else S.pc = 0x50a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a24] = 6

EsoDoom.AotBlocks[0x50a28] = function(S)
        -- 0x00050a28 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00050a2c SW
        S.mem[(S.R2 + (168))] = S.R15
        -- 0x00050a30 SB
        do local a = S.R14 + (0)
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
        -- 0x00050a34 LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x00050a38 BLTU
        if S.R14 < S.R12 then S.pc = 0x50a28 else S.pc = 0x50a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a28] = 5

EsoDoom.AotBlocks[0x50a3c] = function(S)
        -- 0x00050a3c SUB
        S.R15 = BitAnd((S.R14 - S.R26), 0xFFFFFFFF)
        -- 0x00050a40 ADDI
        S.R13 = BitAnd((S.R0 + (71)), 0xFFFFFFFF)
        -- 0x00050a44 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00050a48 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x00050a4c BEQ
        if S.R22 == S.R13 then S.pc = 0x50b5c else S.pc = 0x50a50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a3c] = 5

EsoDoom.AotBlocks[0x50a50] = function(S)
        -- 0x00050a50 ADDI
        S.R14 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00050a54 BNE
        if S.R22 ~= S.R14 then S.pc = 0x50b6c else S.pc = 0x50a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a50] = 2

EsoDoom.AotBlocks[0x50a58] = function(S)
        -- 0x00050a58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050a5c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R9), 0xFFFFFFFF)
        -- 0x00050a60 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x516e0 else S.pc = 0x50a64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a58] = 3

EsoDoom.AotBlocks[0x50a64] = function(S)
        -- 0x00050a64 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5148c else S.pc = 0x50a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a64] = 1

EsoDoom.AotBlocks[0x50a68] = function(S)
        -- 0x00050a68 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00050a6c ADDI
        S.R24 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x00050a70 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x00050a74 BNE
        if S.R6 ~= S.R0 then S.pc = 0x514ec else S.pc = 0x50a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a68] = 4

EsoDoom.AotBlocks[0x50a70] = function(S)
        -- 0x00050a70 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x00050a74 BNE
        if S.R6 ~= S.R0 then S.pc = 0x514ec else S.pc = 0x50a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a70] = 2

EsoDoom.AotBlocks[0x50a78] = function(S)
        -- 0x00050a78 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050a7c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050a80 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050a84 BEQ
        if S.R29 == S.R0 then S.pc = 0x5115c else S.pc = 0x50a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a78] = 4

EsoDoom.AotBlocks[0x50a84] = function(S)
        -- 0x00050a84 BEQ
        if S.R29 == S.R0 then S.pc = 0x5115c else S.pc = 0x50a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50a84] = 1

EsoDoom.AotBlocks[0x50a88] = function(S)
        -- 0x00050a88 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00050a8c SB
        do local a = S.R2 + (127)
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
        -- 0x00050a90 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00050a94 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050a98 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050a9c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050aa0 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050aa4 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00050aa8 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x50a88] = 9

EsoDoom.AotBlocks[0x50a94] = function(S)
        -- 0x00050a94 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050a98 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050a9c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050aa0 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050aa4 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00050aa8 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x50a94] = 6

EsoDoom.AotBlocks[0x50af0] = function(S)
        -- 0x00050af0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50afc else S.pc = 0x50af4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50af0] = 1

EsoDoom.AotBlocks[0x50af4] = function(S)
        -- 0x00050af4 OP_FP
        S.fpu.op_fp(10, 1, 10, 10, 17)
        -- 0x00050af8 ADDI
        S.R29 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00050afc ADDI
        S.R15 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x00050b00 ADDI
        S.R14 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x00050b04 ADDI
        S.R13 = BitAnd((S.R2 + (132)), 0xFFFFFFFF)
        -- 0x00050b08 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050b0c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00050b10 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050b14 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x00050b18 SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x00050b1c SW
        S.mem[(S.R2 + (36))] = S.R17
        -- 0x00050b20 FSD
        S.fpu.fsd(10, S.R2 + (16))
        -- 0x00050b24 JAL
        S.R1 = 0x50b28
        S.pc = 0x5516c
        return
end
EsoDoom.AotBlockInsnCounts[0x50af4] = 13

EsoDoom.AotBlocks[0x50afc] = function(S)
        -- 0x00050afc ADDI
        S.R15 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x00050b00 ADDI
        S.R14 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x00050b04 ADDI
        S.R13 = BitAnd((S.R2 + (132)), 0xFFFFFFFF)
        -- 0x00050b08 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050b0c ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00050b10 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050b14 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x00050b18 SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x00050b1c SW
        S.mem[(S.R2 + (36))] = S.R17
        -- 0x00050b20 FSD
        S.fpu.fsd(10, S.R2 + (16))
        -- 0x00050b24 JAL
        S.R1 = 0x50b28
        S.pc = 0x5516c
        return
end
EsoDoom.AotBlockInsnCounts[0x50afc] = 11

EsoDoom.AotBlocks[0x50b28] = function(S)
        -- 0x00050b28 FLD
        S.fpu.fld(10, S.R2 + (16))
        -- 0x00050b2c LW
        S.R17 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050b30 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050b34 LW
        S.R29 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050b38 ADDI
        S.R9 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050b3c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050b40 SW
        S.mem[(S.R2 + (32))] = S.R9
        -- 0x00050b44 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050b48 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51204 else S.pc = 0x50b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b28] = 9

EsoDoom.AotBlocks[0x50b44] = function(S)
        -- 0x00050b44 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050b48 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51204 else S.pc = 0x50b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b44] = 2

EsoDoom.AotBlocks[0x50b4c] = function(S)
        -- 0x00050b4c LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x00050b50 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x00050b54 SUB
        S.R15 = BitAnd((S.R14 - S.R26), 0xFFFFFFFF)
        -- 0x00050b58 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00050b5c SLTI
        do local a = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (-3)) and 1 or 0 end
        -- 0x00050b60 BNE
        if S.R14 ~= S.R0 then S.pc = 0x50b68 else S.pc = 0x50b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b4c] = 6

EsoDoom.AotBlocks[0x50b5c] = function(S)
        -- 0x00050b5c SLTI
        do local a = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (-3)) and 1 or 0 end
        -- 0x00050b60 BNE
        if S.R14 ~= S.R0 then S.pc = 0x50b68 else S.pc = 0x50b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b5c] = 2

EsoDoom.AotBlocks[0x50b64] = function(S)
        -- 0x00050b64 BGE
        do local a = S.R9; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50c98 else S.pc = 0x50b68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b64] = 1

EsoDoom.AotBlocks[0x50b68] = function(S)
        -- 0x00050b68 ADDI
        S.R24 = BitAnd((S.R24 + (-2)), 0xFFFFFFFF)
        -- 0x00050b6c ADDI
        S.R25 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x00050b70 SB
        do local a = S.R2 + (144)
          local v = S.R24; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00050b74 SW
        S.mem[(S.R2 + (132))] = S.R25
        -- 0x00050b78 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51408 else S.pc = 0x50b7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b68] = 5

EsoDoom.AotBlocks[0x50b6c] = function(S)
        -- 0x00050b6c ADDI
        S.R25 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x00050b70 SB
        do local a = S.R2 + (144)
          local v = S.R24; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00050b74 SW
        S.mem[(S.R2 + (132))] = S.R25
        -- 0x00050b78 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51408 else S.pc = 0x50b7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b6c] = 4

EsoDoom.AotBlocks[0x50b7c] = function(S)
        -- 0x00050b7c ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x00050b80 SB
        do local a = S.R2 + (145)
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
        -- 0x00050b84 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00050b88 BGE
        do local a = S.R14; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51420 else S.pc = 0x50b8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50b7c] = 4

EsoDoom.AotBlocks[0x50b8c] = function(S)
        -- 0x00050b8c ADDI
        S.R15 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00050b90 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050b94 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x00050b98 SW
        S.mem[(S.R2 + (36))] = S.R17
        -- 0x00050b9c ADDI
        S.R8 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050ba0 SW
        S.mem[(S.R2 + (64))] = S.R15
        -- 0x00050ba4 ADDI
        S.R25 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050ba8 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x00050bac ADDI
        S.R18 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x00050bb0 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050bb4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050bb8 JAL
        S.R1 = 0x50bbc
        S.pc = 0x63414
        return
end
EsoDoom.AotBlockInsnCounts[0x50b8c] = 12

EsoDoom.AotBlocks[0x50bb0] = function(S)
        -- 0x00050bb0 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050bb4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050bb8 JAL
        S.R1 = 0x50bbc
        S.pc = 0x63414
        return
end
EsoDoom.AotBlockInsnCounts[0x50bb0] = 3

EsoDoom.AotBlocks[0x50bbc] = function(S)
        -- 0x00050bbc ADDI
        S.R14 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050bc0 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050bc4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050bc8 SB
        do local a = S.R9 + (-1)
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
        -- 0x00050bcc ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00050bd0 JAL
        S.R1 = 0x50bd4
        S.pc = 0x63390
        return
end
EsoDoom.AotBlockInsnCounts[0x50bbc] = 6

EsoDoom.AotBlocks[0x50bd4] = function(S)
        -- 0x00050bd4 ADDI
        S.R22 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050bd8 ADDI
        S.R15 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00050bdc ADDI
        S.R18 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x00050be0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050be4 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50bb0 else S.pc = 0x50be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50bd4] = 5

EsoDoom.AotBlocks[0x50be8] = function(S)
        -- 0x00050be8 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050bec ADDI
        S.R13 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00050bf0 SB
        do local a = S.R22 + (-1)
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
        -- 0x00050bf4 ADDI
        S.R14 = BitAnd((S.R9 + (-2)), 0xFFFFFFFF)
        -- 0x00050bf8 ADDI
        S.R13 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x00050bfc LW
        S.R17 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050c00 LW
        S.R15 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050c04 LW
        S.R29 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050c08 LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x00050c0c ADDI
        S.R18 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00050c10 BGEU
        if S.R14 >= S.R13 then S.pc = 0x51714 else S.pc = 0x50c14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50be8] = 11

EsoDoom.AotBlocks[0x50c14] = function(S)
        -- 0x00050c14 ADDI
        S.R10 = BitAnd((S.R2 + (146)), 0xFFFFFFFF)
        -- 0x00050c18 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050c1c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050c20 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00050c24 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050c28 SB
        do local a = S.R13 + (-1)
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
        -- 0x00050c2c ADDI
        S.R12 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x00050c30 BNE
        if S.R14 ~= S.R12 then S.pc = 0x50c1c else S.pc = 0x50c34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c14] = 8

EsoDoom.AotBlocks[0x50c1c] = function(S)
        -- 0x00050c1c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050c20 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00050c24 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00050c28 SB
        do local a = S.R13 + (-1)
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
        -- 0x00050c2c ADDI
        S.R12 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x00050c30 BNE
        if S.R14 ~= S.R12 then S.pc = 0x50c1c else S.pc = 0x50c34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c1c] = 6

EsoDoom.AotBlocks[0x50c34] = function(S)
        -- 0x00050c34 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00050c38 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00050c3c SUB
        S.R14 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00050c40 ADDI
        S.R13 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00050c44 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00050c48 SW
        S.mem[(S.R2 + (60))] = S.R14
        -- 0x00050c4c LW
        S.R12 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050c50 LW
        S.R13 = S.mem[(S.R2 + (60))] or 0
        -- 0x00050c54 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050c58 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00050c5c BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51384 else S.pc = 0x50c60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c34] = 11

EsoDoom.AotBlocks[0x50c4c] = function(S)
        -- 0x00050c4c LW
        S.R12 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050c50 LW
        S.R13 = S.mem[(S.R2 + (60))] or 0
        -- 0x00050c54 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00050c58 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00050c5c BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51384 else S.pc = 0x50c60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c4c] = 5

EsoDoom.AotBlocks[0x50c60] = function(S)
        -- 0x00050c60 LW
        S.R14 = S.mem[(S.R2 + (48))] or 0
        -- 0x00050c64 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00050c68 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050c6c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050c70 ANDI
        S.R6 = EsoDoom.BitAnd(S.R15, 0xfffffbff)
        -- 0x00050c74 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050c78 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x00050c7c ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00050c80 BEQ
        if S.R29 == S.R0 then S.pc = 0x51340 else S.pc = 0x50c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c60] = 9

EsoDoom.AotBlocks[0x50c68] = function(S)
        -- 0x00050c68 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050c6c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050c70 ANDI
        S.R6 = EsoDoom.BitAnd(S.R15, 0xfffffbff)
        -- 0x00050c74 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050c78 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x00050c7c ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00050c80 BEQ
        if S.R29 == S.R0 then S.pc = 0x51340 else S.pc = 0x50c84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c68] = 7

EsoDoom.AotBlocks[0x50c84] = function(S)
        -- 0x00050c84 ADDI
        S.R30 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00050c88 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050c8c SB
        do local a = S.R2 + (127)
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
        -- 0x00050c90 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00050c94 JAL
        S.pc = 0x4ecf4
        return
end
EsoDoom.AotBlockInsnCounts[0x50c84] = 5

EsoDoom.AotBlocks[0x50c98] = function(S)
        -- 0x00050c98 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050c9c BLT
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x511d8 else S.pc = 0x50ca0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50c98] = 2

EsoDoom.AotBlocks[0x50ca0] = function(S)
        -- 0x00050ca0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x00050ca4 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00050ca8 BEQ
        if S.R14 == S.R0 then S.pc = 0x50cb4 else S.pc = 0x50cac end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ca0] = 3

EsoDoom.AotBlocks[0x50cac] = function(S)
        -- 0x00050cac LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x00050cb0 ADD
        S.R13 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00050cb4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x00050cb8 BEQ
        if S.R6 == S.R0 then S.pc = 0x50cc0 else S.pc = 0x50cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x50cac] = 4

EsoDoom.AotBlocks[0x50cb4] = function(S)
        -- 0x00050cb4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x00050cb8 BEQ
        if S.R6 == S.R0 then S.pc = 0x50cc0 else S.pc = 0x50cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x50cb4] = 2

EsoDoom.AotBlocks[0x50cbc] = function(S)
        -- 0x00050cbc BLT
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x514e8 else S.pc = 0x50cc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50cbc] = 1

EsoDoom.AotBlocks[0x50cc0] = function(S)
        -- 0x00050cc0 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050cc4 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00050cc8 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00050ccc ADDI
        S.R24 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x00050cd0 JAL
        S.pc = 0x50a84
        return
end
EsoDoom.AotBlockInsnCounts[0x50cc0] = 5

EsoDoom.AotBlocks[0x50d18] = function(S)
        -- 0x00050d18 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xfffffbff)
        -- 0x00050d1c ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00050d20 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x00050d24 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00050d28 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050d2c JAL
        S.pc = 0x4ff30
        return
end
EsoDoom.AotBlockInsnCounts[0x50d18] = 6

EsoDoom.AotBlocks[0x50d30] = function(S)
        -- 0x00050d30 LW
        S.R25 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050d34 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050d38 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R25, S.R15), 0xFFFFFFFF)
        -- 0x00050d3c BEQ
        if S.R14 == S.R0 then S.pc = 0x5175c else S.pc = 0x50d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d30] = 4

EsoDoom.AotBlocks[0x50d40] = function(S)
        -- 0x00050d40 LW
        S.R13 = S.mem[(S.R2 + (32))] or 0
        -- 0x00050d44 SW
        S.mem[(S.R2 + (68))] = S.R26
        -- 0x00050d48 SW
        S.mem[(S.R2 + (88))] = S.R27
        -- 0x00050d4c ADD
        S.R9 = BitAnd((S.R26 + S.R13), 0xFFFFFFFF)
        -- 0x00050d50 LW
        S.R27 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050d54 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00050d58 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050d5c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050d60 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00050d64 AUIPC
        S.R13 = 0x47cd64
        -- 0x00050d68 ADDI
        S.R13 = BitAnd((S.R13 + (-1396)), 0xFFFFFFFF)
        -- 0x00050d6c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00050d70 SW
        S.mem[(S.R2 + (72))] = S.R6
        -- 0x00050d74 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00050d78 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00050d7c SW
        S.mem[(S.R2 + (28))] = S.R18
        -- 0x00050d80 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50e14 else S.pc = 0x50d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d40] = 17

EsoDoom.AotBlocks[0x50d80] = function(S)
        -- 0x00050d80 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50e14 else S.pc = 0x50d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d80] = 1

EsoDoom.AotBlocks[0x50d84] = function(S)
        -- 0x00050d84 ADDI
        S.R27 = BitAnd((S.R27 + (-1)), 0xFFFFFFFF)
        -- 0x00050d88 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00050d8c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050d90 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050d94 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x00050d98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050d9c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00050da0 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x00050da4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050da8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00050dac ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050db0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50ec8 else S.pc = 0x50db4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d84] = 12

EsoDoom.AotBlocks[0x50d8c] = function(S)
        -- 0x00050d8c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050d90 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x00050d94 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x00050d98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00050d9c SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x00050da0 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x00050da4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050da8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00050dac ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050db0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50ec8 else S.pc = 0x50db4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50d8c] = 10

EsoDoom.AotBlocks[0x50db4] = function(S)
        -- 0x00050db4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050db8 SUB
        S.R18 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00050dbc ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050dc0 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50dc8 else S.pc = 0x50dc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50db4] = 4

EsoDoom.AotBlocks[0x50dc4] = function(S)
        -- 0x00050dc4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00050dc8 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50df4 else S.pc = 0x50dcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50dc4] = 2

EsoDoom.AotBlocks[0x50dc8] = function(S)
        -- 0x00050dc8 BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50df4 else S.pc = 0x50dcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50dc8] = 1

EsoDoom.AotBlocks[0x50dcc] = function(S)
        -- 0x00050dcc LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050dd0 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050dd4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050dd8 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050ddc SW
        S.mem[(S.R11 + (0))] = S.R22
        -- 0x00050de0 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050de4 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050de8 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50f34 else S.pc = 0x50dec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50dcc] = 8

EsoDoom.AotBlocks[0x50dec] = function(S)
        -- 0x00050dec LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050df0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050df4 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050df8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050dfc AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050e00 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050e04 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50e4c else S.pc = 0x50e08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50dec] = 7

EsoDoom.AotBlocks[0x50df4] = function(S)
        -- 0x00050df4 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x00050df8 SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00050dfc AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x00050e00 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00050e04 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50e4c else S.pc = 0x50e08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50df4] = 5

EsoDoom.AotBlocks[0x50e08] = function(S)
        -- 0x00050e08 ADD
        S.R22 = BitAnd((S.R22 + S.R10), 0xFFFFFFFF)
        -- 0x00050e0c BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50d80 else S.pc = 0x50e10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e08] = 2

EsoDoom.AotBlocks[0x50e10] = function(S)
        -- 0x00050e10 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50e1c else S.pc = 0x50e14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e10] = 1

EsoDoom.AotBlocks[0x50e14] = function(S)
        -- 0x00050e14 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00050e18 JAL
        S.pc = 0x50d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x50e14] = 2

EsoDoom.AotBlocks[0x50e1c] = function(S)
        -- 0x00050e1c SW
        S.mem[(S.R2 + (56))] = S.R27
        -- 0x00050e20 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050e24 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00050e28 LW
        S.R6 = S.mem[(S.R2 + (72))] or 0
        -- 0x00050e2c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00050e30 LW
        S.R27 = S.mem[(S.R2 + (88))] or 0
        -- 0x00050e34 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050e38 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00050e3c BLTU
        if S.R30 < S.R22 then S.pc = 0x50e44 else S.pc = 0x50e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e1c] = 9

EsoDoom.AotBlocks[0x50e3c] = function(S)
        -- 0x00050e3c BLTU
        if S.R30 < S.R22 then S.pc = 0x50e44 else S.pc = 0x50e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e3c] = 1

EsoDoom.AotBlocks[0x50e40] = function(S)
        -- 0x00050e40 JAL
        S.pc = 0x4fa80
        return
end
EsoDoom.AotBlockInsnCounts[0x50e40] = 1

EsoDoom.AotBlocks[0x50e44] = function(S)
        -- 0x00050e44 ADDI
        S.R22 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00050e48 JAL
        S.pc = 0x4fa80
        return
end
EsoDoom.AotBlockInsnCounts[0x50e44] = 2

EsoDoom.AotBlocks[0x50e4c] = function(S)
        -- 0x00050e4c LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050e50 AUIPC
        S.R31 = 0x47ce50
        -- 0x00050e54 ADDI
        S.R31 = BitAnd((S.R31 + (-1632)), 0xFFFFFFFF)
        -- 0x00050e58 BGE
        do local a = S.R24; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50f0c else S.pc = 0x50e5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e4c] = 4

EsoDoom.AotBlocks[0x50e5c] = function(S)
        -- 0x00050e5c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00050e60 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00050e64 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050e68 ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00050e6c JAL
        S.pc = 0x50e78
        return
end
EsoDoom.AotBlockInsnCounts[0x50e5c] = 5

EsoDoom.AotBlocks[0x50e70] = function(S)
        -- 0x00050e70 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00050e74 BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50ef4 else S.pc = 0x50e78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e70] = 2

EsoDoom.AotBlocks[0x50e78] = function(S)
        -- 0x00050e78 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00050e7c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050e80 SW
        S.mem[(S.R11 + (0))] = S.R13
        -- 0x00050e84 SW
        S.mem[(S.R11 + (4))] = S.R24
        -- 0x00050e88 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050e8c SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050e90 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050e94 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50e70 else S.pc = 0x50e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50e78] = 8

EsoDoom.AotBlocks[0x50e98] = function(S)
        -- 0x00050e98 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050e9c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050ea0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050ea4 JAL
        S.R1 = 0x50ea8
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50e98] = 4

EsoDoom.AotBlocks[0x50ea8] = function(S)
        -- 0x00050ea8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x51040 else S.pc = 0x50eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ea8] = 1

EsoDoom.AotBlocks[0x50eac] = function(S)
        -- 0x00050eac LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050eb0 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x00050eb4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050eb8 AUIPC
        S.R13 = 0x47ceb8
        -- 0x00050ebc ADDI
        S.R13 = BitAnd((S.R13 + (-1736)), 0xFFFFFFFF)
        -- 0x00050ec0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050ec4 JAL
        S.pc = 0x50e70
        return
end
EsoDoom.AotBlockInsnCounts[0x50eac] = 7

EsoDoom.AotBlocks[0x50ec8] = function(S)
        -- 0x00050ec8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050ecc LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050ed0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050ed4 JAL
        S.R1 = 0x50ed8
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50ec8] = 4

EsoDoom.AotBlocks[0x50ed8] = function(S)
        -- 0x00050ed8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x51040 else S.pc = 0x50edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ed8] = 1

EsoDoom.AotBlocks[0x50edc] = function(S)
        -- 0x00050edc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050ee0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050ee4 AUIPC
        S.R13 = 0x47cee4
        -- 0x00050ee8 ADDI
        S.R13 = BitAnd((S.R13 + (-1780)), 0xFFFFFFFF)
        -- 0x00050eec ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050ef0 JAL
        S.pc = 0x50db4
        return
end
EsoDoom.AotBlockInsnCounts[0x50edc] = 6

EsoDoom.AotBlocks[0x50ee4] = function(S)
        -- 0x00050ee4 AUIPC
        S.R13 = 0x47cee4
        -- 0x00050ee8 ADDI
        S.R13 = BitAnd((S.R13 + (-1780)), 0xFFFFFFFF)
        -- 0x00050eec ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050ef0 JAL
        S.pc = 0x50db4
        return
end
EsoDoom.AotBlockInsnCounts[0x50ee4] = 4

EsoDoom.AotBlocks[0x50ef4] = function(S)
        -- 0x00050ef4 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050ef8 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050efc ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00050f00 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00050f04 AUIPC
        S.R31 = 0x47cf04
        -- 0x00050f08 ADDI
        S.R31 = BitAnd((S.R31 + (-1812)), 0xFFFFFFFF)
        -- 0x00050f0c ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050f10 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050f14 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050f18 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050f1c SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x00050f20 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050f24 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51008 else S.pc = 0x50f28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50ef4] = 13

EsoDoom.AotBlocks[0x50f0c] = function(S)
        -- 0x00050f0c ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x00050f10 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00050f14 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00050f18 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x00050f1c SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x00050f20 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x00050f24 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51008 else S.pc = 0x50f28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f0c] = 7

EsoDoom.AotBlocks[0x50f28] = function(S)
        -- 0x00050f28 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050f2c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00050f30 JAL
        S.pc = 0x50e08
        return
end
EsoDoom.AotBlockInsnCounts[0x50f28] = 3

EsoDoom.AotBlocks[0x50f34] = function(S)
        -- 0x00050f34 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050f38 LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050f3c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050f40 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00050f44 JAL
        S.R1 = 0x50f48
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50f34] = 5

EsoDoom.AotBlocks[0x50f48] = function(S)
        -- 0x00050f48 BNE
        if S.R10 ~= S.R0 then S.pc = 0x51040 else S.pc = 0x50f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x50f48] = 1

EsoDoom.AotBlocks[0x50f4c] = function(S)
        -- 0x00050f4c LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050f50 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050f54 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050f58 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050f5c AUIPC
        S.R13 = 0x47cf5c
        -- 0x00050f60 ADDI
        S.R13 = BitAnd((S.R13 + (-1900)), 0xFFFFFFFF)
        -- 0x00050f64 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00050f68 JAL
        S.pc = 0x50df4
        return
end
EsoDoom.AotBlockInsnCounts[0x50f4c] = 8

EsoDoom.AotBlocks[0x50fa4] = function(S)
        -- 0x00050fa4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00050fa8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00050fac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00050fb0 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00050fb4 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00050fb8 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00050fbc JAL
        S.R1 = 0x50fc0
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x50fa4] = 7

EsoDoom.AotBlocks[0x50fc0] = function(S)
        -- 0x00050fc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x50fc8 else S.pc = 0x50fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50fc0] = 1

EsoDoom.AotBlocks[0x50fc4] = function(S)
        -- 0x00050fc4 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x50fc4] = 1

EsoDoom.AotBlocks[0x50fc8] = function(S)
        -- 0x00050fc8 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x00050fcc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00050fd0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00050fd4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00050fd8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00050fdc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00050fe0 JAL
        S.pc = 0x4eabc
        return
end
EsoDoom.AotBlockInsnCounts[0x50fc8] = 7

EsoDoom.AotBlocks[0x50fe4] = function(S)
        -- 0x00050fe4 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050fe8 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x00050fec ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00050ff0 SLTU
        S.R28 = (S.R0 < S.R28) and 1 or 0
        -- 0x00050ff4 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00050ff8 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00050ffc ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051000 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00051004 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x50fe4] = 9

EsoDoom.AotBlocks[0x51008] = function(S)
        -- 0x00051008 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005100c LW
        S.R10 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051010 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051014 SW
        S.mem[(S.R2 + (36))] = S.R30
        -- 0x00051018 JAL
        S.R1 = 0x5101c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x51008] = 5

EsoDoom.AotBlocks[0x5101c] = function(S)
        -- 0x0005101c BNE
        if S.R10 ~= S.R0 then S.pc = 0x51040 else S.pc = 0x51020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5101c] = 1

EsoDoom.AotBlocks[0x51020] = function(S)
        -- 0x00051020 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051024 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051028 LW
        S.R30 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005102c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00051030 AUIPC
        S.R13 = 0x47c030
        -- 0x00051034 ADDI
        S.R13 = BitAnd((S.R13 + (1984)), 0xFFFFFFFF)
        -- 0x00051038 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005103c JAL
        S.pc = 0x50e08
        return
end
EsoDoom.AotBlockInsnCounts[0x51020] = 8

EsoDoom.AotBlocks[0x51040] = function(S)
        -- 0x00051040 LW
        S.R18 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051044 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051048 JAL
        S.pc = 0x4f5c4
        return
end
EsoDoom.AotBlockInsnCounts[0x51040] = 3

EsoDoom.AotBlocks[0x5104c] = function(S)
        -- 0x0005104c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051050 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051054 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051058 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005105c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x00051060 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x00051064 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x00051068 JAL
        S.R1 = 0x5106c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5104c] = 8

EsoDoom.AotBlocks[0x5106c] = function(S)
        -- 0x0005106c BEQ
        if S.R10 == S.R0 then S.pc = 0x51074 else S.pc = 0x51070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5106c] = 1

EsoDoom.AotBlocks[0x51070] = function(S)
        -- 0x00051070 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x51070] = 1

EsoDoom.AotBlocks[0x51074] = function(S)
        -- 0x00051074 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051078 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005107c LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x00051080 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x00051084 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051088 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005108c JAL
        S.pc = 0x4fa5c
        return
end
EsoDoom.AotBlockInsnCounts[0x51074] = 7

EsoDoom.AotBlocks[0x51090] = function(S)
        -- 0x00051090 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00051094 JAL
        S.pc = 0x4eb08
        return
end
EsoDoom.AotBlockInsnCounts[0x51090] = 2

EsoDoom.AotBlocks[0x51098] = function(S)
        -- 0x00051098 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005109c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000510a0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000510a4 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000510a8 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000510ac SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000510b0 JAL
        S.R1 = 0x510b4
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x51098] = 7

EsoDoom.AotBlocks[0x510b4] = function(S)
        -- 0x000510b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x510bc else S.pc = 0x510b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x510b4] = 1

EsoDoom.AotBlocks[0x510b8] = function(S)
        -- 0x000510b8 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x510b8] = 1

EsoDoom.AotBlocks[0x510bc] = function(S)
        -- 0x000510bc LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x000510c0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000510c4 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000510c8 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000510cc LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000510d0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000510d4 JAL
        S.pc = 0x4fac8
        return
end
EsoDoom.AotBlockInsnCounts[0x510bc] = 7

EsoDoom.AotBlocks[0x510d8] = function(S)
        -- 0x000510d8 ADDI
        S.R15 = BitAnd((S.R22 + (-69)), 0xFFFFFFFF)
        -- 0x000510dc SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x000510e0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000510e4 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x000510e8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000510ec ADDI
        S.R14 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x000510f0 ADDI
        S.R15 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x000510f4 ADDI
        S.R13 = BitAnd((S.R2 + (132)), 0xFFFFFFFF)
        -- 0x000510f8 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000510fc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051100 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x00051104 SW
        S.mem[(S.R2 + (64))] = S.R6
        -- 0x00051108 SW
        S.mem[(S.R2 + (36))] = S.R17
        -- 0x0005110c FSD
        S.fpu.fsd(10, S.R2 + (16))
        -- 0x00051110 JAL
        S.R1 = 0x51114
        S.pc = 0x5516c
        return
end
EsoDoom.AotBlockInsnCounts[0x510d8] = 15

EsoDoom.AotBlocks[0x51114] = function(S)
        -- 0x00051114 ADDI
        S.R14 = BitAnd((S.R0 + (71)), 0xFFFFFFFF)
        -- 0x00051118 FLD
        S.fpu.fld(10, S.R2 + (16))
        -- 0x0005111c LW
        S.R17 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051120 LW
        S.R6 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051124 LW
        S.R29 = S.mem[(S.R2 + (68))] or 0
        -- 0x00051128 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005112c BEQ
        if S.R22 == S.R14 then S.pc = 0x50b44 else S.pc = 0x51130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51114] = 7

EsoDoom.AotBlocks[0x51130] = function(S)
        -- 0x00051130 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00051134 OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x00051138 BNE
        if S.R14 ~= S.R0 then S.pc = 0x517ac else S.pc = 0x5113c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51130] = 3

EsoDoom.AotBlocks[0x5113c] = function(S)
        -- 0x0005113c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00051140 LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x00051144 ADD
        S.R12 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00051148 BLTU
        if S.R14 < S.R12 then S.pc = 0x50a24 else S.pc = 0x5114c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5113c] = 4

EsoDoom.AotBlocks[0x5114c] = function(S)
        -- 0x0005114c SUB
        S.R15 = BitAnd((S.R14 - S.R26), 0xFFFFFFFF)
        -- 0x00051150 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x00051154 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00051158 JAL
        S.pc = 0x50b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x5114c] = 4

EsoDoom.AotBlocks[0x5115c] = function(S)
        -- 0x0005115c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051160 BEQ
        if S.R14 == S.R0 then S.pc = 0x50a94 else S.pc = 0x51164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5115c] = 2

EsoDoom.AotBlocks[0x51164] = function(S)
        -- 0x00051164 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00051168 JAL
        S.pc = 0x50a94
        return
end
EsoDoom.AotBlockInsnCounts[0x51164] = 2

EsoDoom.AotBlocks[0x5116c] = function(S)
        -- 0x0005116c LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051170 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00051174 BGEU
        if S.R15 >= S.R14 then S.pc = 0x5117c else S.pc = 0x51178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5116c] = 3

EsoDoom.AotBlocks[0x51178] = function(S)
        -- 0x00051178 JAL
        S.pc = 0x50150
        return
end
EsoDoom.AotBlockInsnCounts[0x51178] = 1

EsoDoom.AotBlocks[0x5117c] = function(S)
        -- 0x0005117c JAL
        S.pc = 0x5019c
        return
end
EsoDoom.AotBlockInsnCounts[0x5117c] = 1

EsoDoom.AotBlocks[0x51190] = function(S)
        -- 0x00051190 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051194 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051198 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005119c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x000511a0 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x000511a4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x000511a8 JAL
        S.R1 = 0x511ac
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x51190] = 7

EsoDoom.AotBlocks[0x511ac] = function(S)
        -- 0x000511ac BEQ
        if S.R10 == S.R0 then S.pc = 0x511b4 else S.pc = 0x511b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x511ac] = 1

EsoDoom.AotBlocks[0x511b0] = function(S)
        -- 0x000511b0 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x511b0] = 1

EsoDoom.AotBlocks[0x511b4] = function(S)
        -- 0x000511b4 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x000511b8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x000511bc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000511c0 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x000511c4 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000511c8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000511cc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000511d0 SUB
        S.R9 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x000511d4 JAL
        S.pc = 0x4fb10
        return
end
EsoDoom.AotBlockInsnCounts[0x511b4] = 9

EsoDoom.AotBlocks[0x511d8] = function(S)
        -- 0x000511d8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x000511dc LW
        S.R14 = S.mem[(S.R2 + (48))] or 0
        -- 0x000511e0 ADDI
        S.R24 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x000511e4 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000511e8 BLT
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50a70 else S.pc = 0x511ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x511d8] = 5

EsoDoom.AotBlocks[0x511ec] = function(S)
        -- 0x000511ec SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000511f0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000511f4 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x000511f8 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000511fc AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00051200 JAL
        S.pc = 0x50a84
        return
end
EsoDoom.AotBlockInsnCounts[0x511ec] = 6

EsoDoom.AotBlocks[0x51204] = function(S)
        -- 0x00051204 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00051208 OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x0005120c BNE
        if S.R14 ~= S.R0 then S.pc = 0x51228 else S.pc = 0x51210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51204] = 3

EsoDoom.AotBlocks[0x51210] = function(S)
        -- 0x00051210 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00051214 LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x00051218 ADD
        S.R12 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x0005121c BLTU
        if S.R14 < S.R12 then S.pc = 0x50a24 else S.pc = 0x51220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51210] = 4

EsoDoom.AotBlocks[0x51220] = function(S)
        -- 0x00051220 SUB
        S.R15 = BitAnd((S.R14 - S.R26), 0xFFFFFFFF)
        -- 0x00051224 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00051228 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005122c JAL
        S.pc = 0x50b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x51220] = 4

EsoDoom.AotBlocks[0x51228] = function(S)
        -- 0x00051228 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005122c JAL
        S.pc = 0x50b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x51228] = 2

EsoDoom.AotBlocks[0x51230] = function(S)
        -- 0x00051230 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00051234 ADDI
        S.R26 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x00051238 JAL
        S.pc = 0x504d4
        return
end
EsoDoom.AotBlockInsnCounts[0x51230] = 3

EsoDoom.AotBlocks[0x5123c] = function(S)
        -- 0x0005123c ADDI
        S.R14 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x00051240 SUB
        S.R9 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00051244 AUIPC
        S.R22 = 0x47c244
        -- 0x00051248 ADDI
        S.R22 = BitAnd((S.R22 + (1452)), 0xFFFFFFFF)
        -- 0x0005124c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x512e0 else S.pc = 0x51250 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5123c] = 5

EsoDoom.AotBlocks[0x51250] = function(S)
        -- 0x00051250 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051254 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00051258 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005125c ADDI
        S.R25 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00051260 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051264 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051268 AUIPC
        S.R9 = 0x47c268
        -- 0x0005126c ADDI
        S.R9 = BitAnd((S.R9 + (1416)), 0xFFFFFFFF)
        -- 0x00051270 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00051274 JAL
        S.pc = 0x51280
        return
end
EsoDoom.AotBlockInsnCounts[0x51250] = 10

EsoDoom.AotBlocks[0x51278] = function(S)
        -- 0x00051278 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005127c BGE
        do local a = S.R24; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x512c8 else S.pc = 0x51280 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51278] = 2

EsoDoom.AotBlocks[0x51280] = function(S)
        -- 0x00051280 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00051284 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00051288 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0005128c SW
        S.mem[(S.R15 + (4))] = S.R24
        -- 0x00051290 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00051294 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00051298 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005129c BGE
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51278 else S.pc = 0x512a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51280] = 8

EsoDoom.AotBlocks[0x512a0] = function(S)
        -- 0x000512a0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000512a4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000512a8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000512ac JAL
        S.R1 = 0x512b0
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x512a0] = 4

EsoDoom.AotBlocks[0x512b0] = function(S)
        -- 0x000512b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x512b8 else S.pc = 0x512b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x512b0] = 1

EsoDoom.AotBlocks[0x512b4] = function(S)
        -- 0x000512b4 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x512b4] = 1

EsoDoom.AotBlocks[0x512b8] = function(S)
        -- 0x000512b8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000512bc LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x000512c0 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000512c4 JAL
        S.pc = 0x51278
        return
end
EsoDoom.AotBlockInsnCounts[0x512b8] = 4

EsoDoom.AotBlocks[0x512c8] = function(S)
        -- 0x000512c8 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x000512cc LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x000512d0 ADDI
        S.R28 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000512d4 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000512d8 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000512dc ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000512e0 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000512e4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000512e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000512ec SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000512f0 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000512f4 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x000512f8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000512fc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51090 else S.pc = 0x51300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x512c8] = 14

EsoDoom.AotBlocks[0x512e0] = function(S)
        -- 0x000512e0 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000512e4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000512e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000512ec SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x000512f0 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000512f4 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x000512f8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000512fc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51090 else S.pc = 0x51300 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x512e0] = 8

EsoDoom.AotBlocks[0x51300] = function(S)
        -- 0x00051300 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051304 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00051308 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005130c SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x00051310 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x00051314 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00051318 JAL
        S.R1 = 0x5131c
        S.pc = 0x518b0
        return
end
EsoDoom.AotBlockInsnCounts[0x51300] = 7

EsoDoom.AotBlocks[0x5131c] = function(S)
        -- 0x0005131c BEQ
        if S.R10 == S.R0 then S.pc = 0x51324 else S.pc = 0x51320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5131c] = 1

EsoDoom.AotBlocks[0x51320] = function(S)
        -- 0x00051320 JAL
        S.pc = 0x4f5c0
        return
end
EsoDoom.AotBlockInsnCounts[0x51320] = 1

EsoDoom.AotBlocks[0x51324] = function(S)
        -- 0x00051324 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00051328 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005132c LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051330 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x00051334 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051338 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005133c JAL
        S.pc = 0x4eb08
        return
end
EsoDoom.AotBlockInsnCounts[0x51324] = 7

EsoDoom.AotBlocks[0x51340] = function(S)
        -- 0x00051340 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051344 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051348 BEQ
        if S.R30 == S.R0 then S.pc = 0x51350 else S.pc = 0x5134c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51340] = 3

EsoDoom.AotBlocks[0x5134c] = function(S)
        -- 0x0005134c JAL
        S.pc = 0x4f12c
        return
end
EsoDoom.AotBlockInsnCounts[0x5134c] = 1

EsoDoom.AotBlocks[0x51350] = function(S)
        -- 0x00051350 JAL
        S.pc = 0x4ecf4
        return
end
EsoDoom.AotBlockInsnCounts[0x51350] = 1

EsoDoom.AotBlocks[0x51354] = function(S)
        -- 0x00051354 LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x00051358 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x0005135c LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00051360 LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00051364 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00051368 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x0005136c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00051370 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00051374 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00051378 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005137c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00051380 JAL
        S.pc = 0x4f620
        return
end
EsoDoom.AotBlockInsnCounts[0x51354] = 12

EsoDoom.AotBlocks[0x51378] = function(S)
        -- 0x00051378 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005137c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00051380 JAL
        S.pc = 0x4f620
        return
end
EsoDoom.AotBlockInsnCounts[0x51378] = 3

EsoDoom.AotBlocks[0x51384] = function(S)
        -- 0x00051384 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00051388 BEQ
        if S.R14 == S.R0 then S.pc = 0x50c68 else S.pc = 0x5138c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51384] = 2

EsoDoom.AotBlocks[0x5138c] = function(S)
        -- 0x0005138c JAL
        S.pc = 0x50c60
        return
end
EsoDoom.AotBlockInsnCounts[0x5138c] = 1

EsoDoom.AotBlocks[0x513a8] = function(S)
        -- 0x000513a8 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x000513ac SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000513b0 LHU
        do local a = S.R22 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x000513b4 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x000513b8 SH
        do local a = S.R22 + (12)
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
        -- 0x000513bc JAL
        S.pc = 0x4f5c4
        return
end
EsoDoom.AotBlockInsnCounts[0x513a8] = 6

EsoDoom.AotBlocks[0x51408] = function(S)
        -- 0x00051408 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005140c SB
        do local a = S.R2 + (145)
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
        -- 0x00051410 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00051414 ADDI
        S.R14 = BitAnd((S.R0 + (-8)), 0xFFFFFFFF)
        -- 0x00051418 SUB
        S.R25 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x0005141c BLT
        do local a = S.R16; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50b8c else S.pc = 0x51420 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51408] = 6

EsoDoom.AotBlocks[0x51420] = function(S)
        -- 0x00051420 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00051424 SB
        do local a = S.R2 + (146)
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
        -- 0x00051428 ADDI
        S.R15 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005142c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00051430 ADDI
        S.R14 = BitAnd((S.R2 + (147)), 0xFFFFFFFF)
        -- 0x00051434 JAL
        S.pc = 0x4fe4c
        return
end
EsoDoom.AotBlockInsnCounts[0x51420] = 6

EsoDoom.AotBlocks[0x5148c] = function(S)
        -- 0x0005148c LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x00051490 ADD
        S.R13 = BitAnd((S.R9 + S.R16), 0xFFFFFFFF)
        -- 0x00051494 ADDI
        S.R24 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x00051498 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005149c JAL
        S.pc = 0x50a70
        return
end
EsoDoom.AotBlockInsnCounts[0x5148c] = 5

EsoDoom.AotBlocks[0x514a0] = function(S)
        -- 0x000514a0 SUB
        S.R15 = BitAnd((S.R12 - S.R26), 0xFFFFFFFF)
        -- 0x000514a4 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x000514a8 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x000514ac JAL
        S.pc = 0x50a58
        return
end
EsoDoom.AotBlockInsnCounts[0x514a0] = 4

EsoDoom.AotBlocks[0x514b0] = function(S)
        -- 0x000514b0 LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x000514b4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000514b8 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x000514bc ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000514c0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000514c4 JAL
        S.pc = 0x50498
        return
end
EsoDoom.AotBlockInsnCounts[0x514b0] = 6

EsoDoom.AotBlocks[0x514c8] = function(S)
        -- 0x000514c8 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000514cc OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x000514d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x516d0 else S.pc = 0x514d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x514c8] = 3

EsoDoom.AotBlocks[0x514d4] = function(S)
        -- 0x000514d4 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x000514d8 ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x000514dc SUB
        S.R15 = BitAnd((S.R12 - S.R26), 0xFFFFFFFF)
        -- 0x000514e0 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x000514e4 JAL
        S.pc = 0x50a50
        return
end
EsoDoom.AotBlockInsnCounts[0x514d4] = 5

EsoDoom.AotBlocks[0x514e8] = function(S)
        -- 0x000514e8 ADDI
        S.R24 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x000514ec LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x000514f0 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x000514f4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000514f8 ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x000514fc BEQ
        if S.R12 == S.R0 then S.pc = 0x51740 else S.pc = 0x51500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x514e8] = 6

EsoDoom.AotBlocks[0x514ec] = function(S)
        -- 0x000514ec LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x000514f0 LW
        S.R22 = S.mem[(S.R2 + (28))] or 0
        -- 0x000514f4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000514f8 ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x000514fc BEQ
        if S.R12 == S.R0 then S.pc = 0x51740 else S.pc = 0x51500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x514ec] = 5

EsoDoom.AotBlocks[0x51500] = function(S)
        -- 0x00051500 BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51740 else S.pc = 0x51504 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51500] = 1

EsoDoom.AotBlocks[0x51504] = function(S)
        -- 0x00051504 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00051508 JAL
        S.pc = 0x51520
        return
end
EsoDoom.AotBlockInsnCounts[0x51504] = 2

EsoDoom.AotBlocks[0x5150c] = function(S)
        -- 0x0005150c ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00051510 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00051514 ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x00051518 BEQ
        if S.R12 == S.R0 then S.pc = 0x5155c else S.pc = 0x5151c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5150c] = 4

EsoDoom.AotBlocks[0x51514] = function(S)
        -- 0x00051514 ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x00051518 BEQ
        if S.R12 == S.R0 then S.pc = 0x5155c else S.pc = 0x5151c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51514] = 2

EsoDoom.AotBlocks[0x5151c] = function(S)
        -- 0x0005151c BGE
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5155c else S.pc = 0x51520 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5151c] = 1

EsoDoom.AotBlocks[0x51520] = function(S)
        -- 0x00051520 SUB
        S.R16 = BitAnd((S.R16 - S.R14), 0xFFFFFFFF)
        -- 0x00051524 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051528 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5150c else S.pc = 0x5152c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51520] = 3

EsoDoom.AotBlocks[0x5152c] = function(S)
        -- 0x0005152c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00051530 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00051534 JAL
        S.pc = 0x51514
        return
end
EsoDoom.AotBlockInsnCounts[0x5152c] = 3

EsoDoom.AotBlocks[0x5155c] = function(S)
        -- 0x0005155c SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x00051560 ADD
        S.R10 = BitAnd((S.R22 + S.R11), 0xFFFFFFFF)
        -- 0x00051564 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x00051568 SW
        S.mem[(S.R2 + (72))] = S.R17
        -- 0x0005156c SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x00051570 SW
        S.mem[(S.R2 + (64))] = S.R13
        -- 0x00051574 SW
        S.mem[(S.R2 + (16))] = S.R29
        -- 0x00051578 SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x0005157c JAL
        S.R1 = 0x51580
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5155c] = 9

EsoDoom.AotBlocks[0x51580] = function(S)
        -- 0x00051580 LW
        S.R29 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051584 LW
        S.R13 = S.mem[(S.R2 + (64))] or 0
        -- 0x00051588 LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005158c LW
        S.R17 = S.mem[(S.R2 + (72))] or 0
        -- 0x00051590 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051594 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00051598 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005159c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000515a0 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x000515a4 BEQ
        if S.R29 == S.R0 then S.pc = 0x515f0 else S.pc = 0x515a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51580] = 10

EsoDoom.AotBlocks[0x51594] = function(S)
        -- 0x00051594 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00051598 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005159c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000515a0 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x000515a4 BEQ
        if S.R29 == S.R0 then S.pc = 0x515f0 else S.pc = 0x515a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51594] = 5

EsoDoom.AotBlocks[0x515a8] = function(S)
        -- 0x000515a8 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x000515ac LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x000515b0 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x000515b4 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x000515b8 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000515bc SB
        do local a = S.R2 + (127)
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
        -- 0x000515c0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000515c4 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x515a8] = 8

EsoDoom.AotBlocks[0x515c8] = function(S)
        -- 0x000515c8 AUIPC
        S.R22 = 0x47c5c8
        -- 0x000515cc ADDI
        S.R22 = BitAnd((S.R22 + (552)), 0xFFFFFFFF)
        -- 0x000515d0 JAL
        S.pc = 0x5056c
        return
end
EsoDoom.AotBlockInsnCounts[0x515c8] = 3

EsoDoom.AotBlocks[0x515f0] = function(S)
        -- 0x000515f0 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000515f4 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x000515f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x51730 else S.pc = 0x515fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x515f0] = 3

EsoDoom.AotBlocks[0x515fc] = function(S)
        -- 0x000515fc ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00051600 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00051604 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00051608 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005160c JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x515fc] = 5

EsoDoom.AotBlocks[0x5167c] = function(S)
        -- 0x0005167c FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x00051680 ADDI
        S.R29 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00051684 ADDI
        S.R9 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00051688 OP_FP
        S.fpu.op_fp(10, 1, 15, 15, 17)
        -- 0x0005168c JAL
        S.pc = 0x509b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5167c] = 5

EsoDoom.AotBlocks[0x51690] = function(S)
        -- 0x00051690 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051694 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51378 else S.pc = 0x51698 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51690] = 2

EsoDoom.AotBlocks[0x51698] = function(S)
        -- 0x00051698 JAL
        S.pc = 0x4e984
        return
end
EsoDoom.AotBlockInsnCounts[0x51698] = 1

EsoDoom.AotBlocks[0x516c0] = function(S)
        -- 0x000516c0 LW
        S.R15 = S.mem[(S.R22 + (100))] or 0
        -- 0x000516c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000516c8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51378 else S.pc = 0x516cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x516c0] = 3

EsoDoom.AotBlocks[0x516cc] = function(S)
        -- 0x000516cc JAL
        S.pc = 0x4e984
        return
end
EsoDoom.AotBlockInsnCounts[0x516cc] = 1

EsoDoom.AotBlocks[0x516d0] = function(S)
        -- 0x000516d0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000516d4 SUB
        S.R14 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x000516d8 SW
        S.mem[(S.R2 + (132))] = S.R14
        -- 0x000516dc JAL
        S.pc = 0x50a0c
        return
end
EsoDoom.AotBlockInsnCounts[0x516d0] = 4

EsoDoom.AotBlocks[0x516e0] = function(S)
        -- 0x000516e0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x516f4 else S.pc = 0x516e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x516e0] = 1

EsoDoom.AotBlocks[0x516e4] = function(S)
        -- 0x000516e4 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000516e8 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x000516ec ADDI
        S.R24 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x000516f0 JAL
        S.pc = 0x50a84
        return
end
EsoDoom.AotBlockInsnCounts[0x516e4] = 4

EsoDoom.AotBlocks[0x516f4] = function(S)
        -- 0x000516f4 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x000516f8 ADDI
        S.R24 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x000516fc ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00051700 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00051704 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00051708 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005170c AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x00051710 JAL
        S.pc = 0x50a84
        return
end
EsoDoom.AotBlockInsnCounts[0x516f4] = 8

EsoDoom.AotBlocks[0x51714] = function(S)
        -- 0x00051714 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00051718 SW
        S.mem[(S.R2 + (60))] = S.R14
        -- 0x0005171c JAL
        S.pc = 0x50c4c
        return
end
EsoDoom.AotBlockInsnCounts[0x51714] = 3

EsoDoom.AotBlocks[0x51730] = function(S)
        -- 0x00051730 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00051734 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00051738 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005173c JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x51730] = 4

EsoDoom.AotBlocks[0x51740] = function(S)
        -- 0x00051740 SW
        S.mem[(S.R2 + (36))] = S.R22
        -- 0x00051744 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051748 JAL
        S.pc = 0x51594
        return
end
EsoDoom.AotBlockInsnCounts[0x51740] = 3

EsoDoom.AotBlocks[0x5174c] = function(S)
        -- 0x0005174c SUB
        S.R15 = BitAnd((S.R14 - S.R26), 0xFFFFFFFF)
        -- 0x00051750 LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x00051754 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x00051758 JAL
        S.pc = 0x50a50
        return
end
EsoDoom.AotBlockInsnCounts[0x5174c] = 4

EsoDoom.AotBlocks[0x5175c] = function(S)
        -- 0x0005175c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00051760 ADD
        S.R30 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00051764 JAL
        S.pc = 0x50e3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5175c] = 3

EsoDoom.AotBlocks[0x51768] = function(S)
        -- 0x00051768 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005176c LHU
        do local a = S.R22 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00051770 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051774 SH
        do local a = S.R22 + (12)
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
        -- 0x00051778 JAL
        S.pc = 0x4f5c4
        return
end
EsoDoom.AotBlockInsnCounts[0x51768] = 5

EsoDoom.AotBlocks[0x51798] = function(S)
        -- 0x00051798 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005179c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000517a0 JAL
        S.pc = 0x4e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x51798] = 3

EsoDoom.AotBlocks[0x517ac] = function(S)
        -- 0x000517ac LW
        S.R16 = S.mem[(S.R2 + (132))] or 0
        -- 0x000517b0 JAL
        S.pc = 0x50b6c
        return
end
EsoDoom.AotBlockInsnCounts[0x517ac] = 2

EsoDoom.AotBlocks[0x517b4] = function(S)
        -- 0x000517b4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000517b8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000517bc ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000517c0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000517c4 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000517c8 JAL
        S.pc = 0x4e530
        return
end
EsoDoom.AotBlockInsnCounts[0x517b4] = 6

EsoDoom.AotBlocks[0x517cc] = function(S)
        -- 0x000517cc LHU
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
        -- 0x000517d0 LW
        S.R28 = S.mem[(S.R11 + (100))] or 0
        -- 0x000517d4 LHU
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
        -- 0x000517d8 LW
        S.R17 = S.mem[(S.R11 + (28))] or 0
        -- 0x000517dc LW
        S.R16 = S.mem[(S.R11 + (36))] or 0
        -- 0x000517e0 ADDI
        S.R2 = BitAnd((S.R2 + (-1168)), 0xFFFFFFFF)
        -- 0x000517e4 ADDI
        S.R14 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000517e8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffd)
        -- 0x000517ec SW
        S.mem[(S.R2 + (1160))] = S.R8
        -- 0x000517f0 SW
        S.mem[(S.R2 + (1152))] = S.R18
        -- 0x000517f4 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000517f8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000517fc ADDI
        S.R11 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00051800 ADDI
        S.R10 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00051804 SW
        S.mem[(S.R2 + (1164))] = S.R1
        -- 0x00051808 SW
        S.mem[(S.R2 + (1156))] = S.R9
        -- 0x0005180c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00051810 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00051814 SH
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
        -- 0x00051818 SW
        S.mem[(S.R2 + (124))] = S.R28
        -- 0x0005181c SH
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
        -- 0x00051820 SW
        S.mem[(S.R2 + (52))] = S.R17
        -- 0x00051824 SW
        S.mem[(S.R2 + (60))] = S.R16
        -- 0x00051828 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x0005182c SW
        S.mem[(S.R2 + (40))] = S.R11
        -- 0x00051830 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00051834 SW
        S.mem[(S.R2 + (44))] = S.R14
        -- 0x00051838 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x0005183c JAL
        S.R1 = 0x51840
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x517cc] = 29

EsoDoom.AotBlocks[0x51840] = function(S)
        -- 0x00051840 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051844 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051848 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005184c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051850 JAL
        S.R1 = 0x51854
        S.pc = 0x4e530
        return
end
EsoDoom.AotBlockInsnCounts[0x51840] = 5

EsoDoom.AotBlocks[0x51854] = function(S)
        -- 0x00051854 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051858 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51898 else S.pc = 0x5185c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51854] = 2

EsoDoom.AotBlocks[0x5185c] = function(S)
        -- 0x0005185c LHU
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
        -- 0x00051860 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00051864 BEQ
        if S.R15 == S.R0 then S.pc = 0x51874 else S.pc = 0x51868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5185c] = 3

EsoDoom.AotBlocks[0x51868] = function(S)
        -- 0x00051868 LHU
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
        -- 0x0005186c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00051870 SH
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
        -- 0x00051874 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00051878 JAL
        S.R1 = 0x5187c
        S.pc = 0x546b0
        return
end
EsoDoom.AotBlockInsnCounts[0x51868] = 5

EsoDoom.AotBlocks[0x51874] = function(S)
        -- 0x00051874 LW
        S.R10 = S.mem[(S.R2 + (112))] or 0
        -- 0x00051878 JAL
        S.R1 = 0x5187c
        S.pc = 0x546b0
        return
end
EsoDoom.AotBlockInsnCounts[0x51874] = 2

EsoDoom.AotBlocks[0x5187c] = function(S)
        -- 0x0005187c LW
        S.R1 = S.mem[(S.R2 + (1164))] or 0
        -- 0x00051880 LW
        S.R8 = S.mem[(S.R2 + (1160))] or 0
        -- 0x00051884 LW
        S.R18 = S.mem[(S.R2 + (1152))] or 0
        -- 0x00051888 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005188c LW
        S.R9 = S.mem[(S.R2 + (1156))] or 0
        -- 0x00051890 ADDI
        S.R2 = BitAnd((S.R2 + (1168)), 0xFFFFFFFF)
        -- 0x00051894 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5187c] = 7

EsoDoom.AotBlocks[0x51898] = function(S)
        -- 0x00051898 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005189c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000518a0 JAL
        S.R1 = 0x518a4
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x51898] = 3

EsoDoom.AotBlocks[0x518a4] = function(S)
        -- 0x000518a4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5185c else S.pc = 0x518a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x518a4] = 1

EsoDoom.AotBlocks[0x518a8] = function(S)
        -- 0x000518a8 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000518ac JAL
        S.pc = 0x5185c
        return
end
EsoDoom.AotBlockInsnCounts[0x518a8] = 2

EsoDoom.AotBlocks[0x518b0] = function(S)
        -- 0x000518b0 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x000518b4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x518c4 else S.pc = 0x518b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x518b0] = 2

EsoDoom.AotBlocks[0x518b8] = function(S)
        -- 0x000518b8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000518bc SW
        S.mem[(S.R12 + (4))] = S.R0
        -- 0x000518c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x518b8] = 3

EsoDoom.AotBlocks[0x518c4] = function(S)
        -- 0x000518c4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000518c8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000518cc SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x000518d0 JAL
        S.R1 = 0x518d4
        S.pc = 0x527a4
        return
end
EsoDoom.AotBlockInsnCounts[0x518c4] = 4

EsoDoom.AotBlocks[0x518d4] = function(S)
        -- 0x000518d4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000518d8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000518dc SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x000518e0 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000518e4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000518e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x518d4] = 6

EsoDoom.AotBlocks[0x518ec] = function(S)
        -- 0x000518ec ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000518f0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000518f4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000518f8 BEQ
        if S.R11 == S.R0 then S.pc = 0x519dc else S.pc = 0x518fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x518ec] = 4

EsoDoom.AotBlocks[0x518fc] = function(S)
        -- 0x000518fc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00051900 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00051904 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00051908 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005190c BEQ
        if S.R10 == S.R0 then S.pc = 0x51918 else S.pc = 0x51910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x518fc] = 5

EsoDoom.AotBlocks[0x51910] = function(S)
        -- 0x00051910 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00051914 BEQ
        if S.R15 == S.R0 then S.pc = 0x51a14 else S.pc = 0x51918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51910] = 2

EsoDoom.AotBlocks[0x51918] = function(S)
        -- 0x00051918 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005191c LH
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
          S.R14 = h end
        -- 0x00051920 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051924 BNE
        if S.R15 ~= S.R0 then S.pc = 0x519d0 else S.pc = 0x51928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51918] = 4

EsoDoom.AotBlocks[0x51928] = function(S)
        -- 0x00051928 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x0005192c BEQ
        if S.R14 == S.R0 then S.pc = 0x51a1c else S.pc = 0x51930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51928] = 2

EsoDoom.AotBlocks[0x51930] = function(S)
        -- 0x00051930 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051934 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051938 JAL
        S.R1 = 0x5193c
        S.pc = 0x51a64
        return
end
EsoDoom.AotBlockInsnCounts[0x51930] = 3

EsoDoom.AotBlocks[0x5193c] = function(S)
        -- 0x0005193c LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x00051940 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051944 BEQ
        if S.R15 == S.R0 then S.pc = 0x51958 else S.pc = 0x51948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5193c] = 3

EsoDoom.AotBlocks[0x51948] = function(S)
        -- 0x00051948 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x0005194c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051950 JALR
        do local t = S.R15 + (0); S.R1 = 0x51954; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51948] = 3

EsoDoom.AotBlocks[0x51958] = function(S)
        -- 0x00051958 LHU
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
        -- 0x0005195c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x00051960 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51a04 else S.pc = 0x51964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51958] = 3

EsoDoom.AotBlocks[0x51964] = function(S)
        -- 0x00051964 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00051968 BEQ
        if S.R11 == S.R0 then S.pc = 0x51980 else S.pc = 0x5196c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51964] = 2

EsoDoom.AotBlocks[0x5196c] = function(S)
        -- 0x0005196c ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00051970 BEQ
        if S.R11 == S.R15 then S.pc = 0x5197c else S.pc = 0x51974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5196c] = 2

EsoDoom.AotBlocks[0x51974] = function(S)
        -- 0x00051974 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051978 JAL
        S.R1 = 0x5197c
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x51974] = 2

EsoDoom.AotBlocks[0x5197c] = function(S)
        -- 0x0005197c SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00051980 LW
        S.R11 = S.mem[(S.R8 + (68))] or 0
        -- 0x00051984 BEQ
        if S.R11 == S.R0 then S.pc = 0x51994 else S.pc = 0x51988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5197c] = 3

EsoDoom.AotBlocks[0x51980] = function(S)
        -- 0x00051980 LW
        S.R11 = S.mem[(S.R8 + (68))] or 0
        -- 0x00051984 BEQ
        if S.R11 == S.R0 then S.pc = 0x51994 else S.pc = 0x51988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51980] = 2

EsoDoom.AotBlocks[0x51988] = function(S)
        -- 0x00051988 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005198c JAL
        S.R1 = 0x51990
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x51988] = 2

EsoDoom.AotBlocks[0x51990] = function(S)
        -- 0x00051990 SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00051994 JAL
        S.R1 = 0x51998
        S.pc = 0x52230
        return
end
EsoDoom.AotBlockInsnCounts[0x51990] = 2

EsoDoom.AotBlocks[0x51994] = function(S)
        -- 0x00051994 JAL
        S.R1 = 0x51998
        S.pc = 0x52230
        return
end
EsoDoom.AotBlockInsnCounts[0x51994] = 1

EsoDoom.AotBlocks[0x51998] = function(S)
        -- 0x00051998 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005199c SH
        do local a = S.R8 + (12)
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
        -- 0x000519a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000519a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51a4c else S.pc = 0x519a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51998] = 4

EsoDoom.AotBlocks[0x519a8] = function(S)
        -- 0x000519a8 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000519ac JAL
        S.R1 = 0x519b0
        S.pc = 0x546b0
        return
end
EsoDoom.AotBlockInsnCounts[0x519a8] = 2

EsoDoom.AotBlocks[0x519b0] = function(S)
        -- 0x000519b0 JAL
        S.R1 = 0x519b4
        S.pc = 0x52238
        return
end
EsoDoom.AotBlockInsnCounts[0x519b0] = 1

EsoDoom.AotBlocks[0x519b4] = function(S)
        -- 0x000519b4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000519b8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000519bc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000519c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000519c4 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000519c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000519cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519b4] = 7

EsoDoom.AotBlocks[0x519d0] = function(S)
        -- 0x000519d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51930 else S.pc = 0x519d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519d0] = 1

EsoDoom.AotBlocks[0x519d4] = function(S)
        -- 0x000519d4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000519d8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000519dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000519e0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000519e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000519e8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000519ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000519f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519d4] = 8

EsoDoom.AotBlocks[0x519dc] = function(S)
        -- 0x000519dc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000519e0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000519e4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000519e8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x000519ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000519f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x519dc] = 6

EsoDoom.AotBlocks[0x51a04] = function(S)
        -- 0x00051a04 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00051a08 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051a0c JAL
        S.R1 = 0x51a10
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x51a04] = 3

EsoDoom.AotBlocks[0x51a10] = function(S)
        -- 0x00051a10 JAL
        S.pc = 0x51964
        return
end
EsoDoom.AotBlockInsnCounts[0x51a10] = 1

EsoDoom.AotBlocks[0x51a14] = function(S)
        -- 0x00051a14 JAL
        S.R1 = 0x51a18
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x51a14] = 1

EsoDoom.AotBlocks[0x51a18] = function(S)
        -- 0x00051a18 JAL
        S.pc = 0x51918
        return
end
EsoDoom.AotBlockInsnCounts[0x51a18] = 1

EsoDoom.AotBlocks[0x51a1c] = function(S)
        -- 0x00051a1c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051a20 JAL
        S.R1 = 0x51a24
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x51a1c] = 2

EsoDoom.AotBlocks[0x51a24] = function(S)
        -- 0x00051a24 LH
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
        -- 0x00051a28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51930 else S.pc = 0x51a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a24] = 2

EsoDoom.AotBlocks[0x51a2c] = function(S)
        -- 0x00051a2c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00051a30 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051a34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x519d4 else S.pc = 0x51a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a2c] = 3

EsoDoom.AotBlocks[0x51a38] = function(S)
        -- 0x00051a38 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051a3c JAL
        S.R1 = 0x51a40
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x51a38] = 2

EsoDoom.AotBlocks[0x51a40] = function(S)
        -- 0x00051a40 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051a44 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00051a48 JAL
        S.pc = 0x519dc
        return
end
EsoDoom.AotBlockInsnCounts[0x51a40] = 3

EsoDoom.AotBlocks[0x51a4c] = function(S)
        -- 0x00051a4c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00051a50 JAL
        S.R1 = 0x51a54
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x51a4c] = 2

EsoDoom.AotBlocks[0x51a54] = function(S)
        -- 0x00051a54 JAL
        S.pc = 0x519a8
        return
end
EsoDoom.AotBlockInsnCounts[0x51a54] = 1

EsoDoom.AotBlocks[0x51a58] = function(S)
        -- 0x00051a58 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051a5c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00051a60 JAL
        S.pc = 0x518ec
        return
end
EsoDoom.AotBlockInsnCounts[0x51a58] = 3

EsoDoom.AotBlocks[0x51a64] = function(S)
        -- 0x00051a64 LH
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
        -- 0x00051a68 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051a6c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00051a70 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00051a74 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051a78 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00051a7c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00051a80 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051a84 BNE
        if S.R15 ~= S.R0 then S.pc = 0x51ba8 else S.pc = 0x51a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a64] = 9

EsoDoom.AotBlocks[0x51a88] = function(S)
        -- 0x00051a88 LUI
        S.R15 = 0x1000
        -- 0x00051a8c ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00051a90 LW
        S.R13 = S.mem[(S.R11 + (4))] or 0
        -- 0x00051a94 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00051a98 SH
        do local a = S.R11 + (12)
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
        -- 0x00051a9c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x51c34 else S.pc = 0x51aa0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51a88] = 6

EsoDoom.AotBlocks[0x51aa0] = function(S)
        -- 0x00051aa0 LW
        S.R16 = S.mem[(S.R8 + (40))] or 0
        -- 0x00051aa4 BEQ
        if S.R16 == S.R0 then S.pc = 0x51b90 else S.pc = 0x51aa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51aa0] = 2

EsoDoom.AotBlocks[0x51aa8] = function(S)
        -- 0x00051aa8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051aac SLLI
        S.R13 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x00051ab0 LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00051ab4 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x00051ab8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51c4c else S.pc = 0x51abc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51aa8] = 5

EsoDoom.AotBlocks[0x51abc] = function(S)
        -- 0x00051abc LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051ac0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051ac4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00051ac8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051acc JALR
        do local t = S.R16 + (0); S.R1 = 0x51ad0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51abc] = 5

EsoDoom.AotBlocks[0x51ae4] = function(S)
        -- 0x00051ae4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x00051ae8 BEQ
        if S.R15 == S.R0 then S.pc = 0x51b04 else S.pc = 0x51aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ae4] = 2

EsoDoom.AotBlocks[0x51aec] = function(S)
        -- 0x00051aec LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00051af0 LW
        S.R15 = S.mem[(S.R8 + (48))] or 0
        -- 0x00051af4 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00051af8 BEQ
        if S.R15 == S.R0 then S.pc = 0x51b04 else S.pc = 0x51afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x51aec] = 4

EsoDoom.AotBlocks[0x51afc] = function(S)
        -- 0x00051afc LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x00051b00 SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00051b04 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051b08 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051b0c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051b10 JALR
        do local t = S.R16 + (0); S.R1 = 0x51b14; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51afc] = 6

EsoDoom.AotBlocks[0x51b04] = function(S)
        -- 0x00051b04 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051b08 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051b0c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051b10 JALR
        do local t = S.R16 + (0); S.R1 = 0x51b14; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b04] = 4

EsoDoom.AotBlocks[0x51b90] = function(S)
        -- 0x00051b90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051b94 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00051b98 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051b9c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051ba0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051ba4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51b90] = 6

EsoDoom.AotBlocks[0x51ba8] = function(S)
        -- 0x00051ba8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00051bac LW
        S.R18 = S.mem[(S.R11 + (16))] or 0
        -- 0x00051bb0 BEQ
        if S.R18 == S.R0 then S.pc = 0x51c44 else S.pc = 0x51bb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ba8] = 3

EsoDoom.AotBlocks[0x51bb4] = function(S)
        -- 0x00051bb4 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051bb8 LW
        S.R9 = S.mem[(S.R11 + (0))] or 0
        -- 0x00051bbc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00051bc0 SW
        S.mem[(S.R11 + (0))] = S.R18
        -- 0x00051bc4 SUB
        S.R9 = BitAnd((S.R9 - S.R18), 0xFFFFFFFF)
        -- 0x00051bc8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051bcc BNE
        if S.R14 ~= S.R0 then S.pc = 0x51bd4 else S.pc = 0x51bd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bb4] = 7

EsoDoom.AotBlocks[0x51bd0] = function(S)
        -- 0x00051bd0 LW
        S.R15 = S.mem[(S.R11 + (20))] or 0
        -- 0x00051bd4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00051bd8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51be8 else S.pc = 0x51bdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bd0] = 3

EsoDoom.AotBlocks[0x51bd4] = function(S)
        -- 0x00051bd4 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00051bd8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51be8 else S.pc = 0x51bdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51bd4] = 2

EsoDoom.AotBlocks[0x51bdc] = function(S)
        -- 0x00051bdc JAL
        S.pc = 0x51c40
        return
end
EsoDoom.AotBlockInsnCounts[0x51bdc] = 1

EsoDoom.AotBlocks[0x51be8] = function(S)
        -- 0x00051be8 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00051bec LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00051bf0 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00051bf4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00051bf8 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00051bfc JALR
        do local t = S.R15 + (0); S.R1 = 0x51c00; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51be8] = 6

EsoDoom.AotBlocks[0x51c34] = function(S)
        -- 0x00051c34 LW
        S.R13 = S.mem[(S.R11 + (60))] or 0
        -- 0x00051c38 BLT
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x51aa0 else S.pc = 0x51c3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x51c34] = 2

EsoDoom.AotBlocks[0x51c3c] = function(S)
        -- 0x00051c3c JAL
        S.pc = 0x51b90
        return
end
EsoDoom.AotBlockInsnCounts[0x51c3c] = 1

EsoDoom.AotBlocks[0x51c40] = function(S)
        -- 0x00051c40 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00051c44 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051c48 JAL
        S.pc = 0x51b90
        return
end
EsoDoom.AotBlockInsnCounts[0x51c40] = 3

EsoDoom.AotBlocks[0x51c44] = function(S)
        -- 0x00051c44 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00051c48 JAL
        S.pc = 0x51b90
        return
end
EsoDoom.AotBlockInsnCounts[0x51c44] = 2

EsoDoom.AotBlocks[0x51c4c] = function(S)
        -- 0x00051c4c LW
        S.R12 = S.mem[(S.R8 + (80))] or 0
        -- 0x00051c50 JAL
        S.pc = 0x51ae4
        return
end
EsoDoom.AotBlockInsnCounts[0x51c4c] = 2

EsoDoom.AotBlocks[0x51cc0] = function(S)
        -- 0x00051cc0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051cc4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051cc8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051ccc BEQ
        if S.R10 == S.R0 then S.pc = 0x51cd8 else S.pc = 0x51cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51cc0] = 4

EsoDoom.AotBlocks[0x51cd0] = function(S)
        -- 0x00051cd0 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00051cd4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51d70 else S.pc = 0x51cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51cd0] = 2

EsoDoom.AotBlocks[0x51cd8] = function(S)
        -- 0x00051cd8 LH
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
          S.R13 = h end
        -- 0x00051cdc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051ce0 BEQ
        if S.R13 == S.R0 then S.pc = 0x51d24 else S.pc = 0x51ce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51cd8] = 3

EsoDoom.AotBlocks[0x51ce4] = function(S)
        -- 0x00051ce4 LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051ce8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051cec BNE
        if S.R15 ~= S.R0 then S.pc = 0x51cf8 else S.pc = 0x51cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ce4] = 3

EsoDoom.AotBlocks[0x51cf0] = function(S)
        -- 0x00051cf0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00051cf4 BEQ
        if S.R13 == S.R0 then S.pc = 0x51d34 else S.pc = 0x51cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51cf0] = 2

EsoDoom.AotBlocks[0x51cf8] = function(S)
        -- 0x00051cf8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051cfc SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051d00 JAL
        S.R1 = 0x51d04
        S.pc = 0x51a64
        return
end
EsoDoom.AotBlockInsnCounts[0x51cf8] = 3

EsoDoom.AotBlocks[0x51d04] = function(S)
        -- 0x00051d04 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051d08 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051d0c LW
        S.R14 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051d10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051d14 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51d24 else S.pc = 0x51d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d04] = 5

EsoDoom.AotBlocks[0x51d18] = function(S)
        -- 0x00051d18 LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00051d1c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00051d20 BEQ
        if S.R14 == S.R0 then S.pc = 0x51d50 else S.pc = 0x51d24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d18] = 3

EsoDoom.AotBlocks[0x51d24] = function(S)
        -- 0x00051d24 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051d28 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051d2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051d30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d24] = 4

EsoDoom.AotBlocks[0x51d34] = function(S)
        -- 0x00051d34 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051d38 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00051d3c SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051d40 JAL
        S.R1 = 0x51d44
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x51d34] = 4

EsoDoom.AotBlocks[0x51d44] = function(S)
        -- 0x00051d44 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051d48 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051d4c JAL
        S.pc = 0x51cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x51d44] = 3

EsoDoom.AotBlocks[0x51d50] = function(S)
        -- 0x00051d50 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051d54 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051d58 JAL
        S.R1 = 0x51d5c
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x51d50] = 3

EsoDoom.AotBlocks[0x51d5c] = function(S)
        -- 0x00051d5c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051d60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051d64 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051d68 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051d6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d5c] = 5

EsoDoom.AotBlocks[0x51d70] = function(S)
        -- 0x00051d70 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00051d74 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051d78 JAL
        S.R1 = 0x51d7c
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x51d70] = 3

EsoDoom.AotBlocks[0x51d7c] = function(S)
        -- 0x00051d7c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051d80 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051d84 JAL
        S.pc = 0x51cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x51d7c] = 3

EsoDoom.AotBlocks[0x51d88] = function(S)
        -- 0x00051d88 BEQ
        if S.R10 == S.R0 then S.pc = 0x51e50 else S.pc = 0x51d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d88] = 1

EsoDoom.AotBlocks[0x51d8c] = function(S)
        -- 0x00051d8c LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00051d90 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051d94 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051d98 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051d9c BEQ
        if S.R14 == S.R0 then S.pc = 0x51da8 else S.pc = 0x51da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51d8c] = 5

EsoDoom.AotBlocks[0x51da0] = function(S)
        -- 0x00051da0 LW
        S.R15 = S.mem[(S.R14 + (52))] or 0
        -- 0x00051da4 BEQ
        if S.R15 == S.R0 then S.pc = 0x51e04 else S.pc = 0x51da8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51da0] = 2

EsoDoom.AotBlocks[0x51da8] = function(S)
        -- 0x00051da8 LH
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
          S.R13 = h end
        -- 0x00051dac ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051db0 BEQ
        if S.R13 == S.R0 then S.pc = 0x51df4 else S.pc = 0x51db4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51da8] = 3

EsoDoom.AotBlocks[0x51db4] = function(S)
        -- 0x00051db4 LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051db8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00051dbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x51dc8 else S.pc = 0x51dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51db4] = 3

EsoDoom.AotBlocks[0x51dc0] = function(S)
        -- 0x00051dc0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00051dc4 BEQ
        if S.R13 == S.R0 then S.pc = 0x51e20 else S.pc = 0x51dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51dc0] = 2

EsoDoom.AotBlocks[0x51dc8] = function(S)
        -- 0x00051dc8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051dcc SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051dd0 JAL
        S.R1 = 0x51dd4
        S.pc = 0x51a64
        return
end
EsoDoom.AotBlockInsnCounts[0x51dc8] = 3

EsoDoom.AotBlocks[0x51dd4] = function(S)
        -- 0x00051dd4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051dd8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051ddc LW
        S.R14 = S.mem[(S.R11 + (100))] or 0
        -- 0x00051de0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00051de4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x51df4 else S.pc = 0x51de8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51dd4] = 5

EsoDoom.AotBlocks[0x51de8] = function(S)
        -- 0x00051de8 LHU
        do local a = S.R11 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00051dec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00051df0 BEQ
        if S.R14 == S.R0 then S.pc = 0x51e3c else S.pc = 0x51df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51de8] = 3

EsoDoom.AotBlocks[0x51df4] = function(S)
        -- 0x00051df4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00051df8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00051dfc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00051e00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51df4] = 4

EsoDoom.AotBlocks[0x51e04] = function(S)
        -- 0x00051e04 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00051e08 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00051e0c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00051e10 JAL
        S.R1 = 0x51e14
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x51e04] = 4

EsoDoom.AotBlocks[0x51e14] = function(S)
        -- 0x00051e14 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051e18 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e1c JAL
        S.pc = 0x51da8
        return
end
EsoDoom.AotBlockInsnCounts[0x51e14] = 3

EsoDoom.AotBlocks[0x51e20] = function(S)
        -- 0x00051e20 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051e24 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00051e28 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00051e2c JAL
        S.R1 = 0x51e30
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x51e20] = 4

EsoDoom.AotBlocks[0x51e30] = function(S)
        -- 0x00051e30 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051e34 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e38 JAL
        S.pc = 0x51dc8
        return
end
EsoDoom.AotBlockInsnCounts[0x51e30] = 3

EsoDoom.AotBlocks[0x51e3c] = function(S)
        -- 0x00051e3c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00051e40 LW
        S.R10 = S.mem[(S.R11 + (88))] or 0
        -- 0x00051e44 JAL
        S.R1 = 0x51e48
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x51e3c] = 3

EsoDoom.AotBlocks[0x51e48] = function(S)
        -- 0x00051e48 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051e4c JAL
        S.pc = 0x51df4
        return
end
EsoDoom.AotBlockInsnCounts[0x51e48] = 2

EsoDoom.AotBlocks[0x51e50] = function(S)
        -- 0x00051e50 AUIPC
        S.R12 = 0x490e50
        -- 0x00051e54 ADDI
        S.R12 = BitAnd((S.R12 + (900)), 0xFFFFFFFF)
        -- 0x00051e58 AUIPC
        S.R11 = 0x51e58
        -- 0x00051e5c ADDI
        S.R11 = BitAnd((S.R11 + (-408)), 0xFFFFFFFF)
        -- 0x00051e60 AUIPC
        S.R10 = 0x490e60
        -- 0x00051e64 ADDI
        S.R10 = BitAnd((S.R10 + (1264)), 0xFFFFFFFF)
        -- 0x00051e68 JAL
        S.pc = 0x52c68
        return
end
EsoDoom.AotBlockInsnCounts[0x51e50] = 7

EsoDoom.AotBlocks[0x51e6c] = function(S)
        -- 0x00051e6c AUIPC
        S.R12 = 0x490e6c
        -- 0x00051e70 ADDI
        S.R12 = BitAnd((S.R12 + (872)), 0xFFFFFFFF)
        -- 0x00051e74 AUIPC
        S.R11 = 0x51e74
        -- 0x00051e78 ADDI
        S.R11 = BitAnd((S.R11 + (-1416)), 0xFFFFFFFF)
        -- 0x00051e7c AUIPC
        S.R10 = 0x490e7c
        -- 0x00051e80 ADDI
        S.R10 = BitAnd((S.R10 + (1236)), 0xFFFFFFFF)
        -- 0x00051e84 JAL
        S.pc = 0x52c68
        return
end
EsoDoom.AotBlockInsnCounts[0x51e6c] = 7

EsoDoom.AotBlocks[0x51e88] = function(S)
        -- 0x00051e88 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00051e8c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00051e90 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00051e94 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00051e98 AUIPC
        S.R15 = 0x4cbe98
        -- 0x00051e9c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00051ea0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00051ea4 BEQ
        if S.R11 == S.R15 then S.pc = 0x51eac else S.pc = 0x51ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51e88] = 8

EsoDoom.AotBlocks[0x51ea8] = function(S)
        -- 0x00051ea8 JAL
        S.R1 = 0x51eac
        S.pc = 0x518ec
        return
end
EsoDoom.AotBlockInsnCounts[0x51ea8] = 1

EsoDoom.AotBlocks[0x51eac] = function(S)
        -- 0x00051eac LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x00051eb0 AUIPC
        S.R15 = 0x4cbeb0
        -- 0x00051eb4 ADDI
        S.R15 = BitAnd((S.R15 + (84)), 0xFFFFFFFF)
        -- 0x00051eb8 BEQ
        if S.R11 == S.R15 then S.pc = 0x51ec4 else S.pc = 0x51ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x51eac] = 4

EsoDoom.AotBlocks[0x51ebc] = function(S)
        -- 0x00051ebc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051ec0 JAL
        S.R1 = 0x51ec4
        S.pc = 0x518ec
        return
end
EsoDoom.AotBlockInsnCounts[0x51ebc] = 2

EsoDoom.AotBlocks[0x51ec4] = function(S)
        -- 0x00051ec4 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x00051ec8 AUIPC
        S.R15 = 0x4cbec8
        -- 0x00051ecc ADDI
        S.R15 = BitAnd((S.R15 + (164)), 0xFFFFFFFF)
        -- 0x00051ed0 BEQ
        if S.R11 == S.R15 then S.pc = 0x51ee8 else S.pc = 0x51ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ec4] = 4

EsoDoom.AotBlocks[0x51ed4] = function(S)
        -- 0x00051ed4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00051ed8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051edc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051ee0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051ee4 JAL
        S.pc = 0x518ec
        return
end
EsoDoom.AotBlockInsnCounts[0x51ed4] = 5

EsoDoom.AotBlocks[0x51ee8] = function(S)
        -- 0x00051ee8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00051eec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00051ef0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00051ef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x51ee8] = 4

EsoDoom.AotBlocks[0x51ef8] = function(S)
        -- 0x00051ef8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00051efc AUIPC
        S.R15 = 0x51efc
        -- 0x00051f00 ADDI
        S.R15 = BitAnd((S.R15 + (-144)), 0xFFFFFFFF)
        -- 0x00051f04 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00051f08 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00051f0c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00051f10 AUIPC
        S.R8 = 0x4cbf10
        -- 0x00051f14 ADDI
        S.R8 = BitAnd((S.R8 + (-116)), 0xFFFFFFFF)
        -- 0x00051f18 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00051f1c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00051f20 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00051f24 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00051f28 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051f2c SW
        S.mem[(S.R3 + (788))] = S.R15
        -- 0x00051f30 AUIPC
        S.R10 = 0x4cbf30
        -- 0x00051f34 ADDI
        S.R10 = BitAnd((S.R10 + (-56)), 0xFFFFFFFF)
        -- 0x00051f38 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00051f3c SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x00051f40 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00051f44 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00051f48 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x00051f4c SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x00051f50 SW
        S.mem[(S.R8 + (16))] = S.R0
        -- 0x00051f54 SW
        S.mem[(S.R8 + (20))] = S.R0
        -- 0x00051f58 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x00051f5c JAL
        S.R1 = 0x51f60
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x51ef8] = 26

EsoDoom.AotBlocks[0x51f60] = function(S)
        -- 0x00051f60 AUIPC
        S.R20 = 0x52f60
        -- 0x00051f64 ADDI
        S.R20 = BitAnd((S.R20 + (1260)), 0xFFFFFFFF)
        -- 0x00051f68 AUIPC
        S.R19 = 0x52f68
        -- 0x00051f6c ADDI
        S.R19 = BitAnd((S.R19 + (1352)), 0xFFFFFFFF)
        -- 0x00051f70 AUIPC
        S.R18 = 0x52f70
        -- 0x00051f74 ADDI
        S.R18 = BitAnd((S.R18 + (1480)), 0xFFFFFFFF)
        -- 0x00051f78 AUIPC
        S.R9 = 0x52f78
        -- 0x00051f7c ADDI
        S.R9 = BitAnd((S.R9 + (1572)), 0xFFFFFFFF)
        -- 0x00051f80 AUIPC
        S.R10 = 0x4cbf80
        -- 0x00051f84 ADDI
        S.R10 = BitAnd((S.R10 + (-140)), 0xFFFFFFFF)
        -- 0x00051f88 SW
        S.mem[(S.R8 + (32))] = S.R20
        -- 0x00051f8c SW
        S.mem[(S.R8 + (36))] = S.R19
        -- 0x00051f90 SW
        S.mem[(S.R8 + (40))] = S.R18
        -- 0x00051f94 SW
        S.mem[(S.R8 + (44))] = S.R9
        -- 0x00051f98 SW
        S.mem[(S.R8 + (28))] = S.R8
        -- 0x00051f9c JAL
        S.R1 = 0x51fa0
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x51f60] = 16

EsoDoom.AotBlocks[0x51fa0] = function(S)
        -- 0x00051fa0 LUI
        S.R15 = 0x10000
        -- 0x00051fa4 ADDI
        S.R15 = BitAnd((S.R15 + (9)), 0xFFFFFFFF)
        -- 0x00051fa8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00051fac ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00051fb0 AUIPC
        S.R10 = 0x4cbfb0
        -- 0x00051fb4 ADDI
        S.R10 = BitAnd((S.R10 + (-80)), 0xFFFFFFFF)
        -- 0x00051fb8 SW
        S.mem[(S.R8 + (116))] = S.R15
        -- 0x00051fbc SW
        S.mem[(S.R8 + (104))] = S.R0
        -- 0x00051fc0 SW
        S.mem[(S.R8 + (108))] = S.R0
        -- 0x00051fc4 SW
        S.mem[(S.R8 + (112))] = S.R0
        -- 0x00051fc8 SW
        S.mem[(S.R8 + (204))] = S.R0
        -- 0x00051fcc SW
        S.mem[(S.R8 + (120))] = S.R0
        -- 0x00051fd0 SW
        S.mem[(S.R8 + (124))] = S.R0
        -- 0x00051fd4 SW
        S.mem[(S.R8 + (128))] = S.R0
        -- 0x00051fd8 JAL
        S.R1 = 0x51fdc
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x51fa0] = 15

EsoDoom.AotBlocks[0x51fdc] = function(S)
        -- 0x00051fdc AUIPC
        S.R15 = 0x4cbfdc
        -- 0x00051fe0 ADDI
        S.R15 = BitAnd((S.R15 + (-216)), 0xFFFFFFFF)
        -- 0x00051fe4 AUIPC
        S.R10 = 0x4cbfe4
        -- 0x00051fe8 ADDI
        S.R10 = BitAnd((S.R10 + (-136)), 0xFFFFFFFF)
        -- 0x00051fec SW
        S.mem[(S.R8 + (132))] = S.R15
        -- 0x00051ff0 SW
        S.mem[(S.R8 + (136))] = S.R20
        -- 0x00051ff4 SW
        S.mem[(S.R8 + (140))] = S.R19
        -- 0x00051ff8 SW
        S.mem[(S.R8 + (144))] = S.R18
        -- 0x00051ffc SW
        S.mem[(S.R8 + (148))] = S.R9
        -- 0x00052000 JAL
        S.R1 = 0x52004
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x51fdc] = 10

EsoDoom.AotBlocks[0x52004] = function(S)
        -- 0x00052004 LUI
        S.R15 = 0x20000
        -- 0x00052008 ADDI
        S.R15 = BitAnd((S.R15 + (18)), 0xFFFFFFFF)
        -- 0x0005200c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00052010 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052014 AUIPC
        S.R10 = 0x4cc014
        -- 0x00052018 ADDI
        S.R10 = BitAnd((S.R10 + (-76)), 0xFFFFFFFF)
        -- 0x0005201c SW
        S.mem[(S.R8 + (220))] = S.R15
        -- 0x00052020 SW
        S.mem[(S.R8 + (208))] = S.R0
        -- 0x00052024 SW
        S.mem[(S.R8 + (212))] = S.R0
        -- 0x00052028 SW
        S.mem[(S.R8 + (216))] = S.R0
        -- 0x0005202c SW
        S.mem[(S.R8 + (308))] = S.R0
        -- 0x00052030 SW
        S.mem[(S.R8 + (224))] = S.R0
        -- 0x00052034 SW
        S.mem[(S.R8 + (228))] = S.R0
        -- 0x00052038 SW
        S.mem[(S.R8 + (232))] = S.R0
        -- 0x0005203c JAL
        S.R1 = 0x52040
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x52004] = 15

EsoDoom.AotBlocks[0x52040] = function(S)
        -- 0x00052040 AUIPC
        S.R15 = 0x4cc040
        -- 0x00052044 ADDI
        S.R15 = BitAnd((S.R15 + (-212)), 0xFFFFFFFF)
        -- 0x00052048 SW
        S.mem[(S.R8 + (240))] = S.R20
        -- 0x0005204c SW
        S.mem[(S.R8 + (244))] = S.R19
        -- 0x00052050 SW
        S.mem[(S.R8 + (248))] = S.R18
        -- 0x00052054 SW
        S.mem[(S.R8 + (252))] = S.R9
        -- 0x00052058 SW
        S.mem[(S.R8 + (236))] = S.R15
        -- 0x0005205c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052060 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052064 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052068 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005206c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052070 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052074 AUIPC
        S.R10 = 0x4cc074
        -- 0x00052078 ADDI
        S.R10 = BitAnd((S.R10 + (-176)), 0xFFFFFFFF)
        -- 0x0005207c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052080 JAL
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x52040] = 17

EsoDoom.AotBlocks[0x52084] = function(S)
        -- 0x00052084 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00052088 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005208c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052090 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052094 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00052098 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005209c JAL
        S.R1 = 0x520a0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x52084] = 7

EsoDoom.AotBlocks[0x520a0] = function(S)
        -- 0x000520a0 LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x000520a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x521b0 else S.pc = 0x520a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x520a0] = 2

EsoDoom.AotBlocks[0x520a8] = function(S)
        -- 0x000520a8 AUIPC
        S.R16 = 0x4910a8
        -- 0x000520ac ADDI
        S.R16 = BitAnd((S.R16 + (300)), 0xFFFFFFFF)
        -- 0x000520b0 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000520b4 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x000520b8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000520bc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5214c else S.pc = 0x520c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x520a8] = 6

EsoDoom.AotBlocks[0x520b4] = function(S)
        -- 0x000520b4 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x000520b8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000520bc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5214c else S.pc = 0x520c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x520b4] = 3

EsoDoom.AotBlocks[0x520c0] = function(S)
        -- 0x000520c0 LW
        S.R8 = S.mem[(S.R16 + (8))] or 0
        -- 0x000520c4 JAL
        S.pc = 0x520d0
        return
end
EsoDoom.AotBlockInsnCounts[0x520c0] = 2

EsoDoom.AotBlocks[0x520c8] = function(S)
        -- 0x000520c8 ADDI
        S.R8 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x000520cc BEQ
        if S.R15 == S.R13 then S.pc = 0x5214c else S.pc = 0x520d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x520c8] = 2

EsoDoom.AotBlocks[0x520d0] = function(S)
        -- 0x000520d0 LH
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
          S.R14 = h end
        -- 0x000520d4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000520d8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x520c8 else S.pc = 0x520dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x520d0] = 3

EsoDoom.AotBlocks[0x520dc] = function(S)
        -- 0x000520dc LUI
        S.R15 = 0xffff0000
        -- 0x000520e0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000520e4 SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x000520e8 ADDI
        S.R10 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000520ec SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x000520f0 JAL
        S.R1 = 0x520f4
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x520dc] = 6

EsoDoom.AotBlocks[0x520e0] = function(S)
        -- 0x000520e0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000520e4 SW
        S.mem[(S.R8 + (12))] = S.R15
        -- 0x000520e8 ADDI
        S.R10 = BitAnd((S.R8 + (88)), 0xFFFFFFFF)
        -- 0x000520ec SW
        S.mem[(S.R8 + (100))] = S.R0
        -- 0x000520f0 JAL
        S.R1 = 0x520f4
        S.pc = 0x546ac
        return
end
EsoDoom.AotBlockInsnCounts[0x520e0] = 5

EsoDoom.AotBlocks[0x520f4] = function(S)
        -- 0x000520f4 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000520f8 JAL
        S.R1 = 0x520fc
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x520f4] = 2

EsoDoom.AotBlocks[0x520fc] = function(S)
        -- 0x000520fc ADDI
        S.R10 = BitAnd((S.R8 + (92)), 0xFFFFFFFF)
        -- 0x00052100 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00052104 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x00052108 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005210c SW
        S.mem[(S.R8 + (16))] = S.R0
        -- 0x00052110 SW
        S.mem[(S.R8 + (20))] = S.R0
        -- 0x00052114 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x00052118 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005211c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052120 JAL
        S.R1 = 0x52124
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x520fc] = 10

EsoDoom.AotBlocks[0x52124] = function(S)
        -- 0x00052124 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00052128 SW
        S.mem[(S.R8 + (52))] = S.R0
        -- 0x0005212c SW
        S.mem[(S.R8 + (68))] = S.R0
        -- 0x00052130 SW
        S.mem[(S.R8 + (72))] = S.R0
        -- 0x00052134 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052138 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005213c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052140 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052144 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052148 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52124] = 10

EsoDoom.AotBlocks[0x52134] = function(S)
        -- 0x00052134 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052138 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005213c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052140 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052144 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00052148 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52134] = 6

EsoDoom.AotBlocks[0x5214c] = function(S)
        -- 0x0005214c LW
        S.R8 = S.mem[(S.R16 + (0))] or 0
        -- 0x00052150 BEQ
        if S.R8 == S.R0 then S.pc = 0x5215c else S.pc = 0x52154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5214c] = 2

EsoDoom.AotBlocks[0x52154] = function(S)
        -- 0x00052154 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052158 JAL
        S.pc = 0x520b4
        return
end
EsoDoom.AotBlockInsnCounts[0x52154] = 2

EsoDoom.AotBlocks[0x5215c] = function(S)
        -- 0x0005215c ADDI
        S.R11 = BitAnd((S.R0 + (428)), 0xFFFFFFFF)
        -- 0x00052160 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052164 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052168 JAL
        S.R1 = 0x5216c
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x5215c] = 4

EsoDoom.AotBlocks[0x5216c] = function(S)
        -- 0x0005216c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052170 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052174 BEQ
        if S.R10 == S.R0 then S.pc = 0x521b8 else S.pc = 0x52178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5216c] = 3

EsoDoom.AotBlocks[0x52178] = function(S)
        -- 0x00052178 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005217c SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00052180 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x00052184 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x00052188 SW
        S.mem[(S.R8 + (8))] = S.R10
        -- 0x0005218c ADDI
        S.R12 = BitAnd((S.R0 + (416)), 0xFFFFFFFF)
        -- 0x00052190 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052194 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052198 JAL
        S.R1 = 0x5219c
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x52178] = 9

EsoDoom.AotBlocks[0x5219c] = function(S)
        -- 0x0005219c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x000521a0 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000521a4 SW
        S.mem[(S.R16 + (0))] = S.R8
        -- 0x000521a8 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000521ac JAL
        S.pc = 0x520b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5219c] = 5

EsoDoom.AotBlocks[0x521b0] = function(S)
        -- 0x000521b0 JAL
        S.R1 = 0x521b4
        S.pc = 0x51ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x521b0] = 1

EsoDoom.AotBlocks[0x521b4] = function(S)
        -- 0x000521b4 JAL
        S.pc = 0x520a8
        return
end
EsoDoom.AotBlockInsnCounts[0x521b4] = 1

EsoDoom.AotBlocks[0x521b8] = function(S)
        -- 0x000521b8 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x000521bc ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000521c0 JAL
        S.R1 = 0x521c4
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x521b8] = 3

EsoDoom.AotBlocks[0x521c4] = function(S)
        -- 0x000521c4 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000521c8 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x000521cc JAL
        S.pc = 0x52134
        return
end
EsoDoom.AotBlockInsnCounts[0x521c4] = 3

EsoDoom.AotBlocks[0x521d0] = function(S)
        -- 0x000521d0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000521d4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000521d8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000521dc ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x000521e0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000521e4 JAL
        S.R1 = 0x521e8
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x521d0] = 6

EsoDoom.AotBlocks[0x521e8] = function(S)
        -- 0x000521e8 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x000521ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x52204 else S.pc = 0x521f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x521e8] = 2

EsoDoom.AotBlocks[0x521f0] = function(S)
        -- 0x000521f0 LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x000521f4 AUIPC
        S.R14 = 0x521f4
        -- 0x000521f8 ADDI
        S.R14 = BitAnd((S.R14 + (-876)), 0xFFFFFFFF)
        -- 0x000521fc SW
        S.mem[(S.R8 + (52))] = S.R14
        -- 0x00052200 BEQ
        if S.R15 == S.R0 then S.pc = 0x52218 else S.pc = 0x52204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x521f0] = 5

EsoDoom.AotBlocks[0x52204] = function(S)
        -- 0x00052204 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052208 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005220c ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052210 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00052214 JAL
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52204] = 5

EsoDoom.AotBlocks[0x52218] = function(S)
        -- 0x00052218 JAL
        S.R1 = 0x5221c
        S.pc = 0x51ef8
        return
end
EsoDoom.AotBlockInsnCounts[0x52218] = 1

EsoDoom.AotBlocks[0x5221c] = function(S)
        -- 0x0005221c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052220 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052224 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052228 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005222c JAL
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5221c] = 5

EsoDoom.AotBlocks[0x52230] = function(S)
        -- 0x00052230 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x00052234 JAL
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x52230] = 2

EsoDoom.AotBlocks[0x52238] = function(S)
        -- 0x00052238 ADDI
        S.R10 = BitAnd((S.R3 + (804)), 0xFFFFFFFF)
        -- 0x0005223c JAL
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52238] = 2

EsoDoom.AotBlocks[0x52240] = function(S)
        -- 0x00052240 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052244 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00052248 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005224c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052250 ADDI
        S.R12 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00052254 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052258 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005225c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00052260 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052264 JAL
        S.R1 = 0x52268
        S.pc = 0x5dac0
        return
end
EsoDoom.AotBlockInsnCounts[0x52240] = 10

EsoDoom.AotBlocks[0x52268] = function(S)
        -- 0x00052268 BEQ
        if S.R10 == S.R0 then S.pc = 0x52350 else S.pc = 0x5226c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52268] = 1

EsoDoom.AotBlocks[0x5226c] = function(S)
        -- 0x0005226c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052270 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052274 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052278 JAL
        S.R1 = 0x5227c
        S.pc = 0x52084
        return
end
EsoDoom.AotBlockInsnCounts[0x5226c] = 4

EsoDoom.AotBlocks[0x5227c] = function(S)
        -- 0x0005227c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052280 BEQ
        if S.R10 == S.R0 then S.pc = 0x5234c else S.pc = 0x52284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5227c] = 2

EsoDoom.AotBlocks[0x52284] = function(S)
        -- 0x00052284 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052288 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005228c ADDI
        S.R13 = BitAnd((S.R0 + (438)), 0xFFFFFFFF)
        -- 0x00052290 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052294 JAL
        S.R1 = 0x52298
        S.pc = 0x543b4
        return
end
EsoDoom.AotBlockInsnCounts[0x52284] = 5

EsoDoom.AotBlocks[0x52298] = function(S)
        -- 0x00052298 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005229c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x523a8 else S.pc = 0x522a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52298] = 2

EsoDoom.AotBlocks[0x522a0] = function(S)
        -- 0x000522a0 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000522a4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000522a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x522b8 else S.pc = 0x522ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x522a0] = 3

EsoDoom.AotBlocks[0x522ac] = function(S)
        -- 0x000522ac LHU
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
        -- 0x000522b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000522b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x52394 else S.pc = 0x522b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x522ac] = 3

EsoDoom.AotBlocks[0x522b8] = function(S)
        -- 0x000522b8 SLLI
        S.R9 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x000522bc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x000522c0 AUIPC
        S.R11 = 0x532c0
        -- 0x000522c4 ADDI
        S.R11 = BitAnd((S.R11 + (396)), 0xFFFFFFFF)
        -- 0x000522c8 AUIPC
        S.R12 = 0x532c8
        -- 0x000522cc ADDI
        S.R12 = BitAnd((S.R12 + (488)), 0xFFFFFFFF)
        -- 0x000522d0 AUIPC
        S.R13 = 0x532d0
        -- 0x000522d4 ADDI
        S.R13 = BitAnd((S.R13 + (616)), 0xFFFFFFFF)
        -- 0x000522d8 AUIPC
        S.R15 = 0x532d8
        -- 0x000522dc ADDI
        S.R15 = BitAnd((S.R15 + (708)), 0xFFFFFFFF)
        -- 0x000522e0 SH
        do local a = S.R8 + (12)
          local v = S.R9; local m = a % 4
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
        -- 0x000522e4 SH
        do local a = S.R8 + (14)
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
        -- 0x000522e8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x100)
        -- 0x000522ec SW
        S.mem[(S.R8 + (28))] = S.R8
        -- 0x000522f0 SW
        S.mem[(S.R8 + (32))] = S.R11
        -- 0x000522f4 SW
        S.mem[(S.R8 + (36))] = S.R12
        -- 0x000522f8 SW
        S.mem[(S.R8 + (40))] = S.R13
        -- 0x000522fc SW
        S.mem[(S.R8 + (44))] = S.R15
        -- 0x00052300 BNE
        if S.R9 ~= S.R0 then S.pc = 0x52370 else S.pc = 0x52304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x522b8] = 19

EsoDoom.AotBlocks[0x52304] = function(S)
        -- 0x00052304 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052308 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005230c BEQ
        if S.R15 == S.R0 then S.pc = 0x52330 else S.pc = 0x52310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52304] = 3

EsoDoom.AotBlocks[0x52310] = function(S)
        -- 0x00052310 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052314 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052318 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005231c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052320 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052324 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052328 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005232c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52310] = 8

EsoDoom.AotBlocks[0x52314] = function(S)
        -- 0x00052314 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052318 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005231c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052320 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052324 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052328 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005232c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52314] = 7

EsoDoom.AotBlocks[0x52330] = function(S)
        -- 0x00052330 LHU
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
        -- 0x00052334 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052338 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52310 else S.pc = 0x5233c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52330] = 3

EsoDoom.AotBlocks[0x5233c] = function(S)
        -- 0x0005233c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052340 JAL
        S.R1 = 0x52344
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5233c] = 2

EsoDoom.AotBlocks[0x52344] = function(S)
        -- 0x00052344 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052348 JAL
        S.pc = 0x52314
        return
end
EsoDoom.AotBlockInsnCounts[0x52344] = 2

EsoDoom.AotBlocks[0x5234c] = function(S)
        -- 0x0005234c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052350 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052354 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052358 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005235c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052360 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052364 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052368 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005236c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5234c] = 9

EsoDoom.AotBlocks[0x52350] = function(S)
        -- 0x00052350 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052354 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052358 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005235c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052360 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052364 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052368 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005236c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52350] = 8

EsoDoom.AotBlocks[0x52354] = function(S)
        -- 0x00052354 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052358 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005235c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00052360 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052364 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052368 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005236c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52354] = 7

EsoDoom.AotBlocks[0x52370] = function(S)
        -- 0x00052370 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052374 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00052378 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005237c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052380 JAL
        S.R1 = 0x52384
        S.pc = 0x52794
        return
end
EsoDoom.AotBlockInsnCounts[0x52370] = 5

EsoDoom.AotBlocks[0x52384] = function(S)
        -- 0x00052384 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052388 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005238c BNE
        if S.R15 ~= S.R0 then S.pc = 0x52310 else S.pc = 0x52390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52384] = 3

EsoDoom.AotBlocks[0x52390] = function(S)
        -- 0x00052390 JAL
        S.pc = 0x52330
        return
end
EsoDoom.AotBlockInsnCounts[0x52390] = 1

EsoDoom.AotBlocks[0x52394] = function(S)
        -- 0x00052394 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052398 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005239c JAL
        S.R1 = 0x523a0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x52394] = 3

EsoDoom.AotBlocks[0x523a0] = function(S)
        -- 0x000523a0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000523a4 JAL
        S.pc = 0x522b8
        return
end
EsoDoom.AotBlockInsnCounts[0x523a0] = 2

EsoDoom.AotBlocks[0x523a8] = function(S)
        -- 0x000523a8 JAL
        S.R1 = 0x523ac
        S.pc = 0x52230
        return
end
EsoDoom.AotBlockInsnCounts[0x523a8] = 1

EsoDoom.AotBlocks[0x523ac] = function(S)
        -- 0x000523ac LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000523b0 SH
        do local a = S.R8 + (12)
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
        -- 0x000523b4 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000523b8 JAL
        S.R1 = 0x523bc
        S.pc = 0x546b0
        return
end
EsoDoom.AotBlockInsnCounts[0x523ac] = 4

EsoDoom.AotBlocks[0x523bc] = function(S)
        -- 0x000523bc JAL
        S.R1 = 0x523c0
        S.pc = 0x52238
        return
end
EsoDoom.AotBlockInsnCounts[0x523bc] = 1

EsoDoom.AotBlocks[0x523c0] = function(S)
        -- 0x000523c0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000523c4 JAL
        S.pc = 0x52354
        return
end
EsoDoom.AotBlockInsnCounts[0x523c0] = 2

EsoDoom.AotBlocks[0x523c8] = function(S)
        -- 0x000523c8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000523cc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000523d0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000523d4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000523d8 JAL
        S.pc = 0x52240
        return
end
EsoDoom.AotBlockInsnCounts[0x523c8] = 5

EsoDoom.AotBlocks[0x523dc] = function(S)
        -- 0x000523dc ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000523e0 ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000523e4 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000523e8 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x000523ec ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000523f0 SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x000523f4 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x000523f8 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000523fc ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00052400 ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00052404 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00052408 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x0005240c SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x00052410 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00052414 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x00052418 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005241c JAL
        S.R1 = 0x52420
        S.pc = 0x4e530
        return
end
EsoDoom.AotBlockInsnCounts[0x523dc] = 17

EsoDoom.AotBlocks[0x523fc] = function(S)
        -- 0x000523fc ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00052400 ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00052404 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00052408 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x0005240c SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x00052410 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00052414 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x00052418 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005241c JAL
        S.R1 = 0x52420
        S.pc = 0x4e530
        return
end
EsoDoom.AotBlockInsnCounts[0x523fc] = 9

EsoDoom.AotBlocks[0x52420] = function(S)
        -- 0x00052420 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052424 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052428 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52420] = 3

EsoDoom.AotBlocks[0x5242c] = function(S)
        -- 0x0005242c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00052430 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00052434 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00052438 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005243c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052440 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052444 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052448 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005244c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00052450 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00052454 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00052458 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0005245c ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052460 ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052464 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052468 JAL
        S.R1 = 0x5246c
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5242c] = 16

EsoDoom.AotBlocks[0x5246c] = function(S)
        -- 0x0005246c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052470 BEQ
        if S.R10 == S.R0 then S.pc = 0x52580 else S.pc = 0x52474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5246c] = 2

EsoDoom.AotBlocks[0x52474] = function(S)
        -- 0x00052474 BEQ
        if S.R21 == S.R0 then S.pc = 0x52480 else S.pc = 0x52478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52474] = 1

EsoDoom.AotBlocks[0x52478] = function(S)
        -- 0x00052478 LW
        S.R15 = S.mem[(S.R21 + (52))] or 0
        -- 0x0005247c BEQ
        if S.R15 == S.R0 then S.pc = 0x525f8 else S.pc = 0x52480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52478] = 2

EsoDoom.AotBlocks[0x52480] = function(S)
        -- 0x00052480 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052484 LH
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
          S.R14 = h end
        -- 0x00052488 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005248c BNE
        if S.R13 ~= S.R0 then S.pc = 0x525a8 else S.pc = 0x52490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52480] = 4

EsoDoom.AotBlocks[0x52490] = function(S)
        -- 0x00052490 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00052494 BEQ
        if S.R13 == S.R0 then S.pc = 0x525c0 else S.pc = 0x52498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52490] = 2

EsoDoom.AotBlocks[0x52498] = function(S)
        -- 0x00052498 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005249c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x525e8 else S.pc = 0x524a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52498] = 2

EsoDoom.AotBlocks[0x524a0] = function(S)
        -- 0x000524a0 LUI
        S.R13 = 0xffffe000
        -- 0x000524a4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000524a8 LUI
        S.R12 = 0x2000
        -- 0x000524ac AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000524b0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x000524b4 SH
        do local a = S.R8 + (12)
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
        -- 0x000524b8 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x000524bc SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000524c0 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x525e0 else S.pc = 0x524c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x524a0] = 9

EsoDoom.AotBlocks[0x524c4] = function(S)
        -- 0x000524c4 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000524c8 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x000524cc SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000524d0 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000524d4 BGE
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x524e4 else S.pc = 0x524d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x524c4] = 5

EsoDoom.AotBlocks[0x524d8] = function(S)
        -- 0x000524d8 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000524dc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000524e0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000524e4 LHU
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
        -- 0x000524e8 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000524ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000524f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x52524 else S.pc = 0x524f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x524d8] = 7

EsoDoom.AotBlocks[0x524e4] = function(S)
        -- 0x000524e4 LHU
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
        -- 0x000524e8 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000524ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x000524f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x52524 else S.pc = 0x524f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x524e4] = 4

EsoDoom.AotBlocks[0x524f4] = function(S)
        -- 0x000524f4 JAL
        S.pc = 0x52604
        return
end
EsoDoom.AotBlockInsnCounts[0x524f4] = 1

EsoDoom.AotBlocks[0x524f8] = function(S)
        -- 0x000524f8 JAL
        S.R1 = 0x524fc
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x524f8] = 1

EsoDoom.AotBlocks[0x524fc] = function(S)
        -- 0x000524fc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052500 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052504 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052508 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0005250c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052510 JAL
        S.R1 = 0x52514
        S.pc = 0x53114
        return
end
EsoDoom.AotBlockInsnCounts[0x524fc] = 6

EsoDoom.AotBlocks[0x52514] = function(S)
        -- 0x00052514 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52704 else S.pc = 0x52518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52514] = 1

EsoDoom.AotBlocks[0x52518] = function(S)
        -- 0x00052518 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005251c SUB
        S.R19 = BitAnd((S.R19 - S.R9), 0xFFFFFFFF)
        -- 0x00052520 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x00052524 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052528 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005252c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052530 BLTU
        if S.R9 < S.R19 then S.pc = 0x524f8 else S.pc = 0x52534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52518] = 7

EsoDoom.AotBlocks[0x52524] = function(S)
        -- 0x00052524 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052528 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005252c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052530 BLTU
        if S.R9 < S.R19 then S.pc = 0x524f8 else S.pc = 0x52534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52524] = 4

EsoDoom.AotBlocks[0x52534] = function(S)
        -- 0x00052534 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052538 JAL
        S.R1 = 0x5253c
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x52534] = 2

EsoDoom.AotBlocks[0x5253c] = function(S)
        -- 0x0005253c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052540 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00052544 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052548 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0005254c SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052550 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052554 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052558 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005255c ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052560 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00052564 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052568 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52580 else S.pc = 0x5256c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5253c] = 12

EsoDoom.AotBlocks[0x52564] = function(S)
        -- 0x00052564 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052568 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52580 else S.pc = 0x5256c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52564] = 2

EsoDoom.AotBlocks[0x5256c] = function(S)
        -- 0x0005256c LHU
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
        -- 0x00052570 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052574 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52580 else S.pc = 0x52578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5256c] = 3

EsoDoom.AotBlocks[0x52578] = function(S)
        -- 0x00052578 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005257c JAL
        S.R1 = 0x52580
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52578] = 2

EsoDoom.AotBlocks[0x52580] = function(S)
        -- 0x00052580 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052584 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052588 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005258c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052590 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00052594 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00052598 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005259c LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000525a0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000525a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52580] = 10

EsoDoom.AotBlocks[0x525a8] = function(S)
        -- 0x000525a8 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x000525ac BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x524a0 else S.pc = 0x525b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x525a8] = 2

EsoDoom.AotBlocks[0x525b0] = function(S)
        -- 0x000525b0 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000525b4 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x524c4 else S.pc = 0x525b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x525b0] = 2

EsoDoom.AotBlocks[0x525b8] = function(S)
        -- 0x000525b8 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000525bc JAL
        S.pc = 0x52580
        return
end
EsoDoom.AotBlockInsnCounts[0x525b8] = 2

EsoDoom.AotBlocks[0x525c0] = function(S)
        -- 0x000525c0 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000525c4 JAL
        S.R1 = 0x525c8
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x525c0] = 2

EsoDoom.AotBlocks[0x525c8] = function(S)
        -- 0x000525c8 LH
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
          S.R14 = h end
        -- 0x000525cc LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000525d0 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x000525d4 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x524a0 else S.pc = 0x525d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x525c8] = 4

EsoDoom.AotBlocks[0x525d8] = function(S)
        -- 0x000525d8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000525dc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x524c4 else S.pc = 0x525e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x525d8] = 2

EsoDoom.AotBlocks[0x525e0] = function(S)
        -- 0x000525e0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000525e4 JAL
        S.pc = 0x52564
        return
end
EsoDoom.AotBlockInsnCounts[0x525e0] = 2

EsoDoom.AotBlocks[0x525e8] = function(S)
        -- 0x000525e8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x000525ec BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x524c4 else S.pc = 0x525f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x525e8] = 2

EsoDoom.AotBlocks[0x525f0] = function(S)
        -- 0x000525f0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000525f4 JAL
        S.pc = 0x5256c
        return
end
EsoDoom.AotBlockInsnCounts[0x525f0] = 2

EsoDoom.AotBlocks[0x525f8] = function(S)
        -- 0x000525f8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000525fc JAL
        S.R1 = 0x52600
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x525f8] = 2

EsoDoom.AotBlocks[0x52600] = function(S)
        -- 0x00052600 JAL
        S.pc = 0x52480
        return
end
EsoDoom.AotBlockInsnCounts[0x52600] = 1

EsoDoom.AotBlocks[0x52604] = function(S)
        -- 0x00052604 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00052608 BGEU
        if S.R14 >= S.R20 then S.pc = 0x52610 else S.pc = 0x5260c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52604] = 2

EsoDoom.AotBlocks[0x5260c] = function(S)
        -- 0x0005260c ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052610 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052614 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052618 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005261c JAL
        S.R1 = 0x52620
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5260c] = 5

EsoDoom.AotBlocks[0x52610] = function(S)
        -- 0x00052610 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052614 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052618 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005261c JAL
        S.R1 = 0x52620
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x52610] = 4

EsoDoom.AotBlocks[0x52620] = function(S)
        -- 0x00052620 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052624 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00052628 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x0005262c ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00052630 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x00052634 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00052638 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005263c SUB
        S.R19 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x00052640 BEQ
        if S.R11 == S.R0 then S.pc = 0x52768 else S.pc = 0x52644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52620] = 9

EsoDoom.AotBlocks[0x52644] = function(S)
        -- 0x00052644 BEQ
        if S.R19 == S.R0 then S.pc = 0x52748 else S.pc = 0x52648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52644] = 1

EsoDoom.AotBlocks[0x52648] = function(S)
        -- 0x00052648 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005264c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052650 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00052654 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00052658 BEQ
        if S.R11 == S.R15 then S.pc = 0x52664 else S.pc = 0x5265c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52648] = 5

EsoDoom.AotBlocks[0x5265c] = function(S)
        -- 0x0005265c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052660 JAL
        S.R1 = 0x52664
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5265c] = 2

EsoDoom.AotBlocks[0x52664] = function(S)
        -- 0x00052664 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00052668 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005266c JAL
        S.pc = 0x52674
        return
end
EsoDoom.AotBlockInsnCounts[0x52664] = 3

EsoDoom.AotBlocks[0x52668] = function(S)
        -- 0x00052668 ADD
        S.R9 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005266c JAL
        S.pc = 0x52674
        return
end
EsoDoom.AotBlockInsnCounts[0x52668] = 2

EsoDoom.AotBlocks[0x52670] = function(S)
        -- 0x00052670 SUB
        S.R19 = BitAnd((S.R19 - S.R18), 0xFFFFFFFF)
        -- 0x00052674 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052678 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005267c BEQ
        if S.R19 == S.R0 then S.pc = 0x5273c else S.pc = 0x52680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52670] = 4

EsoDoom.AotBlocks[0x52674] = function(S)
        -- 0x00052674 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052678 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005267c BEQ
        if S.R19 == S.R0 then S.pc = 0x5273c else S.pc = 0x52680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52674] = 3

EsoDoom.AotBlocks[0x52680] = function(S)
        -- 0x00052680 LW
        S.R24 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052684 LW
        S.R22 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052688 LW
        S.R23 = S.mem[(S.R8 + (20))] or 0
        -- 0x0005268c SW
        S.mem[(S.R8 + (16))] = S.R9
        -- 0x00052690 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x00052694 SW
        S.mem[(S.R8 + (20))] = S.R19
        -- 0x00052698 JAL
        S.R1 = 0x5269c
        S.pc = 0x53114
        return
end
EsoDoom.AotBlockInsnCounts[0x52680] = 7

EsoDoom.AotBlocks[0x5269c] = function(S)
        -- 0x0005269c LW
        S.R18 = S.mem[(S.R8 + (4))] or 0
        -- 0x000526a0 SW
        S.mem[(S.R8 + (16))] = S.R24
        -- 0x000526a4 SW
        S.mem[(S.R8 + (20))] = S.R23
        -- 0x000526a8 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x000526ac SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000526b0 ADD
        S.R9 = BitAnd((S.R9 + S.R18), 0xFFFFFFFF)
        -- 0x000526b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x52670 else S.pc = 0x526b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5269c] = 7

EsoDoom.AotBlocks[0x526b8] = function(S)
        -- 0x000526b8 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000526bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000526c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x526d8 else S.pc = 0x526c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x526b8] = 3

EsoDoom.AotBlocks[0x526c4] = function(S)
        -- 0x000526c4 LHU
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
        -- 0x000526c8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x000526cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x526d8 else S.pc = 0x526d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x526c4] = 3

EsoDoom.AotBlocks[0x526d0] = function(S)
        -- 0x000526d0 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000526d4 JAL
        S.R1 = 0x526d8
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x526d0] = 2

EsoDoom.AotBlocks[0x526d8] = function(S)
        -- 0x000526d8 ADD
        S.R10 = BitAnd((S.R18 + S.R20), 0xFFFFFFFF)
        -- 0x000526dc SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x000526e0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000526e4 JAL
        S.R1 = 0x526e8
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x526d8] = 4

EsoDoom.AotBlocks[0x526e8] = function(S)
        -- 0x000526e8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000526ec LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000526f0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000526f4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000526f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000526fc LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052700 JAL
        S.pc = 0x52580
        return
end
EsoDoom.AotBlockInsnCounts[0x526e8] = 7

EsoDoom.AotBlocks[0x52704] = function(S)
        -- 0x00052704 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052708 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005270c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5271c else S.pc = 0x52710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52704] = 3

EsoDoom.AotBlocks[0x52710] = function(S)
        -- 0x00052710 LHU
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
        -- 0x00052714 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052718 BEQ
        if S.R15 == S.R0 then S.pc = 0x5275c else S.pc = 0x5271c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52710] = 3

EsoDoom.AotBlocks[0x5271c] = function(S)
        -- 0x0005271c ADD
        S.R10 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x00052720 SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x00052724 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00052728 JAL
        S.R1 = 0x5272c
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x5271c] = 4

EsoDoom.AotBlocks[0x5272c] = function(S)
        -- 0x0005272c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052730 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052734 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052738 JAL
        S.pc = 0x52580
        return
end
EsoDoom.AotBlockInsnCounts[0x5272c] = 4

EsoDoom.AotBlocks[0x5273c] = function(S)
        -- 0x0005273c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00052740 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052744 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00052748 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005274c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052750 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052754 ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052758 JAL
        S.pc = 0x52564
        return
end
EsoDoom.AotBlockInsnCounts[0x5273c] = 8

EsoDoom.AotBlocks[0x52748] = function(S)
        -- 0x00052748 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x0005274c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052750 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052754 ADDI
        S.R20 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00052758 JAL
        S.pc = 0x52564
        return
end
EsoDoom.AotBlockInsnCounts[0x52748] = 5

EsoDoom.AotBlocks[0x5275c] = function(S)
        -- 0x0005275c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052760 JAL
        S.R1 = 0x52764
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5275c] = 2

EsoDoom.AotBlocks[0x52764] = function(S)
        -- 0x00052764 JAL
        S.pc = 0x5271c
        return
end
EsoDoom.AotBlockInsnCounts[0x52764] = 1

EsoDoom.AotBlocks[0x52768] = function(S)
        -- 0x00052768 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005276c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052770 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00052774 JAL
        S.pc = 0x52668
        return
end
EsoDoom.AotBlockInsnCounts[0x52768] = 4

EsoDoom.AotBlocks[0x52778] = function(S)
        -- 0x00052778 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005277c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052780 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052784 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052788 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005278c ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00052790 JAL
        S.pc = 0x5242c
        return
end
EsoDoom.AotBlockInsnCounts[0x52778] = 7

EsoDoom.AotBlocks[0x52794] = function(S)
        -- 0x00052794 JAL
        S.pc = 0x537b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52794] = 1

EsoDoom.AotBlocks[0x52798] = function(S)
        -- 0x00052798 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005279c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000527a0 JAL
        S.pc = 0x53cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x52798] = 3

EsoDoom.AotBlocks[0x527a4] = function(S)
        -- 0x000527a4 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x000527a8 BEQ
        if S.R15 == S.R0 then S.pc = 0x529e0 else S.pc = 0x527ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x527a4] = 2

EsoDoom.AotBlocks[0x527ac] = function(S)
        -- 0x000527ac LH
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
          S.R13 = h end
        -- 0x000527b0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000527b4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x000527b8 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x000527bc SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000527c0 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x000527c4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x000527c8 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000527cc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000527d0 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000527d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5287c else S.pc = 0x527d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x527ac] = 11

EsoDoom.AotBlocks[0x527d8] = function(S)
        -- 0x000527d8 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x000527dc BEQ
        if S.R15 == S.R0 then S.pc = 0x5287c else S.pc = 0x527e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x527d8] = 2

EsoDoom.AotBlocks[0x527e0] = function(S)
        -- 0x000527e0 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000527e4 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000527e8 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000527ec SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000527f0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x000527f4 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x000527f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x528ac else S.pc = 0x527fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x527e0] = 7

EsoDoom.AotBlocks[0x527fc] = function(S)
        -- 0x000527fc LUI
        S.R22 = 0x80000000
        -- 0x00052800 ADDI
        S.R22 = BitAnd((S.R22 + (-1024)), 0xFFFFFFFF)
        -- 0x00052804 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052808 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005280c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052810 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052814 BEQ
        if S.R18 == S.R0 then S.pc = 0x529d0 else S.pc = 0x52818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x527fc] = 7

EsoDoom.AotBlocks[0x5280c] = function(S)
        -- 0x0005280c ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052810 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052814 BEQ
        if S.R18 == S.R0 then S.pc = 0x529d0 else S.pc = 0x52818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5280c] = 3

EsoDoom.AotBlocks[0x52818] = function(S)
        -- 0x00052818 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005281c BGEU
        if S.R22 >= S.R18 then S.pc = 0x52828 else S.pc = 0x52820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52818] = 2

EsoDoom.AotBlocks[0x52820] = function(S)
        -- 0x00052820 LUI
        S.R13 = 0x80000000
        -- 0x00052824 ADDI
        S.R13 = BitAnd((S.R13 + (-1024)), 0xFFFFFFFF)
        -- 0x00052828 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x0005282c LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052830 JALR
        do local t = S.R15 + (0); S.R1 = 0x52834; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52820] = 5

EsoDoom.AotBlocks[0x52828] = function(S)
        -- 0x00052828 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x0005282c LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052830 JALR
        do local t = S.R15 + (0); S.R1 = 0x52834; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52828] = 3

EsoDoom.AotBlocks[0x52850] = function(S)
        -- 0x00052850 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052854 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052858 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005285c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052860 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052864 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052868 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005286c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052870 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052874 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052878 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52850] = 11

EsoDoom.AotBlocks[0x52864] = function(S)
        -- 0x00052864 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052868 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005286c LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052870 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052874 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052878 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52864] = 6

EsoDoom.AotBlocks[0x5287c] = function(S)
        -- 0x0005287c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052880 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052884 JAL
        S.R1 = 0x52888
        S.pc = 0x53654
        return
end
EsoDoom.AotBlockInsnCounts[0x5287c] = 3

EsoDoom.AotBlocks[0x52888] = function(S)
        -- 0x00052888 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52af4 else S.pc = 0x5288c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52888] = 1

EsoDoom.AotBlocks[0x5288c] = function(S)
        -- 0x0005288c LH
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
          S.R13 = h end
        -- 0x00052890 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00052894 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00052898 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005289c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x000528a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x2)
        -- 0x000528a4 LW
        S.R9 = S.mem[(S.R20 + (0))] or 0
        -- 0x000528a8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x527fc else S.pc = 0x528ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5288c] = 8

EsoDoom.AotBlocks[0x528ac] = function(S)
        -- 0x000528ac SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x000528b0 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x000528b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x000528b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x529e8 else S.pc = 0x528bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x528ac] = 4

EsoDoom.AotBlocks[0x528bc] = function(S)
        -- 0x000528bc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000528c0 LUI
        S.R14 = 0x80000000
        -- 0x000528c4 ADDI
        S.R24 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000528c8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000528cc ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000528d0 BEQ
        if S.R19 == S.R0 then S.pc = 0x529c0 else S.pc = 0x528d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528bc] = 6

EsoDoom.AotBlocks[0x528d0] = function(S)
        -- 0x000528d0 BEQ
        if S.R19 == S.R0 then S.pc = 0x529c0 else S.pc = 0x528d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528d0] = 1

EsoDoom.AotBlocks[0x528d4] = function(S)
        -- 0x000528d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x000528d8 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x000528dc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000528e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x52afc else S.pc = 0x528e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528d4] = 4

EsoDoom.AotBlocks[0x528e4] = function(S)
        -- 0x000528e4 ADDI
        S.R23 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000528e8 BLTU
        if S.R19 < S.R18 then S.pc = 0x52bac else S.pc = 0x528ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x528e4] = 2

EsoDoom.AotBlocks[0x528ec] = function(S)
        -- 0x000528ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x480)
        -- 0x000528f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x52988 else S.pc = 0x528f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528ec] = 2

EsoDoom.AotBlocks[0x528f4] = function(S)
        -- 0x000528f4 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x000528f8 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x000528fc SLLI
        S.R14 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00052900 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00052904 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00052908 SUB
        S.R23 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0005290c ADD
        S.R18 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00052910 ADDI
        S.R15 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x00052914 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x00052918 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0005291c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052920 BGEU
        if S.R18 >= S.R15 then S.pc = 0x5292c else S.pc = 0x52924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x528f4] = 12

EsoDoom.AotBlocks[0x52924] = function(S)
        -- 0x00052924 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052928 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005292c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x400)
        -- 0x00052930 BEQ
        if S.R13 == S.R0 then S.pc = 0x52bf8 else S.pc = 0x52934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52924] = 4

EsoDoom.AotBlocks[0x5292c] = function(S)
        -- 0x0005292c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x400)
        -- 0x00052930 BEQ
        if S.R13 == S.R0 then S.pc = 0x52bf8 else S.pc = 0x52934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5292c] = 2

EsoDoom.AotBlocks[0x52934] = function(S)
        -- 0x00052934 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052938 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005293c JAL
        S.R1 = 0x52940
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x52934] = 3

EsoDoom.AotBlocks[0x52940] = function(S)
        -- 0x00052940 BEQ
        if S.R10 == S.R0 then S.pc = 0x52c50 else S.pc = 0x52944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52940] = 1

EsoDoom.AotBlocks[0x52944] = function(S)
        -- 0x00052944 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052948 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005294c SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052950 JAL
        S.R1 = 0x52954
        S.pc = 0x548d4
        return
end
EsoDoom.AotBlockInsnCounts[0x52944] = 4

EsoDoom.AotBlocks[0x52954] = function(S)
        -- 0x00052954 LHU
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
        -- 0x00052958 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005295c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffb7f)
        -- 0x00052960 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x00052964 SH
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
        -- 0x00052968 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x0005296c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052970 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052974 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052978 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x0005297c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052980 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052984 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052988 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005298c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052990 JAL
        S.R1 = 0x52994
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52954] = 16

EsoDoom.AotBlocks[0x52964] = function(S)
        -- 0x00052964 SH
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
        -- 0x00052968 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x0005296c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052970 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052974 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052978 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x0005297c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052980 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052984 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052988 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005298c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052990 JAL
        S.R1 = 0x52994
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52964] = 12

EsoDoom.AotBlocks[0x52968] = function(S)
        -- 0x00052968 SUB
        S.R15 = BitAnd((S.R18 - S.R23), 0xFFFFFFFF)
        -- 0x0005296c ADD
        S.R10 = BitAnd((S.R14 + S.R23), 0xFFFFFFFF)
        -- 0x00052970 SW
        S.mem[(S.R8 + (20))] = S.R18
        -- 0x00052974 SW
        S.mem[(S.R8 + (16))] = S.R14
        -- 0x00052978 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x0005297c SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00052980 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052984 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052988 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005298c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052990 JAL
        S.R1 = 0x52994
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52968] = 11

EsoDoom.AotBlocks[0x52988] = function(S)
        -- 0x00052988 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005298c ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052990 JAL
        S.R1 = 0x52994
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52988] = 3

EsoDoom.AotBlocks[0x52994] = function(S)
        -- 0x00052994 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052998 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005299c SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x000529a0 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x000529a4 LW
        S.R14 = S.mem[(S.R20 + (8))] or 0
        -- 0x000529a8 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x000529ac SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000529b0 SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x000529b4 SW
        S.mem[(S.R20 + (8))] = S.R14
        -- 0x000529b8 BEQ
        if S.R14 == S.R0 then S.pc = 0x52c3c else S.pc = 0x529bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52994] = 10

EsoDoom.AotBlocks[0x529bc] = function(S)
        -- 0x000529bc LH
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
          S.R13 = h end
        -- 0x000529c0 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x000529c4 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x000529c8 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x000529cc JAL
        S.pc = 0x528d0
        return
end
EsoDoom.AotBlockInsnCounts[0x529bc] = 5

EsoDoom.AotBlocks[0x529c0] = function(S)
        -- 0x000529c0 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x000529c4 LW
        S.R19 = S.mem[(S.R9 + (4))] or 0
        -- 0x000529c8 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x000529cc JAL
        S.pc = 0x528d0
        return
end
EsoDoom.AotBlockInsnCounts[0x529c0] = 4

EsoDoom.AotBlocks[0x529d0] = function(S)
        -- 0x000529d0 LW
        S.R19 = S.mem[(S.R9 + (0))] or 0
        -- 0x000529d4 LW
        S.R18 = S.mem[(S.R9 + (4))] or 0
        -- 0x000529d8 ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x000529dc JAL
        S.pc = 0x5280c
        return
end
EsoDoom.AotBlockInsnCounts[0x529d0] = 4

EsoDoom.AotBlocks[0x529e0] = function(S)
        -- 0x000529e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000529e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529e0] = 2

EsoDoom.AotBlocks[0x529e8] = function(S)
        -- 0x000529e8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000529ec ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000529f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000529f4 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000529f8 BEQ
        if S.R22 == S.R0 then S.pc = 0x52a74 else S.pc = 0x529fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x529e8] = 5

EsoDoom.AotBlocks[0x529fc] = function(S)
        -- 0x000529fc BEQ
        if S.R10 == S.R0 then S.pc = 0x52a88 else S.pc = 0x52a00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x529fc] = 1

EsoDoom.AotBlocks[0x52a00] = function(S)
        -- 0x00052a00 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00052a04 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a08 BGEU
        if S.R15 >= S.R22 then S.pc = 0x52a10 else S.pc = 0x52a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a00] = 3

EsoDoom.AotBlocks[0x52a04] = function(S)
        -- 0x00052a04 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a08 BGEU
        if S.R15 >= S.R22 then S.pc = 0x52a10 else S.pc = 0x52a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a04] = 2

EsoDoom.AotBlocks[0x52a0c] = function(S)
        -- 0x00052a0c ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052a10 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052a14 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052a18 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052a1c LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052a20 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00052a24 BGEU
        if S.R15 >= S.R10 then S.pc = 0x52a2c else S.pc = 0x52a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a0c] = 7

EsoDoom.AotBlocks[0x52a10] = function(S)
        -- 0x00052a10 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052a14 LW
        S.R18 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052a18 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052a1c LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052a20 ADD
        S.R18 = BitAnd((S.R13 + S.R18), 0xFFFFFFFF)
        -- 0x00052a24 BGEU
        if S.R15 >= S.R10 then S.pc = 0x52a2c else S.pc = 0x52a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a10] = 6

EsoDoom.AotBlocks[0x52a28] = function(S)
        -- 0x00052a28 BLT
        do local a = S.R18; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52aa8 else S.pc = 0x52a2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a28] = 1

EsoDoom.AotBlocks[0x52a2c] = function(S)
        -- 0x00052a2c BLT
        do local a = S.R19; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52bcc else S.pc = 0x52a30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a2c] = 1

EsoDoom.AotBlocks[0x52a30] = function(S)
        -- 0x00052a30 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00052a34 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052a38 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052a3c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052a40 JALR
        do local t = S.R15 + (0); S.R1 = 0x52a44; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a30] = 5

EsoDoom.AotBlocks[0x52a4c] = function(S)
        -- 0x00052a4c SUB
        S.R23 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00052a50 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052a54 BEQ
        if S.R23 == S.R0 then S.pc = 0x52bb8 else S.pc = 0x52a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a4c] = 3

EsoDoom.AotBlocks[0x52a58] = function(S)
        -- 0x00052a58 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052a5c SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x00052a60 SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00052a64 BEQ
        if S.R15 == S.R0 then S.pc = 0x52c3c else S.pc = 0x52a68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a58] = 4

EsoDoom.AotBlocks[0x52a68] = function(S)
        -- 0x00052a68 SUB
        S.R22 = BitAnd((S.R22 - S.R18), 0xFFFFFFFF)
        -- 0x00052a6c ADD
        S.R24 = BitAnd((S.R24 + S.R18), 0xFFFFFFFF)
        -- 0x00052a70 BNE
        if S.R22 ~= S.R0 then S.pc = 0x529fc else S.pc = 0x52a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a68] = 3

EsoDoom.AotBlocks[0x52a74] = function(S)
        -- 0x00052a74 LW
        S.R22 = S.mem[(S.R9 + (4))] or 0
        -- 0x00052a78 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052a7c ADDI
        S.R9 = BitAnd((S.R9 + (8)), 0xFFFFFFFF)
        -- 0x00052a80 BEQ
        if S.R22 == S.R0 then S.pc = 0x52a74 else S.pc = 0x52a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a74] = 4

EsoDoom.AotBlocks[0x52a84] = function(S)
        -- 0x00052a84 LW
        S.R24 = S.mem[(S.R15 + (0))] or 0
        -- 0x00052a88 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a8c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00052a90 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052a94 JAL
        S.R1 = 0x52a98
        S.pc = 0x53e80
        return
end
EsoDoom.AotBlockInsnCounts[0x52a84] = 5

EsoDoom.AotBlocks[0x52a88] = function(S)
        -- 0x00052a88 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052a8c ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00052a90 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052a94 JAL
        S.R1 = 0x52a98
        S.pc = 0x53e80
        return
end
EsoDoom.AotBlockInsnCounts[0x52a88] = 4

EsoDoom.AotBlocks[0x52a98] = function(S)
        -- 0x00052a98 BEQ
        if S.R10 == S.R0 then S.pc = 0x52c30 else S.pc = 0x52a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52a98] = 1

EsoDoom.AotBlocks[0x52a9c] = function(S)
        -- 0x00052a9c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00052aa0 SUB
        S.R23 = BitAnd((S.R10 - S.R24), 0xFFFFFFFF)
        -- 0x00052aa4 JAL
        S.pc = 0x52a00
        return
end
EsoDoom.AotBlockInsnCounts[0x52a9c] = 3

EsoDoom.AotBlocks[0x52aa8] = function(S)
        -- 0x00052aa8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052aac ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052ab0 JAL
        S.R1 = 0x52ab4
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52aa8] = 3

EsoDoom.AotBlocks[0x52ab4] = function(S)
        -- 0x00052ab4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052ab8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052abc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052ac0 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00052ac4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052ac8 JAL
        S.R1 = 0x52acc
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x52ab4] = 6

EsoDoom.AotBlocks[0x52acc] = function(S)
        -- 0x00052acc BEQ
        if S.R10 == S.R0 then S.pc = 0x52a4c else S.pc = 0x52ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52acc] = 1

EsoDoom.AotBlocks[0x52ad0] = function(S)
        -- 0x00052ad0 LH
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
        -- 0x00052ad4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052ad8 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052adc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052ae0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052ae4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052ae8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052aec ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00052af0 SH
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
        -- 0x00052af4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052af8 JAL
        S.pc = 0x52864
        return
end
EsoDoom.AotBlockInsnCounts[0x52ad0] = 11

EsoDoom.AotBlocks[0x52adc] = function(S)
        -- 0x00052adc LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00052ae0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00052ae4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052ae8 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052aec ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00052af0 SH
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
        -- 0x00052af4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052af8 JAL
        S.pc = 0x52864
        return
end
EsoDoom.AotBlockInsnCounts[0x52adc] = 8

EsoDoom.AotBlocks[0x52af4] = function(S)
        -- 0x00052af4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052af8 JAL
        S.pc = 0x52864
        return
end
EsoDoom.AotBlockInsnCounts[0x52af4] = 2

EsoDoom.AotBlocks[0x52afc] = function(S)
        -- 0x00052afc LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052b00 BLTU
        if S.R14 < S.R15 then S.pc = 0x52b64 else S.pc = 0x52b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52afc] = 2

EsoDoom.AotBlocks[0x52b04] = function(S)
        -- 0x00052b04 LW
        S.R11 = S.mem[(S.R8 + (20))] or 0
        -- 0x00052b08 BLTU
        if S.R19 < S.R11 then S.pc = 0x52b64 else S.pc = 0x52b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b04] = 2

EsoDoom.AotBlocks[0x52b0c] = function(S)
        -- 0x00052b0c ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052b10 BGEU
        if S.R24 >= S.R19 then S.pc = 0x52b18 else S.pc = 0x52b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b0c] = 2

EsoDoom.AotBlocks[0x52b14] = function(S)
        -- 0x00052b14 ADDI
        S.R18 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052b18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052b1c JAL
        S.R1 = 0x52b20
        S.pc = 0x63414
        return
end
EsoDoom.AotBlockInsnCounts[0x52b14] = 3

EsoDoom.AotBlocks[0x52b18] = function(S)
        -- 0x00052b18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052b1c JAL
        S.R1 = 0x52b20
        S.pc = 0x63414
        return
end
EsoDoom.AotBlockInsnCounts[0x52b18] = 2

EsoDoom.AotBlocks[0x52b20] = function(S)
        -- 0x00052b20 LW
        S.R15 = S.mem[(S.R8 + (36))] or 0
        -- 0x00052b24 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00052b28 SUB
        S.R13 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00052b2c ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b30 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052b34 JALR
        do local t = S.R15 + (0); S.R1 = 0x52b38; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b20] = 6

EsoDoom.AotBlocks[0x52b40] = function(S)
        -- 0x00052b40 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x00052b44 SUB
        S.R19 = BitAnd((S.R19 - S.R18), 0xFFFFFFFF)
        -- 0x00052b48 SUB
        S.R15 = BitAnd((S.R15 - S.R18), 0xFFFFFFFF)
        -- 0x00052b4c SW
        S.mem[(S.R20 + (8))] = S.R15
        -- 0x00052b50 BEQ
        if S.R15 == S.R0 then S.pc = 0x52c3c else S.pc = 0x52b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b40] = 5

EsoDoom.AotBlocks[0x52b54] = function(S)
        -- 0x00052b54 LH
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
          S.R13 = h end
        -- 0x00052b58 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052b5c ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00052b60 JAL
        S.pc = 0x528d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b54] = 4

EsoDoom.AotBlocks[0x52b64] = function(S)
        -- 0x00052b64 BGEU
        if S.R19 >= S.R18 then S.pc = 0x52b6c else S.pc = 0x52b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b64] = 1

EsoDoom.AotBlocks[0x52b68] = function(S)
        -- 0x00052b68 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052b6c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052b70 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052b74 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b78 JAL
        S.R1 = 0x52b7c
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b68] = 5

EsoDoom.AotBlocks[0x52b6c] = function(S)
        -- 0x00052b6c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052b70 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052b74 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052b78 JAL
        S.R1 = 0x52b7c
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b6c] = 4

EsoDoom.AotBlocks[0x52b7c] = function(S)
        -- 0x00052b7c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052b80 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052b84 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00052b88 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x00052b8c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052b90 SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052b94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x52b40 else S.pc = 0x52b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52b7c] = 7

EsoDoom.AotBlocks[0x52b98] = function(S)
        -- 0x00052b98 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052b9c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052ba0 JAL
        S.R1 = 0x52ba4
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x52b98] = 3

EsoDoom.AotBlocks[0x52ba4] = function(S)
        -- 0x00052ba4 BEQ
        if S.R10 == S.R0 then S.pc = 0x52b40 else S.pc = 0x52ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ba4] = 1

EsoDoom.AotBlocks[0x52ba8] = function(S)
        -- 0x00052ba8 JAL
        S.pc = 0x52ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x52ba8] = 1

EsoDoom.AotBlocks[0x52bac] = function(S)
        -- 0x00052bac ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052bb0 ADDI
        S.R23 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052bb4 JAL
        S.pc = 0x52988
        return
end
EsoDoom.AotBlockInsnCounts[0x52bac] = 3

EsoDoom.AotBlocks[0x52bb8] = function(S)
        -- 0x00052bb8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052bbc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052bc0 JAL
        S.R1 = 0x52bc4
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x52bb8] = 3

EsoDoom.AotBlocks[0x52bc4] = function(S)
        -- 0x00052bc4 BEQ
        if S.R10 == S.R0 then S.pc = 0x52a58 else S.pc = 0x52bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52bc4] = 1

EsoDoom.AotBlocks[0x52bc8] = function(S)
        -- 0x00052bc8 JAL
        S.pc = 0x52ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x52bc8] = 1

EsoDoom.AotBlocks[0x52bcc] = function(S)
        -- 0x00052bcc ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052bd0 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00052bd4 JAL
        S.R1 = 0x52bd8
        S.pc = 0x546d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52bcc] = 3

EsoDoom.AotBlocks[0x52bd8] = function(S)
        -- 0x00052bd8 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00052bdc LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00052be0 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052be4 SUB
        S.R14 = BitAnd((S.R14 - S.R19), 0xFFFFFFFF)
        -- 0x00052be8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00052bec SW
        S.mem[(S.R8 + (8))] = S.R14
        -- 0x00052bf0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00052bf4 JAL
        S.pc = 0x52a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x52bd8] = 8

EsoDoom.AotBlocks[0x52bf8] = function(S)
        -- 0x00052bf8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052bfc JAL
        S.R1 = 0x52c00
        S.pc = 0x4c4dc
        return
end
EsoDoom.AotBlockInsnCounts[0x52bf8] = 2

EsoDoom.AotBlocks[0x52c00] = function(S)
        -- 0x00052c00 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052c04 BNE
        if S.R10 ~= S.R0 then S.pc = 0x52968 else S.pc = 0x52c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c00] = 2

EsoDoom.AotBlocks[0x52c08] = function(S)
        -- 0x00052c08 LW
        S.R11 = S.mem[(S.R8 + (16))] or 0
        -- 0x00052c0c ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00052c10 JAL
        S.R1 = 0x52c14
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x52c08] = 3

EsoDoom.AotBlocks[0x52c14] = function(S)
        -- 0x00052c14 LHU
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
        -- 0x00052c18 ADDI
        S.R14 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052c1c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052c20 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052c24 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x00052c28 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffff7f)
        -- 0x00052c2c JAL
        S.pc = 0x52adc
        return
end
EsoDoom.AotBlockInsnCounts[0x52c14] = 7

EsoDoom.AotBlocks[0x52c30] = function(S)
        -- 0x00052c30 ADDI
        S.R15 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00052c34 ADDI
        S.R23 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052c38 JAL
        S.pc = 0x52a04
        return
end
EsoDoom.AotBlockInsnCounts[0x52c30] = 3

EsoDoom.AotBlocks[0x52c3c] = function(S)
        -- 0x00052c3c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052c40 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052c44 JAL
        S.pc = 0x52850
        return
end
EsoDoom.AotBlockInsnCounts[0x52c3c] = 3

EsoDoom.AotBlocks[0x52c50] = function(S)
        -- 0x00052c50 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00052c54 SW
        S.mem[(S.R21 + (0))] = S.R15
        -- 0x00052c58 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052c5c LH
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
        -- 0x00052c60 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052c64 JAL
        S.pc = 0x52adc
        return
end
EsoDoom.AotBlockInsnCounts[0x52c50] = 6

EsoDoom.AotBlocks[0x52c68] = function(S)
        -- 0x00052c68 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00052c6c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00052c70 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00052c74 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00052c78 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00052c7c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00052c80 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00052c84 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00052c88 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00052c8c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00052c90 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052c94 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052c98 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052c9c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052ca0 ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052ca4 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00052ca8 LW
        S.R9 = S.mem[(S.R21 + (4))] or 0
        -- 0x00052cac ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052cb0 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52ce4 else S.pc = 0x52cb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52c68] = 19

EsoDoom.AotBlocks[0x52ca8] = function(S)
        -- 0x00052ca8 LW
        S.R9 = S.mem[(S.R21 + (4))] or 0
        -- 0x00052cac ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052cb0 BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52ce4 else S.pc = 0x52cb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ca8] = 3

EsoDoom.AotBlocks[0x52cb4] = function(S)
        -- 0x00052cb4 LW
        S.R8 = S.mem[(S.R21 + (8))] or 0
        -- 0x00052cb8 LHU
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
        -- 0x00052cbc BGEU
        if S.R19 >= S.R15 then S.pc = 0x52cd8 else S.pc = 0x52cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cb4] = 3

EsoDoom.AotBlocks[0x52cb8] = function(S)
        -- 0x00052cb8 LHU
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
        -- 0x00052cbc BGEU
        if S.R19 >= S.R15 then S.pc = 0x52cd8 else S.pc = 0x52cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cb8] = 2

EsoDoom.AotBlocks[0x52cc0] = function(S)
        -- 0x00052cc0 LH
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
        -- 0x00052cc4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052cc8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00052ccc BEQ
        if S.R15 == S.R18 then S.pc = 0x52cd8 else S.pc = 0x52cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cc0] = 4

EsoDoom.AotBlocks[0x52cd0] = function(S)
        -- 0x00052cd0 JALR
        do local t = S.R23 + (0); S.R1 = 0x52cd4; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cd0] = 1

EsoDoom.AotBlocks[0x52cd8] = function(S)
        -- 0x00052cd8 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x00052cdc ADDI
        S.R8 = BitAnd((S.R8 + (104)), 0xFFFFFFFF)
        -- 0x00052ce0 BNE
        if S.R9 ~= S.R18 then S.pc = 0x52cb8 else S.pc = 0x52ce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cd8] = 3

EsoDoom.AotBlocks[0x52ce4] = function(S)
        -- 0x00052ce4 LW
        S.R21 = S.mem[(S.R21 + (0))] or 0
        -- 0x00052ce8 BNE
        if S.R21 ~= S.R0 then S.pc = 0x52ca8 else S.pc = 0x52cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ce4] = 2

EsoDoom.AotBlocks[0x52cec] = function(S)
        -- 0x00052cec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052cf0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00052cf4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00052cf8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00052cfc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052d00 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00052d04 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00052d08 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052d0c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00052d10 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00052d14 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00052d18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52cec] = 12

EsoDoom.AotBlocks[0x52d1c] = function(S)
        -- 0x00052d1c ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00052d20 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00052d24 SW
        S.mem[(S.R2 + (28))] = S.R11
        -- 0x00052d28 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052d2c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052d30 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052d34 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00052d38 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00052d3c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00052d40 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00052d44 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052d48 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00052d4c ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052d50 JAL
        S.R1 = 0x52d54
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x52d1c] = 14

EsoDoom.AotBlocks[0x52d54] = function(S)
        -- 0x00052d54 ADDI
        S.R14 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00052d58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052d5c SW
        S.mem[(S.R2 + (32))] = S.R10
        -- 0x00052d60 SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00052d64 SW
        S.mem[(S.R2 + (36))] = S.R14
        -- 0x00052d68 SW
        S.mem[(S.R2 + (40))] = S.R15
        -- 0x00052d6c ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052d70 BEQ
        if S.R9 == S.R0 then S.pc = 0x52d7c else S.pc = 0x52d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d54] = 8

EsoDoom.AotBlocks[0x52d74] = function(S)
        -- 0x00052d74 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x00052d78 BEQ
        if S.R15 == S.R0 then S.pc = 0x52ee0 else S.pc = 0x52d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d74] = 2

EsoDoom.AotBlocks[0x52d7c] = function(S)
        -- 0x00052d7c LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052d80 LH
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
          S.R14 = h end
        -- 0x00052d84 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052d88 BEQ
        if S.R12 == S.R0 then S.pc = 0x52dec else S.pc = 0x52d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d7c] = 4

EsoDoom.AotBlocks[0x52d8c] = function(S)
        -- 0x00052d8c SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052d90 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52e74 else S.pc = 0x52d94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d8c] = 2

EsoDoom.AotBlocks[0x52d94] = function(S)
        -- 0x00052d94 LUI
        S.R12 = 0xffffe000
        -- 0x00052d98 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00052d9c LUI
        S.R11 = 0x2000
        -- 0x00052da0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R12)
        -- 0x00052da4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00052da8 SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00052dac SH
        do local a = S.R8 + (12)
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
        -- 0x00052db0 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052db4 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52e04 else S.pc = 0x52db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52d94] = 9

EsoDoom.AotBlocks[0x52db0] = function(S)
        -- 0x00052db0 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052db4 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52e04 else S.pc = 0x52db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52db0] = 2

EsoDoom.AotBlocks[0x52db8] = function(S)
        -- 0x00052db8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052dbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x52dcc else S.pc = 0x52dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52db8] = 2

EsoDoom.AotBlocks[0x52dc0] = function(S)
        -- 0x00052dc0 LHU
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
        -- 0x00052dc4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052dc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x52ea4 else S.pc = 0x52dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x52dc0] = 3

EsoDoom.AotBlocks[0x52dcc] = function(S)
        -- 0x00052dcc LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052dd0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052dd4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052dd8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052ddc LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052de0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00052de4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052de8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52dcc] = 8

EsoDoom.AotBlocks[0x52dec] = function(S)
        -- 0x00052dec ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00052df0 BEQ
        if S.R12 == S.R0 then S.pc = 0x52e80 else S.pc = 0x52df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52dec] = 2

EsoDoom.AotBlocks[0x52df4] = function(S)
        -- 0x00052df4 SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052df8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52d94 else S.pc = 0x52dfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52df4] = 2

EsoDoom.AotBlocks[0x52dfc] = function(S)
        -- 0x00052dfc SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052e00 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52dc0 else S.pc = 0x52e04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52dfc] = 2

EsoDoom.AotBlocks[0x52e04] = function(S)
        -- 0x00052e04 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052e08 ADDI
        S.R12 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00052e0c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00052e10 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052e14 JAL
        S.R1 = 0x52e18
        S.pc = 0x527a4
        return
end
EsoDoom.AotBlockInsnCounts[0x52e04] = 5

EsoDoom.AotBlocks[0x52e18] = function(S)
        -- 0x00052e18 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052e1c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052e20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052e24 BEQ
        if S.R10 == S.R0 then S.pc = 0x52eb0 else S.pc = 0x52e28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e18] = 4

EsoDoom.AotBlocks[0x52e28] = function(S)
        -- 0x00052e28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52e48 else S.pc = 0x52e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e28] = 1

EsoDoom.AotBlocks[0x52e2c] = function(S)
        -- 0x00052e2c LHU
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
        -- 0x00052e30 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052e34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52e48 else S.pc = 0x52e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e2c] = 3

EsoDoom.AotBlocks[0x52e38] = function(S)
        -- 0x00052e38 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052e3c SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052e40 JAL
        S.R1 = 0x52e44
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52e38] = 3

EsoDoom.AotBlocks[0x52e44] = function(S)
        -- 0x00052e44 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052e48 LW
        S.R10 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052e4c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052e50 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00052e54 JAL
        S.R1 = 0x52e58
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x52e44] = 5

EsoDoom.AotBlocks[0x52e48] = function(S)
        -- 0x00052e48 LW
        S.R10 = S.mem[(S.R2 + (44))] or 0
        -- 0x00052e4c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00052e50 SUB
        S.R10 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00052e54 JAL
        S.R1 = 0x52e58
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x52e48] = 4

EsoDoom.AotBlocks[0x52e58] = function(S)
        -- 0x00052e58 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052e5c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052e60 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052e64 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052e68 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052e6c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052e70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e58] = 7

EsoDoom.AotBlocks[0x52e74] = function(S)
        -- 0x00052e74 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00052e78 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52dcc else S.pc = 0x52e7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e74] = 2

EsoDoom.AotBlocks[0x52e7c] = function(S)
        -- 0x00052e7c JAL
        S.pc = 0x52e04
        return
end
EsoDoom.AotBlockInsnCounts[0x52e7c] = 1

EsoDoom.AotBlocks[0x52e80] = function(S)
        -- 0x00052e80 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052e84 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052e88 JAL
        S.R1 = 0x52e8c
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x52e80] = 3

EsoDoom.AotBlocks[0x52e8c] = function(S)
        -- 0x00052e8c LH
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
          S.R14 = h end
        -- 0x00052e90 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052e94 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052e98 SLLI
        S.R12 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052e9c BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x52db0 else S.pc = 0x52ea0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52e8c] = 5

EsoDoom.AotBlocks[0x52ea0] = function(S)
        -- 0x00052ea0 JAL
        S.pc = 0x52d94
        return
end
EsoDoom.AotBlockInsnCounts[0x52ea0] = 1

EsoDoom.AotBlocks[0x52ea4] = function(S)
        -- 0x00052ea4 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052ea8 JAL
        S.R1 = 0x52eac
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52ea4] = 2

EsoDoom.AotBlocks[0x52eac] = function(S)
        -- 0x00052eac JAL
        S.pc = 0x52dcc
        return
end
EsoDoom.AotBlockInsnCounts[0x52eac] = 1

EsoDoom.AotBlocks[0x52eb0] = function(S)
        -- 0x00052eb0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x52ec0 else S.pc = 0x52eb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52eb0] = 1

EsoDoom.AotBlocks[0x52eb4] = function(S)
        -- 0x00052eb4 LHU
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
        -- 0x00052eb8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00052ebc BEQ
        if S.R15 == S.R0 then S.pc = 0x52ef4 else S.pc = 0x52ec0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52eb4] = 3

EsoDoom.AotBlocks[0x52ec0] = function(S)
        -- 0x00052ec0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052ec4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052ec8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052ecc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052ed0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052ed4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052ed8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052edc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ec0] = 8

EsoDoom.AotBlocks[0x52ec4] = function(S)
        -- 0x00052ec4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00052ec8 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00052ecc LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00052ed0 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00052ed4 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00052ed8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00052edc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ec4] = 7

EsoDoom.AotBlocks[0x52ee0] = function(S)
        -- 0x00052ee0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00052ee4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00052ee8 JAL
        S.R1 = 0x52eec
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x52ee0] = 3

EsoDoom.AotBlocks[0x52eec] = function(S)
        -- 0x00052eec LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00052ef0 JAL
        S.pc = 0x52d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x52eec] = 2

EsoDoom.AotBlocks[0x52ef4] = function(S)
        -- 0x00052ef4 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00052ef8 JAL
        S.R1 = 0x52efc
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x52ef4] = 2

EsoDoom.AotBlocks[0x52efc] = function(S)
        -- 0x00052efc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00052f00 JAL
        S.pc = 0x52ec4
        return
end
EsoDoom.AotBlockInsnCounts[0x52efc] = 2

EsoDoom.AotBlocks[0x52f04] = function(S)
        -- 0x00052f04 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052f08 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052f0c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00052f10 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00052f14 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052f18 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00052f1c JAL
        S.pc = 0x52d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x52f04] = 7

EsoDoom.AotBlocks[0x52f20] = function(S)
        -- 0x00052f20 LW
        S.R6 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052f24 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00052f28 SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x00052f2c SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x00052f30 SW
        S.mem[(S.R2 + (36))] = S.R11
        -- 0x00052f34 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x00052f38 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x00052f3c SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00052f40 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x00052f44 LW
        S.R11 = S.mem[(S.R6 + (8))] or 0
        -- 0x00052f48 ADDI
        S.R13 = BitAnd((S.R2 + (36)), 0xFFFFFFFF)
        -- 0x00052f4c ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052f50 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00052f54 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00052f58 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00052f5c JAL
        S.R1 = 0x52f60
        S.pc = 0x4e530
        return
end
EsoDoom.AotBlockInsnCounts[0x52f20] = 16

EsoDoom.AotBlocks[0x52f60] = function(S)
        -- 0x00052f60 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00052f64 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00052f68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52f60] = 3

EsoDoom.AotBlocks[0x52f6c] = function(S)
        -- 0x00052f6c LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00052f70 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052f74 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00052f78 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00052f7c JAL
        S.pc = 0x5dce4
        return
end
EsoDoom.AotBlockInsnCounts[0x52f6c] = 5

EsoDoom.AotBlocks[0x52f80] = function(S)
        -- 0x00052f80 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00052f84 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00052f88 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00052f8c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052f90 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00052f94 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00052f98 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00052f9c JAL
        S.R1 = 0x52fa0
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x52f80] = 8

EsoDoom.AotBlocks[0x52fa0] = function(S)
        -- 0x00052fa0 LW
        S.R15 = S.mem[(S.R9 + (52))] or 0
        -- 0x00052fa4 ADDI
        S.R16 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00052fa8 AUIPC
        S.R11 = 0x63fa8
        -- 0x00052fac ADDI
        S.R11 = BitAnd((S.R11 + (1076)), 0xFFFFFFFF)
        -- 0x00052fb0 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00052fb4 ADDI
        S.R13 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00052fb8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00052fbc SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x00052fc0 SW
        S.mem[(S.R2 + (20))] = S.R10
        -- 0x00052fc4 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00052fc8 SW
        S.mem[(S.R2 + (24))] = S.R11
        -- 0x00052fcc SW
        S.mem[(S.R2 + (28))] = S.R12
        -- 0x00052fd0 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00052fd4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00052fd8 LW
        S.R8 = S.mem[(S.R9 + (8))] or 0
        -- 0x00052fdc BEQ
        if S.R15 == S.R0 then S.pc = 0x530d4 else S.pc = 0x52fe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52fa0] = 16

EsoDoom.AotBlocks[0x52fe0] = function(S)
        -- 0x00052fe0 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00052fe4 LH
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
          S.R14 = h end
        -- 0x00052fe8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00052fec BEQ
        if S.R13 == S.R0 then S.pc = 0x53068 else S.pc = 0x52ff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x52fe0] = 4

EsoDoom.AotBlocks[0x52ff0] = function(S)
        -- 0x00052ff0 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00052ff4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53088 else S.pc = 0x52ff8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ff0] = 2

EsoDoom.AotBlocks[0x52ff8] = function(S)
        -- 0x00052ff8 LUI
        S.R13 = 0xffffe000
        -- 0x00052ffc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00053000 LUI
        S.R12 = 0x2000
        -- 0x00053004 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00053008 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005300c SW
        S.mem[(S.R8 + (100))] = S.R15
        -- 0x00053010 SH
        do local a = S.R8 + (12)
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
        -- 0x00053014 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00053018 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x530e0 else S.pc = 0x5301c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x52ff8] = 9

EsoDoom.AotBlocks[0x53014] = function(S)
        -- 0x00053014 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x00053018 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x530e0 else S.pc = 0x5301c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53014] = 2

EsoDoom.AotBlocks[0x5301c] = function(S)
        -- 0x0005301c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053020 ADDI
        S.R12 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00053024 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053028 JAL
        S.R1 = 0x5302c
        S.pc = 0x527a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5301c] = 4

EsoDoom.AotBlocks[0x5302c] = function(S)
        -- 0x0005302c SLTU
        S.R14 = (S.R0 < S.R10) and 1 or 0
        -- 0x00053030 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053034 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00053038 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R14, 0xa), 0xFFFFFFFF)
        -- 0x0005303c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053040 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53050 else S.pc = 0x53044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5302c] = 6

EsoDoom.AotBlocks[0x53030] = function(S)
        -- 0x00053030 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053034 SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x00053038 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R14, 0xa), 0xFFFFFFFF)
        -- 0x0005303c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053040 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53050 else S.pc = 0x53044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53030] = 5

EsoDoom.AotBlocks[0x5303c] = function(S)
        -- 0x0005303c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053040 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53050 else S.pc = 0x53044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5303c] = 2

EsoDoom.AotBlocks[0x53044] = function(S)
        -- 0x00053044 LHU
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
        -- 0x00053048 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005304c BEQ
        if S.R15 == S.R0 then S.pc = 0x53098 else S.pc = 0x53050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53044] = 3

EsoDoom.AotBlocks[0x53050] = function(S)
        -- 0x00053050 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00053054 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053058 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005305c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00053060 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00053064 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53050] = 6

EsoDoom.AotBlocks[0x53068] = function(S)
        -- 0x00053068 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x0005306c BEQ
        if S.R13 == S.R0 then S.pc = 0x530b8 else S.pc = 0x53070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53068] = 2

EsoDoom.AotBlocks[0x53070] = function(S)
        -- 0x00053070 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x00053074 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x52ff8 else S.pc = 0x53078 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53070] = 2

EsoDoom.AotBlocks[0x53078] = function(S)
        -- 0x00053078 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005307c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5301c else S.pc = 0x53080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53078] = 2

EsoDoom.AotBlocks[0x53080] = function(S)
        -- 0x00053080 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053084 JAL
        S.pc = 0x53044
        return
end
EsoDoom.AotBlockInsnCounts[0x53080] = 2

EsoDoom.AotBlocks[0x53088] = function(S)
        -- 0x00053088 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005308c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5301c else S.pc = 0x53090 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53088] = 2

EsoDoom.AotBlocks[0x53090] = function(S)
        -- 0x00053090 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053094 JAL
        S.pc = 0x53050
        return
end
EsoDoom.AotBlockInsnCounts[0x53090] = 2

EsoDoom.AotBlocks[0x53098] = function(S)
        -- 0x00053098 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x0005309c JAL
        S.R1 = 0x530a0
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x53098] = 2

EsoDoom.AotBlocks[0x530a0] = function(S)
        -- 0x000530a0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000530a4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000530a8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000530ac LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000530b0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000530b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530a0] = 6

EsoDoom.AotBlocks[0x530b8] = function(S)
        -- 0x000530b8 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x000530bc JAL
        S.R1 = 0x530c0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x530b8] = 2

EsoDoom.AotBlocks[0x530c0] = function(S)
        -- 0x000530c0 LH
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
          S.R14 = h end
        -- 0x000530c4 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x000530c8 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x000530cc BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53014 else S.pc = 0x530d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x530c0] = 4

EsoDoom.AotBlocks[0x530d0] = function(S)
        -- 0x000530d0 JAL
        S.pc = 0x52ff8
        return
end
EsoDoom.AotBlockInsnCounts[0x530d0] = 1

EsoDoom.AotBlocks[0x530d4] = function(S)
        -- 0x000530d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000530d8 JAL
        S.R1 = 0x530dc
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x530d4] = 2

EsoDoom.AotBlocks[0x530dc] = function(S)
        -- 0x000530dc JAL
        S.pc = 0x52fe0
        return
end
EsoDoom.AotBlockInsnCounts[0x530dc] = 1

EsoDoom.AotBlocks[0x530e0] = function(S)
        -- 0x000530e0 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000530e4 JAL
        S.pc = 0x5303c
        return
end
EsoDoom.AotBlockInsnCounts[0x530e0] = 2

EsoDoom.AotBlocks[0x530e8] = function(S)
        -- 0x000530e8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000530ec LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000530f0 JAL
        S.pc = 0x52f80
        return
end
EsoDoom.AotBlockInsnCounts[0x530e8] = 3

EsoDoom.AotBlocks[0x530f4] = function(S)
        -- 0x000530f4 LHU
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
        -- 0x000530f8 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000530fc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053100 BEQ
        if S.R15 == S.R14 then S.pc = 0x5310c else S.pc = 0x53104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x530f4] = 4

EsoDoom.AotBlocks[0x53104] = function(S)
        -- 0x00053104 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053108 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53104] = 2

EsoDoom.AotBlocks[0x5310c] = function(S)
        -- 0x0005310c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053110 JAL
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5310c] = 2

EsoDoom.AotBlocks[0x53114] = function(S)
        -- 0x00053114 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00053118 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005311c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00053120 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053124 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053128 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005312c BEQ
        if S.R10 == S.R0 then S.pc = 0x53138 else S.pc = 0x53130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53114] = 7

EsoDoom.AotBlocks[0x53130] = function(S)
        -- 0x00053130 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x00053134 BEQ
        if S.R15 == S.R0 then S.pc = 0x5326c else S.pc = 0x53138 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53130] = 2

EsoDoom.AotBlocks[0x53138] = function(S)
        -- 0x00053138 LH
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
        -- 0x0005313c SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00053140 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x20)
        -- 0x00053144 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53284 else S.pc = 0x53148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53138] = 4

EsoDoom.AotBlocks[0x53148] = function(S)
        -- 0x00053148 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x4)
        -- 0x0005314c BNE
        if S.R14 ~= S.R0 then S.pc = 0x531b8 else S.pc = 0x53150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53148] = 2

EsoDoom.AotBlocks[0x53150] = function(S)
        -- 0x00053150 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x00053154 BEQ
        if S.R14 == S.R0 then S.pc = 0x5328c else S.pc = 0x53158 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53150] = 2

EsoDoom.AotBlocks[0x53158] = function(S)
        -- 0x00053158 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005315c BNE
        if S.R14 ~= S.R0 then S.pc = 0x53238 else S.pc = 0x53160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53158] = 2

EsoDoom.AotBlocks[0x53160] = function(S)
        -- 0x00053160 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x4), 0xFFFFFFFF)
        -- 0x00053164 SH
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
        -- 0x00053168 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005316c BEQ
        if S.R15 == S.R0 then S.pc = 0x5325c else S.pc = 0x53170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53160] = 4

EsoDoom.AotBlocks[0x53168] = function(S)
        -- 0x00053168 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005316c BEQ
        if S.R15 == S.R0 then S.pc = 0x5325c else S.pc = 0x53170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53168] = 2

EsoDoom.AotBlocks[0x53170] = function(S)
        -- 0x00053170 LH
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
        -- 0x00053174 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00053178 BNE
        if S.R14 ~= S.R0 then S.pc = 0x531ec else S.pc = 0x5317c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53170] = 3

EsoDoom.AotBlocks[0x5317c] = function(S)
        -- 0x0005317c LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053180 LW
        S.R15 = S.mem[(S.R8 + (32))] or 0
        -- 0x00053184 LW
        S.R13 = S.mem[(S.R8 + (20))] or 0
        -- 0x00053188 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x0005318c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053190 SW
        S.mem[(S.R8 + (0))] = S.R12
        -- 0x00053194 JALR
        do local t = S.R15 + (0); S.R1 = 0x53198; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5317c] = 7

EsoDoom.AotBlocks[0x531a0] = function(S)
        -- 0x000531a0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000531a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000531a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000531ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000531b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000531b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531a0] = 6

EsoDoom.AotBlocks[0x531a4] = function(S)
        -- 0x000531a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000531a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000531ac LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000531b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000531b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531a4] = 5

EsoDoom.AotBlocks[0x531b8] = function(S)
        -- 0x000531b8 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x000531bc BEQ
        if S.R11 == S.R0 then S.pc = 0x53168 else S.pc = 0x531c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531b8] = 2

EsoDoom.AotBlocks[0x531c0] = function(S)
        -- 0x000531c0 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x000531c4 BEQ
        if S.R11 == S.R15 then S.pc = 0x531d0 else S.pc = 0x531c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531c0] = 2

EsoDoom.AotBlocks[0x531c8] = function(S)
        -- 0x000531c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000531cc JAL
        S.R1 = 0x531d0
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x531c8] = 2

EsoDoom.AotBlocks[0x531d0] = function(S)
        -- 0x000531d0 LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x000531d4 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x000531d8 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x000531dc BEQ
        if S.R15 == S.R0 then S.pc = 0x53168 else S.pc = 0x531e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x531d0] = 4

EsoDoom.AotBlocks[0x531e0] = function(S)
        -- 0x000531e0 LW
        S.R15 = S.mem[(S.R8 + (56))] or 0
        -- 0x000531e4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000531e8 JAL
        S.pc = 0x531a0
        return
end
EsoDoom.AotBlockInsnCounts[0x531e0] = 3

EsoDoom.AotBlocks[0x531ec] = function(S)
        -- 0x000531ec ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000531f0 SH
        do local a = S.R8 + (12)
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
        -- 0x000531f4 AUIPC
        S.R12 = 0x4911f4
        -- 0x000531f8 ADDI
        S.R12 = BitAnd((S.R12 + (-32)), 0xFFFFFFFF)
        -- 0x000531fc AUIPC
        S.R11 = 0x531fc
        -- 0x00053200 ADDI
        S.R11 = BitAnd((S.R11 + (-264)), 0xFFFFFFFF)
        -- 0x00053204 AUIPC
        S.R10 = 0x491204
        -- 0x00053208 ADDI
        S.R10 = BitAnd((S.R10 + (332)), 0xFFFFFFFF)
        -- 0x0005320c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00053210 JAL
        S.R1 = 0x53214
        S.pc = 0x52c68
        return
end
EsoDoom.AotBlockInsnCounts[0x531ec] = 10

EsoDoom.AotBlocks[0x53214] = function(S)
        -- 0x00053214 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053218 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005321c SH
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
        -- 0x00053220 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x9)
        -- 0x00053224 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5317c else S.pc = 0x53228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53214] = 5

EsoDoom.AotBlocks[0x53228] = function(S)
        -- 0x00053228 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005322c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053230 JAL
        S.R1 = 0x53234
        S.pc = 0x51a64
        return
end
EsoDoom.AotBlockInsnCounts[0x53228] = 3

EsoDoom.AotBlocks[0x53234] = function(S)
        -- 0x00053234 JAL
        S.pc = 0x5317c
        return
end
EsoDoom.AotBlockInsnCounts[0x53234] = 1

EsoDoom.AotBlocks[0x53238] = function(S)
        -- 0x00053238 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005323c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053240 JAL
        S.R1 = 0x53244
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x53238] = 3

EsoDoom.AotBlocks[0x53240] = function(S)
        -- 0x00053240 JAL
        S.R1 = 0x53244
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x53240] = 1

EsoDoom.AotBlocks[0x53244] = function(S)
        -- 0x00053244 BNE
        if S.R10 ~= S.R0 then S.pc = 0x53284 else S.pc = 0x53248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53244] = 1

EsoDoom.AotBlocks[0x53248] = function(S)
        -- 0x00053248 LHU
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
        -- 0x0005324c SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x00053250 SW
        S.mem[(S.R8 + (24))] = S.R0
        -- 0x00053254 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff7)
        -- 0x00053258 JAL
        S.pc = 0x53160
        return
end
EsoDoom.AotBlockInsnCounts[0x53248] = 5

EsoDoom.AotBlocks[0x5325c] = function(S)
        -- 0x0005325c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053260 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053264 JAL
        S.R1 = 0x53268
        S.pc = 0x5db6c
        return
end
EsoDoom.AotBlockInsnCounts[0x5325c] = 3

EsoDoom.AotBlocks[0x53268] = function(S)
        -- 0x00053268 JAL
        S.pc = 0x53170
        return
end
EsoDoom.AotBlockInsnCounts[0x53268] = 1

EsoDoom.AotBlocks[0x5326c] = function(S)
        -- 0x0005326c JAL
        S.R1 = 0x53270
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5326c] = 1

EsoDoom.AotBlocks[0x53270] = function(S)
        -- 0x00053270 JAL
        S.pc = 0x53138
        return
end
EsoDoom.AotBlockInsnCounts[0x53270] = 1

EsoDoom.AotBlocks[0x53280] = function(S)
        -- 0x00053280 SH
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
        -- 0x00053284 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053288 JAL
        S.pc = 0x531a4
        return
end
EsoDoom.AotBlockInsnCounts[0x53280] = 3

EsoDoom.AotBlocks[0x53284] = function(S)
        -- 0x00053284 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053288 JAL
        S.pc = 0x531a4
        return
end
EsoDoom.AotBlockInsnCounts[0x53284] = 2

EsoDoom.AotBlocks[0x5328c] = function(S)
        -- 0x0005328c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00053290 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x40), 0xFFFFFFFF)
        -- 0x00053294 SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00053298 SH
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
        -- 0x0005329c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000532a0 JAL
        S.pc = 0x531a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5328c] = 6

EsoDoom.AotBlocks[0x532b8] = function(S)
        -- 0x000532b8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000532bc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000532c0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000532c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000532c8 JAL
        S.R1 = 0x532cc
        S.pc = 0x54504
        return
end
EsoDoom.AotBlockInsnCounts[0x532b8] = 5

EsoDoom.AotBlocks[0x532cc] = function(S)
        -- 0x000532cc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000532d0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000532d4 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000532d8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000532dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000532e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x532cc] = 6

EsoDoom.AotBlocks[0x532e4] = function(S)
        -- 0x000532e4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000532e8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000532ec ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000532f0 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000532f4 JAL
        S.pc = 0x5446c
        return
end
EsoDoom.AotBlockInsnCounts[0x532e4] = 5

EsoDoom.AotBlocks[0x532f8] = function(S)
        -- 0x000532f8 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x000532fc SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x00053300 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x00053304 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x00053308 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x0005330c SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x00053310 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x00053314 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x00053318 LW
        S.R9 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005331c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x533b4 else S.pc = 0x53320 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x532f8] = 10

EsoDoom.AotBlocks[0x53320] = function(S)
        -- 0x00053320 SLTU
        S.R14 = (S.R0 < S.R11) and 1 or 0
        -- 0x00053324 LUI
        S.R16 = 0xffff0000
        -- 0x00053328 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005332c SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00053330 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x00053334 ADDI
        S.R13 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x00053338 ADDI
        S.R16 = BitAnd((S.R16 + (520)), 0xFFFFFFFF)
        -- 0x0005333c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053340 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00053344 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00053348 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0005334c SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00053350 SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x00053354 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x00053358 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0005335c SW
        S.mem[(S.R2 + (20))] = S.R16
        -- 0x00053360 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00053364 JAL
        S.R1 = 0x53368
        S.pc = 0x588e8
        return
end
EsoDoom.AotBlockInsnCounts[0x53320] = 18

EsoDoom.AotBlocks[0x53368] = function(S)
        -- 0x00053368 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005336c BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x533a4 else S.pc = 0x53370 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53368] = 2

EsoDoom.AotBlocks[0x53370] = function(S)
        -- 0x00053370 BNE
        if S.R8 ~= S.R0 then S.pc = 0x53388 else S.pc = 0x53374 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53370] = 1

EsoDoom.AotBlocks[0x53374] = function(S)
        -- 0x00053374 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053378 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005337c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053380 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053384 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53374] = 5

EsoDoom.AotBlocks[0x53378] = function(S)
        -- 0x00053378 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005337c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053380 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00053384 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53378] = 4

EsoDoom.AotBlocks[0x53388] = function(S)
        -- 0x00053388 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005338c SB
        do local a = S.R15 + (0)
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
        -- 0x00053390 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053394 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053398 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005339c ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x000533a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53388] = 7

EsoDoom.AotBlocks[0x533a4] = function(S)
        -- 0x000533a4 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x000533a8 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x000533ac BEQ
        if S.R8 == S.R0 then S.pc = 0x53374 else S.pc = 0x533b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x533a4] = 3

EsoDoom.AotBlocks[0x533b0] = function(S)
        -- 0x000533b0 JAL
        S.pc = 0x53388
        return
end
EsoDoom.AotBlockInsnCounts[0x533b0] = 1

EsoDoom.AotBlocks[0x533b4] = function(S)
        -- 0x000533b4 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x000533b8 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x000533bc ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000533c0 JAL
        S.pc = 0x53378
        return
end
EsoDoom.AotBlockInsnCounts[0x533b4] = 4

EsoDoom.AotBlocks[0x533c4] = function(S)
        -- 0x000533c4 ADDI
        S.R2 = BitAnd((S.R2 + (-176)), 0xFFFFFFFF)
        -- 0x000533c8 ADDI
        S.R6 = BitAnd((S.R0 + (516)), 0xFFFFFFFF)
        -- 0x000533cc SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x000533d0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x000533d4 SW
        S.mem[(S.R2 + (152))] = S.R12
        -- 0x000533d8 SW
        S.mem[(S.R2 + (156))] = S.R13
        -- 0x000533dc SW
        S.mem[(S.R2 + (160))] = S.R14
        -- 0x000533e0 SW
        S.mem[(S.R2 + (164))] = S.R15
        -- 0x000533e4 SW
        S.mem[(S.R2 + (168))] = S.R16
        -- 0x000533e8 SW
        S.mem[(S.R2 + (172))] = S.R17
        -- 0x000533ec SH
        do local a = S.R2 + (36)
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
        -- 0x000533f0 SW
        S.mem[(S.R2 + (124))] = S.R0
        -- 0x000533f4 SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x000533f8 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x000533fc JAL
        S.R1 = 0x53400
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x533c4] = 15

EsoDoom.AotBlocks[0x53400] = function(S)
        -- 0x00053400 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053404 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053408 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005340c ADDI
        S.R13 = BitAnd((S.R2 + (152)), 0xFFFFFFFF)
        -- 0x00053410 AUIPC
        S.R16 = 0x53410
        -- 0x00053414 ADDI
        S.R16 = BitAnd((S.R16 + (152)), 0xFFFFFFFF)
        -- 0x00053418 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005341c ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053420 SW
        S.mem[(S.R2 + (72))] = S.R0
        -- 0x00053424 SW
        S.mem[(S.R2 + (92))] = S.R0
        -- 0x00053428 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005342c SW
        S.mem[(S.R2 + (44))] = S.R15
        -- 0x00053430 SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x00053434 SH
        do local a = S.R2 + (38)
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
        -- 0x00053438 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0005343c JAL
        S.R1 = 0x53440
        S.pc = 0x5b968
        return
end
EsoDoom.AotBlockInsnCounts[0x53400] = 16

EsoDoom.AotBlocks[0x53440] = function(S)
        -- 0x00053440 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053444 ADDI
        S.R2 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00053448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53440] = 3

EsoDoom.AotBlocks[0x5344c] = function(S)
        -- 0x0005344c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00053450 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00053454 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053458 LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x0005345c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00053460 JAL
        S.R1 = 0x53464
        S.pc = 0x54410
        return
end
EsoDoom.AotBlockInsnCounts[0x5344c] = 6

EsoDoom.AotBlocks[0x53464] = function(S)
        -- 0x00053464 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53484 else S.pc = 0x53468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53464] = 1

EsoDoom.AotBlocks[0x53468] = function(S)
        -- 0x00053468 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x0005346c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053470 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00053474 SW
        S.mem[(S.R8 + (80))] = S.R15
        -- 0x00053478 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005347c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053480 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53468] = 7

EsoDoom.AotBlocks[0x53484] = function(S)
        -- 0x00053484 LHU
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
        -- 0x00053488 LUI
        S.R14 = 0xfffff000
        -- 0x0005348c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00053490 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053494 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053498 SH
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
        -- 0x0005349c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000534a0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000534a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53484] = 9

EsoDoom.AotBlocks[0x534a8] = function(S)
        -- 0x000534a8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000534ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x534a8] = 2

EsoDoom.AotBlocks[0x534b0] = function(S)
        -- 0x000534b0 LH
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
          S.R15 = h end
        -- 0x000534b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000534b8 ADDI
        S.R6 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000534bc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000534c0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x100)
        -- 0x000534c4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000534c8 ADDI
        S.R17 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000534cc ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000534d0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53500 else S.pc = 0x534d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x534b0] = 9

EsoDoom.AotBlocks[0x534d4] = function(S)
        -- 0x000534d4 LUI
        S.R13 = 0xfffff000
        -- 0x000534d8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000534dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000534e0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000534e4 LH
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
        -- 0x000534e8 SH
        do local a = S.R14 + (12)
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
        -- 0x000534ec ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000534f0 ADDI
        S.R12 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000534f4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000534f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000534fc JAL
        S.pc = 0x54554
        return
end
EsoDoom.AotBlockInsnCounts[0x534d4] = 11

EsoDoom.AotBlocks[0x53500] = function(S)
        -- 0x00053500 LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x00053504 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00053508 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005350c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053510 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x00053514 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00053518 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0005351c JAL
        S.R1 = 0x53520
        S.pc = 0x54358
        return
end
EsoDoom.AotBlockInsnCounts[0x53500] = 8

EsoDoom.AotBlocks[0x53520] = function(S)
        -- 0x00053520 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00053524 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053528 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005352c LH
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
          S.R15 = h end
        -- 0x00053530 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00053534 JAL
        S.pc = 0x534d4
        return
end
EsoDoom.AotBlockInsnCounts[0x53520] = 6

EsoDoom.AotBlocks[0x53538] = function(S)
        -- 0x00053538 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005353c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00053540 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053544 LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x00053548 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005354c JAL
        S.R1 = 0x53550
        S.pc = 0x54358
        return
end
EsoDoom.AotBlockInsnCounts[0x53538] = 6

EsoDoom.AotBlocks[0x53550] = function(S)
        -- 0x00053550 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053554 LH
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
        -- 0x00053558 BEQ
        if S.R10 == S.R14 then S.pc = 0x5357c else S.pc = 0x5355c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53550] = 3

EsoDoom.AotBlocks[0x5355c] = function(S)
        -- 0x0005355c LUI
        S.R14 = 0x1000
        -- 0x00053560 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00053564 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053568 SW
        S.mem[(S.R8 + (80))] = S.R10
        -- 0x0005356c SH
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
        -- 0x00053570 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053574 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053578 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5355c] = 8

EsoDoom.AotBlocks[0x5357c] = function(S)
        -- 0x0005357c ADDI
        S.R14 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00053580 ADDI
        S.R14 = BitAnd((S.R14 + (-2048)), 0xFFFFFFFF)
        -- 0x00053584 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053588 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005358c SH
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
        -- 0x00053590 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053594 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00053598 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5357c] = 8

EsoDoom.AotBlocks[0x5359c] = function(S)
        -- 0x0005359c LH
        do local a = S.R11 + (14); local m = a % 4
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
        -- 0x000535a0 JAL
        S.pc = 0x542b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5359c] = 2

EsoDoom.AotBlocks[0x535a4] = function(S)
        -- 0x000535a4 ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x000535a8 SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x000535ac SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x000535b0 LW
        S.R9 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000535b4 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53644 else S.pc = 0x535b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x535a4] = 5

EsoDoom.AotBlocks[0x535b8] = function(S)
        -- 0x000535b8 SLTU
        S.R14 = (S.R0 < S.R11) and 1 or 0
        -- 0x000535bc LUI
        S.R16 = 0xffff0000
        -- 0x000535c0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000535c4 SUB
        S.R14 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x000535c8 SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x000535cc ADDI
        S.R16 = BitAnd((S.R16 + (520)), 0xFFFFFFFF)
        -- 0x000535d0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000535d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000535d8 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x000535dc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000535e0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000535e4 SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x000535e8 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x000535ec SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x000535f0 SW
        S.mem[(S.R2 + (20))] = S.R16
        -- 0x000535f4 JAL
        S.R1 = 0x535f8
        S.pc = 0x588e8
        return
end
EsoDoom.AotBlockInsnCounts[0x535b8] = 16

EsoDoom.AotBlocks[0x535f8] = function(S)
        -- 0x000535f8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000535fc BLT
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53634 else S.pc = 0x53600 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x535f8] = 2

EsoDoom.AotBlocks[0x53600] = function(S)
        -- 0x00053600 BNE
        if S.R8 ~= S.R0 then S.pc = 0x53618 else S.pc = 0x53604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53600] = 1

EsoDoom.AotBlocks[0x53604] = function(S)
        -- 0x00053604 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053608 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005360c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053610 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00053614 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53604] = 5

EsoDoom.AotBlocks[0x53608] = function(S)
        -- 0x00053608 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005360c LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x00053610 ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00053614 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53608] = 4

EsoDoom.AotBlocks[0x53618] = function(S)
        -- 0x00053618 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005361c SB
        do local a = S.R15 + (0)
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
        -- 0x00053620 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053624 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053628 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005362c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00053630 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53618] = 7

EsoDoom.AotBlocks[0x53634] = function(S)
        -- 0x00053634 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053638 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005363c BEQ
        if S.R8 == S.R0 then S.pc = 0x53604 else S.pc = 0x53640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53634] = 3

EsoDoom.AotBlocks[0x53640] = function(S)
        -- 0x00053640 JAL
        S.pc = 0x53618
        return
end
EsoDoom.AotBlockInsnCounts[0x53640] = 1

EsoDoom.AotBlocks[0x53644] = function(S)
        -- 0x00053644 ADDI
        S.R15 = BitAnd((S.R0 + (139)), 0xFFFFFFFF)
        -- 0x00053648 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005364c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053650 JAL
        S.pc = 0x53608
        return
end
EsoDoom.AotBlockInsnCounts[0x53644] = 4

EsoDoom.AotBlocks[0x53654] = function(S)
        -- 0x00053654 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00053658 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005365c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053660 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053664 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053668 BEQ
        if S.R14 == S.R0 then S.pc = 0x53674 else S.pc = 0x5366c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53654] = 6

EsoDoom.AotBlocks[0x5366c] = function(S)
        -- 0x0005366c LW
        S.R13 = S.mem[(S.R14 + (52))] or 0
        -- 0x00053670 BEQ
        if S.R13 == S.R0 then S.pc = 0x53784 else S.pc = 0x53674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5366c] = 2

EsoDoom.AotBlocks[0x53674] = function(S)
        -- 0x00053674 LH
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
          S.R14 = h end
        -- 0x00053678 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005367c BEQ
        if S.R13 == S.R0 then S.pc = 0x536b8 else S.pc = 0x53680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53674] = 3

EsoDoom.AotBlocks[0x53680] = function(S)
        -- 0x00053680 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053684 BEQ
        if S.R13 == S.R0 then S.pc = 0x536d8 else S.pc = 0x53688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53680] = 2

EsoDoom.AotBlocks[0x53688] = function(S)
        -- 0x00053688 LH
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
          S.R14 = h end
        -- 0x0005368c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053690 BEQ
        if S.R12 == S.R0 then S.pc = 0x5370c else S.pc = 0x53694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53688] = 3

EsoDoom.AotBlocks[0x53694] = function(S)
        -- 0x00053694 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00053698 SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0005369c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000536a0 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000536a4 SW
        S.mem[(S.R15 + (24))] = S.R12
        -- 0x000536a8 BEQ
        if S.R13 == S.R0 then S.pc = 0x53728 else S.pc = 0x536ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x53694] = 6

EsoDoom.AotBlocks[0x536ac] = function(S)
        -- 0x000536ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000536b0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000536b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536ac] = 3

EsoDoom.AotBlocks[0x536b8] = function(S)
        -- 0x000536b8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x10)
        -- 0x000536bc BEQ
        if S.R13 == S.R0 then S.pc = 0x537a0 else S.pc = 0x536c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536b8] = 2

EsoDoom.AotBlocks[0x536c0] = function(S)
        -- 0x000536c0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000536c4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53740 else S.pc = 0x536c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536c0] = 2

EsoDoom.AotBlocks[0x536c8] = function(S)
        -- 0x000536c8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x000536cc ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x8), 0xFFFFFFFF)
        -- 0x000536d0 SH
        do local a = S.R15 + (12)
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
        -- 0x000536d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53688 else S.pc = 0x536d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536c8] = 4

EsoDoom.AotBlocks[0x536cc] = function(S)
        -- 0x000536cc ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x8), 0xFFFFFFFF)
        -- 0x000536d0 SH
        do local a = S.R15 + (12)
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
        -- 0x000536d4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53688 else S.pc = 0x536d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536cc] = 3

EsoDoom.AotBlocks[0x536d8] = function(S)
        -- 0x000536d8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x000536dc ADDI
        S.R11 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x000536e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x280)
        -- 0x000536e4 BEQ
        if S.R14 == S.R11 then S.pc = 0x53688 else S.pc = 0x536e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x536d8] = 4

EsoDoom.AotBlocks[0x536e8] = function(S)
        -- 0x000536e8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000536ec ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000536f0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000536f4 JAL
        S.R1 = 0x536f8
        S.pc = 0x5db6c
        return
end
EsoDoom.AotBlockInsnCounts[0x536e8] = 4

EsoDoom.AotBlocks[0x536f8] = function(S)
        -- 0x000536f8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000536fc LH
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
          S.R14 = h end
        -- 0x00053700 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053704 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053708 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53694 else S.pc = 0x5370c end
        return
end
EsoDoom.AotBlockInsnCounts[0x536f8] = 5

EsoDoom.AotBlocks[0x5370c] = function(S)
        -- 0x0005370c ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00053710 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053714 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5371c else S.pc = 0x53718 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5370c] = 3

EsoDoom.AotBlocks[0x53718] = function(S)
        -- 0x00053718 LW
        S.R11 = S.mem[(S.R15 + (20))] or 0
        -- 0x0005371c SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00053720 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053724 BNE
        if S.R13 ~= S.R0 then S.pc = 0x536ac else S.pc = 0x53728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53718] = 4

EsoDoom.AotBlocks[0x5371c] = function(S)
        -- 0x0005371c SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x00053720 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053724 BNE
        if S.R13 ~= S.R0 then S.pc = 0x536ac else S.pc = 0x53728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5371c] = 3

EsoDoom.AotBlocks[0x53728] = function(S)
        -- 0x00053728 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x0005372c BEQ
        if S.R13 == S.R0 then S.pc = 0x536ac else S.pc = 0x53730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53728] = 2

EsoDoom.AotBlocks[0x53730] = function(S)
        -- 0x00053730 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x40), 0xFFFFFFFF)
        -- 0x00053734 SH
        do local a = S.R15 + (12)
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
        -- 0x00053738 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005373c JAL
        S.pc = 0x536ac
        return
end
EsoDoom.AotBlockInsnCounts[0x53730] = 4

EsoDoom.AotBlocks[0x53740] = function(S)
        -- 0x00053740 LW
        S.R11 = S.mem[(S.R15 + (48))] or 0
        -- 0x00053744 BEQ
        if S.R11 == S.R0 then S.pc = 0x53770 else S.pc = 0x53748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53740] = 2

EsoDoom.AotBlocks[0x53748] = function(S)
        -- 0x00053748 ADDI
        S.R13 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x0005374c BEQ
        if S.R11 == S.R13 then S.pc = 0x5376c else S.pc = 0x53750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53748] = 2

EsoDoom.AotBlocks[0x53750] = function(S)
        -- 0x00053750 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053754 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00053758 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0005375c JAL
        S.R1 = 0x53760
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x53750] = 4

EsoDoom.AotBlocks[0x53760] = function(S)
        -- 0x00053760 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053764 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053768 LH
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
          S.R14 = h end
        -- 0x0005376c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00053770 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053774 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053778 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005377c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053780 JAL
        S.pc = 0x536cc
        return
end
EsoDoom.AotBlockInsnCounts[0x53760] = 9

EsoDoom.AotBlocks[0x5376c] = function(S)
        -- 0x0005376c SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x00053770 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053774 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053778 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005377c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053780 JAL
        S.pc = 0x536cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5376c] = 6

EsoDoom.AotBlocks[0x53770] = function(S)
        -- 0x00053770 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053774 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdb)
        -- 0x00053778 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005377c SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00053780 JAL
        S.pc = 0x536cc
        return
end
EsoDoom.AotBlockInsnCounts[0x53770] = 5

EsoDoom.AotBlocks[0x53784] = function(S)
        -- 0x00053784 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00053788 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005378c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053790 JAL
        S.R1 = 0x53794
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x53784] = 4

EsoDoom.AotBlocks[0x53794] = function(S)
        -- 0x00053794 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053798 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005379c JAL
        S.pc = 0x53674
        return
end
EsoDoom.AotBlockInsnCounts[0x53794] = 3

EsoDoom.AotBlocks[0x537a0] = function(S)
        -- 0x000537a0 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000537a4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x40), 0xFFFFFFFF)
        -- 0x000537a8 SW
        S.mem[(S.R12 + (0))] = S.R13
        -- 0x000537ac SH
        do local a = S.R15 + (12)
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
        -- 0x000537b0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000537b4 JAL
        S.pc = 0x536ac
        return
end
EsoDoom.AotBlockInsnCounts[0x537a0] = 6

EsoDoom.AotBlocks[0x537b8] = function(S)
        -- 0x000537b8 ADDI
        S.R2 = BitAnd((S.R2 + (-144)), 0xFFFFFFFF)
        -- 0x000537bc SW
        S.mem[(S.R2 + (136))] = S.R8
        -- 0x000537c0 SW
        S.mem[(S.R2 + (132))] = S.R9
        -- 0x000537c4 SW
        S.mem[(S.R2 + (128))] = S.R18
        -- 0x000537c8 SW
        S.mem[(S.R2 + (124))] = S.R19
        -- 0x000537cc SW
        S.mem[(S.R2 + (140))] = S.R1
        -- 0x000537d0 SW
        S.mem[(S.R2 + (120))] = S.R20
        -- 0x000537d4 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000537d8 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000537dc ADDI
        S.R9 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000537e0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000537e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x537f0 else S.pc = 0x537e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537b8] = 12

EsoDoom.AotBlocks[0x537e8] = function(S)
        -- 0x000537e8 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x000537ec BEQ
        if S.R15 == S.R0 then S.pc = 0x53c08 else S.pc = 0x537f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537e8] = 2

EsoDoom.AotBlocks[0x537f0] = function(S)
        -- 0x000537f0 LW
        S.R14 = S.mem[(S.R8 + (100))] or 0
        -- 0x000537f4 LH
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
        -- 0x000537f8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000537fc BNE
        if S.R14 ~= S.R0 then S.pc = 0x53808 else S.pc = 0x53800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x537f0] = 4

EsoDoom.AotBlocks[0x53800] = function(S)
        -- 0x00053800 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00053804 BEQ
        if S.R14 == S.R0 then S.pc = 0x53ab0 else S.pc = 0x53808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53800] = 2

EsoDoom.AotBlocks[0x53808] = function(S)
        -- 0x00053808 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x108)
        -- 0x0005380c ADDI
        S.R14 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x00053810 BEQ
        if S.R15 == S.R14 then S.pc = 0x53ac8 else S.pc = 0x53814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53808] = 3

EsoDoom.AotBlocks[0x53814] = function(S)
        -- 0x00053814 LW
        S.R20 = S.mem[(S.R8 + (40))] or 0
        -- 0x00053818 BEQ
        if S.R20 == S.R0 then S.pc = 0x53ca4 else S.pc = 0x5381c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53814] = 2

EsoDoom.AotBlocks[0x5381c] = function(S)
        -- 0x0005381c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053820 BEQ
        if S.R9 == S.R15 then S.pc = 0x5396c else S.pc = 0x53824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5381c] = 2

EsoDoom.AotBlocks[0x53824] = function(S)
        -- 0x00053824 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0xfffffffd)
        -- 0x00053828 BEQ
        if S.R15 == S.R0 then S.pc = 0x53878 else S.pc = 0x5382c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53824] = 2

EsoDoom.AotBlocks[0x5382c] = function(S)
        -- 0x0005382c ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00053830 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x00053834 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053838 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005383c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53854 else S.pc = 0x53840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5382c] = 5

EsoDoom.AotBlocks[0x53840] = function(S)
        -- 0x00053840 LHU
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
        -- 0x00053844 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00053848 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53854 else S.pc = 0x5384c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53840] = 3

EsoDoom.AotBlocks[0x5384c] = function(S)
        -- 0x0005384c LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053850 JAL
        S.R1 = 0x53854
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5384c] = 2

EsoDoom.AotBlocks[0x53854] = function(S)
        -- 0x00053854 LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053858 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x0005385c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053860 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x00053864 LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053868 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005386c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053870 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053874 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53854] = 9

EsoDoom.AotBlocks[0x53878] = function(S)
        -- 0x00053878 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005387c ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053880 BEQ
        if S.R13 == S.R0 then S.pc = 0x539dc else S.pc = 0x53884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53878] = 3

EsoDoom.AotBlocks[0x53884] = function(S)
        -- 0x00053884 LH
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
          S.R14 = h end
        -- 0x00053888 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x0005388c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x40d)
        -- 0x00053890 BNE
        if S.R13 ~= S.R0 then S.pc = 0x538b8 else S.pc = 0x53894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53884] = 4

EsoDoom.AotBlocks[0x53894] = function(S)
        -- 0x00053894 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x400)
        -- 0x00053898 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53a4c else S.pc = 0x5389c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53894] = 2

EsoDoom.AotBlocks[0x5389c] = function(S)
        -- 0x0005389c AUIPC
        S.R13 = 0x5389c
        -- 0x000538a0 ADDI
        S.R13 = BitAnd((S.R13 + (-868)), 0xFFFFFFFF)
        -- 0x000538a4 BEQ
        if S.R20 == S.R13 then S.pc = 0x539fc else S.pc = 0x538a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5389c] = 3

EsoDoom.AotBlocks[0x538a8] = function(S)
        -- 0x000538a8 LUI
        S.R15 = 0x1000
        -- 0x000538ac ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x000538b0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000538b4 SH
        do local a = S.R8 + (12)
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
        -- 0x000538b8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000538bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000538c0 JAL
        S.R1 = 0x538c4
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x538a8] = 7

EsoDoom.AotBlocks[0x538b8] = function(S)
        -- 0x000538b8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000538bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000538c0 JAL
        S.R1 = 0x538c4
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x538b8] = 3

EsoDoom.AotBlocks[0x538c4] = function(S)
        -- 0x000538c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x53c94 else S.pc = 0x538c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538c4] = 1

EsoDoom.AotBlocks[0x538c8] = function(S)
        -- 0x000538c8 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x000538cc ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000538d0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000538d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000538d8 JALR
        do local t = S.R20 + (0); S.R1 = 0x538dc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x538c8] = 5

EsoDoom.AotBlocks[0x53928] = function(S)
        -- 0x00053928 ADDI
        S.R10 = BitAnd((S.R8 + (92)), 0xFFFFFFFF)
        -- 0x0005392c JAL
        S.R1 = 0x53930
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x53928] = 2

EsoDoom.AotBlocks[0x53930] = function(S)
        -- 0x00053930 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053934 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053938 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53948 else S.pc = 0x5393c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53930] = 3

EsoDoom.AotBlocks[0x5393c] = function(S)
        -- 0x0005393c LHU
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
        -- 0x00053940 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x00053944 BEQ
        if S.R15 == S.R0 then S.pc = 0x53ad8 else S.pc = 0x53948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5393c] = 3

EsoDoom.AotBlocks[0x53948] = function(S)
        -- 0x00053948 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005394c LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053950 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x00053954 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053958 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x0005395c LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053960 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053964 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053968 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53948] = 9

EsoDoom.AotBlocks[0x5394c] = function(S)
        -- 0x0005394c LW
        S.R1 = S.mem[(S.R2 + (140))] or 0
        -- 0x00053950 LW
        S.R8 = S.mem[(S.R2 + (136))] or 0
        -- 0x00053954 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00053958 LW
        S.R18 = S.mem[(S.R2 + (128))] or 0
        -- 0x0005395c LW
        S.R19 = S.mem[(S.R2 + (124))] or 0
        -- 0x00053960 LW
        S.R20 = S.mem[(S.R2 + (120))] or 0
        -- 0x00053964 ADDI
        S.R2 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00053968 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5394c] = 8

EsoDoom.AotBlocks[0x5396c] = function(S)
        -- 0x0005396c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053970 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053974 JAL
        S.R1 = 0x53978
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5396c] = 3

EsoDoom.AotBlocks[0x53978] = function(S)
        -- 0x00053978 LH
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
          S.R14 = h end
        -- 0x0005397c SLLI
        S.R15 = BitAnd((S.R14 * 524288), 0xFFFFFFFF)
        -- 0x00053980 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53a84 else S.pc = 0x53984 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53978] = 3

EsoDoom.AotBlocks[0x53984] = function(S)
        -- 0x00053984 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053988 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005398c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053990 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053994 JALR
        do local t = S.R20 + (0); S.R1 = 0x53998; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53984] = 5

EsoDoom.AotBlocks[0x539b4] = function(S)
        -- 0x000539b4 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x000539b8 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x000539bc SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000539c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x539cc else S.pc = 0x539c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x539b4] = 4

EsoDoom.AotBlocks[0x539c4] = function(S)
        -- 0x000539c4 LW
        S.R14 = S.mem[(S.R8 + (60))] or 0
        -- 0x000539c8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000539cc ADDI
        S.R16 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000539d0 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x000539d4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000539d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53884 else S.pc = 0x539dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x539c4] = 6

EsoDoom.AotBlocks[0x539cc] = function(S)
        -- 0x000539cc ADDI
        S.R16 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000539d0 ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x000539d4 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000539d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x53884 else S.pc = 0x539dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x539cc] = 4

EsoDoom.AotBlocks[0x539dc] = function(S)
        -- 0x000539dc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000539e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000539e4 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x000539e8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000539ec JAL
        S.R1 = 0x539f0
        S.pc = 0x5db6c
        return
end
EsoDoom.AotBlockInsnCounts[0x539dc] = 5

EsoDoom.AotBlocks[0x539f0] = function(S)
        -- 0x000539f0 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x000539f4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000539f8 JAL
        S.pc = 0x53884
        return
end
EsoDoom.AotBlockInsnCounts[0x539f0] = 3

EsoDoom.AotBlocks[0x539fc] = function(S)
        -- 0x000539fc LH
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
          S.R11 = h end
        -- 0x00053a00 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x538a8 else S.pc = 0x53a04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x539fc] = 2

EsoDoom.AotBlocks[0x53a04] = function(S)
        -- 0x00053a04 ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053a08 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053a0c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053a10 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053a14 JAL
        S.R1 = 0x53a18
        S.pc = 0x54300
        return
end
EsoDoom.AotBlockInsnCounts[0x53a04] = 5

EsoDoom.AotBlocks[0x53a18] = function(S)
        -- 0x00053a18 LH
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
          S.R14 = h end
        -- 0x00053a1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x538a8 else S.pc = 0x53a20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a18] = 2

EsoDoom.AotBlocks[0x53a20] = function(S)
        -- 0x00053a20 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053a24 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053a28 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053a2c SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x00053a30 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xf)
        -- 0x00053a34 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053a38 BNE
        if S.R12 ~= S.R11 then S.pc = 0x538a8 else S.pc = 0x53a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a20] = 7

EsoDoom.AotBlocks[0x53a3c] = function(S)
        -- 0x00053a3c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x400), 0xFFFFFFFF)
        -- 0x00053a40 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x00053a44 SH
        do local a = S.R8 + (12)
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
        -- 0x00053a48 SW
        S.mem[(S.R8 + (76))] = S.R13
        -- 0x00053a4c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053a50 BNE
        if S.R9 ~= S.R0 then S.pc = 0x53bd4 else S.pc = 0x53a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a3c] = 6

EsoDoom.AotBlocks[0x53a4c] = function(S)
        -- 0x00053a4c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00053a50 BNE
        if S.R9 ~= S.R0 then S.pc = 0x53bd4 else S.pc = 0x53a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a4c] = 2

EsoDoom.AotBlocks[0x53a54] = function(S)
        -- 0x00053a54 BNE
        if S.R16 ~= S.R0 then S.pc = 0x53ae8 else S.pc = 0x53a58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a54] = 1

EsoDoom.AotBlocks[0x53a58] = function(S)
        -- 0x00053a58 LHU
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
        -- 0x00053a5c SLLI
        S.R13 = BitAnd((S.R15 * 524288), 0xFFFFFFFF)
        -- 0x00053a60 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x53c28 else S.pc = 0x53a64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a58] = 3

EsoDoom.AotBlocks[0x53a64] = function(S)
        -- 0x00053a64 LW
        S.R10 = S.mem[(S.R8 + (80))] or 0
        -- 0x00053a68 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053a6c LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053a70 SUB
        S.R15 = BitAnd((S.R10 - S.R12), 0xFFFFFFFF)
        -- 0x00053a74 BEQ
        if S.R11 == S.R0 then S.pc = 0x53c10 else S.pc = 0x53a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a64] = 5

EsoDoom.AotBlocks[0x53a78] = function(S)
        -- 0x00053a78 LW
        S.R13 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053a7c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00053a80 JAL
        S.pc = 0x53af8
        return
end
EsoDoom.AotBlockInsnCounts[0x53a78] = 3

EsoDoom.AotBlocks[0x53a84] = function(S)
        -- 0x00053a84 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x00053a88 LW
        S.R15 = S.mem[(S.R8 + (80))] or 0
        -- 0x00053a8c LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053a90 BNE
        if S.R12 ~= S.R0 then S.pc = 0x539b4 else S.pc = 0x53a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a84] = 4

EsoDoom.AotBlocks[0x53a94] = function(S)
        -- 0x00053a94 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x00053a98 BEQ
        if S.R14 == S.R0 then S.pc = 0x539cc else S.pc = 0x53a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a94] = 2

EsoDoom.AotBlocks[0x53a9c] = function(S)
        -- 0x00053a9c LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00053aa0 BEQ
        if S.R14 == S.R0 then S.pc = 0x539cc else S.pc = 0x53aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53a9c] = 2

EsoDoom.AotBlocks[0x53aa4] = function(S)
        -- 0x00053aa4 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00053aa8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00053aac JAL
        S.pc = 0x539cc
        return
end
EsoDoom.AotBlockInsnCounts[0x53aa4] = 3

EsoDoom.AotBlocks[0x53ab0] = function(S)
        -- 0x00053ab0 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053ab4 JAL
        S.R1 = 0x53ab8
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x53ab0] = 2

EsoDoom.AotBlocks[0x53ab8] = function(S)
        -- 0x00053ab8 LH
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
        -- 0x00053abc ADDI
        S.R14 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x00053ac0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x108)
        -- 0x00053ac4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x53814 else S.pc = 0x53ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ab8] = 4

EsoDoom.AotBlocks[0x53ac8] = function(S)
        -- 0x00053ac8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00053acc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053ad0 JAL
        S.R1 = 0x53ad4
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x53ac8] = 3

EsoDoom.AotBlocks[0x53ad4] = function(S)
        -- 0x00053ad4 JAL
        S.pc = 0x53814
        return
end
EsoDoom.AotBlockInsnCounts[0x53ad4] = 1

EsoDoom.AotBlocks[0x53ad8] = function(S)
        -- 0x00053ad8 LW
        S.R10 = S.mem[(S.R8 + (88))] or 0
        -- 0x00053adc JAL
        S.R1 = 0x53ae0
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x53ad8] = 2

EsoDoom.AotBlocks[0x53ae0] = function(S)
        -- 0x00053ae0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053ae4 JAL
        S.pc = 0x5394c
        return
end
EsoDoom.AotBlockInsnCounts[0x53ae0] = 2

EsoDoom.AotBlocks[0x53ae8] = function(S)
        -- 0x00053ae8 LW
        S.R11 = S.mem[(S.R8 + (48))] or 0
        -- 0x00053aec LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00053af0 BEQ
        if S.R11 == S.R0 then S.pc = 0x53c10 else S.pc = 0x53af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ae8] = 3

EsoDoom.AotBlocks[0x53af4] = function(S)
        -- 0x00053af4 LW
        S.R13 = S.mem[(S.R8 + (60))] or 0
        -- 0x00053af8 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053afc LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053b00 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00053b04 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x00053b08 SUB
        S.R15 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00053b0c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00053b10 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53b1c else S.pc = 0x53b14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53af4] = 8

EsoDoom.AotBlocks[0x53af8] = function(S)
        -- 0x00053af8 LW
        S.R10 = S.mem[(S.R8 + (56))] or 0
        -- 0x00053afc LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053b00 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00053b04 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x00053b08 SUB
        S.R15 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x00053b0c ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x00053b10 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53b1c else S.pc = 0x53b14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53af8] = 7

EsoDoom.AotBlocks[0x53b10] = function(S)
        -- 0x00053b10 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53b1c else S.pc = 0x53b14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b10] = 1

EsoDoom.AotBlocks[0x53b14] = function(S)
        -- 0x00053b14 ADD
        S.R12 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00053b18 BLTU
        if S.R14 < S.R12 then S.pc = 0x53c50 else S.pc = 0x53b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b14] = 2

EsoDoom.AotBlocks[0x53b1c] = function(S)
        -- 0x00053b1c LW
        S.R12 = S.mem[(S.R8 + (76))] or 0
        -- 0x00053b20 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053b24 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053b28 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x00053b2c AND
        S.R12 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x00053b30 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053b34 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00053b38 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00053b3c JALR
        do local t = S.R20 + (0); S.R1 = 0x53b40; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53b1c] = 9

EsoDoom.AotBlocks[0x53bd4] = function(S)
        -- 0x00053bd4 LH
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
          S.R11 = h end
        -- 0x00053bd8 ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00053bdc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053be0 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00053be4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053be8 JAL
        S.R1 = 0x53bec
        S.pc = 0x54300
        return
end
EsoDoom.AotBlockInsnCounts[0x53bd4] = 6

EsoDoom.AotBlocks[0x53bec] = function(S)
        -- 0x00053bec BNE
        if S.R10 ~= S.R0 then S.pc = 0x538b8 else S.pc = 0x53bf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bec] = 1

EsoDoom.AotBlocks[0x53bf0] = function(S)
        -- 0x00053bf0 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00053bf4 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053bf8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053bfc ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x00053c00 BNE
        if S.R16 ~= S.R0 then S.pc = 0x53ae8 else S.pc = 0x53c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53bf0] = 5

EsoDoom.AotBlocks[0x53c04] = function(S)
        -- 0x00053c04 JAL
        S.pc = 0x53a58
        return
end
EsoDoom.AotBlockInsnCounts[0x53c04] = 1

EsoDoom.AotBlocks[0x53c08] = function(S)
        -- 0x00053c08 JAL
        S.R1 = 0x53c0c
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x53c08] = 1

EsoDoom.AotBlocks[0x53c0c] = function(S)
        -- 0x00053c0c JAL
        S.pc = 0x537f0
        return
end
EsoDoom.AotBlockInsnCounts[0x53c0c] = 1

EsoDoom.AotBlocks[0x53c10] = function(S)
        -- 0x00053c10 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x00053c14 LW
        S.R16 = S.mem[(S.R8 + (16))] or 0
        -- 0x00053c18 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x00053c1c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00053c20 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00053c24 JAL
        S.pc = 0x53b10
        return
end
EsoDoom.AotBlockInsnCounts[0x53c10] = 6

EsoDoom.AotBlocks[0x53c28] = function(S)
        -- 0x00053c28 LW
        S.R11 = S.mem[(S.R8 + (28))] or 0
        -- 0x00053c2c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053c30 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053c34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053c38 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053c3c JALR
        do local t = S.R20 + (0); S.R1 = 0x53c40; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53c28] = 6

EsoDoom.AotBlocks[0x53c50] = function(S)
        -- 0x00053c50 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00053c54 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00053c58 SUB
        S.R13 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00053c5c SW
        S.mem[(S.R8 + (0))] = S.R16
        -- 0x00053c60 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00053c64 BEQ
        if S.R11 == S.R0 then S.pc = 0x53c7c else S.pc = 0x53c68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53c50] = 6

EsoDoom.AotBlocks[0x53c68] = function(S)
        -- 0x00053c68 ADDI
        S.R15 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x00053c6c BEQ
        if S.R11 == S.R15 then S.pc = 0x53c78 else S.pc = 0x53c70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53c68] = 2

EsoDoom.AotBlocks[0x53c70] = function(S)
        -- 0x00053c70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00053c74 JAL
        S.R1 = 0x53c78
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x53c70] = 2

EsoDoom.AotBlocks[0x53c78] = function(S)
        -- 0x00053c78 SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x00053c7c LHU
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
        -- 0x00053c80 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053c84 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053c88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00053c8c SH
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
        -- 0x00053c90 JAL
        S.pc = 0x53928
        return
end
EsoDoom.AotBlockInsnCounts[0x53c78] = 7

EsoDoom.AotBlocks[0x53c7c] = function(S)
        -- 0x00053c7c LHU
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
        -- 0x00053c80 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053c84 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053c88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x00053c8c SH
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
        -- 0x00053c90 JAL
        S.pc = 0x53928
        return
end
EsoDoom.AotBlockInsnCounts[0x53c7c] = 6

EsoDoom.AotBlocks[0x53c94] = function(S)
        -- 0x00053c94 LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053c98 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053c9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x53854 else S.pc = 0x53ca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53c94] = 3

EsoDoom.AotBlocks[0x53ca0] = function(S)
        -- 0x00053ca0 JAL
        S.pc = 0x53840
        return
end
EsoDoom.AotBlockInsnCounts[0x53ca0] = 1

EsoDoom.AotBlocks[0x53ca4] = function(S)
        -- 0x00053ca4 ADDI
        S.R15 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00053ca8 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x00053cac LW
        S.R15 = S.mem[(S.R8 + (100))] or 0
        -- 0x00053cb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00053cb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53854 else S.pc = 0x53cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ca4] = 5

EsoDoom.AotBlocks[0x53cb8] = function(S)
        -- 0x00053cb8 JAL
        S.pc = 0x53840
        return
end
EsoDoom.AotBlockInsnCounts[0x53cb8] = 1

EsoDoom.AotBlocks[0x53cbc] = function(S)
        -- 0x00053cbc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00053cc0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00053cc4 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053cc8 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00053ccc BEQ
        if S.R10 == S.R0 then S.pc = 0x53cd8 else S.pc = 0x53cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cbc] = 5

EsoDoom.AotBlocks[0x53cd0] = function(S)
        -- 0x00053cd0 LW
        S.R14 = S.mem[(S.R10 + (52))] or 0
        -- 0x00053cd4 BEQ
        if S.R14 == S.R0 then S.pc = 0x53e1c else S.pc = 0x53cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cd0] = 2

EsoDoom.AotBlocks[0x53cd8] = function(S)
        -- 0x00053cd8 LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053cdc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053ce0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53cf0 else S.pc = 0x53ce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cd8] = 3

EsoDoom.AotBlocks[0x53ce4] = function(S)
        -- 0x00053ce4 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00053ce8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00053cec BEQ
        if S.R14 == S.R0 then S.pc = 0x53de0 else S.pc = 0x53cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ce4] = 3

EsoDoom.AotBlocks[0x53cf0] = function(S)
        -- 0x00053cf0 LW
        S.R16 = S.mem[(S.R15 + (40))] or 0
        -- 0x00053cf4 BEQ
        if S.R16 == S.R0 then S.pc = 0x53e34 else S.pc = 0x53cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cf0] = 2

EsoDoom.AotBlocks[0x53cf8] = function(S)
        -- 0x00053cf8 LW
        S.R14 = S.mem[(S.R15 + (12))] or 0
        -- 0x00053cfc ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00053d00 LH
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
          S.R13 = h end
        -- 0x00053d04 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xc)
        -- 0x00053d08 BEQ
        if S.R14 == S.R11 then S.pc = 0x53db0 else S.pc = 0x53d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53cf8] = 5

EsoDoom.AotBlocks[0x53d0c] = function(S)
        -- 0x00053d0c SLLI
        S.R14 = BitAnd((S.R13 * 524288), 0xFFFFFFFF)
        -- 0x00053d10 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x53d84 else S.pc = 0x53d14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d0c] = 2

EsoDoom.AotBlocks[0x53d14] = function(S)
        -- 0x00053d14 LW
        S.R11 = S.mem[(S.R15 + (28))] or 0
        -- 0x00053d18 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053d1c ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053d20 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053d24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d28 JALR
        do local t = S.R16 + (0); S.R1 = 0x53d2c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d14] = 6

EsoDoom.AotBlocks[0x53d24] = function(S)
        -- 0x00053d24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053d28 JALR
        do local t = S.R16 + (0); S.R1 = 0x53d2c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d24] = 2

EsoDoom.AotBlocks[0x53d48] = function(S)
        -- 0x00053d48 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x00053d4c LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x00053d50 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00053d54 BEQ
        if S.R12 == S.R0 then S.pc = 0x53d60 else S.pc = 0x53d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d48] = 4

EsoDoom.AotBlocks[0x53d58] = function(S)
        -- 0x00053d58 LW
        S.R12 = S.mem[(S.R15 + (60))] or 0
        -- 0x00053d5c SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00053d60 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053d64 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00053d68 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53d74 else S.pc = 0x53d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d58] = 5

EsoDoom.AotBlocks[0x53d60] = function(S)
        -- 0x00053d60 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053d64 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00053d68 BNE
        if S.R12 ~= S.R0 then S.pc = 0x53d74 else S.pc = 0x53d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d60] = 3

EsoDoom.AotBlocks[0x53d6c] = function(S)
        -- 0x00053d6c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x200)
        -- 0x00053d70 BEQ
        if S.R13 == S.R0 then S.pc = 0x53dfc else S.pc = 0x53d74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d6c] = 2

EsoDoom.AotBlocks[0x53d74] = function(S)
        -- 0x00053d74 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053d78 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00053d7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053d80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d74] = 4

EsoDoom.AotBlocks[0x53d84] = function(S)
        -- 0x00053d84 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x4)
        -- 0x00053d88 LW
        S.R14 = S.mem[(S.R15 + (80))] or 0
        -- 0x00053d8c BNE
        if S.R12 ~= S.R0 then S.pc = 0x53d48 else S.pc = 0x53d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d84] = 3

EsoDoom.AotBlocks[0x53d90] = function(S)
        -- 0x00053d90 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x00053d94 BEQ
        if S.R12 == S.R0 then S.pc = 0x53d60 else S.pc = 0x53d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d90] = 2

EsoDoom.AotBlocks[0x53d98] = function(S)
        -- 0x00053d98 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00053d9c BEQ
        if S.R12 == S.R0 then S.pc = 0x53d60 else S.pc = 0x53da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53d98] = 2

EsoDoom.AotBlocks[0x53da0] = function(S)
        -- 0x00053da0 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053da4 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00053da8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00053dac JAL
        S.pc = 0x53d60
        return
end
EsoDoom.AotBlockInsnCounts[0x53da0] = 4

EsoDoom.AotBlocks[0x53db0] = function(S)
        -- 0x00053db0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00053db4 BEQ
        if S.R14 == S.R0 then S.pc = 0x53d0c else S.pc = 0x53db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53db0] = 2

EsoDoom.AotBlocks[0x53db8] = function(S)
        -- 0x00053db8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00053dbc SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00053dc0 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x53d0c else S.pc = 0x53dc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x53db8] = 3

EsoDoom.AotBlocks[0x53dc4] = function(S)
        -- 0x00053dc4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R13, 0x100)
        -- 0x00053dc8 BEQ
        if S.R14 == S.R0 then S.pc = 0x53d0c else S.pc = 0x53dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x53dc4] = 2

EsoDoom.AotBlocks[0x53dcc] = function(S)
        -- 0x00053dcc LW
        S.R11 = S.mem[(S.R15 + (28))] or 0
        -- 0x00053dd0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053dd4 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00053dd8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00053ddc JAL
        S.pc = 0x53d24
        return
end
EsoDoom.AotBlockInsnCounts[0x53dcc] = 5

EsoDoom.AotBlocks[0x53de0] = function(S)
        -- 0x00053de0 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053de4 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00053de8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00053dec JAL
        S.R1 = 0x53df0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x53de0] = 4

EsoDoom.AotBlocks[0x53df0] = function(S)
        -- 0x00053df0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053df4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053df8 JAL
        S.pc = 0x53cf0
        return
end
EsoDoom.AotBlockInsnCounts[0x53df0] = 3

EsoDoom.AotBlocks[0x53dfc] = function(S)
        -- 0x00053dfc LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053e00 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00053e04 JAL
        S.R1 = 0x53e08
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x53dfc] = 3

EsoDoom.AotBlocks[0x53e08] = function(S)
        -- 0x00053e08 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053e0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00053e10 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00053e14 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00053e18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e08] = 5

EsoDoom.AotBlocks[0x53e1c] = function(S)
        -- 0x00053e1c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00053e20 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00053e24 JAL
        S.R1 = 0x53e28
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x53e1c] = 3

EsoDoom.AotBlocks[0x53e28] = function(S)
        -- 0x00053e28 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00053e2c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00053e30 JAL
        S.pc = 0x53cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x53e28] = 3

EsoDoom.AotBlocks[0x53e34] = function(S)
        -- 0x00053e34 ADDI
        S.R14 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x00053e38 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x00053e3c LW
        S.R14 = S.mem[(S.R15 + (100))] or 0
        -- 0x00053e40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00053e44 BNE
        if S.R14 ~= S.R0 then S.pc = 0x53e54 else S.pc = 0x53e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e34] = 5

EsoDoom.AotBlocks[0x53e48] = function(S)
        -- 0x00053e48 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x00053e4c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x200)
        -- 0x00053e50 BEQ
        if S.R14 == S.R0 then S.pc = 0x53e5c else S.pc = 0x53e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e48] = 3

EsoDoom.AotBlocks[0x53e54] = function(S)
        -- 0x00053e54 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053e58 JAL
        S.pc = 0x53d74
        return
end
EsoDoom.AotBlockInsnCounts[0x53e54] = 2

EsoDoom.AotBlocks[0x53e5c] = function(S)
        -- 0x00053e5c LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00053e60 JAL
        S.R1 = 0x53e64
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x53e5c] = 2

EsoDoom.AotBlocks[0x53e64] = function(S)
        -- 0x00053e64 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00053e68 JAL
        S.pc = 0x53d74
        return
end
EsoDoom.AotBlockInsnCounts[0x53e64] = 2

EsoDoom.AotBlocks[0x53e80] = function(S)
        -- 0x00053e80 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053e84 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053e88 BEQ
        if S.R15 == S.R0 then S.pc = 0x53ea8 else S.pc = 0x53e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e80] = 3

EsoDoom.AotBlocks[0x53e8c] = function(S)
        -- 0x00053e8c BEQ
        if S.R12 == S.R0 then S.pc = 0x53f1c else S.pc = 0x53e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e8c] = 1

EsoDoom.AotBlocks[0x53e90] = function(S)
        -- 0x00053e90 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053e94 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00053e98 BEQ
        if S.R15 == S.R14 then S.pc = 0x53f18 else S.pc = 0x53e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e90] = 3

EsoDoom.AotBlocks[0x53e9c] = function(S)
        -- 0x00053e9c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053ea0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053ea4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53e8c else S.pc = 0x53ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53e9c] = 3

EsoDoom.AotBlocks[0x53ea8] = function(S)
        -- 0x00053ea8 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00053eac BGEU
        if S.R16 >= S.R12 then S.pc = 0x53efc else S.pc = 0x53eb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ea8] = 2

EsoDoom.AotBlocks[0x53eb0] = function(S)
        -- 0x00053eb0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053eb4 SLLI
        S.R15 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00053eb8 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00053ebc SLLI
        S.R15 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00053ec0 LUI
        S.R6 = 0xfeff0000
        -- 0x00053ec4 LUI
        S.R17 = 0x80808000
        -- 0x00053ec8 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00053ecc ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00053ed0 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00053ed4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053ed8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053edc ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053ee0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053ee4 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053ee8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053eec BNE
        if S.R15 ~= S.R0 then S.pc = 0x53f00 else S.pc = 0x53ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53eb0] = 16

EsoDoom.AotBlocks[0x53ed4] = function(S)
        -- 0x00053ed4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053ed8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00053edc ADD
        S.R13 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00053ee0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053ee4 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x00053ee8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00053eec BNE
        if S.R15 ~= S.R0 then S.pc = 0x53f00 else S.pc = 0x53ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ed4] = 7

EsoDoom.AotBlocks[0x53ef0] = function(S)
        -- 0x00053ef0 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x00053ef4 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00053ef8 BLTU
        if S.R16 < S.R12 then S.pc = 0x53ed4 else S.pc = 0x53efc end
        return
end
EsoDoom.AotBlockInsnCounts[0x53ef0] = 3

EsoDoom.AotBlocks[0x53efc] = function(S)
        -- 0x00053efc BEQ
        if S.R12 == S.R0 then S.pc = 0x53f1c else S.pc = 0x53f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53efc] = 1

EsoDoom.AotBlocks[0x53f00] = function(S)
        -- 0x00053f00 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00053f04 JAL
        S.pc = 0x53f10
        return
end
EsoDoom.AotBlockInsnCounts[0x53f00] = 2

EsoDoom.AotBlocks[0x53f08] = function(S)
        -- 0x00053f08 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053f0c BEQ
        if S.R10 == S.R12 then S.pc = 0x53f1c else S.pc = 0x53f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f08] = 2

EsoDoom.AotBlocks[0x53f10] = function(S)
        -- 0x00053f10 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f14 BNE
        if S.R15 ~= S.R14 then S.pc = 0x53f08 else S.pc = 0x53f18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f10] = 2

EsoDoom.AotBlocks[0x53f18] = function(S)
        -- 0x00053f18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f18] = 1

EsoDoom.AotBlocks[0x53f1c] = function(S)
        -- 0x00053f1c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00053f20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f1c] = 2

EsoDoom.AotBlocks[0x53f24] = function(S)
        -- 0x00053f24 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00053f28 AUIPC
        S.R16 = 0x47bf28
        -- 0x00053f2c ADDI
        S.R16 = BitAnd((S.R16 + (1625)), 0xFFFFFFFF)
        -- 0x00053f30 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00053f34 JAL
        S.pc = 0x53f48
        return
end
EsoDoom.AotBlockInsnCounts[0x53f24] = 5

EsoDoom.AotBlocks[0x53f38] = function(S)
        -- 0x00053f38 BNE
        if S.R15 ~= S.R10 then S.pc = 0x53f88 else S.pc = 0x53f3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f38] = 1

EsoDoom.AotBlocks[0x53f3c] = function(S)
        -- 0x00053f3c BEQ
        if S.R10 == S.R0 then S.pc = 0x53f84 else S.pc = 0x53f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f3c] = 1

EsoDoom.AotBlocks[0x53f40] = function(S)
        -- 0x00053f40 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00053f44 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00053f48 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f4c ADD
        S.R14 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00053f50 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00053f58 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53f60 else S.pc = 0x53f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f40] = 7

EsoDoom.AotBlocks[0x53f48] = function(S)
        -- 0x00053f48 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f4c ADD
        S.R14 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00053f50 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00053f58 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53f60 else S.pc = 0x53f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f48] = 5

EsoDoom.AotBlocks[0x53f5c] = function(S)
        -- 0x00053f5c ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00053f60 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f64 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00053f68 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f6c SUB
        S.R17 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00053f70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00053f74 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53f38 else S.pc = 0x53f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f5c] = 7

EsoDoom.AotBlocks[0x53f60] = function(S)
        -- 0x00053f60 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f64 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00053f68 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053f6c SUB
        S.R17 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00053f70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x3)
        -- 0x00053f74 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53f38 else S.pc = 0x53f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f60] = 6

EsoDoom.AotBlocks[0x53f74] = function(S)
        -- 0x00053f74 BNE
        if S.R14 ~= S.R12 then S.pc = 0x53f38 else S.pc = 0x53f78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f74] = 1

EsoDoom.AotBlocks[0x53f78] = function(S)
        -- 0x00053f78 ADDI
        S.R14 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x00053f7c SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00053f80 BEQ
        if S.R15 == S.R14 then S.pc = 0x53f40 else S.pc = 0x53f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f78] = 3

EsoDoom.AotBlocks[0x53f84] = function(S)
        -- 0x00053f84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f84] = 1

EsoDoom.AotBlocks[0x53f88] = function(S)
        -- 0x00053f88 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00053f8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f88] = 2

EsoDoom.AotBlocks[0x53f90] = function(S)
        -- 0x00053f90 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053f94 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053f98 BEQ
        if S.R13 == S.R0 then S.pc = 0x54058 else S.pc = 0x53f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f90] = 3

EsoDoom.AotBlocks[0x53f9c] = function(S)
        -- 0x00053f9c BEQ
        if S.R15 == S.R0 then S.pc = 0x53fb8 else S.pc = 0x53fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53f9c] = 1

EsoDoom.AotBlocks[0x53fa0] = function(S)
        -- 0x00053fa0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00053fa4 BEQ
        if S.R15 == S.R0 then S.pc = 0x54050 else S.pc = 0x53fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fa0] = 2

EsoDoom.AotBlocks[0x53fa8] = function(S)
        -- 0x00053fa8 BEQ
        if S.R15 == S.R13 then S.pc = 0x54054 else S.pc = 0x53fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fa8] = 1

EsoDoom.AotBlocks[0x53fac] = function(S)
        -- 0x00053fac ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00053fb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x00053fb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x53fa0 else S.pc = 0x53fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fac] = 3

EsoDoom.AotBlocks[0x53fb8] = function(S)
        -- 0x00053fb8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00053fbc SLLI
        S.R17 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00053fc0 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00053fc4 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00053fc8 SLLI
        S.R15 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00053fcc ADD
        S.R17 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x00053fd0 LUI
        S.R16 = 0xfeff0000
        -- 0x00053fd4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00053fd8 ADDI
        S.R16 = BitAnd((S.R16 + (-257)), 0xFFFFFFFF)
        -- 0x00053fdc ADD
        S.R11 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00053fe0 XORI
        S.R12 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053fe4 ADD
        S.R15 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x00053fe8 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00053fec AND
        S.R12 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00053ff0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x00053ff4 LUI
        S.R6 = 0x80808000
        -- 0x00053ff8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00053ffc ADDI
        S.R6 = BitAnd((S.R6 + (128)), 0xFFFFFFFF)
        -- 0x00054000 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x00054004 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54048 else S.pc = 0x54008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x53fb8] = 20

EsoDoom.AotBlocks[0x54000] = function(S)
        -- 0x00054000 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x00054004 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54048 else S.pc = 0x54008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54000] = 2

EsoDoom.AotBlocks[0x54008] = function(S)
        -- 0x00054008 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0005400c ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054010 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00054014 XORI
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054018 ADD
        S.R12 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x0005401c ADD
        S.R15 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x00054020 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054024 AND
        S.R12 = EsoDoom.BitAnd(S.R11, S.R12)
        -- 0x00054028 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0005402c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00054030 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x00054034 BEQ
        if S.R15 == S.R0 then S.pc = 0x54008 else S.pc = 0x54038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54008] = 12

EsoDoom.AotBlocks[0x54038] = function(S)
        -- 0x00054038 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005403c BEQ
        if S.R15 == S.R0 then S.pc = 0x54050 else S.pc = 0x54040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54038] = 2

EsoDoom.AotBlocks[0x54040] = function(S)
        -- 0x00054040 BEQ
        if S.R13 == S.R15 then S.pc = 0x540cc else S.pc = 0x54044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54040] = 1

EsoDoom.AotBlocks[0x54044] = function(S)
        -- 0x00054044 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054048 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005404c BNE
        if S.R15 ~= S.R0 then S.pc = 0x54040 else S.pc = 0x54050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54044] = 3

EsoDoom.AotBlocks[0x54048] = function(S)
        -- 0x00054048 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005404c BNE
        if S.R15 ~= S.R0 then S.pc = 0x54040 else S.pc = 0x54050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54048] = 2

EsoDoom.AotBlocks[0x54050] = function(S)
        -- 0x00054050 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54050] = 2

EsoDoom.AotBlocks[0x54054] = function(S)
        -- 0x00054054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54054] = 1

EsoDoom.AotBlocks[0x54058] = function(S)
        -- 0x00054058 BEQ
        if S.R15 == S.R0 then S.pc = 0x54070 else S.pc = 0x5405c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54058] = 1

EsoDoom.AotBlocks[0x5405c] = function(S)
        -- 0x0005405c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054060 BEQ
        if S.R15 == S.R0 then S.pc = 0x54054 else S.pc = 0x54064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5405c] = 2

EsoDoom.AotBlocks[0x54064] = function(S)
        -- 0x00054064 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00054068 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0005406c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5405c else S.pc = 0x54070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54064] = 3

EsoDoom.AotBlocks[0x54070] = function(S)
        -- 0x00054070 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054074 LUI
        S.R12 = 0xfeff0000
        -- 0x00054078 ADDI
        S.R12 = BitAnd((S.R12 + (-257)), 0xFFFFFFFF)
        -- 0x0005407c ADD
        S.R15 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054080 LUI
        S.R13 = 0x80808000
        -- 0x00054084 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054088 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0005408c ADDI
        S.R13 = BitAnd((S.R13 + (128)), 0xFFFFFFFF)
        -- 0x00054090 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00054094 BNE
        if S.R15 ~= S.R0 then S.pc = 0x540b4 else S.pc = 0x54098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54070] = 10

EsoDoom.AotBlocks[0x54098] = function(S)
        -- 0x00054098 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x0005409c ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000540a0 ADD
        S.R15 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000540a4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000540a8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000540ac AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000540b0 BEQ
        if S.R15 == S.R0 then S.pc = 0x54098 else S.pc = 0x540b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54098] = 7

EsoDoom.AotBlocks[0x540b4] = function(S)
        -- 0x000540b4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x54054 else S.pc = 0x540bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x540b4] = 2

EsoDoom.AotBlocks[0x540bc] = function(S)
        -- 0x000540bc LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540c0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000540c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x540bc else S.pc = 0x540c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540bc] = 3

EsoDoom.AotBlocks[0x540c8] = function(S)
        -- 0x000540c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540c8] = 1

EsoDoom.AotBlocks[0x540cc] = function(S)
        -- 0x000540cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540cc] = 1

EsoDoom.AotBlocks[0x540d0] = function(S)
        -- 0x000540d0 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000540d4 BEQ
        if S.R12 == S.R0 then S.pc = 0x5412c else S.pc = 0x540d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540d0] = 2

EsoDoom.AotBlocks[0x540d8] = function(S)
        -- 0x000540d8 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000540dc AUIPC
        S.R17 = 0x47c0dc
        -- 0x000540e0 ADDI
        S.R17 = BitAnd((S.R17 + (1189)), 0xFFFFFFFF)
        -- 0x000540e4 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000540e8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540ec ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000540f0 ADD
        S.R13 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000540f4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540f8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000540fc BNE
        if S.R13 ~= S.R16 then S.pc = 0x54104 else S.pc = 0x54100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540d8] = 10

EsoDoom.AotBlocks[0x540e8] = function(S)
        -- 0x000540e8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540ec ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000540f0 ADD
        S.R13 = BitAnd((S.R17 + S.R15), 0xFFFFFFFF)
        -- 0x000540f4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000540f8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x000540fc BNE
        if S.R13 ~= S.R16 then S.pc = 0x54104 else S.pc = 0x54100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x540e8] = 6

EsoDoom.AotBlocks[0x54100] = function(S)
        -- 0x00054100 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00054104 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054108 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005410c ADD
        S.R13 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x00054110 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054114 SUB
        S.R6 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00054118 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0005411c BEQ
        if S.R13 == S.R16 then S.pc = 0x5413c else S.pc = 0x54120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54100] = 8

EsoDoom.AotBlocks[0x54104] = function(S)
        -- 0x00054104 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054108 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005410c ADD
        S.R13 = BitAnd((S.R17 + S.R10), 0xFFFFFFFF)
        -- 0x00054110 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054114 SUB
        S.R6 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00054118 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0005411c BEQ
        if S.R13 == S.R16 then S.pc = 0x5413c else S.pc = 0x54120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54104] = 7

EsoDoom.AotBlocks[0x54120] = function(S)
        -- 0x00054120 BNE
        if S.R15 ~= S.R10 then S.pc = 0x54134 else S.pc = 0x54124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54120] = 1

EsoDoom.AotBlocks[0x54124] = function(S)
        -- 0x00054124 BEQ
        if S.R10 == S.R0 then S.pc = 0x54138 else S.pc = 0x54128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54124] = 1

EsoDoom.AotBlocks[0x54128] = function(S)
        -- 0x00054128 BNE
        if S.R14 ~= S.R12 then S.pc = 0x540e8 else S.pc = 0x5412c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54128] = 1

EsoDoom.AotBlocks[0x5412c] = function(S)
        -- 0x0005412c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054130 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5412c] = 2

EsoDoom.AotBlocks[0x54134] = function(S)
        -- 0x00054134 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00054138 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54134] = 2

EsoDoom.AotBlocks[0x54138] = function(S)
        -- 0x00054138 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54138] = 1

EsoDoom.AotBlocks[0x5413c] = function(S)
        -- 0x0005413c ADDI
        S.R13 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x00054140 SUB
        S.R10 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00054144 BEQ
        if S.R15 == S.R13 then S.pc = 0x54128 else S.pc = 0x54148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5413c] = 3

EsoDoom.AotBlocks[0x54148] = function(S)
        -- 0x00054148 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54148] = 1

EsoDoom.AotBlocks[0x5414c] = function(S)
        -- 0x0005414c BEQ
        if S.R12 == S.R0 then S.pc = 0x541e0 else S.pc = 0x54150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5414c] = 1

EsoDoom.AotBlocks[0x54150] = function(S)
        -- 0x00054150 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x00054154 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00054158 BNE
        if S.R15 ~= S.R0 then S.pc = 0x541ac else S.pc = 0x5415c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54150] = 3

EsoDoom.AotBlocks[0x5415c] = function(S)
        -- 0x0005415c LUI
        S.R6 = 0xfeff0000
        -- 0x00054160 LUI
        S.R17 = 0x80808000
        -- 0x00054164 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00054168 ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x0005416c ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x00054170 BLTU
        if S.R28 < S.R12 then S.pc = 0x54190 else S.pc = 0x54174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5415c] = 6

EsoDoom.AotBlocks[0x54174] = function(S)
        -- 0x00054174 JAL
        S.pc = 0x541ac
        return
end
EsoDoom.AotBlockInsnCounts[0x54174] = 1

EsoDoom.AotBlocks[0x54178] = function(S)
        -- 0x00054178 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0005417c BEQ
        if S.R12 == S.R0 then S.pc = 0x541e0 else S.pc = 0x54180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54178] = 2

EsoDoom.AotBlocks[0x54180] = function(S)
        -- 0x00054180 BNE
        if S.R15 ~= S.R0 then S.pc = 0x541e0 else S.pc = 0x54184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54180] = 1

EsoDoom.AotBlocks[0x54184] = function(S)
        -- 0x00054184 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00054188 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005418c BGEU
        if S.R28 >= S.R12 then S.pc = 0x541ac else S.pc = 0x54190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54184] = 3

EsoDoom.AotBlocks[0x54190] = function(S)
        -- 0x00054190 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00054194 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054198 ADD
        S.R15 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x0005419c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000541a0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x000541a4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x000541a8 BEQ
        if S.R14 == S.R13 then S.pc = 0x54178 else S.pc = 0x541ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x54190] = 7

EsoDoom.AotBlocks[0x541ac] = function(S)
        -- 0x000541ac LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541b0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541b4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000541b8 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000541bc BEQ
        if S.R15 == S.R14 then S.pc = 0x541d8 else S.pc = 0x541c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541ac] = 5

EsoDoom.AotBlocks[0x541c0] = function(S)
        -- 0x000541c0 JAL
        S.pc = 0x541e8
        return
end
EsoDoom.AotBlockInsnCounts[0x541c0] = 1

EsoDoom.AotBlocks[0x541c4] = function(S)
        -- 0x000541c4 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x000541c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x541e0 else S.pc = 0x541cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x541c4] = 2

EsoDoom.AotBlocks[0x541cc] = function(S)
        -- 0x000541cc LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541d0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000541d4 BNE
        if S.R15 ~= S.R14 then S.pc = 0x541e8 else S.pc = 0x541d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541cc] = 3

EsoDoom.AotBlocks[0x541d8] = function(S)
        -- 0x000541d8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000541dc BNE
        if S.R10 ~= S.R12 then S.pc = 0x541c4 else S.pc = 0x541e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541d8] = 2

EsoDoom.AotBlocks[0x541e0] = function(S)
        -- 0x000541e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000541e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541e0] = 2

EsoDoom.AotBlocks[0x541e8] = function(S)
        -- 0x000541e8 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000541ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541e8] = 2

EsoDoom.AotBlocks[0x541f0] = function(S)
        -- 0x000541f0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000541f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x000541f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54204 else S.pc = 0x541fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x541f0] = 3

EsoDoom.AotBlocks[0x541fc] = function(S)
        -- 0x000541fc SLTIU
        S.R15 = (S.R12 < 0x4) and 1 or 0
        -- 0x00054200 BEQ
        if S.R15 == S.R0 then S.pc = 0x5424c else S.pc = 0x54204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x541fc] = 2

EsoDoom.AotBlocks[0x54204] = function(S)
        -- 0x00054204 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054208 JAL
        S.pc = 0x54224
        return
end
EsoDoom.AotBlockInsnCounts[0x54204] = 2

EsoDoom.AotBlocks[0x5420c] = function(S)
        -- 0x0005420c LBU
        do local a = S.R11 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00054210 ADDI
        S.R16 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00054214 SB
        do local a = S.R15 + (-1)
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
        -- 0x00054218 BEQ
        if S.R13 == S.R0 then S.pc = 0x54234 else S.pc = 0x5421c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5420c] = 4

EsoDoom.AotBlocks[0x5421c] = function(S)
        -- 0x0005421c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054220 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00054224 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054228 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005422c BNE
        if S.R12 ~= S.R0 then S.pc = 0x5420c else S.pc = 0x54230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5421c] = 5

EsoDoom.AotBlocks[0x54224] = function(S)
        -- 0x00054224 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00054228 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005422c BNE
        if S.R12 ~= S.R0 then S.pc = 0x5420c else S.pc = 0x54230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54224] = 3

EsoDoom.AotBlocks[0x54230] = function(S)
        -- 0x00054230 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54230] = 1

EsoDoom.AotBlocks[0x54234] = function(S)
        -- 0x00054234 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00054238 BEQ
        if S.R16 == S.R0 then S.pc = 0x54294 else S.pc = 0x5423c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54234] = 2

EsoDoom.AotBlocks[0x5423c] = function(S)
        -- 0x0005423c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00054240 SB
        do local a = S.R15 + (-1)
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
        -- 0x00054244 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5423c else S.pc = 0x54248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5423c] = 3

EsoDoom.AotBlocks[0x54248] = function(S)
        -- 0x00054248 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54248] = 1

EsoDoom.AotBlocks[0x5424c] = function(S)
        -- 0x0005424c LUI
        S.R6 = 0xfeff0000
        -- 0x00054250 LUI
        S.R17 = 0x80808000
        -- 0x00054254 ADDI
        S.R6 = BitAnd((S.R6 + (-257)), 0xFFFFFFFF)
        -- 0x00054258 ADDI
        S.R17 = BitAnd((S.R17 + (128)), 0xFFFFFFFF)
        -- 0x0005425c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054260 ADDI
        S.R28 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00054264 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054268 ADD
        S.R15 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0005426c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054270 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054274 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054278 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54224 else S.pc = 0x5427c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5424c] = 12

EsoDoom.AotBlocks[0x54264] = function(S)
        -- 0x00054264 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00054268 ADD
        S.R15 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0005426c XORI
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x00054270 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x00054274 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R17)
        -- 0x00054278 BNE
        if S.R15 ~= S.R0 then S.pc = 0x54224 else S.pc = 0x5427c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54264] = 6

EsoDoom.AotBlocks[0x5427c] = function(S)
        -- 0x0005427c ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x00054280 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x00054284 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00054288 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005428c BLTU
        if S.R28 < S.R12 then S.pc = 0x54264 else S.pc = 0x54290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5427c] = 5

EsoDoom.AotBlocks[0x54290] = function(S)
        -- 0x00054290 JAL
        S.pc = 0x54224
        return
end
EsoDoom.AotBlockInsnCounts[0x54290] = 1

EsoDoom.AotBlocks[0x54294] = function(S)
        -- 0x00054294 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54294] = 1

EsoDoom.AotBlocks[0x54298] = function(S)
        -- 0x00054298 AUIPC
        S.R10 = 0x491298
        -- 0x0005429c LBU
        do local a = S.R10 + (112); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000542a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54298] = 3

EsoDoom.AotBlocks[0x542a4] = function(S)
        -- 0x000542a4 AUIPC
        S.R10 = 0x4912a4
        -- 0x000542a8 ADDI
        S.R10 = BitAnd((S.R10 + (44)), 0xFFFFFFFF)
        -- 0x000542ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542a4] = 3

EsoDoom.AotBlocks[0x542b0] = function(S)
        -- 0x000542b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000542b4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000542b8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000542bc ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000542c0 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000542c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000542c8 JAL
        S.R1 = 0x542cc
        S.pc = 0x634cc
        return
end
EsoDoom.AotBlockInsnCounts[0x542b0] = 7

EsoDoom.AotBlocks[0x542cc] = function(S)
        -- 0x000542cc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000542d0 BEQ
        if S.R10 == S.R15 then S.pc = 0x542e4 else S.pc = 0x542d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542cc] = 2

EsoDoom.AotBlocks[0x542d4] = function(S)
        -- 0x000542d4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000542d8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000542dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000542e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542d4] = 4

EsoDoom.AotBlocks[0x542e4] = function(S)
        -- 0x000542e4 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000542e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x542d4 else S.pc = 0x542ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x542e4] = 2

EsoDoom.AotBlocks[0x542ec] = function(S)
        -- 0x000542ec LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000542f0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000542f4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000542f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000542fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x542ec] = 5

EsoDoom.AotBlocks[0x54300] = function(S)
        -- 0x00054300 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054304 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054308 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005430c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054310 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054314 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054318 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005431c SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054320 JAL
        S.R1 = 0x54324
        S.pc = 0x6353c
        return
end
EsoDoom.AotBlockInsnCounts[0x54300] = 9

EsoDoom.AotBlocks[0x54324] = function(S)
        -- 0x00054324 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054328 BEQ
        if S.R10 == S.R15 then S.pc = 0x5433c else S.pc = 0x5432c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54324] = 2

EsoDoom.AotBlocks[0x5432c] = function(S)
        -- 0x0005432c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054330 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054334 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5432c] = 4

EsoDoom.AotBlocks[0x5433c] = function(S)
        -- 0x0005433c LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054340 BEQ
        if S.R15 == S.R0 then S.pc = 0x5432c else S.pc = 0x54344 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5433c] = 2

EsoDoom.AotBlocks[0x54344] = function(S)
        -- 0x00054344 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054348 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005434c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054350 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054354 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54344] = 5

EsoDoom.AotBlocks[0x54358] = function(S)
        -- 0x00054358 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005435c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054360 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054364 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054368 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005436c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054370 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054374 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054378 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005437c JAL
        S.R1 = 0x54380
        S.pc = 0x636c0
        return
end
EsoDoom.AotBlockInsnCounts[0x54358] = 10

EsoDoom.AotBlocks[0x54380] = function(S)
        -- 0x00054380 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054384 BEQ
        if S.R10 == S.R15 then S.pc = 0x54398 else S.pc = 0x54388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54380] = 2

EsoDoom.AotBlocks[0x54388] = function(S)
        -- 0x00054388 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005438c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054390 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054394 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54388] = 4

EsoDoom.AotBlocks[0x54398] = function(S)
        -- 0x00054398 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005439c BEQ
        if S.R15 == S.R0 then S.pc = 0x54388 else S.pc = 0x543a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54398] = 2

EsoDoom.AotBlocks[0x543a0] = function(S)
        -- 0x000543a0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543a4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000543a8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000543ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000543b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543a0] = 5

EsoDoom.AotBlocks[0x543b4] = function(S)
        -- 0x000543b4 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000543b8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000543bc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000543c0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000543c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000543c8 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000543cc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000543d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000543d4 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000543d8 JAL
        S.R1 = 0x543dc
        S.pc = 0x63700
        return
end
EsoDoom.AotBlockInsnCounts[0x543b4] = 10

EsoDoom.AotBlocks[0x543dc] = function(S)
        -- 0x000543dc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000543e0 BEQ
        if S.R10 == S.R15 then S.pc = 0x543f4 else S.pc = 0x543e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543dc] = 2

EsoDoom.AotBlocks[0x543e4] = function(S)
        -- 0x000543e4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000543e8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000543ec ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000543f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543e4] = 4

EsoDoom.AotBlocks[0x543f4] = function(S)
        -- 0x000543f4 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000543f8 BEQ
        if S.R15 == S.R0 then S.pc = 0x543e4 else S.pc = 0x543fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x543f4] = 2

EsoDoom.AotBlocks[0x543fc] = function(S)
        -- 0x000543fc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054400 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054404 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054408 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005440c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x543fc] = 5

EsoDoom.AotBlocks[0x54410] = function(S)
        -- 0x00054410 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054414 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054418 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005441c ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054420 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054424 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00054428 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005442c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054430 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054434 JAL
        S.R1 = 0x54438
        S.pc = 0x63740
        return
end
EsoDoom.AotBlockInsnCounts[0x54410] = 10

EsoDoom.AotBlocks[0x54438] = function(S)
        -- 0x00054438 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005443c BEQ
        if S.R10 == S.R15 then S.pc = 0x54450 else S.pc = 0x54440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54438] = 2

EsoDoom.AotBlocks[0x54440] = function(S)
        -- 0x00054440 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054444 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054448 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005444c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54440] = 4

EsoDoom.AotBlocks[0x54450] = function(S)
        -- 0x00054450 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054454 BEQ
        if S.R15 == S.R0 then S.pc = 0x54440 else S.pc = 0x54458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54450] = 2

EsoDoom.AotBlocks[0x54458] = function(S)
        -- 0x00054458 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005445c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054460 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054464 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054468 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54458] = 5

EsoDoom.AotBlocks[0x5446c] = function(S)
        -- 0x0005446c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00054470 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00054474 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00054478 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005447c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00054480 JAL
        S.R1 = 0x54484
        S.pc = 0x5e20c
        return
end
EsoDoom.AotBlockInsnCounts[0x5446c] = 6

EsoDoom.AotBlocks[0x54484] = function(S)
        -- 0x00054484 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054488 BEQ
        if S.R10 == S.R15 then S.pc = 0x544a4 else S.pc = 0x5448c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54484] = 2

EsoDoom.AotBlocks[0x5448c] = function(S)
        -- 0x0005448c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054490 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00054494 JAL
        S.R1 = 0x54498
        S.pc = 0x54504
        return
end
EsoDoom.AotBlockInsnCounts[0x5448c] = 3

EsoDoom.AotBlocks[0x54498] = function(S)
        -- 0x00054498 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005449c SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x000544a0 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x000544a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000544a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000544ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000544b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54498] = 7

EsoDoom.AotBlocks[0x544a4] = function(S)
        -- 0x000544a4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000544a8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000544ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000544b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544a4] = 4

EsoDoom.AotBlocks[0x544b4] = function(S)
        -- 0x000544b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000544b8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000544bc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000544c0 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000544c4 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x000544c8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000544cc JAL
        S.R1 = 0x544d0
        S.pc = 0x63780
        return
end
EsoDoom.AotBlockInsnCounts[0x544b4] = 7

EsoDoom.AotBlocks[0x544d0] = function(S)
        -- 0x000544d0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000544d4 BEQ
        if S.R10 == S.R15 then S.pc = 0x544e8 else S.pc = 0x544d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544d0] = 2

EsoDoom.AotBlocks[0x544d8] = function(S)
        -- 0x000544d8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000544dc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000544e0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000544e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544d8] = 4

EsoDoom.AotBlocks[0x544e8] = function(S)
        -- 0x000544e8 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x000544ec BEQ
        if S.R15 == S.R0 then S.pc = 0x544d8 else S.pc = 0x544f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544e8] = 2

EsoDoom.AotBlocks[0x544f0] = function(S)
        -- 0x000544f0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000544f4 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000544f8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000544fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x544f0] = 5

EsoDoom.AotBlocks[0x54504] = function(S)
        -- 0x00054504 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054508 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005450c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054510 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054514 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054518 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005451c JAL
        S.R1 = 0x54520
        S.pc = 0x637fc
        return
end
EsoDoom.AotBlockInsnCounts[0x54504] = 7

EsoDoom.AotBlocks[0x54514] = function(S)
        -- 0x00054514 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054518 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005451c JAL
        S.R1 = 0x54520
        S.pc = 0x637fc
        return
end
EsoDoom.AotBlockInsnCounts[0x54514] = 3

EsoDoom.AotBlocks[0x54520] = function(S)
        -- 0x00054520 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054524 BEQ
        if S.R10 == S.R15 then S.pc = 0x54538 else S.pc = 0x54528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54520] = 2

EsoDoom.AotBlocks[0x54528] = function(S)
        -- 0x00054528 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005452c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00054530 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054534 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54528] = 4

EsoDoom.AotBlocks[0x54538] = function(S)
        -- 0x00054538 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005453c BEQ
        if S.R15 == S.R0 then S.pc = 0x54528 else S.pc = 0x54540 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54538] = 2

EsoDoom.AotBlocks[0x54540] = function(S)
        -- 0x00054540 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054544 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00054548 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005454c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054550 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54540] = 5

EsoDoom.AotBlocks[0x54554] = function(S)
        -- 0x00054554 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00054558 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005455c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054560 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00054564 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00054568 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005456c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00054570 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00054574 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x00054578 JAL
        S.R1 = 0x5457c
        S.pc = 0x6383c
        return
end
EsoDoom.AotBlockInsnCounts[0x54554] = 10

EsoDoom.AotBlocks[0x5457c] = function(S)
        -- 0x0005457c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00054580 BEQ
        if S.R10 == S.R15 then S.pc = 0x54594 else S.pc = 0x54584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5457c] = 2

EsoDoom.AotBlocks[0x54584] = function(S)
        -- 0x00054584 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054588 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005458c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054590 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54584] = 4

EsoDoom.AotBlocks[0x54594] = function(S)
        -- 0x00054594 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x00054598 BEQ
        if S.R15 == S.R0 then S.pc = 0x54584 else S.pc = 0x5459c end
        return
end
EsoDoom.AotBlockInsnCounts[0x54594] = 2

EsoDoom.AotBlocks[0x5459c] = function(S)
        -- 0x0005459c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000545a0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000545a4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000545a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000545ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5459c] = 5

EsoDoom.AotBlocks[0x545b0] = function(S)
        -- 0x000545b0 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000545b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545b0] = 2

EsoDoom.AotBlocks[0x545b8] = function(S)
        -- 0x000545b8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000545bc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000545c0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000545c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000545c8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000545cc AUIPC
        S.R18 = 0x4845cc
        -- 0x000545d0 ADDI
        S.R18 = BitAnd((S.R18 + (-1484)), 0xFFFFFFFF)
        -- 0x000545d4 AUIPC
        S.R8 = 0x4845d4
        -- 0x000545d8 ADDI
        S.R8 = BitAnd((S.R8 + (-1492)), 0xFFFFFFFF)
        -- 0x000545dc BEQ
        if S.R18 == S.R8 then S.pc = 0x54600 else S.pc = 0x545e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545b8] = 10

EsoDoom.AotBlocks[0x545e0] = function(S)
        -- 0x000545e0 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x000545e4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000545e8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000545ec LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000545f0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000545f4 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x000545f8 JALR
        do local t = S.R15 + (0); S.R1 = 0x545fc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x545e0] = 7

EsoDoom.AotBlocks[0x54600] = function(S)
        -- 0x00054600 AUIPC
        S.R18 = 0x484600
        -- 0x00054604 ADDI
        S.R18 = BitAnd((S.R18 + (-1528)), 0xFFFFFFFF)
        -- 0x00054608 AUIPC
        S.R8 = 0x484608
        -- 0x0005460c ADDI
        S.R8 = BitAnd((S.R8 + (-1544)), 0xFFFFFFFF)
        -- 0x00054610 BEQ
        if S.R18 == S.R8 then S.pc = 0x54634 else S.pc = 0x54614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54600] = 5

EsoDoom.AotBlocks[0x54614] = function(S)
        -- 0x00054614 SUB
        S.R18 = BitAnd((S.R18 - S.R8), 0xFFFFFFFF)
        -- 0x00054618 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005461c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00054620 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054624 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00054628 ADDI
        S.R8 = BitAnd((S.R8 + (4)), 0xFFFFFFFF)
        -- 0x0005462c JALR
        do local t = S.R15 + (0); S.R1 = 0x54630; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54614] = 7

EsoDoom.AotBlocks[0x54634] = function(S)
        -- 0x00054634 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00054638 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005463c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00054640 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00054644 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00054648 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54634] = 6

EsoDoom.AotBlocks[0x5464c] = function(S)
        -- 0x0005464c AUIPC
        S.R15 = 0x48464c
        -- 0x00054650 ADDI
        S.R15 = BitAnd((S.R15 + (-1600)), 0xFFFFFFFF)
        -- 0x00054654 AUIPC
        S.R14 = 0x484654
        -- 0x00054658 ADDI
        S.R14 = BitAnd((S.R14 + (-1612)), 0xFFFFFFFF)
        -- 0x0005465c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00054660 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00054664 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00054668 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005466c SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00054670 BEQ
        if S.R9 == S.R0 then S.pc = 0x5469c else S.pc = 0x54674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5464c] = 10

EsoDoom.AotBlocks[0x54674] = function(S)
        -- 0x00054674 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00054678 AUIPC
        S.R8 = 0x484678
        -- 0x0005467c ADDI
        S.R8 = BitAnd((S.R8 + (-1652)), 0xFFFFFFFF)
        -- 0x00054680 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00054684 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00054688 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005468c ADDI
        S.R8 = BitAnd((S.R8 + (-4)), 0xFFFFFFFF)
        -- 0x00054690 JALR
        do local t = S.R15 + (0); S.R1 = 0x54694; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x54674] = 8

EsoDoom.AotBlocks[0x5469c] = function(S)
        -- 0x0005469c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000546a0 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000546a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000546a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5469c] = 4

EsoDoom.AotBlocks[0x546ac] = function(S)
        -- 0x000546ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546ac] = 1

EsoDoom.AotBlocks[0x546b0] = function(S)
        -- 0x000546b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546b0] = 1

EsoDoom.AotBlocks[0x546b4] = function(S)
        -- 0x000546b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546b4] = 1

EsoDoom.AotBlocks[0x546b8] = function(S)
        -- 0x000546b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546b8] = 1

EsoDoom.AotBlocks[0x546bc] = function(S)
        -- 0x000546bc ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000546c0 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x000546c4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000546c8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000546cc JAL
        S.pc = 0x5e164
        return
end
EsoDoom.AotBlockInsnCounts[0x546bc] = 5

EsoDoom.AotBlocks[0x546d0] = function(S)
        -- 0x000546d0 BGEU
        if S.R11 >= S.R10 then S.pc = 0x546fc else S.pc = 0x546d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x546d0] = 1

EsoDoom.AotBlocks[0x546d4] = function(S)
        -- 0x000546d4 ADD
        S.R15 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x000546d8 BGEU
        if S.R10 >= S.R15 then S.pc = 0x546fc else S.pc = 0x546dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x546d4] = 2

