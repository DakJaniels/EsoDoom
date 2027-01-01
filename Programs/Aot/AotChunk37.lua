-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x4b4b4] = function(S)
        -- 0x0004b4b4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004b4b8 SUB
        S.R8 = BitAnd((S.R0 - S.R8), 0xFFFFFFFF)
        -- 0x0004b4bc ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004b4c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004b4c4 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004b4c8 SW
        S.mem[(S.R2 + (32))] = S.R9
        -- 0x0004b4cc SW
        S.mem[(S.R2 + (36))] = S.R18
        -- 0x0004b4d0 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0004b4d4 JAL
        S.R1 = 0x4b4d8
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4b4] = 9

EsoDoom.AotBlocks[0x4b4d8] = function(S)
        -- 0x0004b4d8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b4dc SW
        S.mem[(S.R3 + (732))] = S.R9
        -- 0x0004b4e0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004b4e4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004b4e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004b4ec LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004b4f0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004b4f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4d8] = 8

EsoDoom.AotBlocks[0x4b4e0] = function(S)
        -- 0x0004b4e0 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004b4e4 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004b4e8 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004b4ec LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004b4f0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004b4f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4e0] = 6

EsoDoom.AotBlocks[0x4b4f8] = function(S)
        -- 0x0004b4f8 ADDI
        S.R14 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0004b4fc BEQ
        if S.R15 == S.R14 then S.pc = 0x4b544 else S.pc = 0x4b500 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4f8] = 2

EsoDoom.AotBlocks[0x4b500] = function(S)
        -- 0x0004b500 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b504 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004b508 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004b50c SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x0004b510 BEQ
        if S.R15 == S.R0 then S.pc = 0x4b48c else S.pc = 0x4b514 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b500] = 5

EsoDoom.AotBlocks[0x4b514] = function(S)
        -- 0x0004b514 JAL
        S.pc = 0x4b560
        return
end
EsoDoom.AotBlockInsnCounts[0x4b514] = 1

EsoDoom.AotBlocks[0x4b518] = function(S)
        -- 0x0004b518 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b51c SW
        S.mem[(S.R3 + (736))] = S.R14
        -- 0x0004b520 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004b524 SW
        S.mem[(S.R2 + (32))] = S.R8
        -- 0x0004b528 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b56c else S.pc = 0x4b52c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b518] = 5

EsoDoom.AotBlocks[0x4b52c] = function(S)
        -- 0x0004b52c SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004b530 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004b534 JAL
        S.R1 = 0x4b538
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b52c] = 3

EsoDoom.AotBlocks[0x4b530] = function(S)
        -- 0x0004b530 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004b534 JAL
        S.R1 = 0x4b538
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b530] = 2

EsoDoom.AotBlocks[0x4b538] = function(S)
        -- 0x0004b538 JAL
        S.pc = 0x4b430
        return
end
EsoDoom.AotBlockInsnCounts[0x4b538] = 1

EsoDoom.AotBlocks[0x4b53c] = function(S)
        -- 0x0004b53c ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b540 JAL
        S.pc = 0x4b474
        return
end
EsoDoom.AotBlockInsnCounts[0x4b53c] = 2

EsoDoom.AotBlocks[0x4b544] = function(S)
        -- 0x0004b544 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004b548 LW
        S.R15 = S.mem[(S.R3 + (736))] or 0
        -- 0x0004b54c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b550 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004b554 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004b558 SW
        S.mem[(S.R3 + (736))] = S.R15
        -- 0x0004b55c SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0004b560 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004b564 JAL
        S.R1 = 0x4b568
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b544] = 9

EsoDoom.AotBlocks[0x4b560] = function(S)
        -- 0x0004b560 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004b564 JAL
        S.R1 = 0x4b568
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b560] = 2

EsoDoom.AotBlocks[0x4b568] = function(S)
        -- 0x0004b568 JAL
        S.pc = 0x4b48c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b568] = 1

EsoDoom.AotBlocks[0x4b56c] = function(S)
        -- 0x0004b56c SW
        S.mem[(S.R2 + (36))] = S.R8
        -- 0x0004b570 JAL
        S.pc = 0x4b530
        return
end
EsoDoom.AotBlockInsnCounts[0x4b56c] = 2

EsoDoom.AotBlocks[0x4b574] = function(S)
        -- 0x0004b574 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b578 JAL
        S.pc = 0x4b474
        return
end
EsoDoom.AotBlockInsnCounts[0x4b574] = 2

EsoDoom.AotBlocks[0x4b57c] = function(S)
        -- 0x0004b57c JAL
        S.pc = 0x4b4b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b57c] = 1

EsoDoom.AotBlocks[0x4b580] = function(S)
        -- 0x0004b580 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b580] = 1

EsoDoom.AotBlocks[0x4b584] = function(S)
        -- 0x0004b584 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b588 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b58c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004b590 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004b594 ADDI
        S.R9 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004b598 ADDI
        S.R18 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0004b59c LUI
        S.R16 = 0x4cc000
        -- 0x0004b5a0 LUI
        S.R8 = 0x4cc000
        -- 0x0004b5a4 LUI
        S.R10 = 0x6a000
        -- 0x0004b5a8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b5ac ADDI
        S.R8 = BitAnd((S.R8 + (-512)), 0xFFFFFFFF)
        -- 0x0004b5b0 ADDI
        S.R16 = BitAnd((S.R16 + (-492)), 0xFFFFFFFF)
        -- 0x0004b5b4 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004b5b8 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b5bc ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b5c0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b5c4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b5c8 ADDI
        S.R10 = BitAnd((S.R10 + (1732)), 0xFFFFFFFF)
        -- 0x0004b5cc SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x0004b5d0 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x0004b5d4 SW
        S.mem[(S.R16 + (4))] = S.R0
        -- 0x0004b5d8 SW
        S.mem[(S.R16 + (8))] = S.R0
        -- 0x0004b5dc SW
        S.mem[(S.R16 + (12))] = S.R0
        -- 0x0004b5e0 SW
        S.mem[(S.R16 + (16))] = S.R0
        -- 0x0004b5e4 SW
        S.mem[(S.R16 + (20))] = S.R0
        -- 0x0004b5e8 SW
        S.mem[(S.R16 + (24))] = S.R0
        -- 0x0004b5ec SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0004b5f0 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x0004b5f4 SW
        S.mem[(S.R8 + (8))] = S.R9
        -- 0x0004b5f8 SW
        S.mem[(S.R8 + (4))] = S.R18
        -- 0x0004b5fc SW
        S.mem[(S.R8 + (12))] = S.R18
        -- 0x0004b600 JAL
        S.R1 = 0x4b604
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b584] = 32

EsoDoom.AotBlocks[0x4b604] = function(S)
        -- 0x0004b604 LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x0004b608 LW
        S.R17 = S.mem[(S.R8 + (36))] or 0
        -- 0x0004b60c LW
        S.R16 = S.mem[(S.R8 + (28))] or 0
        -- 0x0004b610 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004b614 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004b618 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x0004b61c LW
        S.R13 = S.mem[(S.R8 + (40))] or 0
        -- 0x0004b620 LW
        S.R12 = S.mem[(S.R8 + (32))] or 0
        -- 0x0004b624 LW
        S.R11 = S.mem[(S.R8 + (24))] or 0
        -- 0x0004b628 LUI
        S.R10 = 0x6a000
        -- 0x0004b62c ADDI
        S.R10 = BitAnd((S.R10 + (1824)), 0xFFFFFFFF)
        -- 0x0004b630 JAL
        S.R1 = 0x4b634
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b604] = 12

EsoDoom.AotBlocks[0x4b634] = function(S)
        -- 0x0004b634 LUI
        S.R10 = 0x6a000
        -- 0x0004b638 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b63c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b640 ADDI
        S.R10 = BitAnd((S.R10 + (1928)), 0xFFFFFFFF)
        -- 0x0004b644 JAL
        S.R1 = 0x4b648
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b634] = 5

EsoDoom.AotBlocks[0x4b648] = function(S)
        -- 0x0004b648 LUI
        S.R10 = 0x6a000
        -- 0x0004b64c ADDI
        S.R10 = BitAnd((S.R10 + (1980)), 0xFFFFFFFF)
        -- 0x0004b650 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b654 JAL
        S.R1 = 0x4b658
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b648] = 4

EsoDoom.AotBlocks[0x4b658] = function(S)
        -- 0x0004b658 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b6e0 else S.pc = 0x4b65c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b658] = 1

EsoDoom.AotBlocks[0x4b65c] = function(S)
        -- 0x0004b65c LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004b660 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004b664 LUI
        S.R13 = 0xccccd000
        -- 0x0004b668 ADDI
        S.R13 = BitAnd((S.R13 + (-819)), 0xFFFFFFFF)
        -- 0x0004b66c LUI
        S.R14 = 0x51eb8000
        -- 0x0004b670 MULHU
        S.R11 = math.floor((S.R11 * S.R13) / 0x100000000)
        -- 0x0004b674 ADDI
        S.R14 = BitAnd((S.R14 + (1311)), 0xFFFFFFFF)
        -- 0x0004b678 MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x0004b67c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x0004b680 SW
        S.mem[(S.R3 + (-1344))] = S.R11
        -- 0x0004b684 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0004b688 BLTU
        if S.R15 < S.R11 then S.pc = 0x4b6d4 else S.pc = 0x4b68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b65c] = 12

EsoDoom.AotBlocks[0x4b68c] = function(S)
        -- 0x0004b68c LUI
        S.R10 = 0x6a000
        -- 0x0004b690 ADDI
        S.R10 = BitAnd((S.R10 + (2028)), 0xFFFFFFFF)
        -- 0x0004b694 JAL
        S.R1 = 0x4b698
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b68c] = 3

EsoDoom.AotBlocks[0x4b698] = function(S)
        -- 0x0004b698 LUI
        S.R10 = 0x10000
        -- 0x0004b69c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b6a0 ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b6a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b6a8 JAL
        S.R1 = 0x4b6ac
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4b698] = 5

EsoDoom.AotBlocks[0x4b6ac] = function(S)
        -- 0x0004b6ac LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b6b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b6b4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b6b8 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b6bc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b6c0 SW
        S.mem[(S.R3 + (752))] = S.R10
        -- 0x0004b6c4 SW
        S.mem[(S.R3 + (764))] = S.R10
        -- 0x0004b6c8 SW
        S.mem[(S.R3 + (744))] = S.R14
        -- 0x0004b6cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b6d0 JAL
        S.pc = 0x4b580
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6ac] = 10

EsoDoom.AotBlocks[0x4b6d4] = function(S)
        -- 0x0004b6d4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b6d8 SW
        S.mem[(S.R3 + (-1344))] = S.R15
        -- 0x0004b6dc JAL
        S.pc = 0x4b68c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6d4] = 3

EsoDoom.AotBlocks[0x4b6e0] = function(S)
        -- 0x0004b6e0 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0004b6e4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004b6e8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0004b6ec LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004b6f0 JAL
        S.R1 = 0x4b6f4
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6e0] = 5

EsoDoom.AotBlocks[0x4b6f4] = function(S)
        -- 0x0004b6f4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b6f8 LUI
        S.R10 = 0x6a000
        -- 0x0004b6fc ADDI
        S.R10 = BitAnd((S.R10 + (1992)), 0xFFFFFFFF)
        -- 0x0004b700 SW
        S.mem[(S.R3 + (-1344))] = S.R11
        -- 0x0004b704 JAL
        S.R1 = 0x4b708
        S.pc = 0x52ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6f4] = 5

EsoDoom.AotBlocks[0x4b708] = function(S)
        -- 0x0004b708 JAL
        S.pc = 0x4b698
        return
end
EsoDoom.AotBlockInsnCounts[0x4b708] = 1

EsoDoom.AotBlocks[0x4b70c] = function(S)
        -- 0x0004b70c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b70c] = 1

EsoDoom.AotBlocks[0x4b710] = function(S)
        -- 0x0004b710 JAL
        S.pc = 0x4b410
        return
end
EsoDoom.AotBlockInsnCounts[0x4b710] = 1

EsoDoom.AotBlocks[0x4b714] = function(S)
        -- 0x0004b714 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b714] = 1

EsoDoom.AotBlocks[0x4b718] = function(S)
        -- 0x0004b718 JAL
        S.pc = 0x4b87c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b718] = 1

EsoDoom.AotBlocks[0x4b71c] = function(S)
        -- 0x0004b71c LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004b720 LUI
        S.R12 = 0x10000
        -- 0x0004b724 ADDI
        S.R12 = BitAnd((S.R12 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b728 JAL
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b71c] = 4

EsoDoom.AotBlocks[0x4b72c] = function(S)
        -- 0x0004b72c LW
        S.R14 = S.mem[(S.R3 + (740))] or 0
        -- 0x0004b730 LUI
        S.R15 = 0x6b000
        -- 0x0004b734 ADDI
        S.R15 = BitAnd((S.R15 + (1768)), 0xFFFFFFFF)
        -- 0x0004b738 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0004b73c LUI
        S.R11 = 0x4cc000
        -- 0x0004b740 ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004b744 ADDI
        S.R11 = BitAnd((S.R11 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b748 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b74c ADDI
        S.R16 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0004b750 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004b754 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004b758 SB
        do local a = S.R15 + (3)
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
        -- 0x0004b75c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b760 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b764 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b768 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b76c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b770 SB
        do local a = S.R15 + (2)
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
        -- 0x0004b774 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b778 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b77c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b780 SB
        do local a = S.R15 + (1)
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
        -- 0x0004b784 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b788 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b78c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b790 SB
        do local a = S.R15 + (0)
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
        -- 0x0004b794 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4b750 else S.pc = 0x4b798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b72c] = 27

EsoDoom.AotBlocks[0x4b750] = function(S)
        -- 0x0004b750 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004b754 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004b758 SB
        do local a = S.R15 + (3)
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
        -- 0x0004b75c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b760 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b764 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b768 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b76c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b770 SB
        do local a = S.R15 + (2)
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
        -- 0x0004b774 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b778 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b77c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b780 SB
        do local a = S.R15 + (1)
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
        -- 0x0004b784 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b788 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b78c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b790 SB
        do local a = S.R15 + (0)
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
        -- 0x0004b794 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4b750 else S.pc = 0x4b798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b750] = 18

EsoDoom.AotBlocks[0x4b798] = function(S)
        -- 0x0004b798 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b79c SW
        S.mem[(S.R3 + (756))] = S.R14
        -- 0x0004b7a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b798] = 3

EsoDoom.AotBlocks[0x4b7a4] = function(S)
        -- 0x0004b7a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b7a8 LUI
        S.R15 = 0x6b000
        -- 0x0004b7ac SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b7b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b7b4 ADDI
        S.R10 = BitAnd((S.R15 + (-2024)), 0xFFFFFFFF)
        -- 0x0004b7b8 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b7bc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004b7c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b7c4 JAL
        S.R1 = 0x4b7c8
        S.pc = 0x531b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7a4] = 9

EsoDoom.AotBlocks[0x4b7c8] = function(S)
        -- 0x0004b7c8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b7cc LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b7d0 MUL
        do local a = S.R8; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7d4 MUL
        do local a = S.R11; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7d8 MUL
        do local a = S.R12; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7dc ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0004b7e0 ADD
        S.R14 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004b7e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4b820 else S.pc = 0x4b7e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7c8] = 8

EsoDoom.AotBlocks[0x4b7e8] = function(S)
        -- 0x0004b7e8 LUI
        S.R13 = 0x80000000
        -- 0x0004b7ec ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004b7f0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b7f4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b7f8 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0004b7fc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b808 else S.pc = 0x4b800 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7e8] = 6

EsoDoom.AotBlocks[0x4b7fc] = function(S)
        -- 0x0004b7fc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b808 else S.pc = 0x4b800 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7fc] = 1

EsoDoom.AotBlocks[0x4b800] = function(S)
        -- 0x0004b800 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b804 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b808 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b80c BNE
        if S.R15 ~= S.R12 then S.pc = 0x4b7fc else S.pc = 0x4b810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b800] = 4

EsoDoom.AotBlocks[0x4b808] = function(S)
        -- 0x0004b808 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b80c BNE
        if S.R15 ~= S.R12 then S.pc = 0x4b7fc else S.pc = 0x4b810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b808] = 2

EsoDoom.AotBlocks[0x4b810] = function(S)
        -- 0x0004b810 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b814 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b818 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b81c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b810] = 4

EsoDoom.AotBlocks[0x4b820] = function(S)
        -- 0x0004b820 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b824 JAL
        S.pc = 0x4b810
        return
end
EsoDoom.AotBlockInsnCounts[0x4b820] = 2

EsoDoom.AotBlocks[0x4b828] = function(S)
        -- 0x0004b828 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b828] = 1

EsoDoom.AotBlocks[0x4b82c] = function(S)
        -- 0x0004b82c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b82c] = 1

EsoDoom.AotBlocks[0x4b830] = function(S)
        -- 0x0004b830 JAL
        S.pc = 0x4b974
        return
end
EsoDoom.AotBlockInsnCounts[0x4b830] = 1

EsoDoom.AotBlocks[0x4b834] = function(S)
        -- 0x0004b834 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b834] = 1

EsoDoom.AotBlocks[0x4b838] = function(S)
        -- 0x0004b838 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b838] = 1

EsoDoom.AotBlocks[0x4b83c] = function(S)
        -- 0x0004b83c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b83c] = 1

EsoDoom.AotBlocks[0x4b840] = function(S)
        -- 0x0004b840 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b840] = 1

EsoDoom.AotBlocks[0x4b844] = function(S)
        -- 0x0004b844 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b844] = 1

EsoDoom.AotBlocks[0x4b848] = function(S)
        -- 0x0004b848 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b848] = 1

EsoDoom.AotBlocks[0x4b84c] = function(S)
        -- 0x0004b84c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004b850 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004b854 SW
        S.mem[(S.R3 + (-612))] = S.R10
        -- 0x0004b858 SW
        S.mem[(S.R3 + (-616))] = S.R11
        -- 0x0004b85c JAL
        S.R1 = 0x4b860
        S.pc = 0x1c2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b84c] = 5

EsoDoom.AotBlocks[0x4b860] = function(S)
        -- 0x0004b860 JAL
        S.R1 = 0x4b864
        S.pc = 0x4b870
        return
end
EsoDoom.AotBlockInsnCounts[0x4b860] = 1

EsoDoom.AotBlocks[0x4b864] = function(S)
        -- 0x0004b864 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b868 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b86c JAL
        S.pc = 0x140d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b864] = 3

EsoDoom.AotBlocks[0x4b870] = function(S)
        -- 0x0004b870 ADDI
        S.R17 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004b874 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b878
        return
end
EsoDoom.AotBlockInsnCounts[0x4b870] = 2

EsoDoom.AotBlocks[0x4b878] = function(S)
        -- 0x0004b878 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b878] = 1

EsoDoom.AotBlocks[0x4b87c] = function(S)
        -- 0x0004b87c LW
        S.R15 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b880 ADDI
        S.R17 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0004b884 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b888 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b88c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b87c] = 4

EsoDoom.AotBlocks[0x4b88c] = function(S)
        -- 0x0004b88c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b88c] = 1

EsoDoom.AotBlocks[0x4b890] = function(S)
        -- 0x0004b890 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b894 ADDI
        S.R17 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x0004b898 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b89c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b8a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b890] = 4

EsoDoom.AotBlocks[0x4b8a0] = function(S)
        -- 0x0004b8a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8a0] = 1

EsoDoom.AotBlocks[0x4b8a4] = function(S)
        -- 0x0004b8a4 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b8a8 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b8ac ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b8b0 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b8b4 JAL
        S.R1 = 0x4b8b8
        S.pc = 0x5478c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8a4] = 5

EsoDoom.AotBlocks[0x4b8b8] = function(S)
        -- 0x0004b8b8 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b8bc LUI
        S.R15 = 0x10625000
        -- 0x0004b8c0 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b8c4 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x0004b8c8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0004b8cc ADDI
        S.R13 = BitAnd((S.R0 + (1000)), 0xFFFFFFFF)
        -- 0x0004b8d0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b8d4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004b8d8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b8dc MUL
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b8e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0004b8e4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004b8e8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0004b8ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8b8] = 14

EsoDoom.AotBlocks[0x4b8f0] = function(S)
        -- 0x0004b8f0 LW
        S.R15 = S.mem[(S.R3 + (768))] or 0
        -- 0x0004b8f4 LW
        S.R14 = S.mem[(S.R3 + (772))] or 0
        -- 0x0004b8f8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b930 else S.pc = 0x4b8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8f0] = 3

EsoDoom.AotBlocks[0x4b8fc] = function(S)
        -- 0x0004b8fc LUI
        S.R14 = 0x4cc000
        -- 0x0004b900 SLLI
        S.R12 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004b904 ADDI
        S.R14 = BitAnd((S.R14 + (-428)), 0xFFFFFFFF)
        -- 0x0004b908 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004b90c LHU
        do local a = S.R14 + (0); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0004b910 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b914 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004b918 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x0004b91c SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0004b920 SW
        S.mem[(S.R3 + (768))] = S.R15
        -- 0x0004b924 SB
        do local a = S.R11 + (0)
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
        -- 0x0004b928 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b92c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8fc] = 13

EsoDoom.AotBlocks[0x4b930] = function(S)
        -- 0x0004b930 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b934 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b930] = 2

EsoDoom.AotBlocks[0x4b938] = function(S)
        -- 0x0004b938 ADDI
        S.R17 = BitAnd((S.R0 + (112)), 0xFFFFFFFF)
        -- 0x0004b93c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b940
        return
end
EsoDoom.AotBlockInsnCounts[0x4b938] = 2

EsoDoom.AotBlocks[0x4b940] = function(S)
        -- 0x0004b940 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b944 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b948 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b940] = 3

EsoDoom.AotBlocks[0x4b94c] = function(S)
        -- 0x0004b94c ADDI
        S.R17 = BitAnd((S.R0 + (113)), 0xFFFFFFFF)
        -- 0x0004b950 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b954
        return
end
EsoDoom.AotBlockInsnCounts[0x4b94c] = 2

EsoDoom.AotBlocks[0x4b954] = function(S)
        -- 0x0004b954 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b958 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b95c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b954] = 3

EsoDoom.AotBlocks[0x4b960] = function(S)
        -- 0x0004b960 ADDI
        S.R17 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0004b964 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b968
        return
end
EsoDoom.AotBlockInsnCounts[0x4b960] = 2

EsoDoom.AotBlocks[0x4b968] = function(S)
        -- 0x0004b968 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b96c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b970 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b968] = 3

EsoDoom.AotBlocks[0x4b974] = function(S)
        -- 0x0004b974 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b974] = 1

EsoDoom.AotBlocks[0x4b978] = function(S)
        -- 0x0004b978 LW
        S.R7 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b97c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b980 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b984 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b988 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b98c ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b990 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b994 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b998 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b99c ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a0 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a4 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a8 ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b9ac ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b9b0 ADDI
        S.R17 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0004b9b4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b9b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b978] = 16

EsoDoom.AotBlocks[0x4b9b8] = function(S)
        -- 0x0004b9b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9b8] = 1

EsoDoom.AotBlocks[0x4b9bc] = function(S)
        -- 0x0004b9bc LW
        S.R7 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b9c0 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c4 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c8 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b9cc ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d0 ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d4 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d8 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b9dc ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b9e0 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b9e4 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b9e8 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b9ec ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b9f0 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b9f4 ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004b9f8 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9bc] = 16

EsoDoom.AotBlocks[0x4b9fc] = function(S)
        -- 0x0004b9fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9fc] = 1

EsoDoom.AotBlocks[0x4ba00] = function(S)
        -- 0x0004ba00 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004ba04 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0004ba08 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba0c LW
        S.R8 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004ba10 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba14 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ba18 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ba1c ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba20 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba24 ADDI
        S.R7 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ba28 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ba2c ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ba30 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ba34 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004ba38 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004ba3c ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004ba40 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004ba44 ADDI
        S.R31 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ba48 ADDI
        S.R17 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004ba4c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba00] = 20

EsoDoom.AotBlocks[0x4ba50] = function(S)
        -- 0x0004ba50 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ba54 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004ba58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba50] = 3

EsoDoom.AotBlocks[0x4ba5c] = function(S)
        -- 0x0004ba5c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba60 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba64 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ba68 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ba6c ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba70 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba74 ADDI
        S.R7 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ba78 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ba7c ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ba80 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ba84 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004ba88 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004ba8c ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004ba90 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004ba94 ADDI
        S.R17 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0004ba98 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4ba9c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba5c] = 16

EsoDoom.AotBlocks[0x4ba9c] = function(S)
        -- 0x0004ba9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba9c] = 1

EsoDoom.AotBlocks[0x4baa0] = function(S)
        -- 0x0004baa0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004baa4 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004baa8 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004baac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bab0 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004bab4 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bab8 ADDI
        S.R17 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x0004babc ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4bac0
        return
end
EsoDoom.AotBlockInsnCounts[0x4baa0] = 8

EsoDoom.AotBlocks[0x4bac0] = function(S)
        -- 0x0004bac0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bac0] = 1

EsoDoom.AotBlocks[0x4bac4] = function(S)
        -- 0x0004bac4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bac8 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bacc ADDI
        S.R6 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bad0 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bad4 ADDI
        S.R29 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004bad8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004badc ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004bae0 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004bae4 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004bae8 ADDI
        S.R14 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004baec ADDI
        S.R17 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x0004baf0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4baf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bac4] = 12

EsoDoom.AotBlocks[0x4baf4] = function(S)
        -- 0x0004baf4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4baf4] = 1

EsoDoom.AotBlocks[0x4baf8] = function(S)
        -- 0x0004baf8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bafc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bb00 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bb04 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb08 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004bb0c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bb10 ADDI
        S.R17 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x0004bb14 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4bb18
        return
end
EsoDoom.AotBlockInsnCounts[0x4baf8] = 8

EsoDoom.AotBlocks[0x4bb18] = function(S)
        -- 0x0004bb18 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb1c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb18] = 2

EsoDoom.AotBlocks[0x4bb20] = function(S)
        -- 0x0004bb20 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb24 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb28 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb2c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb30 JAL
        S.pc = 0x54d8c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb20] = 5

EsoDoom.AotBlocks[0x4bb34] = function(S)
        -- 0x0004bb34 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004bb38 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb3c JAL
        S.pc = 0x4e588
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb34] = 3

EsoDoom.AotBlocks[0x4bb40] = function(S)
        -- 0x0004bb40 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb44 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bb48 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bb4c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb50 JAL
        S.pc = 0x4bb54
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb40] = 5

EsoDoom.AotBlocks[0x4bb54] = function(S)
        -- 0x0004bb54 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004bb58 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004bb5c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004bb60 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bb64 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bb68 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb6c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0004bb70 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4bc38 else S.pc = 0x4bb74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb54] = 8

EsoDoom.AotBlocks[0x4bb74] = function(S)
        -- 0x0004bb74 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4bcb8 else S.pc = 0x4bb78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb74] = 1

EsoDoom.AotBlocks[0x4bb78] = function(S)
        -- 0x0004bb78 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bb7c SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bb80 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bb84 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bb88 JAL
        S.R1 = 0x4bb8c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb78] = 5

EsoDoom.AotBlocks[0x4bb8c] = function(S)
        -- 0x0004bb8c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bb94 JAL
        S.R1 = 0x4bb98
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb8c] = 3

EsoDoom.AotBlocks[0x4bb98] = function(S)
        -- 0x0004bb98 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb9c BEQ
        if S.R10 == S.R0 then S.pc = 0x4bca0 else S.pc = 0x4bba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb98] = 2

EsoDoom.AotBlocks[0x4bba0] = function(S)
        -- 0x0004bba0 LW
        S.R12 = S.mem[(S.R10 + (-4))] or 0
        -- 0x0004bba4 ADDI
        S.R13 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004bba8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004bbac ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0004bbb0 BLTU
        if S.R13 < S.R12 then S.pc = 0x4bc00 else S.pc = 0x4bbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bba0] = 5

EsoDoom.AotBlocks[0x4bbb4] = function(S)
        -- 0x0004bbb4 ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004bbb8 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bbbc BGEU
        if S.R11 >= S.R12 then S.pc = 0x4bbe0 else S.pc = 0x4bbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbb4] = 3

EsoDoom.AotBlocks[0x4bbc0] = function(S)
        -- 0x0004bbc0 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x0004bbc4 SW
        S.mem[(S.R10 + (4))] = S.R0
        -- 0x0004bbc8 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004bbcc BGEU
        if S.R14 >= S.R12 then S.pc = 0x4bc24 else S.pc = 0x4bbd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbc0] = 4

EsoDoom.AotBlocks[0x4bbd0] = function(S)
        -- 0x0004bbd0 SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x0004bbd4 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0004bbd8 ADDI
        S.R14 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004bbdc BEQ
        if S.R12 == S.R13 then S.pc = 0x4bcc4 else S.pc = 0x4bbe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbd0] = 4

EsoDoom.AotBlocks[0x4bbe0] = function(S)
        -- 0x0004bbe0 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004bbe4 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004bbe8 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004bbec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbf0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbf4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbf8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bbfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbe0] = 8

EsoDoom.AotBlocks[0x4bbec] = function(S)
        -- 0x0004bbec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbf0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbf4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbf8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bbfc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbec] = 5

EsoDoom.AotBlocks[0x4bc00] = function(S)
        -- 0x0004bc00 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bc04 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004bc08 JAL
        S.R1 = 0x4bc0c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc00] = 3

EsoDoom.AotBlocks[0x4bc0c] = function(S)
        -- 0x0004bc0c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004bc10 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bc14 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bc18 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bc1c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bc20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc0c] = 6

EsoDoom.AotBlocks[0x4bc24] = function(S)
        -- 0x0004bc24 ADDI
        S.R14 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x0004bc28 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004bc2c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004bc30 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004bc34 JAL
        S.pc = 0x4bbec
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc24] = 5

EsoDoom.AotBlocks[0x4bc38] = function(S)
        -- 0x0004bc38 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4bcd4 else S.pc = 0x4bc3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc38] = 1

EsoDoom.AotBlocks[0x4bc3c] = function(S)
        -- 0x0004bc3c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bc40 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bc44 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bc48 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bc4c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bc50 SH
        do local a = S.R2 + (12)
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
        -- 0x0004bc54 SH
        do local a = S.R2 + (14)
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
        -- 0x0004bc58 JAL
        S.R1 = 0x4bc5c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc3c] = 8

EsoDoom.AotBlocks[0x4bc40] = function(S)
        -- 0x0004bc40 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bc44 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bc48 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bc4c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bc50 SH
        do local a = S.R2 + (12)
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
        -- 0x0004bc54 SH
        do local a = S.R2 + (14)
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
        -- 0x0004bc58 JAL
        S.R1 = 0x4bc5c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc40] = 7

EsoDoom.AotBlocks[0x4bc5c] = function(S)
        -- 0x0004bc5c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004bc60 LHU
        do local a = S.R2 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R11 = h end
        -- 0x0004bc64 LHU
        do local a = S.R2 + (14); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0004bc68 JAL
        S.R1 = 0x4bc6c
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc5c] = 4

EsoDoom.AotBlocks[0x4bc6c] = function(S)
        -- 0x0004bc6c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004bc70 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004bc74 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004bc78 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bc7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4bcd4 else S.pc = 0x4bc80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc6c] = 5

EsoDoom.AotBlocks[0x4bc80] = function(S)
        -- 0x0004bc80 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bc84 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004bc88 SLLI
        S.R11 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0004bc8c OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004bc90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bc94 JAL
        S.R1 = 0x4bc98
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc80] = 6

EsoDoom.AotBlocks[0x4bc98] = function(S)
        -- 0x0004bc98 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bc9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4bba0 else S.pc = 0x4bca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc98] = 2

EsoDoom.AotBlocks[0x4bca0] = function(S)
        -- 0x0004bca0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bca4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bca8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bcac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bcb0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bcb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bca0] = 6

EsoDoom.AotBlocks[0x4bca4] = function(S)
        -- 0x0004bca4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bca8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bcac ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bcb0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bcb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bca4] = 5

EsoDoom.AotBlocks[0x4bcb8] = function(S)
        -- 0x0004bcb8 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bcbc ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bcc0 JAL
        S.pc = 0x4bc40
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcb8] = 3

EsoDoom.AotBlocks[0x4bcc4] = function(S)
        -- 0x0004bcc4 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x0004bcc8 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x0004bccc ADDI
        S.R14 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004bcd0 JAL
        S.pc = 0x4bbe0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcc4] = 4

EsoDoom.AotBlocks[0x4bcd4] = function(S)
        -- 0x0004bcd4 JAL
        S.R1 = 0x4bcd8
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcd4] = 1

EsoDoom.AotBlocks[0x4bcd8] = function(S)
        -- 0x0004bcd8 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004bcdc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004bce0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bce4 JAL
        S.pc = 0x4bca4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcd8] = 4

EsoDoom.AotBlocks[0x4bce8] = function(S)
        -- 0x0004bce8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bcec LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bcf0 JAL
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x4bce8] = 3

EsoDoom.AotBlocks[0x4bcf4] = function(S)
        -- 0x0004bcf4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bcf8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bcfc JAL
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcf4] = 3

EsoDoom.AotBlocks[0x4bd00] = function(S)
        -- 0x0004bd00 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0004bd04 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0004bd08 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0004bd0c ADDI
        S.R15 = BitAnd((S.R11 + (11)), 0xFFFFFFFF)
        -- 0x0004bd10 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004bd14 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bd18 BLTU
        if S.R14 < S.R15 then S.pc = 0x4bdb4 else S.pc = 0x4bd1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd00] = 7

EsoDoom.AotBlocks[0x4bd1c] = function(S)
        -- 0x0004bd1c ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004bd20 BLTU
        if S.R13 < S.R11 then S.pc = 0x4bd98 else S.pc = 0x4bd24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd1c] = 2

EsoDoom.AotBlocks[0x4bd24] = function(S)
        -- 0x0004bd24 JAL
        S.R1 = 0x4bd28
        S.pc = 0x4c588
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd24] = 1

EsoDoom.AotBlocks[0x4bd28] = function(S)
        -- 0x0004bd28 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004bd2c ADDI
        S.R14 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0004bd30 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004bd34 AUIPC
        S.R16 = 0x490d34
        -- 0x0004bd38 ADDI
        S.R16 = BitAnd((S.R16 + (152)), 0xFFFFFFFF)
        -- 0x0004bd3c ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004bd40 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bd44 ADDI
        S.R12 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x0004bd48 BEQ
        if S.R15 == S.R12 then S.pc = 0x4c1a8 else S.pc = 0x4bd4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd28] = 9

EsoDoom.AotBlocks[0x4bd34] = function(S)
        -- 0x0004bd34 AUIPC
        S.R16 = 0x490d34
        -- 0x0004bd38 ADDI
        S.R16 = BitAnd((S.R16 + (152)), 0xFFFFFFFF)
        -- 0x0004bd3c ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004bd40 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bd44 ADDI
        S.R12 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x0004bd48 BEQ
        if S.R15 == S.R12 then S.pc = 0x4c1a8 else S.pc = 0x4bd4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd34] = 6

EsoDoom.AotBlocks[0x4bd4c] = function(S)
        -- 0x0004bd4c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bd50 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004bd54 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004bd58 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bd5c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004bd60 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bd64 SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x0004bd68 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004bd6c SW
        S.mem[(S.R12 + (8))] = S.R11
        -- 0x0004bd70 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004bd74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bd78 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004bd7c JAL
        S.R1 = 0x4bd80
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd4c] = 13

EsoDoom.AotBlocks[0x4bd80] = function(S)
        -- 0x0004bd80 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bd84 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bd88 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bd8c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004bd90 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bd94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd80] = 6

EsoDoom.AotBlocks[0x4bd98] = function(S)
        -- 0x0004bd98 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004bd9c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004bda0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bda4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bda8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bdac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bdb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd98] = 7

EsoDoom.AotBlocks[0x4bda0] = function(S)
        -- 0x0004bda0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bda4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bda8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bdac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bdb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bda0] = 5

EsoDoom.AotBlocks[0x4bda4] = function(S)
        -- 0x0004bda4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bda8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bdac ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bdb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bda4] = 4

EsoDoom.AotBlocks[0x4bdb4] = function(S)
        -- 0x0004bdb4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0004bdb8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4bd98 else S.pc = 0x4bdbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdb4] = 2

EsoDoom.AotBlocks[0x4bdbc] = function(S)
        -- 0x0004bdbc BLTU
        if S.R13 < S.R11 then S.pc = 0x4bd98 else S.pc = 0x4bdc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdbc] = 1

EsoDoom.AotBlocks[0x4bdc0] = function(S)
        -- 0x0004bdc0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004bdc4 JAL
        S.R1 = 0x4bdc8
        S.pc = 0x4c588
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdc0] = 2

EsoDoom.AotBlocks[0x4bdc8] = function(S)
        -- 0x0004bdc8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bdcc ADDI
        S.R15 = BitAnd((S.R0 + (503)), 0xFFFFFFFF)
        -- 0x0004bdd0 BGEU
        if S.R15 >= S.R13 then S.pc = 0x4c2a4 else S.pc = 0x4bdd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdc8] = 3

EsoDoom.AotBlocks[0x4bdd4] = function(S)
        -- 0x0004bdd4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 9), 0xFFFFFFFF)
        -- 0x0004bdd8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4bf54 else S.pc = 0x4bddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdd4] = 2

EsoDoom.AotBlocks[0x4bddc] = function(S)
        -- 0x0004bddc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004bde0 BLTU
        if S.R14 < S.R15 then S.pc = 0x4c218 else S.pc = 0x4bde4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bddc] = 2

