-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x634f0] = function(S)
        -- 0x000634f0 JAL
        S.R1 = 0x634f4
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x634f0] = 1

EsoDoom.AotBlocks[0x634f4] = function(S)
        -- 0x000634f4 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000634f8 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x634f4] = 2

EsoDoom.AotBlocks[0x634fc] = function(S)
        -- 0x000634fc SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00063500 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x634f0 else S.pc = 0x63504 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x634fc] = 2

EsoDoom.AotBlocks[0x63504] = function(S)
        -- 0x00063504 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00063508 JAL
        S.R1 = 0x6350c
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x63504] = 2

EsoDoom.AotBlocks[0x6350c] = function(S)
        -- 0x0006350c SUB
        S.R10 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x00063510 JALR
        do local t = S.R5 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6350c] = 2

EsoDoom.AotBlocks[0x63514] = function(S)
        -- 0x00063514 LUI
        S.R15 = 0x10000
        -- 0x00063518 BGEU
        if S.R10 >= S.R15 then S.pc = 0x6354c else S.pc = 0x6351c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63514] = 2

EsoDoom.AotBlocks[0x6351c] = function(S)
        -- 0x0006351c SLTIU
        S.R15 = (S.R10 < 0x100) and 1 or 0
        -- 0x00063520 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00063524 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00063528 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0006352c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00063530 SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063534 AUIPC
        S.R15 = 0x483534
        -- 0x00063538 ADDI
        S.R15 = BitAnd((S.R15 + (1960)), 0xFFFFFFFF)
        -- 0x0006353c ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00063540 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063544 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063548 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6351c] = 12

EsoDoom.AotBlocks[0x6354c] = function(S)
        -- 0x0006354c LUI
        S.R15 = 0x1000000
        -- 0x00063550 BGEU
        if S.R10 >= S.R15 then S.pc = 0x63578 else S.pc = 0x63554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6354c] = 2

EsoDoom.AotBlocks[0x63554] = function(S)
        -- 0x00063554 ADDI
        S.R14 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00063558 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0006355c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063560 AUIPC
        S.R15 = 0x483560
        -- 0x00063564 ADDI
        S.R15 = BitAnd((S.R15 + (1916)), 0xFFFFFFFF)
        -- 0x00063568 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0006356c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063570 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063574 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63554] = 9

EsoDoom.AotBlocks[0x63578] = function(S)
        -- 0x00063578 ADDI
        S.R15 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0006357c SRL
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00063580 AUIPC
        S.R15 = 0x483580
        -- 0x00063584 ADDI
        S.R15 = BitAnd((S.R15 + (1884)), 0xFFFFFFFF)
        -- 0x00063588 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0006358c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00063590 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00063594 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00063598 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63578] = 9

EsoDoom.AotBlocks[0x6359c] = function(S)
        -- 0x0006359c ADDI
        S.R17 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000635a0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x635a4
        return
end
EsoDoom.AotBlockInsnCounts[0x6359c] = 2

EsoDoom.AotBlocks[0x635a4] = function(S)
        -- 0x000635a4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x635ac else S.pc = 0x635a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x635a4] = 1

EsoDoom.AotBlocks[0x635a8] = function(S)
        -- 0x000635a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x635a8] = 1

EsoDoom.AotBlocks[0x635ac] = function(S)
        -- 0x000635ac ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000635b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000635b4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000635b8 JAL
        S.R1 = 0x635bc
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x635ac] = 4

EsoDoom.AotBlocks[0x635bc] = function(S)
        -- 0x000635bc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000635c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000635c4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000635c8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000635cc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000635d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000635d4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000635d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x635bc] = 8

EsoDoom.AotBlocks[0x635dc] = function(S)
        -- 0x000635dc ADDI
        S.R17 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x000635e0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x635e4
        return
end
EsoDoom.AotBlockInsnCounts[0x635dc] = 2

EsoDoom.AotBlocks[0x635e4] = function(S)
        -- 0x000635e4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x635ec else S.pc = 0x635e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x635e4] = 1

EsoDoom.AotBlocks[0x635e8] = function(S)
        -- 0x000635e8 JAL
        S.pc = 0x635e8
        return
