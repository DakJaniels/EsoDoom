-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x5560c] = function(S)
        -- 0x0005560c SUB
        S.R15 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x00055610 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055614 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00055618 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005561c SUB
        S.R25 = BitAnd((S.R25 - S.R22), 0xFFFFFFFF)
        -- 0x00055620 BGEU
        if S.R15 >= S.R18 then S.pc = 0x55458 else S.pc = 0x55624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5560c] = 6

EsoDoom.AotBlocks[0x55624] = function(S)
        -- 0x00055624 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055628 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x0005562c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055630 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055634 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x00055638 JAL
        S.R1 = 0x5563c
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x55624] = 6

EsoDoom.AotBlocks[0x55628] = function(S)
        -- 0x00055628 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x0005562c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055630 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055634 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x00055638 JAL
        S.R1 = 0x5563c
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x55628] = 5

EsoDoom.AotBlocks[0x5563c] = function(S)
        -- 0x0005563c LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x00055640 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055644 BEQ
        if S.R10 == S.R0 then S.pc = 0x563f0 else S.pc = 0x55648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5563c] = 3

EsoDoom.AotBlocks[0x55648] = function(S)
        -- 0x00055648 SW
        S.mem[(S.R8 + (56))] = S.R20
        -- 0x0005564c SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055650 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055654 BEQ
        if S.R15 == S.R0 then S.pc = 0x5565c else S.pc = 0x55658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55648] = 4

EsoDoom.AotBlocks[0x55658] = function(S)
        -- 0x00055658 BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x558c8 else S.pc = 0x5565c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55658] = 1

EsoDoom.AotBlocks[0x5565c] = function(S)
        -- 0x0005565c BNE
        if S.R19 ~= S.R0 then S.pc = 0x5595c else S.pc = 0x55660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5565c] = 1

EsoDoom.AotBlocks[0x55660] = function(S)
        -- 0x00055660 LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x00055664 ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x00055668 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005566c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055670 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00055674 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00055678 SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x0005567c ADD
        S.R14 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00055680 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055684 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055688 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005568c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055690 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055694 JAL
        S.R1 = 0x55698
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x55660] = 14

EsoDoom.AotBlocks[0x55684] = function(S)
        -- 0x00055684 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055688 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005568c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055690 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055694 JAL
        S.R1 = 0x55698
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x55684] = 5

EsoDoom.AotBlocks[0x55698] = function(S)
        -- 0x00055698 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005569c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x000556a0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000556a4 BEQ
        if S.R25 == S.R0 then S.pc = 0x562a0 else S.pc = 0x556a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55698] = 4

EsoDoom.AotBlocks[0x556a8] = function(S)
        -- 0x000556a8 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x562a0 else S.pc = 0x556ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556a8] = 1

EsoDoom.AotBlocks[0x556ac] = function(S)
        -- 0x000556ac ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000556b0 BGE
        do local a = S.R16; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x556b8 else S.pc = 0x556b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x556ac] = 2

EsoDoom.AotBlocks[0x556b4] = function(S)
        -- 0x000556b4 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000556b8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000556bc SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x000556c0 SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x000556c4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000556c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55720 else S.pc = 0x556cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x556b4] = 6

EsoDoom.AotBlocks[0x556b8] = function(S)
        -- 0x000556b8 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000556bc SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x000556c0 SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x000556c4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000556c8 BEQ
        if S.R15 == S.R0 then S.pc = 0x55720 else S.pc = 0x556cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x556b8] = 5

EsoDoom.AotBlocks[0x556cc] = function(S)
        -- 0x000556cc BEQ
        if S.R26 == S.R0 then S.pc = 0x56364 else S.pc = 0x556d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x556cc] = 1

EsoDoom.AotBlocks[0x556d0] = function(S)
        -- 0x000556d0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000556d4 ADDI
        S.R12 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000556d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000556dc SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x000556e0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000556e4 JAL
        S.R1 = 0x556e8
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x556d0] = 6

EsoDoom.AotBlocks[0x556e8] = function(S)
        -- 0x000556e8 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000556ec ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000556f0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000556f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000556f8 JAL
        S.R1 = 0x556fc
        S.pc = 0x57bd4
        return
end
EsoDoom.AotBlockInsnCounts[0x556e8] = 5

EsoDoom.AotBlocks[0x556fc] = function(S)
        -- 0x000556fc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055700 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055704 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055708 JAL
        S.R1 = 0x5570c
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x556fc] = 4

EsoDoom.AotBlocks[0x5570c] = function(S)
        -- 0x0005570c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055710 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055714 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055718 SUB
        S.R12 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005571c BNE
        if S.R15 ~= S.R26 then S.pc = 0x55e50 else S.pc = 0x55720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5570c] = 5

EsoDoom.AotBlocks[0x55720] = function(S)
        -- 0x00055720 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055724 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055728 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0005572c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055730 JAL
        S.R1 = 0x55734
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x55720] = 5

EsoDoom.AotBlocks[0x55734] = function(S)
        -- 0x00055734 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055738 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005573c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055740 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055744 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d20 else S.pc = 0x55748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55734] = 5

EsoDoom.AotBlocks[0x55748] = function(S)
        -- 0x00055748 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005574c BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55f38 else S.pc = 0x55750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55748] = 2

EsoDoom.AotBlocks[0x55750] = function(S)
        -- 0x00055750 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055754 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55f38 else S.pc = 0x55758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55750] = 2

EsoDoom.AotBlocks[0x55758] = function(S)
        -- 0x00055758 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005575c SLLI
        S.R13 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x00055760 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55f38 else S.pc = 0x55764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55758] = 3

EsoDoom.AotBlocks[0x55764] = function(S)
        -- 0x00055764 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00055768 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 20), 0xFFFFFFFF)
        -- 0x0005576c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7ff)
        -- 0x00055770 BEQ
        if S.R13 == S.R0 then S.pc = 0x55f38 else S.pc = 0x55774 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55764] = 4

EsoDoom.AotBlocks[0x55774] = function(S)
        -- 0x00055774 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00055778 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005577c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00055780 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055784 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00055788 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x0005578c BEQ
        if S.R15 == S.R0 then S.pc = 0x55e74 else S.pc = 0x55790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55774] = 7

EsoDoom.AotBlocks[0x55784] = function(S)
        -- 0x00055784 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00055788 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x0005578c BEQ
        if S.R15 == S.R0 then S.pc = 0x55e74 else S.pc = 0x55790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55784] = 3

EsoDoom.AotBlocks[0x55790] = function(S)
        -- 0x00055790 ADDI
        S.R13 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x00055794 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5600c else S.pc = 0x55798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55790] = 2

EsoDoom.AotBlocks[0x55798] = function(S)
        -- 0x00055798 ADDI
        S.R13 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0005579c SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x000557a0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000557a4 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x000557a8 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x000557ac BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5597c else S.pc = 0x557b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55798] = 6

EsoDoom.AotBlocks[0x557ac] = function(S)
        -- 0x000557ac BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5597c else S.pc = 0x557b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557ac] = 1

EsoDoom.AotBlocks[0x557b0] = function(S)
        -- 0x000557b0 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557c8 else S.pc = 0x557b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557b0] = 1

EsoDoom.AotBlocks[0x557b4] = function(S)
        -- 0x000557b4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000557b8 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000557bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000557c0 JAL
        S.R1 = 0x557c4
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x557b4] = 4

EsoDoom.AotBlocks[0x557c4] = function(S)
        -- 0x000557c4 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000557c8 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x000557cc SLTI
        do local a = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (3)) and 1 or 0 end
        -- 0x000557d0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000557d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5599c else S.pc = 0x557d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557c4] = 5

EsoDoom.AotBlocks[0x557c8] = function(S)
        -- 0x000557c8 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x000557cc SLTI
        do local a = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (3)) and 1 or 0 end
        -- 0x000557d0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000557d4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5599c else S.pc = 0x557d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557c8] = 4

EsoDoom.AotBlocks[0x557d8] = function(S)
        -- 0x000557d8 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55ad4 else S.pc = 0x557dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x557d8] = 1

EsoDoom.AotBlocks[0x557dc] = function(S)
        -- 0x000557dc BEQ
        if S.R15 == S.R0 then S.pc = 0x55ad4 else S.pc = 0x557e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557dc] = 1

EsoDoom.AotBlocks[0x557e0] = function(S)
        -- 0x000557e0 BNE
        if S.R19 ~= S.R0 then S.pc = 0x55f08 else S.pc = 0x557e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x557e0] = 1

EsoDoom.AotBlocks[0x557e4] = function(S)
        -- 0x000557e4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000557e8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000557ec ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000557f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000557f4 JAL
        S.R1 = 0x557f8
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x557e4] = 5

EsoDoom.AotBlocks[0x557f8] = function(S)
        -- 0x000557f8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000557fc ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055800 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055804 JAL
        S.R1 = 0x55808
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x557f8] = 4

EsoDoom.AotBlocks[0x55808] = function(S)
        -- 0x00055808 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55f08 else S.pc = 0x5580c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55808] = 1

EsoDoom.AotBlocks[0x5580c] = function(S)
        -- 0x0005580c ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00055810 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055814 SB
        do local a = S.R20 + (0)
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
        -- 0x00055818 ADDI
        S.R19 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0005581c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055820 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055824 JAL
        S.R1 = 0x55828
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x5580c] = 7

EsoDoom.AotBlocks[0x5581c] = function(S)
        -- 0x0005581c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055820 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055824 JAL
        S.R1 = 0x55828
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x5581c] = 3

EsoDoom.AotBlocks[0x55828] = function(S)
        -- 0x00055828 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005582c BEQ
        if S.R21 == S.R0 then S.pc = 0x5583c else S.pc = 0x55830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55828] = 2

EsoDoom.AotBlocks[0x55830] = function(S)
        -- 0x00055830 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055834 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055838 JAL
        S.R1 = 0x5583c
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55830] = 3

EsoDoom.AotBlocks[0x5583c] = function(S)
        -- 0x0005583c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055840 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055844 JAL
        S.R1 = 0x55848
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x5583c] = 3

EsoDoom.AotBlocks[0x55848] = function(S)
        -- 0x00055848 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005584c SB
        do local a = S.R19 + (0)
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
        -- 0x00055850 SW
        S.mem[(S.R15 + (0))] = S.R18
        -- 0x00055854 BEQ
        if S.R24 == S.R0 then S.pc = 0x55b20 else S.pc = 0x55858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55848] = 4

EsoDoom.AotBlocks[0x55858] = function(S)
        -- 0x00055858 LW
        S.R22 = S.mem[(S.R2 + (96))] or 0
        -- 0x0005585c LW
        S.R25 = S.mem[(S.R2 + (84))] or 0
        -- 0x00055860 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00055864 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00055868 JAL
        S.pc = 0x55300
        return
end
EsoDoom.AotBlockInsnCounts[0x55858] = 5

EsoDoom.AotBlocks[0x5586c] = function(S)
        -- 0x0005586c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055870 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055874 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055878 BLT
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5560c else S.pc = 0x5587c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5586c] = 4

EsoDoom.AotBlocks[0x5587c] = function(S)
        -- 0x0005587c ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x00055880 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x00055884 JAL
        S.pc = 0x5544c
        return
end
EsoDoom.AotBlockInsnCounts[0x5587c] = 3

EsoDoom.AotBlocks[0x55888] = function(S)
        -- 0x00055888 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005588c BEQ
        if S.R18 == S.R14 then S.pc = 0x56348 else S.pc = 0x55890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55888] = 2

EsoDoom.AotBlocks[0x55890] = function(S)
        -- 0x00055890 BEQ
        if S.R18 == S.R15 then S.pc = 0x55ae4 else S.pc = 0x55894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55890] = 1

EsoDoom.AotBlocks[0x55894] = function(S)
        -- 0x00055894 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055898 BEQ
        if S.R18 == S.R15 then S.pc = 0x56020 else S.pc = 0x5589c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55894] = 2

EsoDoom.AotBlocks[0x5589c] = function(S)
        -- 0x0005589c ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000558a0 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000558a4 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000558a8 BEQ
        if S.R18 == S.R15 then S.pc = 0x55484 else S.pc = 0x558ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5589c] = 4

EsoDoom.AotBlocks[0x558ac] = function(S)
        -- 0x000558ac JAL
        S.pc = 0x55628
        return
end
EsoDoom.AotBlockInsnCounts[0x558ac] = 1

EsoDoom.AotBlocks[0x558b0] = function(S)
        -- 0x000558b0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000558b4 SLL
        S.R20 = BitAnd((S.R20 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x000558b8 JAL
        S.pc = 0x5538c
        return
end
EsoDoom.AotBlockInsnCounts[0x558b0] = 3

EsoDoom.AotBlocks[0x558bc] = function(S)
        -- 0x000558bc ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000558c0 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x000558c4 JAL
        S.pc = 0x55600
        return
end
EsoDoom.AotBlockInsnCounts[0x558bc] = 3

EsoDoom.AotBlocks[0x558c8] = function(S)
        -- 0x000558c8 AUIPC
        S.R15 = 0x47c8c8
        -- 0x000558cc ADDI
        S.R15 = BitAnd((S.R15 + (304)), 0xFFFFFFFF)
        -- 0x000558d0 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x000558d4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000558d8 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x000558dc ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000558e0 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000558e4 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x000558e8 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x000558ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000558f0 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x000558f4 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x000558f8 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x000558fc ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055900 SB
        do local a = S.R20 + (0)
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
        -- 0x00055904 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055908 BEQ
        if S.R19 == S.R11 then S.pc = 0x563c4 else S.pc = 0x5590c end
        return
end
EsoDoom.AotBlockInsnCounts[0x558c8] = 17

EsoDoom.AotBlocks[0x558e0] = function(S)
        -- 0x000558e0 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x000558e4 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x000558e8 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x000558ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000558f0 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x000558f4 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x000558f8 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x000558fc ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055900 SB
        do local a = S.R20 + (0)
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
        -- 0x00055904 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055908 BEQ
        if S.R19 == S.R11 then S.pc = 0x563c4 else S.pc = 0x5590c end
        return
end
EsoDoom.AotBlockInsnCounts[0x558e0] = 11

EsoDoom.AotBlocks[0x558e4] = function(S)
        -- 0x000558e4 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x000558e8 FLD
        S.fpu.fld(13, S.R2 + (8))
        -- 0x000558ec ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000558f0 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x000558f4 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x000558f8 OP_FP
        S.fpu.op_fp(15, 0, 14, 0, 105)
        -- 0x000558fc ADDI
        S.R13 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055900 SB
        do local a = S.R20 + (0)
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
        -- 0x00055904 FNMSUB
        S.fpu.fnmsub(15, 7, 15, 14, 1, 13)
        -- 0x00055908 BEQ
        if S.R19 == S.R11 then S.pc = 0x563c4 else S.pc = 0x5590c end
        return
end
EsoDoom.AotBlockInsnCounts[0x558e4] = 10

EsoDoom.AotBlocks[0x5590c] = function(S)
        -- 0x0005590c AUIPC
        S.R14 = 0x49190c
        -- 0x00055910 FLD
        S.fpu.fld(13, S.R14 + (-988))
        -- 0x00055914 OP_FP
        S.fpu.op_fp(11, 0, 0, 0, 105)
        -- 0x00055918 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005591c JAL
        S.pc = 0x55944
        return
end
EsoDoom.AotBlockInsnCounts[0x5590c] = 5

EsoDoom.AotBlocks[0x55920] = function(S)
        -- 0x00055920 OP_FP
        S.fpu.op_fp(12, 7, 15, 14, 13)
        -- 0x00055924 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055928 ADD
        S.R13 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005592c OP_FP
        S.fpu.op_fp(14, 1, 12, 0, 97)
        -- 0x00055930 OP_FP
        S.fpu.op_fp(12, 0, 14, 0, 105)
        -- 0x00055934 ADDI
        S.R12 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055938 SB
        do local a = S.R15 + (-1)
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
        -- 0x0005593c FNMSUB
        S.fpu.fnmsub(15, 7, 12, 14, 1, 15)
        -- 0x00055940 BEQ
        if S.R13 == S.R19 then S.pc = 0x563c4 else S.pc = 0x55944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55920] = 9

EsoDoom.AotBlocks[0x55944] = function(S)
        -- 0x00055944 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055948 OP_FP
        S.fpu.op_fp(14, 2, 15, 11, 81)
        -- 0x0005594c BEQ
        if S.R14 == S.R0 then S.pc = 0x55920 else S.pc = 0x55950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55944] = 3

EsoDoom.AotBlocks[0x55950] = function(S)
        -- 0x00055950 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055954 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055958 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x55950] = 3

EsoDoom.AotBlocks[0x5595c] = function(S)
        -- 0x0005595c ADDI
        S.R14 = BitAnd((S.R14 + (1075)), 0xFFFFFFFF)
        -- 0x00055960 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00055964 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00055968 LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005596c ADD
        S.R14 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00055970 SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x00055974 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055978 JAL
        S.pc = 0x55684
        return
end
EsoDoom.AotBlockInsnCounts[0x5595c] = 8

EsoDoom.AotBlocks[0x5597c] = function(S)
        -- 0x0005597c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055980 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055984 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055988 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x0005598c JAL
        S.R1 = 0x55990
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x5597c] = 5

EsoDoom.AotBlocks[0x55990] = function(S)
        -- 0x00055990 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055994 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055998 JAL
        S.pc = 0x557b0
        return
end
EsoDoom.AotBlockInsnCounts[0x55990] = 3

EsoDoom.AotBlocks[0x5599c] = function(S)
        -- 0x0005599c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000559a0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559a4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000559a8 JAL
        S.R1 = 0x559ac
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5599c] = 4

EsoDoom.AotBlocks[0x559ac] = function(S)
        -- 0x000559ac LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000559b0 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557d8 else S.pc = 0x559b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x559ac] = 2

EsoDoom.AotBlocks[0x559b4] = function(S)
        -- 0x000559b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000559b8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000559bc ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000559c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000559c4 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x000559c8 JAL
        S.R1 = 0x559cc
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x559b4] = 6

EsoDoom.AotBlocks[0x559cc] = function(S)
        -- 0x000559cc LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x000559d0 ADDI
        S.R27 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000559d4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000559d8 SLTI
        do local a = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (1)) and 1 or 0 end
        -- 0x000559dc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000559e0 AND
        S.R19 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000559e4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000559e8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x564a0 else S.pc = 0x559ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x559cc] = 8

EsoDoom.AotBlocks[0x559ec] = function(S)
        -- 0x000559ec BNE
        if S.R19 ~= S.R0 then S.pc = 0x56490 else S.pc = 0x559f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x559ec] = 1

EsoDoom.AotBlocks[0x559f0] = function(S)
        -- 0x000559f0 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000559f4 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000559f8 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000559fc LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00055a00 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a04 JAL
        S.pc = 0x55a24
        return
end
EsoDoom.AotBlockInsnCounts[0x559f0] = 6

EsoDoom.AotBlocks[0x55a00] = function(S)
        -- 0x00055a00 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a04 JAL
        S.pc = 0x55a24
        return
end
EsoDoom.AotBlockInsnCounts[0x55a00] = 2

EsoDoom.AotBlocks[0x55a08] = function(S)
        -- 0x00055a08 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a0c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a10 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00055a14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a18 JAL
        S.R1 = 0x55a1c
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x55a08] = 5

EsoDoom.AotBlocks[0x55a1c] = function(S)
        -- 0x00055a1c ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00055a20 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055a24 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055a28 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a2c JAL
        S.R1 = 0x55a30
        S.pc = 0x54fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x55a1c] = 5

EsoDoom.AotBlocks[0x55a24] = function(S)
        -- 0x00055a24 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055a28 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a2c JAL
        S.R1 = 0x55a30
        S.pc = 0x54fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x55a24] = 3

EsoDoom.AotBlocks[0x55a30] = function(S)
        -- 0x00055a30 ADDI
        S.R23 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x00055a34 ADD
        S.R15 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00055a38 SB
        do local a = S.R15 + (-1)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00055a3c BLT
        do local a = S.R25; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55a08 else S.pc = 0x55a40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a30] = 4

EsoDoom.AotBlocks[0x55a40] = function(S)
        -- 0x00055a40 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a44 BGE
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55a4c else S.pc = 0x55a48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a40] = 2

EsoDoom.AotBlocks[0x55a48] = function(S)
        -- 0x00055a48 ADDI
        S.R25 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00055a4c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055a50 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055a54 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a58 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a5c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a60 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a64 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a68 JAL
        S.R1 = 0x55a6c
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a48] = 9

EsoDoom.AotBlocks[0x55a4c] = function(S)
        -- 0x00055a4c ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055a50 ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055a54 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055a58 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a5c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a60 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a64 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a68 JAL
        S.R1 = 0x55a6c
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a4c] = 8

EsoDoom.AotBlocks[0x55a58] = function(S)
        -- 0x00055a58 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055a5c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055a60 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055a64 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055a68 JAL
        S.R1 = 0x55a6c
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a58] = 5

EsoDoom.AotBlocks[0x55a6c] = function(S)
        -- 0x00055a6c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055a70 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055a74 JAL
        S.R1 = 0x55a78
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x55a6c] = 3

EsoDoom.AotBlocks[0x55a78] = function(S)
        -- 0x00055a78 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055a7c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55afc else S.pc = 0x55a80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a78] = 2

EsoDoom.AotBlocks[0x55a80] = function(S)
        -- 0x00055a80 ADDI
        S.R14 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00055a84 JAL
        S.pc = 0x55a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a80] = 2

EsoDoom.AotBlocks[0x55a88] = function(S)
        -- 0x00055a88 BEQ
        if S.R20 == S.R25 then S.pc = 0x5632c else S.pc = 0x55a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a88] = 1

EsoDoom.AotBlocks[0x55a8c] = function(S)
        -- 0x00055a8c LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055a90 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055a94 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055a98 BEQ
        if S.R15 == S.R14 then S.pc = 0x55a88 else S.pc = 0x55a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55a8c] = 4

EsoDoom.AotBlocks[0x55a9c] = function(S)
        -- 0x00055a9c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055aa0 SB
        do local a = S.R25 + (0)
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
        -- 0x00055aa4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055aa8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055aac SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055ab0 JAL
        S.R1 = 0x55ab4
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55a9c] = 6

EsoDoom.AotBlocks[0x55aa4] = function(S)
        -- 0x00055aa4 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055aa8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055aac SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x00055ab0 JAL
        S.R1 = 0x55ab4
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55aa4] = 4

EsoDoom.AotBlocks[0x55ab4] = function(S)
        -- 0x00055ab4 BEQ
        if S.R21 == S.R0 then S.pc = 0x5583c else S.pc = 0x55ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ab4] = 1

EsoDoom.AotBlocks[0x55ab8] = function(S)
        -- 0x00055ab8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x00055abc BEQ
        if S.R13 == S.R0 then S.pc = 0x55830 else S.pc = 0x55ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ab8] = 2

EsoDoom.AotBlocks[0x55ac0] = function(S)
        -- 0x00055ac0 BEQ
        if S.R13 == S.R21 then S.pc = 0x55830 else S.pc = 0x55ac4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ac0] = 1

EsoDoom.AotBlocks[0x55ac4] = function(S)
        -- 0x00055ac4 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00055ac8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055acc JAL
        S.R1 = 0x55ad0
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55ac4] = 3

EsoDoom.AotBlocks[0x55ad0] = function(S)
        -- 0x00055ad0 JAL
        S.pc = 0x55830
        return
end
EsoDoom.AotBlockInsnCounts[0x55ad0] = 1

EsoDoom.AotBlocks[0x55ad4] = function(S)
        -- 0x00055ad4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055ad8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56054 else S.pc = 0x55adc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ad4] = 2

EsoDoom.AotBlocks[0x55adc] = function(S)
        -- 0x00055adc ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00055ae0 JAL
        S.pc = 0x55a00
        return
end
EsoDoom.AotBlockInsnCounts[0x55adc] = 2

EsoDoom.AotBlocks[0x55ae4] = function(S)
        -- 0x00055ae4 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055ae8 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00055aec JAL
        S.pc = 0x55484
        return
end
EsoDoom.AotBlockInsnCounts[0x55ae4] = 3

EsoDoom.AotBlocks[0x55af0] = function(S)
        -- 0x00055af0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055af4 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055af8 JAL
        S.pc = 0x55484
        return
end
EsoDoom.AotBlockInsnCounts[0x55af0] = 3

EsoDoom.AotBlocks[0x55afc] = function(S)
        -- 0x00055afc BNE
        if S.R10 ~= S.R0 then S.pc = 0x55b08 else S.pc = 0x55b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55afc] = 1

EsoDoom.AotBlocks[0x55b00] = function(S)
        -- 0x00055b00 ANDI
        S.R23 = EsoDoom.BitAnd(S.R23, 0x1)
        -- 0x00055b04 BNE
        if S.R23 ~= S.R0 then S.pc = 0x55a80 else S.pc = 0x55b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b00] = 2

EsoDoom.AotBlocks[0x55b08] = function(S)
        -- 0x00055b08 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00055b0c ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055b10 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055b14 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055b18 BEQ
        if S.R15 == S.R14 then S.pc = 0x55b0c else S.pc = 0x55b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b08] = 5

EsoDoom.AotBlocks[0x55b0c] = function(S)
        -- 0x00055b0c ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055b10 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055b14 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x00055b18 BEQ
        if S.R15 == S.R14 then S.pc = 0x55b0c else S.pc = 0x55b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b0c] = 4

EsoDoom.AotBlocks[0x55b1c] = function(S)
        -- 0x00055b1c JAL
        S.pc = 0x55aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x55b1c] = 1

EsoDoom.AotBlocks[0x55b20] = function(S)
        -- 0x00055b20 LW
        S.R22 = S.mem[(S.R2 + (96))] or 0
        -- 0x00055b24 LW
        S.R25 = S.mem[(S.R2 + (84))] or 0
        -- 0x00055b28 LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x00055b2c JAL
        S.pc = 0x55300
        return
end
EsoDoom.AotBlockInsnCounts[0x55b20] = 4

EsoDoom.AotBlocks[0x55b30] = function(S)
        -- 0x00055b30 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 13)
        -- 0x00055b34 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055b38 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b4c else S.pc = 0x55b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b30] = 3

EsoDoom.AotBlocks[0x55b34] = function(S)
        -- 0x00055b34 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00055b38 BEQ
        if S.R15 == S.R0 then S.pc = 0x55b4c else S.pc = 0x55b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b34] = 2

EsoDoom.AotBlocks[0x55b3c] = function(S)
        -- 0x00055b3c AUIPC
        S.R15 = 0x491b3c
        -- 0x00055b40 FLD
        S.fpu.fld(11, S.R15 + (-1676))
        -- 0x00055b44 OP_FP
        S.fpu.op_fp(15, 1, 15, 11, 81)
        -- 0x00055b48 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56254 else S.pc = 0x55b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b3c] = 4

EsoDoom.AotBlocks[0x55b4c] = function(S)
        -- 0x00055b4c OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00055b50 AUIPC
        S.R15 = 0x491b50
        -- 0x00055b54 FLD
        S.fpu.fld(13, S.R15 + (-1560))
        -- 0x00055b58 LUI
        S.R13 = 0xfcc00000
        -- 0x00055b5c FMADD
        S.fpu.fmadd(14, 7, 14, 15, 1, 13)
        -- 0x00055b60 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x00055b64 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055b68 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055b6c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055b70 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00055b74 BEQ
        if S.R19 == S.R0 then S.pc = 0x55c7c else S.pc = 0x55b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b4c] = 11

EsoDoom.AotBlocks[0x55b78] = function(S)
        -- 0x00055b78 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00055b7c ADDI
        S.R6 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055b80 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055b84 SLLI
        S.R15 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00055b88 AUIPC
        S.R12 = 0x47cb88
        -- 0x00055b8c ADDI
        S.R12 = BitAnd((S.R12 + (-400)), 0xFFFFFFFF)
        -- 0x00055b90 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055b94 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055b98 FLD
        S.fpu.fld(13, S.R15 + (-8))
        -- 0x00055b9c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055ba0 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055ba4 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055ba8 BEQ
        if S.R26 == S.R0 then S.pc = 0x55f40 else S.pc = 0x55bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b78] = 13

EsoDoom.AotBlocks[0x55b80] = function(S)
        -- 0x00055b80 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055b84 SLLI
        S.R15 = BitAnd((S.R6 * 8), 0xFFFFFFFF)
        -- 0x00055b88 AUIPC
        S.R12 = 0x47cb88
        -- 0x00055b8c ADDI
        S.R12 = BitAnd((S.R12 + (-400)), 0xFFFFFFFF)
        -- 0x00055b90 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055b94 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055b98 FLD
        S.fpu.fld(13, S.R15 + (-8))
        -- 0x00055b9c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055ba0 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055ba4 ADDI
        S.R15 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055ba8 BEQ
        if S.R26 == S.R0 then S.pc = 0x55f40 else S.pc = 0x55bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x55b80] = 11

EsoDoom.AotBlocks[0x55bac] = function(S)
        -- 0x00055bac AUIPC
        S.R13 = 0x491bac
        -- 0x00055bb0 FLD
        S.fpu.fld(14, S.R13 + (-1796))
        -- 0x00055bb4 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055bb8 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055bbc OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 13)
        -- 0x00055bc0 FLD
        S.fpu.fld(13, S.R2 + (40))
        -- 0x00055bc4 SB
        do local a = S.R20 + (0)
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
        -- 0x00055bc8 OP_FP
        S.fpu.op_fp(14, 7, 14, 13, 5)
        -- 0x00055bcc OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055bd0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5636c else S.pc = 0x55bd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bac] = 10

EsoDoom.AotBlocks[0x55bd4] = function(S)
        -- 0x00055bd4 AUIPC
        S.R14 = 0x491bd4
        -- 0x00055bd8 FLD
        S.fpu.fld(11, S.R14 + (-1828))
        -- 0x00055bdc AUIPC
        S.R14 = 0x491bdc
        -- 0x00055be0 FLD
        S.fpu.fld(12, S.R14 + (-1708))
        -- 0x00055be4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055be8 JAL
        S.pc = 0x55c1c
        return
end
EsoDoom.AotBlockInsnCounts[0x55bd4] = 6

EsoDoom.AotBlocks[0x55bec] = function(S)
        -- 0x00055bec ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055bf0 BGE
        do local a = S.R13; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55d88 else S.pc = 0x55bf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bec] = 2

EsoDoom.AotBlocks[0x55bf4] = function(S)
        -- 0x00055bf4 OP_FP
        S.fpu.op_fp(15, 7, 15, 12, 9)
        -- 0x00055bf8 OP_FP
        S.fpu.op_fp(14, 7, 14, 12, 9)
        -- 0x00055bfc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00055c00 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055c04 OP_FP
        S.fpu.op_fp(13, 0, 14, 0, 105)
        -- 0x00055c08 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055c0c SB
        do local a = S.R15 + (-1)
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
        -- 0x00055c10 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 5)
        -- 0x00055c14 OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055c18 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5636c else S.pc = 0x55c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55bf4] = 10

EsoDoom.AotBlocks[0x55c0c] = function(S)
        -- 0x00055c0c SB
        do local a = S.R15 + (-1)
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
        -- 0x00055c10 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 5)
        -- 0x00055c14 OP_FP
        S.fpu.op_fp(14, 1, 15, 14, 81)
        -- 0x00055c18 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5636c else S.pc = 0x55c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c0c] = 4

EsoDoom.AotBlocks[0x55c1c] = function(S)
        -- 0x00055c1c OP_FP
        S.fpu.op_fp(13, 7, 11, 15, 5)
        -- 0x00055c20 OP_FP
        S.fpu.op_fp(14, 1, 13, 14, 81)
        -- 0x00055c24 BEQ
        if S.R14 == S.R0 then S.pc = 0x55bec else S.pc = 0x55c28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c1c] = 3

EsoDoom.AotBlocks[0x55c28] = function(S)
        -- 0x00055c28 ADDI
        S.R13 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00055c2c JAL
        S.pc = 0x55c34
        return
end
EsoDoom.AotBlockInsnCounts[0x55c28] = 2

EsoDoom.AotBlocks[0x55c30] = function(S)
        -- 0x00055c30 BEQ
        if S.R15 == S.R20 then S.pc = 0x56354 else S.pc = 0x55c34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c30] = 1

EsoDoom.AotBlocks[0x55c34] = function(S)
        -- 0x00055c34 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055c38 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00055c3c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055c40 BEQ
        if S.R14 == S.R13 then S.pc = 0x55c30 else S.pc = 0x55c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c34] = 4

EsoDoom.AotBlocks[0x55c44] = function(S)
        -- 0x00055c44 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00055c48 SB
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
        -- 0x00055c4c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00055c50 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x55c44] = 4

EsoDoom.AotBlocks[0x55c4c] = function(S)
        -- 0x00055c4c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00055c50 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x55c4c] = 2

EsoDoom.AotBlocks[0x55c54] = function(S)
        -- 0x00055c54 OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00055c58 AUIPC
        S.R15 = 0x491c58
        -- 0x00055c5c FLD
        S.fpu.fld(13, S.R15 + (-1824))
        -- 0x00055c60 LUI
        S.R13 = 0xfcc00000
        -- 0x00055c64 FMADD
        S.fpu.fmadd(14, 7, 14, 15, 1, 13)
        -- 0x00055c68 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x00055c6c LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055c70 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00055c74 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055c78 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00055c7c AUIPC
        S.R15 = 0x491c7c
        -- 0x00055c80 FLD
        S.fpu.fld(14, S.R15 + (-1852))
        -- 0x00055c84 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055c88 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055c8c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055c90 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055c94 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x00055c98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55dc8 else S.pc = 0x55c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c54] = 18

EsoDoom.AotBlocks[0x55c7c] = function(S)
        -- 0x00055c7c AUIPC
        S.R15 = 0x491c7c
        -- 0x00055c80 FLD
        S.fpu.fld(14, S.R15 + (-1852))
        -- 0x00055c84 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055c88 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055c8c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055c90 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055c94 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x00055c98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55dc8 else S.pc = 0x55c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c7c] = 8

EsoDoom.AotBlocks[0x55c9c] = function(S)
        -- 0x00055c9c OP_FP
        S.fpu.op_fp(14, 1, 14, 14, 17)
        -- 0x00055ca0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x00055ca4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55f14 else S.pc = 0x55ca8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55c9c] = 3

EsoDoom.AotBlocks[0x55ca8] = function(S)
        -- 0x00055ca8 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055cac BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55cc0 else S.pc = 0x55cb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ca8] = 2

EsoDoom.AotBlocks[0x55cb0] = function(S)
        -- 0x00055cb0 SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055cb4 AUIPC
        S.R12 = 0x47ccb4
        -- 0x00055cb8 ADDI
        S.R12 = BitAnd((S.R12 + (-700)), 0xFFFFFFFF)
        -- 0x00055cbc BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d98 else S.pc = 0x55cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cb0] = 4

EsoDoom.AotBlocks[0x55cc0] = function(S)
        -- 0x00055cc0 BNE
        if S.R26 ~= S.R0 then S.pc = 0x55de8 else S.pc = 0x55cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cc0] = 1

EsoDoom.AotBlocks[0x55cc4] = function(S)
        -- 0x00055cc4 BEQ
        if S.R25 == S.R0 then S.pc = 0x55fd4 else S.pc = 0x55cc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cc4] = 1

EsoDoom.AotBlocks[0x55cc8] = function(S)
        -- 0x00055cc8 BEQ
        if S.R16 == S.R0 then S.pc = 0x55fd4 else S.pc = 0x55ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cc8] = 1

EsoDoom.AotBlocks[0x55ccc] = function(S)
        -- 0x00055ccc ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055cd0 BGE
        do local a = S.R16; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55cd8 else S.pc = 0x55cd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ccc] = 2

EsoDoom.AotBlocks[0x55cd4] = function(S)
        -- 0x00055cd4 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055cd8 SUB
        S.R14 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055cdc SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055ce0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055ce4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562ac else S.pc = 0x55ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cd4] = 5

EsoDoom.AotBlocks[0x55cd8] = function(S)
        -- 0x00055cd8 SUB
        S.R14 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055cdc SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055ce0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055ce4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562ac else S.pc = 0x55ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cd8] = 4

EsoDoom.AotBlocks[0x55cdc] = function(S)
        -- 0x00055cdc SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055ce0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055ce4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562ac else S.pc = 0x55ce8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cdc] = 3

EsoDoom.AotBlocks[0x55ce8] = function(S)
        -- 0x00055ce8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055cec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055cf0 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055cf4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055cf8 JAL
        S.R1 = 0x55cfc
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x55ce8] = 5

EsoDoom.AotBlocks[0x55cfc] = function(S)
        -- 0x00055cfc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d00 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d04 LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055d08 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055d0c ADDI
        S.R25 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00055d10 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055d14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d28 else S.pc = 0x55d18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55cfc] = 7

EsoDoom.AotBlocks[0x55d18] = function(S)
        -- 0x00055d18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d1c JAL
        S.pc = 0x55784
        return
end
EsoDoom.AotBlockInsnCounts[0x55d18] = 2

EsoDoom.AotBlocks[0x55d20] = function(S)
        -- 0x00055d20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d24 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055d28 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d2c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055d30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d34 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d38 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d3c JAL
        S.R1 = 0x55d40
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x55d20] = 8

EsoDoom.AotBlocks[0x55d28] = function(S)
        -- 0x00055d28 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055d2c ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00055d30 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055d34 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d38 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d3c JAL
        S.R1 = 0x55d40
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x55d28] = 6

EsoDoom.AotBlocks[0x55d40] = function(S)
        -- 0x00055d40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055d44 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x00055d48 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d4c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055d50 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055d54 BGE
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x562f8 else S.pc = 0x55d58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d40] = 6