EsoDoom.AotBlocks[0x4bde4] = function(S)
        -- 0x0004bde4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 6), 0xFFFFFFFF)
        -- 0x0004bde8 ADDI
        S.R17 = BitAnd((S.R15 + (57)), 0xFFFFFFFF)
        -- 0x0004bdec ADDI
        S.R28 = BitAnd((S.R15 + (56)), 0xFFFFFFFF)
        -- 0x0004bdf0 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bdf4 AUIPC
        S.R16 = 0x490df4
        -- 0x0004bdf8 ADDI
        S.R16 = BitAnd((S.R16 + (-40)), 0xFFFFFFFF)
        -- 0x0004bdfc ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004be00 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004be04 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004be08 BEQ
        if S.R10 == S.R15 then S.pc = 0x4be38 else S.pc = 0x4be0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bde4] = 10

EsoDoom.AotBlocks[0x4bdf4] = function(S)
        -- 0x0004bdf4 AUIPC
        S.R16 = 0x490df4
        -- 0x0004bdf8 ADDI
        S.R16 = BitAnd((S.R16 + (-40)), 0xFFFFFFFF)
        -- 0x0004bdfc ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004be00 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004be04 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004be08 BEQ
        if S.R10 == S.R15 then S.pc = 0x4be38 else S.pc = 0x4be0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdf4] = 6

EsoDoom.AotBlocks[0x4be0c] = function(S)
        -- 0x0004be0c ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004be10 JAL
        S.pc = 0x4be24
        return
end
EsoDoom.AotBlockInsnCounts[0x4be0c] = 2

EsoDoom.AotBlocks[0x4be14] = function(S)
        -- 0x0004be14 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004be18 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c168 else S.pc = 0x4be1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be14] = 2

EsoDoom.AotBlocks[0x4be1c] = function(S)
        -- 0x0004be1c BEQ
        if S.R10 == S.R11 then S.pc = 0x4be38 else S.pc = 0x4be20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be1c] = 1

EsoDoom.AotBlocks[0x4be20] = function(S)
        -- 0x0004be20 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004be24 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be28 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004be2c SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004be30 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4be14 else S.pc = 0x4be34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be20] = 5

EsoDoom.AotBlocks[0x4be24] = function(S)
        -- 0x0004be24 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be28 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004be2c SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004be30 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4be14 else S.pc = 0x4be34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be24] = 4

EsoDoom.AotBlocks[0x4be34] = function(S)
        -- 0x0004be34 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004be38 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0004be3c AUIPC
        S.R29 = 0x490e3c
        -- 0x0004be40 ADDI
        S.R29 = BitAnd((S.R29 + (-104)), 0xFFFFFFFF)
        -- 0x0004be44 BEQ
        if S.R15 == S.R29 then S.pc = 0x4c124 else S.pc = 0x4be48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be34] = 5

EsoDoom.AotBlocks[0x4be38] = function(S)
        -- 0x0004be38 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0004be3c AUIPC
        S.R29 = 0x490e3c
        -- 0x0004be40 ADDI
        S.R29 = BitAnd((S.R29 + (-104)), 0xFFFFFFFF)
        -- 0x0004be44 BEQ
        if S.R15 == S.R29 then S.pc = 0x4c124 else S.pc = 0x4be48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be38] = 4

EsoDoom.AotBlocks[0x4be48] = function(S)
        -- 0x0004be48 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be4c ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004be50 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004be54 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004be58 BLT
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c2d8 else S.pc = 0x4be5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be48] = 5

EsoDoom.AotBlocks[0x4be5c] = function(S)
        -- 0x0004be5c SW
        S.mem[(S.R16 + (20))] = S.R29
        -- 0x0004be60 SW
        S.mem[(S.R16 + (16))] = S.R29
        -- 0x0004be64 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c2b0 else S.pc = 0x4be68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be5c] = 3

EsoDoom.AotBlocks[0x4be68] = function(S)
        -- 0x0004be68 ADDI
        S.R12 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x0004be6c LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004be70 BLTU
        if S.R12 < S.R14 then S.pc = 0x4c1b8 else S.pc = 0x4be74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be68] = 3

EsoDoom.AotBlocks[0x4be74] = function(S)
        -- 0x0004be74 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0xfffffff8)
        -- 0x0004be78 ADDI
        S.R12 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x0004be7c ADD
        S.R12 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x0004be80 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004be84 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0004be88 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004be8c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0004be90 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0004be94 ADDI
        S.R14 = BitAnd((S.R12 + (-8)), 0xFFFFFFFF)
        -- 0x0004be98 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x0004be9c SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004bea0 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004bea4 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0004bea8 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0004beac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0004beb0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004beb4 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004beb8 BLTU
        if S.R6 < S.R10 then S.pc = 0x4bf64 else S.pc = 0x4bebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be74] = 18

EsoDoom.AotBlocks[0x4beac] = function(S)
        -- 0x0004beac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0004beb0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004beb4 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004beb8 BLTU
        if S.R6 < S.R10 then S.pc = 0x4bf64 else S.pc = 0x4bebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4beac] = 4

EsoDoom.AotBlocks[0x4bebc] = function(S)
        -- 0x0004bebc AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004bec0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4bee8 else S.pc = 0x4bec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bebc] = 2

EsoDoom.AotBlocks[0x4bec4] = function(S)
        -- 0x0004bec4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004bec8 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0xfffffffc)
        -- 0x0004becc AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004bed0 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x0004bed4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4bee8 else S.pc = 0x4bed8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bec4] = 5

EsoDoom.AotBlocks[0x4bed8] = function(S)
        -- 0x0004bed8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004bedc AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004bee0 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x0004bee4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4bed8 else S.pc = 0x4bee8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bed8] = 4

EsoDoom.AotBlocks[0x4bee8] = function(S)
        -- 0x0004bee8 ADDI
        S.R28 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004beec SLLI
        S.R30 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bef0 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0004bef4 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004bef8 LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004befc ADDI
        S.R31 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004bf00 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c23c else S.pc = 0x4bf04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bee8] = 7

EsoDoom.AotBlocks[0x4beec] = function(S)
        -- 0x0004beec SLLI
        S.R30 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bef0 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0004bef4 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004bef8 LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004befc ADDI
        S.R31 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004bf00 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c23c else S.pc = 0x4bf04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4beec] = 6

EsoDoom.AotBlocks[0x4bf00] = function(S)
        -- 0x0004bf00 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c23c else S.pc = 0x4bf04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf00] = 1

EsoDoom.AotBlocks[0x4bf04] = function(S)
        -- 0x0004bf04 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bf08 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004bf0c LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004bf10 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004bf14 SUB
        S.R11 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0004bf18 BLT
        do local a = S.R28; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c254 else S.pc = 0x4bf1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf04] = 6

EsoDoom.AotBlocks[0x4bf1c] = function(S)
        -- 0x0004bf1c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4bf00 else S.pc = 0x4bf20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf1c] = 1

EsoDoom.AotBlocks[0x4bf20] = function(S)
        -- 0x0004bf20 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004bf24 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004bf28 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004bf2c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bf30 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004bf34 SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x0004bf38 SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0004bf3c SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x0004bf40 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004bf44 JAL
        S.R1 = 0x4bf48
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf20] = 10

EsoDoom.AotBlocks[0x4bf48] = function(S)
        -- 0x0004bf48 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bf4c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004bf50 JAL
        S.pc = 0x4bda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf48] = 3

EsoDoom.AotBlocks[0x4bf54] = function(S)
        -- 0x0004bf54 ADDI
        S.R10 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0004bf58 ADDI
        S.R17 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004bf5c ADDI
        S.R28 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0004bf60 JAL
        S.pc = 0x4bdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf54] = 4

EsoDoom.AotBlocks[0x4bf64] = function(S)
        -- 0x0004bf64 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004bf68 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bf6c ANDI
        S.R6 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bf70 SUB
        S.R12 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x0004bf74 BLTU
        if S.R6 < S.R13 then S.pc = 0x4bf80 else S.pc = 0x4bf78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf64] = 5

EsoDoom.AotBlocks[0x4bf78] = function(S)
        -- 0x0004bf78 SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (16)) and 1 or 0 end
        -- 0x0004bf7c BEQ
        if S.R14 == S.R0 then S.pc = 0x4c12c else S.pc = 0x4bf80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf78] = 2

EsoDoom.AotBlocks[0x4bf80] = function(S)
        -- 0x0004bf80 LW
        S.R11 = S.mem[(S.R3 + (784))] or 0
        -- 0x0004bf84 LW
        S.R12 = S.mem[(S.R3 + (-1340))] or 0
        -- 0x0004bf88 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bf8c ADD
        S.R11 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004bf90 BEQ
        if S.R12 == S.R14 then S.pc = 0x4c3c0 else S.pc = 0x4bf94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf80] = 5

EsoDoom.AotBlocks[0x4bf94] = function(S)
        -- 0x0004bf94 LUI
        S.R14 = 0x1000
        -- 0x0004bf98 ADDI
        S.R14 = BitAnd((S.R14 + (15)), 0xFFFFFFFF)
        -- 0x0004bf9c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0004bfa0 LUI
        S.R14 = 0xfffff000
        -- 0x0004bfa4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x0004bfa8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bfac SW
        S.mem[(S.R2 + (28))] = S.R16
        -- 0x0004bfb0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004bfb4 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0004bfb8 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0004bfbc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bfc0 JAL
        S.R1 = 0x4bfc4
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf94] = 12

EsoDoom.AotBlocks[0x4bfa8] = function(S)
        -- 0x0004bfa8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bfac SW
        S.mem[(S.R2 + (28))] = S.R16
        -- 0x0004bfb0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004bfb4 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0004bfb8 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0004bfbc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bfc0 JAL
        S.R1 = 0x4bfc4
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfa8] = 7

EsoDoom.AotBlocks[0x4bfc4] = function(S)
        -- 0x0004bfc4 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bfc8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bfcc LW
        S.R6 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004bfd0 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004bfd4 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bfd8 LW
        S.R16 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bfdc ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bfe0 ADDI
        S.R30 = BitAnd((S.R3 + (-1340)), 0xFFFFFFFF)
        -- 0x0004bfe4 BEQ
        if S.R10 == S.R14 then S.pc = 0x4c334 else S.pc = 0x4bfe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfc4] = 9

EsoDoom.AotBlocks[0x4bfe8] = function(S)
        -- 0x0004bfe8 ADD
        S.R14 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004bfec BLTU
        if S.R10 < S.R14 then S.pc = 0x4c330 else S.pc = 0x4bff0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfe8] = 2

EsoDoom.AotBlocks[0x4bff0] = function(S)
        -- 0x0004bff0 AUIPC
        S.R29 = 0x4cbff0
        -- 0x0004bff4 ADDI
        S.R29 = BitAnd((S.R29 + (-380)), 0xFFFFFFFF)
        -- 0x0004bff8 LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004bffc ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004c000 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c004 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c49c else S.pc = 0x4c008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bff0] = 6

EsoDoom.AotBlocks[0x4c000] = function(S)
        -- 0x0004c000 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c004 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c49c else S.pc = 0x4c008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c000] = 2

EsoDoom.AotBlocks[0x4c008] = function(S)
        -- 0x0004c008 LW
        S.R17 = S.mem[(S.R30 + (0))] or 0
        -- 0x0004c00c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004c010 BEQ
        if S.R17 == S.R10 then S.pc = 0x4c4b8 else S.pc = 0x4c014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c008] = 3

EsoDoom.AotBlocks[0x4c014] = function(S)
        -- 0x0004c014 SUB
        S.R14 = BitAnd((S.R28 - S.R14), 0xFFFFFFFF)
        -- 0x0004c018 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004c01c SW
        S.mem[(S.R29 + (0))] = S.R14
        -- 0x0004c020 ANDI
        S.R30 = EsoDoom.BitAnd(S.R28, 0x7)
        -- 0x0004c024 BEQ
        if S.R30 == S.R0 then S.pc = 0x4c3e0 else S.pc = 0x4c028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c014] = 5

EsoDoom.AotBlocks[0x4c020] = function(S)
        -- 0x0004c020 ANDI
        S.R30 = EsoDoom.BitAnd(S.R28, 0x7)
        -- 0x0004c024 BEQ
        if S.R30 == S.R0 then S.pc = 0x4c3e0 else S.pc = 0x4c028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c020] = 2

EsoDoom.AotBlocks[0x4c028] = function(S)
        -- 0x0004c028 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffff8)
        -- 0x0004c02c LUI
        S.R17 = 0x1000
        -- 0x0004c030 ADDI
        S.R28 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c034 ADDI
        S.R17 = BitAnd((S.R17 + (8)), 0xFFFFFFFF)
        -- 0x0004c038 ADD
        S.R12 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x0004c03c SUB
        S.R11 = BitAnd((S.R17 - S.R30), 0xFFFFFFFF)
        -- 0x0004c040 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0004c044 SLLI
        S.R11 = BitAnd((S.R11 * 1048576), 0xFFFFFFFF)
        -- 0x0004c048 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 20), 0xFFFFFFFF)
        -- 0x0004c04c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c050 SW
        S.mem[(S.R2 + (44))] = S.R29
        -- 0x0004c054 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x0004c058 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0004c05c SW
        S.mem[(S.R2 + (32))] = S.R13
        -- 0x0004c060 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004c064 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x0004c068 SW
        S.mem[(S.R2 + (20))] = S.R30
        -- 0x0004c06c SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x0004c070 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004c074 JAL
        S.R1 = 0x4c078
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x4c028] = 20

EsoDoom.AotBlocks[0x4c078] = function(S)
        -- 0x0004c078 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c07c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004c080 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c084 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c088 LW
        S.R30 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c08c LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c090 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c094 LW
        S.R13 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004c098 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004c09c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004c0a0 LW
        S.R29 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004c0a4 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c504 else S.pc = 0x4c0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c078] = 12

EsoDoom.AotBlocks[0x4c0a8] = function(S)
        -- 0x0004c0a8 LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c0ac SUB
        S.R14 = BitAnd((S.R14 - S.R28), 0xFFFFFFFF)
        -- 0x0004c0b0 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004c0b4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c0b8 SW
        S.mem[(S.R16 + (8))] = S.R28
        -- 0x0004c0bc ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004c0c0 SW
        S.mem[(S.R28 + (4))] = S.R14
        -- 0x0004c0c4 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c0c8 BEQ
        if S.R15 == S.R16 then S.pc = 0x4c104 else S.pc = 0x4c0cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0a8] = 9

EsoDoom.AotBlocks[0x4c0cc] = function(S)
        -- 0x0004c0cc ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c0d0 BGEU
        if S.R10 >= S.R6 then S.pc = 0x4c4c0 else S.pc = 0x4c0d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0cc] = 2

EsoDoom.AotBlocks[0x4c0d4] = function(S)
        -- 0x0004c0d4 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004c0d8 ADDI
        S.R14 = BitAnd((S.R6 + (-12)), 0xFFFFFFFF)
        -- 0x0004c0dc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffff8)
        -- 0x0004c0e0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x0004c0e4 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004c0e8 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0004c0ec ADDI
        S.R17 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004c0f0 ADD
        S.R11 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c0f4 SW
        S.mem[(S.R11 + (4))] = S.R17
        -- 0x0004c0f8 SW
        S.mem[(S.R11 + (8))] = S.R17
        -- 0x0004c0fc BLTU
        if S.R10 < S.R14 then S.pc = 0x4c514 else S.pc = 0x4c100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0d4] = 11

EsoDoom.AotBlocks[0x4c100] = function(S)
        -- 0x0004c100 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c104 LW
        S.R15 = S.mem[(S.R3 + (780))] or 0
        -- 0x0004c108 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c110 else S.pc = 0x4c10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c100] = 3

EsoDoom.AotBlocks[0x4c104] = function(S)
        -- 0x0004c104 LW
        S.R15 = S.mem[(S.R3 + (780))] or 0
        -- 0x0004c108 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c110 else S.pc = 0x4c10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c104] = 2

EsoDoom.AotBlocks[0x4c10c] = function(S)
        -- 0x0004c10c SW
        S.mem[(S.R3 + (780))] = S.R12
        -- 0x0004c110 LW
        S.R15 = S.mem[(S.R3 + (776))] or 0
        -- 0x0004c114 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c11c else S.pc = 0x4c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c10c] = 3

EsoDoom.AotBlocks[0x4c110] = function(S)
        -- 0x0004c110 LW
        S.R15 = S.mem[(S.R3 + (776))] or 0
        -- 0x0004c114 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c11c else S.pc = 0x4c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c110] = 2

EsoDoom.AotBlocks[0x4c118] = function(S)
        -- 0x0004c118 SW
        S.mem[(S.R3 + (776))] = S.R12
        -- 0x0004c11c ADDI
        S.R15 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c120 JAL
        S.pc = 0x4c33c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c118] = 3

EsoDoom.AotBlocks[0x4c11c] = function(S)
        -- 0x0004c11c ADDI
        S.R15 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c120 JAL
        S.pc = 0x4c33c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c11c] = 2

EsoDoom.AotBlocks[0x4c124] = function(S)
        -- 0x0004c124 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c128 JAL
        S.pc = 0x4beac
        return
end
EsoDoom.AotBlockInsnCounts[0x4c124] = 2

EsoDoom.AotBlocks[0x4c12c] = function(S)
        -- 0x0004c12c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c130 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0004c134 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c138 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x1), 0xFFFFFFFF)
        -- 0x0004c13c SW
        S.mem[(S.R16 + (8))] = S.R13
        -- 0x0004c140 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c144 SW
        S.mem[(S.R13 + (4))] = S.R12
        -- 0x0004c148 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c14c JAL
        S.R1 = 0x4c150
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c12c] = 9

EsoDoom.AotBlocks[0x4c150] = function(S)
        -- 0x0004c150 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c154 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004c158 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004c15c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c160 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004c164 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c150] = 6

EsoDoom.AotBlocks[0x4c168] = function(S)
        -- 0x0004c168 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004c16c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c170 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c174 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0004c178 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c17c ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c180 SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x0004c184 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c188 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c18c JAL
        S.R1 = 0x4c190
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c168] = 10

EsoDoom.AotBlocks[0x4c190] = function(S)
        -- 0x0004c190 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c194 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004c198 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004c19c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c1a0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004c1a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c190] = 6

EsoDoom.AotBlocks[0x4c1a8] = function(S)
        -- 0x0004c1a8 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004c1ac ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0004c1b0 BEQ
        if S.R14 == S.R15 then S.pc = 0x4be38 else S.pc = 0x4c1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1a8] = 3

EsoDoom.AotBlocks[0x4c1b4] = function(S)
        -- 0x0004c1b4 JAL
        S.pc = 0x4bd4c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1b4] = 1

EsoDoom.AotBlocks[0x4c1b8] = function(S)
        -- 0x0004c1b8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 9), 0xFFFFFFFF)
        -- 0x0004c1bc ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004c1c0 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c31c else S.pc = 0x4c1c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1b8] = 3

EsoDoom.AotBlocks[0x4c1c4] = function(S)
        -- 0x0004c1c4 ADDI
        S.R11 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0004c1c8 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c44c else S.pc = 0x4c1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1c4] = 2

EsoDoom.AotBlocks[0x4c1cc] = function(S)
        -- 0x0004c1cc ADDI
        S.R10 = BitAnd((S.R12 + (92)), 0xFFFFFFFF)
        -- 0x0004c1d0 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c1d4 ADDI
        S.R11 = BitAnd((S.R12 + (91)), 0xFFFFFFFF)
        -- 0x0004c1d8 ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004c1dc LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004c1e0 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c1e4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4c1f4 else S.pc = 0x4c1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1cc] = 7

EsoDoom.AotBlocks[0x4c1d8] = function(S)
        -- 0x0004c1d8 ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004c1dc LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004c1e0 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c1e4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4c1f4 else S.pc = 0x4c1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1d8] = 4

EsoDoom.AotBlocks[0x4c1e8] = function(S)
        -- 0x0004c1e8 JAL
        S.pc = 0x4c3c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1e8] = 1

EsoDoom.AotBlocks[0x4c1ec] = function(S)
        -- 0x0004c1ec LW
        S.R12 = S.mem[(S.R12 + (8))] or 0
        -- 0x0004c1f0 BEQ
        if S.R10 == S.R12 then S.pc = 0x4c200 else S.pc = 0x4c1f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1ec] = 2

EsoDoom.AotBlocks[0x4c1f4] = function(S)
        -- 0x0004c1f4 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c1f8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffc)
        -- 0x0004c1fc BLTU
        if S.R14 < S.R11 then S.pc = 0x4c1ec else S.pc = 0x4c200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1f4] = 3

EsoDoom.AotBlocks[0x4c200] = function(S)
        -- 0x0004c200 LW
        S.R10 = S.mem[(S.R12 + (12))] or 0
        -- 0x0004c204 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0004c208 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0004c20c SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0004c210 SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x0004c214 JAL
        S.pc = 0x4beac
        return
end
EsoDoom.AotBlockInsnCounts[0x4c200] = 6

EsoDoom.AotBlocks[0x4c204] = function(S)
        -- 0x0004c204 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0004c208 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0004c20c SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0004c210 SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x0004c214 JAL
        S.pc = 0x4beac
        return
end
EsoDoom.AotBlockInsnCounts[0x4c204] = 5

EsoDoom.AotBlocks[0x4c218] = function(S)
        -- 0x0004c218 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0004c21c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4c35c else S.pc = 0x4c220 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c218] = 2

EsoDoom.AotBlocks[0x4c220] = function(S)
        -- 0x0004c220 ADDI
        S.R14 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0004c224 BLTU
        if S.R14 < S.R15 then S.pc = 0x4c468 else S.pc = 0x4c228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c220] = 2

EsoDoom.AotBlocks[0x4c228] = function(S)
        -- 0x0004c228 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0004c22c ADDI
        S.R17 = BitAnd((S.R15 + (111)), 0xFFFFFFFF)
        -- 0x0004c230 ADDI
        S.R28 = BitAnd((S.R15 + (110)), 0xFFFFFFFF)
        -- 0x0004c234 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c238 JAL
        S.pc = 0x4bdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c228] = 5

EsoDoom.AotBlocks[0x4c23c] = function(S)
        -- 0x0004c23c ADDI
        S.R31 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004c240 ANDI
        S.R15 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004c244 ADDI
        S.R6 = BitAnd((S.R6 + (8)), 0xFFFFFFFF)
        -- 0x0004c248 BEQ
        if S.R15 == S.R0 then S.pc = 0x4c378 else S.pc = 0x4c24c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c23c] = 4

EsoDoom.AotBlocks[0x4c24c] = function(S)
        -- 0x0004c24c LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c250 JAL
        S.pc = 0x4bf00
        return
end
EsoDoom.AotBlockInsnCounts[0x4c24c] = 2

EsoDoom.AotBlocks[0x4c254] = function(S)
        -- 0x0004c254 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004c258 ORI
        S.R17 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c25c SW
        S.mem[(S.R15 + (4))] = S.R17
        -- 0x0004c260 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0004c264 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0004c268 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c26c SW
        S.mem[(S.R16 + (20))] = S.R13
        -- 0x0004c270 SW
        S.mem[(S.R16 + (16))] = S.R13
        -- 0x0004c274 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x0004c278 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004c27c SW
        S.mem[(S.R13 + (12))] = S.R29
        -- 0x0004c280 SW
        S.mem[(S.R13 + (8))] = S.R29
        -- 0x0004c284 SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x0004c288 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c28c SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0004c290 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c294 JAL
        S.R1 = 0x4c298
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c254] = 17

EsoDoom.AotBlocks[0x4c298] = function(S)
        -- 0x0004c298 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c29c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c2a0 JAL
        S.pc = 0x4bda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c298] = 3

EsoDoom.AotBlocks[0x4c2a4] = function(S)
        -- 0x0004c2a4 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x0004c2a8 ADDI
        S.R14 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0004c2ac JAL
        S.pc = 0x4bd34
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2a4] = 3

EsoDoom.AotBlocks[0x4c2b0] = function(S)
        -- 0x0004c2b0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c2b4 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c2b8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c2bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c2c0 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c2c4 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c2c8 JAL
        S.R1 = 0x4c2cc
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2b0] = 7

EsoDoom.AotBlocks[0x4c2cc] = function(S)
        -- 0x0004c2cc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c2d0 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c2d4 JAL
        S.pc = 0x4bda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2cc] = 3

EsoDoom.AotBlocks[0x4c2d8] = function(S)
        -- 0x0004c2d8 ORI
        S.R11 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c2dc SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0004c2e0 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c2e4 SW
        S.mem[(S.R16 + (20))] = S.R13
        -- 0x0004c2e8 SW
        S.mem[(S.R16 + (16))] = S.R13
        -- 0x0004c2ec ORI
        S.R11 = BitAnd(EsoDoom.BitOr(S.R12, 0x1), 0xFFFFFFFF)
        -- 0x0004c2f0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c2f4 SW
        S.mem[(S.R13 + (12))] = S.R29
        -- 0x0004c2f8 SW
        S.mem[(S.R13 + (8))] = S.R29
        -- 0x0004c2fc SW
        S.mem[(S.R13 + (4))] = S.R11
        -- 0x0004c300 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c304 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c308 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c30c JAL
        S.R1 = 0x4c310
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2d8] = 14

EsoDoom.AotBlocks[0x4c310] = function(S)
        -- 0x0004c310 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c314 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c318 JAL
        S.pc = 0x4bda4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c310] = 3

EsoDoom.AotBlocks[0x4c31c] = function(S)
        -- 0x0004c31c SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0004c320 ADDI
        S.R10 = BitAnd((S.R12 + (57)), 0xFFFFFFFF)
        -- 0x0004c324 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c328 ADDI
        S.R11 = BitAnd((S.R12 + (56)), 0xFFFFFFFF)
        -- 0x0004c32c JAL
        S.pc = 0x4c1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c31c] = 5

EsoDoom.AotBlocks[0x4c330] = function(S)
        -- 0x0004c330 BEQ
        if S.R15 == S.R16 then S.pc = 0x4c484 else S.pc = 0x4c334 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c330] = 1

EsoDoom.AotBlocks[0x4c334] = function(S)
        -- 0x0004c334 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c338 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004c33c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004c340 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004c344 BLTU
        if S.R14 < S.R13 then S.pc = 0x4c350 else S.pc = 0x4c348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c334] = 5

EsoDoom.AotBlocks[0x4c33c] = function(S)
        -- 0x0004c33c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004c340 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004c344 BLTU
        if S.R14 < S.R13 then S.pc = 0x4c350 else S.pc = 0x4c348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c33c] = 3

EsoDoom.AotBlocks[0x4c348] = function(S)
        -- 0x0004c348 SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (16)) and 1 or 0 end
        -- 0x0004c34c BEQ
        if S.R14 == S.R0 then S.pc = 0x4c12c else S.pc = 0x4c350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c348] = 2

EsoDoom.AotBlocks[0x4c350] = function(S)
        -- 0x0004c350 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c354 JAL
        S.R1 = 0x4c358
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c350] = 2

EsoDoom.AotBlocks[0x4c358] = function(S)
        -- 0x0004c358 JAL
        S.pc = 0x4bda0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c358] = 1

EsoDoom.AotBlocks[0x4c35c] = function(S)
        -- 0x0004c35c ADDI
        S.R17 = BitAnd((S.R15 + (92)), 0xFFFFFFFF)
        -- 0x0004c360 ADDI
        S.R28 = BitAnd((S.R15 + (91)), 0xFFFFFFFF)
        -- 0x0004c364 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c368 JAL
        S.pc = 0x4bdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c35c] = 4

EsoDoom.AotBlocks[0x4c36c] = function(S)
        -- 0x0004c36c LW
        S.R15 = S.mem[(S.R30 + (8))] or 0
        -- 0x0004c370 ADDI
        S.R17 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x0004c374 BNE
        if S.R15 ~= S.R30 then S.pc = 0x4c580 else S.pc = 0x4c378 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c36c] = 3

EsoDoom.AotBlocks[0x4c378] = function(S)
        -- 0x0004c378 ANDI
        S.R15 = EsoDoom.BitAnd(S.R17, 0x3)
        -- 0x0004c37c ADDI
        S.R30 = BitAnd((S.R30 + (-8)), 0xFFFFFFFF)
        -- 0x0004c380 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4c36c else S.pc = 0x4c384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c378] = 3

EsoDoom.AotBlocks[0x4c384] = function(S)
        -- 0x0004c384 LW
        S.R14 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c388 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004c38c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004c390 SW
        S.mem[(S.R16 + (4))] = S.R15
        -- 0x0004c394 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c398 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004c39c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4bf64 else S.pc = 0x4c3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c384] = 7

EsoDoom.AotBlocks[0x4c394] = function(S)
        -- 0x0004c394 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c398 ADDI
        S.R14 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004c39c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4bf64 else S.pc = 0x4c3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c394] = 3

EsoDoom.AotBlocks[0x4c3a0] = function(S)
        -- 0x0004c3a0 AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0004c3a4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4c3b8 else S.pc = 0x4c3a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3a0] = 2

EsoDoom.AotBlocks[0x4c3a8] = function(S)
        -- 0x0004c3a8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004c3ac AND
        S.R14 = EsoDoom.BitAnd(S.R10, S.R15)
        -- 0x0004c3b0 ADDI
        S.R31 = BitAnd((S.R31 + (4)), 0xFFFFFFFF)
        -- 0x0004c3b4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4c3a8 else S.pc = 0x4c3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3a8] = 4

EsoDoom.AotBlocks[0x4c3b8] = function(S)
        -- 0x0004c3b8 ADDI
        S.R17 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004c3bc JAL
        S.pc = 0x4beec
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3b8] = 2

EsoDoom.AotBlocks[0x4c3c0] = function(S)
        -- 0x0004c3c0 ADDI
        S.R11 = BitAnd((S.R11 + (16)), 0xFFFFFFFF)
        -- 0x0004c3c4 JAL
        S.pc = 0x4bfa8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3c0] = 2

EsoDoom.AotBlocks[0x4c3c8] = function(S)
        -- 0x0004c3c8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004c3cc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004c3d0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004c3d4 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0004c3d8 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004c3dc JAL
        S.pc = 0x4c204
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3c8] = 6

EsoDoom.AotBlocks[0x4c3e0] = function(S)
        -- 0x0004c3e0 ADD
        S.R12 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x0004c3e4 SUB
        S.R11 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x0004c3e8 SLLI
        S.R11 = BitAnd((S.R11 * 1048576), 0xFFFFFFFF)
        -- 0x0004c3ec SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 20), 0xFFFFFFFF)
        -- 0x0004c3f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c3f4 SW
        S.mem[(S.R2 + (40))] = S.R29
        -- 0x0004c3f8 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x0004c3fc SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004c400 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x0004c404 SW
        S.mem[(S.R2 + (24))] = S.R6
        -- 0x0004c408 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0004c40c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004c410 SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x0004c414 JAL
        S.R1 = 0x4c418
        S.pc = 0x54584
        return
end
EsoDoom.AotBlockInsnCounts[0x4c3e0] = 14

EsoDoom.AotBlocks[0x4c418] = function(S)
        -- 0x0004c418 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c41c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004c420 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c424 LW
        S.R28 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c428 LW
        S.R6 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c42c LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c430 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004c434 LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004c438 LW
        S.R29 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004c43c BNE
        if S.R14 ~= S.R10 then S.pc = 0x4c0a8 else S.pc = 0x4c440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c418] = 10

EsoDoom.AotBlocks[0x4c440] = function(S)
        -- 0x0004c440 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c444 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c448 JAL
        S.pc = 0x4c0a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c440] = 3

EsoDoom.AotBlocks[0x4c44c] = function(S)
        -- 0x0004c44c ADDI
        S.R11 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0004c450 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c4cc else S.pc = 0x4c454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c44c] = 2

EsoDoom.AotBlocks[0x4c454] = function(S)
        -- 0x0004c454 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 12), 0xFFFFFFFF)
        -- 0x0004c458 ADDI
        S.R10 = BitAnd((S.R12 + (111)), 0xFFFFFFFF)
        -- 0x0004c45c SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c460 ADDI
        S.R11 = BitAnd((S.R12 + (110)), 0xFFFFFFFF)
        -- 0x0004c464 JAL
        S.pc = 0x4c1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c454] = 5

EsoDoom.AotBlocks[0x4c468] = function(S)
        -- 0x0004c468 ADDI
        S.R14 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x0004c46c BLTU
        if S.R14 < S.R15 then S.pc = 0x4c4e8 else S.pc = 0x4c470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c468] = 2

EsoDoom.AotBlocks[0x4c470] = function(S)
        -- 0x0004c470 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 15), 0xFFFFFFFF)
        -- 0x0004c474 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0004c478 ADDI
        S.R28 = BitAnd((S.R15 + (119)), 0xFFFFFFFF)
        -- 0x0004c47c SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c480 JAL
        S.pc = 0x4bdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c470] = 5

EsoDoom.AotBlocks[0x4c484] = function(S)
        -- 0x0004c484 AUIPC
        S.R29 = 0x4cc484
        -- 0x0004c488 ADDI
        S.R29 = BitAnd((S.R29 + (-1552)), 0xFFFFFFFF)
        -- 0x0004c48c LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c490 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004c494 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c498 JAL
        S.pc = 0x4c008
        return
end
EsoDoom.AotBlockInsnCounts[0x4c484] = 6

EsoDoom.AotBlocks[0x4c49c] = function(S)
        -- 0x0004c49c SLLI
        S.R10 = BitAnd((S.R10 * 1048576), 0xFFFFFFFF)
        -- 0x0004c4a0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4c008 else S.pc = 0x4c4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c49c] = 2

EsoDoom.AotBlocks[0x4c4a4] = function(S)
        -- 0x0004c4a4 LW
        S.R28 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c4a8 ADD
        S.R11 = BitAnd((S.R6 + S.R11), 0xFFFFFFFF)
        -- 0x0004c4ac ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x0004c4b0 SW
        S.mem[(S.R28 + (4))] = S.R14
        -- 0x0004c4b4 JAL
        S.pc = 0x4c104
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4a4] = 5

EsoDoom.AotBlocks[0x4c4b8] = function(S)
        -- 0x0004c4b8 SW
        S.mem[(S.R30 + (0))] = S.R28
        -- 0x0004c4bc JAL
        S.pc = 0x4c020
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4b8] = 2

EsoDoom.AotBlocks[0x4c4c0] = function(S)
        -- 0x0004c4c0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004c4c4 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c4c8 JAL
        S.pc = 0x4c350
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4c0] = 3

EsoDoom.AotBlocks[0x4c4cc] = function(S)
        -- 0x0004c4cc ADDI
        S.R11 = BitAnd((S.R0 + (340)), 0xFFFFFFFF)
        -- 0x0004c4d0 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c548 else S.pc = 0x4c4d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4cc] = 2

EsoDoom.AotBlocks[0x4c4d4] = function(S)
        -- 0x0004c4d4 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 15), 0xFFFFFFFF)
        -- 0x0004c4d8 ADDI
        S.R10 = BitAnd((S.R12 + (120)), 0xFFFFFFFF)
        -- 0x0004c4dc SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c4e0 ADDI
        S.R11 = BitAnd((S.R12 + (119)), 0xFFFFFFFF)
        -- 0x0004c4e4 JAL
        S.pc = 0x4c1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4d4] = 5

EsoDoom.AotBlocks[0x4c4e8] = function(S)
        -- 0x0004c4e8 ADDI
        S.R14 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0004c4ec BLTU
        if S.R14 < S.R15 then S.pc = 0x4c564 else S.pc = 0x4c4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4e8] = 2

EsoDoom.AotBlocks[0x4c4f0] = function(S)
        -- 0x0004c4f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 18), 0xFFFFFFFF)
        -- 0x0004c4f4 ADDI
        S.R17 = BitAnd((S.R15 + (125)), 0xFFFFFFFF)
        -- 0x0004c4f8 ADDI
        S.R28 = BitAnd((S.R15 + (124)), 0xFFFFFFFF)
        -- 0x0004c4fc SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c500 JAL
        S.pc = 0x4bdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c4f0] = 5

EsoDoom.AotBlocks[0x4c504] = function(S)
        -- 0x0004c504 ADDI
        S.R30 = BitAnd((S.R30 + (-8)), 0xFFFFFFFF)
        -- 0x0004c508 ADD
        S.R14 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x0004c50c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c510 JAL
        S.pc = 0x4c0a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c504] = 4

EsoDoom.AotBlocks[0x4c514] = function(S)
        -- 0x0004c514 ADDI
        S.R11 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c518 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c51c SW
        S.mem[(S.R2 + (20))] = S.R29
        -- 0x0004c520 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x0004c524 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004c528 JAL
        S.R1 = 0x4c52c
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4c514] = 6

EsoDoom.AotBlocks[0x4c52c] = function(S)
        -- 0x0004c52c LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c530 LW
        S.R29 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c534 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c538 LW
        S.R28 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c53c LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c540 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c544 JAL
        S.pc = 0x4c104
        return
end
EsoDoom.AotBlockInsnCounts[0x4c52c] = 7

EsoDoom.AotBlocks[0x4c548] = function(S)
        -- 0x0004c548 ADDI
        S.R11 = BitAnd((S.R0 + (1364)), 0xFFFFFFFF)
        -- 0x0004c54c BLTU
        if S.R11 < S.R12 then S.pc = 0x4c574 else S.pc = 0x4c550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c548] = 2

EsoDoom.AotBlocks[0x4c550] = function(S)
        -- 0x0004c550 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 18), 0xFFFFFFFF)
        -- 0x0004c554 ADDI
        S.R10 = BitAnd((S.R12 + (125)), 0xFFFFFFFF)
        -- 0x0004c558 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c55c ADDI
        S.R11 = BitAnd((S.R12 + (124)), 0xFFFFFFFF)
        -- 0x0004c560 JAL
        S.pc = 0x4c1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c550] = 5

EsoDoom.AotBlocks[0x4c564] = function(S)
        -- 0x0004c564 ADDI
        S.R10 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x0004c568 ADDI
        S.R17 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0004c56c ADDI
        S.R28 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0004c570 JAL
        S.pc = 0x4bdf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c564] = 4