end
EsoDoom.AotBlockInsnCounts[0x635e8] = 1

EsoDoom.AotBlocks[0x635ec] = function(S)
        -- 0x000635ec ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000635f0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000635f4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000635f8 JAL
        S.R1 = 0x635fc
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x635ec] = 4

EsoDoom.AotBlocks[0x635fc] = function(S)
        -- 0x000635fc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063600 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00063604 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063608 JAL
        S.pc = 0x63608
        return
end
EsoDoom.AotBlockInsnCounts[0x635fc] = 4

EsoDoom.AotBlocks[0x63608] = function(S)
        -- 0x00063608 JAL
        S.pc = 0x63608
        return
end
EsoDoom.AotBlockInsnCounts[0x63608] = 1

EsoDoom.AotBlocks[0x6360c] = function(S)
        -- 0x0006360c ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x00063610 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00063614 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x00063618 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0006361c ADDI
        S.R17 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00063620 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00063624 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63628
        return
end
EsoDoom.AotBlockInsnCounts[0x6360c] = 7

EsoDoom.AotBlocks[0x63628] = function(S)
        -- 0x00063628 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006362c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63650 else S.pc = 0x63630 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63628] = 2

EsoDoom.AotBlocks[0x63630] = function(S)
        -- 0x00063630 ADDI
        S.R11 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00063634 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063638 JAL
        S.R1 = 0x6363c
        S.pc = 0x6394c
        return
end
EsoDoom.AotBlockInsnCounts[0x63630] = 3

EsoDoom.AotBlocks[0x6363c] = function(S)
        -- 0x0006363c LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x00063640 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00063644 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x00063648 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0006364c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6363c] = 5

EsoDoom.AotBlocks[0x63650] = function(S)
        -- 0x00063650 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00063654 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x00063658 JAL
        S.R1 = 0x6365c
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x63650] = 3

EsoDoom.AotBlocks[0x6365c] = function(S)
        -- 0x0006365c SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x00063660 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063664 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063668 JAL
        S.pc = 0x63630
        return
end
EsoDoom.AotBlockInsnCounts[0x6365c] = 4

EsoDoom.AotBlocks[0x6366c] = function(S)
        -- 0x0006366c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00063670 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6366c] = 2

EsoDoom.AotBlocks[0x63674] = function(S)
        -- 0x00063674 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063678 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0006367c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063680 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063684 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00063688 ADDI
        S.R17 = BitAnd((S.R0 + (403)), 0xFFFFFFFF)
        -- 0x0006368c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063690 ADDI
        S.R11 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00063694 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63698
        return
end
EsoDoom.AotBlockInsnCounts[0x63674] = 9

EsoDoom.AotBlocks[0x63698] = function(S)
        -- 0x00063698 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0006369c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x636d8 else S.pc = 0x636a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63698] = 2

EsoDoom.AotBlocks[0x636a0] = function(S)
        -- 0x000636a0 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x000636a4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x000636a8 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x000636ac SW
        S.mem[(S.R9 + (0))] = S.R14
        -- 0x000636b0 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x000636b4 ADDI
        S.R11 = BitAnd((S.R0 + (1000)), 0xFFFFFFFF)
        -- 0x000636b8 JAL
        S.R1 = 0x636bc
        S.pc = 0x63460
        return
end
EsoDoom.AotBlockInsnCounts[0x636a0] = 7

EsoDoom.AotBlocks[0x636bc] = function(S)
        -- 0x000636bc SW
        S.mem[(S.R9 + (8))] = S.R10
        -- 0x000636c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000636c4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000636c8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000636cc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000636d0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000636d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636bc] = 7

EsoDoom.AotBlocks[0x636d8] = function(S)
        -- 0x000636d8 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x000636dc JAL
        S.R1 = 0x636e0
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x636d8] = 2

EsoDoom.AotBlocks[0x636e0] = function(S)
        -- 0x000636e0 SW
        S.mem[(S.R10 + (0))] = S.R8
        -- 0x000636e4 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000636e8 JAL
        S.pc = 0x636a0
        return