EsoDoom.AotBlocks[0x55d58] = function(S)
        -- 0x00055d58 LW
        S.R15 = S.mem[(S.R26 + (16))] or 0
        -- 0x00055d5c SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x00055d60 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055d64 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00055d68 ADD
        S.R15 = BitAnd((S.R26 + S.R15), 0xFFFFFFFF)
        -- 0x00055d6c LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00055d70 JAL
        S.R1 = 0x55d74
        S.pc = 0x57960
        return
end
EsoDoom.AotBlockInsnCounts[0x55d58] = 7

EsoDoom.AotBlocks[0x55d74] = function(S)
        -- 0x00055d74 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00055d78 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055d7c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x00055d80 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00055d84 JAL
        S.pc = 0x55784
        return
end
EsoDoom.AotBlockInsnCounts[0x55d74] = 5

EsoDoom.AotBlocks[0x55d88] = function(S)
        -- 0x00055d88 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055d8c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55de8 else S.pc = 0x55d90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d88] = 2

EsoDoom.AotBlocks[0x55d90] = function(S)
        -- 0x00055d90 SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (15)) and 1 or 0 end
        -- 0x00055d94 BEQ
        if S.R15 == S.R0 then S.pc = 0x55de8 else S.pc = 0x55d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d90] = 2

EsoDoom.AotBlocks[0x55d98] = function(S)
        -- 0x00055d98 SLLI
        S.R15 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055d9c ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00055da0 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x00055da4 BGE
        do local a = S.R23; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x558e0 else S.pc = 0x55da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55d98] = 4

EsoDoom.AotBlocks[0x55da8] = function(S)
        -- 0x00055da8 BLT
        do local a = S.R0; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x558e0 else S.pc = 0x55dac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55da8] = 1

EsoDoom.AotBlocks[0x55dac] = function(S)
        -- 0x00055dac BNE
        if S.R19 ~= S.R0 then S.pc = 0x55f14 else S.pc = 0x55db0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55dac] = 1

EsoDoom.AotBlocks[0x55db0] = function(S)
        -- 0x00055db0 AUIPC
        S.R15 = 0x490db0
        -- 0x00055db4 FLD
        S.fpu.fld(15, S.R15 + (1936))
        -- 0x00055db8 OP_FP
        S.fpu.op_fp(14, 7, 14, 15, 9)
        -- 0x00055dbc FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055dc0 OP_FP
        S.fpu.op_fp(15, 0, 15, 14, 81)
        -- 0x00055dc4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55f14 else S.pc = 0x55dc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55db0] = 6

EsoDoom.AotBlocks[0x55dc8] = function(S)
        -- 0x00055dc8 ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00055dcc SB
        do local a = S.R20 + (0)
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
        -- 0x00055dd0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055dd4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055dd8 ADDI
        S.R19 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00055ddc JAL
        S.R1 = 0x55de0
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55dc8] = 6

EsoDoom.AotBlocks[0x55de0] = function(S)
        -- 0x00055de0 ADDI
        S.R18 = BitAnd((S.R22 + (2)), 0xFFFFFFFF)
        -- 0x00055de4 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x55de0] = 2

EsoDoom.AotBlocks[0x55de8] = function(S)
        -- 0x00055de8 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055dec ADDI
        S.R12 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00055df0 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x564ec else S.pc = 0x55df4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55de8] = 3

EsoDoom.AotBlocks[0x55df4] = function(S)
        -- 0x00055df4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055df8 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055dfc ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00055e00 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00055e04 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055e08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055e0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e10 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x00055e14 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00055e18 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00055e1c JAL
        S.R1 = 0x55e20
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x55df4] = 11

EsoDoom.AotBlocks[0x55e20] = function(S)
        -- 0x00055e20 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055e24 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055e28 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055e2c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00055e30 BEQ
        if S.R25 == S.R0 then S.pc = 0x55e50 else S.pc = 0x55e34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e20] = 5

EsoDoom.AotBlocks[0x55e34] = function(S)
        -- 0x00055e34 ADD
        S.R14 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00055e38 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00055e3c BGE
        do local a = S.R25; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55e44 else S.pc = 0x55e40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e34] = 3

EsoDoom.AotBlocks[0x55e40] = function(S)
        -- 0x00055e40 ADDI
        S.R15 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055e44 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055e48 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055e4c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055e50 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055e54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e58 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055e5c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055e60 JAL
        S.R1 = 0x55e64
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x55e40] = 9

EsoDoom.AotBlocks[0x55e44] = function(S)
        -- 0x00055e44 SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00055e48 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00055e4c SUB
        S.R16 = BitAnd((S.R16 - S.R15), 0xFFFFFFFF)
        -- 0x00055e50 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055e54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e58 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055e5c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055e60 JAL
        S.R1 = 0x55e64
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x55e44] = 8

EsoDoom.AotBlocks[0x55e50] = function(S)
        -- 0x00055e50 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00055e54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055e58 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00055e5c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00055e60 JAL
        S.R1 = 0x55e64
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x55e50] = 5

EsoDoom.AotBlocks[0x55e64] = function(S)
        -- 0x00055e64 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055e68 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055e6c ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055e70 JAL
        S.pc = 0x55720
        return
end
EsoDoom.AotBlockInsnCounts[0x55e64] = 4

EsoDoom.AotBlocks[0x55e74] = function(S)
        -- 0x00055e74 ADDI
        S.R15 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00055e78 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055e7c ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055e80 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00055e84 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557b0 else S.pc = 0x55e88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e74] = 5

EsoDoom.AotBlocks[0x55e78] = function(S)
        -- 0x00055e78 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00055e7c ADD
        S.R25 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x00055e80 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x00055e84 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x557b0 else S.pc = 0x55e88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e78] = 4

EsoDoom.AotBlocks[0x55e88] = function(S)
        -- 0x00055e88 JAL
        S.pc = 0x5597c
        return
end
EsoDoom.AotBlockInsnCounts[0x55e88] = 1

EsoDoom.AotBlocks[0x55e8c] = function(S)
        -- 0x00055e8c BEQ
        if S.R22 == S.R0 then S.pc = 0x56230 else S.pc = 0x55e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e8c] = 1

EsoDoom.AotBlocks[0x55e90] = function(S)
        -- 0x00055e90 SUB
        S.R15 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x00055e94 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00055e98 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00055e9c AUIPC
        S.R12 = 0x47ce9c
        -- 0x00055ea0 ADDI
        S.R12 = BitAnd((S.R12 + (-1188)), 0xFFFFFFFF)
        -- 0x00055ea4 ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055ea8 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x00055eac FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00055eb0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00055eb4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x00055eb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x564d8 else S.pc = 0x55ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55e90] = 11

EsoDoom.AotBlocks[0x55ebc] = function(S)
        -- 0x00055ebc AUIPC
        S.R14 = 0x47cebc
        -- 0x00055ec0 ADDI
        S.R14 = BitAnd((S.R14 + (-1260)), 0xFFFFFFFF)
        -- 0x00055ec4 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055ec8 JAL
        S.pc = 0x55ed4
        return
end
EsoDoom.AotBlockInsnCounts[0x55ebc] = 4

EsoDoom.AotBlocks[0x55ecc] = function(S)
        -- 0x00055ecc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055ed0 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055ed4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055ed8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x55eec else S.pc = 0x55edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ecc] = 4

EsoDoom.AotBlocks[0x55ed4] = function(S)
        -- 0x00055ed4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055ed8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x55eec else S.pc = 0x55edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ed4] = 2

EsoDoom.AotBlocks[0x55edc] = function(S)
        -- 0x00055edc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055ee0 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055ee4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055ee8 BEQ
        if S.R12 == S.R0 then S.pc = 0x55ecc else S.pc = 0x55eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x55edc] = 4

EsoDoom.AotBlocks[0x55ee4] = function(S)
        -- 0x00055ee4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00055ee8 BEQ
        if S.R12 == S.R0 then S.pc = 0x55ecc else S.pc = 0x55eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x55ee4] = 2

EsoDoom.AotBlocks[0x55eec] = function(S)
        -- 0x00055eec FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x00055ef0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00055ef4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055ef8 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x00055efc BEQ
        if S.R15 == S.R0 then S.pc = 0x55b34 else S.pc = 0x55f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55eec] = 5

EsoDoom.AotBlocks[0x55f00] = function(S)
        -- 0x00055f00 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00055f04 JAL
        S.pc = 0x55ee4
        return
end
EsoDoom.AotBlockInsnCounts[0x55f00] = 2

EsoDoom.AotBlocks[0x55f08] = function(S)
        -- 0x00055f08 XORI
        S.R18 = BitAnd(EsoDoom.BitXor(S.R23, 0xffffffff), 0xFFFFFFFF)
        -- 0x00055f0c ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055f10 JAL
        S.pc = 0x5581c
        return
end
EsoDoom.AotBlockInsnCounts[0x55f08] = 3

EsoDoom.AotBlocks[0x55f14] = function(S)
        -- 0x00055f14 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00055f18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055f1c JAL
        S.R1 = 0x55f20
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x55f14] = 3

EsoDoom.AotBlocks[0x55f20] = function(S)
        -- 0x00055f20 SUB
        S.R18 = BitAnd((S.R0 - S.R23), 0xFFFFFFFF)
        -- 0x00055f24 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00055f28 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x55f20] = 3

EsoDoom.AotBlocks[0x55f2c] = function(S)
        -- 0x00055f2c FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00055f30 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00055f34 JAL
        S.pc = 0x55530
        return
end
EsoDoom.AotBlockInsnCounts[0x55f2c] = 3

EsoDoom.AotBlocks[0x55f38] = function(S)
        -- 0x00055f38 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00055f3c JAL
        S.pc = 0x55784
        return
end
EsoDoom.AotBlockInsnCounts[0x55f38] = 2

EsoDoom.AotBlocks[0x55f40] = function(S)
        -- 0x00055f40 SW
        S.mem[(S.R2 + (40))] = S.R10
        -- 0x00055f44 SW
        S.mem[(S.R2 + (44))] = S.R11
        -- 0x00055f48 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00055f4c SB
        do local a = S.R20 + (0)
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
        -- 0x00055f50 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055f54 OP_FP
        S.fpu.op_fp(12, 7, 13, 14, 9)
        -- 0x00055f58 BEQ
        if S.R6 == S.R14 then S.pc = 0x56488 else S.pc = 0x55f5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f40] = 7

EsoDoom.AotBlocks[0x55f5c] = function(S)
        -- 0x00055f5c AUIPC
        S.R14 = 0x490f5c
        -- 0x00055f60 FLD
        S.fpu.fld(13, S.R14 + (1492))
        -- 0x00055f64 ADD
        S.R11 = BitAnd((S.R20 + S.R6), 0xFFFFFFFF)
        -- 0x00055f68 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00055f6c OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055f70 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055f74 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055f78 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055f7c ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055f80 SB
        do local a = S.R13 + (-1)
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
        -- 0x00055f84 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055f88 BNE
        if S.R11 ~= S.R13 then S.pc = 0x55f6c else S.pc = 0x55f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f5c] = 12

EsoDoom.AotBlocks[0x55f6c] = function(S)
        -- 0x00055f6c OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00055f70 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00055f74 OP_FP
        S.fpu.op_fp(14, 1, 15, 0, 97)
        -- 0x00055f78 OP_FP
        S.fpu.op_fp(14, 0, 14, 0, 105)
        -- 0x00055f7c ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x00055f80 SB
        do local a = S.R13 + (-1)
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
        -- 0x00055f84 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 5)
        -- 0x00055f88 BNE
        if S.R11 ~= S.R13 then S.pc = 0x55f6c else S.pc = 0x55f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f6c] = 8

EsoDoom.AotBlocks[0x55f8c] = function(S)
        -- 0x00055f8c ADDI
        S.R14 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00055f90 ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00055f94 AUIPC
        S.R13 = 0x490f94
        -- 0x00055f98 FLD
        S.fpu.fld(14, S.R13 + (1300))
        -- 0x00055f9c OP_FP
        S.fpu.op_fp(13, 7, 12, 14, 1)
        -- 0x00055fa0 OP_FP
        S.fpu.op_fp(13, 1, 13, 15, 81)
        -- 0x00055fa4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56378 else S.pc = 0x55fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f8c] = 7

EsoDoom.AotBlocks[0x55f94] = function(S)
        -- 0x00055f94 AUIPC
        S.R13 = 0x490f94
        -- 0x00055f98 FLD
        S.fpu.fld(14, S.R13 + (1300))
        -- 0x00055f9c OP_FP
        S.fpu.op_fp(13, 7, 12, 14, 1)
        -- 0x00055fa0 OP_FP
        S.fpu.op_fp(13, 1, 13, 15, 81)
        -- 0x00055fa4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56378 else S.pc = 0x55fa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55f94] = 5

EsoDoom.AotBlocks[0x55fa8] = function(S)
        -- 0x00055fa8 OP_FP
        S.fpu.op_fp(14, 7, 14, 12, 5)
        -- 0x00055fac OP_FP
        S.fpu.op_fp(13, 1, 15, 14, 81)
        -- 0x00055fb0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x56424 else S.pc = 0x55fb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fa8] = 3

EsoDoom.AotBlocks[0x55fb4] = function(S)
        -- 0x00055fb4 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x00055fb8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x55cc4 else S.pc = 0x55fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fb4] = 2

EsoDoom.AotBlocks[0x55fbc] = function(S)
        -- 0x00055fbc SLTI
        do local a = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (15)) and 1 or 0 end
        -- 0x00055fc0 BEQ
        if S.R14 == S.R0 then S.pc = 0x55cc4 else S.pc = 0x55fc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fbc] = 2

EsoDoom.AotBlocks[0x55fc4] = function(S)
        -- 0x00055fc4 SLLI
        S.R14 = BitAnd((S.R22 * 8), 0xFFFFFFFF)
        -- 0x00055fc8 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00055fcc FLD
        S.fpu.fld(14, S.R12 + (0))
        -- 0x00055fd0 JAL
        S.pc = 0x558e4
        return
end
EsoDoom.AotBlockInsnCounts[0x55fc4] = 4

EsoDoom.AotBlocks[0x55fd4] = function(S)
        -- 0x00055fd4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00055fd8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x562b0 else S.pc = 0x55fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fd4] = 2

EsoDoom.AotBlocks[0x55fdc] = function(S)
        -- 0x00055fdc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00055fe0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00055fe4 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00055fe8 JAL
        S.R1 = 0x55fec
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x55fdc] = 4

EsoDoom.AotBlocks[0x55fec] = function(S)
        -- 0x00055fec LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00055ff0 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00055ff4 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00055ff8 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00055ffc ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056000 BNE
        if S.R15 ~= S.R0 then S.pc = 0x55d28 else S.pc = 0x56004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x55fec] = 6

EsoDoom.AotBlocks[0x56004] = function(S)
        -- 0x00056004 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056008 JAL
        S.pc = 0x55784
        return
end
EsoDoom.AotBlockInsnCounts[0x56004] = 2

EsoDoom.AotBlocks[0x5600c] = function(S)
        -- 0x0005600c ADDI
        S.R13 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00056010 BEQ
        if S.R15 == S.R13 then S.pc = 0x557ac else S.pc = 0x56014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5600c] = 2

EsoDoom.AotBlocks[0x56014] = function(S)
        -- 0x00056014 ADDI
        S.R13 = BitAnd((S.R0 + (60)), 0xFFFFFFFF)
        -- 0x00056018 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005601c JAL
        S.pc = 0x55e78
        return
end
EsoDoom.AotBlockInsnCounts[0x56014] = 3

EsoDoom.AotBlocks[0x56020] = function(S)
        -- 0x00056020 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056024 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056028 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5603c else S.pc = 0x5602c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56020] = 3

EsoDoom.AotBlocks[0x56024] = function(S)
        -- 0x00056024 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056028 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5603c else S.pc = 0x5602c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56024] = 2

EsoDoom.AotBlocks[0x56028] = function(S)
        -- 0x00056028 BGE
        do local a = S.R0; local b = S.R23
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5603c else S.pc = 0x5602c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56028] = 1

EsoDoom.AotBlocks[0x5602c] = function(S)
        -- 0x0005602c SW
        S.mem[(S.R2 + (36))] = S.R23
        -- 0x00056030 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056034 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056038 JAL
        S.pc = 0x5549c
        return
end
EsoDoom.AotBlockInsnCounts[0x5602c] = 4

EsoDoom.AotBlocks[0x5603c] = function(S)
        -- 0x0005603c ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056040 SW
        S.mem[(S.R2 + (36))] = S.R23
        -- 0x00056044 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x00056048 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005604c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056050 JAL
        S.pc = 0x554c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5603c] = 6

EsoDoom.AotBlocks[0x56054] = function(S)
        -- 0x00056054 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x00056058 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56070 else S.pc = 0x5605c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56054] = 2

EsoDoom.AotBlocks[0x56058] = function(S)
        -- 0x00056058 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56070 else S.pc = 0x5605c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56058] = 1

EsoDoom.AotBlocks[0x5605c] = function(S)
        -- 0x0005605c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056060 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056064 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056068 JAL
        S.R1 = 0x5606c
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x5605c] = 4

EsoDoom.AotBlocks[0x5606c] = function(S)
        -- 0x0005606c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056070 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056074 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056078 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56380 else S.pc = 0x5607c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5606c] = 4

EsoDoom.AotBlocks[0x56070] = function(S)
        -- 0x00056070 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056074 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056078 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56380 else S.pc = 0x5607c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56070] = 3

EsoDoom.AotBlocks[0x5607c] = function(S)
        -- 0x0005607c ADDI
        S.R15 = BitAnd((S.R20 + (-1)), 0xFFFFFFFF)
        -- 0x00056080 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00056084 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00056088 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005608c ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056090 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00056094 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00056098 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005609c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560a0 JAL
        S.R1 = 0x560a4
        S.pc = 0x54fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x5607c] = 10

EsoDoom.AotBlocks[0x56098] = function(S)
        -- 0x00056098 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005609c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560a0 JAL
        S.R1 = 0x560a4
        S.pc = 0x54fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x56098] = 3

EsoDoom.AotBlocks[0x560a0] = function(S)
        -- 0x000560a0 JAL
        S.R1 = 0x560a4
        S.pc = 0x54fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x560a0] = 1

EsoDoom.AotBlocks[0x560a4] = function(S)
        -- 0x000560a4 SW
        S.mem[(S.R2 + (32))] = S.R10
        -- 0x000560a8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000560ac ADDI
        S.R23 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x000560b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560b4 JAL
        S.R1 = 0x560b8
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x560a4] = 5

EsoDoom.AotBlocks[0x560b8] = function(S)
        -- 0x000560b8 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000560bc ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560c0 ADDI
        S.R12 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000560c4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560c8 JAL
        S.R1 = 0x560cc
        S.pc = 0x581fc
        return
end
EsoDoom.AotBlockInsnCounts[0x560b8] = 5

EsoDoom.AotBlocks[0x560cc] = function(S)
        -- 0x000560cc LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x000560d0 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000560d4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56170 else S.pc = 0x560d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x560cc] = 3

EsoDoom.AotBlocks[0x560d8] = function(S)
        -- 0x000560d8 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x000560dc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000560e0 JAL
        S.R1 = 0x560e4
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x560d8] = 3

EsoDoom.AotBlocks[0x560e4] = function(S)
        -- 0x000560e4 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x000560e8 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x000560ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000560f0 JAL
        S.R1 = 0x560f4
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x560e4] = 4

EsoDoom.AotBlocks[0x560f4] = function(S)
        -- 0x000560f4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x000560f8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000560fc BNE
        if S.R14 ~= S.R0 then S.pc = 0x561f0 else S.pc = 0x56100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x560f4] = 3

EsoDoom.AotBlocks[0x56100] = function(S)
        -- 0x00056100 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056104 BEQ
        if S.R15 == S.R0 then S.pc = 0x56478 else S.pc = 0x56108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56100] = 2

EsoDoom.AotBlocks[0x56108] = function(S)
        -- 0x00056108 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x561c0 else S.pc = 0x5610c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56108] = 1

EsoDoom.AotBlocks[0x5610c] = function(S)
        -- 0x0005610c LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056110 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056114 ADDI
        S.R25 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056118 BEQ
        if S.R15 == S.R19 then S.pc = 0x56410 else S.pc = 0x5611c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5610c] = 4

EsoDoom.AotBlocks[0x5611c] = function(S)
        -- 0x0005611c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056120 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056124 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056128 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005612c JAL
        S.R1 = 0x56130
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5611c] = 5

EsoDoom.AotBlocks[0x56130] = function(S)
        -- 0x00056130 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056134 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056138 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005613c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056140 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056144 BEQ
        if S.R21 == S.R27 then S.pc = 0x561dc else S.pc = 0x56148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56130] = 6

EsoDoom.AotBlocks[0x56148] = function(S)
        -- 0x00056148 JAL
        S.R1 = 0x5614c
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56148] = 1

EsoDoom.AotBlocks[0x5614c] = function(S)
        -- 0x0005614c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056150 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056154 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056158 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005615c ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00056160 JAL
        S.R1 = 0x56164
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5614c] = 6

EsoDoom.AotBlocks[0x56164] = function(S)
        -- 0x00056164 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056168 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005616c JAL
        S.pc = 0x56098
        return
end
EsoDoom.AotBlockInsnCounts[0x56164] = 3

EsoDoom.AotBlocks[0x56170] = function(S)
        -- 0x00056170 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056174 JAL
        S.R1 = 0x56178
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x56170] = 2

EsoDoom.AotBlocks[0x56178] = function(S)
        -- 0x00056178 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56190 else S.pc = 0x5617c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56178] = 1

EsoDoom.AotBlocks[0x5617c] = function(S)
        -- 0x0005617c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x00056180 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00056184 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00056188 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0005618c BNE
        if S.R15 ~= S.R0 then S.pc = 0x56208 else S.pc = 0x56190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5617c] = 5

EsoDoom.AotBlocks[0x56190] = function(S)
        -- 0x00056190 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056194 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056198 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005619c JAL
        S.R1 = 0x561a0
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x56190] = 4

EsoDoom.AotBlocks[0x561a0] = function(S)
        -- 0x000561a0 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000561a4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000561a8 JAL
        S.R1 = 0x561ac
        S.pc = 0x581a4
        return
end
EsoDoom.AotBlockInsnCounts[0x561a0] = 3

EsoDoom.AotBlocks[0x561ac] = function(S)
        -- 0x000561ac BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x564c8 else S.pc = 0x561b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x561ac] = 1

EsoDoom.AotBlocks[0x561b0] = function(S)
        -- 0x000561b0 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000561b4 BEQ
        if S.R23 == S.R15 then S.pc = 0x56450 else S.pc = 0x561b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x561b0] = 2

EsoDoom.AotBlocks[0x561b8] = function(S)
        -- 0x000561b8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x000561bc ADDI
        S.R23 = BitAnd((S.R15 + (49)), 0xFFFFFFFF)
        -- 0x000561c0 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x000561c4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000561c8 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000561cc ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000561d0 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000561d4 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000561d8 JAL
        S.pc = 0x55aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x561b8] = 9

EsoDoom.AotBlocks[0x561c0] = function(S)
        -- 0x000561c0 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x000561c4 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000561c8 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000561cc ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000561d0 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000561d4 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x000561d8 JAL
        S.pc = 0x55aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x561c0] = 7

EsoDoom.AotBlocks[0x561dc] = function(S)
        -- 0x000561dc JAL
        S.R1 = 0x561e0
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x561dc] = 1

EsoDoom.AotBlocks[0x561e0] = function(S)
        -- 0x000561e0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000561e4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000561e8 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000561ec JAL
        S.pc = 0x56098
        return
end
EsoDoom.AotBlockInsnCounts[0x561e0] = 4

EsoDoom.AotBlocks[0x561e8] = function(S)
        -- 0x000561e8 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000561ec JAL
        S.pc = 0x56098
        return
end
EsoDoom.AotBlockInsnCounts[0x561e8] = 2

EsoDoom.AotBlocks[0x561f0] = function(S)
        -- 0x000561f0 BLT
        do local a = S.R25; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56470 else S.pc = 0x561f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x561f0] = 1

EsoDoom.AotBlocks[0x561f4] = function(S)
        -- 0x000561f4 LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x000561f8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x000561fc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00056200 BEQ
        if S.R14 == S.R0 then S.pc = 0x56470 else S.pc = 0x56204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x561f4] = 4

EsoDoom.AotBlocks[0x56204] = function(S)
        -- 0x00056204 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5610c else S.pc = 0x56208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56204] = 1

EsoDoom.AotBlocks[0x56208] = function(S)
        -- 0x00056208 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x0005620c BEQ
        if S.R23 == S.R15 then S.pc = 0x56450 else S.pc = 0x56210 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56208] = 2

EsoDoom.AotBlocks[0x56210] = function(S)
        -- 0x00056210 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x00056214 SB
        do local a = S.R19 + (0)
          local v = S.R23; local m = a % 4
          if m == 0 then
            local old = S.mem[a] or 0
            S.mem[a] = (old - (old % 0x100)) + (v % 0x100)
          elseif m == 1 then
            local base = a - 1; local old = S.mem[base] or 0
            local low = old % 0x100
            local upper = math.floor(old / 0x10000) * 0x10000
            S.mem[base] = low + upper + ((v % 0x100) * 0x100)
          elseif m == 2 then
            local base = a - 2; local old = S.mem[base] or 0
            local low16 = old % 0x10000
            local top = math.floor(old / 0x1000000) * 0x1000000
            S.mem[base] = low16 + top + ((v % 0x100) * 0x10000)
          else
            local base = a - 3; local old = S.mem[base] or 0
            S.mem[base] = (old % 0x1000000) + ((v % 0x100) * 0x1000000)
          end end
        -- 0x00056218 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005621c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056220 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056224 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056228 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005622c JAL
        S.pc = 0x55aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x56210] = 8

EsoDoom.AotBlocks[0x56230] = function(S)
        -- 0x00056230 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x00056234 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056238 JAL
        S.pc = 0x55b34
        return
end
EsoDoom.AotBlockInsnCounts[0x56230] = 3

EsoDoom.AotBlocks[0x5623c] = function(S)
        -- 0x0005623c ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056240 SUB
        S.R25 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x00056244 ADDI
        S.R16 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056248 SW
        S.mem[(S.R2 + (28))] = S.R22
        -- 0x0005624c SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00056250 JAL
        S.pc = 0x5544c
        return
end
EsoDoom.AotBlockInsnCounts[0x5623c] = 6

EsoDoom.AotBlocks[0x56254] = function(S)
        -- 0x00056254 BEQ
        if S.R19 == S.R0 then S.pc = 0x55c54 else S.pc = 0x56258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56254] = 1

EsoDoom.AotBlocks[0x56258] = function(S)
        -- 0x00056258 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005625c BGE
        do local a = S.R0; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x55ca8 else S.pc = 0x56260 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56258] = 2

EsoDoom.AotBlocks[0x56260] = function(S)
        -- 0x00056260 AUIPC
        S.R15 = 0x491260
        -- 0x00056264 FLD
        S.fpu.fld(13, S.R15 + (720))
        -- 0x00056268 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005626c OP_FP
        S.fpu.op_fp(14, 0, 13, 0, 105)
        -- 0x00056270 OP_FP
        S.fpu.op_fp(15, 7, 15, 13, 9)
        -- 0x00056274 AUIPC
        S.R15 = 0x491274
        -- 0x00056278 FLD
        S.fpu.fld(13, S.R15 + (708))
        -- 0x0005627c LUI
        S.R13 = 0xfcc00000
        -- 0x00056280 ADDI
        S.R17 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056284 FMADD
        S.fpu.fmadd(14, 7, 15, 14, 1, 13)
        -- 0x00056288 FSD
        S.fpu.fsd(14, S.R2 + (40))
        -- 0x0005628c LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056290 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056294 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056298 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005629c JAL
        S.pc = 0x55b80
        return
end
EsoDoom.AotBlockInsnCounts[0x56260] = 16

EsoDoom.AotBlocks[0x562a0] = function(S)
        -- 0x000562a0 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x55720 else S.pc = 0x562a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x562a0] = 2

EsoDoom.AotBlocks[0x562a8] = function(S)
        -- 0x000562a8 JAL
        S.pc = 0x556cc
        return
end
EsoDoom.AotBlockInsnCounts[0x562a8] = 1

EsoDoom.AotBlocks[0x562ac] = function(S)
        -- 0x000562ac ADDI
        S.R25 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000562b0 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000562b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562bc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000562c0 JAL
        S.R1 = 0x562c4
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x562ac] = 6

EsoDoom.AotBlocks[0x562b0] = function(S)
        -- 0x000562b0 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x000562b4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000562b8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562bc SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x000562c0 JAL
        S.R1 = 0x562c4
        S.pc = 0x57eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x562b0] = 5

EsoDoom.AotBlocks[0x562c4] = function(S)
        -- 0x000562c4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000562c8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000562cc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000562d0 JAL
        S.R1 = 0x562d4
        S.pc = 0x57b04
        return
end
EsoDoom.AotBlockInsnCounts[0x562c4] = 4

EsoDoom.AotBlocks[0x562d4] = function(S)
        -- 0x000562d4 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x000562d8 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x000562dc ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000562e0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56440 else S.pc = 0x562e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x562d4] = 4

EsoDoom.AotBlocks[0x562e4] = function(S)
        -- 0x000562e4 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x000562e8 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000562ec ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000562f0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000562f4 JAL
        S.pc = 0x55784
        return
end
EsoDoom.AotBlockInsnCounts[0x562e4] = 5

EsoDoom.AotBlocks[0x562f8] = function(S)
        -- 0x000562f8 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x000562fc BNE
        if S.R13 ~= S.R0 then S.pc = 0x55d58 else S.pc = 0x56300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x562f8] = 2

EsoDoom.AotBlocks[0x56300] = function(S)
        -- 0x00056300 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056304 SLLI
        S.R13 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x00056308 BNE
        if S.R13 ~= S.R0 then S.pc = 0x55d58 else S.pc = 0x5630c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56300] = 3

EsoDoom.AotBlocks[0x5630c] = function(S)
        -- 0x0005630c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056310 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 20), 0xFFFFFFFF)
        -- 0x00056314 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x7ff)
        -- 0x00056318 BEQ
        if S.R13 == S.R0 then S.pc = 0x55d58 else S.pc = 0x5631c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5630c] = 4

EsoDoom.AotBlocks[0x5631c] = function(S)
        -- 0x0005631c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056320 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00056324 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00056328 JAL
        S.pc = 0x55d58
        return
end
EsoDoom.AotBlockInsnCounts[0x5631c] = 4

EsoDoom.AotBlocks[0x5632c] = function(S)
        -- 0x0005632c ADDI
        S.R15 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00056330 ADDI
        S.R18 = BitAnd((S.R22 + (2)), 0xFFFFFFFF)
        -- 0x00056334 SB
        do local a = S.R20 + (0)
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
        -- 0x00056338 JAL
        S.pc = 0x55aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x5632c] = 4

EsoDoom.AotBlocks[0x5633c] = function(S)
        -- 0x0005633c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056340 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056344 JAL
        S.pc = 0x56028
        return
end
EsoDoom.AotBlockInsnCounts[0x5633c] = 3

EsoDoom.AotBlocks[0x56348] = function(S)
        -- 0x00056348 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005634c ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056350 JAL
        S.pc = 0x56028
        return
end
EsoDoom.AotBlockInsnCounts[0x56348] = 3

EsoDoom.AotBlocks[0x56354] = function(S)
        -- 0x00056354 ADDI
        S.R14 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00056358 ADDI
        S.R17 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0005635c SB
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
        -- 0x00056360 JAL
        S.pc = 0x55c4c
        return
end
EsoDoom.AotBlockInsnCounts[0x56354] = 4

EsoDoom.AotBlocks[0x56364] = function(S)
        -- 0x00056364 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056368 JAL
        S.pc = 0x55e50
        return
end
EsoDoom.AotBlockInsnCounts[0x56364] = 2

EsoDoom.AotBlocks[0x5636c] = function(S)
        -- 0x0005636c ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x00056370 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00056374 JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x5636c] = 3

EsoDoom.AotBlocks[0x56378] = function(S)
        -- 0x00056378 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005637c JAL
        S.pc = 0x55c28
        return
end
EsoDoom.AotBlockInsnCounts[0x56378] = 2

EsoDoom.AotBlocks[0x56380] = function(S)
        -- 0x00056380 LW
        S.R11 = S.mem[(S.R21 + (4))] or 0
        -- 0x00056384 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056388 JAL
        S.R1 = 0x5638c
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x56380] = 3

EsoDoom.AotBlocks[0x5638c] = function(S)
        -- 0x0005638c ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056390 BEQ
        if S.R10 == S.R0 then S.pc = 0x5650c else S.pc = 0x56394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5638c] = 2

EsoDoom.AotBlocks[0x56394] = function(S)
        -- 0x00056394 LW
        S.R12 = S.mem[(S.R21 + (16))] or 0
        -- 0x00056398 ADDI
        S.R11 = BitAnd((S.R21 + (12)), 0xFFFFFFFF)
        -- 0x0005639c ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x000563a0 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x000563a4 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000563a8 JAL
        S.R1 = 0x563ac
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x56394] = 6

EsoDoom.AotBlocks[0x563ac] = function(S)
        -- 0x000563ac ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000563b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000563b4 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000563b8 JAL
        S.R1 = 0x563bc
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x563ac] = 4

EsoDoom.AotBlocks[0x563bc] = function(S)
        -- 0x000563bc ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000563c0 JAL
        S.pc = 0x5607c
        return
end
EsoDoom.AotBlockInsnCounts[0x563bc] = 2

EsoDoom.AotBlocks[0x563c4] = function(S)
        -- 0x000563c4 OP_FP
        S.fpu.op_fp(15, 7, 15, 15, 1)
        -- 0x000563c8 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000563cc OP_FP
        S.fpu.op_fp(13, 1, 14, 15, 81)
        -- 0x000563d0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x563e8 else S.pc = 0x563d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563c4] = 4

EsoDoom.AotBlocks[0x563d4] = function(S)
        -- 0x000563d4 OP_FP
        S.fpu.op_fp(13, 2, 15, 14, 81)
        -- 0x000563d8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000563dc BEQ
        if S.R13 == S.R0 then S.pc = 0x5583c else S.pc = 0x563e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563d4] = 3

EsoDoom.AotBlocks[0x563e0] = function(S)
        -- 0x000563e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x000563e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x5583c else S.pc = 0x563e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x563e0] = 2

EsoDoom.AotBlocks[0x563e8] = function(S)
        -- 0x000563e8 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000563ec JAL
        S.pc = 0x55c28
        return
end
EsoDoom.AotBlockInsnCounts[0x563e8] = 2

EsoDoom.AotBlocks[0x563f0] = function(S)
        -- 0x000563f0 AUIPC
        S.R13 = 0x6a3f0
        -- 0x000563f4 ADDI
        S.R13 = BitAnd((S.R13 + (1176)), 0xFFFFFFFF)
        -- 0x000563f8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000563fc ADDI
        S.R11 = BitAnd((S.R0 + (431)), 0xFFFFFFFF)
        -- 0x00056400 AUIPC
        S.R10 = 0x6a400
        -- 0x00056404 ADDI
        S.R10 = BitAnd((S.R10 + (1180)), 0xFFFFFFFF)
        -- 0x00056408 SW
        S.mem[(S.R2 + (76))] = S.R27
        -- 0x0005640c JAL
        S.R1 = 0x56410
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x563f0] = 8

EsoDoom.AotBlocks[0x56410] = function(S)
        -- 0x00056410 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056414 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056418 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005641c LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056420 JAL
        S.pc = 0x55a58
        return
end
EsoDoom.AotBlockInsnCounts[0x56410] = 5

EsoDoom.AotBlocks[0x56424] = function(S)
        -- 0x00056424 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056428 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005642c ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056430 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00056434 BEQ
        if S.R15 == S.R13 then S.pc = 0x56428 else S.pc = 0x56438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56424] = 5

EsoDoom.AotBlocks[0x56428] = function(S)
        -- 0x00056428 LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005642c ADDI
        S.R19 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056430 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00056434 BEQ
        if S.R15 == S.R13 then S.pc = 0x56428 else S.pc = 0x56438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56428] = 4

EsoDoom.AotBlocks[0x56438] = function(S)
        -- 0x00056438 ADDI
        S.R18 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0005643c JAL
        S.pc = 0x5583c
        return
end
EsoDoom.AotBlockInsnCounts[0x56438] = 2

EsoDoom.AotBlocks[0x56440] = function(S)
        -- 0x00056440 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00056444 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00056448 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005644c JAL
        S.pc = 0x55d28
        return
end
EsoDoom.AotBlockInsnCounts[0x56440] = 4

EsoDoom.AotBlocks[0x56450] = function(S)
        -- 0x00056450 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x00056454 SB
        do local a = S.R19 + (0)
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
        -- 0x00056458 ADDI
        S.R13 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005645c ADDI
        S.R25 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00056460 ADDI
        S.R21 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056464 ADDI
        S.R18 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00056468 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005646c JAL
        S.pc = 0x55a80
        return
end
EsoDoom.AotBlockInsnCounts[0x56450] = 8

EsoDoom.AotBlocks[0x56470] = function(S)
        -- 0x00056470 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56190 else S.pc = 0x56474 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56470] = 1

EsoDoom.AotBlocks[0x56474] = function(S)
        -- 0x00056474 JAL
        S.pc = 0x561c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56474] = 1

EsoDoom.AotBlocks[0x56478] = function(S)
        -- 0x00056478 ADDI
        S.R15 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x0005647c BEQ
        if S.R23 == S.R15 then S.pc = 0x56450 else S.pc = 0x56480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56478] = 2