EsoDoom.AotBlocks[0x4c574] = function(S)
        -- 0x0004c574 ADDI
        S.R10 = BitAnd((S.R0 + (1016)), 0xFFFFFFFF)
        -- 0x0004c578 ADDI
        S.R11 = BitAnd((S.R0 + (126)), 0xFFFFFFFF)
        -- 0x0004c57c JAL
        S.pc = 0x4c1d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c574] = 3

EsoDoom.AotBlocks[0x4c580] = function(S)
        -- 0x0004c580 LW
        S.R15 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c584 JAL
        S.pc = 0x4c394
        return
end
EsoDoom.AotBlockInsnCounts[0x4c580] = 2

EsoDoom.AotBlocks[0x4c588] = function(S)
        -- 0x0004c588 ADDI
        S.R10 = BitAnd((S.R3 + (796)), 0xFFFFFFFF)
        -- 0x0004c58c JAL
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x4c588] = 2

EsoDoom.AotBlocks[0x4c590] = function(S)
        -- 0x0004c590 ADDI
        S.R10 = BitAnd((S.R3 + (796)), 0xFFFFFFFF)
        -- 0x0004c594 JAL
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x4c590] = 2

EsoDoom.AotBlocks[0x4c598] = function(S)
        -- 0x0004c598 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c59c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004c5a0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c5a4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c5a8 JAL
        S.pc = 0x4c5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4c598] = 5

EsoDoom.AotBlocks[0x4c5ac] = function(S)
        -- 0x0004c5ac BEQ
        if S.R11 == S.R0 then S.pc = 0x4c798 else S.pc = 0x4c5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5ac] = 1

EsoDoom.AotBlocks[0x4c5b0] = function(S)
        -- 0x0004c5b0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004c5b4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004c5b8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004c5bc ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004c5c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004c5c4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c5c8 SW
        S.mem[(S.R2 + (0))] = S.R12
        -- 0x0004c5cc JAL
        S.R1 = 0x4c5d0
        S.pc = 0x4c588
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5b0] = 8

EsoDoom.AotBlocks[0x4c5d0] = function(S)
        -- 0x0004c5d0 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c5d4 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004c5d8 ADDI
        S.R15 = BitAnd((S.R11 + (11)), 0xFFFFFFFF)
        -- 0x0004c5dc BGEU
        if S.R14 >= S.R15 then S.pc = 0x4c708 else S.pc = 0x4c5e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5d0] = 4

EsoDoom.AotBlocks[0x4c5e0] = function(S)
        -- 0x0004c5e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0004c5e4 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004c5e8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004c5ec BLTU
        if S.R15 < S.R11 then S.pc = 0x4c7d0 else S.pc = 0x4c5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5e0] = 4

EsoDoom.AotBlocks[0x4c5ec] = function(S)
        -- 0x0004c5ec BLTU
        if S.R15 < S.R11 then S.pc = 0x4c7d0 else S.pc = 0x4c5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5ec] = 1

EsoDoom.AotBlocks[0x4c5f0] = function(S)
        -- 0x0004c5f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4c7d0 else S.pc = 0x4c5f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5f0] = 1

EsoDoom.AotBlocks[0x4c5f4] = function(S)
        -- 0x0004c5f4 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c5f8 ADDI
        S.R16 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x0004c5fc ANDI
        S.R14 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c600 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c72c else S.pc = 0x4c604 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c5f4] = 4

EsoDoom.AotBlocks[0x4c604] = function(S)
        -- 0x0004c604 AUIPC
        S.R17 = 0x490604
        -- 0x0004c608 LW
        S.R17 = S.mem[(S.R17 + (2000))] or 0
        -- 0x0004c60c ADD
        S.R6 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c610 LW
        S.R10 = S.mem[(S.R6 + (4))] or 0
        -- 0x0004c614 BEQ
        if S.R17 == S.R6 then S.pc = 0x4c7f4 else S.pc = 0x4c618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c604] = 5

EsoDoom.AotBlocks[0x4c618] = function(S)
        -- 0x0004c618 ANDI
        S.R17 = EsoDoom.BitAnd(S.R10, 0xfffffffe)
        -- 0x0004c61c ADD
        S.R17 = BitAnd((S.R6 + S.R17), 0xFFFFFFFF)
        -- 0x0004c620 LW
        S.R17 = S.mem[(S.R17 + (4))] or 0
        -- 0x0004c624 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0x1)
        -- 0x0004c628 BNE
        if S.R17 ~= S.R0 then S.pc = 0x4c77c else S.pc = 0x4c62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c618] = 5

EsoDoom.AotBlocks[0x4c62c] = function(S)
        -- 0x0004c62c ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x0004c630 ADD
        S.R17 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004c634 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c718 else S.pc = 0x4c638 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c62c] = 3

EsoDoom.AotBlocks[0x4c638] = function(S)
        -- 0x0004c638 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c63c BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c664 else S.pc = 0x4c640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c638] = 2

EsoDoom.AotBlocks[0x4c640] = function(S)
        -- 0x0004c640 LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c644 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c648 LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c64c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c650 ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004c654 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c658 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c984 else S.pc = 0x4c65c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c640] = 7

EsoDoom.AotBlocks[0x4c65c] = function(S)
        -- 0x0004c65c ADD
        S.R17 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004c660 BGE
        do local a = S.R17; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c8fc else S.pc = 0x4c664 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c65c] = 2

EsoDoom.AotBlocks[0x4c664] = function(S)
        -- 0x0004c664 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c668 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004c66c SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0004c670 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004c674 JAL
        S.R1 = 0x4c678
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x4c664] = 5

EsoDoom.AotBlocks[0x4c678] = function(S)
        -- 0x0004c678 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c67c LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004c680 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004c684 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c688 BEQ
        if S.R10 == S.R0 then S.pc = 0x4cae0 else S.pc = 0x4c68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c678] = 5

EsoDoom.AotBlocks[0x4c68c] = function(S)
        -- 0x0004c68c LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004c690 ADDI
        S.R11 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c694 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffe)
        -- 0x0004c698 ADD
        S.R12 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x0004c69c BEQ
        if S.R12 == S.R11 then S.pc = 0x4c8c8 else S.pc = 0x4c6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c68c] = 5

EsoDoom.AotBlocks[0x4c6a0] = function(S)
        -- 0x0004c6a0 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c6a4 ADDI
        S.R15 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c6a8 BLTU
        if S.R15 < S.R12 then S.pc = 0x4c970 else S.pc = 0x4c6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6a0] = 3

EsoDoom.AotBlocks[0x4c6ac] = function(S)
        -- 0x0004c6ac ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c6b0 BLTU
        if S.R14 < S.R12 then S.pc = 0x4c8d8 else S.pc = 0x4c6b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6ac] = 2

EsoDoom.AotBlocks[0x4c6b4] = function(S)
        -- 0x0004c6b4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c6b8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6bc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004c6c0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0004c6c4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c6c8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0004c6cc LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004c6d0 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0004c6d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6dc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c6e0 JAL
        S.R1 = 0x4c6e4
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6b4] = 12

EsoDoom.AotBlocks[0x4c6bc] = function(S)
        -- 0x0004c6bc LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004c6c0 SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x0004c6c4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c6c8 SW
        S.mem[(S.R15 + (4))] = S.R12
        -- 0x0004c6cc LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004c6d0 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0004c6d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6dc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c6e0 JAL
        S.R1 = 0x4c6e4
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6bc] = 10

EsoDoom.AotBlocks[0x4c6d4] = function(S)
        -- 0x0004c6d4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c6d8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6dc SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c6e0 JAL
        S.R1 = 0x4c6e4
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6d4] = 4

EsoDoom.AotBlocks[0x4c6e4] = function(S)
        -- 0x0004c6e4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c6e8 JAL
        S.R1 = 0x4c6ec
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6e4] = 2

EsoDoom.AotBlocks[0x4c6ec] = function(S)
        -- 0x0004c6ec LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c6f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c6f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c6f8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c6fc ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c700 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c704 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c6ec] = 7

EsoDoom.AotBlocks[0x4c708] = function(S)
        -- 0x0004c708 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004c70c ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c710 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c714 JAL
        S.pc = 0x4c5ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4c708] = 4

EsoDoom.AotBlocks[0x4c718] = function(S)
        -- 0x0004c718 LW
        S.R13 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c71c LW
        S.R12 = S.mem[(S.R6 + (8))] or 0
        -- 0x0004c720 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c724 SW
        S.mem[(S.R12 + (12))] = S.R13
        -- 0x0004c728 SW
        S.mem[(S.R13 + (8))] = S.R12
        -- 0x0004c72c LW
        S.R13 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c730 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004c734 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c738 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0004c73c ADD
        S.R12 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c740 BLTU
        if S.R11 < S.R10 then S.pc = 0x4c7a0 else S.pc = 0x4c744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c718] = 11

EsoDoom.AotBlocks[0x4c72c] = function(S)
        -- 0x0004c72c LW
        S.R13 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c730 SUB
        S.R10 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004c734 ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c738 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x1)
        -- 0x0004c73c ADD
        S.R12 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004c740 BLTU
        if S.R11 < S.R10 then S.pc = 0x4c7a0 else S.pc = 0x4c744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c72c] = 6

EsoDoom.AotBlocks[0x4c744] = function(S)
        -- 0x0004c744 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004c748 SW
        S.mem[(S.R16 + (4))] = S.R13
        -- 0x0004c74c LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c750 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0004c754 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0004c758 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c75c JAL
        S.R1 = 0x4c760
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c744] = 7

EsoDoom.AotBlocks[0x4c758] = function(S)
        -- 0x0004c758 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c75c JAL
        S.R1 = 0x4c760
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c758] = 2

EsoDoom.AotBlocks[0x4c760] = function(S)
        -- 0x0004c760 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c764 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c768 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c76c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c770 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c774 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c778 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c760] = 7

EsoDoom.AotBlocks[0x4c764] = function(S)
        -- 0x0004c764 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c768 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c76c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c770 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c774 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c778 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c764] = 6

EsoDoom.AotBlocks[0x4c77c] = function(S)
        -- 0x0004c77c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c780 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c664 else S.pc = 0x4c784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c77c] = 2

EsoDoom.AotBlocks[0x4c784] = function(S)
        -- 0x0004c784 LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c788 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c78c LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c790 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c794 JAL
        S.pc = 0x4c65c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c784] = 5

EsoDoom.AotBlocks[0x4c798] = function(S)
        -- 0x0004c798 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004c79c JAL
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x4c798] = 2

EsoDoom.AotBlocks[0x4c7a0] = function(S)
        -- 0x0004c7a0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004c7a4 SW
        S.mem[(S.R16 + (4))] = S.R13
        -- 0x0004c7a8 ADD
        S.R11 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0004c7ac ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x1), 0xFFFFFFFF)
        -- 0x0004c7b0 SW
        S.mem[(S.R11 + (4))] = S.R10
        -- 0x0004c7b4 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c7b8 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004c7bc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c7c0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0004c7c4 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0004c7c8 JAL
        S.R1 = 0x4c7cc
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7a0] = 11

EsoDoom.AotBlocks[0x4c7cc] = function(S)
        -- 0x0004c7cc JAL
        S.pc = 0x4c758
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7cc] = 1

EsoDoom.AotBlocks[0x4c7d0] = function(S)
        -- 0x0004c7d0 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004c7d4 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0004c7d8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004c7dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c7e0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c7e4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c7e8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c7ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c7f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7d0] = 9

EsoDoom.AotBlocks[0x4c7dc] = function(S)
        -- 0x0004c7dc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c7e0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c7e4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c7e8 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c7ec ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004c7f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7dc] = 6

EsoDoom.AotBlocks[0x4c7f4] = function(S)
        -- 0x0004c7f4 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xfffffffc)
        -- 0x0004c7f8 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c7fc ADDI
        S.R6 = BitAnd((S.R15 + (16)), 0xFFFFFFFF)
        -- 0x0004c800 BGE
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ca58 else S.pc = 0x4c804 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c7f4] = 4

EsoDoom.AotBlocks[0x4c804] = function(S)
        -- 0x0004c804 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004c808 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4c664 else S.pc = 0x4c80c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c804] = 2

EsoDoom.AotBlocks[0x4c80c] = function(S)
        -- 0x0004c80c LW
        S.R28 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0004c810 SUB
        S.R28 = BitAnd((S.R16 - S.R28), 0xFFFFFFFF)
        -- 0x0004c814 LW
        S.R12 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c818 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004c81c ADD
        S.R10 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004c820 ADD
        S.R17 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004c824 BLT
        do local a = S.R17; local b = S.R6
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c65c else S.pc = 0x4c828 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c80c] = 7

EsoDoom.AotBlocks[0x4c828] = function(S)
        -- 0x0004c828 LW
        S.R13 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c82c LW
        S.R11 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c830 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c834 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c838 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c83c SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c840 ADDI
        S.R13 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c844 BLTU
        if S.R14 < S.R12 then S.pc = 0x4cb30 else S.pc = 0x4c848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c828] = 8

EsoDoom.AotBlocks[0x4c848] = function(S)
        -- 0x0004c848 ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c84c ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c850 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c874 else S.pc = 0x4c854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c848] = 3

EsoDoom.AotBlocks[0x4c854] = function(S)
        -- 0x0004c854 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c858 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c85c SW
        S.mem[(S.R28 + (8))] = S.R11
        -- 0x0004c860 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c864 SW
        S.mem[(S.R28 + (12))] = S.R11
        -- 0x0004c868 BLTU
        if S.R14 < S.R12 then S.pc = 0x4cb7c else S.pc = 0x4c86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c854] = 6

EsoDoom.AotBlocks[0x4c86c] = function(S)
        -- 0x0004c86c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c870 ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c874 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c878 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c87c LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c880 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c884 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c888 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c88c ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c890 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c894 AUIPC
        S.R11 = 0x490894
        -- 0x0004c898 SW
        S.mem[(S.R11 + (1344))] = S.R12
        -- 0x0004c89c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c8a0 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c8a4 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c8a8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c8ac SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c8b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c8b4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c8b8 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c8bc JAL
        S.R1 = 0x4c8c0
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c86c] = 21

EsoDoom.AotBlocks[0x4c874] = function(S)
        -- 0x0004c874 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c878 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c87c LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c880 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c884 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c888 SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c88c ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c890 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c894 AUIPC
        S.R11 = 0x490894
        -- 0x0004c898 SW
        S.mem[(S.R11 + (1344))] = S.R12
        -- 0x0004c89c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c8a0 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c8a4 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c8a8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c8ac SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c8b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c8b4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c8b8 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c8bc JAL
        S.R1 = 0x4c8c0
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c874] = 19

EsoDoom.AotBlocks[0x4c88c] = function(S)
        -- 0x0004c88c ADD
        S.R12 = BitAnd((S.R28 + S.R15), 0xFFFFFFFF)
        -- 0x0004c890 SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004c894 AUIPC
        S.R11 = 0x490894
        -- 0x0004c898 SW
        S.mem[(S.R11 + (1344))] = S.R12
        -- 0x0004c89c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c8a0 SW
        S.mem[(S.R12 + (4))] = S.R14
        -- 0x0004c8a4 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c8a8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004c8ac SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004c8b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004c8b4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004c8b8 SW
        S.mem[(S.R28 + (4))] = S.R15
        -- 0x0004c8bc JAL
        S.R1 = 0x4c8c0
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4c88c] = 13

EsoDoom.AotBlocks[0x4c8c0] = function(S)
        -- 0x0004c8c0 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c8c4 JAL
        S.pc = 0x4c764
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8c0] = 2

EsoDoom.AotBlocks[0x4c8c8] = function(S)
        -- 0x0004c8c8 LW
        S.R13 = S.mem[(S.R10 + (-4))] or 0
        -- 0x0004c8cc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x0004c8d0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004c8d4 JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8c8] = 4

EsoDoom.AotBlocks[0x4c8d8] = function(S)
        -- 0x0004c8d8 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c8dc ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c8e0 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x0004c8e4 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c8e8 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x0004c8ec BLTU
        if S.R14 < S.R12 then S.pc = 0x4ca08 else S.pc = 0x4c8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8d8] = 6

EsoDoom.AotBlocks[0x4c8f0] = function(S)
        -- 0x0004c8f0 ADDI
        S.R14 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c8f4 ADDI
        S.R15 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x0004c8f8 JAL
        S.pc = 0x4c6bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8f0] = 3

EsoDoom.AotBlocks[0x4c8fc] = function(S)
        -- 0x0004c8fc LW
        S.R13 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c900 LW
        S.R11 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c904 ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c908 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c90c SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c910 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c914 ADDI
        S.R13 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c918 BLTU
        if S.R10 < S.R12 then S.pc = 0x4ca28 else S.pc = 0x4c91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c8fc] = 8

EsoDoom.AotBlocks[0x4c91c] = function(S)
        -- 0x0004c91c ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c920 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c924 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c948 else S.pc = 0x4c928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c91c] = 3

EsoDoom.AotBlocks[0x4c928] = function(S)
        -- 0x0004c928 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c92c ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c930 SW
        S.mem[(S.R28 + (8))] = S.R11
        -- 0x0004c934 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c938 SW
        S.mem[(S.R28 + (12))] = S.R11
        -- 0x0004c93c BLTU
        if S.R14 < S.R12 then S.pc = 0x4cac0 else S.pc = 0x4c940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c928] = 6

EsoDoom.AotBlocks[0x4c940] = function(S)
        -- 0x0004c940 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c944 ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c948 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c94c SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c950 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c954 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c958 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c95c SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c960 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c964 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c968 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c96c JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c940] = 12

EsoDoom.AotBlocks[0x4c948] = function(S)
        -- 0x0004c948 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c94c SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c950 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c954 SW
        S.mem[(S.R14 + (4))] = S.R12
        -- 0x0004c958 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c95c SW
        S.mem[(S.R14 + (8))] = S.R12
        -- 0x0004c960 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c964 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c968 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c96c JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c948] = 10

EsoDoom.AotBlocks[0x4c960] = function(S)
        -- 0x0004c960 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004c964 ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004c968 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c96c JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c960] = 4

EsoDoom.AotBlocks[0x4c970] = function(S)
        -- 0x0004c970 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c974 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0004c978 JAL
        S.R1 = 0x4c97c
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c970] = 3

EsoDoom.AotBlocks[0x4c974] = function(S)
        -- 0x0004c974 SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x0004c978 JAL
        S.R1 = 0x4c97c
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c974] = 2

EsoDoom.AotBlocks[0x4c97c] = function(S)
        -- 0x0004c97c LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004c980 JAL
        S.pc = 0x4c6d4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c97c] = 2

EsoDoom.AotBlocks[0x4c984] = function(S)
        -- 0x0004c984 LW
        S.R13 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c988 LW
        S.R11 = S.mem[(S.R6 + (8))] or 0
        -- 0x0004c98c ADDI
        S.R12 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x0004c990 ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004c994 SW
        S.mem[(S.R11 + (12))] = S.R13
        -- 0x0004c998 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x0004c99c LW
        S.R14 = S.mem[(S.R28 + (12))] or 0
        -- 0x0004c9a0 LW
        S.R13 = S.mem[(S.R28 + (8))] or 0
        -- 0x0004c9a4 ADDI
        S.R16 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c9a8 SW
        S.mem[(S.R13 + (12))] = S.R14
        -- 0x0004c9ac SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c9b0 BLTU
        if S.R10 < S.R12 then S.pc = 0x4ca90 else S.pc = 0x4c9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c984] = 12

EsoDoom.AotBlocks[0x4c9b4] = function(S)
        -- 0x0004c9b4 ADDI
        S.R13 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004c9b8 ADDI
        S.R14 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9bc BGEU
        if S.R13 >= S.R12 then S.pc = 0x4c9e0 else S.pc = 0x4c9c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9b4] = 3

EsoDoom.AotBlocks[0x4c9c0] = function(S)
        -- 0x0004c9c0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c9c4 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004c9c8 SW
        S.mem[(S.R28 + (8))] = S.R13
        -- 0x0004c9cc LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c9d0 SW
        S.mem[(S.R28 + (12))] = S.R13
        -- 0x0004c9d4 BLTU
        if S.R14 < S.R12 then S.pc = 0x4cb0c else S.pc = 0x4c9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9c0] = 6

EsoDoom.AotBlocks[0x4c9d8] = function(S)
        -- 0x0004c9d8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004c9dc ADDI
        S.R14 = BitAnd((S.R28 + (16)), 0xFFFFFFFF)
        -- 0x0004c9e0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c9e4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004c9e8 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c9ec SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c9f0 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c9f4 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c9f8 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9fc ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ca00 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ca04 JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9d8] = 12

EsoDoom.AotBlocks[0x4c9e0] = function(S)
        -- 0x0004c9e0 LW
        S.R13 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004c9e4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004c9e8 LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004c9ec SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c9f0 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004c9f4 SW
        S.mem[(S.R14 + (8))] = S.R13
        -- 0x0004c9f8 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9fc ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ca00 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ca04 JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9e0] = 10

EsoDoom.AotBlocks[0x4c9f8] = function(S)
        -- 0x0004c9f8 ADDI
        S.R8 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004c9fc ADDI
        S.R14 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ca00 ADDI
        S.R16 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ca04 JAL
        S.pc = 0x4c72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c9f8] = 4

EsoDoom.AotBlocks[0x4ca08] = function(S)
        -- 0x0004ca08 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004ca0c SW
        S.mem[(S.R10 + (8))] = S.R14
        -- 0x0004ca10 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004ca14 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0004ca18 BEQ
        if S.R12 == S.R15 then S.pc = 0x4caf0 else S.pc = 0x4ca1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca08] = 5

EsoDoom.AotBlocks[0x4ca1c] = function(S)
        -- 0x0004ca1c ADDI
        S.R14 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004ca20 ADDI
        S.R15 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004ca24 JAL
        S.pc = 0x4c6bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca1c] = 3

EsoDoom.AotBlocks[0x4ca28] = function(S)
        -- 0x0004ca28 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ca2c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca30 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004ca34 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004ca38 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004ca3c SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004ca40 JAL
        S.R1 = 0x4ca44
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca28] = 7

EsoDoom.AotBlocks[0x4ca44] = function(S)
        -- 0x0004ca44 LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ca48 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ca4c LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ca50 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ca54 JAL
        S.pc = 0x4c960
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca44] = 5

EsoDoom.AotBlocks[0x4ca58] = function(S)
        -- 0x0004ca58 ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x0004ca5c SUB
        S.R14 = BitAnd((S.R17 - S.R15), 0xFFFFFFFF)
        -- 0x0004ca60 AUIPC
        S.R13 = 0x490a60
        -- 0x0004ca64 SW
        S.mem[(S.R13 + (884))] = S.R16
        -- 0x0004ca68 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004ca6c SW
        S.mem[(S.R16 + (4))] = S.R14
        -- 0x0004ca70 LW
        S.R14 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004ca74 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ca78 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004ca7c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004ca80 SW
        S.mem[(S.R8 + (-4))] = S.R15
        -- 0x0004ca84 JAL
        S.R1 = 0x4ca88
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca58] = 12

EsoDoom.AotBlocks[0x4ca88] = function(S)
        -- 0x0004ca88 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca8c JAL
        S.pc = 0x4c764
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca88] = 2

EsoDoom.AotBlocks[0x4ca90] = function(S)
        -- 0x0004ca90 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ca94 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ca98 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004ca9c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004caa0 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004caa4 SW
        S.mem[(S.R2 + (0))] = S.R16
        -- 0x0004caa8 JAL
        S.R1 = 0x4caac
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ca90] = 7

EsoDoom.AotBlocks[0x4caac] = function(S)
        -- 0x0004caac LW
        S.R16 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cab0 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cab4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004cab8 LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cabc JAL
        S.pc = 0x4c9f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4caac] = 5

EsoDoom.AotBlocks[0x4cac0] = function(S)
        -- 0x0004cac0 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004cac4 SW
        S.mem[(S.R28 + (16))] = S.R14
        -- 0x0004cac8 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004cacc SW
        S.mem[(S.R28 + (20))] = S.R14
        -- 0x0004cad0 BEQ
        if S.R12 == S.R10 then S.pc = 0x4cb60 else S.pc = 0x4cad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cac0] = 5

EsoDoom.AotBlocks[0x4cad4] = function(S)
        -- 0x0004cad4 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cad8 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cadc JAL
        S.pc = 0x4c948
        return
end
EsoDoom.AotBlockInsnCounts[0x4cad4] = 3

EsoDoom.AotBlocks[0x4cae0] = function(S)
        -- 0x0004cae0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004cae4 JAL
        S.R1 = 0x4cae8
        S.pc = 0x4c590
        return
end
EsoDoom.AotBlockInsnCounts[0x4cae0] = 2

EsoDoom.AotBlocks[0x4cae8] = function(S)
        -- 0x0004cae8 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004caec JAL
        S.pc = 0x4c7dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4cae8] = 2

EsoDoom.AotBlocks[0x4caf0] = function(S)
        -- 0x0004caf0 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004caf4 ADDI
        S.R14 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004caf8 ADDI
        S.R15 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004cafc SW
        S.mem[(S.R10 + (16))] = S.R12
        -- 0x0004cb00 LW
        S.R12 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004cb04 SW
        S.mem[(S.R10 + (20))] = S.R12
        -- 0x0004cb08 JAL
        S.pc = 0x4c6bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4caf0] = 7

EsoDoom.AotBlocks[0x4cb0c] = function(S)
        -- 0x0004cb0c LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004cb10 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004cb14 SW
        S.mem[(S.R28 + (16))] = S.R13
        -- 0x0004cb18 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004cb1c SW
        S.mem[(S.R28 + (20))] = S.R13
        -- 0x0004cb20 BEQ
        if S.R12 == S.R14 then S.pc = 0x4cba0 else S.pc = 0x4cb24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb0c] = 6

EsoDoom.AotBlocks[0x4cb24] = function(S)
        -- 0x0004cb24 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cb28 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cb2c JAL
        S.pc = 0x4c9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb24] = 3

EsoDoom.AotBlocks[0x4cb30] = function(S)
        -- 0x0004cb30 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cb34 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004cb38 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004cb3c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004cb40 SW
        S.mem[(S.R2 + (4))] = S.R17
        -- 0x0004cb44 SW
        S.mem[(S.R2 + (0))] = S.R13
        -- 0x0004cb48 JAL
        S.R1 = 0x4cb4c
        S.pc = 0x547a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb30] = 7

EsoDoom.AotBlocks[0x4cb4c] = function(S)
        -- 0x0004cb4c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cb50 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004cb54 LW
        S.R17 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cb58 LW
        S.R13 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cb5c JAL
        S.pc = 0x4c88c
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb4c] = 5

EsoDoom.AotBlocks[0x4cb60] = function(S)
        -- 0x0004cb60 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cb64 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cb68 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cb6c SW
        S.mem[(S.R28 + (24))] = S.R12
        -- 0x0004cb70 LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cb74 SW
        S.mem[(S.R28 + (28))] = S.R12
        -- 0x0004cb78 JAL
        S.pc = 0x4c948
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb60] = 7

EsoDoom.AotBlocks[0x4cb7c] = function(S)
        -- 0x0004cb7c LW
        S.R11 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004cb80 ADDI
        S.R14 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004cb84 SW
        S.mem[(S.R28 + (16))] = S.R11
        -- 0x0004cb88 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004cb8c SW
        S.mem[(S.R28 + (20))] = S.R11
        -- 0x0004cb90 BEQ
        if S.R12 == S.R14 then S.pc = 0x4cbbc else S.pc = 0x4cb94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb7c] = 6

EsoDoom.AotBlocks[0x4cb94] = function(S)
        -- 0x0004cb94 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004cb98 ADDI
        S.R14 = BitAnd((S.R28 + (24)), 0xFFFFFFFF)
        -- 0x0004cb9c JAL
        S.pc = 0x4c874
        return
end
EsoDoom.AotBlockInsnCounts[0x4cb94] = 3

EsoDoom.AotBlocks[0x4cba0] = function(S)
        -- 0x0004cba0 LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cba4 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cba8 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cbac SW
        S.mem[(S.R28 + (24))] = S.R13
        -- 0x0004cbb0 LW
        S.R13 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cbb4 SW
        S.mem[(S.R28 + (28))] = S.R13
        -- 0x0004cbb8 JAL
        S.pc = 0x4c9e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cba0] = 7

EsoDoom.AotBlocks[0x4cbbc] = function(S)
        -- 0x0004cbbc LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004cbc0 ADDI
        S.R14 = BitAnd((S.R28 + (32)), 0xFFFFFFFF)
        -- 0x0004cbc4 ADDI
        S.R8 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004cbc8 SW
        S.mem[(S.R28 + (24))] = S.R12
        -- 0x0004cbcc LW
        S.R12 = S.mem[(S.R8 + (-4))] or 0
        -- 0x0004cbd0 SW
        S.mem[(S.R28 + (28))] = S.R12
        -- 0x0004cbd4 JAL
        S.pc = 0x4c874
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbbc] = 7

EsoDoom.AotBlocks[0x4cbd8] = function(S)
        -- 0x0004cbd8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004cbdc SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004cbe0 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004cbe4 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x0004cbe8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004cbec SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004cbf0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004cbf4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004cbf8 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cbfc JAL
        S.R1 = 0x4cc00
        S.pc = 0x58454
        return
end
EsoDoom.AotBlockInsnCounts[0x4cbd8] = 10

EsoDoom.AotBlocks[0x4cc00] = function(S)
        -- 0x0004cc00 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004cc04 BEQ
        if S.R12 == S.R0 then S.pc = 0x4cc3c else S.pc = 0x4cc08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc00] = 2

EsoDoom.AotBlocks[0x4cc08] = function(S)
        -- 0x0004cc08 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R9, 20), 0xFFFFFFFF)
        -- 0x0004cc0c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x7ff)
        -- 0x0004cc10 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004cc14 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004cc18 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cc3c else S.pc = 0x4cc1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc08] = 5

EsoDoom.AotBlocks[0x4cc1c] = function(S)
        -- 0x0004cc1c SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x0004cc20 LUI
        S.R14 = 0x3ff00000
        -- 0x0004cc24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc28 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004cc2c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004cc30 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004cc34 FLD
        S.fpu.fld(15, S.R2 + (8))
        -- 0x0004cc38 OP_FP
        S.fpu.op_fp(10, 7, 10, 15, 9)
        -- 0x0004cc3c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cc40 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cc44 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004cc48 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004cc4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc1c] = 13

EsoDoom.AotBlocks[0x4cc3c] = function(S)
        -- 0x0004cc3c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cc40 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cc44 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004cc48 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004cc4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc3c] = 5

EsoDoom.AotBlocks[0x4cc50] = function(S)
        -- 0x0004cc50 ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0004cc54 SW
        S.mem[(S.R2 + (152))] = S.R8
        -- 0x0004cc58 SW
        S.mem[(S.R2 + (148))] = S.R9
        -- 0x0004cc5c SW
        S.mem[(S.R2 + (144))] = S.R18
        -- 0x0004cc60 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cc64 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cc68 SW
        S.mem[(S.R2 + (156))] = S.R1
        -- 0x0004cc6c SW
        S.mem[(S.R2 + (140))] = S.R19
        -- 0x0004cc70 SW
        S.mem[(S.R2 + (128))] = S.R22
        -- 0x0004cc74 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cc78 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cc7c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x0004cc80 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cc84 ADDI
        S.R11 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004cc88 SW
        S.mem[(S.R2 + (76))] = S.R14
        -- 0x0004cc8c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cc90 ADDI
        S.R17 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004cc94 BLTU
        if S.R11 < S.R15 then S.pc = 0x4ccb4 else S.pc = 0x4cc98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc50] = 18

EsoDoom.AotBlocks[0x4cc98] = function(S)
        -- 0x0004cc98 AUIPC
        S.R10 = 0x47cc98
        -- 0x0004cc9c ADDI
        S.R10 = BitAnd((S.R10 + (-1856)), 0xFFFFFFFF)
        -- 0x0004cca0 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004cca4 ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0004cca8 LW
        S.R12 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004ccac ADD
        S.R12 = BitAnd((S.R12 + S.R10), 0xFFFFFFFF)
        -- 0x0004ccb0 JALR
        do local t = S.R12 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cc98] = 7

EsoDoom.AotBlocks[0x4ccb4] = function(S)
        -- 0x0004ccb4 SW
        S.mem[(S.R2 + (136))] = S.R20
        -- 0x0004ccb8 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ccbc ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004ccc0 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ccc4 BEQ
        if S.R15 == S.R14 then S.pc = 0x4cf34 else S.pc = 0x4ccc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccb4] = 5

EsoDoom.AotBlocks[0x4ccc8] = function(S)
        -- 0x0004ccc8 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0004cccc ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004ccd0 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004ccd4 BLTU
        if S.R29 < S.R13 then S.pc = 0x4d948 else S.pc = 0x4ccd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccc8] = 4

EsoDoom.AotBlocks[0x4cccc] = function(S)
        -- 0x0004cccc ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004ccd0 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004ccd4 BLTU
        if S.R29 < S.R13 then S.pc = 0x4d948 else S.pc = 0x4ccd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cccc] = 3

EsoDoom.AotBlocks[0x4ccd8] = function(S)
        -- 0x0004ccd8 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ccdc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cce0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cce4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cce8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004ccec BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cef8 else S.pc = 0x4ccf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccd8] = 6

EsoDoom.AotBlocks[0x4ccec] = function(S)
        -- 0x0004ccec BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cef8 else S.pc = 0x4ccf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccec] = 1

EsoDoom.AotBlocks[0x4ccf0] = function(S)
        -- 0x0004ccf0 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004ccf4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004ccf8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004ccfc ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004cd00 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cd04 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004cd08 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cd0c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004cd10 ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cd14 BGEU
        if S.R29 >= S.R13 then S.pc = 0x4ccec else S.pc = 0x4cd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ccf0] = 10

EsoDoom.AotBlocks[0x4cd00] = function(S)
        -- 0x0004cd00 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cd04 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004cd08 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cd0c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004cd10 ADDI
        S.R13 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cd14 BGEU
        if S.R29 >= S.R13 then S.pc = 0x4ccec else S.pc = 0x4cd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd00] = 6

EsoDoom.AotBlocks[0x4cd18] = function(S)
        -- 0x0004cd18 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cd1c AUIPC
        S.R11 = 0x67d1c
        -- 0x0004cd20 ADDI
        S.R11 = BitAnd((S.R11 + (-872)), 0xFFFFFFFF)
        -- 0x0004cd24 SW
        S.mem[(S.R2 + (28))] = S.R28
        -- 0x0004cd28 SW
        S.mem[(S.R2 + (16))] = S.R17
        -- 0x0004cd2c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004cd30 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0004cd34 SW
        S.mem[(S.R2 + (0))] = S.R6
        -- 0x0004cd38 SW
        S.mem[(S.R2 + (48))] = S.R15
        -- 0x0004cd3c JAL
        S.R1 = 0x4cd40
        S.pc = 0x5421c
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd18] = 10

EsoDoom.AotBlocks[0x4cd2c] = function(S)
        -- 0x0004cd2c SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004cd30 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0004cd34 SW
        S.mem[(S.R2 + (0))] = S.R6
        -- 0x0004cd38 SW
        S.mem[(S.R2 + (48))] = S.R15
        -- 0x0004cd3c JAL
        S.R1 = 0x4cd40
        S.pc = 0x5421c
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd2c] = 5

EsoDoom.AotBlocks[0x4cd40] = function(S)
        -- 0x0004cd40 LW
        S.R6 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cd44 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004cd48 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004cd4c LW
        S.R17 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004cd50 LW
        S.R28 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004cd54 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004cd58 ADDI
        S.R29 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cd5c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4cf0c else S.pc = 0x4cd60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd40] = 8

EsoDoom.AotBlocks[0x4cd60] = function(S)
        -- 0x0004cd60 LW
        S.R13 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004cd64 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cd68 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004cd6c SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004cd70 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cd74 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004cd78 BGEU
        if S.R29 >= S.R11 then S.pc = 0x4d454 else S.pc = 0x4cd7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd60] = 7

EsoDoom.AotBlocks[0x4cd7c] = function(S)
        -- 0x0004cd7c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004cd80 ADDI
        S.R13 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004cd84 BEQ
        if S.R15 == S.R13 then S.pc = 0x4cea4 else S.pc = 0x4cd88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd7c] = 3

EsoDoom.AotBlocks[0x4cd88] = function(S)
        -- 0x0004cd88 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004cd8c ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cd90 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cd94 SUB
        S.R25 = BitAnd((S.R30 - S.R29), 0xFFFFFFFF)
        -- 0x0004cd98 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cd9c BEQ
        if S.R16 == S.R0 then S.pc = 0x4cda4 else S.pc = 0x4cda0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd88] = 6

EsoDoom.AotBlocks[0x4cd94] = function(S)
        -- 0x0004cd94 SUB
        S.R25 = BitAnd((S.R30 - S.R29), 0xFFFFFFFF)
        -- 0x0004cd98 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004cd9c BEQ
        if S.R16 == S.R0 then S.pc = 0x4cda4 else S.pc = 0x4cda0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cd94] = 3

EsoDoom.AotBlocks[0x4cda0] = function(S)
        -- 0x0004cda0 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cda4 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004cda8 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cdac BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cdb4 else S.pc = 0x4cdb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cda0] = 4

EsoDoom.AotBlocks[0x4cda4] = function(S)
        -- 0x0004cda4 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004cda8 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004cdac BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4cdb4 else S.pc = 0x4cdb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cda4] = 3

EsoDoom.AotBlocks[0x4cdb0] = function(S)
        -- 0x0004cdb0 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004cdb4 OP_FP
        S.fpu.op_fp(15, 0, 14, 1, 105)
        -- 0x0004cdb8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cdbc FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cdc0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cdc4 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cdc8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ce04 else S.pc = 0x4cdcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdb0] = 7

EsoDoom.AotBlocks[0x4cdb4] = function(S)
        -- 0x0004cdb4 OP_FP
        S.fpu.op_fp(15, 0, 14, 1, 105)
        -- 0x0004cdb8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004cdbc FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cdc0 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cdc4 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cdc8 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ce04 else S.pc = 0x4cdcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdb4] = 6