end
EsoDoom.AotBlockInsnCounts[0x636e0] = 3

EsoDoom.AotBlocks[0x636ec] = function(S)
        -- 0x000636ec ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x000636f0 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x000636f4 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x000636f8 JAL
        S.R1 = 0x636fc
        S.pc = 0x6360c
        return
end
EsoDoom.AotBlockInsnCounts[0x636ec] = 4

EsoDoom.AotBlocks[0x636fc] = function(S)
        -- 0x000636fc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063700 BEQ
        if S.R10 == S.R15 then S.pc = 0x6371c else S.pc = 0x63704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x636fc] = 2

EsoDoom.AotBlocks[0x63704] = function(S)
        -- 0x00063704 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063708 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x0006370c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 13), 0xFFFFFFFF)
        -- 0x00063710 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x1)
        -- 0x00063714 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00063718 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63704] = 6

EsoDoom.AotBlocks[0x6371c] = function(S)
        -- 0x0006371c LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00063720 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063724 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00063728 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6371c] = 4

EsoDoom.AotBlocks[0x6372c] = function(S)
        -- 0x0006372c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00063730 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00063734 JAL
        S.R1 = 0x63738
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x6372c] = 3

EsoDoom.AotBlocks[0x63738] = function(S)
        -- 0x00063738 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0006373c ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x00063740 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063744 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063748 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0006374c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63738] = 6

EsoDoom.AotBlocks[0x63750] = function(S)
        -- 0x00063750 ADDI
        S.R17 = BitAnd((S.R0 + (1025)), 0xFFFFFFFF)
        -- 0x00063754 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63758
        return
end
EsoDoom.AotBlockInsnCounts[0x63750] = 2

EsoDoom.AotBlocks[0x63758] = function(S)
        -- 0x00063758 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63760 else S.pc = 0x6375c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63758] = 1

EsoDoom.AotBlocks[0x6375c] = function(S)
        -- 0x0006375c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6375c] = 1

EsoDoom.AotBlocks[0x63760] = function(S)
        -- 0x00063760 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063764 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063768 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006376c JAL
        S.R1 = 0x63770
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x63760] = 4

EsoDoom.AotBlocks[0x63770] = function(S)
        -- 0x00063770 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063774 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063778 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006377c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063780 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063784 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063788 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006378c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63770] = 8

EsoDoom.AotBlocks[0x63790] = function(S)
        -- 0x00063790 ADDI
        S.R17 = BitAnd((S.R0 + (62)), 0xFFFFFFFF)
        -- 0x00063794 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63798
        return
end
EsoDoom.AotBlockInsnCounts[0x63790] = 2

EsoDoom.AotBlocks[0x63798] = function(S)
        -- 0x00063798 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x637a0 else S.pc = 0x6379c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63798] = 1

EsoDoom.AotBlocks[0x6379c] = function(S)
        -- 0x0006379c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6379c] = 1

EsoDoom.AotBlocks[0x637a0] = function(S)
        -- 0x000637a0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000637a4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000637a8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000637ac JAL
        S.R1 = 0x637b0
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x637a0] = 4

EsoDoom.AotBlocks[0x637b0] = function(S)
        -- 0x000637b0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000637b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000637b8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000637bc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000637c0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000637c4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000637c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000637cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637b0] = 8

EsoDoom.AotBlocks[0x637d0] = function(S)
        -- 0x000637d0 ADDI
        S.R17 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x000637d4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x637d8
        return
end
EsoDoom.AotBlockInsnCounts[0x637d0] = 2

EsoDoom.AotBlocks[0x637d8] = function(S)
        -- 0x000637d8 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x637e0 else S.pc = 0x637dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x637d8] = 1

EsoDoom.AotBlocks[0x637dc] = function(S)
        -- 0x000637dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637dc] = 1

EsoDoom.AotBlocks[0x637e0] = function(S)
        -- 0x000637e0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000637e4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000637e8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000637ec JAL
        S.R1 = 0x637f0
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x637e0] = 4

EsoDoom.AotBlocks[0x637f0] = function(S)
        -- 0x000637f0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000637f4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000637f8 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000637fc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063800 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063804 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063808 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006380c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x637f0] = 8