EsoDoom.AotBlocks[0x56480] = function(S)
        -- 0x00056480 BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x561b8 else S.pc = 0x56484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56480] = 1

EsoDoom.AotBlocks[0x56484] = function(S)
        -- 0x00056484 JAL
        S.pc = 0x561c0
        return
end
EsoDoom.AotBlockInsnCounts[0x56484] = 1

EsoDoom.AotBlocks[0x56488] = function(S)
        -- 0x00056488 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005648c JAL
        S.pc = 0x55f94
        return
end
EsoDoom.AotBlockInsnCounts[0x56488] = 2

EsoDoom.AotBlocks[0x56490] = function(S)
        -- 0x00056490 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00056494 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056498 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005649c JAL
        S.pc = 0x557e0
        return
end
EsoDoom.AotBlockInsnCounts[0x56490] = 4

EsoDoom.AotBlocks[0x56494] = function(S)
        -- 0x00056494 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056498 LW
        S.R27 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005649c JAL
        S.pc = 0x557e0
        return
end
EsoDoom.AotBlockInsnCounts[0x56494] = 3

EsoDoom.AotBlocks[0x564a0] = function(S)
        -- 0x000564a0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000564a4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000564a8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000564ac ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000564b0 JAL
        S.R1 = 0x564b4
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x564a0] = 5

EsoDoom.AotBlocks[0x564b4] = function(S)
        -- 0x000564b4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000564b8 ADDI
        S.R22 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x000564bc BNE
        if S.R19 ~= S.R0 then S.pc = 0x56494 else S.pc = 0x564c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x564b4] = 3

EsoDoom.AotBlocks[0x564c0] = function(S)
        -- 0x000564c0 LW
        S.R19 = S.mem[(S.R2 + (36))] or 0
        -- 0x000564c4 JAL
        S.pc = 0x56058
        return
end
EsoDoom.AotBlockInsnCounts[0x564c0] = 2

EsoDoom.AotBlocks[0x564c8] = function(S)
        -- 0x000564c8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x561c0 else S.pc = 0x564cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x564c8] = 1

EsoDoom.AotBlocks[0x564cc] = function(S)
        -- 0x000564cc ANDI
        S.R15 = EsoDoom.BitAnd(S.R23, 0x1)
        -- 0x000564d0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x561b0 else S.pc = 0x564d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x564cc] = 2

EsoDoom.AotBlocks[0x564d4] = function(S)
        -- 0x000564d4 JAL
        S.pc = 0x561c0
        return
end
EsoDoom.AotBlockInsnCounts[0x564d4] = 1

EsoDoom.AotBlocks[0x564d8] = function(S)
        -- 0x000564d8 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000564dc JAL
        S.pc = 0x55b34
        return
end
EsoDoom.AotBlockInsnCounts[0x564d8] = 2

EsoDoom.AotBlocks[0x564e0] = function(S)
        -- 0x000564e0 SW
        S.mem[(S.R8 + (60))] = S.R0
        -- 0x000564e4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000564e8 JAL
        S.pc = 0x554c8
        return
end
EsoDoom.AotBlockInsnCounts[0x564e0] = 3

EsoDoom.AotBlocks[0x564ec] = function(S)
        -- 0x000564ec SUB
        S.R26 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000564f0 BGE
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56500 else S.pc = 0x564f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x564ec] = 2

EsoDoom.AotBlocks[0x564f4] = function(S)
        -- 0x000564f4 ADDI
        S.R14 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000564f8 SUB
        S.R25 = BitAnd((S.R25 - S.R19), 0xFFFFFFFF)
        -- 0x000564fc JAL
        S.pc = 0x55684
        return
end
EsoDoom.AotBlockInsnCounts[0x564f4] = 3

EsoDoom.AotBlocks[0x56500] = function(S)
        -- 0x00056500 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00056504 ADD
        S.R14 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00056508 JAL
        S.pc = 0x55684
        return
end
EsoDoom.AotBlockInsnCounts[0x56500] = 3

EsoDoom.AotBlocks[0x5650c] = function(S)
        -- 0x0005650c AUIPC
        S.R13 = 0x6a50c
        -- 0x00056510 ADDI
        S.R13 = BitAnd((S.R13 + (892)), 0xFFFFFFFF)
        -- 0x00056514 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056518 ADDI
        S.R11 = BitAnd((S.R0 + (751)), 0xFFFFFFFF)
        -- 0x0005651c AUIPC
        S.R10 = 0x6a51c
        -- 0x00056520 ADDI
        S.R10 = BitAnd((S.R10 + (896)), 0xFFFFFFFF)
        -- 0x00056524 JAL
        S.R1 = 0x56528
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x5650c] = 7

EsoDoom.AotBlocks[0x56528] = function(S)
        -- 0x00056528 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005652c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00056530 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00056534 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00056538 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0005653c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056540 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00056544 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056548 AUIPC
        S.R19 = 0x491548
        -- 0x0005654c ADDI
        S.R19 = BitAnd((S.R19 + (-1916)), 0xFFFFFFFF)
        -- 0x00056550 JAL
        S.R1 = 0x56554
        S.pc = 0x4c568
        return
end
EsoDoom.AotBlockInsnCounts[0x56528] = 11

EsoDoom.AotBlocks[0x56554] = function(S)
        -- 0x00056554 LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056558 LUI
        S.R14 = 0x1000
        -- 0x0005655c LW
        S.R9 = S.mem[(S.R15 + (4))] or 0
        -- 0x00056560 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffffc)
        -- 0x00056564 ADDI
        S.R15 = BitAnd((S.R9 + (2047)), 0xFFFFFFFF)
        -- 0x00056568 ADDI
        S.R15 = BitAnd((S.R15 + (2032)), 0xFFFFFFFF)
        -- 0x0005656c SUB
        S.R8 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x00056570 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 12), 0xFFFFFFFF)
        -- 0x00056574 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056578 SLLI
        S.R8 = BitAnd((S.R8 * 4096), 0xFFFFFFFF)
        -- 0x0005657c BLT
        do local a = S.R8; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56598 else S.pc = 0x56580 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56554] = 11

EsoDoom.AotBlocks[0x56580] = function(S)
        -- 0x00056580 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056584 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056588 JAL
        S.R1 = 0x5658c
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x56580] = 3

EsoDoom.AotBlocks[0x5658c] = function(S)
        -- 0x0005658c LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056590 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00056594 BEQ
        if S.R10 == S.R15 then S.pc = 0x565c0 else S.pc = 0x56598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5658c] = 3

EsoDoom.AotBlocks[0x56598] = function(S)
        -- 0x00056598 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005659c JAL
        S.R1 = 0x565a0
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x56598] = 2

EsoDoom.AotBlocks[0x565a0] = function(S)
        -- 0x000565a0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000565a4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000565a8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000565ac LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x000565b0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000565b4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000565b8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000565bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565a0] = 8

EsoDoom.AotBlocks[0x565c0] = function(S)
        -- 0x000565c0 SUB
        S.R11 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x000565c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000565c8 JAL
        S.R1 = 0x565cc
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x565c0] = 3

EsoDoom.AotBlocks[0x565cc] = function(S)
        -- 0x000565cc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000565d0 BEQ
        if S.R10 == S.R15 then S.pc = 0x56620 else S.pc = 0x565d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x565cc] = 2

EsoDoom.AotBlocks[0x565d4] = function(S)
        -- 0x000565d4 LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x000565d8 AUIPC
        S.R15 = 0x4cc5d8
        -- 0x000565dc LW
        S.R15 = S.mem[(S.R15 + (-1892))] or 0
        -- 0x000565e0 SUB
        S.R9 = BitAnd((S.R9 - S.R8), 0xFFFFFFFF)
        -- 0x000565e4 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R9, 0x1), 0xFFFFFFFF)
        -- 0x000565e8 SW
        S.mem[(S.R14 + (4))] = S.R9
        -- 0x000565ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000565f0 SUB
        S.R15 = BitAnd((S.R15 - S.R8), 0xFFFFFFFF)
        -- 0x000565f4 AUIPC
        S.R14 = 0x4cc5f4
        -- 0x000565f8 SW
        S.mem[(S.R14 + (-1920))] = S.R15
        -- 0x000565fc JAL
        S.R1 = 0x56600
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x565d4] = 11

EsoDoom.AotBlocks[0x56600] = function(S)
        -- 0x00056600 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056604 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00056608 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005660c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00056610 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056614 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056618 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005661c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56600] = 8

EsoDoom.AotBlocks[0x56620] = function(S)
        -- 0x00056620 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056624 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00056628 JAL
        S.R1 = 0x5662c
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x56620] = 3

EsoDoom.AotBlocks[0x5662c] = function(S)
        -- 0x0005662c LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x00056630 ADDI
        S.R13 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x00056634 SUB
        S.R15 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x00056638 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56598 else S.pc = 0x5663c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5662c] = 4

EsoDoom.AotBlocks[0x5663c] = function(S)
        -- 0x0005663c LW
        S.R13 = S.mem[(S.R3 + (-1340))] or 0
        -- 0x00056640 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056644 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00056648 SUB
        S.R10 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x0005664c AUIPC
        S.R15 = 0x4cc64c
        -- 0x00056650 SW
        S.mem[(S.R15 + (-2008))] = S.R10
        -- 0x00056654 JAL
        S.pc = 0x56598
        return
end
EsoDoom.AotBlockInsnCounts[0x5663c] = 7

EsoDoom.AotBlocks[0x56658] = function(S)
        -- 0x00056658 BEQ
        if S.R11 == S.R0 then S.pc = 0x56780 else S.pc = 0x5665c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56658] = 1

EsoDoom.AotBlocks[0x5665c] = function(S)
        -- 0x0005665c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00056660 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00056664 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00056668 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005666c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00056670 JAL
        S.R1 = 0x56674
        S.pc = 0x4c568
        return
end
EsoDoom.AotBlockInsnCounts[0x5665c] = 6

EsoDoom.AotBlocks[0x56674] = function(S)
        -- 0x00056674 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056678 AUIPC
        S.R17 = 0x490678
        -- 0x0005667c ADDI
        S.R17 = BitAnd((S.R17 + (1876)), 0xFFFFFFFF)
        -- 0x00056680 LW
        S.R16 = S.mem[(S.R17 + (8))] or 0
        -- 0x00056684 LW
        S.R10 = S.mem[(S.R11 + (-4))] or 0
        -- 0x00056688 ADDI
        S.R14 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x0005668c ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0xfffffffe)
        -- 0x00056690 ADD
        S.R12 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00056694 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x00056698 ANDI
        S.R6 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x0005669c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x000566a0 BEQ
        if S.R16 == S.R12 then S.pc = 0x56830 else S.pc = 0x566a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56674] = 12

EsoDoom.AotBlocks[0x566a4] = function(S)
        -- 0x000566a4 SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x000566a8 ADD
        S.R16 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x000566ac LW
        S.R16 = S.mem[(S.R16 + (4))] or 0
        -- 0x000566b0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x1)
        -- 0x000566b4 BNE
        if S.R6 ~= S.R0 then S.pc = 0x56748 else S.pc = 0x566b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566a4] = 5

EsoDoom.AotBlocks[0x566b8] = function(S)
        -- 0x000566b8 LW
        S.R6 = S.mem[(S.R11 + (-8))] or 0
        -- 0x000566bc AUIPC
        S.R10 = 0x4906bc
        -- 0x000566c0 ADDI
        S.R10 = BitAnd((S.R10 + (1816)), 0xFFFFFFFF)
        -- 0x000566c4 SUB
        S.R14 = BitAnd((S.R14 - S.R6), 0xFFFFFFFF)
        -- 0x000566c8 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x000566cc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x000566d0 BEQ
        if S.R11 == S.R10 then S.pc = 0x56804 else S.pc = 0x566d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566b8] = 7

EsoDoom.AotBlocks[0x566d4] = function(S)
        -- 0x000566d4 LW
        S.R6 = S.mem[(S.R14 + (12))] or 0
        -- 0x000566d8 SW
        S.mem[(S.R11 + (12))] = S.R6
        -- 0x000566dc SW
        S.mem[(S.R6 + (8))] = S.R11
        -- 0x000566e0 BEQ
        if S.R16 == S.R0 then S.pc = 0x56878 else S.pc = 0x566e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566d4] = 4

EsoDoom.AotBlocks[0x566e4] = function(S)
        -- 0x000566e4 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000566e8 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000566ec SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000566f0 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x000566f4 BLTU
        if S.R13 < S.R15 then S.pc = 0x56798 else S.pc = 0x566f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566e4] = 5

EsoDoom.AotBlocks[0x566f0] = function(S)
        -- 0x000566f0 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x000566f4 BLTU
        if S.R13 < S.R15 then S.pc = 0x56798 else S.pc = 0x566f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x566f0] = 2

EsoDoom.AotBlocks[0x566f8] = function(S)
        -- 0x000566f8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x000566fc ADDI
        S.R13 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x00056700 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00056704 ADD
        S.R13 = BitAnd((S.R17 + S.R13), 0xFFFFFFFF)
        -- 0x00056708 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x0005670c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x00056710 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056714 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00056718 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0005671c ADDI
        S.R11 = BitAnd((S.R13 + (-8)), 0xFFFFFFFF)
        -- 0x00056720 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x00056724 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00056728 SW
        S.mem[(S.R17 + (4))] = S.R15
        -- 0x0005672c SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00056730 SW
        S.mem[(S.R12 + (12))] = S.R14
        -- 0x00056734 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056738 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005673c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056740 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056744 JAL
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x566f8] = 20

EsoDoom.AotBlocks[0x56734] = function(S)
        -- 0x00056734 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056738 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005673c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056740 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056744 JAL
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x56734] = 5

EsoDoom.AotBlocks[0x56748] = function(S)
        -- 0x00056748 BNE
        if S.R16 ~= S.R0 then S.pc = 0x56784 else S.pc = 0x5674c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56748] = 1

EsoDoom.AotBlocks[0x5674c] = function(S)
        -- 0x0005674c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056750 AUIPC
        S.R10 = 0x490750
        -- 0x00056754 ADDI
        S.R10 = BitAnd((S.R10 + (1668)), 0xFFFFFFFF)
        -- 0x00056758 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005675c ORI
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056760 ADD
        S.R11 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00056764 BEQ
        if S.R13 == S.R10 then S.pc = 0x568c4 else S.pc = 0x56768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5674c] = 7

EsoDoom.AotBlocks[0x56758] = function(S)
        -- 0x00056758 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005675c ORI
        S.R16 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x00056760 ADD
        S.R11 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00056764 BEQ
        if S.R13 == S.R10 then S.pc = 0x568c4 else S.pc = 0x56768 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56758] = 4

EsoDoom.AotBlocks[0x56768] = function(S)
        -- 0x00056768 LW
        S.R12 = S.mem[(S.R12 + (12))] or 0
        -- 0x0005676c SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x00056770 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x00056774 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x00056778 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005677c JAL
        S.pc = 0x566f0
        return
end
EsoDoom.AotBlockInsnCounts[0x56768] = 6

EsoDoom.AotBlocks[0x56780] = function(S)
        -- 0x00056780 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56780] = 1

EsoDoom.AotBlocks[0x56784] = function(S)
        -- 0x00056784 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x00056788 SW
        S.mem[(S.R11 + (-4))] = S.R10
        -- 0x0005678c SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x00056790 ADDI
        S.R13 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00056794 BGEU
        if S.R13 >= S.R15 then S.pc = 0x566f8 else S.pc = 0x56798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56784] = 5

EsoDoom.AotBlocks[0x56798] = function(S)
        -- 0x00056798 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 9), 0xFFFFFFFF)
        -- 0x0005679c ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000567a0 BLTU
        if S.R12 < S.R13 then S.pc = 0x56880 else S.pc = 0x567a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56798] = 3

EsoDoom.AotBlocks[0x567a4] = function(S)
        -- 0x000567a4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000567a8 ADDI
        S.R11 = BitAnd((S.R13 + (57)), 0xFFFFFFFF)
        -- 0x000567ac SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000567b0 ADDI
        S.R12 = BitAnd((S.R13 + (56)), 0xFFFFFFFF)
        -- 0x000567b4 ADD
        S.R11 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000567b8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x000567bc ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x000567c0 BNE
        if S.R11 ~= S.R13 then S.pc = 0x567d0 else S.pc = 0x567c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567a4] = 8

EsoDoom.AotBlocks[0x567b4] = function(S)
        -- 0x000567b4 ADD
        S.R11 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000567b8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x000567bc ADDI
        S.R11 = BitAnd((S.R11 + (-8)), 0xFFFFFFFF)
        -- 0x000567c0 BNE
        if S.R11 ~= S.R13 then S.pc = 0x567d0 else S.pc = 0x567c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567b4] = 4

EsoDoom.AotBlocks[0x567c4] = function(S)
        -- 0x000567c4 JAL
        S.pc = 0x568e0
        return
end
EsoDoom.AotBlockInsnCounts[0x567c4] = 1

EsoDoom.AotBlocks[0x567c8] = function(S)
        -- 0x000567c8 LW
        S.R13 = S.mem[(S.R13 + (8))] or 0
        -- 0x000567cc BEQ
        if S.R11 == S.R13 then S.pc = 0x567dc else S.pc = 0x567d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x567c8] = 2

EsoDoom.AotBlocks[0x567d0] = function(S)
        -- 0x000567d0 LW
        S.R12 = S.mem[(S.R13 + (4))] or 0
        -- 0x000567d4 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x000567d8 BLTU
        if S.R15 < S.R12 then S.pc = 0x567c8 else S.pc = 0x567dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x567d0] = 3

EsoDoom.AotBlocks[0x567dc] = function(S)
        -- 0x000567dc LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x000567e0 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000567e4 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x000567e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000567ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000567f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000567f4 SW
        S.mem[(S.R11 + (8))] = S.R14
        -- 0x000567f8 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x000567fc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056800 JAL
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x567dc] = 10

EsoDoom.AotBlocks[0x567e0] = function(S)
        -- 0x000567e0 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x000567e4 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x000567e8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000567ec LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000567f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000567f4 SW
        S.mem[(S.R11 + (8))] = S.R14
        -- 0x000567f8 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x000567fc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00056800 JAL
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x567e0] = 9

EsoDoom.AotBlocks[0x56804] = function(S)
        -- 0x00056804 BNE
        if S.R16 ~= S.R0 then S.pc = 0x568a4 else S.pc = 0x56808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56804] = 1

EsoDoom.AotBlocks[0x56808] = function(S)
        -- 0x00056808 LW
        S.R11 = S.mem[(S.R12 + (12))] or 0
        -- 0x0005680c LW
        S.R12 = S.mem[(S.R12 + (8))] or 0
        -- 0x00056810 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00056814 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056818 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0005681c SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x00056820 SW
        S.mem[(S.R14 + (4))] = S.R15
        -- 0x00056824 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00056828 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005682c JAL
        S.pc = 0x56734
        return
end
EsoDoom.AotBlockInsnCounts[0x56808] = 10

EsoDoom.AotBlocks[0x56830] = function(S)
        -- 0x00056830 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056834 BNE
        if S.R6 ~= S.R0 then S.pc = 0x56854 else S.pc = 0x56838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56830] = 2

EsoDoom.AotBlocks[0x56838] = function(S)
        -- 0x00056838 LW
        S.R15 = S.mem[(S.R11 + (-8))] or 0
        -- 0x0005683c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00056840 LW
        S.R12 = S.mem[(S.R14 + (8))] or 0
        -- 0x00056844 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00056848 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0005684c SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x00056850 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x00056854 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056858 LW
        S.R15 = S.mem[(S.R3 + (-1336))] or 0
        -- 0x0005685c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00056860 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00056864 BLTU
        if S.R13 < S.R15 then S.pc = 0x56734 else S.pc = 0x56868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56838] = 12

EsoDoom.AotBlocks[0x56854] = function(S)
        -- 0x00056854 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x00056858 LW
        S.R15 = S.mem[(S.R3 + (-1336))] or 0
        -- 0x0005685c SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x00056860 SW
        S.mem[(S.R17 + (8))] = S.R14
        -- 0x00056864 BLTU
        if S.R13 < S.R15 then S.pc = 0x56734 else S.pc = 0x56868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56854] = 5

EsoDoom.AotBlocks[0x56868] = function(S)
        -- 0x00056868 LW
        S.R11 = S.mem[(S.R3 + (784))] or 0
        -- 0x0005686c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056870 JAL
        S.R1 = 0x56874
        S.pc = 0x56528
        return
end
EsoDoom.AotBlockInsnCounts[0x56868] = 3

EsoDoom.AotBlocks[0x56874] = function(S)
        -- 0x00056874 JAL
        S.pc = 0x56734
        return
end
EsoDoom.AotBlockInsnCounts[0x56874] = 1

EsoDoom.AotBlocks[0x56878] = function(S)
        -- 0x00056878 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005687c JAL
        S.pc = 0x56758
        return
end
EsoDoom.AotBlockInsnCounts[0x56878] = 2

EsoDoom.AotBlocks[0x56880] = function(S)
        -- 0x00056880 ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00056884 BGEU
        if S.R12 >= S.R13 then S.pc = 0x568b4 else S.pc = 0x56888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56880] = 2

EsoDoom.AotBlocks[0x56888] = function(S)
        -- 0x00056888 ADDI
        S.R12 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0005688c BLTU
        if S.R12 < S.R13 then S.pc = 0x568fc else S.pc = 0x56890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56888] = 2

EsoDoom.AotBlocks[0x56890] = function(S)
        -- 0x00056890 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x00056894 ADDI
        S.R11 = BitAnd((S.R13 + (111)), 0xFFFFFFFF)
        -- 0x00056898 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0005689c ADDI
        S.R12 = BitAnd((S.R13 + (110)), 0xFFFFFFFF)
        -- 0x000568a0 JAL
        S.pc = 0x567b4
        return
end
EsoDoom.AotBlockInsnCounts[0x56890] = 5

EsoDoom.AotBlocks[0x568a4] = function(S)
        -- 0x000568a4 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000568a8 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x000568ac SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000568b0 JAL
        S.pc = 0x56734
        return
end
EsoDoom.AotBlockInsnCounts[0x568a4] = 4

EsoDoom.AotBlocks[0x568b4] = function(S)
        -- 0x000568b4 ADDI
        S.R11 = BitAnd((S.R13 + (92)), 0xFFFFFFFF)
        -- 0x000568b8 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x000568bc ADDI
        S.R12 = BitAnd((S.R13 + (91)), 0xFFFFFFFF)
        -- 0x000568c0 JAL
        S.pc = 0x567b4
        return
end
EsoDoom.AotBlockInsnCounts[0x568b4] = 4

EsoDoom.AotBlocks[0x568c4] = function(S)
        -- 0x000568c4 SW
        S.mem[(S.R17 + (20))] = S.R14
        -- 0x000568c8 SW
        S.mem[(S.R17 + (16))] = S.R14
        -- 0x000568cc SW
        S.mem[(S.R14 + (12))] = S.R10
        -- 0x000568d0 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x000568d4 SW
        S.mem[(S.R14 + (4))] = S.R16
        -- 0x000568d8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000568dc JAL
        S.pc = 0x56734
        return
end
EsoDoom.AotBlockInsnCounts[0x568c4] = 7

EsoDoom.AotBlocks[0x568e0] = function(S)
        -- 0x000568e0 LW
        S.R10 = S.mem[(S.R17 + (4))] or 0
        -- 0x000568e4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 2), 0xFFFFFFFF)
        -- 0x000568e8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000568ec SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x000568f0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x000568f4 SW
        S.mem[(S.R17 + (4))] = S.R15
        -- 0x000568f8 JAL
        S.pc = 0x567e0
        return
end
EsoDoom.AotBlockInsnCounts[0x568e0] = 7

EsoDoom.AotBlocks[0x568fc] = function(S)
        -- 0x000568fc ADDI
        S.R12 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x00056900 BLTU
        if S.R12 < S.R13 then S.pc = 0x56918 else S.pc = 0x56904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x568fc] = 2

EsoDoom.AotBlocks[0x56904] = function(S)
        -- 0x00056904 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00056908 ADDI
        S.R11 = BitAnd((S.R13 + (120)), 0xFFFFFFFF)
        -- 0x0005690c SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x00056910 ADDI
        S.R12 = BitAnd((S.R13 + (119)), 0xFFFFFFFF)
        -- 0x00056914 JAL
        S.pc = 0x567b4
        return
end
EsoDoom.AotBlockInsnCounts[0x56904] = 5

EsoDoom.AotBlocks[0x56918] = function(S)
        -- 0x00056918 ADDI
        S.R12 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0005691c BLTU
        if S.R12 < S.R13 then S.pc = 0x56934 else S.pc = 0x56920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56918] = 2

EsoDoom.AotBlocks[0x56920] = function(S)
        -- 0x00056920 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 18), 0xFFFFFFFF)
        -- 0x00056924 ADDI
        S.R11 = BitAnd((S.R13 + (125)), 0xFFFFFFFF)
        -- 0x00056928 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0005692c ADDI
        S.R12 = BitAnd((S.R13 + (124)), 0xFFFFFFFF)
        -- 0x00056930 JAL
        S.pc = 0x567b4
        return
end
EsoDoom.AotBlockInsnCounts[0x56920] = 5

EsoDoom.AotBlocks[0x56934] = function(S)
        -- 0x00056934 ADDI
        S.R11 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x00056938 ADDI
        S.R12 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0005693c JAL
        S.pc = 0x567b4
        return
end
EsoDoom.AotBlockInsnCounts[0x56934] = 3

EsoDoom.AotBlocks[0x56940] = function(S)
        -- 0x00056940 LW
        S.R16 = S.mem[(S.R10 + (16))] or 0
        -- 0x00056944 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00056948 BLT
        do local a = S.R28; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56958 else S.pc = 0x5694c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56940] = 3

EsoDoom.AotBlocks[0x5694c] = function(S)
        -- 0x0005694c SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00056950 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00056954 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5694c] = 3

EsoDoom.AotBlocks[0x56950] = function(S)
        -- 0x00056950 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00056954 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56950] = 2

EsoDoom.AotBlocks[0x56958] = function(S)
        -- 0x00056958 ADDI
        S.R6 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x0005695c SLLI
        S.R12 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056960 SLLI
        S.R15 = BitAnd((S.R28 * 4), 0xFFFFFFFF)
        -- 0x00056964 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1f)
        -- 0x00056968 ADD
        S.R12 = BitAnd((S.R6 + S.R12), 0xFFFFFFFF)
        -- 0x0005696c ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00056970 BEQ
        if S.R11 == S.R0 then S.pc = 0x569d4 else S.pc = 0x56974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56958] = 7

EsoDoom.AotBlocks[0x5696c] = function(S)
        -- 0x0005696c ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00056970 BEQ
        if S.R11 == S.R0 then S.pc = 0x569d4 else S.pc = 0x56974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5696c] = 2

EsoDoom.AotBlocks[0x56974] = function(S)
        -- 0x00056974 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056978 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005697c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00056980 BGEU
        if S.R15 >= S.R12 then S.pc = 0x56a10 else S.pc = 0x56984 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56974] = 4

EsoDoom.AotBlocks[0x56984] = function(S)
        -- 0x00056984 ADDI
        S.R29 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056988 SUB
        S.R29 = BitAnd((S.R29 - S.R11), 0xFFFFFFFF)
        -- 0x0005698c ADDI
        S.R17 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00056990 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056994 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056998 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005699c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R29 % 0x20)), 0xFFFFFFFF)
        -- 0x000569a0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000569a4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000569a8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000569ac SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000569b0 BLTU
        if S.R15 < S.R12 then S.pc = 0x56990 else S.pc = 0x569b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56984] = 12

EsoDoom.AotBlocks[0x56990] = function(S)
        -- 0x00056990 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056994 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056998 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005699c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R29 % 0x20)), 0xFFFFFFFF)
        -- 0x000569a0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000569a4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000569a8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000569ac SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000569b0 BLTU
        if S.R15 < S.R12 then S.pc = 0x56990 else S.pc = 0x569b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56990] = 9

EsoDoom.AotBlocks[0x569b4] = function(S)
        -- 0x000569b4 SUB
        S.R16 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x000569b8 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000569bc ADD
        S.R16 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x000569c0 SW
        S.mem[(S.R16 + (-4))] = S.R13
        -- 0x000569c4 ADDI
        S.R16 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x000569c8 BEQ
        if S.R13 == S.R0 then S.pc = 0x569fc else S.pc = 0x569cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x569b4] = 6

EsoDoom.AotBlocks[0x569cc] = function(S)
        -- 0x000569cc ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x000569d0 JAL
        S.pc = 0x569fc
        return
end
EsoDoom.AotBlockInsnCounts[0x569cc] = 2

EsoDoom.AotBlocks[0x569d4] = function(S)
        -- 0x000569d4 ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x000569d8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x5694c else S.pc = 0x569dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x569d4] = 2

EsoDoom.AotBlocks[0x569dc] = function(S)
        -- 0x000569dc LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000569e0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000569e4 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x000569e8 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x000569ec BLTU
        if S.R15 < S.R12 then S.pc = 0x569dc else S.pc = 0x569f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x569dc] = 5

EsoDoom.AotBlocks[0x569f0] = function(S)
        -- 0x000569f0 SUB
        S.R16 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x000569f4 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000569f8 ADD
        S.R16 = BitAnd((S.R6 + S.R16), 0xFFFFFFFF)
        -- 0x000569fc SUB
        S.R15 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00056a00 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056a04 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056a08 BEQ
        if S.R16 == S.R6 then S.pc = 0x56950 else S.pc = 0x56a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x569f0] = 7

EsoDoom.AotBlocks[0x569fc] = function(S)
        -- 0x000569fc SUB
        S.R15 = BitAnd((S.R16 - S.R6), 0xFFFFFFFF)
        -- 0x00056a00 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056a04 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056a08 BEQ
        if S.R16 == S.R6 then S.pc = 0x56950 else S.pc = 0x56a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x569fc] = 4

EsoDoom.AotBlocks[0x56a00] = function(S)
        -- 0x00056a00 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00056a04 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00056a08 BEQ
        if S.R16 == S.R6 then S.pc = 0x56950 else S.pc = 0x56a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a00] = 3

EsoDoom.AotBlocks[0x56a0c] = function(S)
        -- 0x00056a0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a0c] = 1

EsoDoom.AotBlocks[0x56a10] = function(S)
        -- 0x00056a10 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00056a14 BEQ
        if S.R13 == S.R0 then S.pc = 0x5694c else S.pc = 0x56a18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a10] = 2

EsoDoom.AotBlocks[0x56a18] = function(S)
        -- 0x00056a18 ADDI
        S.R16 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00056a1c ADDI
        S.R16 = BitAnd((S.R16 + (4)), 0xFFFFFFFF)
        -- 0x00056a20 JAL
        S.pc = 0x569fc
        return
end
EsoDoom.AotBlockInsnCounts[0x56a18] = 3

EsoDoom.AotBlocks[0x56a24] = function(S)
        -- 0x00056a24 LW
        S.R16 = S.mem[(S.R11 + (0))] or 0
        -- 0x00056a28 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00056a2c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00056a30 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00056a34 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00056a38 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00056a3c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00056a40 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00056a44 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00056a48 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00056a4c SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00056a50 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00056a54 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00056a58 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00056a5c SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00056a60 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056a64 LBU
        do local a = S.R16 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a68 ADDI
        S.R17 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056a6c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00056a70 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056a74 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00056a78 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056a7c ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a80 BNE
        if S.R11 ~= S.R17 then S.pc = 0x570bc else S.pc = 0x56a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a24] = 24

EsoDoom.AotBlocks[0x56a68] = function(S)
        -- 0x00056a68 ADDI
        S.R17 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056a6c ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00056a70 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056a74 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00056a78 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056a7c ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a80 BNE
        if S.R11 ~= S.R17 then S.pc = 0x570bc else S.pc = 0x56a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a68] = 7

EsoDoom.AotBlocks[0x56a84] = function(S)
        -- 0x00056a84 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00056a88 ADDI
        S.R14 = BitAnd((S.R16 + (3)), 0xFFFFFFFF)
        -- 0x00056a8c ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a90 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056a98 BEQ
        if S.R11 == S.R15 then S.pc = 0x56a8c else S.pc = 0x56a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a84] = 6

EsoDoom.AotBlocks[0x56a8c] = function(S)
        -- 0x00056a8c ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056a90 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056a94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056a98 BEQ
        if S.R11 == S.R15 then S.pc = 0x56a8c else S.pc = 0x56a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a8c] = 4

EsoDoom.AotBlocks[0x56a9c] = function(S)
        -- 0x00056a9c SUB
        S.R16 = BitAnd((S.R9 - S.R16), 0xFFFFFFFF)
        -- 0x00056aa0 ADDI
        S.R25 = BitAnd((S.R16 + (-2)), 0xFFFFFFFF)
        -- 0x00056aa4 AUIPC
        S.R21 = 0x47caa4
        -- 0x00056aa8 ADDI
        S.R21 = BitAnd((S.R21 + (-484)), 0xFFFFFFFF)
        -- 0x00056aac ADD
        S.R11 = BitAnd((S.R21 + S.R11), 0xFFFFFFFF)
        -- 0x00056ab0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ab4 BEQ
        if S.R15 == S.R0 then S.pc = 0x56d68 else S.pc = 0x56ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56a9c] = 7

EsoDoom.AotBlocks[0x56aa4] = function(S)
        -- 0x00056aa4 AUIPC
        S.R21 = 0x47caa4
        -- 0x00056aa8 ADDI
        S.R21 = BitAnd((S.R21 + (-484)), 0xFFFFFFFF)
        -- 0x00056aac ADD
        S.R11 = BitAnd((S.R21 + S.R11), 0xFFFFFFFF)
        -- 0x00056ab0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ab4 BEQ
        if S.R15 == S.R0 then S.pc = 0x56d68 else S.pc = 0x56ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56aa4] = 5

EsoDoom.AotBlocks[0x56ab8] = function(S)
        -- 0x00056ab8 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056abc ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ac0 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ac4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ac8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056acc BEQ
        if S.R15 == S.R0 then S.pc = 0x56f00 else S.pc = 0x56ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ab8] = 6

EsoDoom.AotBlocks[0x56ad0] = function(S)
        -- 0x00056ad0 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056ad4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ad8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056adc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ae0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ae4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56ad4 else S.pc = 0x56ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ad0] = 6

EsoDoom.AotBlocks[0x56ad4] = function(S)
        -- 0x00056ad4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ad8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056adc ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ae0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ae4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56ad4 else S.pc = 0x56ae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ad4] = 5

EsoDoom.AotBlocks[0x56ae8] = function(S)
        -- 0x00056ae8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056aec ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056af0 AUIPC
        S.R11 = 0x67af0
        -- 0x00056af4 ADDI
        S.R11 = BitAnd((S.R11 + (-348)), 0xFFFFFFFF)
        -- 0x00056af8 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x00056afc JAL
        S.R1 = 0x56b00
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x56ae8] = 6

EsoDoom.AotBlocks[0x56b00] = function(S)
        -- 0x00056b00 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056b04 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056b08 BEQ
        if S.R10 == S.R0 then S.pc = 0x56c5c else S.pc = 0x56b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b00] = 3

EsoDoom.AotBlocks[0x56b0c] = function(S)
        -- 0x00056b0c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056b10 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b14 BEQ
        if S.R8 == S.R0 then S.pc = 0x56b20 else S.pc = 0x56b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b0c] = 3

EsoDoom.AotBlocks[0x56b18] = function(S)
        -- 0x00056b18 SUB
        S.R22 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x00056b1c SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056b20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056b24 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056b28 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056b2c BEQ
        if S.R15 == S.R13 then S.pc = 0x56c7c else S.pc = 0x56b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b18] = 6

EsoDoom.AotBlocks[0x56b20] = function(S)
        -- 0x00056b20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056b24 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056b28 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056b2c BEQ
        if S.R15 == S.R13 then S.pc = 0x56c7c else S.pc = 0x56b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b20] = 4

EsoDoom.AotBlocks[0x56b30] = function(S)
        -- 0x00056b30 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056b34 BNE
        if S.R20 ~= S.R0 then S.pc = 0x56d1c else S.pc = 0x56b38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b30] = 2

EsoDoom.AotBlocks[0x56b38] = function(S)
        -- 0x00056b38 SUB
        S.R15 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x00056b3c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00056b40 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00056b44 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b48 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56b58 else S.pc = 0x56b4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b38] = 5

EsoDoom.AotBlocks[0x56b4c] = function(S)
        -- 0x00056b4c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00056b50 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00056b54 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56b4c else S.pc = 0x56b58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b4c] = 3

EsoDoom.AotBlocks[0x56b58] = function(S)
        -- 0x00056b58 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056b5c JAL
        S.R1 = 0x56b60
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x56b58] = 2

EsoDoom.AotBlocks[0x56b60] = function(S)
        -- 0x00056b60 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056b64 BEQ
        if S.R10 == S.R0 then S.pc = 0x572b4 else S.pc = 0x56b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b60] = 2

EsoDoom.AotBlocks[0x56b68] = function(S)
        -- 0x00056b68 ADDI
        S.R20 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00056b6c ADDI
        S.R17 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056b70 BGEU
        if S.R9 >= S.R8 then S.pc = 0x570f4 else S.pc = 0x56b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b68] = 3

EsoDoom.AotBlocks[0x56b6c] = function(S)
        -- 0x00056b6c ADDI
        S.R17 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056b70 BGEU
        if S.R9 >= S.R8 then S.pc = 0x570f4 else S.pc = 0x56b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b6c] = 2

EsoDoom.AotBlocks[0x56b74] = function(S)
        -- 0x00056b74 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b78 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056b7c ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056b80 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056b84 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056b88 ADDI
        S.R15 = BitAnd((S.R15 + (-46)), 0xFFFFFFFF)
        -- 0x00056b8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x56b94 else S.pc = 0x56b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b74] = 7