EsoDoom.AotBlocks[0x4cdcc] = function(S)
        -- 0x0004cdcc ADDI
        S.R10 = BitAnd((S.R15 + (-9)), 0xFFFFFFFF)
        -- 0x0004cdd0 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cdd4 AUIPC
        S.R11 = 0x47cdd4
        -- 0x0004cdd8 ADDI
        S.R11 = BitAnd((S.R11 + (-916)), 0xFFFFFFFF)
        -- 0x0004cddc ADD
        S.R11 = BitAnd((S.R11 + S.R10), 0xFFFFFFFF)
        -- 0x0004cde0 FLD
        S.fpu.fld(14, S.R11 + (0))
        -- 0x0004cde4 OP_FP
        S.fpu.op_fp(15, 0, 6, 1, 105)
        -- 0x0004cde8 OP_FP
        S.fpu.op_fp(13, 0, 14, 1, 105)
        -- 0x0004cdec ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004cdf0 FMADD
        S.fpu.fmadd(15, 7, 13, 14, 1, 15)
        -- 0x0004cdf4 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cdf8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cdfc LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ce00 BLT
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cf6c else S.pc = 0x4ce04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cdcc] = 14

EsoDoom.AotBlocks[0x4ce04] = function(S)
        -- 0x0004ce04 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ce08 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004ce0c BEQ
        if S.R25 == S.R0 then S.pc = 0x4d5a8 else S.pc = 0x4ce10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce04] = 3

EsoDoom.AotBlocks[0x4ce10] = function(S)
        -- 0x0004ce10 BGE
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d574 else S.pc = 0x4ce14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce10] = 1

EsoDoom.AotBlocks[0x4ce14] = function(S)
        -- 0x0004ce14 ADDI
        S.R11 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004ce18 BGE
        do local a = S.R11; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4dbf8 else S.pc = 0x4ce1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce14] = 2

EsoDoom.AotBlocks[0x4ce1c] = function(S)
        -- 0x0004ce1c ADDI
        S.R11 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0004ce20 SUB
        S.R11 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x0004ce24 BLT
        do local a = S.R11; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cf6c else S.pc = 0x4ce28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce1c] = 3

EsoDoom.AotBlocks[0x4ce28] = function(S)
        -- 0x0004ce28 ADDI
        S.R15 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004ce2c SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0004ce30 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce34 AUIPC
        S.R14 = 0x47ce34
        -- 0x0004ce38 ADDI
        S.R14 = BitAnd((S.R14 + (-1012)), 0xFFFFFFFF)
        -- 0x0004ce3c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004ce40 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ce44 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004ce48 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004ce4c FLD
        S.fpu.fld(15, S.R13 + (0))
        -- 0x0004ce50 SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x0004ce54 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce58 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce5c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004ce60 FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x0004ce64 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004ce68 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004ce6c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce70 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ce74 BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce80 else S.pc = 0x4ce78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce28] = 20

EsoDoom.AotBlocks[0x4ce30] = function(S)
        -- 0x0004ce30 SLLI
        S.R13 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce34 AUIPC
        S.R14 = 0x47ce34
        -- 0x0004ce38 ADDI
        S.R14 = BitAnd((S.R14 + (-1012)), 0xFFFFFFFF)
        -- 0x0004ce3c ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004ce40 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004ce44 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004ce48 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004ce4c FLD
        S.fpu.fld(15, S.R13 + (0))
        -- 0x0004ce50 SUB
        S.R15 = BitAnd((S.R25 - S.R15), 0xFFFFFFFF)
        -- 0x0004ce54 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004ce58 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce5c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004ce60 FLD
        S.fpu.fld(14, S.R14 + (0))
        -- 0x0004ce64 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004ce68 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004ce6c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004ce70 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ce74 BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce80 else S.pc = 0x4ce78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce30] = 18

EsoDoom.AotBlocks[0x4ce74] = function(S)
        -- 0x0004ce74 BEQ
        if S.R9 == S.R0 then S.pc = 0x4ce80 else S.pc = 0x4ce78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce74] = 1

EsoDoom.AotBlocks[0x4ce78] = function(S)
        -- 0x0004ce78 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004ce7c SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0004ce80 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4ce88 else S.pc = 0x4ce84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce78] = 3

EsoDoom.AotBlocks[0x4ce80] = function(S)
        -- 0x0004ce80 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4ce88 else S.pc = 0x4ce84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce80] = 1

EsoDoom.AotBlocks[0x4ce84] = function(S)
        -- 0x0004ce84 JAL
        S.pc = 0x4def8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce84] = 1

EsoDoom.AotBlocks[0x4ce88] = function(S)
        -- 0x0004ce88 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004ce8c LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004ce90 OP_FP
        S.fpu.op_fp(15, 1, 15, 15, 17)
        -- 0x0004ce94 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004ce98 JAL
        S.pc = 0x4ced4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ce88] = 5

EsoDoom.AotBlocks[0x4cea4] = function(S)
        -- 0x0004cea4 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cea8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ceac ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ceb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004ceb4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ceb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbe4 else S.pc = 0x4cebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cea4] = 6

EsoDoom.AotBlocks[0x4ceac] = function(S)
        -- 0x0004ceac ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ceb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004ceb4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ceb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbe4 else S.pc = 0x4cebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceac] = 4

EsoDoom.AotBlocks[0x4ceb0] = function(S)
        -- 0x0004ceb0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R31, S.R16), 0xFFFFFFFF)
        -- 0x0004ceb4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ceb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbe4 else S.pc = 0x4cebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceb0] = 3

EsoDoom.AotBlocks[0x4ceb4] = function(S)
        -- 0x0004ceb4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x0004ceb8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dbe4 else S.pc = 0x4cebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ceb4] = 2

EsoDoom.AotBlocks[0x4cebc] = function(S)
        -- 0x0004cebc LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004cec0 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004cec4 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004cec8 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004cecc BEQ
        if S.R9 == S.R0 then S.pc = 0x4ced4 else S.pc = 0x4ced0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cebc] = 5

EsoDoom.AotBlocks[0x4cecc] = function(S)
        -- 0x0004cecc BEQ
        if S.R9 == S.R0 then S.pc = 0x4ced4 else S.pc = 0x4ced0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cecc] = 1

EsoDoom.AotBlocks[0x4ced0] = function(S)
        -- 0x0004ced0 SW
        S.mem[(S.R9 + (0))] = S.R28
        -- 0x0004ced4 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0004ced8 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0004cedc FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004cee0 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0004cee4 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0004cee8 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0004ceec LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0004cef0 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004cef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ced0] = 10

EsoDoom.AotBlocks[0x4ced4] = function(S)
        -- 0x0004ced4 LW
        S.R1 = S.mem[(S.R2 + (156))] or 0
        -- 0x0004ced8 LW
        S.R8 = S.mem[(S.R2 + (152))] or 0
        -- 0x0004cedc FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004cee0 LW
        S.R9 = S.mem[(S.R2 + (148))] or 0
        -- 0x0004cee4 LW
        S.R18 = S.mem[(S.R2 + (144))] or 0
        -- 0x0004cee8 LW
        S.R19 = S.mem[(S.R2 + (140))] or 0
        -- 0x0004ceec LW
        S.R22 = S.mem[(S.R2 + (128))] or 0
        -- 0x0004cef0 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004cef4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ced4] = 9

EsoDoom.AotBlocks[0x4cef8] = function(S)
        -- 0x0004cef8 SLLI
        S.R15 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004cefc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004cf00 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004cf04 ADD
        S.R6 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004cf08 JAL
        S.pc = 0x4cd00
        return
end
EsoDoom.AotBlockInsnCounts[0x4cef8] = 5

EsoDoom.AotBlocks[0x4cf0c] = function(S)
        -- 0x0004cf0c LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004cf10 ADDI
        S.R13 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004cf14 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004cf18 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d36c else S.pc = 0x4cf1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf0c] = 4

EsoDoom.AotBlocks[0x4cf1c] = function(S)
        -- 0x0004cf1c SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004cf20 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cf24 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf28 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf2c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf30 JAL
        S.pc = 0x4cda0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf1c] = 6

EsoDoom.AotBlocks[0x4cf20] = function(S)
        -- 0x0004cf20 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004cf24 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf28 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf2c ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cf30 JAL
        S.pc = 0x4cda0
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf20] = 5

EsoDoom.AotBlocks[0x4cf34] = function(S)
        -- 0x0004cf34 LBU
        do local a = S.R17 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cf38 ADDI
        S.R11 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004cf3c ADDI
        S.R6 = BitAnd((S.R17 + (1)), 0xFFFFFFFF)
        -- 0x0004cf40 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xdf)
        -- 0x0004cf44 BEQ
        if S.R15 == S.R11 then S.pc = 0x4da20 else S.pc = 0x4cf48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf34] = 5

EsoDoom.AotBlocks[0x4cf48] = function(S)
        -- 0x0004cf48 SW
        S.mem[(S.R2 + (76))] = S.R6
        -- 0x0004cf4c LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004cf50 ADDI
        S.R17 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004cf54 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0004cf58 BEQ
        if S.R15 == S.R14 then S.pc = 0x4cf48 else S.pc = 0x4cf5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf48] = 5

EsoDoom.AotBlocks[0x4cf5c] = function(S)
        -- 0x0004cf5c BEQ
        if S.R15 == S.R0 then S.pc = 0x4d8b4 else S.pc = 0x4cf60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf5c] = 1

EsoDoom.AotBlocks[0x4cf60] = function(S)
        -- 0x0004cf60 SW
        S.mem[(S.R2 + (132))] = S.R21
        -- 0x0004cf64 ADDI
        S.R20 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cf68 JAL
        S.pc = 0x4cccc
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf60] = 3

EsoDoom.AotBlocks[0x4cf6c] = function(S)
        -- 0x0004cf6c SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004cf70 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004cf74 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d4f0 else S.pc = 0x4cf78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf6c] = 3

EsoDoom.AotBlocks[0x4cf78] = function(S)
        -- 0x0004cf78 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004cf7c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffff0)
        -- 0x0004cf80 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4db54 else S.pc = 0x4cf84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf78] = 3

EsoDoom.AotBlocks[0x4cf84] = function(S)
        -- 0x0004cf84 ADDI
        S.R11 = BitAnd((S.R0 + (308)), 0xFFFFFFFF)
        -- 0x0004cf88 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4dc2c else S.pc = 0x4cf8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf84] = 2

EsoDoom.AotBlocks[0x4cf8c] = function(S)
        -- 0x0004cf8c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004cf90 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004cf94 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cf9c else S.pc = 0x4cf98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf8c] = 3

EsoDoom.AotBlocks[0x4cf98] = function(S)
        -- 0x0004cf98 JAL
        S.pc = 0x4dfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf98] = 1

EsoDoom.AotBlocks[0x4cf9c] = function(S)
        -- 0x0004cf9c AUIPC
        S.R28 = 0x47cf9c
        -- 0x0004cfa0 ADDI
        S.R28 = BitAnd((S.R28 + (-1412)), 0xFFFFFFFF)
        -- 0x0004cfa4 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cfa8 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cfac ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004cfb0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004cfb4 ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004cfb8 BEQ
        if S.R16 == S.R0 then S.pc = 0x4cfcc else S.pc = 0x4cfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cf9c] = 8

EsoDoom.AotBlocks[0x4cfb4] = function(S)
        -- 0x0004cfb4 ANDI
        S.R16 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004cfb8 BEQ
        if S.R16 == S.R0 then S.pc = 0x4cfcc else S.pc = 0x4cfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfb4] = 2

EsoDoom.AotBlocks[0x4cfbc] = function(S)
        -- 0x0004cfbc FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004cfc0 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004cfc4 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004cfc8 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004cfcc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004cfd0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cfd4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004cfd8 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cfb4 else S.pc = 0x4cfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfbc] = 8

EsoDoom.AotBlocks[0x4cfcc] = function(S)
        -- 0x0004cfcc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004cfd0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004cfd4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004cfd8 BNE
        if S.R15 ~= S.R6 then S.pc = 0x4cfb4 else S.pc = 0x4cfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfcc] = 4

EsoDoom.AotBlocks[0x4cfdc] = function(S)
        -- 0x0004cfdc LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004cfe0 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004cfe4 LUI
        S.R15 = 0xfcb00000
        -- 0x0004cfe8 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cfec ADD
        S.R19 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0004cff0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cff4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cff8 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cffc FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d000 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004d004 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d008 LUI
        S.R16 = 0x7ca00000
        -- 0x0004d00c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004d010 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d014 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d018 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d01c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004d020 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d024 BLTU
        if S.R16 < S.R15 then S.pc = 0x4dc2c else S.pc = 0x4d028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfdc] = 19

EsoDoom.AotBlocks[0x4cfe4] = function(S)
        -- 0x0004cfe4 LUI
        S.R15 = 0xfcb00000
        -- 0x0004cfe8 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004cfec ADD
        S.R19 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0004cff0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004cff4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004cff8 ADD
        S.R28 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x0004cffc FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d000 FLD
        S.fpu.fld(15, S.R28 + (0))
        -- 0x0004d004 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d008 LUI
        S.R16 = 0x7ca00000
        -- 0x0004d00c OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004d010 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d014 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d018 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d01c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004d020 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d024 BLTU
        if S.R16 < S.R15 then S.pc = 0x4dc2c else S.pc = 0x4d028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4cfe4] = 17

EsoDoom.AotBlocks[0x4d028] = function(S)
        -- 0x0004d028 LUI
        S.R16 = 0x7c900000
        -- 0x0004d02c BGEU
        if S.R16 >= S.R15 then S.pc = 0x4deb0 else S.pc = 0x4d030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d028] = 2

EsoDoom.AotBlocks[0x4d030] = function(S)
        -- 0x0004d030 LUI
        S.R19 = 0x7ff00000
        -- 0x0004d034 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0004d038 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d03c SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004d040 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d044 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d048 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004d04c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004d050 JAL
        S.R1 = 0x4d054
        S.pc = 0x57848
        return
end
EsoDoom.AotBlockInsnCounts[0x4d030] = 9

EsoDoom.AotBlocks[0x4d03c] = function(S)
        -- 0x0004d03c SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004d040 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d044 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d048 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004d04c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004d050 JAL
        S.R1 = 0x4d054
        S.pc = 0x57848
        return
end
EsoDoom.AotBlockInsnCounts[0x4d03c] = 6

EsoDoom.AotBlocks[0x4d040] = function(S)
        -- 0x0004d040 ADDI
        S.R11 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d044 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d048 SW
        S.mem[(S.R2 + (24))] = S.R29
        -- 0x0004d04c SW
        S.mem[(S.R2 + (0))] = S.R30
        -- 0x0004d050 JAL
        S.R1 = 0x4d054
        S.pc = 0x57848
        return
end
EsoDoom.AotBlockInsnCounts[0x4d040] = 5

EsoDoom.AotBlocks[0x4d054] = function(S)
        -- 0x0004d054 SW
        S.mem[(S.R2 + (48))] = S.R10
        -- 0x0004d058 BEQ
        if S.R10 == S.R0 then S.pc = 0x4dc2c else S.pc = 0x4d05c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d054] = 2

EsoDoom.AotBlocks[0x4d05c] = function(S)
        -- 0x0004d05c XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R25, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004d060 LW
        S.R29 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d064 LW
        S.R30 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d068 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004d06c AND
        S.R15 = EsoDoom.BitAnd(S.R25, S.R15)
        -- 0x0004d070 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0004d074 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d078 SUB
        S.R12 = BitAnd((S.R29 - S.R30), 0xFFFFFFFF)
        -- 0x0004d07c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004d080 AND
        S.R14 = EsoDoom.BitAnd(S.R12, S.R14)
        -- 0x0004d084 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004d088 SLTU
        S.R14 = (S.R0 < S.R15) and 1 or 0
        -- 0x0004d08c SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0004d090 SW
        S.mem[(S.R2 + (120))] = S.R24
        -- 0x0004d094 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004d098 SW
        S.mem[(S.R2 + (112))] = S.R26
        -- 0x0004d09c SW
        S.mem[(S.R2 + (108))] = S.R27
        -- 0x0004d0a0 SW
        S.mem[(S.R2 + (56))] = S.R14
        -- 0x0004d0a4 SW
        S.mem[(S.R2 + (60))] = S.R15
        -- 0x0004d0a8 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d0ac ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d0b0 LW
        S.R20 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d0b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d0b8 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x0004d0bc JAL
        S.R1 = 0x4d0c0
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x4d05c] = 25

EsoDoom.AotBlocks[0x4d0b0] = function(S)
        -- 0x0004d0b0 LW
        S.R20 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d0b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d0b8 LW
        S.R11 = S.mem[(S.R20 + (4))] or 0
        -- 0x0004d0bc JAL
        S.R1 = 0x4d0c0
        S.pc = 0x57610
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0b0] = 4

EsoDoom.AotBlocks[0x4d0c0] = function(S)
        -- 0x0004d0c0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d0c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d788 else S.pc = 0x4d0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0c0] = 2

EsoDoom.AotBlocks[0x4d0c8] = function(S)
        -- 0x0004d0c8 LW
        S.R12 = S.mem[(S.R20 + (16))] or 0
        -- 0x0004d0cc ADDI
        S.R11 = BitAnd((S.R20 + (12)), 0xFFFFFFFF)
        -- 0x0004d0d0 ADDI
        S.R10 = BitAnd((S.R10 + (12)), 0xFFFFFFFF)
        -- 0x0004d0d4 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004d0d8 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004d0dc JAL
        S.R1 = 0x4d0e0
        S.pc = 0x549a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0c8] = 6

EsoDoom.AotBlocks[0x4d0e0] = function(S)
        -- 0x0004d0e0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d0e4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d0e8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d0ec ADDI
        S.R12 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004d0f0 ADDI
        S.R11 = BitAnd((S.R2 + (84)), 0xFFFFFFFF)
        -- 0x0004d0f4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d0f8 JAL
        S.R1 = 0x4d0fc
        S.pc = 0x58608
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0e0] = 7

EsoDoom.AotBlocks[0x4d0fc] = function(S)
        -- 0x0004d0fc SW
        S.mem[(S.R2 + (80))] = S.R10
        -- 0x0004d100 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d6fc else S.pc = 0x4d104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d0fc] = 2

EsoDoom.AotBlocks[0x4d104] = function(S)
        -- 0x0004d104 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d108 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d10c JAL
        S.R1 = 0x4d110
        S.pc = 0x57b24
        return
end
EsoDoom.AotBlockInsnCounts[0x4d104] = 3

EsoDoom.AotBlocks[0x4d110] = function(S)
        -- 0x0004d110 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d114 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d788 else S.pc = 0x4d118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d110] = 2

EsoDoom.AotBlocks[0x4d118] = function(S)
        -- 0x0004d118 LW
        S.R15 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004d11c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d808 else S.pc = 0x4d120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d118] = 2

EsoDoom.AotBlocks[0x4d120] = function(S)
        -- 0x0004d120 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d124 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d128 ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d12c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d130 LW
        S.R11 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004d134 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d138 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d13c ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0004d140 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d144 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d148 ADDI
        S.R11 = BitAnd((S.R0 + (-1022)), 0xFFFFFFFF)
        -- 0x0004d14c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d7d8 else S.pc = 0x4d150 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d120] = 12

EsoDoom.AotBlocks[0x4d12c] = function(S)
        -- 0x0004d12c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d130 LW
        S.R11 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004d134 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d138 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d13c ADDI
        S.R14 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x0004d140 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d144 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d148 ADDI
        S.R11 = BitAnd((S.R0 + (-1022)), 0xFFFFFFFF)
        -- 0x0004d14c BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d7d8 else S.pc = 0x4d150 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d12c] = 9

EsoDoom.AotBlocks[0x4d150] = function(S)
        -- 0x0004d150 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0004d154 ADDI
        S.R10 = BitAnd((S.R0 + (-1053)), 0xFFFFFFFF)
        -- 0x0004d158 SUB
        S.R14 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x0004d15c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d818 else S.pc = 0x4d160 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d150] = 4

EsoDoom.AotBlocks[0x4d160] = function(S)
        -- 0x0004d160 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d164 SLL
        S.R26 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004d168 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d16c ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004d170 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d174 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d178 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004d17c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d180 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d188 else S.pc = 0x4d184 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d160] = 9

EsoDoom.AotBlocks[0x4d16c] = function(S)
        -- 0x0004d16c ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004d170 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d174 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d178 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004d17c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d180 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d188 else S.pc = 0x4d184 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d16c] = 6

EsoDoom.AotBlocks[0x4d184] = function(S)
        -- 0x0004d184 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d188 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d190 else S.pc = 0x4d18c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d184] = 2

EsoDoom.AotBlocks[0x4d188] = function(S)
        -- 0x0004d188 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d190 else S.pc = 0x4d18c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d188] = 1

EsoDoom.AotBlocks[0x4d18c] = function(S)
        -- 0x0004d18c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d190 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d1a0 else S.pc = 0x4d194 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d18c] = 2

EsoDoom.AotBlocks[0x4d190] = function(S)
        -- 0x0004d190 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d1a0 else S.pc = 0x4d194 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d190] = 1

EsoDoom.AotBlocks[0x4d194] = function(S)
        -- 0x0004d194 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x0004d198 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0004d19c SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0004d1a0 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d1a4 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d668 else S.pc = 0x4d1a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d194] = 5

EsoDoom.AotBlocks[0x4d1a0] = function(S)
        -- 0x0004d1a0 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d1a4 BLT
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d668 else S.pc = 0x4d1a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1a0] = 2

EsoDoom.AotBlocks[0x4d1a8] = function(S)
        -- 0x0004d1a8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d6d4 else S.pc = 0x4d1ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1a8] = 1

EsoDoom.AotBlocks[0x4d1ac] = function(S)
        -- 0x0004d1ac BLT
        do local a = S.R0; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d790 else S.pc = 0x4d1b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1ac] = 1

EsoDoom.AotBlocks[0x4d1b0] = function(S)
        -- 0x0004d1b0 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d768 else S.pc = 0x4d1b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1b0] = 1

EsoDoom.AotBlocks[0x4d1b4] = function(S)
        -- 0x0004d1b4 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d1d0 else S.pc = 0x4d1b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1b4] = 1

EsoDoom.AotBlocks[0x4d1b8] = function(S)
        -- 0x0004d1b8 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d1bc ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d1c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d1c4 JAL
        S.R1 = 0x4d1c8
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1b8] = 4

EsoDoom.AotBlocks[0x4d1c8] = function(S)
        -- 0x0004d1c8 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d1cc BEQ
        if S.R10 == S.R0 then S.pc = 0x4d788 else S.pc = 0x4d1d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1c8] = 2

EsoDoom.AotBlocks[0x4d1d0] = function(S)
        -- 0x0004d1d0 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d1d4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d1d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d1dc JAL
        S.R1 = 0x4d1e0
        S.pc = 0x5821c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1d0] = 4

EsoDoom.AotBlocks[0x4d1e0] = function(S)
        -- 0x0004d1e0 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d1e4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d788 else S.pc = 0x4d1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1e0] = 2

EsoDoom.AotBlocks[0x4d1e8] = function(S)
        -- 0x0004d1e8 LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x0004d1ec ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d1f0 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0004d1f4 ADDI
        S.R20 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d1f8 JAL
        S.R1 = 0x4d1fc
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1e8] = 5

EsoDoom.AotBlocks[0x4d1fc] = function(S)
        -- 0x0004d1fc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4df00 else S.pc = 0x4d200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d1fc] = 1

EsoDoom.AotBlocks[0x4d200] = function(S)
        -- 0x0004d200 ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004d204 BEQ
        if S.R10 == S.R0 then S.pc = 0x4de38 else S.pc = 0x4d208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d200] = 2

EsoDoom.AotBlocks[0x4d208] = function(S)
        -- 0x0004d208 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d20c ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d210 SW
        S.mem[(S.R2 + (16))] = S.R19
        -- 0x0004d214 JAL
        S.R1 = 0x4d218
        S.pc = 0x58758
        return
end
EsoDoom.AotBlockInsnCounts[0x4d208] = 4

EsoDoom.AotBlocks[0x4d218] = function(S)
        -- 0x0004d218 AUIPC
        S.R15 = 0x491218
        -- 0x0004d21c ADDI
        S.R15 = BitAnd((S.R15 + (680)), 0xFFFFFFFF)
        -- 0x0004d220 FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d224 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d228 OP_FP
        S.fpu.op_fp(14, 0, 10, 15, 81)
        -- 0x0004d22c BEQ
        if S.R14 == S.R0 then S.pc = 0x4d7e4 else S.pc = 0x4d230 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d218] = 6

EsoDoom.AotBlocks[0x4d230] = function(S)
        -- 0x0004d230 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d830 else S.pc = 0x4d234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d230] = 1

EsoDoom.AotBlocks[0x4d234] = function(S)
        -- 0x0004d234 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4daec else S.pc = 0x4d238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d234] = 1

EsoDoom.AotBlocks[0x4d238] = function(S)
        -- 0x0004d238 SLLI
        S.R14 = BitAnd((S.R15 * 4096), 0xFFFFFFFF)
        -- 0x0004d23c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4da00 else S.pc = 0x4d240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d238] = 2

EsoDoom.AotBlocks[0x4d240] = function(S)
        -- 0x0004d240 AUIPC
        S.R14 = 0x491240
        -- 0x0004d244 FLD
        S.fpu.fld(15, S.R14 + (624))
        -- 0x0004d248 OP_FP
        S.fpu.op_fp(14, 1, 10, 15, 81)
        -- 0x0004d24c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dd8c else S.pc = 0x4d250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d240] = 4

EsoDoom.AotBlocks[0x4d250] = function(S)
        -- 0x0004d250 AUIPC
        S.R14 = 0x491250
        -- 0x0004d254 FLD
        S.fpu.fld(15, S.R14 + (600))
        -- 0x0004d258 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x0004d25c OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d260 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d264 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d268 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d26c LUI
        S.R13 = 0x7ff00000
        -- 0x0004d270 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0004d274 LUI
        S.R12 = 0x7fe00000
        -- 0x0004d278 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d27c ADDI
        S.R27 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d280 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d8c0 else S.pc = 0x4d284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d250] = 13

EsoDoom.AotBlocks[0x4d264] = function(S)
        -- 0x0004d264 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d268 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d26c LUI
        S.R13 = 0x7ff00000
        -- 0x0004d270 AND
        S.R14 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0004d274 LUI
        S.R12 = 0x7fe00000
        -- 0x0004d278 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d27c ADDI
        S.R27 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d280 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d8c0 else S.pc = 0x4d284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d264] = 8

EsoDoom.AotBlocks[0x4d284] = function(S)
        -- 0x0004d284 LUI
        S.R15 = 0x6a00000
        -- 0x0004d288 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004d28c BGEU
        if S.R14 >= S.R15 then S.pc = 0x4d2e8 else S.pc = 0x4d290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d284] = 3

EsoDoom.AotBlocks[0x4d290] = function(S)
        -- 0x0004d290 LW
        S.R15 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004d294 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d2e8 else S.pc = 0x4d298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d290] = 2

EsoDoom.AotBlocks[0x4d298] = function(S)
        -- 0x0004d298 AUIPC
        S.R15 = 0x491298
        -- 0x0004d29c ADDI
        S.R15 = BitAnd((S.R15 + (560)), 0xFFFFFFFF)
        -- 0x0004d2a0 FLD
        S.fpu.fld(14, S.R15 + (0))
        -- 0x0004d2a4 OP_FP
        S.fpu.op_fp(15, 0, 15, 14, 81)
        -- 0x0004d2a8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d2dc else S.pc = 0x4d2ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d298] = 5

EsoDoom.AotBlocks[0x4d2ac] = function(S)
        -- 0x0004d2ac OP_FP
        S.fpu.op_fp(15, 1, 15, 1, 97)
        -- 0x0004d2b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d2b8 else S.pc = 0x4d2b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2ac] = 2

EsoDoom.AotBlocks[0x4d2b4] = function(S)
        -- 0x0004d2b4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d2b8 OP_FP
        S.fpu.op_fp(15, 0, 15, 1, 105)
        -- 0x0004d2bc FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2c0 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d2cc else S.pc = 0x4d2c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2b4] = 4

EsoDoom.AotBlocks[0x4d2b8] = function(S)
        -- 0x0004d2b8 OP_FP
        S.fpu.op_fp(15, 0, 15, 1, 105)
        -- 0x0004d2bc FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2c0 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d2cc else S.pc = 0x4d2c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2b8] = 3

EsoDoom.AotBlocks[0x4d2c4] = function(S)
        -- 0x0004d2c4 OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d2c8 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d2cc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d2d0 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d2d4 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d2d8 ADDI
        S.R27 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d2dc LUI
        S.R15 = 0x6b00000
        -- 0x0004d2e0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d2e4 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d2e8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2ec SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2f0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2f4 JAL
        S.R1 = 0x4d2f8
        S.pc = 0x58454
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2c4] = 13

EsoDoom.AotBlocks[0x4d2cc] = function(S)
        -- 0x0004d2cc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d2d0 LW
        S.R16 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d2d4 ADDI
        S.R26 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d2d8 ADDI
        S.R27 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d2dc LUI
        S.R15 = 0x6b00000
        -- 0x0004d2e0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d2e4 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d2e8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2ec SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2f0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2f4 JAL
        S.R1 = 0x4d2f8
        S.pc = 0x58454
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2cc] = 11

EsoDoom.AotBlocks[0x4d2dc] = function(S)
        -- 0x0004d2dc LUI
        S.R15 = 0x6b00000
        -- 0x0004d2e0 ADD
        S.R15 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x0004d2e4 SUB
        S.R27 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004d2e8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2ec SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2f0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2f4 JAL
        S.R1 = 0x4d2f8
        S.pc = 0x58454
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2dc] = 7

EsoDoom.AotBlocks[0x4d2e8] = function(S)
        -- 0x0004d2e8 FLD
        S.fpu.fld(10, S.R2 + (0))
        -- 0x0004d2ec SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d2f0 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d2f4 JAL
        S.R1 = 0x4d2f8
        S.pc = 0x58454
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2e8] = 4

EsoDoom.AotBlocks[0x4d2f8] = function(S)
        -- 0x0004d2f8 SW
        S.mem[(S.R2 + (40))] = S.R26
        -- 0x0004d2fc SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0004d300 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d304 FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x0004d308 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d30c FMADD
        S.fpu.fmadd(15, 7, 10, 15, 1, 14)
        -- 0x0004d310 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d314 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d318 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d31c LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d320 FLD
        S.fpu.fld(15, S.R2 + (16))
        -- 0x0004d324 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d328 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0004d32c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d338 else S.pc = 0x4d330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d2f8] = 14

EsoDoom.AotBlocks[0x4d324] = function(S)
        -- 0x0004d324 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d328 AND
        S.R15 = EsoDoom.BitAnd(S.R13, S.R15)
        -- 0x0004d32c BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d338 else S.pc = 0x4d330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d324] = 3

EsoDoom.AotBlocks[0x4d330] = function(S)
        -- 0x0004d330 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004d334 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4da74 else S.pc = 0x4d338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d330] = 2

EsoDoom.AotBlocks[0x4d338] = function(S)
        -- 0x0004d338 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d33c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d340 JAL
        S.R1 = 0x4d344
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d338] = 3

EsoDoom.AotBlocks[0x4d344] = function(S)
        -- 0x0004d344 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d348 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d34c JAL
        S.R1 = 0x4d350
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d344] = 3

EsoDoom.AotBlocks[0x4d350] = function(S)
        -- 0x0004d350 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d354 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d358 JAL
        S.R1 = 0x4d35c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d350] = 3

EsoDoom.AotBlocks[0x4d35c] = function(S)
        -- 0x0004d35c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d360 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d364 JAL
        S.R1 = 0x4d368
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d35c] = 3

EsoDoom.AotBlocks[0x4d368] = function(S)
        -- 0x0004d368 JAL
        S.pc = 0x4d0b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d368] = 1

EsoDoom.AotBlocks[0x4d36c] = function(S)
        -- 0x0004d36c SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004d370 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d374 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d378 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d37c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d380 LW
        S.R28 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d384 ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004d388 ADDI
        S.R15 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004d38c SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d390 LBU
        do local a = S.R28 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d394 BEQ
        if S.R15 == S.R13 then S.pc = 0x4da18 else S.pc = 0x4d398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d36c] = 11

EsoDoom.AotBlocks[0x4d380] = function(S)
        -- 0x0004d380 LW
        S.R28 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d384 ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004d388 ADDI
        S.R15 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004d38c SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d390 LBU
        do local a = S.R28 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d394 BEQ
        if S.R15 == S.R13 then S.pc = 0x4da18 else S.pc = 0x4d398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d380] = 6

EsoDoom.AotBlocks[0x4d398] = function(S)
        -- 0x0004d398 ADDI
        S.R13 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004d39c ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d3a0 BEQ
        if S.R15 == S.R13 then S.pc = 0x4d4dc else S.pc = 0x4d3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d398] = 3

EsoDoom.AotBlocks[0x4d3a4] = function(S)
        -- 0x0004d3a4 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d3a8 ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d3ac BLTU
        if S.R13 < S.R11 then S.pc = 0x4d4cc else S.pc = 0x4d3b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3a4] = 3

EsoDoom.AotBlocks[0x4d3b0] = function(S)
        -- 0x0004d3b0 ADDI
        S.R10 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004d3b4 LW
        S.R13 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d3b8 BNE
        if S.R15 ~= S.R10 then S.pc = 0x4d5dc else S.pc = 0x4d3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3b0] = 3

EsoDoom.AotBlocks[0x4d3bc] = function(S)
        -- 0x0004d3bc ADDI
        S.R11 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d3c0 SW
        S.mem[(S.R2 + (76))] = S.R11
        -- 0x0004d3c4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d3c8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d3cc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d3d0 BEQ
        if S.R15 == S.R10 then S.pc = 0x4d3c0 else S.pc = 0x4d3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3bc] = 6

EsoDoom.AotBlocks[0x4d3c0] = function(S)
        -- 0x0004d3c0 SW
        S.mem[(S.R2 + (76))] = S.R11
        -- 0x0004d3c4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d3c8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d3cc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d3d0 BEQ
        if S.R15 == S.R10 then S.pc = 0x4d3c0 else S.pc = 0x4d3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3c0] = 5

EsoDoom.AotBlocks[0x4d3d4] = function(S)
        -- 0x0004d3d4 ADDI
        S.R11 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x0004d3d8 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d3dc ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d3e0 BGEU
        if S.R10 >= S.R11 then S.pc = 0x4d5d8 else S.pc = 0x4d3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3d4] = 4

EsoDoom.AotBlocks[0x4d3e4] = function(S)
        -- 0x0004d3e4 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d3e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4d9f8 else S.pc = 0x4d3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3e4] = 2

EsoDoom.AotBlocks[0x4d3e8] = function(S)
        -- 0x0004d3e8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4d9f8 else S.pc = 0x4d3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3e8] = 1

EsoDoom.AotBlocks[0x4d3ec] = function(S)
        -- 0x0004d3ec OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R20, S.R31), 0xFFFFFFFF)
        -- 0x0004d3f0 BNE
        if S.R31 ~= S.R0 then S.pc = 0x4d8a4 else S.pc = 0x4d3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3ec] = 2

EsoDoom.AotBlocks[0x4d3f4] = function(S)
        -- 0x0004d3f4 BNE
        if S.R21 ~= S.R0 then S.pc = 0x4d654 else S.pc = 0x4d3f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3f4] = 1

EsoDoom.AotBlocks[0x4d3f8] = function(S)
        -- 0x0004d3f8 ADDI
        S.R14 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0004d3fc BEQ
        if S.R15 == S.R14 then S.pc = 0x4db8c else S.pc = 0x4d400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d3f8] = 2

EsoDoom.AotBlocks[0x4d400] = function(S)
        -- 0x0004d400 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d64c else S.pc = 0x4d404 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d400] = 1

EsoDoom.AotBlocks[0x4d404] = function(S)
        -- 0x0004d404 ADDI
        S.R14 = BitAnd((S.R0 + (73)), 0xFFFFFFFF)
        -- 0x0004d408 BEQ
        if S.R15 == S.R14 then S.pc = 0x4db8c else S.pc = 0x4d40c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d404] = 2

EsoDoom.AotBlocks[0x4d40c] = function(S)
        -- 0x0004d40c ADDI
        S.R14 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0004d410 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d654 else S.pc = 0x4d414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d40c] = 2

EsoDoom.AotBlocks[0x4d414] = function(S)
        -- 0x0004d414 ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004d418 AUIPC
        S.R11 = 0x6a418
        -- 0x0004d41c ADDI
        S.R11 = BitAnd((S.R11 + (1056)), 0xFFFFFFFF)
        -- 0x0004d420 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004d424 JAL
        S.R1 = 0x4d428
        S.pc = 0x5730c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d414] = 5

EsoDoom.AotBlocks[0x4d428] = function(S)
        -- 0x0004d428 BEQ
        if S.R10 == S.R0 then S.pc = 0x4db2c else S.pc = 0x4d42c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d428] = 1

EsoDoom.AotBlocks[0x4d42c] = function(S)
        -- 0x0004d42c LW
        S.R14 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d430 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x0004d434 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d438 BEQ
        if S.R14 == S.R15 then S.pc = 0x4debc else S.pc = 0x4d43c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d42c] = 4

EsoDoom.AotBlocks[0x4d43c] = function(S)
        -- 0x0004d43c AUIPC
        S.R10 = 0x6543c
        -- 0x0004d440 ADDI
        S.R10 = BitAnd((S.R10 + (1760)), 0xFFFFFFFF)
        -- 0x0004d444 JAL
        S.R1 = 0x4d448
        S.pc = 0x54cd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d43c] = 3

EsoDoom.AotBlocks[0x4d448] = function(S)
        -- 0x0004d448 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x0004d44c LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d450 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d448] = 3