EsoDoom.AotBlocks[0x63810] = function(S)
        -- 0x00063810 ADDI
        S.R17 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00063814 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63818
        return
end
EsoDoom.AotBlockInsnCounts[0x63810] = 2

EsoDoom.AotBlocks[0x63818] = function(S)
        -- 0x00063818 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x63820 else S.pc = 0x6381c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63818] = 1

EsoDoom.AotBlocks[0x6381c] = function(S)
        -- 0x0006381c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6381c] = 1

EsoDoom.AotBlocks[0x63820] = function(S)
        -- 0x00063820 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063824 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063828 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0006382c JAL
        S.R1 = 0x63830
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x63820] = 4

EsoDoom.AotBlocks[0x63830] = function(S)
        -- 0x00063830 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063834 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063838 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0006383c SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00063840 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063844 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063848 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0006384c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63830] = 8

EsoDoom.AotBlocks[0x63850] = function(S)
        -- 0x00063850 ADDI
        S.R13 = BitAnd((S.R3 + (812)), 0xFFFFFFFF)
        -- 0x00063854 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00063858 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0006385c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00063860 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063864 BNE
        if S.R15 ~= S.R0 then S.pc = 0x63884 else S.pc = 0x63868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63850] = 6

EsoDoom.AotBlocks[0x63868] = function(S)
        -- 0x00063868 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006386c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00063870 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63874
        return
end
EsoDoom.AotBlockInsnCounts[0x63868] = 3

EsoDoom.AotBlocks[0x63874] = function(S)
        -- 0x00063874 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063878 BEQ
        if S.R10 == S.R15 then S.pc = 0x638b0 else S.pc = 0x6387c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63874] = 2

EsoDoom.AotBlocks[0x6387c] = function(S)
        -- 0x0006387c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00063880 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x00063884 ADD
        S.R10 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00063888 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006388c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63890
        return
end
EsoDoom.AotBlockInsnCounts[0x6387c] = 5

EsoDoom.AotBlocks[0x63884] = function(S)
        -- 0x00063884 ADD
        S.R10 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00063888 ADDI
        S.R17 = BitAnd((S.R0 + (214)), 0xFFFFFFFF)
        -- 0x0006388c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63890
        return
end
EsoDoom.AotBlockInsnCounts[0x63884] = 3

EsoDoom.AotBlocks[0x63890] = function(S)
        -- 0x00063890 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00063894 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00063898 BNE
        if S.R10 ~= S.R14 then S.pc = 0x638b0 else S.pc = 0x6389c end
        return
end
EsoDoom.AotBlockInsnCounts[0x63890] = 3

EsoDoom.AotBlocks[0x6389c] = function(S)
        -- 0x0006389c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000638a0 SW
        S.mem[(S.R13 + (0))] = S.R10
        -- 0x000638a4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000638a8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000638ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6389c] = 5

EsoDoom.AotBlocks[0x638b0] = function(S)
        -- 0x000638b0 JAL
        S.R1 = 0x638b4
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x638b0] = 1

EsoDoom.AotBlocks[0x638b4] = function(S)
        -- 0x000638b4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000638b8 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x000638bc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000638c0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000638c4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000638c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x638b4] = 6

EsoDoom.AotBlocks[0x638cc] = function(S)
        -- 0x000638cc ADDI
        S.R17 = BitAnd((S.R0 + (1026)), 0xFFFFFFFF)
        -- 0x000638d0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x638d4
        return
end
EsoDoom.AotBlockInsnCounts[0x638cc] = 2

EsoDoom.AotBlocks[0x638d4] = function(S)
        -- 0x000638d4 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x638dc else S.pc = 0x638d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x638d4] = 1

EsoDoom.AotBlocks[0x638d8] = function(S)
        -- 0x000638d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x638d8] = 1

EsoDoom.AotBlocks[0x638dc] = function(S)
        -- 0x000638dc ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000638e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000638e4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000638e8 JAL
        S.R1 = 0x638ec
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x638dc] = 4