EsoDoom.AotBlocks[0x56b80] = function(S)
        -- 0x00056b80 LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056b84 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056b88 ADDI
        S.R15 = BitAnd((S.R15 + (-46)), 0xFFFFFFFF)
        -- 0x00056b8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x56b94 else S.pc = 0x56b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b80] = 4

EsoDoom.AotBlocks[0x56b90] = function(S)
        -- 0x00056b90 BGEU
        if S.R8 >= S.R9 then S.pc = 0x56c0c else S.pc = 0x56b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b90] = 1

EsoDoom.AotBlocks[0x56b94] = function(S)
        -- 0x00056b94 BEQ
        if S.R13 == S.R6 then S.pc = 0x56c44 else S.pc = 0x56b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b94] = 1

EsoDoom.AotBlocks[0x56b98] = function(S)
        -- 0x00056b98 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00056b9c ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00056ba0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ba4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ba8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bac ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00056bb0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056bb4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00056bb8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56b80 else S.pc = 0x56bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56b98] = 9

EsoDoom.AotBlocks[0x56ba0] = function(S)
        -- 0x00056ba0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ba4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ba8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056bac ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00056bb0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x00056bb4 OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R14), 0xFFFFFFFF)
        -- 0x00056bb8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56b80 else S.pc = 0x56bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ba0] = 7

EsoDoom.AotBlocks[0x56bb8] = function(S)
        -- 0x00056bb8 BNE
        if S.R8 ~= S.R9 then S.pc = 0x56b80 else S.pc = 0x56bbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bb8] = 1

EsoDoom.AotBlocks[0x56bbc] = function(S)
        -- 0x00056bbc ADDI
        S.R8 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056bc0 SUB
        S.R8 = BitAnd((S.R8 - S.R20), 0xFFFFFFFF)
        -- 0x00056bc4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00056bc8 SW
        S.mem[(S.R17 + (0))] = S.R16
        -- 0x00056bcc ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00056bd0 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056bd4 JAL
        S.R1 = 0x56bd8
        S.pc = 0x57960
        return
end
EsoDoom.AotBlockInsnCounts[0x56bbc] = 7

EsoDoom.AotBlocks[0x56bd8] = function(S)
        -- 0x00056bd8 LW
        S.R9 = S.mem[(S.R18 + (0))] or 0
        -- 0x00056bdc SLLI
        S.R8 = BitAnd((S.R8 * 8), 0xFFFFFFFF)
        -- 0x00056be0 SUB
        S.R10 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x00056be4 BLT
        do local a = S.R9; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56dc8 else S.pc = 0x56be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bd8] = 4

EsoDoom.AotBlocks[0x56be8] = function(S)
        -- 0x00056be8 BLT
        do local a = S.R10; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57050 else S.pc = 0x56bec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56be8] = 1

EsoDoom.AotBlocks[0x56bec] = function(S)
        -- 0x00056bec LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056bf0 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57030 else S.pc = 0x56bf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bec] = 2

EsoDoom.AotBlocks[0x56bf4] = function(S)
        -- 0x00056bf4 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056bf8 BLT
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x56e94 else S.pc = 0x56bfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56bf4] = 2

EsoDoom.AotBlocks[0x56bfc] = function(S)
        -- 0x00056bfc ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056c00 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056c04 SW
        S.mem[(S.R26 + (0))] = S.R22
        -- 0x00056c08 JAL
        S.pc = 0x56d28
        return
end
EsoDoom.AotBlockInsnCounts[0x56bfc] = 4

EsoDoom.AotBlocks[0x56c00] = function(S)
        -- 0x00056c00 SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056c04 SW
        S.mem[(S.R26 + (0))] = S.R22
        -- 0x00056c08 JAL
        S.pc = 0x56d28
        return
end
EsoDoom.AotBlockInsnCounts[0x56c00] = 3

EsoDoom.AotBlocks[0x56c0c] = function(S)
        -- 0x00056c0c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056c10 AUIPC
        S.R11 = 0x67c10
        -- 0x00056c14 ADDI
        S.R11 = BitAnd((S.R11 + (-636)), 0xFFFFFFFF)
        -- 0x00056c18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056c1c SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00056c20 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00056c24 SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00056c28 JAL
        S.R1 = 0x56c2c
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x56c0c] = 8

EsoDoom.AotBlocks[0x56c2c] = function(S)
        -- 0x00056c2c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00056c30 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00056c34 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00056c38 ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056c3c BEQ
        if S.R10 == S.R0 then S.pc = 0x56bb8 else S.pc = 0x56c40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c2c] = 5

EsoDoom.AotBlocks[0x56c40] = function(S)
        -- 0x00056c40 BNE
        if S.R13 ~= S.R6 then S.pc = 0x56b98 else S.pc = 0x56c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c40] = 1

EsoDoom.AotBlocks[0x56c44] = function(S)
        -- 0x00056c44 SW
        S.mem[(S.R17 + (0))] = S.R16
        -- 0x00056c48 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056c4c ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x00056c50 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00056c54 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056c58 JAL
        S.pc = 0x56ba0
        return
end
EsoDoom.AotBlockInsnCounts[0x56c44] = 6

EsoDoom.AotBlocks[0x56c5c] = function(S)
        -- 0x00056c5c BEQ
        if S.R8 == S.R0 then S.pc = 0x5708c else S.pc = 0x56c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c5c] = 1

EsoDoom.AotBlocks[0x56c60] = function(S)
        -- 0x00056c60 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c64 SUB
        S.R22 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x00056c68 ADDI
        S.R13 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056c6c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056c70 SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056c74 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056c78 BNE
        if S.R15 ~= S.R13 then S.pc = 0x56b30 else S.pc = 0x56c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c60] = 7

EsoDoom.AotBlocks[0x56c6c] = function(S)
        -- 0x00056c6c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x00056c70 SLLI
        S.R22 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00056c74 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00056c78 BNE
        if S.R15 ~= S.R13 then S.pc = 0x56b30 else S.pc = 0x56c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c6c] = 4

EsoDoom.AotBlocks[0x56c7c] = function(S)
        -- 0x00056c7c LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c80 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x00056c84 BEQ
        if S.R15 == S.R14 then S.pc = 0x57048 else S.pc = 0x56c88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c7c] = 3

EsoDoom.AotBlocks[0x56c88] = function(S)
        -- 0x00056c88 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x00056c8c BNE
        if S.R15 ~= S.R14 then S.pc = 0x56e88 else S.pc = 0x56c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c88] = 2

EsoDoom.AotBlocks[0x56c90] = function(S)
        -- 0x00056c90 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056c94 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c98 ADDI
        S.R12 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00056c9c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ca0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ca4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056ca8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056cac ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cb4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b30 else S.pc = 0x56cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c90] = 10

EsoDoom.AotBlocks[0x56c94] = function(S)
        -- 0x00056c94 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056c98 ADDI
        S.R12 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x00056c9c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ca0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ca4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056ca8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056cac ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cb4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b30 else S.pc = 0x56cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c94] = 9

EsoDoom.AotBlocks[0x56c9c] = function(S)
        -- 0x00056c9c ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056ca0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ca4 ADDI
        S.R10 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00056ca8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056cac ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cb4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b30 else S.pc = 0x56cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56c9c] = 7

EsoDoom.AotBlocks[0x56ca8] = function(S)
        -- 0x00056ca8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056cac ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00056cb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cb4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56b30 else S.pc = 0x56cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ca8] = 4

EsoDoom.AotBlocks[0x56cb8] = function(S)
        -- 0x00056cb8 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cbc ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00056cc0 ADDI
        S.R13 = BitAnd((S.R13 + (-16)), 0xFFFFFFFF)
        -- 0x00056cc4 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056cc8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ccc ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056cd0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056cd4 BLTU
        if S.R10 < S.R15 then S.pc = 0x56d08 else S.pc = 0x56cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cb8] = 8

EsoDoom.AotBlocks[0x56cd8] = function(S)
        -- 0x00056cd8 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00056cdc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056ce0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00056ce4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056ce8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00056cec ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00056cf0 ADD
        S.R13 = BitAnd((S.R21 + S.R13), 0xFFFFFFFF)
        -- 0x00056cf4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056cf8 ADDI
        S.R13 = BitAnd((S.R15 + (-16)), 0xFFFFFFFF)
        -- 0x00056cfc ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00056d00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056d04 BGEU
        if S.R10 >= S.R15 then S.pc = 0x56cd8 else S.pc = 0x56d08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56cd8] = 12

EsoDoom.AotBlocks[0x56d00] = function(S)
        -- 0x00056d00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00056d04 BGEU
        if S.R10 >= S.R15 then S.pc = 0x56cd8 else S.pc = 0x56d08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d00] = 2

EsoDoom.AotBlocks[0x56d08] = function(S)
        -- 0x00056d08 BEQ
        if S.R11 == S.R0 then S.pc = 0x56d10 else S.pc = 0x56d0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d08] = 1

EsoDoom.AotBlocks[0x56d0c] = function(S)
        -- 0x00056d0c SUB
        S.R13 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00056d10 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056d14 ADD
        S.R22 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00056d18 BEQ
        if S.R20 == S.R0 then S.pc = 0x56b38 else S.pc = 0x56d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d0c] = 4

EsoDoom.AotBlocks[0x56d10] = function(S)
        -- 0x00056d10 SW
        S.mem[(S.R19 + (0))] = S.R14
        -- 0x00056d14 ADD
        S.R22 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x00056d18 BEQ
        if S.R20 == S.R0 then S.pc = 0x56b38 else S.pc = 0x56d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d10] = 3

EsoDoom.AotBlocks[0x56d1c] = function(S)
        -- 0x00056d1c SLTIU
        S.R8 = (S.R25 < 0x1) and 1 or 0
        -- 0x00056d20 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00056d24 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x6)
        -- 0x00056d28 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056d2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d30 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00056d34 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00056d38 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00056d3c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00056d40 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00056d44 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00056d48 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00056d4c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056d50 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056d54 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056d58 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056d5c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056d60 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056d64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d1c] = 19

EsoDoom.AotBlocks[0x56d28] = function(S)
        -- 0x00056d28 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00056d2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056d30 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00056d34 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00056d38 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00056d3c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00056d40 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00056d44 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00056d48 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00056d4c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00056d50 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00056d54 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00056d58 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00056d5c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00056d60 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00056d64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d28] = 16

EsoDoom.AotBlocks[0x56d68] = function(S)
        -- 0x00056d68 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056d6c AUIPC
        S.R11 = 0x67d6c
        -- 0x00056d70 ADDI
        S.R11 = BitAnd((S.R11 + (-984)), 0xFFFFFFFF)
        -- 0x00056d74 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056d78 JAL
        S.R1 = 0x56d7c
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x56d68] = 5

EsoDoom.AotBlocks[0x56d6c] = function(S)
        -- 0x00056d6c AUIPC
        S.R11 = 0x67d6c
        -- 0x00056d70 ADDI
        S.R11 = BitAnd((S.R11 + (-984)), 0xFFFFFFFF)
        -- 0x00056d74 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056d78 JAL
        S.R1 = 0x56d7c
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x56d6c] = 4

EsoDoom.AotBlocks[0x56d7c] = function(S)
        -- 0x00056d7c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056d80 BNE
        if S.R10 ~= S.R0 then S.pc = 0x56f08 else S.pc = 0x56d84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d7c] = 2

EsoDoom.AotBlocks[0x56d84] = function(S)
        -- 0x00056d84 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d88 ADDI
        S.R8 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00056d8c ADD
        S.R15 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00056d90 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056d94 BEQ
        if S.R15 == S.R0 then S.pc = 0x56f10 else S.pc = 0x56d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d84] = 5

EsoDoom.AotBlocks[0x56d98] = function(S)
        -- 0x00056d98 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00056d9c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056da0 BNE
        if S.R14 ~= S.R15 then S.pc = 0x571fc else S.pc = 0x56da4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56d98] = 3

EsoDoom.AotBlocks[0x56da4] = function(S)
        -- 0x00056da4 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056da8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00056dac BEQ
        if S.R15 == S.R14 then S.pc = 0x56da4 else S.pc = 0x56db0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56da4] = 3

EsoDoom.AotBlocks[0x56db0] = function(S)
        -- 0x00056db0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056db4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056db8 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056dbc SLTIU
        S.R20 = (S.R15 < 0x1) and 1 or 0
        -- 0x00056dc0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56ad0 else S.pc = 0x56dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56db0] = 5

EsoDoom.AotBlocks[0x56dc4] = function(S)
        -- 0x00056dc4 JAL
        S.pc = 0x56f00
        return
end
EsoDoom.AotBlockInsnCounts[0x56dc4] = 1

EsoDoom.AotBlocks[0x56dc8] = function(S)
        -- 0x00056dc8 SUB
        S.R8 = BitAnd((S.R10 - S.R9), 0xFFFFFFFF)
        -- 0x00056dcc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056dd0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056dd4 JAL
        S.R1 = 0x56dd8
        S.pc = 0x58860
        return
end
EsoDoom.AotBlockInsnCounts[0x56dc8] = 4

EsoDoom.AotBlocks[0x56dd8] = function(S)
        -- 0x00056dd8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00056ddc BEQ
        if S.R10 == S.R0 then S.pc = 0x56e0c else S.pc = 0x56de0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56dd8] = 2

EsoDoom.AotBlocks[0x56de0] = function(S)
        -- 0x00056de0 ADDI
        S.R14 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x00056de4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00056de8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056dec ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056df0 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056df4 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056df8 SLL
        S.R15 = BitAnd((S.R21 * 2^(S.R14 % 0x20)), 0xFFFFFFFF)
        -- 0x00056dfc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00056e00 BEQ
        if S.R15 == S.R0 then S.pc = 0x56e0c else S.pc = 0x56e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56de0] = 9

EsoDoom.AotBlocks[0x56e04] = function(S)
        -- 0x00056e04 BLT
        do local a = S.R21; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57150 else S.pc = 0x56e08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e04] = 1

EsoDoom.AotBlocks[0x56e08] = function(S)
        -- 0x00056e08 ADDI
        S.R21 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056e0c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056e10 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e14 JAL
        S.R1 = 0x56e18
        S.pc = 0x56940
        return
end
EsoDoom.AotBlockInsnCounts[0x56e08] = 4

EsoDoom.AotBlocks[0x56e0c] = function(S)
        -- 0x00056e0c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00056e10 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e14 JAL
        S.R1 = 0x56e18
        S.pc = 0x56940
        return
end
EsoDoom.AotBlockInsnCounts[0x56e0c] = 3

EsoDoom.AotBlocks[0x56e18] = function(S)
        -- 0x00056e18 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00056e1c ADD
        S.R22 = BitAnd((S.R22 + S.R8), 0xFFFFFFFF)
        -- 0x00056e20 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57030 else S.pc = 0x56e24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e18] = 3

EsoDoom.AotBlocks[0x56e24] = function(S)
        -- 0x00056e24 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056e28 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x570c8 else S.pc = 0x56e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e24] = 2

EsoDoom.AotBlocks[0x56e2c] = function(S)
        -- 0x00056e2c SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056e30 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5710c else S.pc = 0x56e34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e2c] = 2

EsoDoom.AotBlocks[0x56e34] = function(S)
        -- 0x00056e34 LW
        S.R14 = S.mem[(S.R18 + (12))] or 0
        -- 0x00056e38 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056e3c BEQ
        if S.R14 == S.R13 then S.pc = 0x56f24 else S.pc = 0x56e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e34] = 3

EsoDoom.AotBlocks[0x56e40] = function(S)
        -- 0x00056e40 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00056e44 BEQ
        if S.R14 == S.R13 then S.pc = 0x57184 else S.pc = 0x56e48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e40] = 2

EsoDoom.AotBlocks[0x56e48] = function(S)
        -- 0x00056e48 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e4c BNE
        if S.R14 ~= S.R13 then S.pc = 0x56f28 else S.pc = 0x56e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e48] = 2

EsoDoom.AotBlocks[0x56e50] = function(S)
        -- 0x00056e50 BNE
        if S.R22 ~= S.R9 then S.pc = 0x56f28 else S.pc = 0x56e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e50] = 1

EsoDoom.AotBlocks[0x56e54] = function(S)
        -- 0x00056e54 BEQ
        if S.R22 == S.R14 then S.pc = 0x56e6c else S.pc = 0x56e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e54] = 1

EsoDoom.AotBlocks[0x56e58] = function(S)
        -- 0x00056e58 ADDI
        S.R11 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056e5c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056e60 JAL
        S.R1 = 0x56e64
        S.pc = 0x58860
        return
end
EsoDoom.AotBlockInsnCounts[0x56e58] = 3

EsoDoom.AotBlocks[0x56e64] = function(S)
        -- 0x00056e64 BEQ
        if S.R10 == S.R0 then S.pc = 0x56f28 else S.pc = 0x56e68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e64] = 1

EsoDoom.AotBlocks[0x56e68] = function(S)
        -- 0x00056e68 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056e6c SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00056e70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e74 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056e78 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x00056e7c SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056e80 ADDI
        S.R8 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x00056e84 JAL
        S.pc = 0x56d28
        return
end
EsoDoom.AotBlockInsnCounts[0x56e68] = 8

EsoDoom.AotBlocks[0x56e6c] = function(S)
        -- 0x00056e6c SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00056e70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056e74 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x00056e78 SW
        S.mem[(S.R20 + (0))] = S.R15
        -- 0x00056e7c SW
        S.mem[(S.R24 + (0))] = S.R19
        -- 0x00056e80 ADDI
        S.R8 = BitAnd((S.R0 + (98)), 0xFFFFFFFF)
        -- 0x00056e84 JAL
        S.pc = 0x56d28
        return
end
EsoDoom.AotBlockInsnCounts[0x56e6c] = 7

EsoDoom.AotBlocks[0x56e88] = function(S)
        -- 0x00056e88 ADDI
        S.R12 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00056e8c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056e90 JAL
        S.pc = 0x56c9c
        return
end
EsoDoom.AotBlockInsnCounts[0x56e88] = 3

EsoDoom.AotBlocks[0x56e94] = function(S)
        -- 0x00056e94 SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00056e98 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56e34 else S.pc = 0x56e9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e94] = 2

EsoDoom.AotBlocks[0x56e9c] = function(S)
        -- 0x00056e9c ADDI
        S.R8 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00056ea0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ea4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x5713c else S.pc = 0x56ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56e9c] = 3

EsoDoom.AotBlocks[0x56ea0] = function(S)
        -- 0x00056ea0 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00056ea4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x5713c else S.pc = 0x56ea8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ea0] = 2

EsoDoom.AotBlocks[0x56ea8] = function(S)
        -- 0x00056ea8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 5), 0xFFFFFFFF)
        -- 0x00056eac SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056eb0 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00056eb4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056eb8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056ebc SLL
        S.R8 = BitAnd((S.R15 * 2^(S.R8 % 0x20)), 0xFFFFFFFF)
        -- 0x00056ec0 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R14)
        -- 0x00056ec4 SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00056ec8 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00056ecc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056ed0 BEQ
        if S.R8 == S.R0 then S.pc = 0x570fc else S.pc = 0x56ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ea8] = 11

EsoDoom.AotBlocks[0x56ed4] = function(S)
        -- 0x00056ed4 JAL
        S.R1 = 0x56ed8
        S.pc = 0x56940
        return
end
EsoDoom.AotBlockInsnCounts[0x56ed4] = 1

EsoDoom.AotBlocks[0x56ed8] = function(S)
        -- 0x00056ed8 LW
        S.R8 = S.mem[(S.R18 + (12))] or 0
        -- 0x00056edc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056ee0 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00056ee4 BEQ
        if S.R8 == S.R14 then S.pc = 0x56f40 else S.pc = 0x56ee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ed8] = 4

EsoDoom.AotBlocks[0x56ee8] = function(S)
        -- 0x00056ee8 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00056eec BEQ
        if S.R8 == S.R13 then S.pc = 0x57170 else S.pc = 0x56ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ee8] = 2

EsoDoom.AotBlocks[0x56ef0] = function(S)
        -- 0x00056ef0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056ef4 BEQ
        if S.R8 == S.R15 then S.pc = 0x571f0 else S.pc = 0x56ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ef0] = 2

EsoDoom.AotBlocks[0x56ef8] = function(S)
        -- 0x00056ef8 ADDI
        S.R8 = BitAnd((S.R0 + (18)), 0xFFFFFFFF)
        -- 0x00056efc JAL
        S.pc = 0x56c00
        return
end
EsoDoom.AotBlockInsnCounts[0x56ef8] = 2

EsoDoom.AotBlocks[0x56f00] = function(S)
        -- 0x00056f00 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056f04 JAL
        S.pc = 0x56ae8
        return
end
EsoDoom.AotBlockInsnCounts[0x56f00] = 2

EsoDoom.AotBlocks[0x56f08] = function(S)
        -- 0x00056f08 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00056f0c ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00056f10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x00056f14 ADDI
        S.R15 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056f18 BEQ
        if S.R14 == S.R15 then S.pc = 0x57178 else S.pc = 0x56f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f08] = 5

EsoDoom.AotBlocks[0x56f10] = function(S)
        -- 0x00056f10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x00056f14 ADDI
        S.R15 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056f18 BEQ
        if S.R14 == S.R15 then S.pc = 0x57178 else S.pc = 0x56f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f10] = 3

EsoDoom.AotBlocks[0x56f1c] = function(S)
        -- 0x00056f1c SW
        S.mem[(S.R19 + (0))] = S.R8
        -- 0x00056f20 JAL
        S.pc = 0x56d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x56f1c] = 2

EsoDoom.AotBlocks[0x56f24] = function(S)
        -- 0x00056f24 BEQ
        if S.R27 == S.R0 then S.pc = 0x56e6c else S.pc = 0x56f28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f24] = 1

EsoDoom.AotBlocks[0x56f28] = function(S)
        -- 0x00056f28 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00056f2c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00056f30 JAL
        S.R1 = 0x56f34
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x56f28] = 3

EsoDoom.AotBlocks[0x56f34] = function(S)
        -- 0x00056f34 ADDI
        S.R8 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00056f38 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00056f3c JAL
        S.pc = 0x56d28
        return
end
EsoDoom.AotBlockInsnCounts[0x56f34] = 3

EsoDoom.AotBlocks[0x56f40] = function(S)
        -- 0x00056f40 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00056f44 SUB
        S.R27 = BitAnd((S.R15 - S.R27), 0xFFFFFFFF)
        -- 0x00056f48 BEQ
        if S.R27 == S.R0 then S.pc = 0x570ec else S.pc = 0x56f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f40] = 3

EsoDoom.AotBlocks[0x56f48] = function(S)
        -- 0x00056f48 BEQ
        if S.R27 == S.R0 then S.pc = 0x570ec else S.pc = 0x56f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f48] = 1

EsoDoom.AotBlocks[0x56f4c] = function(S)
        -- 0x00056f4c LW
        S.R16 = S.mem[(S.R19 + (16))] or 0
        -- 0x00056f50 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056f54 ADDI
        S.R15 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00056f58 SLLI
        S.R17 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00056f5c ADD
        S.R12 = BitAnd((S.R20 + S.R17), 0xFFFFFFFF)
        -- 0x00056f60 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00056f64 JAL
        S.pc = 0x56f74
        return
end
EsoDoom.AotBlockInsnCounts[0x56f4c] = 7

EsoDoom.AotBlocks[0x56f68] = function(S)
        -- 0x00056f68 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00056f6c SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x00056f70 BGEU
        if S.R15 >= S.R12 then S.pc = 0x5718c else S.pc = 0x56f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f68] = 3

EsoDoom.AotBlocks[0x56f6c] = function(S)
        -- 0x00056f6c SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x00056f70 BGEU
        if S.R15 >= S.R12 then S.pc = 0x5718c else S.pc = 0x56f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f6c] = 2

EsoDoom.AotBlocks[0x56f74] = function(S)
        -- 0x00056f74 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00056f78 BEQ
        if S.R14 == S.R13 then S.pc = 0x56f68 else S.pc = 0x56f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f74] = 2

EsoDoom.AotBlocks[0x56f7c] = function(S)
        -- 0x00056f7c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00056f80 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00056f84 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00056f88 BEQ
        if S.R8 == S.R15 then S.pc = 0x571b8 else S.pc = 0x56f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f7c] = 4

EsoDoom.AotBlocks[0x56f8c] = function(S)
        -- 0x00056f8c ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x1f)
        -- 0x00056f90 BEQ
        if S.R9 == S.R0 then S.pc = 0x57168 else S.pc = 0x56f94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56f8c] = 2

EsoDoom.AotBlocks[0x56f94] = function(S)
        -- 0x00056f94 ADD
        S.R17 = BitAnd((S.R21 + S.R17), 0xFFFFFFFF)
        -- 0x00056f98 LW
        S.R10 = S.mem[(S.R17 + (-4))] or 0
        -- 0x00056f9c JAL
        S.R1 = 0x56fa0
        S.pc = 0x57960
        return
end
EsoDoom.AotBlockInsnCounts[0x56f94] = 3

EsoDoom.AotBlocks[0x56fa0] = function(S)
        -- 0x00056fa0 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00056fa4 SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x00056fa8 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57168 else S.pc = 0x56fac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fa0] = 3

EsoDoom.AotBlocks[0x56fac] = function(S)
        -- 0x00056fac LW
        S.R15 = S.mem[(S.R19 + (16))] or 0
        -- 0x00056fb0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57294 else S.pc = 0x56fb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fac] = 2

EsoDoom.AotBlocks[0x56fb0] = function(S)
        -- 0x00056fb0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57294 else S.pc = 0x56fb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fb0] = 1

EsoDoom.AotBlocks[0x56fb4] = function(S)
        -- 0x00056fb4 LW
        S.R12 = S.mem[(S.R19 + (20))] or 0
        -- 0x00056fb8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00056fbc ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00056fc0 ADDI
        S.R14 = BitAnd((S.R19 + (24)), 0xFFFFFFFF)
        -- 0x00056fc4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056fc8 BGEU
        if S.R14 >= S.R13 then S.pc = 0x572a0 else S.pc = 0x56fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fb4] = 6

EsoDoom.AotBlocks[0x56fcc] = function(S)
        -- 0x00056fcc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00056fd0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00056fd4 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00056fd8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056fdc SLLI
        S.R15 = BitAnd((S.R15 * 2147483648), 0xFFFFFFFF)
        -- 0x00056fe0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00056fe4 SW
        S.mem[(S.R11 + (-4))] = S.R15
        -- 0x00056fe8 LW
        S.R12 = S.mem[(S.R14 + (-4))] or 0
        -- 0x00056fec SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056ff0 BLTU
        if S.R14 < S.R13 then S.pc = 0x56fd0 else S.pc = 0x56ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fcc] = 10

EsoDoom.AotBlocks[0x56fd0] = function(S)
        -- 0x00056fd0 LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00056fd4 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00056fd8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00056fdc SLLI
        S.R15 = BitAnd((S.R15 * 2147483648), 0xFFFFFFFF)
        -- 0x00056fe0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00056fe4 SW
        S.mem[(S.R11 + (-4))] = S.R15
        -- 0x00056fe8 LW
        S.R12 = S.mem[(S.R14 + (-4))] or 0
        -- 0x00056fec SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x00056ff0 BLTU
        if S.R14 < S.R13 then S.pc = 0x56fd0 else S.pc = 0x56ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56fd0] = 9

EsoDoom.AotBlocks[0x56ff4] = function(S)
        -- 0x00056ff4 SUB
        S.R15 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x00056ff8 ADDI
        S.R15 = BitAnd((S.R15 + (-25)), 0xFFFFFFFF)
        -- 0x00056ffc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057000 ADDI
        S.R14 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057004 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057008 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0005700c BEQ
        if S.R12 == S.R0 then S.pc = 0x57014 else S.pc = 0x57010 end
        return
end
EsoDoom.AotBlockInsnCounts[0x56ff4] = 7

EsoDoom.AotBlocks[0x57010] = function(S)
        -- 0x00057010 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057014 SUB
        S.R14 = BitAnd((S.R15 - S.R21), 0xFFFFFFFF)
        -- 0x00057018 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0005701c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00057020 BEQ
        if S.R15 == S.R21 then S.pc = 0x57298 else S.pc = 0x57024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57010] = 5

EsoDoom.AotBlocks[0x57014] = function(S)
        -- 0x00057014 SUB
        S.R14 = BitAnd((S.R15 - S.R21), 0xFFFFFFFF)
        -- 0x00057018 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0005701c SW
        S.mem[(S.R19 + (16))] = S.R14
        -- 0x00057020 BEQ
        if S.R15 == S.R21 then S.pc = 0x57298 else S.pc = 0x57024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57014] = 4

EsoDoom.AotBlocks[0x57024] = function(S)
        -- 0x00057024 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00057028 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005702c BGE
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57168 else S.pc = 0x57030 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57024] = 3

EsoDoom.AotBlocks[0x57030] = function(S)
        -- 0x00057030 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057034 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057038 JAL
        S.R1 = 0x5703c
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x57030] = 3

EsoDoom.AotBlocks[0x5703c] = function(S)
        -- 0x0005703c ADDI
        S.R8 = BitAnd((S.R0 + (163)), 0xFFFFFFFF)
        -- 0x00057040 SW
        S.mem[(S.R24 + (0))] = S.R0
        -- 0x00057044 JAL
        S.pc = 0x56d28
        return
end
EsoDoom.AotBlockInsnCounts[0x5703c] = 3

EsoDoom.AotBlocks[0x57048] = function(S)
        -- 0x00057048 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005704c JAL
        S.pc = 0x56c94
        return
end
EsoDoom.AotBlockInsnCounts[0x57048] = 2

EsoDoom.AotBlocks[0x57050] = function(S)
        -- 0x00057050 SUB
        S.R8 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x00057054 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057058 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005705c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057060 JAL
        S.R1 = 0x57064
        S.pc = 0x5801c
        return
end
EsoDoom.AotBlockInsnCounts[0x57050] = 5

EsoDoom.AotBlocks[0x57064] = function(S)
        -- 0x00057064 LW
        S.R15 = S.mem[(S.R18 + (8))] or 0
        -- 0x00057068 SUB
        S.R22 = BitAnd((S.R22 - S.R8), 0xFFFFFFFF)
        -- 0x0005706c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057070 BLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57030 else S.pc = 0x57074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57064] = 4

EsoDoom.AotBlocks[0x57074] = function(S)
        -- 0x00057074 LW
        S.R15 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057078 BGE
        do local a = S.R22; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56bfc else S.pc = 0x5707c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57074] = 2

EsoDoom.AotBlocks[0x5707c] = function(S)
        -- 0x0005707c SUB
        S.R22 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x00057080 ADDI
        S.R20 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00057084 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56e34 else S.pc = 0x57088 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5707c] = 3

EsoDoom.AotBlocks[0x57088] = function(S)
        -- 0x00057088 JAL
        S.pc = 0x56e9c
        return
end
EsoDoom.AotBlockInsnCounts[0x57088] = 1

EsoDoom.AotBlocks[0x5708c] = function(S)
        -- 0x0005708c LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057090 ADDI
        S.R8 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00057094 ADD
        S.R14 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00057098 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005709c BEQ
        if S.R14 == S.R0 then S.pc = 0x57204 else S.pc = 0x570a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5708c] = 5

EsoDoom.AotBlocks[0x570a0] = function(S)
        -- 0x000570a0 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000570a4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570a8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000570ac ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000570b0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570b4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x570a4 else S.pc = 0x570b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570a0] = 6

EsoDoom.AotBlocks[0x570a4] = function(S)
        -- 0x000570a4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570a8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000570ac ADD
        S.R13 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000570b0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000570b4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x570a4 else S.pc = 0x570b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570a4] = 5

EsoDoom.AotBlocks[0x570b8] = function(S)
        -- 0x000570b8 JAL
        S.pc = 0x56b18
        return
end
EsoDoom.AotBlockInsnCounts[0x570b8] = 1

EsoDoom.AotBlocks[0x570bc] = function(S)
        -- 0x000570bc ADDI
        S.R9 = BitAnd((S.R16 + (2)), 0xFFFFFFFF)
        -- 0x000570c0 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000570c4 JAL
        S.pc = 0x56aa4
        return
end
EsoDoom.AotBlockInsnCounts[0x570bc] = 3

EsoDoom.AotBlocks[0x570c8] = function(S)
        -- 0x000570c8 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000570cc BEQ
        if S.R21 == S.R0 then S.pc = 0x56c00 else S.pc = 0x570d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570c8] = 2

EsoDoom.AotBlocks[0x570cc] = function(S)
        -- 0x000570cc BEQ
        if S.R21 == S.R0 then S.pc = 0x56c00 else S.pc = 0x570d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570cc] = 1

EsoDoom.AotBlocks[0x570d0] = function(S)
        -- 0x000570d0 LW
        S.R15 = S.mem[(S.R18 + (12))] or 0
        -- 0x000570d4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000570d8 BEQ
        if S.R15 == S.R14 then S.pc = 0x56f40 else S.pc = 0x570dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x570d0] = 3

EsoDoom.AotBlocks[0x570dc] = function(S)
        -- 0x000570dc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000570e0 BEQ
        if S.R15 == S.R14 then S.pc = 0x56f48 else S.pc = 0x570e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x570dc] = 2

EsoDoom.AotBlocks[0x570e4] = function(S)
        -- 0x000570e4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000570e8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5711c else S.pc = 0x570ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x570e4] = 2

EsoDoom.AotBlocks[0x570ec] = function(S)
        -- 0x000570ec ORI
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, 0x10), 0xFFFFFFFF)
        -- 0x000570f0 JAL
        S.pc = 0x56c00
        return
end
EsoDoom.AotBlockInsnCounts[0x570ec] = 2

EsoDoom.AotBlocks[0x570f4] = function(S)
        -- 0x000570f4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000570f8 JAL
        S.pc = 0x56bbc
        return
end
EsoDoom.AotBlockInsnCounts[0x570f4] = 2

EsoDoom.AotBlocks[0x570fc] = function(S)
        -- 0x000570fc JAL
        S.R1 = 0x57100
        S.pc = 0x56940
        return
end
EsoDoom.AotBlockInsnCounts[0x570fc] = 1

EsoDoom.AotBlocks[0x57100] = function(S)
        -- 0x00057100 ADDI
        S.R8 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057104 LW
        S.R22 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057108 JAL
        S.pc = 0x570cc
        return
end
EsoDoom.AotBlockInsnCounts[0x57100] = 3

EsoDoom.AotBlocks[0x5710c] = function(S)
        -- 0x0005710c ADDI
        S.R8 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00057110 BEQ
        if S.R21 == S.R0 then S.pc = 0x56ea0 else S.pc = 0x57114 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5710c] = 2

EsoDoom.AotBlocks[0x57114] = function(S)
        -- 0x00057114 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057118 JAL
        S.pc = 0x56ea8
        return
end
EsoDoom.AotBlockInsnCounts[0x57114] = 2

EsoDoom.AotBlocks[0x5711c] = function(S)
        -- 0x0005711c ANDI
        S.R15 = EsoDoom.BitAnd(S.R21, 0x2)
        -- 0x00057120 BEQ
        if S.R15 == S.R0 then S.pc = 0x570ec else S.pc = 0x57124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5711c] = 2

EsoDoom.AotBlocks[0x57124] = function(S)
        -- 0x00057124 LW
        S.R15 = S.mem[(S.R20 + (0))] or 0
        -- 0x00057128 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x0005712c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00057130 BNE
        if S.R15 ~= S.R0 then S.pc = 0x56f4c else S.pc = 0x57134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57124] = 4

EsoDoom.AotBlocks[0x57134] = function(S)
        -- 0x00057134 ORI
        S.R8 = BitAnd(EsoDoom.BitOr(S.R8, 0x10), 0xFFFFFFFF)
        -- 0x00057138 JAL
        S.pc = 0x56c00
        return
end
EsoDoom.AotBlockInsnCounts[0x57134] = 2

EsoDoom.AotBlocks[0x5713c] = function(S)
        -- 0x0005713c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057140 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057144 JAL
        S.R1 = 0x57148
        S.pc = 0x58860
        return
end
EsoDoom.AotBlockInsnCounts[0x5713c] = 3

EsoDoom.AotBlocks[0x57148] = function(S)
        -- 0x00057148 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005714c JAL
        S.pc = 0x56ea8
        return
end
EsoDoom.AotBlockInsnCounts[0x57148] = 2

EsoDoom.AotBlocks[0x57150] = function(S)
        -- 0x00057150 ADDI
        S.R11 = BitAnd((S.R8 + (-2)), 0xFFFFFFFF)
        -- 0x00057154 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057158 JAL
        S.R1 = 0x5715c
        S.pc = 0x58860
        return
end
EsoDoom.AotBlockInsnCounts[0x57150] = 3

EsoDoom.AotBlocks[0x5715c] = function(S)
        -- 0x0005715c BEQ
        if S.R10 == S.R0 then S.pc = 0x56e08 else S.pc = 0x57160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5715c] = 1

EsoDoom.AotBlocks[0x57160] = function(S)
        -- 0x00057160 ADDI
        S.R21 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057164 JAL
        S.pc = 0x56e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x57160] = 2

EsoDoom.AotBlocks[0x57168] = function(S)
        -- 0x00057168 ADDI
        S.R8 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0005716c JAL
        S.pc = 0x56c00
        return
end
EsoDoom.AotBlockInsnCounts[0x57168] = 2

EsoDoom.AotBlocks[0x57170] = function(S)
        -- 0x00057170 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057174 JAL
        S.pc = 0x56f48
        return
end
EsoDoom.AotBlockInsnCounts[0x57170] = 2

EsoDoom.AotBlocks[0x57178] = function(S)
        -- 0x00057178 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005717c ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057180 JAL
        S.pc = 0x56c7c
        return