EsoDoom.AotBlocks[0x4d454] = function(S)
        -- 0x0004d454 ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d458 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d45c ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d460 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d464 ADDI
        S.R13 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d468 BEQ
        if S.R11 == S.R0 then S.pc = 0x4e0f8 else S.pc = 0x4d46c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d454] = 6

EsoDoom.AotBlocks[0x4d45c] = function(S)
        -- 0x0004d45c ADDI
        S.R29 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d460 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d464 ADDI
        S.R13 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d468 BEQ
        if S.R11 == S.R0 then S.pc = 0x4e0f8 else S.pc = 0x4d46c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d45c] = 4

EsoDoom.AotBlocks[0x4d46c] = function(S)
        -- 0x0004d46c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d470 ADD
        S.R30 = BitAnd((S.R30 + S.R13), 0xFFFFFFFF)
        -- 0x0004d474 BEQ
        if S.R13 == S.R12 then S.pc = 0x4e1b4 else S.pc = 0x4d478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d46c] = 3

EsoDoom.AotBlocks[0x4d478] = function(S)
        -- 0x0004d478 ADD
        S.R31 = BitAnd((S.R16 + S.R31), 0xFFFFFFFF)
        -- 0x0004d47c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d480 ADDI
        S.R5 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004d484 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d488 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004d48c BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e100 else S.pc = 0x4d490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d478] = 6

EsoDoom.AotBlocks[0x4d484] = function(S)
        -- 0x0004d484 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d488 ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004d48c BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e100 else S.pc = 0x4d490 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d484] = 3

EsoDoom.AotBlocks[0x4d490] = function(S)
        -- 0x0004d490 SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004d494 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004d498 SLLI
        S.R14 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004d49c BNE
        if S.R31 ~= S.R16 then S.pc = 0x4d484 else S.pc = 0x4d4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d490] = 4

EsoDoom.AotBlocks[0x4d49c] = function(S)
        -- 0x0004d49c BNE
        if S.R31 ~= S.R16 then S.pc = 0x4d484 else S.pc = 0x4d4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d49c] = 1

EsoDoom.AotBlocks[0x4d4a0] = function(S)
        -- 0x0004d4a0 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d4a4 ADDI
        S.R16 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d4a8 BGE
        do local a = S.R13; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e1bc else S.pc = 0x4d4ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4a0] = 3

EsoDoom.AotBlocks[0x4d4ac] = function(S)
        -- 0x0004d4ac ADDI
        S.R15 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004d4b0 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d4b4 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d9bc else S.pc = 0x4d4b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4ac] = 3

EsoDoom.AotBlocks[0x4d4b8] = function(S)
        -- 0x0004d4b8 SLLI
        S.R15 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004d4bc ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004d4c0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004d4c4 ADD
        S.R6 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004d4c8 JAL
        S.pc = 0x4d9bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4b8] = 5

EsoDoom.AotBlocks[0x4d4cc] = function(S)
        -- 0x0004d4cc LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d4d0 SW
        S.mem[(S.R2 + (76))] = S.R28
        -- 0x0004d4d4 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d4d8 JAL
        S.pc = 0x4d3e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4cc] = 4

EsoDoom.AotBlocks[0x4d4dc] = function(S)
        -- 0x0004d4dc ADDI
        S.R23 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d4e0 ADDI
        S.R15 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004d4e4 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d4e8 LBU
        do local a = S.R28 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d4ec JAL
        S.pc = 0x4d3a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4dc] = 5

EsoDoom.AotBlocks[0x4d4e0] = function(S)
        -- 0x0004d4e0 ADDI
        S.R15 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004d4e4 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d4e8 LBU
        do local a = S.R28 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d4ec JAL
        S.pc = 0x4d3a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4e0] = 4

EsoDoom.AotBlocks[0x4d4f0] = function(S)
        -- 0x0004d4f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d03c else S.pc = 0x4d4f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4f0] = 1

EsoDoom.AotBlocks[0x4d4f4] = function(S)
        -- 0x0004d4f4 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0004d4f8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004d4fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004d500 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4dd54 else S.pc = 0x4d504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d4f4] = 4

EsoDoom.AotBlocks[0x4d504] = function(S)
        -- 0x0004d504 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0004d508 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4de1c else S.pc = 0x4d50c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d504] = 2

EsoDoom.AotBlocks[0x4d50c] = function(S)
        -- 0x0004d50c ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x10)
        -- 0x0004d510 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004d514 BEQ
        if S.R11 == S.R0 then S.pc = 0x4d520 else S.pc = 0x4d518 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d50c] = 3

EsoDoom.AotBlocks[0x4d518] = function(S)
        -- 0x0004d518 ADDI
        S.R11 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004d51c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004d520 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d524 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d528 AUIPC
        S.R11 = 0x47c528
        -- 0x0004d52c ADDI
        S.R11 = BitAnd((S.R11 + (296)), 0xFFFFFFFF)
        -- 0x0004d530 JAL
        S.pc = 0x4d53c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d518] = 7

EsoDoom.AotBlocks[0x4d520] = function(S)
        -- 0x0004d520 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d524 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d528 AUIPC
        S.R11 = 0x47c528
        -- 0x0004d52c ADDI
        S.R11 = BitAnd((S.R11 + (296)), 0xFFFFFFFF)
        -- 0x0004d530 JAL
        S.pc = 0x4d53c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d520] = 5

EsoDoom.AotBlocks[0x4d534] = function(S)
        -- 0x0004d534 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d538 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d53c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d540 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d554 else S.pc = 0x4d544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d534] = 4

EsoDoom.AotBlocks[0x4d53c] = function(S)
        -- 0x0004d53c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d540 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d554 else S.pc = 0x4d544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d53c] = 2

EsoDoom.AotBlocks[0x4d544] = function(S)
        -- 0x0004d544 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d548 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d54c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d550 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d534 else S.pc = 0x4d554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d544] = 4

EsoDoom.AotBlocks[0x4d54c] = function(S)
        -- 0x0004d54c ANDI
        S.R10 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0004d550 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d534 else S.pc = 0x4d554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d54c] = 2

EsoDoom.AotBlocks[0x4d554] = function(S)
        -- 0x0004d554 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d558 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004d55c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0004d560 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004d564 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d568 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4d56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d554] = 6

EsoDoom.AotBlocks[0x4d560] = function(S)
        -- 0x0004d560 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004d564 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d568 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dda4 else S.pc = 0x4d56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d560] = 3

EsoDoom.AotBlocks[0x4d56c] = function(S)
        -- 0x0004d56c ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004d570 JAL
        S.pc = 0x4d54c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d56c] = 2

EsoDoom.AotBlocks[0x4d574] = function(S)
        -- 0x0004d574 ADDI
        S.R11 = BitAnd((S.R0 + (-22)), 0xFFFFFFFF)
        -- 0x0004d578 BLT
        do local a = S.R25; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4cf6c else S.pc = 0x4d57c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d574] = 2

EsoDoom.AotBlocks[0x4d57c] = function(S)
        -- 0x0004d57c SUB
        S.R14 = BitAnd((S.R29 - S.R30), 0xFFFFFFFF)
        -- 0x0004d580 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0004d584 AUIPC
        S.R15 = 0x47c584
        -- 0x0004d588 ADDI
        S.R15 = BitAnd((S.R15 + (1212)), 0xFFFFFFFF)
        -- 0x0004d58c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004d590 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004d594 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d598 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004d59c FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004d5a0 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004d5a4 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d5a8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d5ac LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d5b0 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d57c] = 14

EsoDoom.AotBlocks[0x4d5a8] = function(S)
        -- 0x0004d5a8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d5ac LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d5b0 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5a8] = 3

EsoDoom.AotBlocks[0x4d5d8] = function(S)
        -- 0x0004d5d8 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5dc ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d5e0 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d5e4 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d5e8 ADDI
        S.R5 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d5ec ADDI
        S.R30 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d5f0 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5f4 BLTU
        if S.R30 < S.R11 then S.pc = 0x4d7c0 else S.pc = 0x4d5f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5d8] = 8

EsoDoom.AotBlocks[0x4d5dc] = function(S)
        -- 0x0004d5dc ADDI
        S.R15 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004d5e0 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d5e4 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d5e8 ADDI
        S.R5 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d5ec ADDI
        S.R30 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d5f0 ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d5f4 BLTU
        if S.R30 < S.R11 then S.pc = 0x4d7c0 else S.pc = 0x4d5f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5dc] = 7

EsoDoom.AotBlocks[0x4d5f8] = function(S)
        -- 0x0004d5f8 ADDI
        S.R10 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x0004d5fc SLLI
        S.R11 = BitAnd((S.R5 * 4), 0xFFFFFFFF)
        -- 0x0004d600 ADD
        S.R11 = BitAnd((S.R11 + S.R5), 0xFFFFFFFF)
        -- 0x0004d604 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004d608 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004d60c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004d610 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d614 ADDI
        S.R5 = BitAnd((S.R11 + (-48)), 0xFFFFFFFF)
        -- 0x0004d618 ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d61c ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d620 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004d624 BGEU
        if S.R30 >= S.R11 then S.pc = 0x4d5fc else S.pc = 0x4d628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5f8] = 12

EsoDoom.AotBlocks[0x4d5fc] = function(S)
        -- 0x0004d5fc SLLI
        S.R11 = BitAnd((S.R5 * 4), 0xFFFFFFFF)
        -- 0x0004d600 ADD
        S.R11 = BitAnd((S.R11 + S.R5), 0xFFFFFFFF)
        -- 0x0004d604 SW
        S.mem[(S.R2 + (76))] = S.R10
        -- 0x0004d608 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x0004d60c ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004d610 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d614 ADDI
        S.R5 = BitAnd((S.R11 + (-48)), 0xFFFFFFFF)
        -- 0x0004d618 ADDI
        S.R7 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d61c ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d620 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0004d624 BGEU
        if S.R30 >= S.R11 then S.pc = 0x4d5fc else S.pc = 0x4d628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d5fc] = 11

EsoDoom.AotBlocks[0x4d628] = function(S)
        -- 0x0004d628 LUI
        S.R30 = 0x5000
        -- 0x0004d62c SUB
        S.R13 = BitAnd((S.R7 - S.R13), 0xFFFFFFFF)
        -- 0x0004d630 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d634 ADDI
        S.R30 = BitAnd((S.R30 + (-481)), 0xFFFFFFFF)
        -- 0x0004d638 BGE
        do local a = S.R11; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d7c0 else S.pc = 0x4d63c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d628] = 5

EsoDoom.AotBlocks[0x4d63c] = function(S)
        -- 0x0004d63c BEQ
        if S.R23 == S.R0 then S.pc = 0x4d3e4 else S.pc = 0x4d640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d63c] = 1

EsoDoom.AotBlocks[0x4d640] = function(S)
        -- 0x0004d640 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d644 SUB
        S.R30 = BitAnd((S.R0 - S.R30), 0xFFFFFFFF)
        -- 0x0004d648 JAL
        S.pc = 0x4d3e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d640] = 3

EsoDoom.AotBlocks[0x4d64c] = function(S)
        -- 0x0004d64c ADDI
        S.R14 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x0004d650 BEQ
        if S.R15 == S.R14 then S.pc = 0x4d414 else S.pc = 0x4d654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d64c] = 2

EsoDoom.AotBlocks[0x4d654] = function(S)
        -- 0x0004d654 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004d658 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d65c SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d660 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d664 JAL
        S.pc = 0x4cecc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d654] = 5

EsoDoom.AotBlocks[0x4d668] = function(S)
        -- 0x0004d668 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d66c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d670 SW
        S.mem[(S.R2 + (32))] = S.R15
        -- 0x0004d674 SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x0004d678 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d67c JAL
        S.R1 = 0x4d680
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d668] = 6

EsoDoom.AotBlocks[0x4d680] = function(S)
        -- 0x0004d680 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d684 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d688 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d68c BEQ
        if S.R15 == S.R0 then S.pc = 0x4d6fc else S.pc = 0x4d690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d680] = 4

EsoDoom.AotBlocks[0x4d690] = function(S)
        -- 0x0004d690 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d694 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d698 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d69c JAL
        S.R1 = 0x4d6a0
        S.pc = 0x57bf4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d690] = 4

EsoDoom.AotBlocks[0x4d6a0] = function(S)
        -- 0x0004d6a0 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d6a4 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d6a8 BEQ
        if S.R12 == S.R0 then S.pc = 0x4d6fc else S.pc = 0x4d6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6a0] = 3

EsoDoom.AotBlocks[0x4d6ac] = function(S)
        -- 0x0004d6ac ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d6b0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6b4 SW
        S.mem[(S.R2 + (52))] = S.R12
        -- 0x0004d6b8 JAL
        S.R1 = 0x4d6bc
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6ac] = 4

EsoDoom.AotBlocks[0x4d6bc] = function(S)
        -- 0x0004d6bc LW
        S.R12 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004d6c0 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d6c4 LW
        S.R14 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004d6c8 SW
        S.mem[(S.R2 + (80))] = S.R12
        -- 0x0004d6cc LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d6d0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d1ac else S.pc = 0x4d6d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6bc] = 6

EsoDoom.AotBlocks[0x4d6d4] = function(S)
        -- 0x0004d6d4 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d6d8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d6dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d6e0 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d6e4 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d6e8 JAL
        S.R1 = 0x4d6ec
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6d4] = 6

EsoDoom.AotBlocks[0x4d6ec] = function(S)
        -- 0x0004d6ec SW
        S.mem[(S.R2 + (80))] = S.R10
        -- 0x0004d6f0 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d6f4 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d6f8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d1ac else S.pc = 0x4d6fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6ec] = 4

EsoDoom.AotBlocks[0x4d6fc] = function(S)
        -- 0x0004d6fc AUIPC
        S.R14 = 0x4916fc
        -- 0x0004d700 FLD
        S.fpu.fld(15, S.R14 + (-612))
        -- 0x0004d704 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004d708 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004d70c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004d710 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d714 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d718 JAL
        S.R1 = 0x4d71c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d6fc] = 8

EsoDoom.AotBlocks[0x4d710] = function(S)
        -- 0x0004d710 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d714 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d718 JAL
        S.R1 = 0x4d71c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d710] = 3

EsoDoom.AotBlocks[0x4d71c] = function(S)
        -- 0x0004d71c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d720 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d724 JAL
        S.R1 = 0x4d728
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d71c] = 3

EsoDoom.AotBlocks[0x4d728] = function(S)
        -- 0x0004d728 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004d72c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d730 JAL
        S.R1 = 0x4d734
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d728] = 3

EsoDoom.AotBlocks[0x4d734] = function(S)
        -- 0x0004d734 LW
        S.R11 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004d738 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d73c JAL
        S.R1 = 0x4d740
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d734] = 3

EsoDoom.AotBlocks[0x4d740] = function(S)
        -- 0x0004d740 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004d744 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d748 JAL
        S.R1 = 0x4d74c
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d740] = 3

EsoDoom.AotBlocks[0x4d74c] = function(S)
        -- 0x0004d74c LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d750 LW
        S.R23 = S.mem[(S.R2 + (124))] or 0
        -- 0x0004d754 LW
        S.R24 = S.mem[(S.R2 + (120))] or 0
        -- 0x0004d758 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004d75c LW
        S.R26 = S.mem[(S.R2 + (112))] or 0
        -- 0x0004d760 LW
        S.R27 = S.mem[(S.R2 + (108))] or 0
        -- 0x0004d764 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d74c] = 7

EsoDoom.AotBlocks[0x4d768] = function(S)
        -- 0x0004d768 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d76c ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d770 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d774 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d778 JAL
        S.R1 = 0x4d77c
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d768] = 5

EsoDoom.AotBlocks[0x4d77c] = function(S)
        -- 0x0004d77c LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d780 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d784 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4d1b4 else S.pc = 0x4d788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d77c] = 3

EsoDoom.AotBlocks[0x4d788] = function(S)
        -- 0x0004d788 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004d78c JAL
        S.pc = 0x4d6fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4d788] = 2

EsoDoom.AotBlocks[0x4d790] = function(S)
        -- 0x0004d790 LW
        S.R12 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d794 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004d798 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004d79c SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x0004d7a0 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004d7a4 JAL
        S.R1 = 0x4d7a8
        S.pc = 0x57ed0
        return
end
EsoDoom.AotBlockInsnCounts[0x4d790] = 6

EsoDoom.AotBlocks[0x4d7a8] = function(S)
        -- 0x0004d7a8 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d7ac LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004d7b0 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d7b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d788 else S.pc = 0x4d7b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7a8] = 4

EsoDoom.AotBlocks[0x4d7b8] = function(S)
        -- 0x0004d7b8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d1b4 else S.pc = 0x4d7bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7b8] = 1

EsoDoom.AotBlocks[0x4d7bc] = function(S)
        -- 0x0004d7bc JAL
        S.pc = 0x4d768
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7bc] = 1

EsoDoom.AotBlocks[0x4d7c0] = function(S)
        -- 0x0004d7c0 LUI
        S.R13 = 0x5000
        -- 0x0004d7c4 ADDI
        S.R13 = BitAnd((S.R13 + (-481)), 0xFFFFFFFF)
        -- 0x0004d7c8 ADDI
        S.R30 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004d7cc BGE
        do local a = S.R13; local b = S.R5
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4d63c else S.pc = 0x4d7d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7c0] = 4

EsoDoom.AotBlocks[0x4d7d0] = function(S)
        -- 0x0004d7d0 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d7d4 JAL
        S.pc = 0x4d63c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7d0] = 2

EsoDoom.AotBlocks[0x4d7d8] = function(S)
        -- 0x0004d7d8 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d7dc ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d7e0 JAL
        S.pc = 0x4d16c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7d8] = 3

EsoDoom.AotBlocks[0x4d7e4] = function(S)
        -- 0x0004d7e4 AUIPC
        S.R14 = 0x4917e4
        -- 0x0004d7e8 ADDI
        S.R14 = BitAnd((S.R14 + (-828)), 0xFFFFFFFF)
        -- 0x0004d7ec FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0004d7f0 OP_FP
        S.fpu.op_fp(15, 7, 10, 15, 9)
        -- 0x0004d7f4 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d7f8 BNE
        if S.R20 ~= S.R0 then S.pc = 0x4d264 else S.pc = 0x4d7fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7e4] = 6

EsoDoom.AotBlocks[0x4d7fc] = function(S)
        -- 0x0004d7fc OP_FP
        S.fpu.op_fp(14, 1, 15, 15, 17)
        -- 0x0004d800 FSD
        S.fpu.fsd(14, S.R2 + (16))
        -- 0x0004d804 JAL
        S.pc = 0x4d264
        return
end
EsoDoom.AotBlockInsnCounts[0x4d7fc] = 3

EsoDoom.AotBlocks[0x4d808] = function(S)
        -- 0x0004d808 LW
        S.R14 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004d80c LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d810 SUB
        S.R12 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0004d814 JAL
        S.pc = 0x4d12c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d808] = 4

EsoDoom.AotBlocks[0x4d818] = function(S)
        -- 0x0004d818 ADDI
        S.R11 = BitAnd((S.R0 + (-1054)), 0xFFFFFFFF)
        -- 0x0004d81c SUB
        S.R15 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0004d820 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d824 SLL
        S.R27 = BitAnd((S.R11 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004d828 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004d82c JAL
        S.pc = 0x4d16c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d818] = 6

EsoDoom.AotBlocks[0x4d830] = function(S)
        -- 0x0004d830 AUIPC
        S.R14 = 0x491830
        -- 0x0004d834 ADDI
        S.R14 = BitAnd((S.R14 + (-896)), 0xFFFFFFFF)
        -- 0x0004d838 FLD
        S.fpu.fld(15, S.R14 + (0))
        -- 0x0004d83c FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d840 JAL
        S.pc = 0x4d264
        return
end
EsoDoom.AotBlockInsnCounts[0x4d830] = 5

EsoDoom.AotBlocks[0x4d844] = function(S)
        -- 0x0004d844 LW
        S.R11 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d848 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004d84c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d850 ADDI
        S.R15 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004d854 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d858 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d85c ADDI
        S.R15 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0004d860 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004d864 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4d884 else S.pc = 0x4d868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d844] = 9

EsoDoom.AotBlocks[0x4d868] = function(S)
        -- 0x0004d868 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004d86c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d870 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004d874 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004d878 BEQ
        if S.R14 == S.R12 then S.pc = 0x4d868 else S.pc = 0x4d87c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d868] = 5

EsoDoom.AotBlocks[0x4d87c] = function(S)
        -- 0x0004d87c SUB
        S.R13 = BitAnd((S.R13 - S.R11), 0xFFFFFFFF)
        -- 0x0004d880 ADDI
        S.R31 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004d884 ADDI
        S.R15 = BitAnd((S.R14 + (-49)), 0xFFFFFFFF)
        -- 0x0004d888 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d88c BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d990 else S.pc = 0x4d890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d87c] = 5

EsoDoom.AotBlocks[0x4d884] = function(S)
        -- 0x0004d884 ADDI
        S.R15 = BitAnd((S.R14 + (-49)), 0xFFFFFFFF)
        -- 0x0004d888 ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004d88c BGEU
        if S.R13 >= S.R15 then S.pc = 0x4d990 else S.pc = 0x4d890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d884] = 3

EsoDoom.AotBlocks[0x4d890] = function(S)
        -- 0x0004d890 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xffffffdf)
        -- 0x0004d894 ADDI
        S.R15 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d898 BEQ
        if S.R14 == S.R15 then S.pc = 0x4db10 else S.pc = 0x4d89c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d890] = 3

EsoDoom.AotBlocks[0x4d89c] = function(S)
        -- 0x0004d89c OR
        S.R31 = BitAnd(EsoDoom.BitOr(S.R31, S.R20), 0xFFFFFFFF)
        -- 0x0004d8a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x4cebc else S.pc = 0x4d8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d89c] = 2

EsoDoom.AotBlocks[0x4d8a4] = function(S)
        -- 0x0004d8a4 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004d8a8 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d8ac SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d8b0 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8a4] = 4

EsoDoom.AotBlocks[0x4d8b4] = function(S)
        -- 0x0004d8b4 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004d8b8 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004d8bc JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8b4] = 3

EsoDoom.AotBlocks[0x4d8c0] = function(S)
        -- 0x0004d8c0 LUI
        S.R12 = 0xfcb00000
        -- 0x0004d8c4 ADD
        S.R19 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004d8c8 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004d8cc SW
        S.mem[(S.R2 + (36))] = S.R19
        -- 0x0004d8d0 FLD
        S.fpu.fld(10, S.R2 + (32))
        -- 0x0004d8d4 SW
        S.mem[(S.R2 + (52))] = S.R14
        -- 0x0004d8d8 FSD
        S.fpu.fsd(15, S.R2 + (40))
        -- 0x0004d8dc JAL
        S.R1 = 0x4d8e0
        S.pc = 0x58454
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8c0] = 8

EsoDoom.AotBlocks[0x4d8e0] = function(S)
        -- 0x0004d8e0 FLD
        S.fpu.fld(15, S.R2 + (16))
        -- 0x0004d8e4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004d8e8 SW
        S.mem[(S.R2 + (20))] = S.R19
        -- 0x0004d8ec FLD
        S.fpu.fld(14, S.R2 + (16))
        -- 0x0004d8f0 LUI
        S.R13 = 0x7ff00000
        -- 0x0004d8f4 LUI
        S.R15 = 0x7ca00000
        -- 0x0004d8f8 FMADD
        S.fpu.fmadd(15, 7, 10, 15, 1, 14)
        -- 0x0004d8fc LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004d900 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004d904 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004d908 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004d90c FLD
        S.fpu.fld(15, S.R2 + (40))
        -- 0x0004d910 AND
        S.R13 = EsoDoom.BitAnd(S.R13, S.R11)
        -- 0x0004d914 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d918 BLTU
        if S.R13 < S.R15 then S.pc = 0x4db44 else S.pc = 0x4d91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d8e0] = 15

EsoDoom.AotBlocks[0x4d91c] = function(S)
        -- 0x0004d91c LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004d920 LUI
        S.R15 = 0x7ff00000
        -- 0x0004d924 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004d928 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4d938 else S.pc = 0x4d92c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d91c] = 4

EsoDoom.AotBlocks[0x4d92c] = function(S)
        -- 0x0004d92c LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d930 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d934 BEQ
        if S.R15 == S.R14 then S.pc = 0x4d788 else S.pc = 0x4d938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d92c] = 3

EsoDoom.AotBlocks[0x4d938] = function(S)
        -- 0x0004d938 LUI
        S.R19 = 0x7ff00000
        -- 0x0004d93c ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0004d940 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004d944 JAL
        S.pc = 0x4d338
        return
end
EsoDoom.AotBlockInsnCounts[0x4d938] = 4

EsoDoom.AotBlocks[0x4d948] = function(S)
        -- 0x0004d948 ADDI
        S.R10 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d94c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d950 AUIPC
        S.R11 = 0x67950
        -- 0x0004d954 ADDI
        S.R11 = BitAnd((S.R11 + (100)), 0xFFFFFFFF)
        -- 0x0004d958 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004d95c SW
        S.mem[(S.R2 + (0))] = S.R17
        -- 0x0004d960 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004d964 JAL
        S.R1 = 0x4d968
        S.pc = 0x5421c
        return
end
EsoDoom.AotBlockInsnCounts[0x4d948] = 8

EsoDoom.AotBlocks[0x4d968] = function(S)
        -- 0x0004d968 LW
        S.R17 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004d96c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004d970 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d974 BEQ
        if S.R10 == S.R0 then S.pc = 0x4d844 else S.pc = 0x4d978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d968] = 4

EsoDoom.AotBlocks[0x4d978] = function(S)
        -- 0x0004d978 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004d97c ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d980 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004d984 BEQ
        if S.R13 == S.R14 then S.pc = 0x4dd34 else S.pc = 0x4d988 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d978] = 4

EsoDoom.AotBlocks[0x4d988] = function(S)
        -- 0x0004d988 BEQ
        if S.R20 == S.R0 then S.pc = 0x4d3f8 else S.pc = 0x4d98c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d988] = 1

EsoDoom.AotBlocks[0x4d98c] = function(S)
        -- 0x0004d98c JAL
        S.pc = 0x4d8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4d98c] = 1

EsoDoom.AotBlocks[0x4d990] = function(S)
        -- 0x0004d990 LW
        S.R17 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004d994 ADDI
        S.R15 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004d998 ADDI
        S.R30 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004d99c ADDI
        S.R29 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004d9a0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9a4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d9a8 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9ac ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d9b0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d9b4 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d9b8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9bc ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d9c0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d9c4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d9c8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d9cc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d9d0 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d45c else S.pc = 0x4d9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d990] = 17

EsoDoom.AotBlocks[0x4d9ac] = function(S)
        -- 0x0004d9ac ADDI
        S.R10 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d9b0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004d9b4 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004d9b8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9bc ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d9c0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d9c4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d9c8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d9cc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d9d0 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d45c else S.pc = 0x4d9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9ac] = 10

EsoDoom.AotBlocks[0x4d9bc] = function(S)
        -- 0x0004d9bc ADDI
        S.R13 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004d9c0 SW
        S.mem[(S.R2 + (76))] = S.R13
        -- 0x0004d9c4 LBU
        do local a = S.R29 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004d9c8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004d9cc ADDI
        S.R11 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004d9d0 BGEU
        if S.R12 >= S.R11 then S.pc = 0x4d45c else S.pc = 0x4d9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9bc] = 6

EsoDoom.AotBlocks[0x4d9d4] = function(S)
        -- 0x0004d9d4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0004d9d8 ADDI
        S.R12 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0004d9dc BEQ
        if S.R13 == S.R12 then S.pc = 0x4ceac else S.pc = 0x4d9e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9d4] = 3

EsoDoom.AotBlocks[0x4d9e0] = function(S)
        -- 0x0004d9e0 ADDI
        S.R29 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004d9e4 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004d9e8 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004d9ec ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004d9f0 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004d9f4 JAL
        S.pc = 0x4d3e8
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9e0] = 6

EsoDoom.AotBlocks[0x4d9f8] = function(S)
        -- 0x0004d9f8 SW
        S.mem[(S.R2 + (116))] = S.R25
        -- 0x0004d9fc JAL
        S.pc = 0x4cd94
        return
end
EsoDoom.AotBlockInsnCounts[0x4d9f8] = 2

EsoDoom.AotBlocks[0x4da00] = function(S)
        -- 0x0004da00 AUIPC
        S.R14 = 0x491a00
        -- 0x0004da04 FLD
        S.fpu.fld(15, S.R14 + (-1352))
        -- 0x0004da08 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004da0c AUIPC
        S.R14 = 0x491a0c
        -- 0x0004da10 FLD
        S.fpu.fld(15, S.R14 + (-1372))
        -- 0x0004da14 JAL
        S.pc = 0x4d264
        return
end
EsoDoom.AotBlockInsnCounts[0x4da00] = 6

EsoDoom.AotBlocks[0x4da18] = function(S)
        -- 0x0004da18 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da1c JAL
        S.pc = 0x4d4e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4da18] = 2

EsoDoom.AotBlocks[0x4da20] = function(S)
        -- 0x0004da20 ADDI
        S.R16 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004da24 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004da28 ADDI
        S.R14 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004da2c ADDI
        S.R13 = BitAnd((S.R2 + (84)), 0xFFFFFFFF)
        -- 0x0004da30 AUIPC
        S.R12 = 0x47ca30
        -- 0x0004da34 ADDI
        S.R12 = BitAnd((S.R12 + (-1012)), 0xFFFFFFFF)
        -- 0x0004da38 ADDI
        S.R11 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004da3c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004da40 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0004da44 JAL
        S.R1 = 0x4da48
        S.pc = 0x56a44
        return
end
EsoDoom.AotBlockInsnCounts[0x4da20] = 10

EsoDoom.AotBlocks[0x4da48] = function(S)
        -- 0x0004da48 ANDI
        S.R15 = EsoDoom.BitAnd(S.R10, 0xf)
        -- 0x0004da4c SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004da50 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004da54 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004da58 BEQ
        if S.R15 == S.R0 then S.pc = 0x4ce74 else S.pc = 0x4da5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da48] = 5

EsoDoom.AotBlocks[0x4da5c] = function(S)
        -- 0x0004da5c ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004da60 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4dc4c else S.pc = 0x4da64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da5c] = 2

EsoDoom.AotBlocks[0x4da64] = function(S)
        -- 0x0004da64 LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004da68 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004da6c SW
        S.mem[(S.R2 + (76))] = S.R6
        -- 0x0004da70 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4da64] = 4

EsoDoom.AotBlocks[0x4da74] = function(S)
        -- 0x0004da74 OP_FP
        S.fpu.op_fp(10, 0, 15, 15, 17)
        -- 0x0004da78 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0004da7c FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004da80 JAL
        S.R1 = 0x4da84
        S.pc = 0x613a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4da74] = 4

EsoDoom.AotBlocks[0x4da84] = function(S)
        -- 0x0004da84 JAL
        S.R1 = 0x4da88
        S.pc = 0x61408
        return
end
EsoDoom.AotBlockInsnCounts[0x4da84] = 1

EsoDoom.AotBlocks[0x4da88] = function(S)
        -- 0x0004da88 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004da8c FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004da90 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0004da94 SLLI
        S.R15 = BitAnd((S.R13 * 4096), 0xFFFFFFFF)
        -- 0x0004da98 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 12), 0xFFFFFFFF)
        -- 0x0004da9c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004daa0 OP_FP
        S.fpu.op_fp(15, 7, 15, 10, 5)
        -- 0x0004daa4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dac8 else S.pc = 0x4daa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4da88] = 8

EsoDoom.AotBlocks[0x4daa8] = function(S)
        -- 0x0004daa8 AUIPC
        S.R15 = 0x491aa8
        -- 0x0004daac FLD
        S.fpu.fld(14, S.R15 + (-1480))
        -- 0x0004dab0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x0004dab4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d338 else S.pc = 0x4dab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4daa8] = 4

EsoDoom.AotBlocks[0x4dab8] = function(S)
        -- 0x0004dab8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dabc SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dac0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dac4 JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4dab8] = 4

EsoDoom.AotBlocks[0x4dac0] = function(S)
        -- 0x0004dac0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dac4 JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4dac0] = 2

EsoDoom.AotBlocks[0x4dac8] = function(S)
        -- 0x0004dac8 AUIPC
        S.R15 = 0x491ac8
        -- 0x0004dacc FLD
        S.fpu.fld(14, S.R15 + (-1528))
        -- 0x0004dad0 OP_FP
        S.fpu.op_fp(15, 1, 15, 14, 81)
        -- 0x0004dad4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4dab8 else S.pc = 0x4dad8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dac8] = 4

EsoDoom.AotBlocks[0x4dad8] = function(S)
        -- 0x0004dad8 AUIPC
        S.R15 = 0x491ad8
        -- 0x0004dadc FLD
        S.fpu.fld(14, S.R15 + (-1536))
        -- 0x0004dae0 OP_FP
        S.fpu.op_fp(15, 1, 14, 15, 81)
        -- 0x0004dae4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d338 else S.pc = 0x4dae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dad8] = 4

EsoDoom.AotBlocks[0x4dae8] = function(S)
        -- 0x0004dae8 JAL
        S.pc = 0x4dab8
        return
end
EsoDoom.AotBlockInsnCounts[0x4dae8] = 1

EsoDoom.AotBlocks[0x4daec] = function(S)
        -- 0x0004daec ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004daf0 BNE
        if S.R18 ~= S.R13 then S.pc = 0x4da00 else S.pc = 0x4daf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4daec] = 2

EsoDoom.AotBlocks[0x4daf4] = function(S)
        -- 0x0004daf4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4da00 else S.pc = 0x4daf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4daf4] = 1

EsoDoom.AotBlocks[0x4daf8] = function(S)
        -- 0x0004daf8 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dafc LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004db00 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004db04 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004db08 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004db0c JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4daf8] = 6

EsoDoom.AotBlocks[0x4db10] = function(S)
        -- 0x0004db10 ADDI
        S.R15 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004db14 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004db18 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004db1c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004db20 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004db24 ADDI
        S.R21 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004db28 JAL
        S.pc = 0x4ceb4
        return
end
EsoDoom.AotBlockInsnCounts[0x4db10] = 7

EsoDoom.AotBlocks[0x4db2c] = function(S)
        -- 0x0004db2c LW
        S.R28 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004db30 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004db34 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004db38 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004db3c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004db40 JAL
        S.pc = 0x4cecc
        return
end
EsoDoom.AotBlockInsnCounts[0x4db2c] = 6

EsoDoom.AotBlocks[0x4db44] = function(S)
        -- 0x0004db44 LUI
        S.R13 = 0x3500000
        -- 0x0004db48 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004db4c ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004db50 JAL
        S.pc = 0x4d324
        return
end
EsoDoom.AotBlockInsnCounts[0x4db44] = 4

EsoDoom.AotBlocks[0x4db54] = function(S)
        -- 0x0004db54 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004db58 AUIPC
        S.R10 = 0x47cb58
        -- 0x0004db5c ADDI
        S.R10 = BitAnd((S.R10 + (-280)), 0xFFFFFFFF)
        -- 0x0004db60 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004db64 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004db68 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004db6c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004db70 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004db74 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004db78 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004db7c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004db80 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004db84 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d03c else S.pc = 0x4db88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4db54] = 13

EsoDoom.AotBlocks[0x4db88] = function(S)
        -- 0x0004db88 JAL
        S.pc = 0x4cf84
        return
end
EsoDoom.AotBlockInsnCounts[0x4db88] = 1

EsoDoom.AotBlocks[0x4db8c] = function(S)
        -- 0x0004db8c ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004db90 AUIPC
        S.R11 = 0x6ab90
        -- 0x0004db94 ADDI
        S.R11 = BitAnd((S.R11 + (-868)), 0xFFFFFFFF)
        -- 0x0004db98 SW
        S.mem[(S.R2 + (12))] = S.R28
        -- 0x0004db9c JAL
        S.R1 = 0x4dba0
        S.pc = 0x5730c
        return
end
EsoDoom.AotBlockInsnCounts[0x4db8c] = 5

EsoDoom.AotBlocks[0x4dba0] = function(S)
        -- 0x0004dba0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4db2c else S.pc = 0x4dba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dba0] = 1

EsoDoom.AotBlocks[0x4dba4] = function(S)
        -- 0x0004dba4 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004dba8 ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004dbac AUIPC
        S.R11 = 0x6abac
        -- 0x0004dbb0 ADDI
        S.R11 = BitAnd((S.R11 + (-892)), 0xFFFFFFFF)
        -- 0x0004dbb4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004dbb8 SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004dbbc JAL
        S.R1 = 0x4dbc0
        S.pc = 0x5730c
        return
end
EsoDoom.AotBlockInsnCounts[0x4dba4] = 7

EsoDoom.AotBlocks[0x4dbc0] = function(S)
        -- 0x0004dbc0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4dbd0 else S.pc = 0x4dbc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbc0] = 1

EsoDoom.AotBlocks[0x4dbc4] = function(S)
        -- 0x0004dbc4 LW
        S.R15 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004dbc8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004dbcc SW
        S.mem[(S.R2 + (76))] = S.R15
        -- 0x0004dbd0 AUIPC
        S.R15 = 0x491bd0
        -- 0x0004dbd4 FLD
        S.fpu.fld(15, S.R15 + (-1848))
        -- 0x0004dbd8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dbdc FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dbe0 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbc4] = 8

EsoDoom.AotBlocks[0x4dbd0] = function(S)
        -- 0x0004dbd0 AUIPC
        S.R15 = 0x491bd0
        -- 0x0004dbd4 FLD
        S.fpu.fld(15, S.R15 + (-1848))
        -- 0x0004dbd8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dbdc FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dbe0 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbd0] = 5

EsoDoom.AotBlocks[0x4dbe4] = function(S)
        -- 0x0004dbe4 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004dbe8 SW
        S.mem[(S.R2 + (124))] = S.R23
        -- 0x0004dbec ADDI
        S.R29 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004dbf0 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004dbf4 JAL
        S.pc = 0x4d380
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbe4] = 5