EsoDoom.AotBlocks[0x638ec] = function(S)
        -- 0x000638ec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000638f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000638f4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000638f8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x000638fc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063900 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063904 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063908 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x638ec] = 8

EsoDoom.AotBlocks[0x6390c] = function(S)
        -- 0x0006390c ADDI
        S.R17 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00063910 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x63914
        return
end
EsoDoom.AotBlockInsnCounts[0x6390c] = 2

EsoDoom.AotBlocks[0x63914] = function(S)
        -- 0x00063914 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6391c else S.pc = 0x63918 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x63914] = 1

EsoDoom.AotBlocks[0x63918] = function(S)
        -- 0x00063918 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x63918] = 1

EsoDoom.AotBlocks[0x6391c] = function(S)
        -- 0x0006391c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00063920 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00063924 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00063928 JAL
        S.R1 = 0x6392c
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x6391c] = 4

EsoDoom.AotBlocks[0x6392c] = function(S)
        -- 0x0006392c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00063930 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00063934 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00063938 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0006393c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00063940 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00063944 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00063948 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6392c] = 8

EsoDoom.AotBlocks[0x6394c] = function(S)
        -- 0x0006394c LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x00063950 LW
        S.R14 = S.mem[(S.R11 + (8))] or 0
        -- 0x00063954 LW
        S.R15 = S.mem[(S.R11 + (16))] or 0
        -- 0x00063958 LW
        S.R7 = S.mem[(S.R11 + (20))] or 0
        -- 0x0006395c LW
        S.R5 = S.mem[(S.R11 + (24))] or 0
        -- 0x00063960 LW
        S.R31 = S.mem[(S.R11 + (28))] or 0
        -- 0x00063964 LW
        S.R30 = S.mem[(S.R11 + (32))] or 0
        -- 0x00063968 LW
        S.R29 = S.mem[(S.R11 + (48))] or 0
        -- 0x0006396c LW
        S.R28 = S.mem[(S.R11 + (64))] or 0
        -- 0x00063970 LW
        S.R6 = S.mem[(S.R11 + (56))] or 0
        -- 0x00063974 LW
        S.R16 = S.mem[(S.R11 + (72))] or 0
        -- 0x00063978 LW
        S.R17 = S.mem[(S.R11 + (76))] or 0
        -- 0x0006397c LW
        S.R12 = S.mem[(S.R11 + (88))] or 0
        -- 0x00063980 SH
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
        -- 0x00063984 SH
        do local a = S.R10 + (2)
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
        -- 0x00063988 LW
        S.R13 = S.mem[(S.R11 + (92))] or 0
        -- 0x0006398c LW
        S.R14 = S.mem[(S.R11 + (104))] or 0
        -- 0x00063990 SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00063994 LW
        S.R15 = S.mem[(S.R11 + (108))] or 0
        -- 0x00063998 SH
        do local a = S.R10 + (8)
          local v = S.R7; local m = a % 4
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
        -- 0x0006399c SH
        do local a = S.R10 + (10)
          local v = S.R5; local m = a % 4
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
        -- 0x000639a0 SH
        do local a = S.R10 + (12)
          local v = S.R31; local m = a % 4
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
        -- 0x000639a4 SH
        do local a = S.R10 + (14)
          local v = S.R30; local m = a % 4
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
        -- 0x000639a8 SW
        S.mem[(S.R10 + (16))] = S.R29
        -- 0x000639ac SW
        S.mem[(S.R10 + (76))] = S.R28
        -- 0x000639b0 SW
        S.mem[(S.R10 + (72))] = S.R6
        -- 0x000639b4 SW
        S.mem[(S.R10 + (24))] = S.R16
        -- 0x000639b8 SW
        S.mem[(S.R10 + (28))] = S.R17
        -- 0x000639bc SW
        S.mem[(S.R10 + (40))] = S.R12
        -- 0x000639c0 SW
        S.mem[(S.R10 + (44))] = S.R13
        -- 0x000639c4 SW
        S.mem[(S.R10 + (56))] = S.R14
        -- 0x000639c8 SW
        S.mem[(S.R10 + (60))] = S.R15
        -- 0x000639cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6394c] = 33