end
EsoDoom.AotBlockInsnCounts[0x57178] = 3

EsoDoom.AotBlocks[0x57184] = function(S)
        -- 0x00057184 BNE
        if S.R27 ~= S.R0 then S.pc = 0x56e6c else S.pc = 0x57188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57184] = 1

EsoDoom.AotBlocks[0x57188] = function(S)
        -- 0x00057188 JAL
        S.pc = 0x56f28
        return
end
EsoDoom.AotBlockInsnCounts[0x57188] = 1

EsoDoom.AotBlocks[0x5718c] = function(S)
        -- 0x0005718c LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00057190 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5720c else S.pc = 0x57194 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5718c] = 2

EsoDoom.AotBlocks[0x57194] = function(S)
        -- 0x00057194 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x00057198 ADDI
        S.R15 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0005719c ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x000571a0 SW
        S.mem[(S.R19 + (16))] = S.R15
        -- 0x000571a4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000571a8 SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x000571ac ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000571b0 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000571b4 BNE
        if S.R8 ~= S.R14 then S.pc = 0x56fb0 else S.pc = 0x571b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57194] = 9

EsoDoom.AotBlocks[0x571b8] = function(S)
        -- 0x000571b8 LW
        S.R15 = S.mem[(S.R18 + (0))] or 0
        -- 0x000571bc ADDI
        S.R8 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x000571c0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000571c4 BNE
        if S.R15 ~= S.R9 then S.pc = 0x56c00 else S.pc = 0x571c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x571b8] = 4

EsoDoom.AotBlocks[0x571c8] = function(S)
        -- 0x000571c8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 5), 0xFFFFFFFF)
        -- 0x000571cc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000571d0 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000571d4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000571d8 ADDI
        S.R8 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000571dc SLL
        S.R8 = BitAnd((S.R8 * 2^(S.R9 % 0x20)), 0xFFFFFFFF)
        -- 0x000571e0 AND
        S.R8 = EsoDoom.BitAnd(S.R8, S.R15)
        -- 0x000571e4 SLTIU
        S.R8 = (S.R8 < 0x1) and 1 or 0
        -- 0x000571e8 ADDI
        S.R8 = BitAnd((S.R8 + (33)), 0xFFFFFFFF)
        -- 0x000571ec JAL
        S.pc = 0x56c00
        return
end
EsoDoom.AotBlockInsnCounts[0x571c8] = 10

EsoDoom.AotBlocks[0x571f0] = function(S)
        -- 0x000571f0 ORI
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, 0x2), 0xFFFFFFFF)
        -- 0x000571f4 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000571f8 JAL
        S.pc = 0x57124
        return
end
EsoDoom.AotBlockInsnCounts[0x571f0] = 3

EsoDoom.AotBlocks[0x571fc] = function(S)
        -- 0x000571fc ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057200 JAL
        S.pc = 0x56ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x571fc] = 2

EsoDoom.AotBlocks[0x57204] = function(S)
        -- 0x00057204 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057208 JAL
        S.pc = 0x56b20
        return
end
EsoDoom.AotBlockInsnCounts[0x57204] = 2

EsoDoom.AotBlocks[0x5720c] = function(S)
        -- 0x0005720c LW
        S.R11 = S.mem[(S.R19 + (4))] or 0
        -- 0x00057210 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057214 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00057218 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005721c SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00057220 JAL
        S.R1 = 0x57224
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x5720c] = 6

EsoDoom.AotBlocks[0x57224] = function(S)
        -- 0x00057224 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057228 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005722c BEQ
        if S.R10 == S.R0 then S.pc = 0x572d0 else S.pc = 0x57230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57224] = 3

EsoDoom.AotBlocks[0x57230] = function(S)
        -- 0x00057230 LW
        S.R12 = S.mem[(S.R19 + (16))] or 0
        -- 0x00057234 ADDI
        S.R11 = BitAnd((S.R19 + (12)), 0xFFFFFFFF)
        -- 0x00057238 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x0005723c ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00057240 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00057244 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x00057248 JAL
        S.R1 = 0x5724c
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x57230] = 7

EsoDoom.AotBlocks[0x5724c] = function(S)
        -- 0x0005724c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057250 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057254 JAL
        S.R1 = 0x57258
        S.pc = 0x5769c
        return
end
EsoDoom.AotBlockInsnCounts[0x5724c] = 3

EsoDoom.AotBlocks[0x57258] = function(S)
        -- 0x00057258 LW
        S.R15 = S.mem[(S.R20 + (16))] or 0
        -- 0x0005725c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057260 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057264 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057268 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005726c ADD
        S.R14 = BitAnd((S.R20 + S.R14), 0xFFFFFFFF)
        -- 0x00057270 SW
        S.mem[(S.R20 + (16))] = S.R15
        -- 0x00057274 SW
        S.mem[(S.R14 + (20))] = S.R12
        -- 0x00057278 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005727c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057280 ADDI
        S.R21 = BitAnd((S.R20 + (20)), 0xFFFFFFFF)
        -- 0x00057284 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00057288 BEQ
        if S.R8 == S.R13 then S.pc = 0x571b8 else S.pc = 0x5728c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57258] = 13

EsoDoom.AotBlocks[0x5728c] = function(S)
        -- 0x0005728c BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x56f8c else S.pc = 0x57290 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5728c] = 1

EsoDoom.AotBlocks[0x57290] = function(S)
        -- 0x00057290 JAL
        S.pc = 0x56fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x57290] = 1

EsoDoom.AotBlocks[0x57294] = function(S)
        -- 0x00057294 SW
        S.mem[(S.R19 + (16))] = S.R0
        -- 0x00057298 SW
        S.mem[(S.R19 + (20))] = S.R0
        -- 0x0005729c JAL
        S.pc = 0x57024
        return
end
EsoDoom.AotBlockInsnCounts[0x57294] = 3

EsoDoom.AotBlocks[0x57298] = function(S)
        -- 0x00057298 SW
        S.mem[(S.R19 + (20))] = S.R0
        -- 0x0005729c JAL
        S.pc = 0x57024
        return
end
EsoDoom.AotBlockInsnCounts[0x57298] = 2

EsoDoom.AotBlocks[0x572a0] = function(S)
        -- 0x000572a0 SW
        S.mem[(S.R21 + (0))] = S.R12
        -- 0x000572a4 BEQ
        if S.R12 == S.R0 then S.pc = 0x57294 else S.pc = 0x572a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572a0] = 2

EsoDoom.AotBlocks[0x572a8] = function(S)
        -- 0x000572a8 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000572ac ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000572b0 JAL
        S.pc = 0x57014
        return
end
EsoDoom.AotBlockInsnCounts[0x572a8] = 3

EsoDoom.AotBlocks[0x572b4] = function(S)
        -- 0x000572b4 AUIPC
        S.R13 = 0x6a2b4
        -- 0x000572b8 ADDI
        S.R13 = BitAnd((S.R13 + (1492)), 0xFFFFFFFF)
        -- 0x000572bc ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572c0 ADDI
        S.R11 = BitAnd((S.R0 + (228)), 0xFFFFFFFF)
        -- 0x000572c4 AUIPC
        S.R10 = 0x6a2c4
        -- 0x000572c8 ADDI
        S.R10 = BitAnd((S.R10 + (1684)), 0xFFFFFFFF)
        -- 0x000572cc JAL
        S.R1 = 0x572d0
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x572b4] = 7

EsoDoom.AotBlocks[0x572d0] = function(S)
        -- 0x000572d0 AUIPC
        S.R13 = 0x6a2d0
        -- 0x000572d4 ADDI
        S.R13 = BitAnd((S.R13 + (1464)), 0xFFFFFFFF)
        -- 0x000572d8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000572dc ADDI
        S.R11 = BitAnd((S.R0 + (132)), 0xFFFFFFFF)
        -- 0x000572e0 AUIPC
        S.R10 = 0x6a2e0
        -- 0x000572e4 ADDI
        S.R10 = BitAnd((S.R10 + (1656)), 0xFFFFFFFF)
        -- 0x000572e8 JAL
        S.R1 = 0x572ec
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x572d0] = 7

EsoDoom.AotBlocks[0x572ec] = function(S)
        -- 0x000572ec LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x000572f0 ADDI
        S.R16 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x000572f4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000572f8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000572fc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057300 BEQ
        if S.R13 == S.R0 then S.pc = 0x57328 else S.pc = 0x57304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572ec] = 6

EsoDoom.AotBlocks[0x572f4] = function(S)
        -- 0x000572f4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000572f8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000572fc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057300 BEQ
        if S.R13 == S.R0 then S.pc = 0x57328 else S.pc = 0x57304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x572f4] = 4

EsoDoom.AotBlocks[0x57304] = function(S)
        -- 0x00057304 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057308 ADDI
        S.R12 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005730c BGEU
        if S.R16 >= S.R12 then S.pc = 0x5731c else S.pc = 0x57310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57304] = 3

EsoDoom.AotBlocks[0x57310] = function(S)
        -- 0x00057310 BEQ
        if S.R15 == S.R13 then S.pc = 0x572f4 else S.pc = 0x57314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57310] = 1

EsoDoom.AotBlocks[0x57314] = function(S)
        -- 0x00057314 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057318 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57314] = 2

EsoDoom.AotBlocks[0x5731c] = function(S)
        -- 0x0005731c ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00057320 BEQ
        if S.R15 == S.R13 then S.pc = 0x572f4 else S.pc = 0x57324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5731c] = 2

EsoDoom.AotBlocks[0x57324] = function(S)
        -- 0x00057324 JAL
        S.pc = 0x57314
        return
end
EsoDoom.AotBlockInsnCounts[0x57324] = 1

EsoDoom.AotBlocks[0x57328] = function(S)
        -- 0x00057328 SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x0005732c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057330 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57328] = 3

EsoDoom.AotBlocks[0x57334] = function(S)
        -- 0x00057334 LW
        S.R14 = S.mem[(S.R11 + (0))] or 0
        -- 0x00057338 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005733c SW
        S.mem[(S.R2 + (0))] = S.R19
        -- 0x00057340 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00057344 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057348 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0005734c ANDI
        S.R19 = EsoDoom.BitAnd(S.R14, 0x1f)
        -- 0x00057350 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00057354 BNE
        if S.R19 ~= S.R0 then S.pc = 0x574c0 else S.pc = 0x57358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57334] = 9

EsoDoom.AotBlocks[0x57358] = function(S)
        -- 0x00057358 ADDI
        S.R28 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x0005735c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057360 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057364 SW
        S.mem[(S.R8 + (-4))] = S.R0
        -- 0x00057368 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005736c BEQ
        if S.R13 == S.R0 then S.pc = 0x57500 else S.pc = 0x57370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57358] = 6

EsoDoom.AotBlocks[0x57360] = function(S)
        -- 0x00057360 LW
        S.R11 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057364 SW
        S.mem[(S.R8 + (-4))] = S.R0
        -- 0x00057368 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005736c BEQ
        if S.R13 == S.R0 then S.pc = 0x57500 else S.pc = 0x57370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57360] = 4

EsoDoom.AotBlocks[0x57370] = function(S)
        -- 0x00057370 SW
        S.mem[(S.R2 + (8))] = S.R9
        -- 0x00057374 SW
        S.mem[(S.R2 + (4))] = S.R18
        -- 0x00057378 ADDI
        S.R29 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005737c ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00057380 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057384 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057388 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005738c AUIPC
        S.R31 = 0x47c38c
        -- 0x00057390 ADDI
        S.R31 = BitAnd((S.R31 + (1332)), 0xFFFFFFFF)
        -- 0x00057394 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057398 ADDI
        S.R7 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005739c ADD
        S.R15 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x000573a0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000573a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57484 else S.pc = 0x573a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57370] = 14

EsoDoom.AotBlocks[0x5739c] = function(S)
        -- 0x0005739c ADD
        S.R15 = BitAnd((S.R31 + S.R13), 0xFFFFFFFF)
        -- 0x000573a0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000573a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57484 else S.pc = 0x573a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5739c] = 3

EsoDoom.AotBlocks[0x573a8] = function(S)
        -- 0x000573a8 BLTU
        if S.R7 < S.R13 then S.pc = 0x574f0 else S.pc = 0x573ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x573a8] = 1

EsoDoom.AotBlocks[0x573ac] = function(S)
        -- 0x000573ac BGE
        do local a = S.R5; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5740c else S.pc = 0x573b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x573ac] = 1

EsoDoom.AotBlocks[0x573b0] = function(S)
        -- 0x000573b0 BGEU
        if S.R16 >= S.R29 then S.pc = 0x573f0 else S.pc = 0x573b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573b0] = 1

EsoDoom.AotBlocks[0x573b4] = function(S)
        -- 0x000573b4 SLTI
        do local a = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (8)) and 1 or 0 end
        -- 0x000573b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x573f0 else S.pc = 0x573bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x573b4] = 2

EsoDoom.AotBlocks[0x573bc] = function(S)
        -- 0x000573bc SUB
        S.R14 = BitAnd((S.R9 - S.R14), 0xFFFFFFFF)
        -- 0x000573c0 LW
        S.R17 = S.mem[(S.R16 + (0))] or 0
        -- 0x000573c4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000573c8 SUB
        S.R18 = BitAnd((S.R7 - S.R14), 0xFFFFFFFF)
        -- 0x000573cc ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x000573d0 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x000573d4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000573d8 SLL
        S.R13 = BitAnd((S.R6 * 2^(S.R18 % 0x20)), 0xFFFFFFFF)
        -- 0x000573dc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x000573e0 SRL
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R6, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000573e4 SW
        S.mem[(S.R15 + (-4))] = S.R13
        -- 0x000573e8 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x000573ec BLTU
        if S.R15 < S.R29 then S.pc = 0x573d0 else S.pc = 0x573f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573bc] = 13

EsoDoom.AotBlocks[0x573d0] = function(S)
        -- 0x000573d0 LW
        S.R6 = S.mem[(S.R15 + (4))] or 0
        -- 0x000573d4 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000573d8 SLL
        S.R13 = BitAnd((S.R6 * 2^(S.R18 % 0x20)), 0xFFFFFFFF)
        -- 0x000573dc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R17), 0xFFFFFFFF)
        -- 0x000573e0 SRL
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R6, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000573e4 SW
        S.mem[(S.R15 + (-4))] = S.R13
        -- 0x000573e8 SW
        S.mem[(S.R15 + (0))] = S.R17
        -- 0x000573ec BLTU
        if S.R15 < S.R29 then S.pc = 0x573d0 else S.pc = 0x573f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573d0] = 8

EsoDoom.AotBlocks[0x573f0] = function(S)
        -- 0x000573f0 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000573f4 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5740c else S.pc = 0x573f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573f0] = 2

EsoDoom.AotBlocks[0x573f8] = function(S)
        -- 0x000573f8 ADDI
        S.R29 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x000573fc SW
        S.mem[(S.R16 + (-4))] = S.R0
        -- 0x00057400 ADDI
        S.R5 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00057404 ADDI
        S.R16 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00057408 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005740c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057410 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057414 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5739c else S.pc = 0x57418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x573f8] = 8

EsoDoom.AotBlocks[0x5740c] = function(S)
        -- 0x0005740c LBU
        do local a = S.R11 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057410 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057414 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5739c else S.pc = 0x57418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5740c] = 3

EsoDoom.AotBlocks[0x57418] = function(S)
        -- 0x00057418 BEQ
        if S.R30 == S.R0 then S.pc = 0x574f8 else S.pc = 0x5741c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57418] = 1

EsoDoom.AotBlocks[0x5741c] = function(S)
        -- 0x0005741c BGEU
        if S.R16 >= S.R29 then S.pc = 0x57428 else S.pc = 0x57420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5741c] = 1

EsoDoom.AotBlocks[0x57420] = function(S)
        -- 0x00057420 SLTI
        do local a = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (8)) and 1 or 0 end
        -- 0x00057424 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5752c else S.pc = 0x57428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57420] = 2

EsoDoom.AotBlocks[0x57428] = function(S)
        -- 0x00057428 BGEU
        if S.R12 >= S.R16 then S.pc = 0x574cc else S.pc = 0x5742c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57428] = 1

EsoDoom.AotBlocks[0x5742c] = function(S)
        -- 0x0005742c ADDI
        S.R14 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057430 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057434 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057438 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005743c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057440 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00057444 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57434 else S.pc = 0x57448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5742c] = 7

EsoDoom.AotBlocks[0x57434] = function(S)
        -- 0x00057434 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057438 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005743c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057440 SW
        S.mem[(S.R14 + (-4))] = S.R13
        -- 0x00057444 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57434 else S.pc = 0x57448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57434] = 5

EsoDoom.AotBlocks[0x57448] = function(S)
        -- 0x00057448 ADDI
        S.R13 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0005744c ADDI
        S.R14 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00057450 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057454 BGEU
        if S.R14 >= S.R13 then S.pc = 0x5757c else S.pc = 0x57458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57448] = 4

EsoDoom.AotBlocks[0x57458] = function(S)
        -- 0x00057458 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005745c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057460 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057464 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057468 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57460 else S.pc = 0x5746c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57458] = 5

EsoDoom.AotBlocks[0x57460] = function(S)
        -- 0x00057460 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057464 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057468 BGEU
        if S.R28 >= S.R15 then S.pc = 0x57460 else S.pc = 0x5746c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57460] = 3

EsoDoom.AotBlocks[0x5746c] = function(S)
        -- 0x0005746c LW
        S.R15 = S.mem[(S.R8 + (-4))] or 0
        -- 0x00057470 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5751c else S.pc = 0x57474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5746c] = 2

EsoDoom.AotBlocks[0x57470] = function(S)
        -- 0x00057470 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5751c else S.pc = 0x57474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57470] = 1

EsoDoom.AotBlocks[0x57474] = function(S)
        -- 0x00057474 BEQ
        if S.R12 == S.R28 then S.pc = 0x57514 else S.pc = 0x57478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57474] = 1

EsoDoom.AotBlocks[0x57478] = function(S)
        -- 0x00057478 ADDI
        S.R28 = BitAnd((S.R28 + (-4)), 0xFFFFFFFF)
        -- 0x0005747c LW
        S.R15 = S.mem[(S.R28 + (0))] or 0
        -- 0x00057480 JAL
        S.pc = 0x57470
        return
end
EsoDoom.AotBlockInsnCounts[0x57478] = 3

EsoDoom.AotBlocks[0x57484] = function(S)
        -- 0x00057484 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00057488 ADDI
        S.R30 = BitAnd((S.R30 + (1)), 0xFFFFFFFF)
        -- 0x0005748c BLT
        do local a = S.R9; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x574a8 else S.pc = 0x57490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57484] = 3

EsoDoom.AotBlocks[0x57490] = function(S)
        -- 0x00057490 LW
        S.R13 = S.mem[(S.R16 + (0))] or 0
        -- 0x00057494 SLLI
        S.R13 = BitAnd((S.R13 * 16), 0xFFFFFFFF)
        -- 0x00057498 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0005749c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000574a0 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000574a4 JAL
        S.pc = 0x5740c
        return
end
EsoDoom.AotBlockInsnCounts[0x57490] = 6

EsoDoom.AotBlocks[0x57498] = function(S)
        -- 0x00057498 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0005749c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000574a0 SW
        S.mem[(S.R16 + (0))] = S.R15
        -- 0x000574a4 JAL
        S.pc = 0x5740c
        return
end
EsoDoom.AotBlockInsnCounts[0x57498] = 4

EsoDoom.AotBlocks[0x574a8] = function(S)
        -- 0x000574a8 BGEU
        if S.R12 >= S.R16 then S.pc = 0x5740c else S.pc = 0x574ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x574a8] = 1

EsoDoom.AotBlocks[0x574ac] = function(S)
        -- 0x000574ac SW
        S.mem[(S.R16 + (-4))] = S.R0
        -- 0x000574b0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000574b4 ADDI
        S.R16 = BitAnd((S.R16 + (-4)), 0xFFFFFFFF)
        -- 0x000574b8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000574bc JAL
        S.pc = 0x57498
        return
end
EsoDoom.AotBlockInsnCounts[0x574ac] = 5

EsoDoom.AotBlocks[0x574c0] = function(S)
        -- 0x000574c0 ADDI
        S.R8 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000574c4 ADDI
        S.R28 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000574c8 JAL
        S.pc = 0x57360
        return
end
EsoDoom.AotBlockInsnCounts[0x574c0] = 3

EsoDoom.AotBlocks[0x574cc] = function(S)
        -- 0x000574cc LW
        S.R15 = S.mem[(S.R8 + (-4))] or 0
        -- 0x000574d0 BEQ
        if S.R19 == S.R0 then S.pc = 0x57470 else S.pc = 0x574d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574cc] = 2

EsoDoom.AotBlocks[0x574d4] = function(S)
        -- 0x000574d4 ADDI
        S.R13 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000574d8 SUB
        S.R13 = BitAnd((S.R13 - S.R19), 0xFFFFFFFF)
        -- 0x000574dc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000574e0 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, S.R13 % 0x20), 0xFFFFFFFF)
        -- 0x000574e4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x000574e8 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x000574ec JAL
        S.pc = 0x57470
        return
end
EsoDoom.AotBlockInsnCounts[0x574d4] = 7

EsoDoom.AotBlocks[0x574f0] = function(S)
        -- 0x000574f0 ADDI
        S.R15 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x000574f4 BEQ
        if S.R13 == S.R15 then S.pc = 0x57570 else S.pc = 0x574f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574f0] = 2

EsoDoom.AotBlocks[0x574f8] = function(S)
        -- 0x000574f8 LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x000574fc LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057500 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057504 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057508 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005750c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x574f8] = 7

EsoDoom.AotBlocks[0x57500] = function(S)
        -- 0x00057500 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057504 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057508 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005750c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57500] = 5

EsoDoom.AotBlocks[0x57504] = function(S)
        -- 0x00057504 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057508 LW
        S.R19 = S.mem[(S.R2 + (0))] or 0
        -- 0x0005750c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00057510 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57504] = 4

EsoDoom.AotBlocks[0x57514] = function(S)
        -- 0x00057514 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057518 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005751c LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057520 LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057524 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057528 JAL
        S.pc = 0x57504
        return
end
EsoDoom.AotBlockInsnCounts[0x57514] = 6

EsoDoom.AotBlocks[0x5751c] = function(S)
        -- 0x0005751c LW
        S.R9 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057520 LW
        S.R18 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057524 ADDI
        S.R10 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00057528 JAL
        S.pc = 0x57504
        return
end
EsoDoom.AotBlockInsnCounts[0x5751c] = 4

EsoDoom.AotBlocks[0x5752c] = function(S)
        -- 0x0005752c ADDI
        S.R17 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057530 SUB
        S.R17 = BitAnd((S.R17 - S.R14), 0xFFFFFFFF)
        -- 0x00057534 LW
        S.R13 = S.mem[(S.R16 + (0))] or 0
        -- 0x00057538 SLLI
        S.R17 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x0005753c ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057540 SUB
        S.R6 = BitAnd((S.R6 - S.R17), 0xFFFFFFFF)
        -- 0x00057544 ADDI
        S.R15 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00057548 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0005754c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057550 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R6 % 0x20)), 0xFFFFFFFF)
        -- 0x00057554 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00057558 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, S.R17 % 0x20), 0xFFFFFFFF)
        -- 0x0005755c SW
        S.mem[(S.R15 + (-4))] = S.R14
        -- 0x00057560 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00057564 BLTU
        if S.R15 < S.R29 then S.pc = 0x57548 else S.pc = 0x57568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5752c] = 15

EsoDoom.AotBlocks[0x57548] = function(S)
        -- 0x00057548 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0005754c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057550 SLL
        S.R14 = BitAnd((S.R11 * 2^(S.R6 % 0x20)), 0xFFFFFFFF)
        -- 0x00057554 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00057558 SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, S.R17 % 0x20), 0xFFFFFFFF)
        -- 0x0005755c SW
        S.mem[(S.R15 + (-4))] = S.R14
        -- 0x00057560 SW
        S.mem[(S.R15 + (0))] = S.R13
        -- 0x00057564 BLTU
        if S.R15 < S.R29 then S.pc = 0x57548 else S.pc = 0x57568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57548] = 8

EsoDoom.AotBlocks[0x57568] = function(S)
        -- 0x00057568 BLTU
        if S.R12 < S.R16 then S.pc = 0x5742c else S.pc = 0x5756c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57568] = 1

EsoDoom.AotBlocks[0x5756c] = function(S)
        -- 0x0005756c JAL
        S.pc = 0x574cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5756c] = 1

EsoDoom.AotBlocks[0x57570] = function(S)
        -- 0x00057570 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x00057574 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00057578 JAL
        S.pc = 0x57418
        return
end
EsoDoom.AotBlockInsnCounts[0x57570] = 3

EsoDoom.AotBlocks[0x5757c] = function(S)
        -- 0x0005757c SUB
        S.R16 = BitAnd((S.R28 - S.R16), 0xFFFFFFFF)
        -- 0x00057580 ANDI
        S.R15 = EsoDoom.BitAnd(S.R16, 0xfffffffc)
        -- 0x00057584 JAL
        S.pc = 0x57458
        return
end
EsoDoom.AotBlockInsnCounts[0x5757c] = 3

EsoDoom.AotBlocks[0x57588] = function(S)
        -- 0x00057588 BEQ
        if S.R11 == S.R0 then S.pc = 0x575a8 else S.pc = 0x5758c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57588] = 1

EsoDoom.AotBlocks[0x5758c] = function(S)
        -- 0x0005758c BEQ
        if S.R12 == S.R0 then S.pc = 0x575d0 else S.pc = 0x57590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5758c] = 1

EsoDoom.AotBlocks[0x57590] = function(S)
        -- 0x00057590 BEQ
        if S.R13 == S.R0 then S.pc = 0x575e0 else S.pc = 0x57594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57590] = 1

EsoDoom.AotBlocks[0x57594] = function(S)
        -- 0x00057594 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00057598 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005759c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575a0 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x000575a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57594] = 5

EsoDoom.AotBlocks[0x575a8] = function(S)
        -- 0x000575a8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000575ac ADDI
        S.R11 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x000575b0 BEQ
        if S.R12 == S.R0 then S.pc = 0x575d8 else S.pc = 0x575b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575a8] = 3

EsoDoom.AotBlocks[0x575b4] = function(S)
        -- 0x000575b4 BEQ
        if S.R13 == S.R0 then S.pc = 0x575e8 else S.pc = 0x575b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575b4] = 1

EsoDoom.AotBlocks[0x575b8] = function(S)
        -- 0x000575b8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575bc SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000575c0 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000575c4 SLTU
        S.R10 = (S.R0 < S.R10) and 1 or 0
        -- 0x000575c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000575cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575b8] = 6

EsoDoom.AotBlocks[0x575c8] = function(S)
        -- 0x000575c8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000575cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575c8] = 2

EsoDoom.AotBlocks[0x575d0] = function(S)
        -- 0x000575d0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000575d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575d0] = 2

EsoDoom.AotBlocks[0x575d8] = function(S)
        -- 0x000575d8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000575dc JAL
        S.pc = 0x575c8
        return
end
EsoDoom.AotBlockInsnCounts[0x575d8] = 2

EsoDoom.AotBlocks[0x575e0] = function(S)
        -- 0x000575e0 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x000575e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575e0] = 2

EsoDoom.AotBlocks[0x575e8] = function(S)
        -- 0x000575e8 ADDI
        S.R10 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x000575ec JAL
        S.pc = 0x575c8
        return
end
EsoDoom.AotBlockInsnCounts[0x575e8] = 2

EsoDoom.AotBlocks[0x575f0] = function(S)
        -- 0x000575f0 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x000575f4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000575f8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000575fc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057600 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057604 BEQ
        if S.R15 == S.R0 then S.pc = 0x57634 else S.pc = 0x57608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x575f0] = 6

EsoDoom.AotBlocks[0x57608] = function(S)
        -- 0x00057608 SLLI
        S.R12 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005760c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00057610 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057614 BEQ
        if S.R10 == S.R0 then S.pc = 0x57664 else S.pc = 0x57618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57608] = 4

EsoDoom.AotBlocks[0x57618] = function(S)
        -- 0x00057618 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x0005761c SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00057620 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00057624 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057628 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005762c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057630 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57618] = 7

EsoDoom.AotBlocks[0x57620] = function(S)
        -- 0x00057620 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x00057624 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057628 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005762c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057630 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57620] = 5

EsoDoom.AotBlocks[0x57628] = function(S)
        -- 0x00057628 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005762c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057630 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57628] = 3

EsoDoom.AotBlocks[0x57634] = function(S)
        -- 0x00057634 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00057638 ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x0005763c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057640 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00057644 JAL
        S.R1 = 0x57648
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x57634] = 5

EsoDoom.AotBlocks[0x57648] = function(S)
        -- 0x00057648 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005764c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057650 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057654 SW
        S.mem[(S.R14 + (68))] = S.R10
        -- 0x00057658 BNE
        if S.R10 ~= S.R0 then S.pc = 0x57608 else S.pc = 0x5765c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57648] = 5

EsoDoom.AotBlocks[0x5765c] = function(S)
        -- 0x0005765c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057660 JAL
        S.pc = 0x57628
        return
end
EsoDoom.AotBlockInsnCounts[0x5765c] = 2

EsoDoom.AotBlocks[0x57664] = function(S)
        -- 0x00057664 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057668 SLL
        S.R15 = BitAnd((S.R11 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0005766c ADDI
        S.R12 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00057670 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057674 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00057678 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005767c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00057680 JAL
        S.R1 = 0x57684
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x57664] = 8

EsoDoom.AotBlocks[0x57684] = function(S)
        -- 0x00057684 BEQ
        if S.R10 == S.R0 then S.pc = 0x5765c else S.pc = 0x57688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57684] = 1

EsoDoom.AotBlocks[0x57688] = function(S)
        -- 0x00057688 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005768c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057690 SW
        S.mem[(S.R10 + (4))] = S.R13
        -- 0x00057694 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x00057698 JAL
        S.pc = 0x57620
        return
end
EsoDoom.AotBlockInsnCounts[0x57688] = 5

EsoDoom.AotBlocks[0x5769c] = function(S)
        -- 0x0005769c BEQ
        if S.R11 == S.R0 then S.pc = 0x576bc else S.pc = 0x576a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5769c] = 1

EsoDoom.AotBlocks[0x576a0] = function(S)
        -- 0x000576a0 LW
        S.R14 = S.mem[(S.R11 + (4))] or 0
        -- 0x000576a4 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x000576a8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000576ac ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000576b0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000576b4 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x000576b8 SW
        S.mem[(S.R15 + (0))] = S.R11
        -- 0x000576bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576a0] = 8

EsoDoom.AotBlocks[0x576bc] = function(S)
        -- 0x000576bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x576bc] = 1

EsoDoom.AotBlocks[0x576c0] = function(S)
        -- 0x000576c0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000576c4 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000576c8 LW
        S.R19 = S.mem[(S.R11 + (16))] or 0
        -- 0x000576cc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000576d0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000576d4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000576d8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000576dc SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000576e0 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000576e4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000576e8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000576ec ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000576f0 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000576f4 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000576f8 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000576fc ADDI
        S.R9 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00057700 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057704 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057708 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005770c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00057710 SLLI
        S.R10 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00057714 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057718 JAL
        S.R1 = 0x5771c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x576c0] = 23

EsoDoom.AotBlocks[0x57704] = function(S)
        -- 0x00057704 LW
        S.R22 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057708 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005770c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00057710 SLLI
        S.R10 = BitAnd((S.R22 * 65536), 0xFFFFFFFF)
        -- 0x00057714 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057718 JAL
        S.R1 = 0x5771c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57704] = 6

EsoDoom.AotBlocks[0x5771c] = function(S)
        -- 0x0005771c ADD
        S.R8 = BitAnd((S.R10 + S.R8), 0xFFFFFFFF)
        -- 0x00057720 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057724 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R22, 16), 0xFFFFFFFF)
        -- 0x00057728 JAL
        S.R1 = 0x5772c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x5771c] = 4

EsoDoom.AotBlocks[0x5772c] = function(S)
        -- 0x0005772c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057730 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00057734 SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00057738 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x0005773c SLLI
        S.R15 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00057740 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00057744 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x00057748 SW
        S.mem[(S.R9 + (-4))] = S.R15
        -- 0x0005774c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057750 BLT
        do local a = S.R21; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57704 else S.pc = 0x57754 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5772c] = 10

EsoDoom.AotBlocks[0x57754] = function(S)
        -- 0x00057754 BEQ
        if S.R8 == S.R0 then S.pc = 0x57774 else S.pc = 0x57758 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57754] = 1

EsoDoom.AotBlocks[0x57758] = function(S)
        -- 0x00057758 LW
        S.R15 = S.mem[(S.R20 + (8))] or 0
        -- 0x0005775c BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x577a4 else S.pc = 0x57760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57758] = 2

EsoDoom.AotBlocks[0x57760] = function(S)
        -- 0x00057760 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x00057764 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x00057768 SW
        S.mem[(S.R15 + (20))] = S.R8
        -- 0x0005776c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00057770 SW
        S.mem[(S.R20 + (16))] = S.R19
        -- 0x00057774 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057778 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005777c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00057780 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00057784 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057788 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005778c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057790 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057794 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00057798 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005779c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000577a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57760] = 17

EsoDoom.AotBlocks[0x57774] = function(S)
        -- 0x00057774 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057778 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005777c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00057780 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00057784 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057788 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005778c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057790 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057794 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00057798 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005779c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000577a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57774] = 12

EsoDoom.AotBlocks[0x577a4] = function(S)
        -- 0x000577a4 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x000577a8 ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000577ac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000577b0 JAL
        S.R1 = 0x577b4
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x577a4] = 4

EsoDoom.AotBlocks[0x577b4] = function(S)
        -- 0x000577b4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000577b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5780c else S.pc = 0x577bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x577b4] = 2

EsoDoom.AotBlocks[0x577bc] = function(S)
        -- 0x000577bc LW
        S.R12 = S.mem[(S.R20 + (16))] or 0
        -- 0x000577c0 ADDI
        S.R11 = BitAnd((S.R20 + (12)), 0xFFFFFFFF)
        -- 0x000577c4 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x000577c8 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x000577cc SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000577d0 JAL
        S.R1 = 0x577d4
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x577bc] = 6

EsoDoom.AotBlocks[0x577d4] = function(S)
        -- 0x000577d4 LW
        S.R14 = S.mem[(S.R20 + (4))] or 0
        -- 0x000577d8 LW
        S.R15 = S.mem[(S.R23 + (68))] or 0
        -- 0x000577dc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000577e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000577e4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000577e8 SW
        S.mem[(S.R20 + (0))] = S.R14
        -- 0x000577ec SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x000577f0 ADDI
        S.R20 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000577f4 SLLI
        S.R15 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x000577f8 ADD
        S.R15 = BitAnd((S.R20 + S.R15), 0xFFFFFFFF)
        -- 0x000577fc SW
        S.mem[(S.R15 + (20))] = S.R8
        -- 0x00057800 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00057804 SW
        S.mem[(S.R20 + (16))] = S.R19
        -- 0x00057808 JAL
        S.pc = 0x57774
        return
end
EsoDoom.AotBlockInsnCounts[0x577d4] = 14

EsoDoom.AotBlocks[0x5780c] = function(S)
        -- 0x0005780c AUIPC
        S.R13 = 0x6a80c
        -- 0x00057810 ADDI
        S.R13 = BitAnd((S.R13 + (124)), 0xFFFFFFFF)
        -- 0x00057814 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057818 ADDI
        S.R11 = BitAnd((S.R0 + (186)), 0xFFFFFFFF)
        -- 0x0005781c AUIPC
        S.R10 = 0x6a81c
        -- 0x00057820 ADDI
        S.R10 = BitAnd((S.R10 + (512)), 0xFFFFFFFF)
        -- 0x00057824 JAL
        S.R1 = 0x57828
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x5780c] = 7

EsoDoom.AotBlocks[0x57828] = function(S)
        -- 0x00057828 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005782c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00057830 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00057834 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00057838 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0005783c SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00057840 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057844 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00057848 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005784c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00057850 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057854 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057858 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005785c ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057860 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5793c else S.pc = 0x57864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57828] = 15

EsoDoom.AotBlocks[0x57864] = function(S)
        -- 0x00057864 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057868 ADDI
        S.R10 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0005786c JAL
        S.R1 = 0x57870
        S.pc = 0x63440
        return
end
EsoDoom.AotBlockInsnCounts[0x57864] = 3

EsoDoom.AotBlocks[0x57870] = function(S)
        -- 0x00057870 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057874 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057878 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005787c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057880 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57878 else S.pc = 0x57884 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57870] = 5

EsoDoom.AotBlocks[0x57878] = function(S)
        -- 0x00057878 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005787c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00057880 BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57878 else S.pc = 0x57884 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57878] = 3

EsoDoom.AotBlocks[0x57884] = function(S)
        -- 0x00057884 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057888 JAL
        S.R1 = 0x5788c
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x57884] = 2

EsoDoom.AotBlocks[0x5788c] = function(S)
        -- 0x0005788c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057890 BEQ
        if S.R10 == S.R0 then S.pc = 0x57944 else S.pc = 0x57894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5788c] = 2

EsoDoom.AotBlocks[0x57894] = function(S)
        -- 0x00057894 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057898 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x0005789c SW
        S.mem[(S.R10 + (20))] = S.R8
        -- 0x000578a0 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000578a4 BGE
        do local a = S.R15; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57930 else S.pc = 0x578a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57894] = 5