EsoDoom.AotBlocks[0x4dbf8] = function(S)
        -- 0x0004dbf8 SLLI
        S.R14 = BitAnd((S.R25 * 8), 0xFFFFFFFF)
        -- 0x0004dbfc AUIPC
        S.R15 = 0x47cbfc
        -- 0x0004dc00 ADDI
        S.R15 = BitAnd((S.R15 + (-444)), 0xFFFFFFFF)
        -- 0x0004dc04 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dc08 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dc0c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004dc10 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dc14 FLD
        S.fpu.fld(15, S.R15 + (0))
        -- 0x0004dc18 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dc1c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004dc20 OP_FP
        S.fpu.op_fp(15, 7, 15, 14, 9)
        -- 0x0004dc24 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dc28 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4dbf8] = 13

EsoDoom.AotBlocks[0x4dc2c] = function(S)
        -- 0x0004dc2c AUIPC
        S.R14 = 0x491c2c
        -- 0x0004dc30 FLD
        S.fpu.fld(15, S.R14 + (-1940))
        -- 0x0004dc34 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dc38 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004dc3c LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004dc40 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dc44 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004dc48 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc2c] = 8

EsoDoom.AotBlocks[0x4dc4c] = function(S)
        -- 0x0004dc4c LW
        S.R12 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dc50 BEQ
        if S.R12 == S.R0 then S.pc = 0x4dc7c else S.pc = 0x4dc54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc4c] = 2

EsoDoom.AotBlocks[0x4dc54] = function(S)
        -- 0x0004dc54 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004dc58 ADDI
        S.R11 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x0004dc5c ADDI
        S.R10 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004dc60 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004dc64 JAL
        S.R1 = 0x4dc68
        S.pc = 0x58818
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc54] = 5

EsoDoom.AotBlocks[0x4dc68] = function(S)
        -- 0x0004dc68 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004dc6c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004dc70 JAL
        S.R1 = 0x4dc74
        S.pc = 0x576bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc68] = 3

EsoDoom.AotBlocks[0x4dc74] = function(S)
        -- 0x0004dc74 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dc78 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dc7c ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004dc80 BLTU
        if S.R13 < S.R15 then S.pc = 0x4e114 else S.pc = 0x4dc84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc74] = 4

EsoDoom.AotBlocks[0x4dc7c] = function(S)
        -- 0x0004dc7c ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004dc80 BLTU
        if S.R13 < S.R15 then S.pc = 0x4e114 else S.pc = 0x4dc84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc7c] = 2

EsoDoom.AotBlocks[0x4dc84] = function(S)
        -- 0x0004dc84 AUIPC
        S.R13 = 0x47cc84
        -- 0x0004dc88 ADDI
        S.R13 = BitAnd((S.R13 + (-1652)), 0xFFFFFFFF)
        -- 0x0004dc8c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004dc90 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dc94 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004dc98 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dc9c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc84] = 7

EsoDoom.AotBlocks[0x4dc94] = function(S)
        -- 0x0004dc94 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004dc98 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004dc9c JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dc94] = 3

EsoDoom.AotBlocks[0x4dcf0] = function(S)
        -- 0x0004dcf0 JAL
        S.R1 = 0x4dcf4
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcf0] = 1

EsoDoom.AotBlocks[0x4dcf4] = function(S)
        -- 0x0004dcf4 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dcf8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004dcfc JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4dcf4] = 3

EsoDoom.AotBlocks[0x4dd34] = function(S)
        -- 0x0004dd34 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd38 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd3c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd40 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd44 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd48 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd4c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dd50 JAL
        S.pc = 0x4ceb0
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd34] = 8

EsoDoom.AotBlocks[0x4dd54] = function(S)
        -- 0x0004dd54 SLLI
        S.R11 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004dd58 AUIPC
        S.R10 = 0x47cd58
        -- 0x0004dd5c ADDI
        S.R10 = BitAnd((S.R10 + (-792)), 0xFFFFFFFF)
        -- 0x0004dd60 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004dd64 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004dd68 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004dd6c FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dd70 FLD
        S.fpu.fld(15, S.R11 + (0))
        -- 0x0004dd74 OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 13)
        -- 0x0004dd78 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004dd7c LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004dd80 LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004dd84 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d03c else S.pc = 0x4dd88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd54] = 13

EsoDoom.AotBlocks[0x4dd88] = function(S)
        -- 0x0004dd88 JAL
        S.pc = 0x4d504
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd88] = 1

EsoDoom.AotBlocks[0x4dd8c] = function(S)
        -- 0x0004dd8c AUIPC
        S.R14 = 0x490d8c
        -- 0x0004dd90 FLD
        S.fpu.fld(15, S.R14 + (1812))
        -- 0x0004dd94 FSD
        S.fpu.fsd(15, S.R2 + (16))
        -- 0x0004dd98 AUIPC
        S.R14 = 0x490d98
        -- 0x0004dd9c FLD
        S.fpu.fld(15, S.R14 + (1808))
        -- 0x0004dda0 JAL
        S.pc = 0x4d264
        return
end
EsoDoom.AotBlockInsnCounts[0x4dd8c] = 6

EsoDoom.AotBlocks[0x4dda4] = function(S)
        -- 0x0004dda4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dda8 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004ddac LW
        S.R19 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ddb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de0c else S.pc = 0x4ddb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dda4] = 4

EsoDoom.AotBlocks[0x4ddb4] = function(S)
        -- 0x0004ddb4 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ddb8 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004ddbc SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x0004ddc0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x7ff)
        -- 0x0004ddc4 ADDI
        S.R15 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004ddc8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004ddcc BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4de0c else S.pc = 0x4ddd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddb4] = 7

EsoDoom.AotBlocks[0x4ddd0] = function(S)
        -- 0x0004ddd0 ADDI
        S.R16 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0004ddd4 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ddf4 else S.pc = 0x4ddd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddd0] = 2

EsoDoom.AotBlocks[0x4ddd8] = function(S)
        -- 0x0004ddd8 ADDI
        S.R16 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x0004dddc ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dde0 BGE
        do local a = S.R16; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e08c else S.pc = 0x4dde4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddd8] = 3

EsoDoom.AotBlocks[0x4dde4] = function(S)
        -- 0x0004dde4 ADDI
        S.R15 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004dde8 LUI
        S.R19 = 0x3700000
        -- 0x0004ddec SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004ddf0 JAL
        S.pc = 0x4d040
        return
end
EsoDoom.AotBlockInsnCounts[0x4dde4] = 4

EsoDoom.AotBlocks[0x4ddf4] = function(S)
        -- 0x0004ddf4 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004ddf8 SLL
        S.R15 = BitAnd((S.R11 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004ddfc LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004de00 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004de04 AND
        S.R18 = EsoDoom.BitAnd(S.R15, S.R11)
        -- 0x0004de08 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004de0c OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004de10 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004de14 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004de18 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d040 else S.pc = 0x4de1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ddf4] = 10

EsoDoom.AotBlocks[0x4de0c] = function(S)
        -- 0x0004de0c OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004de10 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004de14 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004de18 BEQ
        if S.R15 == S.R0 then S.pc = 0x4d040 else S.pc = 0x4de1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de0c] = 4

EsoDoom.AotBlocks[0x4de1c] = function(S)
        -- 0x0004de1c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004de20 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004de24 LW
        S.R25 = S.mem[(S.R2 + (116))] or 0
        -- 0x0004de28 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004de2c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004de30 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004de34 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4de1c] = 7

EsoDoom.AotBlocks[0x4de38] = function(S)
        -- 0x0004de38 LUI
        S.R10 = 0x100000
        -- 0x0004de3c ADDI
        S.R13 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004de40 AND
        S.R14 = EsoDoom.BitAnd(S.R13, S.R19)
        -- 0x0004de44 BEQ
        if S.R20 == S.R0 then S.pc = 0x4df94 else S.pc = 0x4de48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de38] = 4

EsoDoom.AotBlocks[0x4de48] = function(S)
        -- 0x0004de48 BEQ
        if S.R14 == S.R13 then S.pc = 0x4e02c else S.pc = 0x4de4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de48] = 1

EsoDoom.AotBlocks[0x4de4c] = function(S)
        -- 0x0004de4c BEQ
        if S.R27 == S.R0 then S.pc = 0x4e020 else S.pc = 0x4de50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de4c] = 1

EsoDoom.AotBlocks[0x4de50] = function(S)
        -- 0x0004de50 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R19)
        -- 0x0004de54 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4de58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de50] = 2

EsoDoom.AotBlocks[0x4de58] = function(S)
        -- 0x0004de58 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de5c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004de60 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004de64 JAL
        S.R1 = 0x4de68
        S.pc = 0x4cbd8
        return
end
EsoDoom.AotBlockInsnCounts[0x4de58] = 4

EsoDoom.AotBlocks[0x4de68] = function(S)
        -- 0x0004de68 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0004de6c OP_FP
        S.fpu.op_fp(15, 7, 15, 10, 1)
        -- 0x0004de70 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004de74 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de78 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dac0 else S.pc = 0x4de7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de68] = 5

EsoDoom.AotBlocks[0x4de74] = function(S)
        -- 0x0004de74 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004de78 BEQ
        if S.R15 == S.R0 then S.pc = 0x4dac0 else S.pc = 0x4de7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de74] = 2

EsoDoom.AotBlocks[0x4de7c] = function(S)
        -- 0x0004de7c AUIPC
        S.R15 = 0x490e7c
        -- 0x0004de80 FLD
        S.fpu.fld(15, S.R15 + (1644))
        -- 0x0004de84 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004de88 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004de8c OP_FP
        S.fpu.op_fp(15, 7, 14, 15, 9)
        -- 0x0004de90 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004de94 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004de98 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R14, 20), 0xFFFFFFFF)
        -- 0x0004de9c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x7ff)
        -- 0x0004dea0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4d710 else S.pc = 0x4dea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4de7c] = 10

EsoDoom.AotBlocks[0x4dea4] = function(S)
        -- 0x0004dea4 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004dea8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004deac JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4dea4] = 3

EsoDoom.AotBlocks[0x4deb0] = function(S)
        -- 0x0004deb0 LUI
        S.R15 = 0x3500000
        -- 0x0004deb4 ADD
        S.R19 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004deb8 JAL
        S.pc = 0x4d03c
        return
end
EsoDoom.AotBlockInsnCounts[0x4deb0] = 3

EsoDoom.AotBlocks[0x4debc] = function(S)
        -- 0x0004debc ADDI
        S.R10 = BitAnd((S.R2 + (76)), 0xFFFFFFFF)
        -- 0x0004dec0 ADDI
        S.R12 = BitAnd((S.R2 + (88)), 0xFFFFFFFF)
        -- 0x0004dec4 AUIPC
        S.R11 = 0x47bec4
        -- 0x0004dec8 ADDI
        S.R11 = BitAnd((S.R11 + (1892)), 0xFFFFFFFF)
        -- 0x0004decc JAL
        S.R1 = 0x4ded0
        S.pc = 0x57354
        return
end
EsoDoom.AotBlockInsnCounts[0x4debc] = 5

EsoDoom.AotBlocks[0x4ded0] = function(S)
        -- 0x0004ded0 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004ded4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x4d43c else S.pc = 0x4ded8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ded0] = 2

EsoDoom.AotBlocks[0x4ded8] = function(S)
        -- 0x0004ded8 LW
        S.R14 = S.mem[(S.R2 + (92))] or 0
        -- 0x0004dedc LW
        S.R18 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004dee0 LUI
        S.R15 = 0x7ff00000
        -- 0x0004dee4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004dee8 LW
        S.R21 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004deec SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004def0 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004def4 JAL
        S.pc = 0x4ce74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ded8] = 8

EsoDoom.AotBlocks[0x4def8] = function(S)
        -- 0x0004def8 LW
        S.R20 = S.mem[(S.R2 + (136))] or 0
        -- 0x0004defc JAL
        S.pc = 0x4ced4
        return
end
EsoDoom.AotBlockInsnCounts[0x4def8] = 2

EsoDoom.AotBlocks[0x4df00] = function(S)
        -- 0x0004df00 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0004df04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4de74 else S.pc = 0x4df08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df00] = 2

EsoDoom.AotBlocks[0x4df08] = function(S)
        -- 0x0004df08 SLLI
        S.R14 = BitAnd((S.R19 * 4096), 0xFFFFFFFF)
        -- 0x0004df0c ADDI
        S.R15 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004df10 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4de74 else S.pc = 0x4df14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df08] = 3

EsoDoom.AotBlocks[0x4df14] = function(S)
        -- 0x0004df14 LUI
        S.R14 = 0x7ff00000
        -- 0x0004df18 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R19)
        -- 0x0004df1c LUI
        S.R13 = 0x6b00000
        -- 0x0004df20 BGEU
        if S.R13 >= S.R14 then S.pc = 0x4de74 else S.pc = 0x4df24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df14] = 4

EsoDoom.AotBlocks[0x4df24] = function(S)
        -- 0x0004df24 LW
        S.R13 = S.mem[(S.R24 + (20))] or 0
        -- 0x0004df28 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4df38 else S.pc = 0x4df2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df24] = 2

EsoDoom.AotBlocks[0x4df2c] = function(S)
        -- 0x0004df2c LW
        S.R12 = S.mem[(S.R24 + (16))] or 0
        -- 0x0004df30 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004df34 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4de74 else S.pc = 0x4df38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df2c] = 3

EsoDoom.AotBlocks[0x4df38] = function(S)
        -- 0x0004df38 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004df3c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004df40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004df44 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004df48 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x0004df4c JAL
        S.R1 = 0x4df50
        S.pc = 0x5803c
        return
end
EsoDoom.AotBlockInsnCounts[0x4df38] = 6

EsoDoom.AotBlocks[0x4df50] = function(S)
        -- 0x0004df50 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0004df54 ADDI
        S.R24 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004df58 JAL
        S.R1 = 0x4df5c
        S.pc = 0x581c4
        return
end
EsoDoom.AotBlockInsnCounts[0x4df50] = 3

EsoDoom.AotBlocks[0x4df5c] = function(S)
        -- 0x0004df5c BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4de74 else S.pc = 0x4df60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df5c] = 1

EsoDoom.AotBlocks[0x4df60] = function(S)
        -- 0x0004df60 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004df64 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004df68 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004df6c BEQ
        if S.R13 == S.R0 then S.pc = 0x4e0ac else S.pc = 0x4df70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df60] = 4

EsoDoom.AotBlocks[0x4df70] = function(S)
        -- 0x0004df70 LUI
        S.R13 = 0xfff00000
        -- 0x0004df74 LUI
        S.R15 = 0x100000
        -- 0x0004df78 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004df7c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004df80 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004df84 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004df88 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004df8c SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004df90 JAL
        S.pc = 0x4de7c
        return
end
EsoDoom.AotBlockInsnCounts[0x4df70] = 9

EsoDoom.AotBlocks[0x4df94] = function(S)
        -- 0x0004df94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4dfd8 else S.pc = 0x4df98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df94] = 1

EsoDoom.AotBlocks[0x4df98] = function(S)
        -- 0x0004df98 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e07c else S.pc = 0x4df9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df98] = 1

EsoDoom.AotBlocks[0x4df9c] = function(S)
        -- 0x0004df9c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dfa0 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e0ac else S.pc = 0x4dfa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4df9c] = 2

EsoDoom.AotBlocks[0x4dfa4] = function(S)
        -- 0x0004dfa4 LUI
        S.R14 = 0x7ff00000
        -- 0x0004dfa8 AND
        S.R14 = EsoDoom.BitAnd(S.R19, S.R14)
        -- 0x0004dfac LUI
        S.R15 = 0x6b00000
        -- 0x0004dfb0 BLTU
        if S.R15 < S.R14 then S.pc = 0x4df70 else S.pc = 0x4dfb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfa4] = 4

EsoDoom.AotBlocks[0x4dfb4] = function(S)
        -- 0x0004dfb4 LUI
        S.R15 = 0x3700000
        -- 0x0004dfb8 BLTU
        if S.R15 < S.R14 then S.pc = 0x4de7c else S.pc = 0x4dfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfb4] = 2

EsoDoom.AotBlocks[0x4dfbc] = function(S)
        -- 0x0004dfbc JAL
        S.pc = 0x4daf8
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfbc] = 1

EsoDoom.AotBlocks[0x4dfc8] = function(S)
        -- 0x0004dfc8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004dfcc AUIPC
        S.R28 = 0x47cfcc
        -- 0x0004dfd0 ADDI
        S.R28 = BitAnd((S.R28 + (-1460)), 0xFFFFFFFF)
        -- 0x0004dfd4 JAL
        S.pc = 0x4cfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfc8] = 4

EsoDoom.AotBlocks[0x4dfd8] = function(S)
        -- 0x0004dfd8 BNE
        if S.R27 ~= S.R0 then S.pc = 0x4e070 else S.pc = 0x4dfdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfd8] = 1

EsoDoom.AotBlocks[0x4dfdc] = function(S)
        -- 0x0004dfdc AND
        S.R15 = EsoDoom.BitAnd(S.R26, S.R18)
        -- 0x0004dfe0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4dfe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfdc] = 2

EsoDoom.AotBlocks[0x4dfe4] = function(S)
        -- 0x0004dfe4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004dfe8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004dfec ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004dff0 JAL
        S.R1 = 0x4dff4
        S.pc = 0x4cbd8
        return
end
EsoDoom.AotBlockInsnCounts[0x4dfe4] = 4

EsoDoom.AotBlocks[0x4dff4] = function(S)
        -- 0x0004dff4 FLD
        S.fpu.fld(14, S.R2 + (0))
        -- 0x0004dff8 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004dffc OP_FP
        S.fpu.op_fp(14, 7, 14, 10, 5)
        -- 0x0004e000 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004e004 FSD
        S.fpu.fsd(14, S.R2 + (0))
        -- 0x0004e008 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4e00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4dff4] = 6

EsoDoom.AotBlocks[0x4e000] = function(S)
        -- 0x0004e000 OP_FP
        S.fpu.op_fp(15, 2, 14, 15, 81)
        -- 0x0004e004 FSD
        S.fpu.fsd(14, S.R2 + (0))
        -- 0x0004e008 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4e00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e000] = 3

EsoDoom.AotBlocks[0x4e00c] = function(S)
        -- 0x0004e00c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e010 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e014 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004e018 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004e01c JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4e00c] = 5

EsoDoom.AotBlocks[0x4e020] = function(S)
        -- 0x0004e020 AND
        S.R15 = EsoDoom.BitAnd(S.R26, S.R18)
        -- 0x0004e024 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4e028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e020] = 2

EsoDoom.AotBlocks[0x4e028] = function(S)
        -- 0x0004e028 JAL
        S.pc = 0x4de58
        return
end
EsoDoom.AotBlockInsnCounts[0x4e028] = 1

EsoDoom.AotBlocks[0x4e02c] = function(S)
        -- 0x0004e02c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e030 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e034 BEQ
        if S.R13 == S.R0 then S.pc = 0x4e0dc else S.pc = 0x4e038 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e02c] = 3

EsoDoom.AotBlocks[0x4e038] = function(S)
        -- 0x0004e038 LUI
        S.R13 = 0x7ff00000
        -- 0x0004e03c AND
        S.R13 = EsoDoom.BitAnd(S.R19, S.R13)
        -- 0x0004e040 LUI
        S.R12 = 0x6a00000
        -- 0x0004e044 BLTU
        if S.R12 < S.R13 then S.pc = 0x4e148 else S.pc = 0x4e048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e038] = 4

EsoDoom.AotBlocks[0x4e048] = function(S)
        -- 0x0004e048 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R13, 20), 0xFFFFFFFF)
        -- 0x0004e04c ADDI
        S.R11 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004e050 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0004e054 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e058 SLL
        S.R12 = BitAnd((S.R12 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004e05c BEQ
        if S.R18 == S.R12 then S.pc = 0x4e134 else S.pc = 0x4e060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e048] = 6

EsoDoom.AotBlocks[0x4e060] = function(S)
        -- 0x0004e060 BEQ
        if S.R27 == S.R0 then S.pc = 0x4e17c else S.pc = 0x4e064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e060] = 1

EsoDoom.AotBlocks[0x4e064] = function(S)
        -- 0x0004e064 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R15)
        -- 0x0004e068 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de7c else S.pc = 0x4e06c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e064] = 2

EsoDoom.AotBlocks[0x4e06c] = function(S)
        -- 0x0004e06c JAL
        S.pc = 0x4de58
        return
end
EsoDoom.AotBlockInsnCounts[0x4e06c] = 1

EsoDoom.AotBlocks[0x4e070] = function(S)
        -- 0x0004e070 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R15)
        -- 0x0004e074 BEQ
        if S.R15 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4e078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e070] = 2

EsoDoom.AotBlocks[0x4e078] = function(S)
        -- 0x0004e078 JAL
        S.pc = 0x4dfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e078] = 1

EsoDoom.AotBlocks[0x4e07c] = function(S)
        -- 0x0004e07c BNE
        if S.R27 ~= S.R0 then S.pc = 0x4e070 else S.pc = 0x4e080 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e07c] = 1

EsoDoom.AotBlocks[0x4e080] = function(S)
        -- 0x0004e080 AND
        S.R14 = EsoDoom.BitAnd(S.R18, S.R26)
        -- 0x0004e084 BEQ
        if S.R14 == S.R0 then S.pc = 0x4de74 else S.pc = 0x4e088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e080] = 2

EsoDoom.AotBlocks[0x4e088] = function(S)
        -- 0x0004e088 JAL
        S.pc = 0x4dfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x4e088] = 1

EsoDoom.AotBlocks[0x4e08c] = function(S)
        -- 0x0004e08c ADDI
        S.R15 = BitAnd((S.R0 + (75)), 0xFFFFFFFF)
        -- 0x0004e090 SUB
        S.R11 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004e094 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e098 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x0004e09c AND
        S.R19 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0004e0a0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e0a4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e0a8 JAL
        S.pc = 0x4de0c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e08c] = 8

EsoDoom.AotBlocks[0x4e0ac] = function(S)
        -- 0x0004e0ac LUI
        S.R14 = 0x7ff00000
        -- 0x0004e0b0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004e0b4 LUI
        S.R13 = 0xfff00000
        -- 0x0004e0b8 LUI
        S.R14 = 0x100000
        -- 0x0004e0bc ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004e0c0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0004e0c4 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004e0c8 ADDI
        S.R18 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e0cc LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e0d0 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e0d4 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e0d8 JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0ac] = 12

EsoDoom.AotBlocks[0x4e0dc] = function(S)
        -- 0x0004e0dc ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e0e0 BEQ
        if S.R18 == S.R13 then S.pc = 0x4e150 else S.pc = 0x4e0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0dc] = 2

EsoDoom.AotBlocks[0x4e0e4] = function(S)
        -- 0x0004e0e4 BEQ
        if S.R27 == S.R0 then S.pc = 0x4e1a4 else S.pc = 0x4e0e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0e4] = 1

EsoDoom.AotBlocks[0x4e0e8] = function(S)
        -- 0x0004e0e8 AND
        S.R15 = EsoDoom.BitAnd(S.R27, S.R19)
        -- 0x0004e0ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x4de58 else S.pc = 0x4e0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0e8] = 2

EsoDoom.AotBlocks[0x4e0f0] = function(S)
        -- 0x0004e0f0 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e0f4 JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0f0] = 2

EsoDoom.AotBlocks[0x4e0f8] = function(S)
        -- 0x0004e0f8 ADDI
        S.R31 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e0fc JAL
        S.pc = 0x4d9bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e0f8] = 2

EsoDoom.AotBlocks[0x4e100] = function(S)
        -- 0x0004e100 BLT
        do local a = S.R5; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4d49c else S.pc = 0x4e104 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e100] = 1

EsoDoom.AotBlocks[0x4e104] = function(S)
        -- 0x0004e104 SLLI
        S.R13 = BitAnd((S.R6 * 4), 0xFFFFFFFF)
        -- 0x0004e108 ADD
        S.R13 = BitAnd((S.R13 + S.R6), 0xFFFFFFFF)
        -- 0x0004e10c SLLI
        S.R6 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004e110 JAL
        S.pc = 0x4d49c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e104] = 4

EsoDoom.AotBlocks[0x4e114] = function(S)
        -- 0x0004e114 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x100)
        -- 0x0004e118 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x0004e11c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0004e120 BEQ
        if S.R14 == S.R0 then S.pc = 0x4dcf0 else S.pc = 0x4e124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e114] = 4

EsoDoom.AotBlocks[0x4e124] = function(S)
        -- 0x0004e124 LUI
        S.R19 = 0x80000000
        -- 0x0004e128 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e12c SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e130 JAL
        S.pc = 0x4dcf0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e124] = 4

EsoDoom.AotBlocks[0x4e134] = function(S)
        -- 0x0004e134 ADD
        S.R19 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004e138 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e13c SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e140 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e144 JAL
        S.pc = 0x4de7c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e134] = 5

EsoDoom.AotBlocks[0x4e148] = function(S)
        -- 0x0004e148 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e14c BNE
        if S.R18 ~= S.R13 then S.pc = 0x4e060 else S.pc = 0x4e150 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e148] = 2

EsoDoom.AotBlocks[0x4e150] = function(S)
        -- 0x0004e150 LUI
        S.R13 = 0x7ff00000
        -- 0x0004e154 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e158 LUI
        S.R14 = 0x7ff00000
        -- 0x0004e15c BEQ
        if S.R15 == S.R13 then S.pc = 0x4e188 else S.pc = 0x4e160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e150] = 4

EsoDoom.AotBlocks[0x4e160] = function(S)
        -- 0x0004e160 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R14)
        -- 0x0004e164 LUI
        S.R14 = 0x100000
        -- 0x0004e168 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004e16c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e170 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e174 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e178 JAL
        S.pc = 0x4de74
        return
end
EsoDoom.AotBlockInsnCounts[0x4e160] = 7

EsoDoom.AotBlocks[0x4e164] = function(S)
        -- 0x0004e164 LUI
        S.R14 = 0x100000
        -- 0x0004e168 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004e16c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e170 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0004e174 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x0004e178 JAL
        S.pc = 0x4de74
        return
end
EsoDoom.AotBlockInsnCounts[0x4e164] = 6

EsoDoom.AotBlocks[0x4e17c] = function(S)
        -- 0x0004e17c AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R26)
        -- 0x0004e180 BEQ
        if S.R14 == S.R0 then S.pc = 0x4de7c else S.pc = 0x4e184 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e17c] = 2

EsoDoom.AotBlocks[0x4e184] = function(S)
        -- 0x0004e184 JAL
        S.pc = 0x4de58
        return
end
EsoDoom.AotBlockInsnCounts[0x4e184] = 1

EsoDoom.AotBlocks[0x4e188] = function(S)
        -- 0x0004e188 AUIPC
        S.R14 = 0x491188
        -- 0x0004e18c FLD
        S.fpu.fld(15, S.R14 + (784))
        -- 0x0004e190 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e194 LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e198 FSD
        S.fpu.fsd(15, S.R2 + (0))
        -- 0x0004e19c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004e1a0 JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4e188] = 7

EsoDoom.AotBlocks[0x4e1a4] = function(S)
        -- 0x0004e1a4 AND
        S.R14 = EsoDoom.BitAnd(S.R18, S.R26)
        -- 0x0004e1a8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4de58 else S.pc = 0x4e1ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1a4] = 2

EsoDoom.AotBlocks[0x4e1ac] = function(S)
        -- 0x0004e1ac LW
        S.R10 = S.mem[(S.R2 + (80))] or 0
        -- 0x0004e1b0 JAL
        S.pc = 0x4d710
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1ac] = 2

EsoDoom.AotBlocks[0x4e1b4] = function(S)
        -- 0x0004e1b4 ADDI
        S.R31 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004e1b8 JAL
        S.pc = 0x4d4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1b4] = 2

EsoDoom.AotBlocks[0x4e1bc] = function(S)
        -- 0x0004e1bc SLLI
        S.R13 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004e1c0 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e1c4 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004e1c8 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004e1cc ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e1d0 JAL
        S.pc = 0x4d9ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1bc] = 6

EsoDoom.AotBlocks[0x4e1d4] = function(S)
        -- 0x0004e1d4 AUIPC
        S.R13 = 0x4911d4
        -- 0x0004e1d8 ADDI
        S.R13 = BitAnd((S.R13 + (12)), 0xFFFFFFFF)
        -- 0x0004e1dc JAL
        S.pc = 0x4cc50
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1d4] = 3

EsoDoom.AotBlocks[0x4e1e0] = function(S)
        -- 0x0004e1e0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0004e1e4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0004e1e8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0004e1ec SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0004e1f0 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0004e1f4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0004e1f8 ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e1fc SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0004e200 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0004e204 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0004e208 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0004e20c SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0004e210 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0004e214 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0004e218 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0004e21c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e220 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004e224 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e228 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e22c AUIPC
        S.R13 = 0x47c22c
        -- 0x0004e230 ADDI
        S.R13 = BitAnd((S.R13 + (1101)), 0xFFFFFFFF)
        -- 0x0004e234 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004e238 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e23c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e240 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e244 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e248 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e24c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e234 else S.pc = 0x4e250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e1e0] = 28

EsoDoom.AotBlocks[0x4e234] = function(S)
        -- 0x0004e234 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004e238 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e23c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e240 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004e244 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e248 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e24c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e234 else S.pc = 0x4e250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e234] = 7

EsoDoom.AotBlocks[0x4e250] = function(S)
        -- 0x0004e250 ADDI
        S.R15 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0004e254 ANDI
        S.R18 = EsoDoom.BitAnd(S.R22, 0xffffffef)
        -- 0x0004e258 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e3c8 else S.pc = 0x4e25c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e250] = 3

EsoDoom.AotBlocks[0x4e25c] = function(S)
        -- 0x0004e25c ADDI
        S.R15 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0004e260 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e298 else S.pc = 0x4e264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e25c] = 2

EsoDoom.AotBlocks[0x4e264] = function(S)
        -- 0x0004e264 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e2a4 else S.pc = 0x4e268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e264] = 1

EsoDoom.AotBlocks[0x4e268] = function(S)
        -- 0x0004e268 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e26c BEQ
        if S.R14 == S.R15 then S.pc = 0x4e4b0 else S.pc = 0x4e270 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e268] = 2

EsoDoom.AotBlocks[0x4e270] = function(S)
        -- 0x0004e270 BEQ
        if S.R22 == S.R0 then S.pc = 0x4e498 else S.pc = 0x4e274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e270] = 1

EsoDoom.AotBlocks[0x4e274] = function(S)
        -- 0x0004e274 LUI
        S.R23 = 0x8000000
        -- 0x0004e278 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e27c ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0004e280 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e284 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004e288 LUI
        S.R15 = 0x80000000
        -- 0x0004e28c ADDI
        S.R27 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004e290 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e294 JAL
        S.pc = 0x4e2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e274] = 9

EsoDoom.AotBlocks[0x4e288] = function(S)
        -- 0x0004e288 LUI
        S.R15 = 0x80000000
        -- 0x0004e28c ADDI
        S.R27 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004e290 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e294 JAL
        S.pc = 0x4e2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e288] = 4

EsoDoom.AotBlocks[0x4e298] = function(S)
        -- 0x0004e298 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e29c ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e2a0 BEQ
        if S.R18 == S.R0 then S.pc = 0x4e440 else S.pc = 0x4e2a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e298] = 3

EsoDoom.AotBlocks[0x4e2a4] = function(S)
        -- 0x0004e2a4 LUI
        S.R9 = 0x80000000
        -- 0x0004e2a8 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e2ac ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e2b0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e2b4 JAL
        S.R1 = 0x4e2b8
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2a4] = 5

EsoDoom.AotBlocks[0x4e2b8] = function(S)
        -- 0x0004e2b8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e2bc ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e2c0 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e2c4 JAL
        S.R1 = 0x4e2c8
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2b8] = 4

EsoDoom.AotBlocks[0x4e2c8] = function(S)
        -- 0x0004e2c8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e2cc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e2d0 ADDI
        S.R27 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e2d4 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e2d8 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2dc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2e4 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004e2e8 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0004e2ec ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e2f0 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e30c else S.pc = 0x4e2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2c8] = 11

EsoDoom.AotBlocks[0x4e2dc] = function(S)
        -- 0x0004e2dc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e2e4 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004e2e8 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0004e2ec ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e2f0 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e30c else S.pc = 0x4e2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2dc] = 6

EsoDoom.AotBlocks[0x4e2ec] = function(S)
        -- 0x0004e2ec ADDI
        S.R9 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x0004e2f0 BGEU
        if S.R24 >= S.R9 then S.pc = 0x4e30c else S.pc = 0x4e2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2ec] = 2

EsoDoom.AotBlocks[0x4e2f4] = function(S)
        -- 0x0004e2f4 ADDI
        S.R13 = BitAnd((S.R14 + (-65)), 0xFFFFFFFF)
        -- 0x0004e2f8 ADDI
        S.R9 = BitAnd((S.R14 + (-55)), 0xFFFFFFFF)
        -- 0x0004e2fc BGEU
        if S.R25 >= S.R13 then S.pc = 0x4e30c else S.pc = 0x4e300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e2f4] = 3

EsoDoom.AotBlocks[0x4e300] = function(S)
        -- 0x0004e300 ADDI
        S.R13 = BitAnd((S.R14 + (-97)), 0xFFFFFFFF)
        -- 0x0004e304 BLTU
        if S.R25 < S.R13 then S.pc = 0x4e350 else S.pc = 0x4e308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e300] = 2

EsoDoom.AotBlocks[0x4e308] = function(S)
        -- 0x0004e308 ADDI
        S.R9 = BitAnd((S.R14 + (-87)), 0xFFFFFFFF)
        -- 0x0004e30c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e350 else S.pc = 0x4e310 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e308] = 2

EsoDoom.AotBlocks[0x4e30c] = function(S)
        -- 0x0004e30c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e350 else S.pc = 0x4e310 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e30c] = 1

EsoDoom.AotBlocks[0x4e310] = function(S)
        -- 0x0004e310 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004e314 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e334 else S.pc = 0x4e318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e310] = 2

EsoDoom.AotBlocks[0x4e318] = function(S)
        -- 0x0004e318 BLTU
        if S.R23 < S.R10 then S.pc = 0x4e334 else S.pc = 0x4e31c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e318] = 1

EsoDoom.AotBlocks[0x4e31c] = function(S)
        -- 0x0004e31c BNE
        if S.R10 ~= S.R23 then S.pc = 0x4e33c else S.pc = 0x4e320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e31c] = 1

EsoDoom.AotBlocks[0x4e320] = function(S)
        -- 0x0004e320 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e324 BGE
        do local a = S.R18; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e33c else S.pc = 0x4e328 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e320] = 2

EsoDoom.AotBlocks[0x4e328] = function(S)
        -- 0x0004e328 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0004e32c LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e330 JAL
        S.pc = 0x4e2ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4e328] = 3

EsoDoom.AotBlocks[0x4e334] = function(S)
        -- 0x0004e334 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e338 JAL
        S.pc = 0x4e328
        return
end
EsoDoom.AotBlockInsnCounts[0x4e334] = 2

EsoDoom.AotBlocks[0x4e33c] = function(S)
        -- 0x0004e33c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e340 JAL
        S.R1 = 0x4e344
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4e33c] = 2

EsoDoom.AotBlocks[0x4e344] = function(S)
        -- 0x0004e344 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0004e348 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e34c JAL
        S.pc = 0x4e328
        return
end
EsoDoom.AotBlockInsnCounts[0x4e344] = 3

EsoDoom.AotBlocks[0x4e350] = function(S)
        -- 0x0004e350 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e354 BEQ
        if S.R15 == S.R14 then S.pc = 0x4e3a8 else S.pc = 0x4e358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e350] = 2

EsoDoom.AotBlocks[0x4e358] = function(S)
        -- 0x0004e358 BEQ
        if S.R26 == S.R0 then S.pc = 0x4e360 else S.pc = 0x4e35c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e358] = 1

EsoDoom.AotBlocks[0x4e35c] = function(S)
        -- 0x0004e35c SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0004e360 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e36c else S.pc = 0x4e364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e35c] = 2

EsoDoom.AotBlocks[0x4e360] = function(S)
        -- 0x0004e360 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e36c else S.pc = 0x4e364 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e360] = 1

EsoDoom.AotBlocks[0x4e364] = function(S)
        -- 0x0004e364 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e438 else S.pc = 0x4e368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e364] = 1

EsoDoom.AotBlocks[0x4e368] = function(S)
        -- 0x0004e368 SW
        S.mem[(S.R21 + (0))] = S.R19
        -- 0x0004e36c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004e370 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004e374 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004e378 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004e37c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004e380 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004e384 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004e388 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004e38c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004e390 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004e394 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004e398 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004e39c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004e3a0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004e3a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e368] = 16

EsoDoom.AotBlocks[0x4e36c] = function(S)
        -- 0x0004e36c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0004e370 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004e374 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004e378 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004e37c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004e380 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004e384 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004e388 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004e38c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004e390 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004e394 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004e398 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004e39c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004e3a0 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0004e3a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e36c] = 15

EsoDoom.AotBlocks[0x4e3a8] = function(S)
        -- 0x0004e3a8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004e3ac ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0004e3b0 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e3b4 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0004e3b8 BEQ
        if S.R21 == S.R0 then S.pc = 0x4e36c else S.pc = 0x4e3bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3a8] = 5

EsoDoom.AotBlocks[0x4e3bc] = function(S)
        -- 0x0004e3bc ADDI
        S.R19 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0004e3c0 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e3c4 JAL
        S.pc = 0x4e368
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3bc] = 3

EsoDoom.AotBlocks[0x4e3c8] = function(S)
        -- 0x0004e3c8 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e3cc ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e3d0 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4e400 else S.pc = 0x4e3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3c8] = 3