EsoDoom.AotBlocks[0x578a8] = function(S)
        -- 0x000578a8 ADDI
        S.R8 = BitAnd((S.R21 + (9)), 0xFFFFFFFF)
        -- 0x000578ac ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000578b0 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000578b4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000578b8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000578bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578c0 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x000578c4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000578c8 JAL
        S.R1 = 0x578cc
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x578a8] = 9

EsoDoom.AotBlocks[0x578b4] = function(S)
        -- 0x000578b4 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000578b8 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000578bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578c0 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x000578c4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000578c8 JAL
        S.R1 = 0x578cc
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x578b4] = 6

EsoDoom.AotBlocks[0x578cc] = function(S)
        -- 0x000578cc ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000578d0 BNE
        if S.R9 ~= S.R21 then S.pc = 0x578b4 else S.pc = 0x578d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x578cc] = 2

EsoDoom.AotBlocks[0x578d4] = function(S)
        -- 0x000578d4 ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x000578d8 ADDI
        S.R8 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x000578dc BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57908 else S.pc = 0x578e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x578d4] = 3

EsoDoom.AotBlocks[0x578dc] = function(S)
        -- 0x000578dc BGE
        do local a = S.R20; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x57908 else S.pc = 0x578e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x578dc] = 1

EsoDoom.AotBlocks[0x578e0] = function(S)
        -- 0x000578e0 SUB
        S.R9 = BitAnd((S.R19 - S.R20), 0xFFFFFFFF)
        -- 0x000578e4 ADD
        S.R9 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000578e8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000578ec ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000578f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578f4 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x000578f8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000578fc JAL
        S.R1 = 0x57900
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x578e0] = 8

EsoDoom.AotBlocks[0x578e8] = function(S)
        -- 0x000578e8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000578ec ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000578f0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000578f4 ADDI
        S.R13 = BitAnd((S.R13 + (-48)), 0xFFFFFFFF)
        -- 0x000578f8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000578fc JAL
        S.R1 = 0x57900
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x578e8] = 6

EsoDoom.AotBlocks[0x57900] = function(S)
        -- 0x00057900 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057904 BNE
        if S.R8 ~= S.R9 then S.pc = 0x578e8 else S.pc = 0x57908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57900] = 2

EsoDoom.AotBlocks[0x57908] = function(S)
        -- 0x00057908 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005790c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057910 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00057914 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057918 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005791c LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057920 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057924 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057928 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005792c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57908] = 10

EsoDoom.AotBlocks[0x57930] = function(S)
        -- 0x00057930 ADDI
        S.R8 = BitAnd((S.R21 + (10)), 0xFFFFFFFF)
        -- 0x00057934 ADDI
        S.R20 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057938 JAL
        S.pc = 0x578dc
        return
end
EsoDoom.AotBlockInsnCounts[0x57930] = 3

EsoDoom.AotBlocks[0x5793c] = function(S)
        -- 0x0005793c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057940 JAL
        S.pc = 0x57884
        return
end
EsoDoom.AotBlockInsnCounts[0x5793c] = 2

EsoDoom.AotBlocks[0x57944] = function(S)
        -- 0x00057944 AUIPC
        S.R13 = 0x6a944
        -- 0x00057948 ADDI
        S.R13 = BitAnd((S.R13 + (-188)), 0xFFFFFFFF)
        -- 0x0005794c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057950 ADDI
        S.R11 = BitAnd((S.R0 + (211)), 0xFFFFFFFF)
        -- 0x00057954 AUIPC
        S.R10 = 0x6a954
        -- 0x00057958 ADDI
        S.R10 = BitAnd((S.R10 + (200)), 0xFFFFFFFF)
        -- 0x0005795c JAL
        S.R1 = 0x57960
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x57944] = 7

EsoDoom.AotBlocks[0x57960] = function(S)
        -- 0x00057960 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057964 LUI
        S.R14 = 0x10000
        -- 0x00057968 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005796c BGEU
        if S.R15 >= S.R14 then S.pc = 0x57978 else S.pc = 0x57970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57960] = 4

EsoDoom.AotBlocks[0x57970] = function(S)
        -- 0x00057970 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00057974 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00057978 LUI
        S.R14 = 0x1000000
        -- 0x0005797c BGEU
        if S.R15 >= S.R14 then S.pc = 0x57988 else S.pc = 0x57980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57970] = 4

EsoDoom.AotBlocks[0x57978] = function(S)
        -- 0x00057978 LUI
        S.R14 = 0x1000000
        -- 0x0005797c BGEU
        if S.R15 >= S.R14 then S.pc = 0x57988 else S.pc = 0x57980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57978] = 2

EsoDoom.AotBlocks[0x57980] = function(S)
        -- 0x00057980 ADDI
        S.R10 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x00057984 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00057988 LUI
        S.R14 = 0x10000000
        -- 0x0005798c BLTU
        if S.R15 < S.R14 then S.pc = 0x579a8 else S.pc = 0x57990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57980] = 4

EsoDoom.AotBlocks[0x57988] = function(S)
        -- 0x00057988 LUI
        S.R14 = 0x10000000
        -- 0x0005798c BLTU
        if S.R15 < S.R14 then S.pc = 0x579a8 else S.pc = 0x57990 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57988] = 2

EsoDoom.AotBlocks[0x57990] = function(S)
        -- 0x00057990 LUI
        S.R14 = 0x40000000
        -- 0x00057994 BGEU
        if S.R15 >= S.R14 then S.pc = 0x579d0 else S.pc = 0x57998 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57990] = 2

EsoDoom.AotBlocks[0x57998] = function(S)
        -- 0x00057998 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005799c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x579e4 else S.pc = 0x579a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57998] = 2

EsoDoom.AotBlocks[0x579a0] = function(S)
        -- 0x000579a0 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x000579a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579a0] = 2

EsoDoom.AotBlocks[0x579a8] = function(S)
        -- 0x000579a8 SLLI
        S.R14 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x000579ac LUI
        S.R13 = 0x40000000
        -- 0x000579b0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000579b4 BGEU
        if S.R14 >= S.R13 then S.pc = 0x579d4 else S.pc = 0x579b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579a8] = 4

EsoDoom.AotBlocks[0x579b8] = function(S)
        -- 0x000579b8 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x000579bc BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x579e4 else S.pc = 0x579c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x579b8] = 2

EsoDoom.AotBlocks[0x579c0] = function(S)
        -- 0x000579c0 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000579c4 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x579a0 else S.pc = 0x579c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x579c0] = 2

EsoDoom.AotBlocks[0x579c8] = function(S)
        -- 0x000579c8 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000579cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579c8] = 2

EsoDoom.AotBlocks[0x579d0] = function(S)
        -- 0x000579d0 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000579d4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000579d8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000579dc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000579e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579d0] = 5

EsoDoom.AotBlocks[0x579d4] = function(S)
        -- 0x000579d4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0xffffffff), 0xFFFFFFFF)
        -- 0x000579d8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000579dc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000579e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579d4] = 4

EsoDoom.AotBlocks[0x579d8] = function(S)
        -- 0x000579d8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000579dc ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000579e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579d8] = 3

EsoDoom.AotBlocks[0x579e4] = function(S)
        -- 0x000579e4 ADDI
        S.R10 = BitAnd((S.R10 + (2)), 0xFFFFFFFF)
        -- 0x000579e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579e4] = 2

EsoDoom.AotBlocks[0x579ec] = function(S)
        -- 0x000579ec LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x000579f0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x7)
        -- 0x000579f4 BEQ
        if S.R14 == S.R0 then S.pc = 0x57a20 else S.pc = 0x579f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579ec] = 3

EsoDoom.AotBlocks[0x579f8] = function(S)
        -- 0x000579f8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000579fc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057a00 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a18 else S.pc = 0x57a04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x579f8] = 3

EsoDoom.AotBlocks[0x57a04] = function(S)
        -- 0x00057a04 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00057a08 BEQ
        if S.R14 == S.R0 then S.pc = 0x57ac4 else S.pc = 0x57a0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a04] = 2

EsoDoom.AotBlocks[0x57a0c] = function(S)
        -- 0x00057a0c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00057a10 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a14 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057a18 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a0c] = 5

EsoDoom.AotBlocks[0x57a18] = function(S)
        -- 0x00057a18 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a18] = 2

EsoDoom.AotBlocks[0x57a20] = function(S)
        -- 0x00057a20 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00057a24 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00057a28 BNE
        if S.R14 ~= S.R0 then S.pc = 0x57a70 else S.pc = 0x57a2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a20] = 3

EsoDoom.AotBlocks[0x57a2c] = function(S)
        -- 0x00057a2c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057a30 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00057a34 ADDI
        S.R14 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00057a38 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a44 else S.pc = 0x57a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a2c] = 4

EsoDoom.AotBlocks[0x57a3c] = function(S)
        -- 0x00057a3c ADDI
        S.R14 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x00057a40 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00057a44 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057a48 BEQ
        if S.R13 == S.R0 then S.pc = 0x57aac else S.pc = 0x57a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a3c] = 4

EsoDoom.AotBlocks[0x57a44] = function(S)
        -- 0x00057a44 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057a48 BEQ
        if S.R13 == S.R0 then S.pc = 0x57aac else S.pc = 0x57a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a44] = 2

EsoDoom.AotBlocks[0x57a4c] = function(S)
        -- 0x00057a4c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00057a50 BEQ
        if S.R13 == S.R0 then S.pc = 0x57a90 else S.pc = 0x57a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a4c] = 2

EsoDoom.AotBlocks[0x57a54] = function(S)
        -- 0x00057a54 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x00057a58 BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a64 else S.pc = 0x57a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a54] = 2

EsoDoom.AotBlocks[0x57a5c] = function(S)
        -- 0x00057a5c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00057a60 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00057a64 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a68 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a5c] = 5

EsoDoom.AotBlocks[0x57a64] = function(S)
        -- 0x00057a64 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057a68 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a64] = 3

EsoDoom.AotBlocks[0x57a68] = function(S)
        -- 0x00057a68 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057a6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a68] = 2

EsoDoom.AotBlocks[0x57a70] = function(S)
        -- 0x00057a70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x00057a74 BEQ
        if S.R14 == S.R0 then S.pc = 0x57ab8 else S.pc = 0x57a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a70] = 2

EsoDoom.AotBlocks[0x57a78] = function(S)
        -- 0x00057a78 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x00057a7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x57ae8 else S.pc = 0x57a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a78] = 2

EsoDoom.AotBlocks[0x57a80] = function(S)
        -- 0x00057a80 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057a84 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00057a88 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00057a8c BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a54 else S.pc = 0x57a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a80] = 4

EsoDoom.AotBlocks[0x57a88] = function(S)
        -- 0x00057a88 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x00057a8c BNE
        if S.R13 ~= S.R0 then S.pc = 0x57a54 else S.pc = 0x57a90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a88] = 2

EsoDoom.AotBlocks[0x57a90] = function(S)
        -- 0x00057a90 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00057a94 ANDI
        S.R12 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x00057a98 BEQ
        if S.R12 == S.R0 then S.pc = 0x57ad8 else S.pc = 0x57a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57a90] = 3

EsoDoom.AotBlocks[0x57a9c] = function(S)
        -- 0x00057a9c ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00057aa0 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00057aa4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057aa8 JAL
        S.pc = 0x57a68
        return
end
EsoDoom.AotBlockInsnCounts[0x57a9c] = 4

EsoDoom.AotBlocks[0x57aac] = function(S)
        -- 0x00057aac ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00057ab0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00057ab4 JAL
        S.pc = 0x57a88
        return
end
EsoDoom.AotBlockInsnCounts[0x57aac] = 3

EsoDoom.AotBlocks[0x57ab8] = function(S)
        -- 0x00057ab8 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00057abc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x00057ac0 JAL
        S.pc = 0x57a44
        return
end
EsoDoom.AotBlockInsnCounts[0x57ab8] = 3

EsoDoom.AotBlocks[0x57ac4] = function(S)
        -- 0x00057ac4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00057ac8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057acc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057ad0 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057ad4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ac4] = 5

EsoDoom.AotBlocks[0x57ad8] = function(S)
        -- 0x00057ad8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00057adc BNE
        if S.R15 ~= S.R0 then S.pc = 0x57af8 else S.pc = 0x57ae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ad8] = 2

EsoDoom.AotBlocks[0x57ae0] = function(S)
        -- 0x00057ae0 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00057ae4 JAL
        S.pc = 0x57a18
        return
end
EsoDoom.AotBlockInsnCounts[0x57ae0] = 2

EsoDoom.AotBlocks[0x57ae8] = function(S)
        -- 0x00057ae8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x00057aec ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00057af0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057af4 JAL
        S.pc = 0x57a68
        return
end
EsoDoom.AotBlockInsnCounts[0x57ae8] = 4

EsoDoom.AotBlocks[0x57af8] = function(S)
        -- 0x00057af8 ADDI
        S.R14 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x00057afc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00057b00 JAL
        S.pc = 0x57a68
        return
end
EsoDoom.AotBlockInsnCounts[0x57af8] = 3

EsoDoom.AotBlocks[0x57b04] = function(S)
        -- 0x00057b04 LW
        S.R15 = S.mem[(S.R10 + (68))] or 0
        -- 0x00057b08 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057b0c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057b10 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057b14 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057b18 BEQ
        if S.R15 == S.R0 then S.pc = 0x57b48 else S.pc = 0x57b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b04] = 6

EsoDoom.AotBlocks[0x57b1c] = function(S)
        -- 0x00057b1c LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x00057b20 BEQ
        if S.R10 == S.R0 then S.pc = 0x57b8c else S.pc = 0x57b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b1c] = 2

EsoDoom.AotBlocks[0x57b24] = function(S)
        -- 0x00057b24 LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00057b28 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057b2c SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x00057b30 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057b34 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057b38 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00057b3c SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057b40 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057b44 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b24] = 9

EsoDoom.AotBlocks[0x57b48] = function(S)
        -- 0x00057b48 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00057b4c ADDI
        S.R12 = BitAnd((S.R0 + (33)), 0xFFFFFFFF)
        -- 0x00057b50 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00057b54 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00057b58 JAL
        S.R1 = 0x57b5c
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x57b48] = 5

EsoDoom.AotBlocks[0x57b5c] = function(S)
        -- 0x00057b5c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057b60 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057b64 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057b68 SW
        S.mem[(S.R14 + (68))] = S.R10
        -- 0x00057b6c BNE
        if S.R10 ~= S.R0 then S.pc = 0x57b1c else S.pc = 0x57b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57b5c] = 5

EsoDoom.AotBlocks[0x57b70] = function(S)
        -- 0x00057b70 AUIPC
        S.R13 = 0x6ab70
        -- 0x00057b74 ADDI
        S.R13 = BitAnd((S.R13 + (-744)), 0xFFFFFFFF)
        -- 0x00057b78 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057b7c ADDI
        S.R11 = BitAnd((S.R0 + (325)), 0xFFFFFFFF)
        -- 0x00057b80 AUIPC
        S.R10 = 0x6ab80
        -- 0x00057b84 ADDI
        S.R10 = BitAnd((S.R10 + (-356)), 0xFFFFFFFF)
        -- 0x00057b88 JAL
        S.R1 = 0x57b8c
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x57b70] = 7

EsoDoom.AotBlocks[0x57b8c] = function(S)
        -- 0x00057b8c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057b90 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x00057b94 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057b98 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00057b9c JAL
        S.R1 = 0x57ba0
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x57b8c] = 5

EsoDoom.AotBlocks[0x57ba0] = function(S)
        -- 0x00057ba0 BEQ
        if S.R10 == S.R0 then S.pc = 0x57b70 else S.pc = 0x57ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ba0] = 1

EsoDoom.AotBlocks[0x57ba4] = function(S)
        -- 0x00057ba4 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057ba8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057bac ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00057bb0 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x00057bb4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057bb8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057bbc SW
        S.mem[(S.R10 + (4))] = S.R14
        -- 0x00057bc0 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00057bc4 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00057bc8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057bcc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057bd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ba4] = 12

EsoDoom.AotBlocks[0x57bd4] = function(S)
        -- 0x00057bd4 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00057bd8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00057bdc SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00057be0 LW
        S.R18 = S.mem[(S.R12 + (16))] or 0
        -- 0x00057be4 LW
        S.R23 = S.mem[(S.R11 + (16))] or 0
        -- 0x00057be8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00057bec SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00057bf0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00057bf4 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00057bf8 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057bfc ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057c00 BLT
        do local a = S.R23; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57c18 else S.pc = 0x57c04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57bd4] = 12

EsoDoom.AotBlocks[0x57c04] = function(S)
        -- 0x00057c04 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057c08 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057c0c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00057c10 ADDI
        S.R19 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057c14 ADDI
        S.R23 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00057c18 LW
        S.R15 = S.mem[(S.R24 + (8))] or 0
        -- 0x00057c1c LW
        S.R11 = S.mem[(S.R24 + (4))] or 0
        -- 0x00057c20 ADD
        S.R22 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x00057c24 SLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00057c28 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00057c2c JAL
        S.R1 = 0x57c30
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x57c04] = 11

EsoDoom.AotBlocks[0x57c18] = function(S)
        -- 0x00057c18 LW
        S.R15 = S.mem[(S.R24 + (8))] or 0
        -- 0x00057c1c LW
        S.R11 = S.mem[(S.R24 + (4))] or 0
        -- 0x00057c20 ADD
        S.R22 = BitAnd((S.R18 + S.R23), 0xFFFFFFFF)
        -- 0x00057c24 SLT
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00057c28 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x00057c2c JAL
        S.R1 = 0x57c30
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x57c18] = 6

EsoDoom.AotBlocks[0x57c30] = function(S)
        -- 0x00057c30 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00057c34 BEQ
        if S.R10 == S.R0 then S.pc = 0x57e78 else S.pc = 0x57c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c30] = 2

EsoDoom.AotBlocks[0x57c38] = function(S)
        -- 0x00057c38 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057c3c SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00057c40 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00057c44 SLLI
        S.R20 = BitAnd((S.R22 * 4), 0xFFFFFFFF)
        -- 0x00057c48 ADDI
        S.R21 = BitAnd((S.R15 + (20)), 0xFFFFFFFF)
        -- 0x00057c4c ADD
        S.R20 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x00057c50 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057c54 BGEU
        if S.R21 >= S.R20 then S.pc = 0x57c64 else S.pc = 0x57c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c38] = 8

EsoDoom.AotBlocks[0x57c58] = function(S)
        -- 0x00057c58 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x00057c5c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00057c60 BLTU
        if S.R15 < S.R20 then S.pc = 0x57c58 else S.pc = 0x57c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c58] = 3

EsoDoom.AotBlocks[0x57c64] = function(S)
        -- 0x00057c64 ADDI
        S.R19 = BitAnd((S.R19 + (20)), 0xFFFFFFFF)
        -- 0x00057c68 SLLI
        S.R23 = BitAnd((S.R23 * 4), 0xFFFFFFFF)
        -- 0x00057c6c ADD
        S.R23 = BitAnd((S.R19 + S.R23), 0xFFFFFFFF)
        -- 0x00057c70 BGEU
        if S.R19 >= S.R23 then S.pc = 0x57e28 else S.pc = 0x57c74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57c64] = 4

EsoDoom.AotBlocks[0x57c74] = function(S)
        -- 0x00057c74 ADDI
        S.R15 = BitAnd((S.R24 + (20)), 0xFFFFFFFF)
        -- 0x00057c78 SLLI
        S.R18 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00057c7c ADD
        S.R18 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00057c80 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00057c84 ADDI
        S.R25 = BitAnd((S.R24 + (21)), 0xFFFFFFFF)
        -- 0x00057c88 SLTU
        S.R25 = (S.R18 < S.R25) and 1 or 0
        -- 0x00057c8c SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x00057c90 SUB
        S.R24 = BitAnd((S.R18 - S.R24), 0xFFFFFFFF)
        -- 0x00057c94 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R25, 0x1), 0xFFFFFFFF)
        -- 0x00057c98 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00057c9c ADDI
        S.R15 = BitAnd((S.R24 + (-21)), 0xFFFFFFFF)
        -- 0x00057ca0 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00057ca4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00057ca8 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00057cac SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00057cb0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00057cb4 JAL
        S.pc = 0x57ccc
        return
end
EsoDoom.AotBlockInsnCounts[0x57c74] = 17

EsoDoom.AotBlocks[0x57cb8] = function(S)
        -- 0x00057cb8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057cbc BNE
        if S.R9 ~= S.R0 then S.pc = 0x57d78 else S.pc = 0x57cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57cb8] = 2

EsoDoom.AotBlocks[0x57cc0] = function(S)
        -- 0x00057cc0 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057cc4 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057cc8 BGEU
        if S.R19 >= S.R23 then S.pc = 0x57e14 else S.pc = 0x57ccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x57cc0] = 3

EsoDoom.AotBlocks[0x57ccc] = function(S)
        -- 0x00057ccc LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057cd0 SLLI
        S.R8 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00057cd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057cd8 BEQ
        if S.R8 == S.R0 then S.pc = 0x57cb8 else S.pc = 0x57cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ccc] = 4

EsoDoom.AotBlocks[0x57cdc] = function(S)
        -- 0x00057cdc LW
        S.R25 = S.mem[(S.R2 + (0))] or 0
        -- 0x00057ce0 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057ce4 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057ce8 LW
        S.R27 = S.mem[(S.R25 + (0))] or 0
        -- 0x00057cec LW
        S.R9 = S.mem[(S.R26 + (0))] or 0
        -- 0x00057cf0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057cf4 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057cf8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057cfc JAL
        S.R1 = 0x57d00
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57cdc] = 9

EsoDoom.AotBlocks[0x57ce8] = function(S)
        -- 0x00057ce8 LW
        S.R27 = S.mem[(S.R25 + (0))] or 0
        -- 0x00057cec LW
        S.R9 = S.mem[(S.R26 + (0))] or 0
        -- 0x00057cf0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057cf4 SLLI
        S.R10 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057cf8 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057cfc JAL
        S.R1 = 0x57d00
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57ce8] = 6

EsoDoom.AotBlocks[0x57d00] = function(S)
        -- 0x00057d00 SLLI
        S.R17 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00057d04 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00057d08 ADD
        S.R14 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00057d0c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00057d10 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00057d14 ADD
        S.R24 = BitAnd((S.R14 + S.R24), 0xFFFFFFFF)
        -- 0x00057d18 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057d1c JAL
        S.R1 = 0x57d20
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57d00] = 8

EsoDoom.AotBlocks[0x57d20] = function(S)
        -- 0x00057d20 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00057d24 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00057d28 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00057d2c ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00057d30 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057d34 SLLI
        S.R14 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00057d38 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00057d3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00057d40 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00057d44 SW
        S.mem[(S.R26 + (-4))] = S.R15
        -- 0x00057d48 SRLI
        S.R24 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00057d4c BLTU
        if S.R25 < S.R18 then S.pc = 0x57ce8 else S.pc = 0x57d50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d20] = 12

EsoDoom.AotBlocks[0x57d50] = function(S)
        -- 0x00057d50 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057d54 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057d58 BEQ
        if S.R15 == S.R0 then S.pc = 0x57d64 else S.pc = 0x57d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d50] = 3

EsoDoom.AotBlocks[0x57d5c] = function(S)
        -- 0x00057d5c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057d60 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057d64 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057d68 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057d6c LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057d70 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057d74 BEQ
        if S.R9 == S.R0 then S.pc = 0x57cc0 else S.pc = 0x57d78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d5c] = 7

EsoDoom.AotBlocks[0x57d64] = function(S)
        -- 0x00057d64 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057d68 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057d6c LW
        S.R9 = S.mem[(S.R19 + (0))] or 0
        -- 0x00057d70 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00057d74 BEQ
        if S.R9 == S.R0 then S.pc = 0x57cc0 else S.pc = 0x57d78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57d64] = 5

EsoDoom.AotBlocks[0x57d78] = function(S)
        -- 0x00057d78 LW
        S.R24 = S.mem[(S.R21 + (0))] or 0
        -- 0x00057d7c LW
        S.R25 = S.mem[(S.R2 + (0))] or 0
        -- 0x00057d80 ADDI
        S.R26 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00057d84 ADDI
        S.R8 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00057d88 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057d8c LHU
        do local a = S.R25 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057d90 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057d94 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057d98 JAL
        S.R1 = 0x57d9c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57d78] = 9

EsoDoom.AotBlocks[0x57d8c] = function(S)
        -- 0x00057d8c LHU
        do local a = S.R25 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057d90 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057d94 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00057d98 JAL
        S.R1 = 0x57d9c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57d8c] = 4

EsoDoom.AotBlocks[0x57d9c] = function(S)
        -- 0x00057d9c ADD
        S.R14 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x00057da0 ADD
        S.R27 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x00057da4 SLLI
        S.R15 = BitAnd((S.R24 * 65536), 0xFFFFFFFF)
        -- 0x00057da8 SLLI
        S.R11 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00057dac SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057db0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00057db4 SW
        S.mem[(S.R26 + (0))] = S.R15
        -- 0x00057db8 LHU
        do local a = S.R25 + (2); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x00057dbc LW
        S.R8 = S.mem[(S.R26 + (4))] or 0
        -- 0x00057dc0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057dc4 JAL
        S.R1 = 0x57dc8
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x57d9c] = 11

EsoDoom.AotBlocks[0x57dc8] = function(S)
        -- 0x00057dc8 SLLI
        S.R15 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00057dcc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00057dd0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00057dd4 ADD
        S.R15 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00057dd8 ADDI
        S.R25 = BitAnd((S.R25 + (4)), 0xFFFFFFFF)
        -- 0x00057ddc ADD
        S.R24 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057de0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00057de4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R24, 16), 0xFFFFFFFF)
        -- 0x00057de8 BLTU
        if S.R25 < S.R18 then S.pc = 0x57d8c else S.pc = 0x57dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x57dc8] = 9

EsoDoom.AotBlocks[0x57dec] = function(S)
        -- 0x00057dec LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x00057df0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057df4 BEQ
        if S.R15 == S.R0 then S.pc = 0x57e00 else S.pc = 0x57df8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57dec] = 3

EsoDoom.AotBlocks[0x57df8] = function(S)
        -- 0x00057df8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00057dfc ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x00057e00 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057e04 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057e08 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057e0c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057e10 BLTU
        if S.R19 < S.R23 then S.pc = 0x57ccc else S.pc = 0x57e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57df8] = 7

EsoDoom.AotBlocks[0x57e00] = function(S)
        -- 0x00057e00 ADD
        S.R14 = BitAnd((S.R21 + S.R14), 0xFFFFFFFF)
        -- 0x00057e04 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x00057e08 ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00057e0c ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x00057e10 BLTU
        if S.R19 < S.R23 then S.pc = 0x57ccc else S.pc = 0x57e14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e00] = 5

EsoDoom.AotBlocks[0x57e14] = function(S)
        -- 0x00057e14 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00057e18 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00057e1c LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00057e20 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00057e24 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057e28 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57e38 else S.pc = 0x57e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e14] = 6

EsoDoom.AotBlocks[0x57e28] = function(S)
        -- 0x00057e28 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x57e38 else S.pc = 0x57e2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e28] = 1

EsoDoom.AotBlocks[0x57e2c] = function(S)
        -- 0x00057e2c JAL
        S.pc = 0x57e44
        return
end
EsoDoom.AotBlockInsnCounts[0x57e2c] = 1

EsoDoom.AotBlocks[0x57e30] = function(S)
        -- 0x00057e30 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00057e34 BEQ
        if S.R22 == S.R0 then S.pc = 0x57e44 else S.pc = 0x57e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e30] = 2

EsoDoom.AotBlocks[0x57e38] = function(S)
        -- 0x00057e38 LW
        S.R15 = S.mem[(S.R20 + (-4))] or 0
        -- 0x00057e3c ADDI
        S.R20 = BitAnd((S.R20 + (-4)), 0xFFFFFFFF)
        -- 0x00057e40 BEQ
        if S.R15 == S.R0 then S.pc = 0x57e30 else S.pc = 0x57e44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e38] = 3

EsoDoom.AotBlocks[0x57e44] = function(S)
        -- 0x00057e44 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057e48 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00057e4c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00057e50 SW
        S.mem[(S.R15 + (16))] = S.R22
        -- 0x00057e54 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00057e58 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00057e5c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00057e60 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00057e64 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00057e68 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00057e6c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00057e70 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00057e74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57e44] = 13

EsoDoom.AotBlocks[0x57e78] = function(S)
        -- 0x00057e78 AUIPC
        S.R13 = 0x6ae78
        -- 0x00057e7c ADDI
        S.R13 = BitAnd((S.R13 + (-1520)), 0xFFFFFFFF)
        -- 0x00057e80 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057e84 ADDI
        S.R11 = BitAnd((S.R0 + (354)), 0xFFFFFFFF)
        -- 0x00057e88 AUIPC
        S.R10 = 0x6ae88
        -- 0x00057e8c ADDI
        S.R10 = BitAnd((S.R10 + (-1132)), 0xFFFFFFFF)
        -- 0x00057e90 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00057e94 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00057e98 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00057e9c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00057ea0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00057ea4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00057ea8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00057eac JAL
        S.R1 = 0x57eb0
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x57e78] = 14

EsoDoom.AotBlocks[0x57eb0] = function(S)
        -- 0x00057eb0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00057eb4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00057eb8 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00057ebc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00057ec0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00057ec4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x00057ec8 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00057ecc ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057ed0 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00057ed4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57fa8 else S.pc = 0x57ed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57eb0] = 10

EsoDoom.AotBlocks[0x57ed8] = function(S)
        -- 0x00057ed8 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00057edc BEQ
        if S.R8 == S.R0 then S.pc = 0x57f8c else S.pc = 0x57ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ed8] = 2

EsoDoom.AotBlocks[0x57ee0] = function(S)
        -- 0x00057ee0 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00057ee4 LW
        S.R9 = S.mem[(S.R19 + (64))] or 0
        -- 0x00057ee8 BEQ
        if S.R9 == S.R0 then S.pc = 0x57fd0 else S.pc = 0x57eec end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ee0] = 3

EsoDoom.AotBlocks[0x57eec] = function(S)
        -- 0x00057eec ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057ef0 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057ef4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x57f10 else S.pc = 0x57ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57eec] = 3

EsoDoom.AotBlocks[0x57ef8] = function(S)
        -- 0x00057ef8 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057efc BEQ
        if S.R10 == S.R0 then S.pc = 0x57f50 else S.pc = 0x57f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57ef8] = 2

EsoDoom.AotBlocks[0x57f00] = function(S)
        -- 0x00057f00 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f04 ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057f08 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057f0c BEQ
        if S.R15 == S.R0 then S.pc = 0x57ef8 else S.pc = 0x57f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f00] = 4

EsoDoom.AotBlocks[0x57f04] = function(S)
        -- 0x00057f04 ANDI
        S.R15 = EsoDoom.BitAnd(S.R8, 0x1)
        -- 0x00057f08 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00057f0c BEQ
        if S.R15 == S.R0 then S.pc = 0x57ef8 else S.pc = 0x57f10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f04] = 3

EsoDoom.AotBlocks[0x57f10] = function(S)
        -- 0x00057f10 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057f14 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057f18 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057f1c JAL
        S.R1 = 0x57f20
        S.pc = 0x57bd4
        return
end
EsoDoom.AotBlockInsnCounts[0x57f10] = 4

EsoDoom.AotBlocks[0x57f20] = function(S)
        -- 0x00057f20 BEQ
        if S.R18 == S.R0 then S.pc = 0x57f40 else S.pc = 0x57f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f20] = 1

EsoDoom.AotBlocks[0x57f24] = function(S)
        -- 0x00057f24 LW
        S.R14 = S.mem[(S.R18 + (4))] or 0
        -- 0x00057f28 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00057f2c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00057f30 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00057f34 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057f38 SW
        S.mem[(S.R18 + (0))] = S.R14
        -- 0x00057f3c SW
        S.mem[(S.R15 + (0))] = S.R18
        -- 0x00057f40 BEQ
        if S.R8 == S.R0 then S.pc = 0x57f70 else S.pc = 0x57f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f24] = 8

EsoDoom.AotBlocks[0x57f40] = function(S)
        -- 0x00057f40 BEQ
        if S.R8 == S.R0 then S.pc = 0x57f70 else S.pc = 0x57f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f40] = 1

EsoDoom.AotBlocks[0x57f44] = function(S)
        -- 0x00057f44 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f48 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00057f4c BNE
        if S.R10 ~= S.R0 then S.pc = 0x57f00 else S.pc = 0x57f50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f44] = 3

EsoDoom.AotBlocks[0x57f50] = function(S)
        -- 0x00057f50 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057f54 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00057f58 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057f5c JAL
        S.R1 = 0x57f60
        S.pc = 0x57bd4
        return
end
EsoDoom.AotBlockInsnCounts[0x57f50] = 4

EsoDoom.AotBlocks[0x57f60] = function(S)
        -- 0x00057f60 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00057f64 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00057f68 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057f6c JAL
        S.pc = 0x57f04
        return
end
EsoDoom.AotBlockInsnCounts[0x57f60] = 4

EsoDoom.AotBlocks[0x57f70] = function(S)
        -- 0x00057f70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057f74 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057f78 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00057f7c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057f80 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057f84 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057f88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f70] = 7

EsoDoom.AotBlocks[0x57f8c] = function(S)
        -- 0x00057f8c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00057f90 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00057f94 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00057f98 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00057f9c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00057fa0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00057fa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57f8c] = 7

EsoDoom.AotBlocks[0x57fa8] = function(S)
        -- 0x00057fa8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00057fac AUIPC
        S.R14 = 0x47cfac
        -- 0x00057fb0 ADDI
        S.R14 = BitAnd((S.R14 + (-1516)), 0xFFFFFFFF)
        -- 0x00057fb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00057fb8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00057fbc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00057fc0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00057fc4 JAL
        S.R1 = 0x57fc8
        S.pc = 0x576c0
        return
end
EsoDoom.AotBlockInsnCounts[0x57fa8] = 8

EsoDoom.AotBlocks[0x57fc8] = function(S)
        -- 0x00057fc8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057fcc JAL
        S.pc = 0x57ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x57fc8] = 2

EsoDoom.AotBlocks[0x57fd0] = function(S)
        -- 0x00057fd0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057fd4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00057fd8 JAL
        S.R1 = 0x57fdc
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x57fd0] = 3

EsoDoom.AotBlocks[0x57fdc] = function(S)
        -- 0x00057fdc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00057fe0 BEQ
        if S.R10 == S.R0 then S.pc = 0x58000 else S.pc = 0x57fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x57fdc] = 2

EsoDoom.AotBlocks[0x57fe4] = function(S)
        -- 0x00057fe4 ADDI
        S.R14 = BitAnd((S.R0 + (625)), 0xFFFFFFFF)
        -- 0x00057fe8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00057fec SW
        S.mem[(S.R10 + (20))] = S.R14
        -- 0x00057ff0 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00057ff4 SW
        S.mem[(S.R19 + (64))] = S.R10
        -- 0x00057ff8 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00057ffc JAL
        S.pc = 0x57eec
        return
end
EsoDoom.AotBlockInsnCounts[0x57fe4] = 7

EsoDoom.AotBlocks[0x57ff4] = function(S)
        -- 0x00057ff4 SW
        S.mem[(S.R19 + (64))] = S.R10
        -- 0x00057ff8 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x00057ffc JAL
        S.pc = 0x57eec
        return
end
EsoDoom.AotBlockInsnCounts[0x57ff4] = 3

EsoDoom.AotBlocks[0x58000] = function(S)
        -- 0x00058000 AUIPC
        S.R13 = 0x6b000
        -- 0x00058004 ADDI
        S.R13 = BitAnd((S.R13 + (-1912)), 0xFFFFFFFF)
        -- 0x00058008 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005800c ADDI
        S.R11 = BitAnd((S.R0 + (325)), 0xFFFFFFFF)
        -- 0x00058010 AUIPC
        S.R10 = 0x6b010
        -- 0x00058014 ADDI
        S.R10 = BitAnd((S.R10 + (-1524)), 0xFFFFFFFF)
        -- 0x00058018 JAL
        S.R1 = 0x5801c
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x58000] = 7

EsoDoom.AotBlocks[0x5801c] = function(S)
        -- 0x0005801c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00058020 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00058024 LW
        S.R18 = S.mem[(S.R11 + (16))] or 0
        -- 0x00058028 LW
        S.R15 = S.mem[(S.R11 + (8))] or 0
        -- 0x0005802c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00058030 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 5), 0xFFFFFFFF)
        -- 0x00058034 ADD
        S.R18 = BitAnd((S.R20 + S.R18), 0xFFFFFFFF)
        -- 0x00058038 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005803c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00058040 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00058044 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058048 ADDI
        S.R8 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005804c ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058050 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058054 LW
        S.R11 = S.mem[(S.R11 + (4))] or 0
        -- 0x00058058 BGE
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58068 else S.pc = 0x5805c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5801c] = 16

EsoDoom.AotBlocks[0x5805c] = function(S)
        -- 0x0005805c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00058060 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00058064 BLT
        do local a = S.R15; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5805c else S.pc = 0x58068 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5805c] = 3

EsoDoom.AotBlocks[0x58068] = function(S)
        -- 0x00058068 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005806c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x00058070 JAL
        S.R1 = 0x58074
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x58068] = 3

EsoDoom.AotBlocks[0x58074] = function(S)
        -- 0x00058074 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058078 BEQ
        if S.R10 == S.R0 then S.pc = 0x58188 else S.pc = 0x5807c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58074] = 2

EsoDoom.AotBlocks[0x5807c] = function(S)
        -- 0x0005807c ADDI
        S.R11 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00058080 BGE
        do local a = S.R0; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x580a8 else S.pc = 0x58084 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5807c] = 2

EsoDoom.AotBlocks[0x58084] = function(S)
        -- 0x00058084 ADDI
        S.R14 = BitAnd((S.R20 + (5)), 0xFFFFFFFF)
        -- 0x00058088 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005808c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00058090 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058094 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00058098 SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x0005809c BNE
        if S.R15 ~= S.R14 then S.pc = 0x58094 else S.pc = 0x580a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58084] = 7

EsoDoom.AotBlocks[0x58094] = function(S)
        -- 0x00058094 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00058098 SW
        S.mem[(S.R15 + (-4))] = S.R0
        -- 0x0005809c BNE
        if S.R15 ~= S.R14 then S.pc = 0x58094 else S.pc = 0x580a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58094] = 3

EsoDoom.AotBlocks[0x580a0] = function(S)
        -- 0x000580a0 SLLI
        S.R20 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x000580a4 ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x000580a8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x000580ac ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x000580b0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x000580b4 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000580b8 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000580bc BEQ
        if S.R12 == S.R0 then S.pc = 0x5815c else S.pc = 0x580c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580a0] = 8

EsoDoom.AotBlocks[0x580a8] = function(S)
        -- 0x000580a8 LW
        S.R16 = S.mem[(S.R9 + (16))] or 0
        -- 0x000580ac ADDI
        S.R15 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x000580b0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1f)
        -- 0x000580b4 SLLI
        S.R16 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000580b8 ADD
        S.R16 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000580bc BEQ
        if S.R12 == S.R0 then S.pc = 0x5815c else S.pc = 0x580c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580a8] = 6

EsoDoom.AotBlocks[0x580c0] = function(S)
        -- 0x000580c0 ADDI
        S.R6 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000580c4 SUB
        S.R6 = BitAnd((S.R6 - S.R12), 0xFFFFFFFF)
        -- 0x000580c8 ADDI
        S.R17 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000580cc ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000580d0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000580d4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000580d8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580dc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x000580e0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000580e4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000580e8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000580ec SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R6 % 0x20), 0xFFFFFFFF)
        -- 0x000580f0 BLTU
        if S.R15 < S.R16 then S.pc = 0x580d0 else S.pc = 0x580f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580c0] = 13

EsoDoom.AotBlocks[0x580d0] = function(S)
        -- 0x000580d0 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000580d4 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x000580d8 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x000580dc SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R12 % 0x20)), 0xFFFFFFFF)
        -- 0x000580e0 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x000580e4 SW
        S.mem[(S.R17 + (-4))] = S.R14
        -- 0x000580e8 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000580ec SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R6 % 0x20), 0xFFFFFFFF)
        -- 0x000580f0 BLTU
        if S.R15 < S.R16 then S.pc = 0x580d0 else S.pc = 0x580f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580d0] = 9

EsoDoom.AotBlocks[0x580f4] = function(S)
        -- 0x000580f4 ADDI
        S.R15 = BitAnd((S.R9 + (21)), 0xFFFFFFFF)
        -- 0x000580f8 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000580fc BLTU
        if S.R16 < S.R15 then S.pc = 0x5810c else S.pc = 0x58100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x580f4] = 3

EsoDoom.AotBlocks[0x58100] = function(S)
        -- 0x00058100 SUB
        S.R16 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x00058104 ADDI
        S.R16 = BitAnd((S.R16 + (-21)), 0xFFFFFFFF)
        -- 0x00058108 ANDI
        S.R14 = EsoDoom.BitAnd(S.R16, 0xfffffffc)
        -- 0x0005810c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00058110 SW
        S.mem[(S.R11 + (4))] = S.R13
        -- 0x00058114 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5811c else S.pc = 0x58118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58100] = 6

EsoDoom.AotBlocks[0x5810c] = function(S)
        -- 0x0005810c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00058110 SW
        S.mem[(S.R11 + (4))] = S.R13
        -- 0x00058114 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5811c else S.pc = 0x58118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5810c] = 3

EsoDoom.AotBlocks[0x58118] = function(S)
        -- 0x00058118 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005811c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00058120 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00058124 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058128 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005812c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058130 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058134 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00058138 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005813c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00058140 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00058144 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058148 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005814c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058150 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058154 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058158 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58118] = 17

EsoDoom.AotBlocks[0x5811c] = function(S)
        -- 0x0005811c LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x00058120 LW
        S.R15 = S.mem[(S.R19 + (68))] or 0
        -- 0x00058124 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058128 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005812c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058130 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058134 SW
        S.mem[(S.R10 + (16))] = S.R8
        -- 0x00058138 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005813c SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x00058140 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00058144 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058148 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005814c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058150 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058154 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058158 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5811c] = 16

EsoDoom.AotBlocks[0x5815c] = function(S)
        -- 0x0005815c LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058160 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00058164 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x00058168 SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x0005816c BGEU
        if S.R15 >= S.R16 then S.pc = 0x58118 else S.pc = 0x58170 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5815c] = 5

EsoDoom.AotBlocks[0x58170] = function(S)
        -- 0x00058170 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058174 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00058178 ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005817c SW
        S.mem[(S.R11 + (-4))] = S.R14
        -- 0x00058180 BLTU
        if S.R15 < S.R16 then S.pc = 0x5815c else S.pc = 0x58184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58170] = 5

EsoDoom.AotBlocks[0x58184] = function(S)
        -- 0x00058184 JAL
        S.pc = 0x58118
        return
end
EsoDoom.AotBlockInsnCounts[0x58184] = 1

EsoDoom.AotBlocks[0x58188] = function(S)
        -- 0x00058188 AUIPC
        S.R13 = 0x6a188
        -- 0x0005818c ADDI
        S.R13 = BitAnd((S.R13 + (1792)), 0xFFFFFFFF)
        -- 0x00058190 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058194 ADDI
        S.R11 = BitAnd((S.R0 + (478)), 0xFFFFFFFF)
        -- 0x00058198 AUIPC
        S.R10 = 0x6b198
        -- 0x0005819c ADDI
        S.R10 = BitAnd((S.R10 + (-1916)), 0xFFFFFFFF)
        -- 0x000581a0 JAL
        S.R1 = 0x581a4
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x58188] = 7

EsoDoom.AotBlocks[0x581a4] = function(S)
        -- 0x000581a4 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x000581a8 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x000581ac ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000581b0 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000581b4 BNE
        if S.R14 ~= S.R15 then S.pc = 0x581f8 else S.pc = 0x581b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581a4] = 5

EsoDoom.AotBlocks[0x581b8] = function(S)
        -- 0x000581b8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000581bc ADDI
        S.R12 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x000581c0 ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x000581c4 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000581c8 ADD
        S.R15 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000581cc JAL
        S.pc = 0x581d4
        return
end
EsoDoom.AotBlockInsnCounts[0x581b8] = 6

EsoDoom.AotBlocks[0x581d0] = function(S)
        -- 0x000581d0 BGEU
        if S.R12 >= S.R15 then S.pc = 0x581f8 else S.pc = 0x581d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581d0] = 1

EsoDoom.AotBlocks[0x581d4] = function(S)
        -- 0x000581d4 LW
        S.R13 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000581d8 LW
        S.R14 = S.mem[(S.R11 + (-4))] or 0
        -- 0x000581dc ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000581e0 ADDI
        S.R11 = BitAnd((S.R11 + (-4)), 0xFFFFFFFF)
        -- 0x000581e4 BEQ
        if S.R13 == S.R14 then S.pc = 0x581d0 else S.pc = 0x581e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581d4] = 5

EsoDoom.AotBlocks[0x581e8] = function(S)
        -- 0x000581e8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000581ec BGEU
        if S.R13 >= S.R14 then S.pc = 0x581f8 else S.pc = 0x581f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581e8] = 2

EsoDoom.AotBlocks[0x581f0] = function(S)
        -- 0x000581f0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000581f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581f0] = 2

EsoDoom.AotBlocks[0x581f8] = function(S)
        -- 0x000581f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581f8] = 1

EsoDoom.AotBlocks[0x581fc] = function(S)
        -- 0x000581fc LW
        S.R14 = S.mem[(S.R11 + (16))] or 0
        -- 0x00058200 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x00058204 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00058208 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005820c ADDI
        S.R30 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058210 SUB
        S.R17 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00058214 BNE
        if S.R14 ~= S.R15 then S.pc = 0x58254 else S.pc = 0x58218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x581fc] = 7

EsoDoom.AotBlocks[0x58218] = function(S)
        -- 0x00058218 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005821c ADDI
        S.R11 = BitAnd((S.R11 + (20)), 0xFFFFFFFF)
        -- 0x00058220 ADDI
        S.R14 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058224 ADD
        S.R15 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00058228 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0005822c JAL
        S.pc = 0x58234
        return
end
EsoDoom.AotBlockInsnCounts[0x58218] = 6

EsoDoom.AotBlocks[0x58230] = function(S)
        -- 0x00058230 BGEU
        if S.R11 >= S.R15 then S.pc = 0x583c8 else S.pc = 0x58234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58230] = 1

EsoDoom.AotBlocks[0x58234] = function(S)
        -- 0x00058234 LW
        S.R16 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00058238 LW
        S.R13 = S.mem[(S.R14 + (-4))] or 0
        -- 0x0005823c ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00058240 ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x00058244 BEQ
        if S.R16 == S.R13 then S.pc = 0x58230 else S.pc = 0x58248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58234] = 5

EsoDoom.AotBlocks[0x58248] = function(S)
        -- 0x00058248 BGEU
        if S.R16 >= S.R13 then S.pc = 0x583ec else S.pc = 0x5824c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58248] = 1

EsoDoom.AotBlocks[0x5824c] = function(S)
        -- 0x0005824c ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058250 JAL
        S.pc = 0x58268
        return
end
EsoDoom.AotBlockInsnCounts[0x5824c] = 2

EsoDoom.AotBlocks[0x58254] = function(S)
        -- 0x00058254 BLT
        do local a = S.R17; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5824c else S.pc = 0x58258 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58254] = 1

EsoDoom.AotBlocks[0x58258] = function(S)
        -- 0x00058258 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005825c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058260 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058264 ADDI
        S.R30 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00058268 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005826c SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x00058270 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00058274 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00058278 JAL
        S.R1 = 0x5827c
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x58258] = 9

EsoDoom.AotBlocks[0x58268] = function(S)
        -- 0x00058268 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005826c SW
        S.mem[(S.R2 + (12))] = S.R30
        -- 0x00058270 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00058274 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x00058278 JAL
        S.R1 = 0x5827c
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x58268] = 5

EsoDoom.AotBlocks[0x5827c] = function(S)
        -- 0x0005827c LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00058280 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058284 LW
        S.R30 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058288 BEQ
        if S.R10 == S.R0 then S.pc = 0x58418 else S.pc = 0x5828c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5827c] = 4

EsoDoom.AotBlocks[0x5828c] = function(S)
        -- 0x0005828c LW
        S.R16 = S.mem[(S.R12 + (16))] or 0
        -- 0x00058290 LW
        S.R31 = S.mem[(S.R30 + (16))] or 0
        -- 0x00058294 ADDI
        S.R5 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058298 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x0005829c SLLI
        S.R31 = BitAnd((S.R31 * 4), 0xFFFFFFFF)
        -- 0x000582a0 ADDI
        S.R12 = BitAnd((S.R30 + (20)), 0xFFFFFFFF)
        -- 0x000582a4 ADDI
        S.R7 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000582a8 SW
        S.mem[(S.R10 + (12))] = S.R17
        -- 0x000582ac ADD
        S.R6 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x000582b0 ADD
        S.R31 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x000582b4 ADDI
        S.R29 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x000582b8 ADDI
        S.R28 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x000582bc ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000582c0 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x000582c4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000582c8 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x000582cc SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000582d0 SLLI
        S.R11 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000582d4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582d8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000582dc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000582e0 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000582e4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000582e8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000582ec SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000582f0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582f4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000582f8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000582fc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058300 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058304 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058308 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005830c SW
        S.mem[(S.R28 + (-4))] = S.R15
        -- 0x00058310 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00058314 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058318 BLTU
        if S.R12 < S.R31 then S.pc = 0x582c0 else S.pc = 0x5831c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5828c] = 36

EsoDoom.AotBlocks[0x582c0] = function(S)
        -- 0x000582c0 LW
        S.R14 = S.mem[(S.R29 + (0))] or 0
        -- 0x000582c4 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000582c8 ADDI
        S.R28 = BitAnd((S.R28 + (4)), 0xFFFFFFFF)
        -- 0x000582cc SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000582d0 SLLI
        S.R11 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000582d4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582d8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000582dc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000582e0 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000582e4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000582e8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000582ec SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000582f0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582f4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000582f8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000582fc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058300 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058304 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058308 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005830c SW
        S.mem[(S.R28 + (-4))] = S.R15
        -- 0x00058310 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00058314 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058318 BLTU
        if S.R12 < S.R31 then S.pc = 0x582c0 else S.pc = 0x5831c end
        return
end
EsoDoom.AotBlockInsnCounts[0x582c0] = 23

EsoDoom.AotBlocks[0x5831c] = function(S)
        -- 0x0005831c ADDI
        S.R13 = BitAnd((S.R30 + (21)), 0xFFFFFFFF)
        -- 0x00058320 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058324 BLTU
        if S.R31 < S.R13 then S.pc = 0x58334 else S.pc = 0x58328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5831c] = 3

EsoDoom.AotBlocks[0x58328] = function(S)
        -- 0x00058328 SUB
        S.R31 = BitAnd((S.R31 - S.R30), 0xFFFFFFFF)
        -- 0x0005832c ADDI
        S.R31 = BitAnd((S.R31 + (-21)), 0xFFFFFFFF)
        -- 0x00058330 ANDI
        S.R14 = EsoDoom.BitAnd(S.R31, 0xfffffffc)
        -- 0x00058334 ADD
        S.R29 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058338 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0005833c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x00058340 SUB
        S.R28 = BitAnd((S.R7 - S.R5), 0xFFFFFFFF)
        -- 0x00058344 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00058348 ADDI
        S.R30 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005834c BGEU
        if S.R29 >= S.R6 then S.pc = 0x583a4 else S.pc = 0x58350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58328] = 10

EsoDoom.AotBlocks[0x58334] = function(S)
        -- 0x00058334 ADD
        S.R29 = BitAnd((S.R5 + S.R14), 0xFFFFFFFF)
        -- 0x00058338 ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x0005833c ADD
        S.R14 = BitAnd((S.R14 + S.R7), 0xFFFFFFFF)
        -- 0x00058340 SUB
        S.R28 = BitAnd((S.R7 - S.R5), 0xFFFFFFFF)
        -- 0x00058344 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00058348 ADDI
        S.R30 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005834c BGEU
        if S.R29 >= S.R6 then S.pc = 0x583a4 else S.pc = 0x58350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58334] = 7

EsoDoom.AotBlocks[0x58350] = function(S)
        -- 0x00058350 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x00058354 ADD
        S.R11 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x00058358 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005835c SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00058360 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058364 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00058368 ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005836c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058370 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00058374 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00058378 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0005837c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00058380 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00058384 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00058388 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005838c SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00058390 BLTU
        if S.R12 < S.R6 then S.pc = 0x58350 else S.pc = 0x58394 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58350] = 17

EsoDoom.AotBlocks[0x58394] = function(S)
        -- 0x00058394 ADDI
        S.R14 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x00058398 SUB
        S.R14 = BitAnd((S.R14 - S.R29), 0xFFFFFFFF)
        -- 0x0005839c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x000583a0 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x000583a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x583b8 else S.pc = 0x583a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58394] = 5

EsoDoom.AotBlocks[0x583a4] = function(S)
        -- 0x000583a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x583b8 else S.pc = 0x583a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583a4] = 1

EsoDoom.AotBlocks[0x583a8] = function(S)
        -- 0x000583a8 LW
        S.R15 = S.mem[(S.R14 + (-4))] or 0
        -- 0x000583ac ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x000583b0 ADDI
        S.R16 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x000583b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x583a8 else S.pc = 0x583b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583a8] = 4

EsoDoom.AotBlocks[0x583b8] = function(S)
        -- 0x000583b8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000583bc SW
        S.mem[(S.R10 + (16))] = S.R16
        -- 0x000583c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000583c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583b8] = 4

EsoDoom.AotBlocks[0x583c8] = function(S)
        -- 0x000583c8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000583cc JAL
        S.R1 = 0x583d0
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x583c8] = 2

EsoDoom.AotBlocks[0x583d0] = function(S)
        -- 0x000583d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x583fc else S.pc = 0x583d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583d0] = 1

EsoDoom.AotBlocks[0x583d4] = function(S)
        -- 0x000583d4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000583d8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000583dc SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x000583e0 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x000583e4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000583e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583d4] = 6

EsoDoom.AotBlocks[0x583ec] = function(S)
        -- 0x000583ec ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000583f0 ADDI
        S.R12 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x000583f4 ADDI
        S.R30 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000583f8 JAL
        S.pc = 0x58268
        return
end
EsoDoom.AotBlockInsnCounts[0x583ec] = 4

EsoDoom.AotBlocks[0x583fc] = function(S)
        -- 0x000583fc AUIPC
        S.R13 = 0x6a3fc
        -- 0x00058400 ADDI
        S.R13 = BitAnd((S.R13 + (1164)), 0xFFFFFFFF)
        -- 0x00058404 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058408 ADDI
        S.R11 = BitAnd((S.R0 + (567)), 0xFFFFFFFF)
        -- 0x0005840c AUIPC
        S.R10 = 0x6a40c
        -- 0x00058410 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x00058414 JAL
        S.R1 = 0x58418
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x583fc] = 7

EsoDoom.AotBlocks[0x58418] = function(S)
        -- 0x00058418 AUIPC
        S.R13 = 0x6a418
        -- 0x0005841c ADDI
        S.R13 = BitAnd((S.R13 + (1136)), 0xFFFFFFFF)
        -- 0x00058420 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058424 ADDI
        S.R11 = BitAnd((S.R0 + (581)), 0xFFFFFFFF)
        -- 0x00058428 AUIPC
        S.R10 = 0x6a428
        -- 0x0005842c ADDI
        S.R10 = BitAnd((S.R10 + (1524)), 0xFFFFFFFF)
        -- 0x00058430 JAL
        S.R1 = 0x58434
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x58418] = 7

EsoDoom.AotBlocks[0x58434] = function(S)
        -- 0x00058434 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00058438 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x0005843c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058440 LUI
        S.R15 = 0x7ff00000
        -- 0x00058444 LUI
        S.R14 = 0xfcc00000
        -- 0x00058448 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0005844c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058450 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058454 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5846c else S.pc = 0x58458 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58434] = 9

EsoDoom.AotBlocks[0x58458] = function(S)
        -- 0x00058458 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005845c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00058460 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00058464 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00058468 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58458] = 5

EsoDoom.AotBlocks[0x5846c] = function(S)
        -- 0x0005846c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00058470 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x00058474 ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x00058478 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5849c else S.pc = 0x5847c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5846c] = 4

EsoDoom.AotBlocks[0x5847c] = function(S)
        -- 0x0005847c LUI
        S.R14 = 0x80000
        -- 0x00058480 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00058484 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058488 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005848c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00058490 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00058494 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00058498 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5847c] = 8

EsoDoom.AotBlocks[0x5849c] = function(S)
        -- 0x0005849c ADDI
        S.R15 = BitAnd((S.R15 + (-20)), 0xFFFFFFFF)
        -- 0x000584a0 ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x000584a4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000584a8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x584b4 else S.pc = 0x584ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5849c] = 4

EsoDoom.AotBlocks[0x584ac] = function(S)
        -- 0x000584ac LUI
        S.R14 = 0x80000000
        -- 0x000584b0 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000584b4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584b8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000584bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000584c0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584c4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000584c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584ac] = 8

EsoDoom.AotBlocks[0x584b4] = function(S)
        -- 0x000584b4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584b8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000584bc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000584c0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584c4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000584c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584b4] = 6

EsoDoom.AotBlocks[0x584cc] = function(S)
        -- 0x000584cc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000584d0 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000584d4 LW
        S.R8 = S.mem[(S.R10 + (16))] or 0
        -- 0x000584d8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000584dc ADDI
        S.R9 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000584e0 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x000584e4 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x000584e8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000584ec LW
        S.R18 = S.mem[(S.R8 + (-4))] or 0
        -- 0x000584f0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000584f4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000584f8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000584fc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058500 JAL
        S.R1 = 0x58504
        S.pc = 0x57960
        return
end
EsoDoom.AotBlockInsnCounts[0x584cc] = 14

EsoDoom.AotBlocks[0x58504] = function(S)
        -- 0x00058504 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058508 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005850c SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00058510 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00058514 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00058518 ADDI
        S.R19 = BitAnd((S.R8 + (-4)), 0xFFFFFFFF)
        -- 0x0005851c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x585b4 else S.pc = 0x58520 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58504] = 7

EsoDoom.AotBlocks[0x58520] = function(S)
        -- 0x00058520 ADDI
        S.R13 = BitAnd((S.R10 + (-11)), 0xFFFFFFFF)
        -- 0x00058524 BGEU
        if S.R9 >= S.R19 then S.pc = 0x58564 else S.pc = 0x58528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58520] = 2

EsoDoom.AotBlocks[0x58528] = function(S)
        -- 0x00058528 LW
        S.R15 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0005852c BEQ
        if S.R13 == S.R0 then S.pc = 0x58584 else S.pc = 0x58530 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58528] = 2

EsoDoom.AotBlocks[0x58530] = function(S)
        -- 0x00058530 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058534 SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00058538 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0005853c OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R12), 0xFFFFFFFF)
        -- 0x00058540 LUI
        S.R10 = 0x3ff00000
        -- 0x00058544 ADDI
        S.R11 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x00058548 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0005854c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R10), 0xFFFFFFFF)
        -- 0x00058550 BGEU
        if S.R9 >= S.R11 then S.pc = 0x5858c else S.pc = 0x58554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58530] = 9

EsoDoom.AotBlocks[0x58554] = function(S)
        -- 0x00058554 LW
        S.R11 = S.mem[(S.R8 + (-12))] or 0
        -- 0x00058558 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0005855c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00058560 JAL
        S.pc = 0x5858c
        return
end
EsoDoom.AotBlockInsnCounts[0x58554] = 4

EsoDoom.AotBlocks[0x58564] = function(S)
        -- 0x00058564 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00058568 BEQ
        if S.R10 == S.R15 then S.pc = 0x58580 else S.pc = 0x5856c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58564] = 2

EsoDoom.AotBlocks[0x5856c] = function(S)
        -- 0x0005856c LUI
        S.R15 = 0x3ff00000
        -- 0x00058570 SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00058574 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00058578 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005857c JAL
        S.pc = 0x5858c
        return
end
EsoDoom.AotBlockInsnCounts[0x5856c] = 5

EsoDoom.AotBlocks[0x58580] = function(S)
        -- 0x00058580 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058584 LUI
        S.R14 = 0x3ff00000
        -- 0x00058588 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x0005858c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058590 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00058594 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00058598 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005859c FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000585a0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585a4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000585a8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000585b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58580] = 13

EsoDoom.AotBlocks[0x58584] = function(S)
        -- 0x00058584 LUI
        S.R14 = 0x3ff00000
        -- 0x00058588 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x0005858c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058590 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00058594 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00058598 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005859c FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000585a0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585a4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000585a8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000585b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58584] = 12

EsoDoom.AotBlocks[0x5858c] = function(S)
        -- 0x0005858c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058590 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00058594 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00058598 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005859c FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000585a0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585a4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000585a8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000585b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5858c] = 10

EsoDoom.AotBlocks[0x585b4] = function(S)
        -- 0x000585b4 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x000585b8 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000585bc LUI
        S.R15 = 0x3ff00000
        -- 0x000585c0 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R18, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000585c4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000585c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000585cc BGEU
        if S.R9 >= S.R19 then S.pc = 0x585d8 else S.pc = 0x585d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585b4] = 7

EsoDoom.AotBlocks[0x585d0] = function(S)
        -- 0x000585d0 LW
        S.R15 = S.mem[(S.R8 + (-8))] or 0
        -- 0x000585d4 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000585d8 ADDI
        S.R10 = BitAnd((S.R10 + (21)), 0xFFFFFFFF)
        -- 0x000585dc SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x000585e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000585e4 JAL
        S.pc = 0x5858c
        return
end
EsoDoom.AotBlockInsnCounts[0x585d0] = 6

EsoDoom.AotBlocks[0x585d8] = function(S)
        -- 0x000585d8 ADDI
        S.R10 = BitAnd((S.R10 + (21)), 0xFFFFFFFF)
        -- 0x000585dc SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x000585e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000585e4 JAL
        S.pc = 0x5858c
        return
end
EsoDoom.AotBlockInsnCounts[0x585d8] = 4

EsoDoom.AotBlocks[0x585e8] = function(S)
        -- 0x000585e8 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x000585ec SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x000585f0 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x000585f4 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000585f8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000585fc SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00058600 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00058604 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00058608 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005860c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00058610 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00058614 LW
        S.R18 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058618 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005861c ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058620 JAL
        S.R1 = 0x58624
        S.pc = 0x575f0
        return
end
EsoDoom.AotBlockInsnCounts[0x585e8] = 15

EsoDoom.AotBlocks[0x58624] = function(S)
        -- 0x00058624 BEQ
        if S.R10 == S.R0 then S.pc = 0x5871c else S.pc = 0x58628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58624] = 1

EsoDoom.AotBlocks[0x58628] = function(S)
        -- 0x00058628 LUI
        S.R14 = 0x100000
        -- 0x0005862c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x00058630 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00058634 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x7ff)
        -- 0x00058638 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005863c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R19)
        -- 0x00058640 BEQ
        if S.R8 == S.R0 then S.pc = 0x58648 else S.pc = 0x58644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58628] = 7

EsoDoom.AotBlocks[0x58644] = function(S)
        -- 0x00058644 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00058648 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005864c BNE
        if S.R18 ~= S.R0 then S.pc = 0x586b0 else S.pc = 0x58650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58644] = 3

EsoDoom.AotBlocks[0x58648] = function(S)
        -- 0x00058648 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005864c BNE
        if S.R18 ~= S.R0 then S.pc = 0x586b0 else S.pc = 0x58650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58648] = 2

EsoDoom.AotBlocks[0x58650] = function(S)
        -- 0x00058650 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00058654 JAL
        S.R1 = 0x58658
        S.pc = 0x579ec
        return
end
EsoDoom.AotBlockInsnCounts[0x58650] = 2

EsoDoom.AotBlocks[0x58658] = function(S)
        -- 0x00058658 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005865c ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058660 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058664 SW
        S.mem[(S.R9 + (20))] = S.R13
        -- 0x00058668 ADDI
        S.R14 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0005866c BEQ
        if S.R8 == S.R0 then S.pc = 0x586f8 else S.pc = 0x58670 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58658] = 6

EsoDoom.AotBlocks[0x58670] = function(S)
        -- 0x00058670 ADDI
        S.R8 = BitAnd((S.R8 + (-1075)), 0xFFFFFFFF)
        -- 0x00058674 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x00058678 ADDI
        S.R15 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x0005867c SW
        S.mem[(S.R21 + (0))] = S.R8
        -- 0x00058680 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00058684 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00058688 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005868c SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x00058690 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058694 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058698 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005869c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000586a0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000586a4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000586a8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000586ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58670] = 16

EsoDoom.AotBlocks[0x58684] = function(S)
        -- 0x00058684 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00058688 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005868c SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x00058690 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058694 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058698 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005869c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000586a0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000586a4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000586a8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000586ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58684] = 11

EsoDoom.AotBlocks[0x586b0] = function(S)
        -- 0x000586b0 ADDI
        S.R10 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x000586b4 SW
        S.mem[(S.R2 + (24))] = S.R18
        -- 0x000586b8 JAL
        S.R1 = 0x586bc
        S.pc = 0x579ec
        return
end
EsoDoom.AotBlockInsnCounts[0x586b0] = 3

EsoDoom.AotBlocks[0x586bc] = function(S)
        -- 0x000586bc LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x000586c0 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x000586c4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000586c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x586e0 else S.pc = 0x586cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x586bc] = 4

EsoDoom.AotBlocks[0x586cc] = function(S)
        -- 0x000586cc ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000586d0 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000586d4 SLL
        S.R15 = BitAnd((S.R13 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x000586d8 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x000586dc SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x000586e0 SLTU
        S.R18 = (S.R0 < S.R13) and 1 or 0
        -- 0x000586e4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000586e8 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x000586ec SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x000586f0 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x000586f4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x58670 else S.pc = 0x586f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x586cc] = 11

EsoDoom.AotBlocks[0x586e0] = function(S)
        -- 0x000586e0 SLTU
        S.R18 = (S.R0 < S.R13) and 1 or 0
        -- 0x000586e4 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x000586e8 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x000586ec SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x000586f0 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x000586f4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x58670 else S.pc = 0x586f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x586e0] = 6

EsoDoom.AotBlocks[0x586f8] = function(S)
        -- 0x000586f8 SLLI
        S.R13 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x000586fc ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00058700 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x00058704 ADDI
        S.R14 = BitAnd((S.R14 + (-1074)), 0xFFFFFFFF)
        -- 0x00058708 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x0005870c JAL
        S.R1 = 0x58710
        S.pc = 0x57960
        return
end
EsoDoom.AotBlockInsnCounts[0x586f8] = 6

EsoDoom.AotBlocks[0x58704] = function(S)
        -- 0x00058704 ADDI
        S.R14 = BitAnd((S.R14 + (-1074)), 0xFFFFFFFF)
        -- 0x00058708 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x0005870c JAL
        S.R1 = 0x58710
        S.pc = 0x57960
        return
end
EsoDoom.AotBlockInsnCounts[0x58704] = 3

EsoDoom.AotBlocks[0x58710] = function(S)
        -- 0x00058710 SLLI
        S.R15 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00058714 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00058718 JAL
        S.pc = 0x58684
        return
end
EsoDoom.AotBlockInsnCounts[0x58710] = 3

EsoDoom.AotBlocks[0x5871c] = function(S)
        -- 0x0005871c AUIPC
        S.R13 = 0x6a71c
        -- 0x00058720 ADDI
        S.R13 = BitAnd((S.R13 + (364)), 0xFFFFFFFF)
        -- 0x00058724 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058728 ADDI
        S.R11 = BitAnd((S.R0 + (783)), 0xFFFFFFFF)
        -- 0x0005872c AUIPC
        S.R10 = 0x6a72c
        -- 0x00058730 ADDI
        S.R10 = BitAnd((S.R10 + (752)), 0xFFFFFFFF)
        -- 0x00058734 JAL
        S.R1 = 0x58738
        S.pc = 0x5e314
        return
end
EsoDoom.AotBlockInsnCounts[0x5871c] = 7

EsoDoom.AotBlocks[0x58738] = function(S)
        -- 0x00058738 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005873c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00058740 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058744 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00058748 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005874c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00058750 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00058754 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058758 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0005875c JAL
        S.R1 = 0x58760
        S.pc = 0x584cc
        return
end
EsoDoom.AotBlockInsnCounts[0x58738] = 10

EsoDoom.AotBlocks[0x58760] = function(S)
        -- 0x00058760 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x00058764 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x00058768 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0005876c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00058770 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00058774 JAL
        S.R1 = 0x58778
        S.pc = 0x584cc
        return
end
EsoDoom.AotBlockInsnCounts[0x58760] = 6

EsoDoom.AotBlocks[0x58778] = function(S)
        -- 0x00058778 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005877c LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x00058780 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058784 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058788 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0005878c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00058790 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058794 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00058798 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005879c LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000587a0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x587e0 else S.pc = 0x587a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58778] = 11

EsoDoom.AotBlocks[0x587a4] = function(S)
        -- 0x000587a4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000587a8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x000587ac SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x000587b0 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000587b4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x000587b8 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x000587bc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x000587c0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000587c4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000587c8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000587cc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000587d0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000587d4 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x000587d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000587dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587a4] = 15

EsoDoom.AotBlocks[0x587b8] = function(S)
        -- 0x000587b8 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x000587bc FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x000587c0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000587c4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000587c8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000587cc LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000587d0 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000587d4 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x000587d8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000587dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587b8] = 10

EsoDoom.AotBlocks[0x587e0] = function(S)
        -- 0x000587e0 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x000587e4 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x000587e8 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000587ec SUB
        S.R13 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000587f0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000587f4 JAL
        S.pc = 0x587b8
        return
end
EsoDoom.AotBlockInsnCounts[0x587e0] = 6

EsoDoom.AotBlocks[0x587f8] = function(S)
        -- 0x000587f8 LW
        S.R13 = S.mem[(S.R12 + (16))] or 0
        -- 0x000587fc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00058800 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00058804 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00058808 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005880c ADDI
        S.R15 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058810 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00058814 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00058818 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0005881c BGEU
        if S.R15 >= S.R13 then S.pc = 0x5884c else S.pc = 0x58820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587f8] = 10

EsoDoom.AotBlocks[0x58820] = function(S)
        -- 0x00058820 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058824 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058828 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005882c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00058830 SW
        S.mem[(S.R14 + (-4))] = S.R16
        -- 0x00058834 BLTU
        if S.R15 < S.R13 then S.pc = 0x58824 else S.pc = 0x58838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58820] = 6

EsoDoom.AotBlocks[0x58824] = function(S)
        -- 0x00058824 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058828 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005882c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00058830 SW
        S.mem[(S.R14 + (-4))] = S.R16
        -- 0x00058834 BLTU
        if S.R15 < S.R13 then S.pc = 0x58824 else S.pc = 0x58838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58824] = 5

EsoDoom.AotBlocks[0x58838] = function(S)
        -- 0x00058838 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0005883c ADDI
        S.R13 = BitAnd((S.R13 + (-21)), 0xFFFFFFFF)
        -- 0x00058840 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x00058844 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00058848 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0005884c BGEU
        if S.R10 >= S.R11 then S.pc = 0x5885c else S.pc = 0x58850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58838] = 6

EsoDoom.AotBlocks[0x5884c] = function(S)
        -- 0x0005884c BGEU
        if S.R10 >= S.R11 then S.pc = 0x5885c else S.pc = 0x58850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5884c] = 1

EsoDoom.AotBlocks[0x58850] = function(S)
        -- 0x00058850 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00058854 SW
        S.mem[(S.R10 + (-4))] = S.R0
        -- 0x00058858 BLTU
        if S.R10 < S.R11 then S.pc = 0x58850 else S.pc = 0x5885c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58850] = 3

EsoDoom.AotBlocks[0x5885c] = function(S)
        -- 0x0005885c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5885c] = 1

EsoDoom.AotBlocks[0x58860] = function(S)
        -- 0x00058860 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00058864 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00058868 ADDI
        S.R13 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x0005886c BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58890 else S.pc = 0x58870 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58860] = 4

EsoDoom.AotBlocks[0x58870] = function(S)
        -- 0x00058870 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00058874 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00058878 BGEU
        if S.R13 >= S.R15 then S.pc = 0x588bc else S.pc = 0x5887c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58870] = 3

EsoDoom.AotBlocks[0x58878] = function(S)
        -- 0x00058878 BGEU
        if S.R13 >= S.R15 then S.pc = 0x588bc else S.pc = 0x5887c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58878] = 1

EsoDoom.AotBlocks[0x5887c] = function(S)
        -- 0x0005887c LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x00058880 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x00058884 BEQ
        if S.R14 == S.R0 then S.pc = 0x58878 else S.pc = 0x58888 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5887c] = 3

EsoDoom.AotBlocks[0x58888] = function(S)
        -- 0x00058888 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005888c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58888] = 2

EsoDoom.AotBlocks[0x58890] = function(S)
        -- 0x00058890 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00058894 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00058898 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58878 else S.pc = 0x5889c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58890] = 3

EsoDoom.AotBlocks[0x5889c] = function(S)
        -- 0x0005889c ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1f)
        -- 0x000588a0 BEQ
        if S.R11 == S.R0 then S.pc = 0x58878 else S.pc = 0x588a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5889c] = 2

EsoDoom.AotBlocks[0x588a4] = function(S)
        -- 0x000588a4 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000588a8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000588ac SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000588b0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000588b4 BEQ
        if S.R12 == S.R14 then S.pc = 0x58878 else S.pc = 0x588b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588a4] = 5

EsoDoom.AotBlocks[0x588b8] = function(S)
        -- 0x000588b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588b8] = 1

EsoDoom.AotBlocks[0x588bc] = function(S)
        -- 0x000588bc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000588c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588bc] = 2

EsoDoom.AotBlocks[0x588c4] = function(S)
        -- 0x000588c4 BEQ
        if S.R11 == S.R0 then S.pc = 0x588ec else S.pc = 0x588c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588c4] = 1

EsoDoom.AotBlocks[0x588c8] = function(S)
        -- 0x000588c8 ADDI
        S.R15 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000588cc BLTU
        if S.R15 < S.R12 then S.pc = 0x588dc else S.pc = 0x588d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588c8] = 2

EsoDoom.AotBlocks[0x588d0] = function(S)
        -- 0x000588d0 SB
        do local a = S.R11 + (0)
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
        -- 0x000588d4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000588d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588d0] = 3

EsoDoom.AotBlocks[0x588dc] = function(S)
        -- 0x000588dc ADDI
        S.R15 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x000588e0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000588e4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000588e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588dc] = 4

EsoDoom.AotBlocks[0x588ec] = function(S)
        -- 0x000588ec ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000588f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588ec] = 2

EsoDoom.AotBlocks[0x588f4] = function(S)
        -- 0x000588f4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000588f8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000588fc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058900 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058904 BEQ
        if S.R13 == S.R0 then S.pc = 0x5893c else S.pc = 0x58908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588f4] = 5

EsoDoom.AotBlocks[0x58908] = function(S)
        -- 0x00058908 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005890c AUIPC
        S.R15 = 0x49190c
        -- 0x00058910 LW
        S.R15 = S.mem[(S.R15 + (-1612))] or 0
        -- 0x00058914 BEQ
        if S.R11 == S.R0 then S.pc = 0x58950 else S.pc = 0x58918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58908] = 4