EsoDoom.AotBlocks[0x4e3d4] = function(S)
        -- 0x0004e3d4 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e3d8 BEQ
        if S.R14 == S.R15 then S.pc = 0x4e4e4 else S.pc = 0x4e3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3d4] = 2

EsoDoom.AotBlocks[0x4e3dc] = function(S)
        -- 0x0004e3dc BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e50c else S.pc = 0x4e3e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3dc] = 1

EsoDoom.AotBlocks[0x4e3e0] = function(S)
        -- 0x0004e3e0 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e3e4 LUI
        S.R23 = 0xcccd000
        -- 0x0004e3e8 ADDI
        S.R23 = BitAnd((S.R23 + (-820)), 0xFFFFFFFF)
        -- 0x0004e3ec ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e3f0 ADDI
        S.R18 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e3f4 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e3f8 LUI
        S.R27 = 0x80000000
        -- 0x0004e3fc JAL
        S.pc = 0x4e2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e3e0] = 8

EsoDoom.AotBlocks[0x4e400] = function(S)
        -- 0x0004e400 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e404 LUI
        S.R10 = 0x80000000
        -- 0x0004e408 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e40c JAL
        S.R1 = 0x4e410
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e400] = 4

EsoDoom.AotBlocks[0x4e410] = function(S)
        -- 0x0004e410 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e414 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e418 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e41c LUI
        S.R10 = 0x80000000
        -- 0x0004e420 JAL
        S.R1 = 0x4e424
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e410] = 5

EsoDoom.AotBlocks[0x4e41c] = function(S)
        -- 0x0004e41c LUI
        S.R10 = 0x80000000
        -- 0x0004e420 JAL
        S.R1 = 0x4e424
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e41c] = 2

EsoDoom.AotBlocks[0x4e424] = function(S)
        -- 0x0004e424 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e428 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e42c ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e430 LUI
        S.R27 = 0x80000000
        -- 0x0004e434 JAL
        S.pc = 0x4e2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e424] = 5

EsoDoom.AotBlocks[0x4e438] = function(S)
        -- 0x0004e438 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e43c JAL
        S.pc = 0x4e3bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e438] = 2

EsoDoom.AotBlocks[0x4e440] = function(S)
        -- 0x0004e440 ADDI
        S.R15 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004e444 BNE
        if S.R14 ~= S.R15 then S.pc = 0x4e270 else S.pc = 0x4e448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e440] = 2

EsoDoom.AotBlocks[0x4e448] = function(S)
        -- 0x0004e448 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e44c ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e450 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e454 BNE
        if S.R15 ~= S.R13 then S.pc = 0x4e4d4 else S.pc = 0x4e458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e448] = 4

EsoDoom.AotBlocks[0x4e458] = function(S)
        -- 0x0004e458 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e45c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e460 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e464 ADDI
        S.R8 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004e468 LUI
        S.R9 = 0x80000000
        -- 0x0004e46c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e470 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e474 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e478 JAL
        S.R1 = 0x4e47c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e458] = 9

EsoDoom.AotBlocks[0x4e468] = function(S)
        -- 0x0004e468 LUI
        S.R9 = 0x80000000
        -- 0x0004e46c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e470 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e474 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e478 JAL
        S.R1 = 0x4e47c
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e468] = 5

EsoDoom.AotBlocks[0x4e47c] = function(S)
        -- 0x0004e47c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e480 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e484 ADDI
        S.R10 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0004e488 JAL
        S.R1 = 0x4e48c
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e47c] = 4

EsoDoom.AotBlocks[0x4e48c] = function(S)
        -- 0x0004e48c LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e490 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e494 JAL
        S.pc = 0x4e288
        return
end
EsoDoom.AotBlockInsnCounts[0x4e48c] = 3

EsoDoom.AotBlocks[0x4e498] = function(S)
        -- 0x0004e498 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e49c LUI
        S.R23 = 0xcccd000
        -- 0x0004e4a0 ADDI
        S.R23 = BitAnd((S.R23 + (-820)), 0xFFFFFFFF)
        -- 0x0004e4a4 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4a8 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e4ac JAL
        S.pc = 0x4e288
        return
end
EsoDoom.AotBlockInsnCounts[0x4e498] = 6

EsoDoom.AotBlocks[0x4e4b0] = function(S)
        -- 0x0004e4b0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e4b4 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e4b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e4bc BNE
        if S.R15 ~= S.R13 then S.pc = 0x4e4d4 else S.pc = 0x4e4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4b0] = 4

EsoDoom.AotBlocks[0x4e4c0] = function(S)
        -- 0x0004e4c0 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e4c4 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e4c8 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4cc ADDI
        S.R8 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x0004e4d0 JAL
        S.pc = 0x4e468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4c0] = 5

EsoDoom.AotBlocks[0x4e4d4] = function(S)
        -- 0x0004e4d4 BNE
        if S.R22 ~= S.R0 then S.pc = 0x4e538 else S.pc = 0x4e4d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4d4] = 1

EsoDoom.AotBlocks[0x4e4d8] = function(S)
        -- 0x0004e4d8 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e4dc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e4e0 JAL
        S.pc = 0x4e468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4d8] = 3

EsoDoom.AotBlocks[0x4e4e4] = function(S)
        -- 0x0004e4e4 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e4e8 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e4ec ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xdf)
        -- 0x0004e4f0 BEQ
        if S.R15 == S.R13 then S.pc = 0x4e524 else S.pc = 0x4e4f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4e4] = 4

EsoDoom.AotBlocks[0x4e4f4] = function(S)
        -- 0x0004e4f4 BEQ
        if S.R22 == S.R0 then S.pc = 0x4e544 else S.pc = 0x4e4f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4f4] = 1

EsoDoom.AotBlocks[0x4e4f8] = function(S)
        -- 0x0004e4f8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e4fc ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e500 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e504 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e508 JAL
        S.pc = 0x4e41c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e4f8] = 5

EsoDoom.AotBlocks[0x4e500] = function(S)
        -- 0x0004e500 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004e504 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004e508 JAL
        S.pc = 0x4e41c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e500] = 3

EsoDoom.AotBlocks[0x4e50c] = function(S)
        -- 0x0004e50c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e510 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e514 LUI
        S.R23 = 0x8000000
        -- 0x0004e518 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e51c LUI
        S.R27 = 0x80000000
        -- 0x0004e520 JAL
        S.pc = 0x4e2dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e50c] = 6

EsoDoom.AotBlocks[0x4e524] = function(S)
        -- 0x0004e524 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e528 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e52c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e530 ADDI
        S.R8 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0004e534 JAL
        S.pc = 0x4e500
        return
end
EsoDoom.AotBlockInsnCounts[0x4e524] = 5

EsoDoom.AotBlocks[0x4e538] = function(S)
        -- 0x0004e538 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e53c ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e540 JAL
        S.pc = 0x4e468
        return
end
EsoDoom.AotBlockInsnCounts[0x4e538] = 3

EsoDoom.AotBlocks[0x4e544] = function(S)
        -- 0x0004e544 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e548 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e54c JAL
        S.pc = 0x4e500
        return
end
EsoDoom.AotBlockInsnCounts[0x4e544] = 3

EsoDoom.AotBlocks[0x4e550] = function(S)
        -- 0x0004e550 SLTIU
        S.R14 = (S.R13 < 0x25) and 1 or 0
        -- 0x0004e554 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e564 else S.pc = 0x4e558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e550] = 2

EsoDoom.AotBlocks[0x4e558] = function(S)
        -- 0x0004e558 ADDI
        S.R15 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e55c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e564 else S.pc = 0x4e560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e558] = 2

EsoDoom.AotBlocks[0x4e560] = function(S)
        -- 0x0004e560 JAL
        S.pc = 0x4e1e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e560] = 1

EsoDoom.AotBlocks[0x4e564] = function(S)
        -- 0x0004e564 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e568 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e56c JAL
        S.R1 = 0x4e570
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x4e564] = 3

EsoDoom.AotBlocks[0x4e570] = function(S)
        -- 0x0004e570 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e574 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004e578 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e57c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e580 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e584 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e570] = 6

EsoDoom.AotBlocks[0x4e588] = function(S)
        -- 0x0004e588 SLTIU
        S.R15 = (S.R12 < 0x25) and 1 or 0
        -- 0x0004e58c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e5b0 else S.pc = 0x4e590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e588] = 2

EsoDoom.AotBlocks[0x4e590] = function(S)
        -- 0x0004e590 ADDI
        S.R15 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0004e594 BEQ
        if S.R15 == S.R0 then S.pc = 0x4e5b0 else S.pc = 0x4e598 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e590] = 2

EsoDoom.AotBlocks[0x4e598] = function(S)
        -- 0x0004e598 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e59c LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004e5a0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e5a4 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e5a8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004e5ac JAL
        S.pc = 0x4e1e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4e598] = 6

EsoDoom.AotBlocks[0x4e5b0] = function(S)
        -- 0x0004e5b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e5b4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e5b8 JAL
        S.R1 = 0x4e5bc
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5b0] = 3

EsoDoom.AotBlocks[0x4e5bc] = function(S)
        -- 0x0004e5bc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e5c0 ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004e5c4 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e5c8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e5cc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e5d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5bc] = 6

EsoDoom.AotBlocks[0x4e5d4] = function(S)
        -- 0x0004e5d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4e5dc else S.pc = 0x4e5d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5d4] = 1

EsoDoom.AotBlocks[0x4e5d8] = function(S)
        -- 0x0004e5d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5d8] = 1

EsoDoom.AotBlocks[0x4e5dc] = function(S)
        -- 0x0004e5dc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004e5e0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004e5e4 JAL
        S.R1 = 0x4e5e8
        S.pc = 0x54680
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5dc] = 3

EsoDoom.AotBlocks[0x4e5e8] = function(S)
        -- 0x0004e5e8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e5ec ADDI
        S.R15 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0004e5f0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004e5f4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004e5f8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004e5fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e5e8] = 6

EsoDoom.AotBlocks[0x4e600] = function(S)
        -- 0x0004e600 ADDI
        S.R2 = BitAnd((S.R2 + (-416)), 0xFFFFFFFF)
        -- 0x0004e604 SW
        S.mem[(S.R2 + (412))] = S.R1
        -- 0x0004e608 SW
        S.mem[(S.R2 + (400))] = S.R18
        -- 0x0004e60c SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x0004e610 SW
        S.mem[(S.R2 + (364))] = S.R27
        -- 0x0004e614 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004e618 ADDI
        S.R27 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e61c SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x0004e620 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e624 JAL
        S.R1 = 0x4e628
        S.pc = 0x54374
        return
end
EsoDoom.AotBlockInsnCounts[0x4e600] = 10

EsoDoom.AotBlocks[0x4e628] = function(S)
        -- 0x0004e628 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004e62c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004e630 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0004e634 JAL
        S.R1 = 0x4e638
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x4e628] = 4

EsoDoom.AotBlocks[0x4e638] = function(S)
        -- 0x0004e638 SW
        S.mem[(S.R2 + (48))] = S.R10
        -- 0x0004e63c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004e640 ADDI
        S.R10 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004e644 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e648 JAL
        S.R1 = 0x4e64c
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4e638] = 5

EsoDoom.AotBlocks[0x4e64c] = function(S)
        -- 0x0004e64c BEQ
        if S.R18 == S.R0 then S.pc = 0x4e65c else S.pc = 0x4e650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e64c] = 1

EsoDoom.AotBlocks[0x4e650] = function(S)
        -- 0x0004e650 LW
        S.R15 = S.mem[(S.R18 + (52))] or 0
        -- 0x0004e654 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e65c else S.pc = 0x4e658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e650] = 2

EsoDoom.AotBlocks[0x4e658] = function(S)
        -- 0x0004e658 JAL
        S.pc = 0x50488
        return
end
EsoDoom.AotBlockInsnCounts[0x4e658] = 1

EsoDoom.AotBlocks[0x4e65c] = function(S)
        -- 0x0004e65c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004e660 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x0004e664 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004e668 BEQ
        if S.R13 == S.R0 then S.pc = 0x4ea3c else S.pc = 0x4e66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e65c] = 4

EsoDoom.AotBlocks[0x4e66c] = function(S)
        -- 0x0004e66c SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004e670 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e678 else S.pc = 0x4e674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e66c] = 2

EsoDoom.AotBlocks[0x4e674] = function(S)
        -- 0x0004e674 JAL
        S.pc = 0x4fc78
        return
end
EsoDoom.AotBlockInsnCounts[0x4e674] = 1

EsoDoom.AotBlocks[0x4e678] = function(S)
        -- 0x0004e678 LUI
        S.R13 = 0xffffe000
        -- 0x0004e67c ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004e680 LUI
        S.R12 = 0x2000
        -- 0x0004e684 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0004e688 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0004e68c SW
        S.mem[(S.R22 + (100))] = S.R14
        -- 0x0004e690 SH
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
        -- 0x0004e694 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e698 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e6a0 else S.pc = 0x4e69c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e678] = 9

EsoDoom.AotBlocks[0x4e694] = function(S)
        -- 0x0004e694 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004e698 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e6a0 else S.pc = 0x4e69c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e694] = 2

EsoDoom.AotBlocks[0x4e69c] = function(S)
        -- 0x0004e69c JAL
        S.pc = 0x51760
        return
end
EsoDoom.AotBlockInsnCounts[0x4e69c] = 1

EsoDoom.AotBlocks[0x4e6a0] = function(S)
        -- 0x0004e6a0 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x0004e6a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e6a8 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e924 else S.pc = 0x4e6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e6a0] = 3

EsoDoom.AotBlocks[0x4e6a4] = function(S)
        -- 0x0004e6a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004e6a8 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e924 else S.pc = 0x4e6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e6a4] = 2

EsoDoom.AotBlocks[0x4e6ac] = function(S)
        -- 0x0004e6ac LW
        S.R14 = S.mem[(S.R22 + (16))] or 0
        -- 0x0004e6b0 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e924 else S.pc = 0x4e6b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e6ac] = 2

EsoDoom.AotBlocks[0x4e6b4] = function(S)
        -- 0x0004e6b4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0004e6b8 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e6bc BEQ
        if S.R14 == S.R13 then S.pc = 0x4e948 else S.pc = 0x4e6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e6b4] = 3

EsoDoom.AotBlocks[0x4e6c0] = function(S)
        -- 0x0004e6c0 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x0004e6c4 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x0004e6c8 SW
        S.mem[(S.R2 + (408))] = S.R8
        -- 0x0004e6cc SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x0004e6d0 SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0004e6d4 SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x0004e6d8 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x0004e6dc SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0004e6e0 SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x0004e6e4 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x0004e6e8 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x0004e6ec SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e6f0 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x0004e6f4 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x0004e6f8 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x0004e6fc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004e700 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x0004e704 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x0004e708 SW
        S.mem[(S.R2 + (56))] = S.R0
        -- 0x0004e70c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x0004e710 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x0004e714 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004e718 AUIPC
        S.R19 = 0x491718
        -- 0x0004e71c ADDI
        S.R19 = BitAnd((S.R19 + (-1336)), 0xFFFFFFFF)
        -- 0x0004e720 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0004e724 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004e728 SW
        S.mem[(S.R2 + (8))] = S.R22
        -- 0x0004e72c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e730 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x0004e734 JAL
        S.R1 = 0x4e738
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x4e6c0] = 30

EsoDoom.AotBlocks[0x4e72c] = function(S)
        -- 0x0004e72c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e730 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x0004e734 JAL
        S.R1 = 0x4e738
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x4e72c] = 3

EsoDoom.AotBlocks[0x4e738] = function(S)
        -- 0x0004e738 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004e73c ADDI
        S.R14 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0004e740 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0004e744 ADDI
        S.R11 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x0004e748 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e74c JALR
        do local t = S.R9 + (0); S.R1 = 0x4e750; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e738] = 6

EsoDoom.AotBlocks[0x4e798] = function(S)
        -- 0x0004e798 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0004e79c ADDI
        S.R15 = BitAnd((S.R24 + (-32)), 0xFFFFFFFF)
        -- 0x0004e7a0 BLTU
        if S.R26 < S.R15 then S.pc = 0x4e7ec else S.pc = 0x4e7a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e798] = 3

EsoDoom.AotBlocks[0x4e7a4] = function(S)
        -- 0x0004e7a4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004e7a8 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004e7ac LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004e7b0 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004e7b4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7a4] = 5

EsoDoom.AotBlocks[0x4e7ec] = function(S)
        -- 0x0004e7ec ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e7f0 BEQ
        if S.R24 == S.R0 then S.pc = 0x4ea00 else S.pc = 0x4e7f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7ec] = 2

EsoDoom.AotBlocks[0x4e7f4] = function(S)
        -- 0x0004e7f4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e7f8 SB
        do local a = S.R2 + (252)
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
        -- 0x0004e7fc SB
        do local a = S.R2 + (127)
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
        -- 0x0004e800 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004e804 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004e808 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e80c SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004e810 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004e814 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e818 ADDI
        S.R26 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x0004e81c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004e820 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004e824 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e828 BEQ
        if S.R22 == S.R0 then S.pc = 0x4ee68 else S.pc = 0x4e82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e7f4] = 14

EsoDoom.AotBlocks[0x4e81c] = function(S)
        -- 0x0004e81c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004e820 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004e824 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004e828 BEQ
        if S.R22 == S.R0 then S.pc = 0x4ee68 else S.pc = 0x4e82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e81c] = 4

EsoDoom.AotBlocks[0x4e82c] = function(S)
        -- 0x0004e82c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004e830 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e89c else S.pc = 0x4e834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e82c] = 2

EsoDoom.AotBlocks[0x4e834] = function(S)
        -- 0x0004e834 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e838 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004e83c ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x0004e840 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004e844 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e848 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e84c SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0004e850 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004e854 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e858 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e85c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e860 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e864 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eafc else S.pc = 0x4e868 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e834] = 13

EsoDoom.AotBlocks[0x4e83c] = function(S)
        -- 0x0004e83c ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x0004e840 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004e844 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e848 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004e84c SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0004e850 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004e854 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e858 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e85c ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e860 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e864 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eafc else S.pc = 0x4e868 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e83c] = 11

EsoDoom.AotBlocks[0x4e868] = function(S)
        -- 0x0004e868 BEQ
        if S.R14 == S.R0 then S.pc = 0x4e89c else S.pc = 0x4e86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e868] = 1

EsoDoom.AotBlocks[0x4e86c] = function(S)
        -- 0x0004e86c LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e870 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0004e874 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004e878 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e87c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004e880 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e884 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004e888 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e88c SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e890 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e894 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e898 BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f834 else S.pc = 0x4e89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e86c] = 12

EsoDoom.AotBlocks[0x4e870] = function(S)
        -- 0x0004e870 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0004e874 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004e878 ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0004e87c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004e880 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x0004e884 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004e888 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e88c SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004e890 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e894 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e898 BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f834 else S.pc = 0x4e89c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e870] = 11

EsoDoom.AotBlocks[0x4e89c] = function(S)
        -- 0x0004e89c ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0004e8a0 BEQ
        if S.R22 == S.R14 then S.pc = 0x4f548 else S.pc = 0x4e8a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e89c] = 2

EsoDoom.AotBlocks[0x4e8a4] = function(S)
        -- 0x0004e8a4 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x0004e8a8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ee80 else S.pc = 0x4e8ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8a4] = 2

EsoDoom.AotBlocks[0x4e8ac] = function(S)
        -- 0x0004e8ac ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x100)
        -- 0x0004e8b0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4efa0 else S.pc = 0x4e8b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8ac] = 2

EsoDoom.AotBlocks[0x4e8b4] = function(S)
        -- 0x0004e8b4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004e8b8 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004e8bc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004e8c0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004e8c4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004e8c8 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x0004e8cc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004e8d0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004e8d4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ebfc else S.pc = 0x4e8d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8b4] = 9

EsoDoom.AotBlocks[0x4e8d8] = function(S)
        -- 0x0004e8d8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004e8dc ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0004e8e0 BEQ
        if S.R6 == S.R0 then S.pc = 0x4e8ec else S.pc = 0x4e8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8d8] = 3

EsoDoom.AotBlocks[0x4e8dc] = function(S)
        -- 0x0004e8dc ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0004e8e0 BEQ
        if S.R6 == S.R0 then S.pc = 0x4e8ec else S.pc = 0x4e8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8dc] = 2

EsoDoom.AotBlocks[0x4e8e4] = function(S)
        -- 0x0004e8e4 SUB
        S.R9 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004e8e8 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ec34 else S.pc = 0x4e8ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8e4] = 2

EsoDoom.AotBlocks[0x4e8ec] = function(S)
        -- 0x0004e8ec BGE
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8f4 else S.pc = 0x4e8f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8ec] = 1

EsoDoom.AotBlocks[0x4e8f0] = function(S)
        -- 0x0004e8f0 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004e8f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e8f8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0004e8fc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004e900 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4f67c else S.pc = 0x4e904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8f0] = 5

EsoDoom.AotBlocks[0x4e8f4] = function(S)
        -- 0x0004e8f4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e8f8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0004e8fc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004e900 BNE
        if S.R12 ~= S.R0 then S.pc = 0x4f67c else S.pc = 0x4e904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e8f4] = 4

EsoDoom.AotBlocks[0x4e904] = function(S)
        -- 0x0004e904 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004e908 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004e90c BEQ
        if S.R15 == S.R0 then S.pc = 0x4e91c else S.pc = 0x4e910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e904] = 3

EsoDoom.AotBlocks[0x4e910] = function(S)
        -- 0x0004e910 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004e914 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e918 JAL
        S.R1 = 0x4e91c
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4e910] = 3

EsoDoom.AotBlocks[0x4e91c] = function(S)
        -- 0x0004e91c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004e920 JAL
        S.pc = 0x4e72c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e91c] = 2

EsoDoom.AotBlocks[0x4e924] = function(S)
        -- 0x0004e924 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e928 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e92c JAL
        S.R1 = 0x4e930
        S.pc = 0x53724
        return
end
EsoDoom.AotBlockInsnCounts[0x4e924] = 3

EsoDoom.AotBlocks[0x4e930] = function(S)
        -- 0x0004e930 BEQ
        if S.R10 == S.R0 then S.pc = 0x4e938 else S.pc = 0x4e934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e930] = 1

EsoDoom.AotBlocks[0x4e934] = function(S)
        -- 0x0004e934 JAL
        S.pc = 0x51790
        return
end
EsoDoom.AotBlockInsnCounts[0x4e934] = 1

EsoDoom.AotBlocks[0x4e938] = function(S)
        -- 0x0004e938 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x0004e93c ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004e940 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0004e944 BNE
        if S.R14 ~= S.R13 then S.pc = 0x4e6c0 else S.pc = 0x4e948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e938] = 4

EsoDoom.AotBlocks[0x4e948] = function(S)
        -- 0x0004e948 LH
        do local a = S.R22 + (14); local m = a % 4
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
        -- 0x0004e94c BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e6c0 else S.pc = 0x4e950 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e948] = 2

EsoDoom.AotBlocks[0x4e950] = function(S)
        -- 0x0004e950 LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004e954 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004e958 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4e968 else S.pc = 0x4e95c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e950] = 3

EsoDoom.AotBlocks[0x4e95c] = function(S)
        -- 0x0004e95c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004e960 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4e968 else S.pc = 0x4e964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e95c] = 2

EsoDoom.AotBlocks[0x4e964] = function(S)
        -- 0x0004e964 JAL
        S.pc = 0x50a64
        return
end
EsoDoom.AotBlockInsnCounts[0x4e964] = 1

EsoDoom.AotBlocks[0x4e968] = function(S)
        -- 0x0004e968 LW
        S.R13 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004e96c ADDI
        S.R12 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0004e970 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004e974 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004e978 JAL
        S.R1 = 0x4e97c
        S.pc = 0x5189c
        return
end
EsoDoom.AotBlockInsnCounts[0x4e968] = 5

EsoDoom.AotBlocks[0x4e97c] = function(S)
        -- 0x0004e97c LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004e980 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004e984 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004e988 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004e98c LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004e990 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004e994 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004e998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4e97c] = 8

EsoDoom.AotBlocks[0x4ea00] = function(S)
        -- 0x0004ea00 LW
        S.R15 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ea04 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ea08 BEQ
        if S.R15 == S.R0 then S.pc = 0x4ea10 else S.pc = 0x4ea0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea00] = 3

EsoDoom.AotBlocks[0x4ea0c] = function(S)
        -- 0x0004ea0c JAL
        S.pc = 0x509e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea0c] = 1

EsoDoom.AotBlocks[0x4ea10] = function(S)
        -- 0x0004ea10 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x0004ea14 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x0004ea18 JAL
        S.pc = 0x4f6ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea10] = 3

EsoDoom.AotBlocks[0x4ea3c] = function(S)
        -- 0x0004ea3c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004ea40 BEQ
        if S.R13 == S.R0 then S.pc = 0x4ed10 else S.pc = 0x4ea44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea3c] = 2

EsoDoom.AotBlocks[0x4ea44] = function(S)
        -- 0x0004ea44 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004ea48 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e678 else S.pc = 0x4ea4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea44] = 2

EsoDoom.AotBlocks[0x4ea4c] = function(S)
        -- 0x0004ea4c SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004ea50 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e6a4 else S.pc = 0x4ea54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea4c] = 2

EsoDoom.AotBlocks[0x4ea54] = function(S)
        -- 0x0004ea54 LHU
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
        -- 0x0004ea58 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004ea5c BEQ
        if S.R15 == S.R0 then S.pc = 0x4ea64 else S.pc = 0x4ea60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea54] = 3

EsoDoom.AotBlocks[0x4ea60] = function(S)
        -- 0x0004ea60 JAL
        S.pc = 0x51448
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea60] = 1

EsoDoom.AotBlocks[0x4ea64] = function(S)
        -- 0x0004ea64 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x0004ea68 JAL
        S.R1 = 0x4ea6c
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea64] = 2

EsoDoom.AotBlocks[0x4ea6c] = function(S)
        -- 0x0004ea6c JAL
        S.pc = 0x51448
        return
end
EsoDoom.AotBlockInsnCounts[0x4ea6c] = 1

EsoDoom.AotBlocks[0x4eafc] = function(S)
        -- 0x0004eafc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004eb00 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004eb04 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004eb08 SW
        S.mem[(S.R2 + (92))] = S.R13
        -- 0x0004eb0c SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x0004eb10 SW
        S.mem[(S.R2 + (84))] = S.R16
        -- 0x0004eb14 SW
        S.mem[(S.R2 + (72))] = S.R6
        -- 0x0004eb18 SW
        S.mem[(S.R2 + (68))] = S.R14
        -- 0x0004eb1c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004eb20 JAL
        S.R1 = 0x4eb24
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4eafc] = 10

EsoDoom.AotBlocks[0x4eb24] = function(S)
        -- 0x0004eb24 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4eb28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb24] = 1

EsoDoom.AotBlocks[0x4eb28] = function(S)
        -- 0x0004eb28 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004eb2c LW
        S.R13 = S.mem[(S.R2 + (92))] or 0
        -- 0x0004eb30 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004eb34 LW
        S.R16 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004eb38 LW
        S.R6 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004eb3c LW
        S.R14 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004eb40 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004eb44 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004eb48 JAL
        S.pc = 0x4e868
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb28] = 9

EsoDoom.AotBlocks[0x4eb4c] = function(S)
        -- 0x0004eb4c LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004eb50 BLT
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4faec else S.pc = 0x4eb54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb4c] = 2

EsoDoom.AotBlocks[0x4eb54] = function(S)
        -- 0x0004eb54 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eb58 AUIPC
        S.R13 = 0x67b58
        -- 0x0004eb5c ADDI
        S.R13 = BitAnd((S.R13 + (1984)), 0xFFFFFFFF)
        -- 0x0004eb60 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004eb64 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004eb68 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004eb6c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004eb70 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x0004eb74 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eb78 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004eb7c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004eb80 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004eb84 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eb8c else S.pc = 0x4eb88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb54] = 13

EsoDoom.AotBlocks[0x4eb88] = function(S)
        -- 0x0004eb88 JAL
        S.pc = 0x51074
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb88] = 1

EsoDoom.AotBlocks[0x4eb8c] = function(S)
        -- 0x0004eb8c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004eb90 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004eb94 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4eb9c else S.pc = 0x4eb98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb8c] = 3

EsoDoom.AotBlocks[0x4eb98] = function(S)
        -- 0x0004eb98 JAL
        S.pc = 0x508a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb98] = 1

EsoDoom.AotBlocks[0x4eb9c] = function(S)
        -- 0x0004eb9c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004eba0 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004eba4 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004eba8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004ebac ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004ebb0 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004ebb4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004ebb8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ebbc SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004ebc0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ebc4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ebc8 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ebd0 else S.pc = 0x4ebcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eb9c] = 12

EsoDoom.AotBlocks[0x4ebcc] = function(S)
        -- 0x0004ebcc JAL
        S.pc = 0x508e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebcc] = 1

EsoDoom.AotBlocks[0x4ebd0] = function(S)
        -- 0x0004ebd0 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ebd8 else S.pc = 0x4ebd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebd0] = 1

EsoDoom.AotBlocks[0x4ebd4] = function(S)
        -- 0x0004ebd4 JAL
        S.pc = 0x5130c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebd4] = 1

EsoDoom.AotBlocks[0x4ebd8] = function(S)
        -- 0x0004ebd8 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004ebdc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004ebe0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004ebe4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004ebe8 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004ebec SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ebf0 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004ebf4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ebf8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8d8 else S.pc = 0x4ebfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebd8] = 9

EsoDoom.AotBlocks[0x4ebfc] = function(S)
        -- 0x0004ebfc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ec00 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ec04 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ec08 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004ec0c SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004ec10 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ec14 JAL
        S.R1 = 0x4ec18
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4ebfc] = 7

EsoDoom.AotBlocks[0x4ec18] = function(S)
        -- 0x0004ec18 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4ec1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec18] = 1

EsoDoom.AotBlocks[0x4ec1c] = function(S)
        -- 0x0004ec1c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ec20 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ec24 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004ec28 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ec2c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ec30 JAL
        S.pc = 0x4e8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec1c] = 6

EsoDoom.AotBlocks[0x4ec34] = function(S)
        -- 0x0004ec34 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004ec38 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ec3c AUIPC
        S.R30 = 0x47cc3c
        -- 0x0004ec40 ADDI
        S.R30 = BitAnd((S.R30 + (-836)), 0xFFFFFFFF)
        -- 0x0004ec44 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ecc4 else S.pc = 0x4ec48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec34] = 5

EsoDoom.AotBlocks[0x4ec48] = function(S)
        -- 0x0004ec48 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ec4c ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ec50 ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004ec54 ADDI
        S.R8 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ec58 AUIPC
        S.R22 = 0x47cc58
        -- 0x0004ec5c ADDI
        S.R22 = BitAnd((S.R22 + (-864)), 0xFFFFFFFF)
        -- 0x0004ec60 JAL
        S.pc = 0x4ec6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec48] = 7

EsoDoom.AotBlocks[0x4ec64] = function(S)
        -- 0x0004ec64 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x0004ec68 BGE
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ecb4 else S.pc = 0x4ec6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec64] = 2

EsoDoom.AotBlocks[0x4ec6c] = function(S)
        -- 0x0004ec6c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004ec70 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004ec74 SW
        S.mem[(S.R14 + (0))] = S.R22
        -- 0x0004ec78 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004ec7c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ec80 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ec84 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004ec88 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ec64 else S.pc = 0x4ec8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec6c] = 8

EsoDoom.AotBlocks[0x4ec8c] = function(S)
        -- 0x0004ec8c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ec90 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ec94 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ec98 JAL
        S.R1 = 0x4ec9c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec8c] = 4

EsoDoom.AotBlocks[0x4ec9c] = function(S)
        -- 0x0004ec9c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4eca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ec9c] = 1

EsoDoom.AotBlocks[0x4eca0] = function(S)
        -- 0x0004eca0 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x0004eca4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004eca8 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ecac ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ecb0 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ec6c else S.pc = 0x4ecb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eca0] = 5

EsoDoom.AotBlocks[0x4ecb4] = function(S)
        -- 0x0004ecb4 ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ecb8 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ecbc ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ecc0 ADDI
        S.R30 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004ecc4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ecc8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004eccc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ecd0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ecd4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004ecd8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ecdc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ece0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8ec else S.pc = 0x4ece4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecb4] = 12

EsoDoom.AotBlocks[0x4ecc4] = function(S)
        -- 0x0004ecc4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ecc8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004eccc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ecd0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004ecd4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004ecd8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ecdc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ece0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8ec else S.pc = 0x4ece4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecc4] = 8

EsoDoom.AotBlocks[0x4ece4] = function(S)
        -- 0x0004ece4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ece8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ecec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ecf0 SW
        S.mem[(S.R2 + (36))] = S.R28
        -- 0x0004ecf4 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004ecf8 JAL
        S.R1 = 0x4ecfc
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4ece4] = 6

EsoDoom.AotBlocks[0x4ecfc] = function(S)
        -- 0x0004ecfc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4ed00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ecfc] = 1

EsoDoom.AotBlocks[0x4ed00] = function(S)
        -- 0x0004ed00 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ed04 LW
        S.R28 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004ed08 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ed0c JAL
        S.pc = 0x4e8ec
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed00] = 4

EsoDoom.AotBlocks[0x4ed10] = function(S)
        -- 0x0004ed10 LW
        S.R10 = S.mem[(S.R22 + (88))] or 0
        -- 0x0004ed14 JAL
        S.R1 = 0x4ed18
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed10] = 2

EsoDoom.AotBlocks[0x4ed18] = function(S)
        -- 0x0004ed18 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x0004ed1c LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004ed20 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0004ed24 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4e694 else S.pc = 0x4ed28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed18] = 4

EsoDoom.AotBlocks[0x4ed28] = function(S)
        -- 0x0004ed28 JAL
        S.pc = 0x4e678
        return
end
EsoDoom.AotBlockInsnCounts[0x4ed28] = 1

EsoDoom.AotBlocks[0x4edc4] = function(S)
        -- 0x0004edc4 BNE
        if S.R16 ~= S.R0 then S.pc = 0x4edcc else S.pc = 0x4edc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edc4] = 1

EsoDoom.AotBlocks[0x4edc8] = function(S)
        -- 0x0004edc8 JAL
        S.pc = 0x51868
        return
end
EsoDoom.AotBlockInsnCounts[0x4edc8] = 1

EsoDoom.AotBlocks[0x4edcc] = function(S)
        -- 0x0004edcc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004edd0 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004edd4 ANDI
        S.R22 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0004edd8 ADDI
        S.R28 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x0004eddc ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ede0 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ede4 BEQ
        if S.R22 == S.R0 then S.pc = 0x4f70c else S.pc = 0x4ede8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4edcc] = 7

EsoDoom.AotBlocks[0x4ede8] = function(S)
        -- 0x0004ede8 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004edec SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004edf0 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004edf4 BEQ
        if S.R30 == S.R0 then S.pc = 0x4e870 else S.pc = 0x4edf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ede8] = 4

EsoDoom.AotBlocks[0x4edf8] = function(S)
        -- 0x0004edf8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004edfc JAL
        S.pc = 0x4e83c
        return
end
EsoDoom.AotBlockInsnCounts[0x4edf8] = 2

EsoDoom.AotBlocks[0x4ee68] = function(S)
        -- 0x0004ee68 SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004ee6c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f9fc else S.pc = 0x4ee70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee68] = 2

EsoDoom.AotBlocks[0x4ee70] = function(S)
        -- 0x0004ee70 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ee74 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4e834 else S.pc = 0x4ee78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee70] = 2

EsoDoom.AotBlocks[0x4ee78] = function(S)
        -- 0x0004ee78 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x0004ee7c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8ac else S.pc = 0x4ee80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee78] = 2

EsoDoom.AotBlocks[0x4ee80] = function(S)
        -- 0x0004ee80 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ee84 AUIPC
        S.R22 = 0x47ce84
        -- 0x0004ee88 ADDI
        S.R22 = BitAnd((S.R22 + (-1436)), 0xFFFFFFFF)
        -- 0x0004ee8c BGE
        do local a = S.R20; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ef30 else S.pc = 0x4ee90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee80] = 4

EsoDoom.AotBlocks[0x4ee90] = function(S)
        -- 0x0004ee90 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ee94 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ee98 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ee9c SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004eea0 ADDI
        S.R25 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004eea4 SW
        S.mem[(S.R2 + (68))] = S.R16
        -- 0x0004eea8 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x0004eeac AUIPC
        S.R9 = 0x47ceac
        -- 0x0004eeb0 ADDI
        S.R9 = BitAnd((S.R9 + (-1476)), 0xFFFFFFFF)
        -- 0x0004eeb4 ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004eeb8 JAL
        S.pc = 0x4eec4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ee90] = 11

EsoDoom.AotBlocks[0x4eebc] = function(S)
        -- 0x0004eebc ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004eec0 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ef10 else S.pc = 0x4eec4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eebc] = 2

EsoDoom.AotBlocks[0x4eec4] = function(S)
        -- 0x0004eec4 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004eec8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004eecc SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004eed0 SW
        S.mem[(S.R15 + (4))] = S.R20
        -- 0x0004eed4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004eed8 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004eedc ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004eee0 BGE
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eebc else S.pc = 0x4eee4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eec4] = 8

EsoDoom.AotBlocks[0x4eee4] = function(S)
        -- 0x0004eee4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004eee8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004eeec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004eef0 JAL
        S.R1 = 0x4eef4
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4eee4] = 4

EsoDoom.AotBlocks[0x4eef4] = function(S)
        -- 0x0004eef4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4eef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eef4] = 1

EsoDoom.AotBlocks[0x4eef8] = function(S)
        -- 0x0004eef8 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004eefc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ef00 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004ef04 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ef08 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef0c BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4eec4 else S.pc = 0x4ef10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eef8] = 6

EsoDoom.AotBlocks[0x4ef10] = function(S)
        -- 0x0004ef10 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ef14 LW
        S.R16 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004ef18 LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004ef1c ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004ef20 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004ef24 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004ef28 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ef2c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ef30 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ef34 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004ef38 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004ef3c SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ef40 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ef44 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ef48 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef4c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ef50 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8ac else S.pc = 0x4ef54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef10] = 17

EsoDoom.AotBlocks[0x4ef30] = function(S)
        -- 0x0004ef30 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004ef34 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004ef38 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004ef3c SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004ef40 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004ef44 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004ef48 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ef4c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004ef50 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8ac else S.pc = 0x4ef54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef30] = 9

EsoDoom.AotBlocks[0x4ef54] = function(S)
        -- 0x0004ef54 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ef58 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004ef5c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004ef60 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004ef64 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004ef68 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004ef6c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004ef70 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004ef74 JAL
        S.R1 = 0x4ef78
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef54] = 9

EsoDoom.AotBlocks[0x4ef78] = function(S)
        -- 0x0004ef78 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4ef7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef78] = 1

EsoDoom.AotBlocks[0x4ef7c] = function(S)
        -- 0x0004ef7c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004ef80 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004ef84 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004ef88 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x100)
        -- 0x0004ef8c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004ef90 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004ef94 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004ef98 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004ef9c BEQ
        if S.R14 == S.R0 then S.pc = 0x4e8b4 else S.pc = 0x4efa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ef7c] = 9

EsoDoom.AotBlocks[0x4efa0] = function(S)
        -- 0x0004efa0 ADDI
        S.R14 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004efa4 BGE
        do local a = S.R14; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f72c else S.pc = 0x4efa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efa0] = 2

EsoDoom.AotBlocks[0x4efa8] = function(S)
        -- 0x0004efa8 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004efac FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0004efb0 OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x0004efb4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4eb4c else S.pc = 0x4efb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efa8] = 4

EsoDoom.AotBlocks[0x4efb8] = function(S)
        -- 0x0004efb8 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004efbc AUIPC
        S.R14 = 0x67fbc
        -- 0x0004efc0 ADDI
        S.R14 = BitAnd((S.R14 + (860)), 0xFFFFFFFF)
        -- 0x0004efc4 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0004efc8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004efcc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004efd0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004efd4 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004efd8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004efdc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004efe0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004efe4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004efe8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4eff0 else S.pc = 0x4efec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4efb8] = 13

EsoDoom.AotBlocks[0x4efec] = function(S)
        -- 0x0004efec JAL
        S.pc = 0x5049c
        return
end
EsoDoom.AotBlockInsnCounts[0x4efec] = 1

EsoDoom.AotBlocks[0x4eff0] = function(S)
        -- 0x0004eff0 LW
        S.R15 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004eff4 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004eff8 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fc88 else S.pc = 0x4effc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4eff0] = 3

EsoDoom.AotBlocks[0x4effc] = function(S)
        -- 0x0004effc LW
        S.R14 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004f000 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f004 LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004f008 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004f00c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004f010 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f014 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004f018 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f01c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004f020 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f024 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f028 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f030 else S.pc = 0x4f02c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4effc] = 12

EsoDoom.AotBlocks[0x4f02c] = function(S)
        -- 0x0004f02c JAL
        S.pc = 0x50144
        return
end
EsoDoom.AotBlockInsnCounts[0x4f02c] = 1

EsoDoom.AotBlocks[0x4f030] = function(S)
        -- 0x0004f030 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f034 ADDI
        S.R9 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004f038 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8dc else S.pc = 0x4f03c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f030] = 3

EsoDoom.AotBlocks[0x4f03c] = function(S)
        -- 0x0004f03c ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f040 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f044 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f04c else S.pc = 0x4f048 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f03c] = 3

EsoDoom.AotBlocks[0x4f048] = function(S)
        -- 0x0004f048 JAL
        S.pc = 0x51698
        return
end
EsoDoom.AotBlockInsnCounts[0x4f048] = 1

EsoDoom.AotBlocks[0x4f04c] = function(S)
        -- 0x0004f04c ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f050 ADDI
        S.R25 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f054 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f058 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004f05c ADDI
        S.R9 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004f060 AUIPC
        S.R8 = 0x47d060
        -- 0x0004f064 ADDI
        S.R8 = BitAnd((S.R8 + (-1912)), 0xFFFFFFFF)
        -- 0x0004f068 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004f06c JAL
        S.pc = 0x4f07c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f04c] = 9

EsoDoom.AotBlocks[0x4f070] = function(S)
        -- 0x0004f070 ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004f074 BLT
        do local a = S.R24; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f07c else S.pc = 0x4f078 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f070] = 2

EsoDoom.AotBlocks[0x4f078] = function(S)
        -- 0x0004f078 JAL
        S.pc = 0x50624
        return
end
EsoDoom.AotBlockInsnCounts[0x4f078] = 1

EsoDoom.AotBlocks[0x4f07c] = function(S)
        -- 0x0004f07c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004f080 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004f084 SW
        S.mem[(S.R14 + (0))] = S.R8
        -- 0x0004f088 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004f08c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f090 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004f094 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004f098 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f070 else S.pc = 0x4f09c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f07c] = 8

EsoDoom.AotBlocks[0x4f09c] = function(S)
        -- 0x0004f09c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f0a0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f0a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f0a8 JAL
        S.R1 = 0x4f0ac
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f09c] = 4

EsoDoom.AotBlocks[0x4f0ac] = function(S)
        -- 0x0004f0ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4f0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f0ac] = 1

EsoDoom.AotBlocks[0x4f0b0] = function(S)
        -- 0x0004f0b0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f0b4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f0b8 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f0bc JAL
        S.pc = 0x4f070
        return
end
EsoDoom.AotBlockInsnCounts[0x4f0b0] = 4

EsoDoom.AotBlocks[0x4f100] = function(S)
        -- 0x0004f100 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f104 ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0004f108 SW
        S.mem[(S.R2 + (36))] = S.R16
        -- 0x0004f10c SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004f110 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0004f114 JAL
        S.R1 = 0x4f118
        S.pc = 0x53f50
        return
end
EsoDoom.AotBlockInsnCounts[0x4f100] = 6

EsoDoom.AotBlocks[0x4f118] = function(S)
        -- 0x0004f118 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0004f11c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f120 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004f124 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004f128 LW
        S.R16 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004f12c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f134 else S.pc = 0x4f130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f118] = 6

EsoDoom.AotBlocks[0x4f130] = function(S)
        -- 0x0004f130 JAL
        S.pc = 0x51608
        return
end
EsoDoom.AotBlockInsnCounts[0x4f130] = 1

EsoDoom.AotBlocks[0x4f134] = function(S)
        -- 0x0004f134 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f138 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0004f13c XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004f140 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004f144 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0004f148 BEQ
        if S.R14 == S.R0 then S.pc = 0x4f150 else S.pc = 0x4f14c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f134] = 6

EsoDoom.AotBlocks[0x4f14c] = function(S)
        -- 0x0004f14c ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004f150 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x0004f154 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f158 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f15c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f160 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f164 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0004f168 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f14c] = 8

EsoDoom.AotBlocks[0x4f150] = function(S)
        -- 0x0004f150 SW
        S.mem[(S.R2 + (24))] = S.R22
        -- 0x0004f154 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f158 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f15c SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f160 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f164 ADDI
        S.R24 = BitAnd((S.R0 + (115)), 0xFFFFFFFF)
        -- 0x0004f168 JAL
        S.pc = 0x4e81c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f150] = 7

EsoDoom.AotBlocks[0x4f1f4] = function(S)
        -- 0x0004f1f4 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f1f8 BEQ
        if S.R30 == S.R0 then S.pc = 0x4edc4 else S.pc = 0x4f1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f1f4] = 2

EsoDoom.AotBlocks[0x4f1f8] = function(S)
        -- 0x0004f1f8 BEQ
        if S.R30 == S.R0 then S.pc = 0x4edc4 else S.pc = 0x4f1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f1f8] = 1

EsoDoom.AotBlocks[0x4f1fc] = function(S)
        -- 0x0004f1fc ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0004f200 JAL
        S.pc = 0x4edc4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f1fc] = 2

EsoDoom.AotBlocks[0x4f518] = function(S)
        -- 0x0004f518 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f51c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f520 ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f524 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f528 ADDI
        S.R26 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0004f52c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0004f530 JAL
        S.pc = 0x4f1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4f518] = 7

EsoDoom.AotBlocks[0x4f548] = function(S)
        -- 0x0004f548 SUB
        S.R29 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004f54c BGE
        do local a = S.R0; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8a4 else S.pc = 0x4f550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f548] = 2

EsoDoom.AotBlocks[0x4f550] = function(S)
        -- 0x0004f550 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f554 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f558 AUIPC
        S.R22 = 0x47c558
        -- 0x0004f55c ADDI
        S.R22 = BitAnd((S.R22 + (912)), 0xFFFFFFFF)
        -- 0x0004f560 BGE
        do local a = S.R30; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f610 else S.pc = 0x4f564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f550] = 5

EsoDoom.AotBlocks[0x4f564] = function(S)
        -- 0x0004f564 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f568 SW
        S.mem[(S.R2 + (72))] = S.R9
        -- 0x0004f56c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f570 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f574 ADDI
        S.R8 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004f578 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f57c ADDI
        S.R25 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004f580 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f584 AUIPC
        S.R9 = 0x47c584
        -- 0x0004f588 ADDI
        S.R9 = BitAnd((S.R9 + (868)), 0xFFFFFFFF)
        -- 0x0004f58c ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004f590 JAL
        S.pc = 0x4f59c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f564] = 12

EsoDoom.AotBlocks[0x4f594] = function(S)
        -- 0x0004f594 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f598 BGE
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f5ec else S.pc = 0x4f59c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f594] = 2

EsoDoom.AotBlocks[0x4f59c] = function(S)
        -- 0x0004f59c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004f5a0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f5a4 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004f5a8 SW
        S.mem[(S.R15 + (4))] = S.R30
        -- 0x0004f5ac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f5b0 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f5b4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004f5b8 BGE
        do local a = S.R5; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f594 else S.pc = 0x4f5bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f59c] = 8

EsoDoom.AotBlocks[0x4f5bc] = function(S)
        -- 0x0004f5bc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f5c0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f5c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f5c8 JAL
        S.R1 = 0x4f5cc
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5bc] = 4

EsoDoom.AotBlocks[0x4f5cc] = function(S)
        -- 0x0004f5cc BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4f5d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5cc] = 1

EsoDoom.AotBlocks[0x4f5d0] = function(S)
        -- 0x0004f5d0 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f5d4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f5d8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f5dc LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f5e0 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f5e4 ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f5e8 BLT
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f59c else S.pc = 0x4f5ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5d0] = 7

EsoDoom.AotBlocks[0x4f5ec] = function(S)
        -- 0x0004f5ec ADDI
        S.R13 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004f5f0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f5f4 ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f5f8 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f5fc LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f600 LW
        S.R9 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f604 ADDI
        S.R29 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f608 ADDI
        S.R16 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004f60c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004f610 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x0004f614 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f618 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004f61c SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x0004f620 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f624 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f628 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f62c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f630 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8a4 else S.pc = 0x4f634 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f5ec] = 18

EsoDoom.AotBlocks[0x4f610] = function(S)
        -- 0x0004f610 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x0004f614 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f618 SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004f61c SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x0004f620 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f624 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f628 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f62c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f630 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8a4 else S.pc = 0x4f634 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f610] = 9

EsoDoom.AotBlocks[0x4f634] = function(S)
        -- 0x0004f634 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f638 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f63c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f640 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f644 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f648 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f64c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f650 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f654 JAL
        S.R1 = 0x4f658
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f634] = 9

EsoDoom.AotBlocks[0x4f658] = function(S)
        -- 0x0004f658 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4f65c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f658] = 1

EsoDoom.AotBlocks[0x4f65c] = function(S)
        -- 0x0004f65c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f660 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f664 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f668 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f66c LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f670 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f674 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f678 JAL
        S.pc = 0x4e8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f65c] = 8

EsoDoom.AotBlocks[0x4f67c] = function(S)
        -- 0x0004f67c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f680 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f684 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f688 JAL
        S.R1 = 0x4f68c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f67c] = 4

EsoDoom.AotBlocks[0x4f68c] = function(S)
        -- 0x0004f68c BEQ
        if S.R10 == S.R0 then S.pc = 0x4e904 else S.pc = 0x4f690 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f68c] = 1

EsoDoom.AotBlocks[0x4f690] = function(S)
        -- 0x0004f690 LW
        S.R22 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f694 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f698 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f6a8 else S.pc = 0x4f69c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f690] = 3

EsoDoom.AotBlocks[0x4f694] = function(S)
        -- 0x0004f694 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f698 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f6a8 else S.pc = 0x4f69c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f694] = 2

EsoDoom.AotBlocks[0x4f69c] = function(S)
        -- 0x0004f69c LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004f6a0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f6a4 JAL
        S.R1 = 0x4f6a8
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x4f69c] = 3

EsoDoom.AotBlocks[0x4f6a8] = function(S)
        -- 0x0004f6a8 LH
        do local a = S.R22 + (12); local m = a % 4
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
        -- 0x0004f6ac LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004f6b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004f6b4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4f6c0 else S.pc = 0x4f6b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6a8] = 4

EsoDoom.AotBlocks[0x4f6ac] = function(S)
        -- 0x0004f6ac LW
        S.R14 = S.mem[(S.R22 + (100))] or 0
        -- 0x0004f6b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0004f6b4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4f6c0 else S.pc = 0x4f6b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6ac] = 3

EsoDoom.AotBlocks[0x4f6b8] = function(S)
        -- 0x0004f6b8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0004f6bc BEQ
        if S.R14 == S.R0 then S.pc = 0x503f0 else S.pc = 0x4f6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6b8] = 2

EsoDoom.AotBlocks[0x4f6c0] = function(S)
        -- 0x0004f6c0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0004f6c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4f6cc else S.pc = 0x4f6c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6c0] = 2

EsoDoom.AotBlocks[0x4f6c8] = function(S)
        -- 0x0004f6c8 JAL
        S.pc = 0x51424
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6c8] = 1

EsoDoom.AotBlocks[0x4f6cc] = function(S)
        -- 0x0004f6cc LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x0004f6d0 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x0004f6d4 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x0004f6d8 LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x0004f6dc LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x0004f6e0 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x0004f6e4 LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x0004f6e8 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x0004f6ec LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x0004f6f0 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004f6f4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004f6f8 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004f6fc LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004f700 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004f704 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004f708 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6cc] = 16

EsoDoom.AotBlocks[0x4f6f0] = function(S)
        -- 0x0004f6f0 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x0004f6f4 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004f6f8 LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x0004f6fc LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x0004f700 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x0004f704 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x0004f708 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f6f0] = 7

EsoDoom.AotBlocks[0x4f70c] = function(S)
        -- 0x0004f70c SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x0004f710 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0004f714 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x0004f718 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f71c BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f900 else S.pc = 0x4f720 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f70c] = 5

EsoDoom.AotBlocks[0x4f720] = function(S)
        -- 0x0004f720 BEQ
        if S.R30 == S.R0 then S.pc = 0x4e870 else S.pc = 0x4f724 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f720] = 1

EsoDoom.AotBlocks[0x4f724] = function(S)
        -- 0x0004f724 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004f728 JAL
        S.pc = 0x4e83c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f724] = 2

EsoDoom.AotBlocks[0x4f72c] = function(S)
        -- 0x0004f72c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f730 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f734 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f738 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x0004f73c ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0004f740 ADDI
        S.R11 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f744 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fa04 else S.pc = 0x4f748 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f72c] = 7

EsoDoom.AotBlocks[0x4f748] = function(S)
        -- 0x0004f748 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004f74c SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f750 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004f754 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f758 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f75c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f760 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50328 else S.pc = 0x4f764 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f748] = 7

EsoDoom.AotBlocks[0x4f764] = function(S)
        -- 0x0004f764 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004f768 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004f76c ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f770 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004f774 SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x0004f778 SW
        S.mem[(S.R11 + (4))] = S.R15
        -- 0x0004f77c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f780 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f784 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f788 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f78c BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50364 else S.pc = 0x4f790 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f764] = 11

EsoDoom.AotBlocks[0x4f790] = function(S)
        -- 0x0004f790 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0004f794 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0004f798 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004f79c OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x0004f7a0 ADDI
        S.R8 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004f7a4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4fa60 else S.pc = 0x4f7a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f790] = 6

EsoDoom.AotBlocks[0x4f7a8] = function(S)
        -- 0x0004f7a8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f7ac ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0004f7b0 ADDI
        S.R15 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0004f7b4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f7b8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f7bc SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f7c0 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0004f7c4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f7c8 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50080 else S.pc = 0x4f7cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7a8] = 9

EsoDoom.AotBlocks[0x4f7cc] = function(S)
        -- 0x0004f7cc ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f7d0 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004f7d4 ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0004f7d8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f7dc ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004f7e0 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f7e4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f7e8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f7ec SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x0004f7f0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f7f4 ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f7f8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8dc else S.pc = 0x4f7fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7cc] = 12

EsoDoom.AotBlocks[0x4f7d0] = function(S)
        -- 0x0004f7d0 LW
        S.R14 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004f7d4 ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0004f7d8 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004f7dc ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004f7e0 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004f7e4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f7e8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004f7ec SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x0004f7f0 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f7f4 ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004f7f8 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4e8dc else S.pc = 0x4f7fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7d0] = 11

EsoDoom.AotBlocks[0x4f7fc] = function(S)
        -- 0x0004f7fc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f800 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f804 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f808 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004f80c SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004f810 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004f814 JAL
        S.R1 = 0x4f818
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f7fc] = 7

EsoDoom.AotBlocks[0x4f818] = function(S)
        -- 0x0004f818 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4f81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f818] = 1

EsoDoom.AotBlocks[0x4f81c] = function(S)
        -- 0x0004f81c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f820 LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f824 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004f828 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004f82c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f830 JAL
        S.pc = 0x4e8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4f81c] = 6

EsoDoom.AotBlocks[0x4f834] = function(S)
        -- 0x0004f834 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f838 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f83c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f840 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f844 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0004f848 SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f84c SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f850 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f854 JAL
        S.R1 = 0x4f858
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f834] = 9

EsoDoom.AotBlocks[0x4f858] = function(S)
        -- 0x0004f858 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4f85c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f858] = 1

EsoDoom.AotBlocks[0x4f85c] = function(S)
        -- 0x0004f85c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f860 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f864 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f868 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f86c LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f870 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f874 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f878 JAL
        S.pc = 0x4e89c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f85c] = 8

EsoDoom.AotBlocks[0x4f900] = function(S)
        -- 0x0004f900 ADDI
        S.R22 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004f904 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f908 AUIPC
        S.R30 = 0x47c908
        -- 0x0004f90c ADDI
        S.R30 = BitAnd((S.R30 + (-16)), 0xFFFFFFFF)
        -- 0x0004f910 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f9c0 else S.pc = 0x4f914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f900] = 5

EsoDoom.AotBlocks[0x4f904] = function(S)
        -- 0x0004f904 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f908 AUIPC
        S.R30 = 0x47c908
        -- 0x0004f90c ADDI
        S.R30 = BitAnd((S.R30 + (-16)), 0xFFFFFFFF)
        -- 0x0004f910 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f9c0 else S.pc = 0x4f914 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f904] = 4

EsoDoom.AotBlocks[0x4f914] = function(S)
        -- 0x0004f914 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f918 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0004f91c ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f920 SW
        S.mem[(S.R2 + (64))] = S.R17
        -- 0x0004f924 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004f928 SW
        S.mem[(S.R2 + (68))] = S.R6
        -- 0x0004f92c SW
        S.mem[(S.R2 + (72))] = S.R16
        -- 0x0004f930 ADDI
        S.R25 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004f934 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0004f938 AUIPC
        S.R9 = 0x47c938
        -- 0x0004f93c ADDI
        S.R9 = BitAnd((S.R9 + (-64)), 0xFFFFFFFF)
        -- 0x0004f940 JAL
        S.pc = 0x4f94c
        return
end
EsoDoom.AotBlockInsnCounts[0x4f914] = 12

EsoDoom.AotBlocks[0x4f944] = function(S)
        -- 0x0004f944 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f948 BGE
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f99c else S.pc = 0x4f94c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f944] = 2

EsoDoom.AotBlocks[0x4f94c] = function(S)
        -- 0x0004f94c ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004f950 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f954 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0004f958 SW
        S.mem[(S.R15 + (4))] = S.R29
        -- 0x0004f95c SW
        S.mem[(S.R2 + (184))] = S.R10
        -- 0x0004f960 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0004f964 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004f968 BGE
        do local a = S.R7; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f944 else S.pc = 0x4f96c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f94c] = 8

EsoDoom.AotBlocks[0x4f96c] = function(S)
        -- 0x0004f96c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004f970 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004f974 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004f978 JAL
        S.R1 = 0x4f97c
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4f96c] = 4

EsoDoom.AotBlocks[0x4f97c] = function(S)
        -- 0x0004f97c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4f980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f97c] = 1

EsoDoom.AotBlocks[0x4f980] = function(S)
        -- 0x0004f980 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004f984 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0004f988 LW
        S.R10 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004f98c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004f990 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004f994 ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f998 BLT
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4f94c else S.pc = 0x4f99c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f980] = 7

EsoDoom.AotBlocks[0x4f99c] = function(S)
        -- 0x0004f99c ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004f9a0 LW
        S.R17 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004f9a4 LW
        S.R6 = S.mem[(S.R2 + (68))] or 0
        -- 0x0004f9a8 LW
        S.R16 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004f9ac LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0004f9b0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0004f9b4 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004f9b8 ADDI
        S.R28 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0004f9bc ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004f9c0 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004f9c4 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f9c8 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f9cc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f9d0 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004f9d4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004f9d8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f9dc BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50400 else S.pc = 0x4f9e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f99c] = 17

EsoDoom.AotBlocks[0x4f9c0] = function(S)
        -- 0x0004f9c0 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004f9c4 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004f9c8 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004f9cc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004f9d0 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x0004f9d4 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x0004f9d8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004f9dc BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50400 else S.pc = 0x4f9e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9c0] = 8

EsoDoom.AotBlocks[0x4f9e0] = function(S)
        -- 0x0004f9e0 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004f9e4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004f9e8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4fca8 else S.pc = 0x4f9ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9e0] = 3

EsoDoom.AotBlocks[0x4f9ec] = function(S)
        -- 0x0004f9ec BNE
        if S.R22 ~= S.R0 then S.pc = 0x4f9f4 else S.pc = 0x4f9f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9ec] = 1

EsoDoom.AotBlocks[0x4f9f0] = function(S)
        -- 0x0004f9f0 JAL
        S.pc = 0x4e8a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9f0] = 1

EsoDoom.AotBlocks[0x4f9f4] = function(S)
        -- 0x0004f9f4 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004f9f8 JAL
        S.pc = 0x4e870
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9f4] = 2

EsoDoom.AotBlocks[0x4f9fc] = function(S)
        -- 0x0004f9fc LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fa00 JAL
        S.pc = 0x4f904
        return
end
EsoDoom.AotBlockInsnCounts[0x4f9fc] = 2

EsoDoom.AotBlocks[0x4fa04] = function(S)
        -- 0x0004fa04 AND
        S.R10 = EsoDoom.BitAnd(S.R6, S.R14)
        -- 0x0004fa08 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f748 else S.pc = 0x4fa0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa04] = 2

EsoDoom.AotBlocks[0x4fa0c] = function(S)
        -- 0x0004fa0c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004fa10 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004fa14 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fa18 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004fa1c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fa20 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7d0 else S.pc = 0x4fa24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa0c] = 6

EsoDoom.AotBlocks[0x4fa24] = function(S)
        -- 0x0004fa24 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004fa28 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fa2c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fa30 SW
        S.mem[(S.R2 + (64))] = S.R28
        -- 0x0004fa34 SW
        S.mem[(S.R2 + (36))] = S.R6
        -- 0x0004fa38 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004fa3c JAL
        S.R1 = 0x4fa40
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa24] = 7

EsoDoom.AotBlocks[0x4fa40] = function(S)
        -- 0x0004fa40 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4fa44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa40] = 1

EsoDoom.AotBlocks[0x4fa44] = function(S)
        -- 0x0004fa44 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fa48 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fa4c LW
        S.R28 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004fa50 LW
        S.R6 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004fa54 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004fa58 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fa5c JAL
        S.pc = 0x4f7d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa44] = 7

EsoDoom.AotBlocks[0x4fa60] = function(S)
        -- 0x0004fa60 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fa64 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004fa68 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f7d0 else S.pc = 0x4fa6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa60] = 3

EsoDoom.AotBlocks[0x4fa6c] = function(S)
        -- 0x0004fa6c ADDI
        S.R15 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x0004fa70 AUIPC
        S.R22 = 0x47ca70
        -- 0x0004fa74 ADDI
        S.R22 = BitAnd((S.R22 + (-392)), 0xFFFFFFFF)
        -- 0x0004fa78 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50060 else S.pc = 0x4fa7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa6c] = 4

EsoDoom.AotBlocks[0x4fa7c] = function(S)
        -- 0x0004fa7c ADDI
        S.R25 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004fa80 ADDI
        S.R9 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004fa84 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fa88 ADDI
        S.R26 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004fa8c SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004fa90 AUIPC
        S.R8 = 0x47ca90
        -- 0x0004fa94 ADDI
        S.R8 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0004fa98 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004fa9c JAL
        S.pc = 0x4faa8
        return
end
EsoDoom.AotBlockInsnCounts[0x4fa7c] = 9

EsoDoom.AotBlocks[0x4faa0] = function(S)
        -- 0x0004faa0 ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004faa4 BGE
        do local a = S.R9; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5004c else S.pc = 0x4faa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4faa0] = 2

EsoDoom.AotBlocks[0x4faa8] = function(S)
        -- 0x0004faa8 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004faac ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0004fab0 SW
        S.mem[(S.R11 + (0))] = S.R8
        -- 0x0004fab4 SW
        S.mem[(S.R11 + (4))] = S.R9
        -- 0x0004fab8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fabc SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0004fac0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0004fac4 BGE
        do local a = S.R24; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4faa0 else S.pc = 0x4fac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4faa8] = 8

EsoDoom.AotBlocks[0x4fac8] = function(S)
        -- 0x0004fac8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004facc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fad0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fad4 JAL
        S.R1 = 0x4fad8
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4fac8] = 4

EsoDoom.AotBlocks[0x4fad8] = function(S)
        -- 0x0004fad8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4fadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fad8] = 1

EsoDoom.AotBlocks[0x4fadc] = function(S)
        -- 0x0004fadc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fae0 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fae4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fae8 JAL
        S.pc = 0x4faa0
        return
end
EsoDoom.AotBlockInsnCounts[0x4fadc] = 4

EsoDoom.AotBlocks[0x4faec] = function(S)
        -- 0x0004faec LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004faf0 ADDI
        S.R9 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004faf4 BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fafc else S.pc = 0x4faf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4faec] = 3

EsoDoom.AotBlocks[0x4faf8] = function(S)
        -- 0x0004faf8 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004fafc BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb2c else S.pc = 0x4fb00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4faf8] = 2

EsoDoom.AotBlocks[0x4fafc] = function(S)
        -- 0x0004fafc BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb2c else S.pc = 0x4fb00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fafc] = 1

EsoDoom.AotBlocks[0x4fb00] = function(S)
        -- 0x0004fb00 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fb04 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0004fb08 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0004fb0c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004fb10 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0004fb14 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fb18 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004fb1c ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fb20 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fb24 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb2c else S.pc = 0x4fb28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb00] = 10

EsoDoom.AotBlocks[0x4fb28] = function(S)
        -- 0x0004fb28 JAL
        S.pc = 0x5111c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb28] = 1

EsoDoom.AotBlocks[0x4fb2c] = function(S)
        -- 0x0004fb2c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R9, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004fb30 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004fb34 AND
        S.R9 = EsoDoom.BitAnd(S.R9, S.R14)
        -- 0x0004fb38 SUB
        S.R9 = BitAnd((S.R16 - S.R9), 0xFFFFFFFF)
        -- 0x0004fb3c BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x50690 else S.pc = 0x4fb40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb2c] = 5

EsoDoom.AotBlocks[0x4fb40] = function(S)
        -- 0x0004fb40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x400)
        -- 0x0004fb44 ADD
        S.R22 = BitAnd((S.R26 + S.R16), 0xFFFFFFFF)
        -- 0x0004fb48 BEQ
        if S.R14 == S.R0 then S.pc = 0x4fb50 else S.pc = 0x4fb4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb40] = 3

EsoDoom.AotBlocks[0x4fb4c] = function(S)
        -- 0x0004fb4c JAL
        S.pc = 0x50e00
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb4c] = 1

EsoDoom.AotBlocks[0x4fb50] = function(S)
        -- 0x0004fb50 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0004fb54 LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fb58 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fb64 else S.pc = 0x4fb5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb50] = 3

EsoDoom.AotBlocks[0x4fb5c] = function(S)
        -- 0x0004fb5c ANDI
        S.R14 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0004fb60 BEQ
        if S.R14 == S.R0 then S.pc = 0x50924 else S.pc = 0x4fb64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb5c] = 2

EsoDoom.AotBlocks[0x4fb64] = function(S)
        -- 0x0004fb64 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fb68 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004fb6c LW
        S.R13 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004fb70 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004fb74 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004fb78 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x0004fb7c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004fb80 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fb84 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x0004fb88 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fb8c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fb90 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fb98 else S.pc = 0x4fb94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb64] = 12

EsoDoom.AotBlocks[0x4fb94] = function(S)
        -- 0x0004fb94 JAL
        S.pc = 0x51168
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb94] = 1

EsoDoom.AotBlocks[0x4fb98] = function(S)
        -- 0x0004fb98 LW
        S.R14 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004fb9c ADD
        S.R15 = BitAnd((S.R26 + S.R14), 0xFFFFFFFF)
        -- 0x0004fba0 SUB
        S.R24 = BitAnd((S.R15 - S.R22), 0xFFFFFFFF)
        -- 0x0004fba4 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x0004fba8 BGE
        do local a = S.R9; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbb0 else S.pc = 0x4fbac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fb98] = 5

EsoDoom.AotBlocks[0x4fbac] = function(S)
        -- 0x0004fbac ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004fbb0 BGE
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbe0 else S.pc = 0x4fbb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbac] = 2

EsoDoom.AotBlocks[0x4fbb0] = function(S)
        -- 0x0004fbb0 BGE
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbe0 else S.pc = 0x4fbb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbb0] = 1

EsoDoom.AotBlocks[0x4fbb4] = function(S)
        -- 0x0004fbb4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fbb8 ADD
        S.R12 = BitAnd((S.R12 + S.R24), 0xFFFFFFFF)
        -- 0x0004fbbc SW
        S.mem[(S.R8 + (0))] = S.R22
        -- 0x0004fbc0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004fbc4 SW
        S.mem[(S.R8 + (4))] = S.R24
        -- 0x0004fbc8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fbcc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004fbd0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fbd4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0004fbd8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fbe0 else S.pc = 0x4fbdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbb4] = 10

EsoDoom.AotBlocks[0x4fbdc] = function(S)
        -- 0x0004fbdc JAL
        S.pc = 0x51260
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbdc] = 1

EsoDoom.AotBlocks[0x4fbe0] = function(S)
        -- 0x0004fbe0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R24, 0xffffffff), 0xFFFFFFFF)
        -- 0x0004fbe4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0004fbe8 AND
        S.R24 = EsoDoom.BitAnd(S.R24, S.R15)
        -- 0x0004fbec SUB
        S.R9 = BitAnd((S.R9 - S.R24), 0xFFFFFFFF)
        -- 0x0004fbf0 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fbf8 else S.pc = 0x4fbf4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbe0] = 5

EsoDoom.AotBlocks[0x4fbf4] = function(S)
        -- 0x0004fbf4 JAL
        S.pc = 0x4e8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbf4] = 1

EsoDoom.AotBlocks[0x4fbf8] = function(S)
        -- 0x0004fbf8 ADDI
        S.R24 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004fbfc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fc00 BLT
        do local a = S.R24; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fc08 else S.pc = 0x4fc04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fbf8] = 3

EsoDoom.AotBlocks[0x4fc04] = function(S)
        -- 0x0004fc04 JAL
        S.pc = 0x51698
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc04] = 1

EsoDoom.AotBlocks[0x4fc08] = function(S)
        -- 0x0004fc08 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004fc0c ADDI
        S.R25 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004fc10 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004fc14 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x0004fc18 ADDI
        S.R9 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004fc1c AUIPC
        S.R8 = 0x47cc1c
        -- 0x0004fc20 ADDI
        S.R8 = BitAnd((S.R8 + (-820)), 0xFFFFFFFF)
        -- 0x0004fc24 ADDI
        S.R22 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004fc28 JAL
        S.pc = 0x4fc34
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc08] = 9

EsoDoom.AotBlocks[0x4fc2c] = function(S)
        -- 0x0004fc2c ADDI
        S.R25 = BitAnd((S.R25 + (-16)), 0xFFFFFFFF)
        -- 0x0004fc30 BGE
        do local a = S.R24; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x50624 else S.pc = 0x4fc34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc2c] = 2

EsoDoom.AotBlocks[0x4fc34] = function(S)
        -- 0x0004fc34 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0004fc38 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004fc3c SW
        S.mem[(S.R14 + (0))] = S.R8
        -- 0x0004fc40 SW
        S.mem[(S.R14 + (4))] = S.R24
        -- 0x0004fc44 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0004fc48 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0004fc4c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0004fc50 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4fc2c else S.pc = 0x4fc54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc34] = 8

EsoDoom.AotBlocks[0x4fc54] = function(S)
        -- 0x0004fc54 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004fc58 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0004fc5c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004fc60 JAL
        S.R1 = 0x4fc64
        S.pc = 0x51980
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc54] = 4

EsoDoom.AotBlocks[0x4fc64] = function(S)
        -- 0x0004fc64 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4f690 else S.pc = 0x4fc68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc64] = 1

EsoDoom.AotBlocks[0x4fc68] = function(S)
        -- 0x0004fc68 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0004fc6c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0004fc70 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0004fc74 JAL
        S.pc = 0x4fc2c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc68] = 4

EsoDoom.AotBlocks[0x4fc78] = function(S)
        -- 0x0004fc78 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0004fc7c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4fc84 else S.pc = 0x4fc80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc78] = 2

EsoDoom.AotBlocks[0x4fc80] = function(S)
        -- 0x0004fc80 JAL
        S.pc = 0x4e6a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc80] = 1

EsoDoom.AotBlocks[0x4fc84] = function(S)
        -- 0x0004fc84 JAL
        S.pc = 0x51448
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc84] = 1

EsoDoom.AotBlocks[0x4fc88] = function(S)
        -- 0x0004fc88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x1)
        -- 0x0004fc8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x4fc94 else S.pc = 0x4fc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc88] = 2

EsoDoom.AotBlocks[0x4fc90] = function(S)
        -- 0x0004fc90 JAL
        S.pc = 0x4e8dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc90] = 1

EsoDoom.AotBlocks[0x4fc94] = function(S)
        -- 0x0004fc94 JAL
        S.pc = 0x4effc
        return
end
EsoDoom.AotBlockInsnCounts[0x4fc94] = 1

EsoDoom.AotBlocks[0x4fca8] = function(S)
        -- 0x0004fca8 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004fcac ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004fcb0 JAL
        S.pc = 0x4e83c
        return
end
EsoDoom.AotBlockInsnCounts[0x4fca8] = 3

EsoDoom.AotBlocks[0x50000] = function(S)
        -- 0x00050000 ADDI
        S.R26 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050004 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00050008 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0005000c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050010 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00050014 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00050018 SB
        do local a = S.R26 + (0)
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
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50000] = 12

EsoDoom.AotBlocks[0x50004] = function(S)
        -- 0x00050004 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0xf)
        -- 0x00050008 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0005000c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050010 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00050014 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00050018 SB
        do local a = S.R26 + (0)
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
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50004] = 11

EsoDoom.AotBlocks[0x50008] = function(S)
        -- 0x00050008 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0005000c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050010 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00050014 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00050018 SB
        do local a = S.R26 + (0)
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
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50008] = 10

EsoDoom.AotBlocks[0x5000c] = function(S)
        -- 0x0005000c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00050010 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00050014 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00050018 SB
        do local a = S.R26 + (0)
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
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5000c] = 9

EsoDoom.AotBlocks[0x50010] = function(S)
        -- 0x00050010 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 4), 0xFFFFFFFF)
        -- 0x00050014 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00050018 SB
        do local a = S.R26 + (0)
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
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50010] = 8

EsoDoom.AotBlocks[0x50014] = function(S)
        -- 0x00050014 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00050018 SB
        do local a = S.R26 + (0)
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
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50014] = 7

EsoDoom.AotBlocks[0x5001c] = function(S)
        -- 0x0005001c SLLI
        S.R15 = BitAnd((S.R12 * 268435456), 0xFFFFFFFF)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5001c] = 5

EsoDoom.AotBlocks[0x50020] = function(S)
        -- 0x00050020 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50020] = 4

EsoDoom.AotBlocks[0x50024] = function(S)
        -- 0x00050024 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R12, 4), 0xFFFFFFFF)
        -- 0x00050028 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x50024] = 3

EsoDoom.AotBlocks[0x5002c] = function(S)
        -- 0x0005002c BNE
        if S.R15 ~= S.R0 then S.pc = 0x50004 else S.pc = 0x50030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5002c] = 1

EsoDoom.AotBlocks[0x50030] = function(S)
        -- 0x00050030 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x00050034 SUB
        S.R13 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x00050038 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005003c BGE
        do local a = S.R9; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4f1f4 else S.pc = 0x50040 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x50030] = 4

EsoDoom.AotBlocks[0x50040] = function(S)
        -- 0x00050040 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00050044 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00050048 JAL
        S.pc = 0x4f1f8
        return
end
EsoDoom.AotBlockInsnCounts[0x50040] = 3