EsoDoom.AotBlocks[0x58918] = function(S)
        -- 0x00058918 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005891c JALR
        do local t = S.R15 + (0); S.R1 = 0x58920; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58918] = 2

EsoDoom.AotBlocks[0x5893c] = function(S)
        -- 0x0005893c ADDI
        S.R13 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x00058940 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00058944 AUIPC
        S.R15 = 0x491944
        -- 0x00058948 LW
        S.R15 = S.mem[(S.R15 + (-1668))] or 0
        -- 0x0005894c BNE
        if S.R11 ~= S.R0 then S.pc = 0x58918 else S.pc = 0x58950 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5893c] = 5

EsoDoom.AotBlocks[0x58950] = function(S)
        -- 0x00058950 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058954 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00058958 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005895c JALR
        do local t = S.R15 + (0); S.R1 = 0x58960; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58950] = 4

EsoDoom.AotBlocks[0x58988] = function(S)
        -- 0x00058988 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005898c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00058990 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00058994 JAL
        S.pc = 0x5ef38
        return
end
EsoDoom.AotBlockInsnCounts[0x58988] = 4

EsoDoom.AotBlocks[0x58998] = function(S)
        -- 0x00058998 ADDI
        S.R2 = BitAnd((S.R2 + (-416)), 0xFFFFFFFF)
        -- 0x0005899c SW
        S.mem[(S.R2 + (412))] = S.R1
        -- 0x000589a0 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x000589a4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000589a8 SW
        S.mem[(S.R2 + (408))] = S.R8
        -- 0x000589ac SW
        S.mem[(S.R2 + (400))] = S.R18
        -- 0x000589b0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000589b4 SW
        S.mem[(S.R2 + (364))] = S.R27
        -- 0x000589b8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000589bc ADDI
        S.R27 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000589c0 JAL
        S.R1 = 0x589c4
        S.pc = 0x54354
        return
end
EsoDoom.AotBlockInsnCounts[0x58998] = 11

EsoDoom.AotBlocks[0x589c4] = function(S)
        -- 0x000589c4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x000589c8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000589cc SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x000589d0 JAL
        S.R1 = 0x589d4
        S.pc = 0x54aac
        return
end
EsoDoom.AotBlockInsnCounts[0x589c4] = 4

EsoDoom.AotBlocks[0x589d4] = function(S)
        -- 0x000589d4 SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x000589d8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000589dc ADDI
        S.R10 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x000589e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000589e4 JAL
        S.R1 = 0x589e8
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x589d4] = 5

EsoDoom.AotBlocks[0x589e8] = function(S)
        -- 0x000589e8 LHU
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
        -- 0x000589ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x000589f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x58a00 else S.pc = 0x589f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x589e8] = 3

EsoDoom.AotBlocks[0x589f4] = function(S)
        -- 0x000589f4 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x000589f8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x58a00 else S.pc = 0x589fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x589f4] = 2

EsoDoom.AotBlocks[0x589fc] = function(S)
        -- 0x000589fc JAL
        S.pc = 0x5a570
        return
end
EsoDoom.AotBlockInsnCounts[0x589fc] = 1

EsoDoom.AotBlocks[0x58a00] = function(S)
        -- 0x00058a00 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x00058a04 SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x00058a08 SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x00058a0c SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x00058a10 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x00058a14 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x00058a18 SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x00058a1c SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x00058a20 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x00058a24 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058a28 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x00058a2c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058a30 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058a34 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058a38 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x00058a3c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058a40 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a44 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a48 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a58 AUIPC
        S.R19 = 0x490a58
        -- 0x00058a5c ADDI
        S.R19 = BitAnd((S.R19 + (1928)), 0xFFFFFFFF)
        -- 0x00058a60 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a64 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a68 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a6c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a70 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a74 JAL
        S.R1 = 0x58a78
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x58a00] = 30

EsoDoom.AotBlocks[0x58a10] = function(S)
        -- 0x00058a10 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x00058a14 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x00058a18 SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x00058a1c SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x00058a20 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x00058a24 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058a28 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x00058a2c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058a30 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058a34 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058a38 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x00058a3c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058a40 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a44 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a48 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a58 AUIPC
        S.R19 = 0x490a58
        -- 0x00058a5c ADDI
        S.R19 = BitAnd((S.R19 + (1928)), 0xFFFFFFFF)
        -- 0x00058a60 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a64 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a68 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a6c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a70 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a74 JAL
        S.R1 = 0x58a78
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x58a10] = 26

EsoDoom.AotBlocks[0x58a24] = function(S)
        -- 0x00058a24 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058a28 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x00058a2c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058a30 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058a34 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058a38 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x00058a3c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058a40 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a44 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a48 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a58 AUIPC
        S.R19 = 0x490a58
        -- 0x00058a5c ADDI
        S.R19 = BitAnd((S.R19 + (1928)), 0xFFFFFFFF)
        -- 0x00058a60 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a64 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a68 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a6c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a70 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a74 JAL
        S.R1 = 0x58a78
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x58a24] = 21

EsoDoom.AotBlocks[0x58a40] = function(S)
        -- 0x00058a40 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a44 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a48 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a58 AUIPC
        S.R19 = 0x490a58
        -- 0x00058a5c ADDI
        S.R19 = BitAnd((S.R19 + (1928)), 0xFFFFFFFF)
        -- 0x00058a60 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a64 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a68 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a6c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a70 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a74 JAL
        S.R1 = 0x58a78
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x58a40] = 14

EsoDoom.AotBlocks[0x58a6c] = function(S)
        -- 0x00058a6c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a70 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a74 JAL
        S.R1 = 0x58a78
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x58a6c] = 3

EsoDoom.AotBlocks[0x58a78] = function(S)
        -- 0x00058a78 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058a7c ADDI
        S.R14 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00058a80 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00058a84 ADDI
        S.R11 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x00058a88 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058a8c JALR
        do local t = S.R9 + (0); S.R1 = 0x58a90; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a78] = 6

EsoDoom.AotBlocks[0x58bec] = function(S)
        -- 0x00058bec SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00058bf0 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5914c else S.pc = 0x58bf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58bec] = 2

EsoDoom.AotBlocks[0x58bf4] = function(S)
        -- 0x00058bf4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x100)
        -- 0x00058bf8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5925c else S.pc = 0x58bfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x58bf4] = 2

EsoDoom.AotBlocks[0x58bfc] = function(S)
        -- 0x00058bfc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058c00 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00058c04 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058c08 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058c0c SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00058c10 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00058c14 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058c18 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058c1c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58ee4 else S.pc = 0x58c20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58bfc] = 9

EsoDoom.AotBlocks[0x58c20] = function(S)
        -- 0x00058c20 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058c24 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x4)
        -- 0x00058c28 BEQ
        if S.R6 == S.R0 then S.pc = 0x58c34 else S.pc = 0x58c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c20] = 3

EsoDoom.AotBlocks[0x58c24] = function(S)
        -- 0x00058c24 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x4)
        -- 0x00058c28 BEQ
        if S.R6 == S.R0 then S.pc = 0x58c34 else S.pc = 0x58c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c24] = 2

EsoDoom.AotBlocks[0x58c2c] = function(S)
        -- 0x00058c2c SUB
        S.R9 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x00058c30 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58f14 else S.pc = 0x58c34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c2c] = 2

EsoDoom.AotBlocks[0x58c34] = function(S)
        -- 0x00058c34 BGE
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c3c else S.pc = 0x58c38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c34] = 1

EsoDoom.AotBlocks[0x58c38] = function(S)
        -- 0x00058c38 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00058c3c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058c40 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058c44 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00058c48 BNE
        if S.R12 ~= S.R0 then S.pc = 0x59a68 else S.pc = 0x58c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c38] = 5

EsoDoom.AotBlocks[0x58c3c] = function(S)
        -- 0x00058c3c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058c40 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058c44 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00058c48 BNE
        if S.R12 ~= S.R0 then S.pc = 0x59a68 else S.pc = 0x58c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c3c] = 4

EsoDoom.AotBlocks[0x58c4c] = function(S)
        -- 0x00058c4c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00058c50 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058c54 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c64 else S.pc = 0x58c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c4c] = 3

EsoDoom.AotBlocks[0x58c54] = function(S)
        -- 0x00058c54 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c64 else S.pc = 0x58c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c54] = 1

EsoDoom.AotBlocks[0x58c58] = function(S)
        -- 0x00058c58 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00058c5c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058c60 JAL
        S.R1 = 0x58c64
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x58c58] = 3

EsoDoom.AotBlocks[0x58c64] = function(S)
        -- 0x00058c64 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058c68 JAL
        S.pc = 0x58a6c
        return
end
EsoDoom.AotBlockInsnCounts[0x58c64] = 2

EsoDoom.AotBlocks[0x58cf8] = function(S)
        -- 0x00058cf8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058cfc LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x00058d00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00058d04 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x00058d08 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00058d0c LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00058d10 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00058d14 LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x00058d18 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x00058d1c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00058d20 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00058d24 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00058d28 BEQ
        if S.R15 == S.R0 then S.pc = 0x58d30 else S.pc = 0x58d2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58cf8] = 13

EsoDoom.AotBlocks[0x58d2c] = function(S)
        -- 0x00058d2c JAL
        S.pc = 0x5b920
        return
end
EsoDoom.AotBlockInsnCounts[0x58d2c] = 1

EsoDoom.AotBlocks[0x58d30] = function(S)
        -- 0x00058d30 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x00058d34 LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x00058d38 LW
        S.R10 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058d3c LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x00058d40 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x00058d44 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x00058d48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58d30] = 7

EsoDoom.AotBlocks[0x58e3c] = function(S)
        -- 0x00058e3c LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058e40 AUIPC
        S.R13 = 0x67e40
        -- 0x00058e44 ADDI
        S.R13 = BitAnd((S.R13 + (1208)), 0xFFFFFFFF)
        -- 0x00058e48 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00058e4c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00058e50 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058e54 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00058e58 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00058e5c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058e60 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00058e64 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058e68 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058e6c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e74 else S.pc = 0x58e70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e3c] = 13

EsoDoom.AotBlocks[0x58e70] = function(S)
        -- 0x00058e70 JAL
        S.pc = 0x5ad10
        return
end
EsoDoom.AotBlockInsnCounts[0x58e70] = 1

EsoDoom.AotBlocks[0x58e74] = function(S)
        -- 0x00058e74 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00058e78 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x00058e7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x58e84 else S.pc = 0x58e80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e74] = 3

EsoDoom.AotBlocks[0x58e80] = function(S)
        -- 0x00058e80 JAL
        S.pc = 0x5ad98
        return
end
EsoDoom.AotBlockInsnCounts[0x58e80] = 1

EsoDoom.AotBlocks[0x58e84] = function(S)
        -- 0x00058e84 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058e88 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00058e8c LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00058e90 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00058e94 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00058e98 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00058e9c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058ea0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058ea4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00058ea8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058eac ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058eb0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58eb8 else S.pc = 0x58eb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e84] = 12

EsoDoom.AotBlocks[0x58eb4] = function(S)
        -- 0x00058eb4 JAL
        S.pc = 0x5add0
        return
end
EsoDoom.AotBlockInsnCounts[0x58eb4] = 1

EsoDoom.AotBlocks[0x58eb8] = function(S)
        -- 0x00058eb8 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58ec0 else S.pc = 0x58ebc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58eb8] = 1

EsoDoom.AotBlocks[0x58ebc] = function(S)
        -- 0x00058ebc JAL
        S.pc = 0x5b43c
        return
end
EsoDoom.AotBlockInsnCounts[0x58ebc] = 1

EsoDoom.AotBlocks[0x58ec0] = function(S)
        -- 0x00058ec0 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00058ec4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00058ec8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00058ecc ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00058ed0 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058ed4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058ed8 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00058edc ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058ee0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c20 else S.pc = 0x58ee4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ec0] = 9

EsoDoom.AotBlocks[0x58ee4] = function(S)
        -- 0x00058ee4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058ee8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058eec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058ef0 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00058ef4 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00058ef8 JAL
        S.R1 = 0x58efc
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x58ee4] = 6

EsoDoom.AotBlocks[0x58efc] = function(S)
        -- 0x00058efc BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x58f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58efc] = 1

EsoDoom.AotBlocks[0x58f00] = function(S)
        -- 0x00058f00 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058f04 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058f08 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058f0c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058f10 JAL
        S.pc = 0x58c24
        return
end
EsoDoom.AotBlockInsnCounts[0x58f00] = 5

EsoDoom.AotBlocks[0x58f14] = function(S)
        -- 0x00058f14 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058f18 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058f1c AUIPC
        S.R30 = 0x47cf1c
        -- 0x00058f20 ADDI
        S.R30 = BitAnd((S.R30 + (-736)), 0xFFFFFFFF)
        -- 0x00058f24 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58f9c else S.pc = 0x58f28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f14] = 5

EsoDoom.AotBlocks[0x58f28] = function(S)
        -- 0x00058f28 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058f2c ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00058f30 ADDI
        S.R27 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00058f34 AUIPC
        S.R24 = 0x47cf34
        -- 0x00058f38 ADDI
        S.R24 = BitAnd((S.R24 + (-760)), 0xFFFFFFFF)
        -- 0x00058f3c JAL
        S.pc = 0x58f48
        return
end
EsoDoom.AotBlockInsnCounts[0x58f28] = 6

EsoDoom.AotBlocks[0x58f40] = function(S)
        -- 0x00058f40 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00058f44 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58f90 else S.pc = 0x58f48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f40] = 2

EsoDoom.AotBlocks[0x58f48] = function(S)
        -- 0x00058f48 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00058f4c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058f50 SW
        S.mem[(S.R8 + (0))] = S.R24
        -- 0x00058f54 SW
        S.mem[(S.R8 + (4))] = S.R22
        -- 0x00058f58 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058f5c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058f60 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058f64 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58f40 else S.pc = 0x58f68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f48] = 8

EsoDoom.AotBlocks[0x58f68] = function(S)
        -- 0x00058f68 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058f6c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058f70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058f74 JAL
        S.R1 = 0x58f78
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x58f68] = 4

EsoDoom.AotBlocks[0x58f78] = function(S)
        -- 0x00058f78 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x58f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f78] = 1

EsoDoom.AotBlocks[0x58f7c] = function(S)
        -- 0x00058f7c ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00058f80 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058f84 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058f88 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058f8c BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58f48 else S.pc = 0x58f90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f7c] = 5

EsoDoom.AotBlocks[0x58f90] = function(S)
        -- 0x00058f90 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00058f94 ADDI
        S.R28 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00058f98 ADDI
        S.R30 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00058f9c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00058fa0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058fa4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058fa8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058fac SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00058fb0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00058fb4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058fb8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c34 else S.pc = 0x58fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f90] = 11

EsoDoom.AotBlocks[0x58f9c] = function(S)
        -- 0x00058f9c ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00058fa0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058fa4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058fa8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058fac SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00058fb0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00058fb4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058fb8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c34 else S.pc = 0x58fbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f9c] = 8

EsoDoom.AotBlocks[0x58fbc] = function(S)
        -- 0x00058fbc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058fc0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058fc4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058fc8 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00058fcc SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00058fd0 JAL
        S.R1 = 0x58fd4
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x58fbc] = 6

EsoDoom.AotBlocks[0x58fd4] = function(S)
        -- 0x00058fd4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x58fd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58fd4] = 1

EsoDoom.AotBlocks[0x58fd8] = function(S)
        -- 0x00058fd8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058fdc LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058fe0 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058fe4 JAL
        S.pc = 0x58c34
        return
end
EsoDoom.AotBlockInsnCounts[0x58fd8] = 4

EsoDoom.AotBlocks[0x5914c] = function(S)
        -- 0x0005914c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059150 AUIPC
        S.R26 = 0x47d150
        -- 0x00059154 ADDI
        S.R26 = BitAnd((S.R26 + (-1316)), 0xFFFFFFFF)
        -- 0x00059158 BGE
        do local a = S.R20; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x591f4 else S.pc = 0x5915c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5914c] = 4

EsoDoom.AotBlocks[0x5915c] = function(S)
        -- 0x0005915c ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059160 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059164 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059168 ADDI
        S.R24 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005916c SW
        S.mem[(S.R2 + (68))] = S.R31
        -- 0x00059170 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x00059174 AUIPC
        S.R9 = 0x47d174
        -- 0x00059178 ADDI
        S.R9 = BitAnd((S.R9 + (-1352)), 0xFFFFFFFF)
        -- 0x0005917c ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00059180 JAL
        S.pc = 0x5918c
        return
end
EsoDoom.AotBlockInsnCounts[0x5915c] = 10

EsoDoom.AotBlocks[0x59184] = function(S)
        -- 0x00059184 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00059188 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x591d8 else S.pc = 0x5918c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59184] = 2

EsoDoom.AotBlocks[0x5918c] = function(S)
        -- 0x0005918c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059190 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00059194 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00059198 SW
        S.mem[(S.R15 + (4))] = S.R20
        -- 0x0005919c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000591a0 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x000591a4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000591a8 BGE
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59184 else S.pc = 0x591ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5918c] = 8

EsoDoom.AotBlocks[0x591ac] = function(S)
        -- 0x000591ac LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000591b0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000591b4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000591b8 JAL
        S.R1 = 0x591bc
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x591ac] = 4

EsoDoom.AotBlocks[0x591bc] = function(S)
        -- 0x000591bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x591c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x591bc] = 1

EsoDoom.AotBlocks[0x591c0] = function(S)
        -- 0x000591c0 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000591c4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000591c8 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x000591cc ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000591d0 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000591d4 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5918c else S.pc = 0x591d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591c0] = 6

EsoDoom.AotBlocks[0x591d8] = function(S)
        -- 0x000591d8 LW
        S.R31 = S.mem[(S.R2 + (68))] or 0
        -- 0x000591dc LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x000591e0 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000591e4 ADDI
        S.R17 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x000591e8 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000591ec ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000591f0 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000591f4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000591f8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000591fc SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059200 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059204 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059208 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005920c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059210 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059214 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58bf4 else S.pc = 0x59218 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591d8] = 16

EsoDoom.AotBlocks[0x591f4] = function(S)
        -- 0x000591f4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000591f8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000591fc SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059200 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059204 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059208 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005920c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059210 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059214 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58bf4 else S.pc = 0x59218 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591f4] = 9

EsoDoom.AotBlocks[0x59218] = function(S)
        -- 0x00059218 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005921c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059220 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059224 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059228 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005922c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059230 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059234 JAL
        S.R1 = 0x59238
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59218] = 8

EsoDoom.AotBlocks[0x59238] = function(S)
        -- 0x00059238 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x5923c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59238] = 1

EsoDoom.AotBlocks[0x5923c] = function(S)
        -- 0x0005923c ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x100)
        -- 0x00059240 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059244 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059248 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005924c LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059250 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00059254 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059258 BEQ
        if S.R14 == S.R0 then S.pc = 0x58bfc else S.pc = 0x5925c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5923c] = 8

EsoDoom.AotBlocks[0x5925c] = function(S)
        -- 0x0005925c ADDI
        S.R14 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x00059260 BGE
        do local a = S.R14; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ab4 else S.pc = 0x59264 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5925c] = 2

EsoDoom.AotBlocks[0x59264] = function(S)
        -- 0x00059264 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00059268 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0005926c OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x00059270 BEQ
        if S.R14 == S.R0 then S.pc = 0x59c58 else S.pc = 0x59274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59264] = 4

EsoDoom.AotBlocks[0x59274] = function(S)
        -- 0x00059274 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059278 AUIPC
        S.R14 = 0x68278
        -- 0x0005927c ADDI
        S.R14 = BitAnd((S.R14 + (128)), 0xFFFFFFFF)
        -- 0x00059280 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00059284 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00059288 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005928c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059290 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059294 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059298 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005929c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000592a0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000592a4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x592ac else S.pc = 0x592a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59274] = 13

EsoDoom.AotBlocks[0x59298] = function(S)
        -- 0x00059298 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005929c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000592a0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000592a4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x592ac else S.pc = 0x592a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59298] = 4

EsoDoom.AotBlocks[0x592a8] = function(S)
        -- 0x000592a8 JAL
        S.pc = 0x5a904
        return
end
EsoDoom.AotBlockInsnCounts[0x592a8] = 1

EsoDoom.AotBlocks[0x592ac] = function(S)
        -- 0x000592ac LW
        S.R15 = S.mem[(S.R2 + (132))] or 0
        -- 0x000592b0 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x000592b4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a044 else S.pc = 0x592b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x592ac] = 3

EsoDoom.AotBlocks[0x592b8] = function(S)
        -- 0x000592b8 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x000592bc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x000592c0 LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x000592c4 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000592c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000592cc SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x000592d0 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x000592d4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000592d8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x000592dc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000592e0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000592e4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x592ec else S.pc = 0x592e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x592b8] = 12

EsoDoom.AotBlocks[0x592e8] = function(S)
        -- 0x000592e8 JAL
        S.pc = 0x5a50c
        return
end
EsoDoom.AotBlockInsnCounts[0x592e8] = 1

EsoDoom.AotBlocks[0x592ec] = function(S)
        -- 0x000592ec LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x000592f0 ADDI
        S.R9 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000592f4 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c24 else S.pc = 0x592f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x592ec] = 3

EsoDoom.AotBlocks[0x592f8] = function(S)
        -- 0x000592f8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000592fc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059300 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59308 else S.pc = 0x59304 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x592f8] = 3

EsoDoom.AotBlocks[0x59304] = function(S)
        -- 0x00059304 JAL
        S.pc = 0x5b7f0
        return
end
EsoDoom.AotBlockInsnCounts[0x59304] = 1

EsoDoom.AotBlocks[0x59308] = function(S)
        -- 0x00059308 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005930c ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059310 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059314 ADDI
        S.R8 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059318 AUIPC
        S.R25 = 0x47d318
        -- 0x0005931c ADDI
        S.R25 = BitAnd((S.R25 + (-1772)), 0xFFFFFFFF)
        -- 0x00059320 ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059324 JAL
        S.pc = 0x59334
        return
end
EsoDoom.AotBlockInsnCounts[0x59308] = 8

EsoDoom.AotBlocks[0x59328] = function(S)
        -- 0x00059328 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x0005932c BLT
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59334 else S.pc = 0x59330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59328] = 2

EsoDoom.AotBlocks[0x59330] = function(S)
        -- 0x00059330 JAL
        S.pc = 0x5aa60
        return
end
EsoDoom.AotBlockInsnCounts[0x59330] = 1

EsoDoom.AotBlocks[0x59334] = function(S)
        -- 0x00059334 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059338 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005933c SW
        S.mem[(S.R14 + (0))] = S.R25
        -- 0x00059340 SW
        S.mem[(S.R14 + (4))] = S.R22
        -- 0x00059344 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059348 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005934c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00059350 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59328 else S.pc = 0x59354 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59334] = 8

EsoDoom.AotBlocks[0x59354] = function(S)
        -- 0x00059354 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059358 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005935c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059360 JAL
        S.R1 = 0x59364
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59354] = 4

EsoDoom.AotBlocks[0x59364] = function(S)
        -- 0x00059364 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59364] = 1

EsoDoom.AotBlocks[0x59368] = function(S)
        -- 0x00059368 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005936c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059370 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059374 JAL
        S.pc = 0x59328
        return
end
EsoDoom.AotBlockInsnCounts[0x59368] = 4

EsoDoom.AotBlocks[0x59a38] = function(S)
        -- 0x00059a38 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00059a3c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059a40 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059a44 JAL
        S.R1 = 0x59a48
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59a38] = 4

EsoDoom.AotBlocks[0x59a48] = function(S)
        -- 0x00059a48 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a48] = 1

EsoDoom.AotBlocks[0x59a4c] = function(S)
        -- 0x00059a4c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059a50 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00059a54 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059a58 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00059a5c LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059a60 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059a64 JAL
        S.pc = 0x58bec
        return
end
EsoDoom.AotBlockInsnCounts[0x59a4c] = 7

EsoDoom.AotBlocks[0x59a68] = function(S)
        -- 0x00059a68 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059a6c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059a70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059a74 JAL
        S.R1 = 0x59a78
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59a68] = 4

EsoDoom.AotBlocks[0x59a78] = function(S)
        -- 0x00059a78 BEQ
        if S.R10 == S.R0 then S.pc = 0x58c4c else S.pc = 0x59a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a78] = 1

EsoDoom.AotBlocks[0x59a7c] = function(S)
        -- 0x00059a7c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00059a80 BEQ
        if S.R15 == S.R0 then S.pc = 0x58cf8 else S.pc = 0x59a84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a7c] = 2

EsoDoom.AotBlocks[0x59a84] = function(S)
        -- 0x00059a84 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00059a88 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059a8c JAL
        S.R1 = 0x59a90
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x59a84] = 3

EsoDoom.AotBlocks[0x59a90] = function(S)
        -- 0x00059a90 JAL
        S.pc = 0x58cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x59a90] = 1

EsoDoom.AotBlocks[0x59ab4] = function(S)
        -- 0x00059ab4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059ab8 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059abc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059ac0 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00059ac4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00059ac8 ADDI
        S.R11 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059acc BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59e04 else S.pc = 0x59ad0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ab4] = 7

EsoDoom.AotBlocks[0x59ad0] = function(S)
        -- 0x00059ad0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059ad4 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059ad8 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059adc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059ae0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059ae4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059ae8 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a010 else S.pc = 0x59aec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ad0] = 7

EsoDoom.AotBlocks[0x59aec] = function(S)
        -- 0x00059aec LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00059af0 LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059af4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059af8 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00059afc SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x00059b00 SW
        S.mem[(S.R11 + (4))] = S.R15
        -- 0x00059b04 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b08 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b10 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059b14 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59fdc else S.pc = 0x59b18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59aec] = 11

EsoDoom.AotBlocks[0x59b18] = function(S)
        -- 0x00059b18 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00059b1c FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00059b20 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059b24 OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x00059b28 ADDI
        S.R8 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00059b2c BNE
        if S.R14 ~= S.R0 then S.pc = 0x59f54 else S.pc = 0x59b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b18] = 6

EsoDoom.AotBlocks[0x59b30] = function(S)
        -- 0x00059b30 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b34 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00059b38 ADDI
        S.R15 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00059b3c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b40 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b44 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059b48 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00059b4c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b50 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a440 else S.pc = 0x59b54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b30] = 9

EsoDoom.AotBlocks[0x59b54] = function(S)
        -- 0x00059b54 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059b58 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00059b5c ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00059b60 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b64 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00059b68 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059b6c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b70 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b74 SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x00059b78 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b7c ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059b80 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c24 else S.pc = 0x59b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b54] = 12

EsoDoom.AotBlocks[0x59b58] = function(S)
        -- 0x00059b58 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00059b5c ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00059b60 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b64 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00059b68 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059b6c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b70 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b74 SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x00059b78 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b7c ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059b80 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c24 else S.pc = 0x59b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b58] = 11

EsoDoom.AotBlocks[0x59b84] = function(S)
        -- 0x00059b84 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059b88 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059b8c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059b90 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059b94 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059b98 JAL
        S.R1 = 0x59b9c
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59b84] = 6

EsoDoom.AotBlocks[0x59b9c] = function(S)
        -- 0x00059b9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b9c] = 1

EsoDoom.AotBlocks[0x59ba0] = function(S)
        -- 0x00059ba0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059ba4 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059ba8 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059bac ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059bb0 JAL
        S.pc = 0x58c24
        return
end
EsoDoom.AotBlockInsnCounts[0x59ba0] = 5

EsoDoom.AotBlocks[0x59c58] = function(S)
        -- 0x00059c58 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059c5c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e3c else S.pc = 0x59c60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c58] = 2

EsoDoom.AotBlocks[0x59c60] = function(S)
        -- 0x00059c60 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059c64 ADDI
        S.R9 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00059c68 BLT
        do local a = S.R15; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a404 else S.pc = 0x59c6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c60] = 3

EsoDoom.AotBlocks[0x59c6c] = function(S)
        -- 0x00059c6c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59c9c else S.pc = 0x59c70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c6c] = 1

EsoDoom.AotBlocks[0x59c70] = function(S)
        -- 0x00059c70 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059c74 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059c78 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059c7c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00059c80 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059c84 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059c88 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00059c8c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059c90 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059c94 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59c9c else S.pc = 0x59c98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c70] = 10

EsoDoom.AotBlocks[0x59c98] = function(S)
        -- 0x00059c98 JAL
        S.pc = 0x5ad5c
        return
end
EsoDoom.AotBlockInsnCounts[0x59c98] = 1

EsoDoom.AotBlocks[0x59c9c] = function(S)
        -- 0x00059c9c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R9, 0xffffffff), 0xFFFFFFFF)
        -- 0x00059ca0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00059ca4 AND
        S.R9 = EsoDoom.BitAnd(S.R9, S.R14)
        -- 0x00059ca8 SUB
        S.R9 = BitAnd((S.R31 - S.R9), 0xFFFFFFFF)
        -- 0x00059cac BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a5c4 else S.pc = 0x59cb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c9c] = 5

EsoDoom.AotBlocks[0x59cb0] = function(S)
        -- 0x00059cb0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x00059cb4 ADD
        S.R26 = BitAnd((S.R25 + S.R31), 0xFFFFFFFF)
        -- 0x00059cb8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5a650 else S.pc = 0x59cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cb0] = 3

EsoDoom.AotBlocks[0x59cbc] = function(S)
        -- 0x00059cbc LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059cc0 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059cc4 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59cd4 else S.pc = 0x59cc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cbc] = 3

EsoDoom.AotBlocks[0x59cc8] = function(S)
        -- 0x00059cc8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x00059ccc BNE
        if S.R14 ~= S.R0 then S.pc = 0x59cd4 else S.pc = 0x59cd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cc8] = 2

EsoDoom.AotBlocks[0x59cd0] = function(S)
        -- 0x00059cd0 JAL
        S.pc = 0x5ae14
        return
end
EsoDoom.AotBlockInsnCounts[0x59cd0] = 1

EsoDoom.AotBlocks[0x59cd4] = function(S)
        -- 0x00059cd4 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059cd8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00059cdc LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059ce0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00059ce4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00059ce8 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00059cec SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00059cf0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059cf4 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00059cf8 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059cfc ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059d00 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d08 else S.pc = 0x59d04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cd4] = 12

EsoDoom.AotBlocks[0x59d04] = function(S)
        -- 0x00059d04 JAL
        S.pc = 0x5b2b8
        return
end
EsoDoom.AotBlockInsnCounts[0x59d04] = 1

EsoDoom.AotBlocks[0x59d08] = function(S)
        -- 0x00059d08 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059d0c ADD
        S.R15 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00059d10 SUB
        S.R22 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x00059d14 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00059d18 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d20 else S.pc = 0x59d1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d08] = 5

EsoDoom.AotBlocks[0x59d1c] = function(S)
        -- 0x00059d1c ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059d20 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d50 else S.pc = 0x59d24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d1c] = 2

EsoDoom.AotBlocks[0x59d20] = function(S)
        -- 0x00059d20 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d50 else S.pc = 0x59d24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d20] = 1

EsoDoom.AotBlocks[0x59d24] = function(S)
        -- 0x00059d24 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059d28 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00059d2c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059d30 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059d34 SW
        S.mem[(S.R8 + (4))] = S.R22
        -- 0x00059d38 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059d3c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00059d40 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059d44 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059d48 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d50 else S.pc = 0x59d4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d24] = 10

EsoDoom.AotBlocks[0x59d4c] = function(S)
        -- 0x00059d4c JAL
        S.pc = 0x5b3fc
        return
end
EsoDoom.AotBlockInsnCounts[0x59d4c] = 1

EsoDoom.AotBlocks[0x59d50] = function(S)
        -- 0x00059d50 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R22, 0xffffffff), 0xFFFFFFFF)
        -- 0x00059d54 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00059d58 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R15)
        -- 0x00059d5c SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00059d60 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59d68 else S.pc = 0x59d64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d50] = 5

EsoDoom.AotBlocks[0x59d64] = function(S)
        -- 0x00059d64 JAL
        S.pc = 0x58c24
        return
end
EsoDoom.AotBlockInsnCounts[0x59d64] = 1

EsoDoom.AotBlocks[0x59d68] = function(S)
        -- 0x00059d68 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059d6c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059d70 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59d78 else S.pc = 0x59d74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d68] = 3

EsoDoom.AotBlocks[0x59d74] = function(S)
        -- 0x00059d74 JAL
        S.pc = 0x5b7f0
        return
end
EsoDoom.AotBlockInsnCounts[0x59d74] = 1

EsoDoom.AotBlocks[0x59d78] = function(S)
        -- 0x00059d78 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059d7c ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059d80 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059d84 ADDI
        S.R8 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059d88 AUIPC
        S.R25 = 0x47cd88
        -- 0x00059d8c ADDI
        S.R25 = BitAnd((S.R25 + (-348)), 0xFFFFFFFF)
        -- 0x00059d90 ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059d94 JAL
        S.pc = 0x59da0
        return
end
EsoDoom.AotBlockInsnCounts[0x59d78] = 8

EsoDoom.AotBlocks[0x59d98] = function(S)
        -- 0x00059d98 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x00059d9c BGE
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5aa60 else S.pc = 0x59da0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d98] = 2

EsoDoom.AotBlocks[0x59da0] = function(S)
        -- 0x00059da0 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059da4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059da8 SW
        S.mem[(S.R14 + (0))] = S.R25
        -- 0x00059dac SW
        S.mem[(S.R14 + (4))] = S.R22
        -- 0x00059db0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059db4 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00059db8 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00059dbc BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d98 else S.pc = 0x59dc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59da0] = 8

EsoDoom.AotBlocks[0x59dc0] = function(S)
        -- 0x00059dc0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059dc4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059dc8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059dcc JAL
        S.R1 = 0x59dd0
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59dc0] = 4

EsoDoom.AotBlocks[0x59dd0] = function(S)
        -- 0x00059dd0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59dd0] = 1

EsoDoom.AotBlocks[0x59dd4] = function(S)
        -- 0x00059dd4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059dd8 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059ddc ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059de0 JAL
        S.pc = 0x59d98
        return
end
EsoDoom.AotBlockInsnCounts[0x59dd4] = 4

EsoDoom.AotBlocks[0x59e04] = function(S)
        -- 0x00059e04 AND
        S.R10 = EsoDoom.BitAnd(S.R27, S.R14)
        -- 0x00059e08 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59ad0 else S.pc = 0x59e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e04] = 2

EsoDoom.AotBlocks[0x59e0c] = function(S)
        -- 0x00059e0c SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059e10 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059e14 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059e18 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059e1c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059e20 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b58 else S.pc = 0x59e24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e0c] = 6

EsoDoom.AotBlocks[0x59e24] = function(S)
        -- 0x00059e24 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059e28 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059e2c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059e30 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059e34 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059e38 JAL
        S.R1 = 0x59e3c
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59e24] = 6

EsoDoom.AotBlocks[0x59e3c] = function(S)
        -- 0x00059e3c BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59e40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e3c] = 1

EsoDoom.AotBlocks[0x59e40] = function(S)
        -- 0x00059e40 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059e44 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059e48 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059e4c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059e50 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059e54 JAL
        S.pc = 0x59b58
        return
end
EsoDoom.AotBlockInsnCounts[0x59e40] = 6

EsoDoom.AotBlocks[0x59f54] = function(S)
        -- 0x00059f54 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059f58 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059f5c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b58 else S.pc = 0x59f60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f54] = 3

EsoDoom.AotBlocks[0x59f60] = function(S)
        -- 0x00059f60 ADDI
        S.R15 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00059f64 AUIPC
        S.R26 = 0x47cf64
        -- 0x00059f68 ADDI
        S.R26 = BitAnd((S.R26 + (-824)), 0xFFFFFFFF)
        -- 0x00059f6c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a420 else S.pc = 0x59f70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f60] = 4

EsoDoom.AotBlocks[0x59f70] = function(S)
        -- 0x00059f70 ADDI
        S.R26 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059f74 ADDI
        S.R9 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059f78 ADDI
        S.R22 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059f7c ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059f80 AUIPC
        S.R24 = 0x47cf80
        -- 0x00059f84 ADDI
        S.R24 = BitAnd((S.R24 + (-852)), 0xFFFFFFFF)
        -- 0x00059f88 ADDI
        S.R8 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059f8c JAL
        S.pc = 0x59f98
        return
end
EsoDoom.AotBlockInsnCounts[0x59f70] = 8

EsoDoom.AotBlocks[0x59f90] = function(S)
        -- 0x00059f90 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x00059f94 BGE
        do local a = S.R9; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a410 else S.pc = 0x59f98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f90] = 2

EsoDoom.AotBlocks[0x59f98] = function(S)
        -- 0x00059f98 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059f9c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059fa0 SW
        S.mem[(S.R11 + (0))] = S.R24
        -- 0x00059fa4 SW
        S.mem[(S.R11 + (4))] = S.R9
        -- 0x00059fa8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059fac SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059fb0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059fb4 BGE
        do local a = S.R22; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59f90 else S.pc = 0x59fb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f98] = 8

EsoDoom.AotBlocks[0x59fb8] = function(S)
        -- 0x00059fb8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059fbc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059fc0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059fc4 JAL
        S.R1 = 0x59fc8
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59fb8] = 4

EsoDoom.AotBlocks[0x59fc8] = function(S)
        -- 0x00059fc8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59fcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x59fc8] = 1

EsoDoom.AotBlocks[0x59fcc] = function(S)
        -- 0x00059fcc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059fd0 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059fd4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059fd8 JAL
        S.pc = 0x59f90
        return
end
EsoDoom.AotBlockInsnCounts[0x59fcc] = 4

