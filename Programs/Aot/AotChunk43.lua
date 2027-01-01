-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x59fdc] = function(S)
        -- 0x00059fdc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059fe0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059fe4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059fe8 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059fec SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059ff0 JAL
        S.R1 = 0x59ff4
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x59fdc] = 6

EsoDoom.AotBlocks[0x59ff4] = function(S)
        -- 0x00059ff4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x59ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ff4] = 1

EsoDoom.AotBlocks[0x59ff8] = function(S)
        -- 0x00059ff8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059ffc LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a000 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a004 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a008 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a00c JAL
        S.pc = 0x59b18
        return
end
EsoDoom.AotBlockInsnCounts[0x59ff8] = 6

EsoDoom.AotBlocks[0x5a010] = function(S)
        -- 0x0005a010 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a014 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a018 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a01c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a020 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a024 JAL
        S.R1 = 0x5a028
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a010] = 6

EsoDoom.AotBlocks[0x5a028] = function(S)
        -- 0x0005a028 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x5a02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a028] = 1

EsoDoom.AotBlocks[0x5a02c] = function(S)
        -- 0x0005a02c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a030 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a034 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a038 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a03c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a040 JAL
        S.pc = 0x59aec
        return
end
EsoDoom.AotBlockInsnCounts[0x5a02c] = 6

EsoDoom.AotBlocks[0x5a044] = function(S)
        -- 0x0005a044 ANDI
        S.R15 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005a048 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5a050 else S.pc = 0x5a04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a044] = 2

EsoDoom.AotBlocks[0x5a04c] = function(S)
        -- 0x0005a04c JAL
        S.pc = 0x58c24
        return
end
EsoDoom.AotBlockInsnCounts[0x5a04c] = 1

EsoDoom.AotBlocks[0x5a050] = function(S)
        -- 0x0005a050 JAL
        S.pc = 0x592b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5a050] = 1

EsoDoom.AotBlocks[0x5a404] = function(S)
        -- 0x0005a404 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005a408 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59c70 else S.pc = 0x5a40c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a404] = 2

EsoDoom.AotBlocks[0x5a40c] = function(S)
        -- 0x0005a40c JAL
        S.pc = 0x59c9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a40c] = 1

EsoDoom.AotBlocks[0x5a410] = function(S)
        -- 0x0005a410 ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a414 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005a418 ADDI
        S.R8 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a41c ADDI
        S.R26 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005a420 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0005a424 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005a428 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a42c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005a430 SW
        S.mem[(S.R11 + (0))] = S.R26
        -- 0x0005a434 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0005a438 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a43c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b54 else S.pc = 0x5a440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a410] = 12

EsoDoom.AotBlocks[0x5a420] = function(S)
        -- 0x0005a420 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0005a424 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005a428 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a42c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005a430 SW
        S.mem[(S.R11 + (0))] = S.R26
        -- 0x0005a434 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0005a438 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a43c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b54 else S.pc = 0x5a440 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a420] = 8

EsoDoom.AotBlocks[0x5a440] = function(S)
        -- 0x0005a440 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a444 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a448 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a44c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a450 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a454 JAL
        S.R1 = 0x5a458
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a440] = 6

EsoDoom.AotBlocks[0x5a458] = function(S)
        -- 0x0005a458 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x5a45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a458] = 1

EsoDoom.AotBlocks[0x5a45c] = function(S)
        -- 0x0005a45c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a460 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a464 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a468 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a46c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a470 JAL
        S.pc = 0x59b58
        return
end
EsoDoom.AotBlockInsnCounts[0x5a45c] = 6

EsoDoom.AotBlocks[0x5a50c] = function(S)
        -- 0x0005a50c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a510 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a514 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a518 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a51c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a520 JAL
        S.R1 = 0x5a524
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a50c] = 6

EsoDoom.AotBlocks[0x5a524] = function(S)
        -- 0x0005a524 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x5a528 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a524] = 1

EsoDoom.AotBlocks[0x5a528] = function(S)
        -- 0x0005a528 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a52c LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a530 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a534 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a538 JAL
        S.pc = 0x592ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5a528] = 5

EsoDoom.AotBlocks[0x5a570] = function(S)
        -- 0x0005a570 ADDI
        S.R11 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0005a574 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a578 JAL
        S.R1 = 0x5a57c
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a570] = 3

EsoDoom.AotBlocks[0x5a57c] = function(S)
        -- 0x0005a57c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a580 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005a584 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0005a588 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5a590 else S.pc = 0x5a58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a57c] = 4

EsoDoom.AotBlocks[0x5a58c] = function(S)
        -- 0x0005a58c JAL
        S.pc = 0x5b9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x5a58c] = 1

EsoDoom.AotBlocks[0x5a590] = function(S)
        -- 0x0005a590 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a594 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x0005a598 SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x0005a59c SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0005a5a0 SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x0005a5a4 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x0005a5a8 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x0005a5ac SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0005a5b0 SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x0005a5b4 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x0005a5b8 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0005a5bc SW
        S.mem[(S.R14 + (20))] = S.R15
        -- 0x0005a5c0 JAL
        S.pc = 0x58a24
        return
end
EsoDoom.AotBlockInsnCounts[0x5a590] = 13

EsoDoom.AotBlocks[0x5a5c4] = function(S)
        -- 0x0005a5c4 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005a5c8 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a5cc AUIPC
        S.R26 = 0x47c5cc
        -- 0x0005a5d0 ADDI
        S.R26 = BitAnd((S.R26 + (1632)), 0xFFFFFFFF)
        -- 0x0005a5d4 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5abf4 else S.pc = 0x5a5d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5c4] = 5

EsoDoom.AotBlocks[0x5a5d8] = function(S)
        -- 0x0005a5d8 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a5dc LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a5e0 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a5e4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a5e8 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a5ec SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005a5f0 AUIPC
        S.R9 = 0x47c5f0
        -- 0x0005a5f4 ADDI
        S.R9 = BitAnd((S.R9 + (1596)), 0xFFFFFFFF)
        -- 0x0005a5f8 ADDI
        S.R26 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005a5fc JAL
        S.pc = 0x5a608
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5d8] = 10

EsoDoom.AotBlocks[0x5a600] = function(S)
        -- 0x0005a600 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a604 BGE
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5abdc else S.pc = 0x5a608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a600] = 2

EsoDoom.AotBlocks[0x5a608] = function(S)
        -- 0x0005a608 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005a60c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005a610 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0005a614 SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005a618 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a61c SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005a620 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005a624 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a600 else S.pc = 0x5a628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a608] = 8

EsoDoom.AotBlocks[0x5a628] = function(S)
        -- 0x0005a628 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a62c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005a630 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a634 JAL
        S.R1 = 0x5a638
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a628] = 4

EsoDoom.AotBlocks[0x5a638] = function(S)
        -- 0x0005a638 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x5a63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a638] = 1

EsoDoom.AotBlocks[0x5a63c] = function(S)
        -- 0x0005a63c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a640 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a644 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a648 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a64c JAL
        S.pc = 0x5a600
        return
end
EsoDoom.AotBlockInsnCounts[0x5a63c] = 5

EsoDoom.AotBlocks[0x5a650] = function(S)
        -- 0x0005a650 LW
        S.R24 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a654 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a658 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R24, S.R15), 0xFFFFFFFF)
        -- 0x0005a65c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5a664 else S.pc = 0x5a660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a650] = 4

EsoDoom.AotBlocks[0x5a660] = function(S)
        -- 0x0005a660 JAL
        S.pc = 0x5b9c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5a660] = 1

EsoDoom.AotBlocks[0x5a664] = function(S)
        -- 0x0005a664 LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005a668 SW
        S.mem[(S.R2 + (72))] = S.R25
        -- 0x0005a66c SW
        S.mem[(S.R2 + (84))] = S.R27
        -- 0x0005a670 ADD
        S.R9 = BitAnd((S.R25 + S.R13), 0xFFFFFFFF)
        -- 0x0005a674 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005a678 ADDI
        S.R25 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a67c LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005a680 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a684 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a688 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005a68c AUIPC
        S.R13 = 0x47c68c
        -- 0x0005a690 ADDI
        S.R13 = BitAnd((S.R13 + (1440)), 0xFFFFFFFF)
        -- 0x0005a694 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a698 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005a69c SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x0005a6a0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005a6a4 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a738 else S.pc = 0x5a6a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a664] = 17

EsoDoom.AotBlocks[0x5a6a4] = function(S)
        -- 0x0005a6a4 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a738 else S.pc = 0x5a6a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6a4] = 1

EsoDoom.AotBlocks[0x5a6a8] = function(S)
        -- 0x0005a6a8 ADDI
        S.R27 = BitAnd((S.R27 + (-1)), 0xFFFFFFFF)
        -- 0x0005a6ac ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x0005a6b0 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a6b4 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005a6b8 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x0005a6bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a6c0 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0005a6c4 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x0005a6c8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a6cc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a6d0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a6d4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a8a4 else S.pc = 0x5a6d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6a8] = 12

EsoDoom.AotBlocks[0x5a6b0] = function(S)
        -- 0x0005a6b0 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a6b4 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005a6b8 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x0005a6bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a6c0 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0005a6c4 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x0005a6c8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a6cc SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a6d0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a6d4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a8a4 else S.pc = 0x5a6d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6b0] = 10

EsoDoom.AotBlocks[0x5a6d8] = function(S)
        -- 0x0005a6d8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a6dc SUB
        S.R18 = BitAnd((S.R9 - S.R25), 0xFFFFFFFF)
        -- 0x0005a6e0 ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a6e4 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a6ec else S.pc = 0x5a6e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6d8] = 4

EsoDoom.AotBlocks[0x5a6e8] = function(S)
        -- 0x0005a6e8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005a6ec BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a718 else S.pc = 0x5a6f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6e8] = 2

EsoDoom.AotBlocks[0x5a6ec] = function(S)
        -- 0x0005a6ec BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a718 else S.pc = 0x5a6f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6ec] = 1

EsoDoom.AotBlocks[0x5a6f0] = function(S)
        -- 0x0005a6f0 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a6f4 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a6f8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a6fc ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a700 SW
        S.mem[(S.R11 + (0))] = S.R25
        -- 0x0005a704 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a708 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a70c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5aa9c else S.pc = 0x5a710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6f0] = 8

EsoDoom.AotBlocks[0x5a710] = function(S)
        -- 0x0005a710 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a714 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a718 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005a71c SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0005a720 AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x0005a724 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005a728 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a790 else S.pc = 0x5a72c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a710] = 7

EsoDoom.AotBlocks[0x5a718] = function(S)
        -- 0x0005a718 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005a71c SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0005a720 AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x0005a724 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005a728 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a790 else S.pc = 0x5a72c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a718] = 5

EsoDoom.AotBlocks[0x5a72c] = function(S)
        -- 0x0005a72c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x0005a730 BLT
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a6a4 else S.pc = 0x5a734 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a72c] = 2

EsoDoom.AotBlocks[0x5a734] = function(S)
        -- 0x0005a734 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b240 else S.pc = 0x5a738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a734] = 1

EsoDoom.AotBlocks[0x5a738] = function(S)
        -- 0x0005a738 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0005a73c JAL
        S.pc = 0x5a6b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a738] = 2

EsoDoom.AotBlocks[0x5a790] = function(S)
        -- 0x0005a790 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a794 AUIPC
        S.R31 = 0x47c794
        -- 0x0005a798 ADDI
        S.R31 = BitAnd((S.R31 + (1176)), 0xFFFFFFFF)
        -- 0x0005a79c BGE
        do local a = S.R22; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a828 else S.pc = 0x5a7a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a790] = 4

EsoDoom.AotBlocks[0x5a7a0] = function(S)
        -- 0x0005a7a0 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x0005a7a4 SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005a7a8 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a7ac ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a7b0 JAL
        S.pc = 0x5a7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7a0] = 5

EsoDoom.AotBlocks[0x5a7b4] = function(S)
        -- 0x0005a7b4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a7b8 BGE
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a810 else S.pc = 0x5a7bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7b4] = 2

EsoDoom.AotBlocks[0x5a7bc] = function(S)
        -- 0x0005a7bc ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005a7c0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a7c4 SW
        S.mem[(S.R11 + (0))] = S.R13
        -- 0x0005a7c8 SW
        S.mem[(S.R11 + (4))] = S.R22
        -- 0x0005a7cc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a7d0 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a7d4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a7d8 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a7b4 else S.pc = 0x5a7dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7bc] = 8

EsoDoom.AotBlocks[0x5a7dc] = function(S)
        -- 0x0005a7dc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a7e0 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a7e4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a7e8 JAL
        S.R1 = 0x5a7ec
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7dc] = 4

EsoDoom.AotBlocks[0x5a7ec] = function(S)
        -- 0x0005a7ec BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b278 else S.pc = 0x5a7f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7ec] = 1

EsoDoom.AotBlocks[0x5a7f0] = function(S)
        -- 0x0005a7f0 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a7f4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a7f8 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a7fc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a800 AUIPC
        S.R13 = 0x47c800
        -- 0x0005a804 ADDI
        S.R13 = BitAnd((S.R13 + (1068)), 0xFFFFFFFF)
        -- 0x0005a808 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a80c BLT
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7bc else S.pc = 0x5a810 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7f0] = 8

EsoDoom.AotBlocks[0x5a810] = function(S)
        -- 0x0005a810 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a814 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a818 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a81c LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005a820 AUIPC
        S.R31 = 0x47c820
        -- 0x0005a824 ADDI
        S.R31 = BitAnd((S.R31 + (1036)), 0xFFFFFFFF)
        -- 0x0005a828 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a82c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a830 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a834 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a838 SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x0005a83c SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a840 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b280 else S.pc = 0x5a844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a810] = 13

EsoDoom.AotBlocks[0x5a828] = function(S)
        -- 0x0005a828 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a82c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a830 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a834 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a838 SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x0005a83c SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a840 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b280 else S.pc = 0x5a844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a828] = 7

EsoDoom.AotBlocks[0x5a844] = function(S)
        -- 0x0005a844 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a848 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a84c JAL
        S.pc = 0x5a72c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a844] = 3

EsoDoom.AotBlocks[0x5a8a4] = function(S)
        -- 0x0005a8a4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a8a8 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a8ac ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a8b0 JAL
        S.R1 = 0x5a8b4
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a8a4] = 4

EsoDoom.AotBlocks[0x5a8b4] = function(S)
        -- 0x0005a8b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b278 else S.pc = 0x5a8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a8b4] = 1

EsoDoom.AotBlocks[0x5a8b8] = function(S)
        -- 0x0005a8b8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a8bc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a8c0 AUIPC
        S.R13 = 0x47c8c0
        -- 0x0005a8c4 ADDI
        S.R13 = BitAnd((S.R13 + (876)), 0xFFFFFFFF)
        -- 0x0005a8c8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a8cc JAL
        S.pc = 0x5a6d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5a8b8] = 6

EsoDoom.AotBlocks[0x5a904] = function(S)
        -- 0x0005a904 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a908 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a90c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a910 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a914 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a918 JAL
        S.R1 = 0x5a91c
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5a904] = 6

EsoDoom.AotBlocks[0x5a91c] = function(S)
        -- 0x0005a91c BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a7c else S.pc = 0x5a920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a91c] = 1

EsoDoom.AotBlocks[0x5a920] = function(S)
        -- 0x0005a920 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a924 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a928 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a92c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a930 JAL
        S.pc = 0x592ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5a920] = 5

EsoDoom.AotBlocks[0x5aa60] = function(S)
        -- 0x0005aa60 ADDI
        S.R17 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005aa64 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005aa68 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005aa6c ADDI
        S.R9 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005aa70 ADDI
        S.R26 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005aa74 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005aa78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005aa7c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005aa80 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005aa84 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005aa88 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005aa8c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aa90 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5aa98 else S.pc = 0x5aa94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa60] = 13

EsoDoom.AotBlocks[0x5aa74] = function(S)
        -- 0x0005aa74 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005aa78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005aa7c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005aa80 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005aa84 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005aa88 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005aa8c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aa90 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5aa98 else S.pc = 0x5aa94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa74] = 8

EsoDoom.AotBlocks[0x5aa94] = function(S)
        -- 0x0005aa94 JAL
        S.pc = 0x58c20
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa94] = 1

EsoDoom.AotBlocks[0x5aa98] = function(S)
        -- 0x0005aa98 JAL
        S.pc = 0x58ee4
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa98] = 1

EsoDoom.AotBlocks[0x5aa9c] = function(S)
        -- 0x0005aa9c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005aaa0 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005aaa4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005aaa8 SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005aaac JAL
        S.R1 = 0x5aab0
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa9c] = 5

EsoDoom.AotBlocks[0x5aab0] = function(S)
        -- 0x0005aab0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b278 else S.pc = 0x5aab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aab0] = 1

EsoDoom.AotBlocks[0x5aab4] = function(S)
        -- 0x0005aab4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005aab8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005aabc LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005aac0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005aac4 AUIPC
        S.R13 = 0x47cac4
        -- 0x0005aac8 ADDI
        S.R13 = BitAnd((S.R13 + (360)), 0xFFFFFFFF)
        -- 0x0005aacc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aad0 JAL
        S.pc = 0x5a718
        return
end
EsoDoom.AotBlockInsnCounts[0x5aab4] = 8

EsoDoom.AotBlocks[0x5abdc] = function(S)
        -- 0x0005abdc LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005abe0 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005abe4 ADDI
        S.R28 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005abe8 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005abec ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005abf0 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005abf4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005abf8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005abfc SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005ac00 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005ac04 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ac08 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005ac0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ac10 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005ac14 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59cb0 else S.pc = 0x5ac18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5abdc] = 15

EsoDoom.AotBlocks[0x5abf4] = function(S)
        -- 0x0005abf4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005abf8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005abfc SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005ac00 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005ac04 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ac08 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005ac0c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ac10 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005ac14 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59cb0 else S.pc = 0x5ac18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5abf4] = 9

EsoDoom.AotBlocks[0x5ac18] = function(S)
        -- 0x0005ac18 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ac1c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ac20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ac24 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005ac28 SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005ac2c SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005ac30 JAL
        S.R1 = 0x5ac34
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac18] = 7

EsoDoom.AotBlocks[0x5ac34] = function(S)
        -- 0x0005ac34 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ac3c else S.pc = 0x5ac38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac34] = 1

EsoDoom.AotBlocks[0x5ac38] = function(S)
        -- 0x0005ac38 JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac38] = 1

EsoDoom.AotBlocks[0x5ac3c] = function(S)
        -- 0x0005ac3c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ac40 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005ac44 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ac48 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ac4c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ac50 JAL
        S.pc = 0x59cb0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac3c] = 6

EsoDoom.AotBlocks[0x5ad10] = function(S)
        -- 0x0005ad10 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ad14 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ad18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ad1c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005ad20 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005ad24 JAL
        S.R1 = 0x5ad28
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad10] = 6

EsoDoom.AotBlocks[0x5ad28] = function(S)
        -- 0x0005ad28 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ad30 else S.pc = 0x5ad2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad28] = 1

EsoDoom.AotBlocks[0x5ad2c] = function(S)
        -- 0x0005ad2c JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad2c] = 1

EsoDoom.AotBlocks[0x5ad30] = function(S)
        -- 0x0005ad30 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005ad34 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ad38 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ad3c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ad40 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ad44 JAL
        S.pc = 0x58e74
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad30] = 6

EsoDoom.AotBlocks[0x5ad5c] = function(S)
        -- 0x0005ad5c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ad60 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ad64 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ad68 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005ad6c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005ad70 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005ad74 JAL
        S.R1 = 0x5ad78
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad5c] = 7

EsoDoom.AotBlocks[0x5ad78] = function(S)
        -- 0x0005ad78 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ad80 else S.pc = 0x5ad7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad78] = 1

EsoDoom.AotBlocks[0x5ad7c] = function(S)
        -- 0x0005ad7c JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad7c] = 1

EsoDoom.AotBlocks[0x5ad80] = function(S)
        -- 0x0005ad80 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ad84 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005ad88 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ad8c LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ad90 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ad94 JAL
        S.pc = 0x59c9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad80] = 6

EsoDoom.AotBlocks[0x5ad98] = function(S)
        -- 0x0005ad98 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005ad9c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ada4 else S.pc = 0x5ada0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad98] = 2

EsoDoom.AotBlocks[0x5ada0] = function(S)
        -- 0x0005ada0 JAL
        S.pc = 0x58c24
        return
end
EsoDoom.AotBlockInsnCounts[0x5ada0] = 1

EsoDoom.AotBlocks[0x5ada4] = function(S)
        -- 0x0005ada4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005ada8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005adac LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005adb0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005adb4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005adb8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0005adbc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005adc0 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005adc4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005adc8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005adcc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b354 else S.pc = 0x5add0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ada4] = 11

EsoDoom.AotBlocks[0x5add0] = function(S)
        -- 0x0005add0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005add4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005add8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005addc SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005ade0 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005ade4 JAL
        S.R1 = 0x5ade8
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5add0] = 6

EsoDoom.AotBlocks[0x5ade8] = function(S)
        -- 0x0005ade8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5adf0 else S.pc = 0x5adec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ade8] = 1

EsoDoom.AotBlocks[0x5adec] = function(S)
        -- 0x0005adec JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5adec] = 1

EsoDoom.AotBlocks[0x5adf0] = function(S)
        -- 0x0005adf0 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005adf4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005adf8 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005adfc LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ae00 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ae04 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ae08 JAL
        S.pc = 0x58eb8
        return
end
EsoDoom.AotBlockInsnCounts[0x5adf0] = 7

EsoDoom.AotBlocks[0x5ae14] = function(S)
        -- 0x0005ae14 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ae18 ADD
        S.R15 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005ae1c SUB
        S.R22 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005ae20 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x0005ae24 BLT
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5ae2c else S.pc = 0x5ae28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae14] = 5

EsoDoom.AotBlocks[0x5ae28] = function(S)
        -- 0x0005ae28 JAL
        S.pc = 0x59d50
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae28] = 1

EsoDoom.AotBlocks[0x5ae2c] = function(S)
        -- 0x0005ae2c ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ae30 JAL
        S.pc = 0x59d50
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae2c] = 2

EsoDoom.AotBlocks[0x5b240] = function(S)
        -- 0x0005b240 ADDI
        S.R26 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005b244 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x0005b248 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005b24c LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005b250 LW
        S.R27 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005b254 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005b258 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b25c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005b260 BLTU
        if S.R30 < S.R26 then S.pc = 0x5b268 else S.pc = 0x5b264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b240] = 9

EsoDoom.AotBlocks[0x5b260] = function(S)
        -- 0x0005b260 BLTU
        if S.R30 < S.R26 then S.pc = 0x5b268 else S.pc = 0x5b264 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b260] = 1

EsoDoom.AotBlocks[0x5b264] = function(S)
        -- 0x0005b264 JAL
        S.pc = 0x59cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b264] = 1

EsoDoom.AotBlocks[0x5b268] = function(S)
        -- 0x0005b268 ADDI
        S.R26 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0005b26c JAL
        S.pc = 0x59cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b268] = 2

EsoDoom.AotBlocks[0x5b278] = function(S)
        -- 0x0005b278 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b27c JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b278] = 2

EsoDoom.AotBlocks[0x5b280] = function(S)
        -- 0x0005b280 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b284 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b288 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b28c SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005b290 JAL
        S.R1 = 0x5b294
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b280] = 5

EsoDoom.AotBlocks[0x5b294] = function(S)
        -- 0x0005b294 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b278 else S.pc = 0x5b298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b294] = 1

EsoDoom.AotBlocks[0x5b298] = function(S)
        -- 0x0005b298 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b29c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b2a0 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b2a4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b2a8 AUIPC
        S.R13 = 0x47d2a8
        -- 0x0005b2ac ADDI
        S.R13 = BitAnd((S.R13 + (-1660)), 0xFFFFFFFF)
        -- 0x0005b2b0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b2b4 JAL
        S.pc = 0x5a72c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b298] = 8

EsoDoom.AotBlocks[0x5b2b8] = function(S)
        -- 0x0005b2b8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b2bc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b2c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b2c4 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b2c8 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b2cc JAL
        S.R1 = 0x5b2d0
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2b8] = 6

EsoDoom.AotBlocks[0x5b2c0] = function(S)
        -- 0x0005b2c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b2c4 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b2c8 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b2cc JAL
        S.R1 = 0x5b2d0
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2c0] = 4

EsoDoom.AotBlocks[0x5b2d0] = function(S)
        -- 0x0005b2d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b2d8 else S.pc = 0x5b2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2d0] = 1

EsoDoom.AotBlocks[0x5b2d4] = function(S)
        -- 0x0005b2d4 JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2d4] = 1

EsoDoom.AotBlocks[0x5b2d8] = function(S)
        -- 0x0005b2d8 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b2dc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b2e0 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b2e4 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b2e8 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b2ec JAL
        S.pc = 0x59d08
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2d8] = 6

EsoDoom.AotBlocks[0x5b354] = function(S)
        -- 0x0005b354 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005b358 JAL
        S.pc = 0x58ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b354] = 2

EsoDoom.AotBlocks[0x5b3fc] = function(S)
        -- 0x0005b3fc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b400 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b404 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b408 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b40c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b410 JAL
        S.R1 = 0x5b414
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b3fc] = 6

EsoDoom.AotBlocks[0x5b414] = function(S)
        -- 0x0005b414 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b41c else S.pc = 0x5b418 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b414] = 1

EsoDoom.AotBlocks[0x5b418] = function(S)
        -- 0x0005b418 JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b418] = 1

EsoDoom.AotBlocks[0x5b41c] = function(S)
        -- 0x0005b41c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b420 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b424 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b428 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b42c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b430 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b434 SUB
        S.R9 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0005b438 JAL
        S.pc = 0x59d50
        return
end
EsoDoom.AotBlockInsnCounts[0x5b41c] = 8

EsoDoom.AotBlocks[0x5b43c] = function(S)
        -- 0x0005b43c ADDI
        S.R14 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x0005b440 SUB
        S.R9 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005b444 AUIPC
        S.R26 = 0x47c444
        -- 0x0005b448 ADDI
        S.R26 = BitAnd((S.R26 + (2024)), 0xFFFFFFFF)
        -- 0x0005b44c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b530 else S.pc = 0x5b450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b43c] = 5

EsoDoom.AotBlocks[0x5b450] = function(S)
        -- 0x0005b450 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b454 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b458 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005b45c ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b460 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b464 AUIPC
        S.R8 = 0x47c464
        -- 0x0005b468 ADDI
        S.R8 = BitAnd((S.R8 + (1992)), 0xFFFFFFFF)
        -- 0x0005b46c ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005b470 JAL
        S.pc = 0x5b47c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b450] = 9

EsoDoom.AotBlocks[0x5b474] = function(S)
        -- 0x0005b474 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x0005b478 BGE
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b51c else S.pc = 0x5b47c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b474] = 2

EsoDoom.AotBlocks[0x5b47c] = function(S)
        -- 0x0005b47c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005b480 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b484 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x0005b488 SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005b48c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b490 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b494 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005b498 BGE
        do local a = S.R24; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b474 else S.pc = 0x5b49c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b47c] = 8

EsoDoom.AotBlocks[0x5b49c] = function(S)
        -- 0x0005b49c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b4a0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b4a4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b4a8 JAL
        S.R1 = 0x5b4ac
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b49c] = 4

EsoDoom.AotBlocks[0x5b4ac] = function(S)
        -- 0x0005b4ac BEQ
        if S.R10 == S.R0 then S.pc = 0x5b4b4 else S.pc = 0x5b4b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4ac] = 1

EsoDoom.AotBlocks[0x5b4b0] = function(S)
        -- 0x0005b4b0 JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4b0] = 1

EsoDoom.AotBlocks[0x5b4b4] = function(S)
        -- 0x0005b4b4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b4b8 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005b4bc ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b4c0 JAL
        S.pc = 0x5b474
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4b4] = 4

EsoDoom.AotBlocks[0x5b51c] = function(S)
        -- 0x0005b51c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b520 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b524 ADDI
        S.R9 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005b528 ADDI
        S.R26 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b52c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005b530 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005b534 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b538 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b53c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b540 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005b544 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005b548 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b54c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b354 else S.pc = 0x5b550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b51c] = 13

EsoDoom.AotBlocks[0x5b530] = function(S)
        -- 0x0005b530 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005b534 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b538 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b53c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b540 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005b544 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005b548 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b54c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b354 else S.pc = 0x5b550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b530] = 8

EsoDoom.AotBlocks[0x5b550] = function(S)
        -- 0x0005b550 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b554 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b558 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b55c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b560 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b564 JAL
        S.R1 = 0x5b568
        S.pc = 0x5da80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b550] = 6

EsoDoom.AotBlocks[0x5b568] = function(S)
        -- 0x0005b568 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b570 else S.pc = 0x5b56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b568] = 1

EsoDoom.AotBlocks[0x5b56c] = function(S)
        -- 0x0005b56c JAL
        S.pc = 0x59a7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b56c] = 1

EsoDoom.AotBlocks[0x5b570] = function(S)
        -- 0x0005b570 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b574 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005b578 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b57c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b580 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b584 JAL
        S.pc = 0x58ec0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b570] = 6

EsoDoom.AotBlocks[0x5b7f0] = function(S)
        -- 0x0005b7f0 AUIPC
        S.R26 = 0x47c7f0
        -- 0x0005b7f4 ADDI
        S.R26 = BitAnd((S.R26 + (1084)), 0xFFFFFFFF)
        -- 0x0005b7f8 JAL
        S.pc = 0x5aa74
        return
end
EsoDoom.AotBlockInsnCounts[0x5b7f0] = 3

EsoDoom.AotBlocks[0x5b920] = function(S)
        -- 0x0005b920 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005b924 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0005b928 JAL
        S.pc = 0x58d30
        return
end
EsoDoom.AotBlockInsnCounts[0x5b920] = 3

EsoDoom.AotBlocks[0x5b9c4] = function(S)
        -- 0x0005b9c4 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b9c8 ADD
        S.R30 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005b9cc JAL
        S.pc = 0x5b260
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9c4] = 3

EsoDoom.AotBlocks[0x5b9fc] = function(S)
        -- 0x0005b9fc ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0005ba00 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x0005ba04 JAL
        S.pc = 0x5b920
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9fc] = 3

EsoDoom.AotBlocks[0x5ba18] = function(S)
        -- 0x0005ba18 ADDI
        S.R2 = BitAnd((S.R2 + (-800)), 0xFFFFFFFF)
        -- 0x0005ba1c SW
        S.mem[(S.R2 + (792))] = S.R8
        -- 0x0005ba20 SW
        S.mem[(S.R2 + (784))] = S.R18
        -- 0x0005ba24 SW
        S.mem[(S.R2 + (796))] = S.R1
        -- 0x0005ba28 SW
        S.mem[(S.R2 + (788))] = S.R9
        -- 0x0005ba2c SW
        S.mem[(S.R2 + (780))] = S.R19
        -- 0x0005ba30 SW
        S.mem[(S.R2 + (776))] = S.R20
        -- 0x0005ba34 SW
        S.mem[(S.R2 + (772))] = S.R21
        -- 0x0005ba38 SW
        S.mem[(S.R2 + (768))] = S.R22
        -- 0x0005ba3c SW
        S.mem[(S.R2 + (764))] = S.R23
        -- 0x0005ba40 SW
        S.mem[(S.R2 + (760))] = S.R24
        -- 0x0005ba44 SW
        S.mem[(S.R2 + (756))] = S.R25
        -- 0x0005ba48 SW
        S.mem[(S.R2 + (752))] = S.R26
        -- 0x0005ba4c SW
        S.mem[(S.R2 + (748))] = S.R27
        -- 0x0005ba50 ADDI
        S.R8 = BitAnd((S.R2 + (800)), 0xFFFFFFFF)
        -- 0x0005ba54 LH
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
        -- 0x0005ba58 SW
        S.mem[(S.R8 + (-752))] = S.R13
        -- 0x0005ba5c LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x0005ba60 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005ba64 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ba68 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5ba88 else S.pc = 0x5ba6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba18] = 21

EsoDoom.AotBlocks[0x5ba6c] = function(S)
        -- 0x0005ba6c LUI
        S.R13 = 0xffffe000
        -- 0x0005ba70 LUI
        S.R12 = 0x2000
        -- 0x0005ba74 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005ba78 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005ba7c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0005ba80 SH
        do local a = S.R11 + (12)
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
        -- 0x0005ba84 SW
        S.mem[(S.R11 + (100))] = S.R15
        -- 0x0005ba88 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005ba8c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ba94 else S.pc = 0x5ba90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba6c] = 9

EsoDoom.AotBlocks[0x5ba88] = function(S)
        -- 0x0005ba88 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005ba8c BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ba94 else S.pc = 0x5ba90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba88] = 2

EsoDoom.AotBlocks[0x5ba90] = function(S)
        -- 0x0005ba90 JAL
        S.pc = 0x5d958
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba90] = 1

EsoDoom.AotBlocks[0x5ba94] = function(S)
        -- 0x0005ba94 SW
        S.mem[(S.R8 + (-740))] = S.R10
        -- 0x0005ba98 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ba9c ADDI
        S.R10 = BitAnd((S.R8 + (-712)), 0xFFFFFFFF)
        -- 0x0005baa0 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005baa4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005baa8 JAL
        S.R1 = 0x5baac
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba94] = 6

EsoDoom.AotBlocks[0x5baac] = function(S)
        -- 0x0005baac ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bab0 SW
        S.mem[(S.R8 + (-760))] = S.R0
        -- 0x0005bab4 SW
        S.mem[(S.R8 + (-748))] = S.R0
        -- 0x0005bab8 SW
        S.mem[(S.R8 + (-756))] = S.R0
        -- 0x0005babc SW
        S.mem[(S.R8 + (-744))] = S.R0
        -- 0x0005bac0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bac4 AUIPC
        S.R9 = 0x491ac4
        -- 0x0005bac8 LW
        S.R9 = S.mem[(S.R9 + (-2048))] or 0
        -- 0x0005bacc JAL
        S.R1 = 0x5bad0
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5baac] = 9

EsoDoom.AotBlocks[0x5bac4] = function(S)
        -- 0x0005bac4 AUIPC
        S.R9 = 0x491ac4
        -- 0x0005bac8 LW
        S.R9 = S.mem[(S.R9 + (-2048))] or 0
        -- 0x0005bacc JAL
        S.R1 = 0x5bad0
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5bac4] = 3

EsoDoom.AotBlocks[0x5bad0] = function(S)
        -- 0x0005bad0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005bad4 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005bad8 ADDI
        S.R14 = BitAnd((S.R8 + (-712)), 0xFFFFFFFF)
        -- 0x0005badc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005bae0 ADDI
        S.R11 = BitAnd((S.R8 + (-716)), 0xFFFFFFFF)
        -- 0x0005bae4 JALR
        do local t = S.R9 + (0); S.R1 = 0x5bae8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bad0] = 6

EsoDoom.AotBlocks[0x5bb68] = function(S)
        -- 0x0005bb68 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bb6c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bc50 else S.pc = 0x5bb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb68] = 2

EsoDoom.AotBlocks[0x5bb70] = function(S)
        -- 0x0005bb70 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bb74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bb7c else S.pc = 0x5bb78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb70] = 2

EsoDoom.AotBlocks[0x5bb78] = function(S)
        -- 0x0005bb78 JAL
        S.pc = 0x5d958
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb78] = 1

EsoDoom.AotBlocks[0x5bb7c] = function(S)
        -- 0x0005bb7c LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bb80 LHU
        do local a = S.R15 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R19 = h end
        -- 0x0005bb84 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bb88 BEQ
        if S.R19 == S.R0 then S.pc = 0x5bbb4 else S.pc = 0x5bb8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb7c] = 4

EsoDoom.AotBlocks[0x5bb8c] = function(S)
        -- 0x0005bb8c ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005bb90 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bb94 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005bb98 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005bb9c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005bba0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bba4 JAL
        S.R1 = 0x5bba8
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb8c] = 7

EsoDoom.AotBlocks[0x5bb94] = function(S)
        -- 0x0005bb94 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005bb98 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005bb9c ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005bba0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bba4 JAL
        S.R1 = 0x5bba8
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb94] = 5

EsoDoom.AotBlocks[0x5bba8] = function(S)
        -- 0x0005bba8 LW
        S.R15 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0005bbac SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0005bbb0 BNE
        if S.R18 ~= S.R19 then S.pc = 0x5bb94 else S.pc = 0x5bbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bba8] = 3

EsoDoom.AotBlocks[0x5bbb4] = function(S)
        -- 0x0005bbb4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005bbb8 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005bbbc BEQ
        if S.R20 == S.R0 then S.pc = 0x5bbc8 else S.pc = 0x5bbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbb4] = 3

EsoDoom.AotBlocks[0x5bbbc] = function(S)
        -- 0x0005bbbc BEQ
        if S.R20 == S.R0 then S.pc = 0x5bbc8 else S.pc = 0x5bbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbbc] = 1

EsoDoom.AotBlocks[0x5bbc0] = function(S)
        -- 0x0005bbc0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005bbc4 JAL
        S.R1 = 0x5bbc8
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbc0] = 2

EsoDoom.AotBlocks[0x5bbc8] = function(S)
        -- 0x0005bbc8 LW
        S.R10 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bbcc ADDI
        S.R2 = BitAnd((S.R8 + (-800)), 0xFFFFFFFF)
        -- 0x0005bbd0 LW
        S.R1 = S.mem[(S.R2 + (796))] or 0
        -- 0x0005bbd4 LW
        S.R8 = S.mem[(S.R2 + (792))] or 0
        -- 0x0005bbd8 LW
        S.R9 = S.mem[(S.R2 + (788))] or 0
        -- 0x0005bbdc LW
        S.R18 = S.mem[(S.R2 + (784))] or 0
        -- 0x0005bbe0 LW
        S.R19 = S.mem[(S.R2 + (780))] or 0
        -- 0x0005bbe4 LW
        S.R20 = S.mem[(S.R2 + (776))] or 0
        -- 0x0005bbe8 LW
        S.R21 = S.mem[(S.R2 + (772))] or 0
        -- 0x0005bbec LW
        S.R22 = S.mem[(S.R2 + (768))] or 0
        -- 0x0005bbf0 LW
        S.R23 = S.mem[(S.R2 + (764))] or 0
        -- 0x0005bbf4 LW
        S.R24 = S.mem[(S.R2 + (760))] or 0
        -- 0x0005bbf8 LW
        S.R25 = S.mem[(S.R2 + (756))] or 0
        -- 0x0005bbfc LW
        S.R26 = S.mem[(S.R2 + (752))] or 0
        -- 0x0005bc00 LW
        S.R27 = S.mem[(S.R2 + (748))] or 0
        -- 0x0005bc04 ADDI
        S.R2 = BitAnd((S.R2 + (800)), 0xFFFFFFFF)
        -- 0x0005bc08 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbc8] = 17

EsoDoom.AotBlocks[0x5bc50] = function(S)
        -- 0x0005bc50 LHU
        do local a = S.R24 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005bc54 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0005bc58 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bb70 else S.pc = 0x5bc5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc50] = 3

EsoDoom.AotBlocks[0x5bc5c] = function(S)
        -- 0x0005bc5c LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bc60 BEQ
        if S.R15 == S.R0 then S.pc = 0x5bbc8 else S.pc = 0x5bc64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc5c] = 2

EsoDoom.AotBlocks[0x5bc64] = function(S)
        -- 0x0005bc64 LW
        S.R14 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bc68 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005bc6c BEQ
        if S.R14 == S.R15 then S.pc = 0x5bb7c else S.pc = 0x5bc70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc64] = 3

EsoDoom.AotBlocks[0x5bc70] = function(S)
        -- 0x0005bc70 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bc74 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bc78 JAL
        S.pc = 0x5bbbc
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc70] = 3

EsoDoom.AotBlocks[0x5bdbc] = function(S)
        -- 0x0005bdbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005bdc0 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005bdc4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bdc8 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005bdcc ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0005bdd0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bdd4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005bdd8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5be18 else S.pc = 0x5bddc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bdbc] = 8

EsoDoom.AotBlocks[0x5bddc] = function(S)
        -- 0x0005bddc LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005bde0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005bde4 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005bde8 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5bdbc else S.pc = 0x5bdec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bddc] = 4

EsoDoom.AotBlocks[0x5bdec] = function(S)
        -- 0x0005bdec ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005bdf0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005bdf4 JAL
        S.R1 = 0x5bdf8
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5bdec] = 3

EsoDoom.AotBlocks[0x5bdf8] = function(S)
        -- 0x0005bdf8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5bb68 else S.pc = 0x5bdfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bdf8] = 1

EsoDoom.AotBlocks[0x5bdfc] = function(S)
        -- 0x0005bdfc LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005be00 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005be04 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005be08 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0005be0c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005be10 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005be14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bddc else S.pc = 0x5be18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bdfc] = 7

EsoDoom.AotBlocks[0x5be10] = function(S)
        -- 0x0005be10 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005be14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bddc else S.pc = 0x5be18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be10] = 2

EsoDoom.AotBlocks[0x5be18] = function(S)
        -- 0x0005be18 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005be1c BEQ
        if S.R9 == S.R14 then S.pc = 0x5cc7c else S.pc = 0x5be20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be18] = 2

EsoDoom.AotBlocks[0x5be20] = function(S)
        -- 0x0005be20 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005be24 BEQ
        if S.R9 == S.R14 then S.pc = 0x5ca8c else S.pc = 0x5be28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be20] = 2

EsoDoom.AotBlocks[0x5be28] = function(S)
        -- 0x0005be28 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005be2c JAL
        S.R1 = 0x5be30
        S.pc = 0x54354
        return
end
EsoDoom.AotBlockInsnCounts[0x5be28] = 2

EsoDoom.AotBlocks[0x5be30] = function(S)
        -- 0x0005be30 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0005be34 ADDI
        S.R14 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005be38 ADDI
        S.R13 = BitAnd((S.R0 + (355)), 0xFFFFFFFF)
        -- 0x0005be3c SW
        S.mem[(S.R8 + (-776))] = S.R15
        -- 0x0005be40 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be44 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5be50 else S.pc = 0x5be48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be30] = 6

EsoDoom.AotBlocks[0x5be48] = function(S)
        -- 0x0005be48 ADDI
        S.R5 = BitAnd((S.R22 + (-356)), 0xFFFFFFFF)
        -- 0x0005be4c ADDI
        S.R22 = BitAnd((S.R0 + (356)), 0xFFFFFFFF)
        -- 0x0005be50 LUI
        S.R15 = 0xfffff000
        -- 0x0005be54 ADDI
        S.R25 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005be58 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x0005be5c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be60 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R20, 0x780), 0xFFFFFFFF)
        -- 0x0005be64 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005be68 SW
        S.mem[(S.R8 + (-764))] = S.R25
        -- 0x0005be6c SW
        S.mem[(S.R8 + (-780))] = S.R15
        -- 0x0005be70 SW
        S.mem[(S.R8 + (-788))] = S.R0
        -- 0x0005be74 SW
        S.mem[(S.R8 + (-792))] = S.R0
        -- 0x0005be78 SW
        S.mem[(S.R8 + (-784))] = S.R0
        -- 0x0005be7c ADDI
        S.R20 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0005be80 AUIPC
        S.R16 = 0x47ce80
        -- 0x0005be84 ADDI
        S.R16 = BitAnd((S.R16 + (-220)), 0xFFFFFFFF)
        -- 0x0005be88 SW
        S.mem[(S.R8 + (-768))] = S.R27
        -- 0x0005be8c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be90 SW
        S.mem[(S.R8 + (-796))] = S.R5
        -- 0x0005be94 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005be98 SW
        S.mem[(S.R8 + (-772))] = S.R23
        -- 0x0005be9c LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bea0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bea4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bea8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005beac BLTU
        if S.R20 < S.R14 then S.pc = 0x5c650 else S.pc = 0x5beb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be48] = 26

EsoDoom.AotBlocks[0x5be50] = function(S)
        -- 0x0005be50 LUI
        S.R15 = 0xfffff000
        -- 0x0005be54 ADDI
        S.R25 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005be58 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x0005be5c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be60 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R20, 0x780), 0xFFFFFFFF)
        -- 0x0005be64 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005be68 SW
        S.mem[(S.R8 + (-764))] = S.R25
        -- 0x0005be6c SW
        S.mem[(S.R8 + (-780))] = S.R15
        -- 0x0005be70 SW
        S.mem[(S.R8 + (-788))] = S.R0
        -- 0x0005be74 SW
        S.mem[(S.R8 + (-792))] = S.R0
        -- 0x0005be78 SW
        S.mem[(S.R8 + (-784))] = S.R0
        -- 0x0005be7c ADDI
        S.R20 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0005be80 AUIPC
        S.R16 = 0x47ce80
        -- 0x0005be84 ADDI
        S.R16 = BitAnd((S.R16 + (-220)), 0xFFFFFFFF)
        -- 0x0005be88 SW
        S.mem[(S.R8 + (-768))] = S.R27
        -- 0x0005be8c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be90 SW
        S.mem[(S.R8 + (-796))] = S.R5
        -- 0x0005be94 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005be98 SW
        S.mem[(S.R8 + (-772))] = S.R23
        -- 0x0005be9c LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bea0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bea4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bea8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005beac BLTU
        if S.R20 < S.R14 then S.pc = 0x5c650 else S.pc = 0x5beb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be50] = 24

EsoDoom.AotBlocks[0x5be9c] = function(S)
        -- 0x0005be9c LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bea0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bea4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bea8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005beac BLTU
        if S.R20 < S.R14 then S.pc = 0x5c650 else S.pc = 0x5beb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be9c] = 5

EsoDoom.AotBlocks[0x5beb0] = function(S)
        -- 0x0005beb0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005beb4 ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0005beb8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005bebc ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0005bec0 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5beb0] = 5

EsoDoom.AotBlocks[0x5c000] = function(S)
        -- 0x0005c000 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005c004 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c008 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c00c ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005c010 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005c014 JAL
        S.R1 = 0x5c018
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c000] = 6

EsoDoom.AotBlocks[0x5c014] = function(S)
        -- 0x0005c014 JAL
        S.R1 = 0x5c018
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c014] = 1

EsoDoom.AotBlocks[0x5c018] = function(S)
        -- 0x0005c018 BEQ
        if S.R10 == S.R18 then S.pc = 0x5bb68 else S.pc = 0x5c01c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c018] = 1

EsoDoom.AotBlocks[0x5c01c] = function(S)
        -- 0x0005c01c LW
        S.R15 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c020 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c024 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c028 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c02c SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x0005c030 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0005c034 SB
        do local a = S.R15 + (-424)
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
        -- 0x0005c038 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c03c SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005c040 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005c044 BNE
        if S.R27 ~= S.R20 then S.pc = 0x5c054 else S.pc = 0x5c048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c01c] = 11

EsoDoom.AotBlocks[0x5c048] = function(S)
        -- 0x0005c048 LW
        S.R15 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005c04c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c050 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c064 else S.pc = 0x5c054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c048] = 3

EsoDoom.AotBlocks[0x5c054] = function(S)
        -- 0x0005c054 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c058 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c05c ADDI
        S.R10 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005c060 JAL
        S.R1 = 0x5c064
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c054] = 4

EsoDoom.AotBlocks[0x5c064] = function(S)
        -- 0x0005c064 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c068 ADDI
        S.R14 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005c06c ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c070 ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005c074 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c078 JAL
        S.R1 = 0x5c07c
        S.pc = 0x5ed1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c064] = 6

EsoDoom.AotBlocks[0x5c07c] = function(S)
        -- 0x0005c07c ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c080 BEQ
        if S.R10 == S.R22 then S.pc = 0x5bb68 else S.pc = 0x5c084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c07c] = 2

EsoDoom.AotBlocks[0x5c084] = function(S)
        -- 0x0005c084 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c614 else S.pc = 0x5c088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c084] = 1

EsoDoom.AotBlocks[0x5c088] = function(S)
        -- 0x0005c088 ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005c08c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c090 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5c0e0 else S.pc = 0x5c094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c088] = 3

EsoDoom.AotBlocks[0x5c094] = function(S)
        -- 0x0005c094 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005c098 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c09c SUB
        S.R18 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c0a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005c0a4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c0dc else S.pc = 0x5c0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c094] = 5

EsoDoom.AotBlocks[0x5c098] = function(S)
        -- 0x0005c098 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c09c SUB
        S.R18 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c0a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005c0a4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c0dc else S.pc = 0x5c0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c098] = 4

EsoDoom.AotBlocks[0x5c0a8] = function(S)
        -- 0x0005c0a8 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c0ac BEQ
        if S.R15 == S.R0 then S.pc = 0x5c0dc else S.pc = 0x5c0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0a8] = 2

EsoDoom.AotBlocks[0x5c0b0] = function(S)
        -- 0x0005c0b0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c0b4 SLLI
        S.R11 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0005c0b8 JAL
        S.R1 = 0x5c0bc
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0b0] = 3

EsoDoom.AotBlocks[0x5c0bc] = function(S)
        -- 0x0005c0bc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c0c0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5bb70 else S.pc = 0x5c0c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0bc] = 2

EsoDoom.AotBlocks[0x5c0c4] = function(S)
        -- 0x0005c0c4 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c0c8 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c0cc ADD
        S.R19 = BitAnd((S.R10 + S.R18), 0xFFFFFFFF)
        -- 0x0005c0d0 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005c0d4 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0005c0d8 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c0dc ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c0e0 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c0e4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c100 else S.pc = 0x5c0e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0c4] = 9

EsoDoom.AotBlocks[0x5c0dc] = function(S)
        -- 0x0005c0dc ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c0e0 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c0e4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c100 else S.pc = 0x5c0e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0dc] = 3

EsoDoom.AotBlocks[0x5c0e0] = function(S)
        -- 0x0005c0e0 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c0e4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c100 else S.pc = 0x5c0e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0e0] = 2

EsoDoom.AotBlocks[0x5c0e8] = function(S)
        -- 0x0005c0e8 BEQ
        if S.R9 == S.R0 then S.pc = 0x5c110 else S.pc = 0x5c0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0e8] = 1

EsoDoom.AotBlocks[0x5c0ec] = function(S)
        -- 0x0005c0ec ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c0f0 JAL
        S.pc = 0x5c014
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0ec] = 2

EsoDoom.AotBlocks[0x5c0f4] = function(S)
        -- 0x0005c0f4 BEQ
        if S.R25 == S.R0 then S.pc = 0x5c098 else S.pc = 0x5c0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0f4] = 1

EsoDoom.AotBlocks[0x5c0f8] = function(S)
        -- 0x0005c0f8 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c0fc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c0ec else S.pc = 0x5c100 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0f8] = 2

EsoDoom.AotBlocks[0x5c100] = function(S)
        -- 0x0005c100 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c104 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c108 JAL
        S.R1 = 0x5c10c
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5c100] = 3

EsoDoom.AotBlocks[0x5c10c] = function(S)
        -- 0x0005c10c BEQ
        if S.R10 == S.R0 then S.pc = 0x5c0e8 else S.pc = 0x5c110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c10c] = 1

EsoDoom.AotBlocks[0x5c110] = function(S)
        -- 0x0005c110 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c114 SUB
        S.R11 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c118 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0005c11c BGEU
        if S.R14 >= S.R15 then S.pc = 0x5c12c else S.pc = 0x5c120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c110] = 4

EsoDoom.AotBlocks[0x5c120] = function(S)
        -- 0x0005c120 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c124 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c12c else S.pc = 0x5c128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c120] = 2

EsoDoom.AotBlocks[0x5c128] = function(S)
        -- 0x0005c128 JAL
        S.pc = 0x5d6c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c128] = 1

EsoDoom.AotBlocks[0x5c12c] = function(S)
        -- 0x0005c12c LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c130 SLTIU
        S.R25 = (S.R25 < 0x1) and 1 or 0
        -- 0x0005c134 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c138 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0005c13c SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c140 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c12c] = 6

EsoDoom.AotBlocks[0x5c234] = function(S)
        -- 0x0005c234 JAL
        S.R1 = 0x5c238
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c234] = 1

EsoDoom.AotBlocks[0x5c238] = function(S)
        -- 0x0005c238 BNE
        if S.R10 ~= S.R23 then S.pc = 0x5c240 else S.pc = 0x5c23c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c238] = 1

EsoDoom.AotBlocks[0x5c23c] = function(S)
        -- 0x0005c23c JAL
        S.pc = 0x5d258
        return
end
EsoDoom.AotBlockInsnCounts[0x5c23c] = 1

EsoDoom.AotBlocks[0x5c240] = function(S)
        -- 0x0005c240 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005c244 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c248 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c24c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c250 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005c254 ADD
        S.R15 = BitAnd((S.R23 + S.R8), 0xFFFFFFFF)
        -- 0x0005c258 SB
        do local a = S.R15 + (-424)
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
        -- 0x0005c25c ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c260 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0005c264 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c268 BNE
        if S.R27 ~= S.R20 then S.pc = 0x5c278 else S.pc = 0x5c26c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c240] = 11

EsoDoom.AotBlocks[0x5c26c] = function(S)
        -- 0x0005c26c LW
        S.R15 = S.mem[(S.R8 + (-704))] or 0
        -- 0x0005c270 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c274 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c288 else S.pc = 0x5c278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c26c] = 3

EsoDoom.AotBlocks[0x5c278] = function(S)
        -- 0x0005c278 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c27c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c280 ADDI
        S.R10 = BitAnd((S.R8 + (-704)), 0xFFFFFFFF)
        -- 0x0005c284 JAL
        S.R1 = 0x5c288
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c278] = 4

EsoDoom.AotBlocks[0x5c288] = function(S)
        -- 0x0005c288 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c28c ADDI
        S.R14 = BitAnd((S.R8 + (-704)), 0xFFFFFFFF)
        -- 0x0005c290 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c294 ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005c298 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c29c JAL
        S.R1 = 0x5c2a0
        S.pc = 0x5ed1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c288] = 6

EsoDoom.AotBlocks[0x5c2a0] = function(S)
        -- 0x0005c2a0 ADDI
        S.R24 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c2a4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c2a8 BNE
        if S.R10 ~= S.R21 then S.pc = 0x5c2b0 else S.pc = 0x5c2ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2a0] = 3

EsoDoom.AotBlocks[0x5c2ac] = function(S)
        -- 0x0005c2ac JAL
        S.pc = 0x5d258
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2ac] = 1

EsoDoom.AotBlocks[0x5c2b0] = function(S)
        -- 0x0005c2b0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c63c else S.pc = 0x5c2b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2b0] = 1

EsoDoom.AotBlocks[0x5c2b4] = function(S)
        -- 0x0005c2b4 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005c2b8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2bc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c2c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2c4 ADDI
        S.R10 = BitAnd((S.R8 + (-696)), 0xFFFFFFFF)
        -- 0x0005c2c8 JAL
        S.R1 = 0x5c2cc
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2b4] = 6

EsoDoom.AotBlocks[0x5c2bc] = function(S)
        -- 0x0005c2bc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c2c0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2c4 ADDI
        S.R10 = BitAnd((S.R8 + (-696)), 0xFFFFFFFF)
        -- 0x0005c2c8 JAL
        S.R1 = 0x5c2cc
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2bc] = 4

EsoDoom.AotBlocks[0x5c2cc] = function(S)
        -- 0x0005c2cc AUIPC
        S.R14 = 0x4912cc
        -- 0x0005c2d0 LW
        S.R14 = S.mem[(S.R14 + (-12))] or 0
        -- 0x0005c2d4 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c2d8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c2dc ADDI
        S.R13 = BitAnd((S.R8 + (-696)), 0xFFFFFFFF)
        -- 0x0005c2e0 ADDI
        S.R11 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005c2e4 JALR
        do local t = S.R14 + (0); S.R1 = 0x5c2e8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2cc] = 7

EsoDoom.AotBlocks[0x5c2f8] = function(S)
        -- 0x0005c2f8 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0005c2fc LBU
        do local a = S.R15 + (-680); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c300 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5c308 else S.pc = 0x5c304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2f8] = 3

EsoDoom.AotBlocks[0x5c304] = function(S)
        -- 0x0005c304 JAL
        S.pc = 0x5d820
        return
end
EsoDoom.AotBlockInsnCounts[0x5c304] = 1

EsoDoom.AotBlocks[0x5c308] = function(S)
        -- 0x0005c308 ADD
        S.R26 = BitAnd((S.R26 + S.R23), 0xFFFFFFFF)
        -- 0x0005c30c BEQ
        if S.R27 == S.R20 then S.pc = 0x5c370 else S.pc = 0x5c310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c308] = 2

EsoDoom.AotBlocks[0x5c310] = function(S)
        -- 0x0005c310 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005c314 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5c35c else S.pc = 0x5c318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c310] = 2

EsoDoom.AotBlocks[0x5c314] = function(S)
        -- 0x0005c314 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5c35c else S.pc = 0x5c318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c314] = 1

EsoDoom.AotBlocks[0x5c318] = function(S)
        -- 0x0005c318 LW
        S.R10 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c31c ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c320 LW
        S.R18 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c324 SUB
        S.R23 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x0005c328 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R23, 2), 0xFFFFFFFF)
        -- 0x0005c32c BLTU
        if S.R15 < S.R18 then S.pc = 0x5c35c else S.pc = 0x5c330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c318] = 6

EsoDoom.AotBlocks[0x5c330] = function(S)
        -- 0x0005c330 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c334 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c35c else S.pc = 0x5c338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c330] = 2

EsoDoom.AotBlocks[0x5c338] = function(S)
        -- 0x0005c338 SLLI
        S.R11 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0005c33c JAL
        S.R1 = 0x5c340
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5c338] = 2

EsoDoom.AotBlocks[0x5c340] = function(S)
        -- 0x0005c340 SW
        S.mem[(S.R8 + (-764))] = S.R10
        -- 0x0005c344 BEQ
        if S.R10 == S.R0 then S.pc = 0x5bb70 else S.pc = 0x5c348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c340] = 2

EsoDoom.AotBlocks[0x5c348] = function(S)
        -- 0x0005c348 LW
        S.R14 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c34c SLLI
        S.R15 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x0005c350 ADD
        S.R19 = BitAnd((S.R10 + S.R23), 0xFFFFFFFF)
        -- 0x0005c354 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005c358 SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005c35c LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c360 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c388 else S.pc = 0x5c364 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c348] = 7

EsoDoom.AotBlocks[0x5c35c] = function(S)
        -- 0x0005c35c LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c360 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c388 else S.pc = 0x5c364 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c35c] = 2

EsoDoom.AotBlocks[0x5c364] = function(S)
        -- 0x0005c364 BEQ
        if S.R22 == S.R0 then S.pc = 0x5c398 else S.pc = 0x5c368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c364] = 1

EsoDoom.AotBlocks[0x5c368] = function(S)
        -- 0x0005c368 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c36c JAL
        S.pc = 0x5c234
        return
end
EsoDoom.AotBlockInsnCounts[0x5c368] = 2

EsoDoom.AotBlocks[0x5c370] = function(S)
        -- 0x0005c370 LW
        S.R15 = S.mem[(S.R8 + (-704))] or 0
        -- 0x0005c374 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c378 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5c310 else S.pc = 0x5c37c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c370] = 3

EsoDoom.AotBlocks[0x5c37c] = function(S)
        -- 0x0005c37c BEQ
        if S.R25 == S.R0 then S.pc = 0x5c318 else S.pc = 0x5c380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c37c] = 1

EsoDoom.AotBlocks[0x5c380] = function(S)
        -- 0x0005c380 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c384 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c368 else S.pc = 0x5c388 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c380] = 2

EsoDoom.AotBlocks[0x5c388] = function(S)
        -- 0x0005c388 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c38c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005c390 JAL
        S.R1 = 0x5c394
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5c388] = 3

EsoDoom.AotBlocks[0x5c394] = function(S)
        -- 0x0005c394 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c364 else S.pc = 0x5c398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c394] = 1

EsoDoom.AotBlocks[0x5c398] = function(S)
        -- 0x0005c398 LW
        S.R18 = S.mem[(S.R8 + (-780))] or 0
        -- 0x0005c39c ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005c3a0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5bac4 else S.pc = 0x5c3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c398] = 3

EsoDoom.AotBlocks[0x5c3a0] = function(S)
        -- 0x0005c3a0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5bac4 else S.pc = 0x5c3a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3a0] = 1

EsoDoom.AotBlocks[0x5c3a4] = function(S)
        -- 0x0005c3a4 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c3a8 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005c3ac SUB
        S.R11 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x0005c3b0 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c3b4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0005c3b8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005c3bc BGEU
        if S.R14 >= S.R15 then S.pc = 0x5c3e0 else S.pc = 0x5c3c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3a4] = 7

EsoDoom.AotBlocks[0x5c3c0] = function(S)
        -- 0x0005c3c0 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c3c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c3e0 else S.pc = 0x5c3c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3c0] = 2

EsoDoom.AotBlocks[0x5c3c8] = function(S)
        -- 0x0005c3c8 LW
        S.R9 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c3cc ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005c3d0 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005c3d4 JAL
        S.R1 = 0x5c3d8
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3c8] = 4

EsoDoom.AotBlocks[0x5c3d8] = function(S)
        -- 0x0005c3d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c3e0 else S.pc = 0x5c3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3d8] = 1

EsoDoom.AotBlocks[0x5c3dc] = function(S)
        -- 0x0005c3dc SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0005c3e0 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c3e4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c3e8 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c3ec JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3dc] = 5

EsoDoom.AotBlocks[0x5c3e0] = function(S)
        -- 0x0005c3e0 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c3e4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c3e8 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c3ec JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3e0] = 4

EsoDoom.AotBlocks[0x5c614] = function(S)
        -- 0x0005c614 ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005c618 BEQ
        if S.R10 == S.R15 then S.pc = 0x5ca6c else S.pc = 0x5c61c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c614] = 2

EsoDoom.AotBlocks[0x5c61c] = function(S)
        -- 0x0005c61c ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005c620 BNE
        if S.R10 ~= S.R20 then S.pc = 0x5c630 else S.pc = 0x5c624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c61c] = 2

EsoDoom.AotBlocks[0x5c624] = function(S)
        -- 0x0005c624 LW
        S.R15 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005c628 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c62c BEQ
        if S.R15 == S.R14 then S.pc = 0x5c0f4 else S.pc = 0x5c630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c624] = 3

EsoDoom.AotBlocks[0x5c630] = function(S)
        -- 0x0005c630 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c634 BEQ
        if S.R25 == S.R0 then S.pc = 0x5c098 else S.pc = 0x5c638 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c630] = 2

EsoDoom.AotBlocks[0x5c638] = function(S)
        -- 0x0005c638 JAL
        S.pc = 0x5c0e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5c638] = 1

EsoDoom.AotBlocks[0x5c63c] = function(S)
        -- 0x0005c63c ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005c640 BEQ
        if S.R10 == S.R15 then S.pc = 0x5cea0 else S.pc = 0x5c644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c63c] = 2

EsoDoom.AotBlocks[0x5c644] = function(S)
        -- 0x0005c644 LW
        S.R18 = S.mem[(S.R19 + (0))] or 0
        -- 0x0005c648 BNE
        if S.R18 ~= S.R21 then S.pc = 0x5c2bc else S.pc = 0x5c64c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c644] = 2

EsoDoom.AotBlocks[0x5c64c] = function(S)
        -- 0x0005c64c JAL
        S.pc = 0x5c2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c64c] = 1

EsoDoom.AotBlocks[0x5c650] = function(S)
        -- 0x0005c650 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x200)
        -- 0x0005c654 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c788 else S.pc = 0x5c658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c650] = 2

EsoDoom.AotBlocks[0x5c658] = function(S)
        -- 0x0005c658 LW
        S.R15 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c65c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c660 BNE
        if S.R14 ~= S.R12 then S.pc = 0x5c788 else S.pc = 0x5c664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c658] = 3

EsoDoom.AotBlocks[0x5c664] = function(S)
        -- 0x0005c664 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c668 SW
        S.mem[(S.R8 + (-800))] = S.R19
        -- 0x0005c66c ADDI
        S.R27 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c670 JAL
        S.pc = 0x5c690
        return
end
EsoDoom.AotBlockInsnCounts[0x5c664] = 4

EsoDoom.AotBlocks[0x5c674] = function(S)
        -- 0x0005c674 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005c678 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005c67c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c680 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c684 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c688 BNE
        if S.R14 ~= S.R15 then S.pc = 0x5c6d4 else S.pc = 0x5c68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c674] = 6

EsoDoom.AotBlocks[0x5c68c] = function(S)
        -- 0x0005c68c ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005c690 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c694 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c698 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c69c BEQ
        if S.R15 == S.R0 then S.pc = 0x5d128 else S.pc = 0x5c6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c68c] = 5

EsoDoom.AotBlocks[0x5c690] = function(S)
        -- 0x0005c690 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c694 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c698 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c69c BEQ
        if S.R15 == S.R0 then S.pc = 0x5d128 else S.pc = 0x5c6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c690] = 4

EsoDoom.AotBlocks[0x5c6a0] = function(S)
        -- 0x0005c6a0 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c6a4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005c6a8 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005c6ac BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c674 else S.pc = 0x5c6b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6a0] = 4

EsoDoom.AotBlocks[0x5c6b0] = function(S)
        -- 0x0005c6b0 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c6b4 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c6b8 JAL
        S.R1 = 0x5c6bc
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6b0] = 3

EsoDoom.AotBlocks[0x5c6bc] = function(S)
        -- 0x0005c6bc BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c6d4 else S.pc = 0x5c6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6bc] = 1

EsoDoom.AotBlocks[0x5c6c0] = function(S)
        -- 0x0005c6c0 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c6c4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6c8 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c6cc LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6d0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5c68c else S.pc = 0x5c6d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6c0] = 5

EsoDoom.AotBlocks[0x5c6d4] = function(S)
        -- 0x0005c6d4 LW
        S.R14 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c6d8 ADDI
        S.R31 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c6dc ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c6e0 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c6e4 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c6e8 ADDI
        S.R21 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c6ec LW
        S.R23 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c6f0 SW
        S.mem[(S.R8 + (-772))] = S.R18
        -- 0x0005c6f4 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c6f8 ADDI
        S.R20 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c6fc LW
        S.R27 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c700 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005c704 SW
        S.mem[(S.R8 + (-768))] = S.R9
        -- 0x0005c708 ADD
        S.R9 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x0005c70c ADDI
        S.R21 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0005c710 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c714 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c718 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c71c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c720 JAL
        S.R1 = 0x5c724
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6d4] = 20

EsoDoom.AotBlocks[0x5c710] = function(S)
        -- 0x0005c710 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c714 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c718 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c71c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c720 JAL
        S.R1 = 0x5c724
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5c710] = 5

EsoDoom.AotBlocks[0x5c724] = function(S)
        -- 0x0005c724 BNE
        if S.R20 ~= S.R9 then S.pc = 0x5c710 else S.pc = 0x5c728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c724] = 1

EsoDoom.AotBlocks[0x5c728] = function(S)
        -- 0x0005c728 LW
        S.R9 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c72c LW
        S.R18 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c730 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c734 SUB
        S.R26 = BitAnd((S.R26 - S.R21), 0xFFFFFFFF)
        -- 0x0005c738 JAL
        S.pc = 0x5c79c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c728] = 5

EsoDoom.AotBlocks[0x5c764] = function(S)
        -- 0x0005c764 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c768 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005c76c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c770 SW
        S.mem[(S.R24 + (4))] = S.R14
        -- 0x0005c774 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ca4c else S.pc = 0x5c778 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c764] = 5

EsoDoom.AotBlocks[0x5c778] = function(S)
        -- 0x0005c778 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c77c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005c780 SW
        S.mem[(S.R24 + (0))] = S.R14
        -- 0x0005c784 BNE
        if S.R19 ~= S.R0 then S.pc = 0x5be9c else S.pc = 0x5c788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c778] = 4

EsoDoom.AotBlocks[0x5c788] = function(S)
        -- 0x0005c788 LW
        S.R27 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c78c LW
        S.R23 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c790 ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c794 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c798 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c79c ADDI
        S.R28 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x0005c7a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c8b0 else S.pc = 0x5c7a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c788] = 7

EsoDoom.AotBlocks[0x5c79c] = function(S)
        -- 0x0005c79c ADDI
        S.R28 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x0005c7a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c8b0 else S.pc = 0x5c7a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c79c] = 2

EsoDoom.AotBlocks[0x5c7a4] = function(S)
        -- 0x0005c7a4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c7a8 BLTU
        if S.R14 < S.R28 then S.pc = 0x5c7b0 else S.pc = 0x5c7ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7a4] = 2

EsoDoom.AotBlocks[0x5c7ac] = function(S)
        -- 0x0005c7ac JAL
        S.pc = 0x5d9ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7ac] = 1

EsoDoom.AotBlocks[0x5c7b0] = function(S)
        -- 0x0005c7b0 ADDI
        S.R14 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005c7b4 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0005c7b8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffeff)
        -- 0x0005c7bc BGEU
        if S.R12 >= S.R14 then S.pc = 0x5d4a0 else S.pc = 0x5c7c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7b0] = 4

EsoDoom.AotBlocks[0x5c7c0] = function(S)
        -- 0x0005c7c0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x10)
        -- 0x0005c7c4 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c7c8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5bac4 else S.pc = 0x5c7cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7c0] = 3

EsoDoom.AotBlocks[0x5c7cc] = function(S)
        -- 0x0005c7cc SB
        do local a = S.R25 + (0)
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
        -- 0x0005c7d0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x600)
        -- 0x0005c7d4 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005c7d8 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5c914 else S.pc = 0x5c7dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7cc] = 4

EsoDoom.AotBlocks[0x5c7dc] = function(S)
        -- 0x0005c7dc LW
        S.R14 = S.mem[(S.R8 + (-784))] or 0
        -- 0x0005c7e0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c91c else S.pc = 0x5c7e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7dc] = 2

EsoDoom.AotBlocks[0x5c7e4] = function(S)
        -- 0x0005c7e4 SUB
        S.R12 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005c7e8 SW
        S.mem[(S.R8 + (-788))] = S.R25
        -- 0x0005c7ec LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c7f0 ADDI
        S.R14 = BitAnd((S.R8 + (-78)), 0xFFFFFFFF)
        -- 0x0005c7f4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c800 else S.pc = 0x5c7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7e4] = 5

EsoDoom.AotBlocks[0x5c7ec] = function(S)
        -- 0x0005c7ec LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c7f0 ADDI
        S.R14 = BitAnd((S.R8 + (-78)), 0xFFFFFFFF)
        -- 0x0005c7f4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c800 else S.pc = 0x5c7f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7ec] = 3

EsoDoom.AotBlocks[0x5c7f8] = function(S)
        -- 0x0005c7f8 ADDI
        S.R15 = BitAnd((S.R8 + (-79)), 0xFFFFFFFF)
        -- 0x0005c7fc SW
        S.mem[(S.R8 + (-788))] = S.R15
        -- 0x0005c800 LW
        S.R10 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c804 AUIPC
        S.R11 = 0x6a804
        -- 0x0005c808 ADDI
        S.R11 = BitAnd((S.R11 + (724)), 0xFFFFFFFF)
        -- 0x0005c80c JAL
        S.R1 = 0x5c810
        S.pc = 0x5df8c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7f8] = 6

EsoDoom.AotBlocks[0x5c800] = function(S)
        -- 0x0005c800 LW
        S.R10 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c804 AUIPC
        S.R11 = 0x6a804
        -- 0x0005c808 ADDI
        S.R11 = BitAnd((S.R11 + (724)), 0xFFFFFFFF)
        -- 0x0005c80c JAL
        S.R1 = 0x5c810
        S.pc = 0x5df8c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c800] = 4

EsoDoom.AotBlocks[0x5c810] = function(S)
        -- 0x0005c810 JAL
        S.pc = 0x5c91c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c810] = 1

EsoDoom.AotBlocks[0x5c8b0] = function(S)
        -- 0x0005c8b0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c8b4 BLTU
        if S.R14 < S.R28 then S.pc = 0x5c8bc else S.pc = 0x5c8b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8b0] = 2

EsoDoom.AotBlocks[0x5c8b8] = function(S)
        -- 0x0005c8b8 JAL
        S.pc = 0x5d9ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8b8] = 1

EsoDoom.AotBlocks[0x5c8bc] = function(S)
        -- 0x0005c8bc ADDI
        S.R14 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005c8c0 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0005c8c4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c8c8 BGEU
        if S.R12 >= S.R14 then S.pc = 0x5d4fc else S.pc = 0x5c8cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8bc] = 4

EsoDoom.AotBlocks[0x5c8cc] = function(S)
        -- 0x0005c8cc ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x100)
        -- 0x0005c8d0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c7c0 else S.pc = 0x5c8d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8cc] = 2

EsoDoom.AotBlocks[0x5c8d4] = function(S)
        -- 0x0005c8d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x400)
        -- 0x0005c8d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c8e0 else S.pc = 0x5c8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8d4] = 2

EsoDoom.AotBlocks[0x5c8dc] = function(S)
        -- 0x0005c8dc JAL
        S.pc = 0x5d9f0
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8dc] = 1

EsoDoom.AotBlocks[0x5c8e0] = function(S)
        -- 0x0005c8e0 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c8e4 ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0005c8e8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xdf)
        -- 0x0005c8ec BNE
        if S.R13 ~= S.R14 then S.pc = 0x5d2c0 else S.pc = 0x5c8f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8e0] = 4

EsoDoom.AotBlocks[0x5c8f0] = function(S)
        -- 0x0005c8f0 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005c8f4 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0005c8f8 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c8fc ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c900 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c904 JAL
        S.R1 = 0x5c908
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8f0] = 6

EsoDoom.AotBlocks[0x5c8f8] = function(S)
        -- 0x0005c8f8 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c8fc ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c900 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c904 JAL
        S.R1 = 0x5c908
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8f8] = 4

EsoDoom.AotBlocks[0x5c908] = function(S)
        -- 0x0005c908 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x10)
        -- 0x0005c90c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5bac4 else S.pc = 0x5c910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c908] = 2

EsoDoom.AotBlocks[0x5c910] = function(S)
        -- 0x0005c910 SB
        do local a = S.R25 + (0)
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
        -- 0x0005c914 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005c918 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d730 else S.pc = 0x5c91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c910] = 3

EsoDoom.AotBlocks[0x5c914] = function(S)
        -- 0x0005c914 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005c918 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d730 else S.pc = 0x5c91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c914] = 2

EsoDoom.AotBlocks[0x5c91c] = function(S)
        -- 0x0005c91c LW
        S.R11 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c920 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c924 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c928 JAL
        S.R1 = 0x5c92c
        S.pc = 0x4e1b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c91c] = 4

EsoDoom.AotBlocks[0x5c92c] = function(S)
        -- 0x0005c92c LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005c930 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x1)
        -- 0x0005c934 LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005c938 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005c93c SW
        S.mem[(S.R8 + (-752))] = S.R15
        -- 0x0005c940 BEQ
        if S.R14 == S.R0 then S.pc = 0x5d224 else S.pc = 0x5c944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c92c] = 6

EsoDoom.AotBlocks[0x5c944] = function(S)
        -- 0x0005c944 FSD
        S.fpu.fsd(10, S.R18 + (0))
        -- 0x0005c948 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c94c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c950 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c954 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c958 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c944] = 6

EsoDoom.AotBlocks[0x5c948] = function(S)
        -- 0x0005c948 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c94c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c950 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c954 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c958 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c948] = 5

EsoDoom.AotBlocks[0x5ca4c] = function(S)
        -- 0x0005ca4c LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005ca50 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ca54 JAL
        S.R1 = 0x5ca58
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca4c] = 3

EsoDoom.AotBlocks[0x5ca58] = function(S)
        -- 0x0005ca58 AUIPC
        S.R16 = 0x47ca58
        -- 0x0005ca5c ADDI
        S.R16 = BitAnd((S.R16 + (844)), 0xFFFFFFFF)
        -- 0x0005ca60 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c788 else S.pc = 0x5ca64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca58] = 3

EsoDoom.AotBlocks[0x5ca64] = function(S)
        -- 0x0005ca64 BNE
        if S.R19 ~= S.R0 then S.pc = 0x5be9c else S.pc = 0x5ca68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca64] = 1

EsoDoom.AotBlocks[0x5ca68] = function(S)
        -- 0x0005ca68 JAL
        S.pc = 0x5c788
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca68] = 1

EsoDoom.AotBlocks[0x5ca6c] = function(S)
        -- 0x0005ca6c LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005ca70 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c014 else S.pc = 0x5ca74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca6c] = 2

EsoDoom.AotBlocks[0x5ca74] = function(S)
        -- 0x0005ca74 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005ca78 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ca7c JAL
        S.R1 = 0x5ca80
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca74] = 3

EsoDoom.AotBlocks[0x5ca80] = function(S)
        -- 0x0005ca80 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c014 else S.pc = 0x5ca84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca80] = 1

EsoDoom.AotBlocks[0x5ca84] = function(S)
        -- 0x0005ca84 BEQ
        if S.R18 == S.R0 then S.pc = 0x5c110 else S.pc = 0x5ca88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca84] = 1

EsoDoom.AotBlocks[0x5ca88] = function(S)
        -- 0x0005ca88 JAL
        S.pc = 0x5bb68
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca88] = 1

EsoDoom.AotBlocks[0x5ca8c] = function(S)
        -- 0x0005ca8c ADDI
        S.R14 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005ca90 ADDI
        S.R13 = BitAnd((S.R0 + (355)), 0xFFFFFFFF)
        -- 0x0005ca94 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ca98 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5caa4 else S.pc = 0x5ca9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca8c] = 4

EsoDoom.AotBlocks[0x5ca9c] = function(S)
        -- 0x0005ca9c ADDI
        S.R25 = BitAnd((S.R22 + (-356)), 0xFFFFFFFF)
        -- 0x0005caa0 ADDI
        S.R22 = BitAnd((S.R0 + (356)), 0xFFFFFFFF)
        -- 0x0005caa4 LUI
        S.R18 = 0x1000
        -- 0x0005caa8 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005caac LW
        S.R22 = S.mem[(S.R8 + (-756))] or 0
        -- 0x0005cab0 ADDI
        S.R15 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005cab4 ADDI
        S.R18 = BitAnd((S.R18 + (-640)), 0xFFFFFFFF)
        -- 0x0005cab8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0005cabc SW
        S.mem[(S.R8 + (-768))] = S.R25
        -- 0x0005cac0 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005cac4 ADDI
        S.R25 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cac8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cacc ADDI
        S.R21 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x0005cad0 AUIPC
        S.R20 = 0x47cad0
        -- 0x0005cad4 ADDI
        S.R20 = BitAnd((S.R20 + (1040)), 0xFFFFFFFF)
        -- 0x0005cad8 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cadc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cae0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cae4 ADDI
        S.R15 = BitAnd((S.R13 + (-43)), 0xFFFFFFFF)
        -- 0x0005cae8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005caec BLTU
        if S.R21 < S.R15 then S.pc = 0x5cb40 else S.pc = 0x5caf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca9c] = 21

EsoDoom.AotBlocks[0x5caa4] = function(S)
        -- 0x0005caa4 LUI
        S.R18 = 0x1000
        -- 0x0005caa8 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005caac LW
        S.R22 = S.mem[(S.R8 + (-756))] or 0
        -- 0x0005cab0 ADDI
        S.R15 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005cab4 ADDI
        S.R18 = BitAnd((S.R18 + (-640)), 0xFFFFFFFF)
        -- 0x0005cab8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0005cabc SW
        S.mem[(S.R8 + (-768))] = S.R25
        -- 0x0005cac0 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005cac4 ADDI
        S.R25 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cac8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cacc ADDI
        S.R21 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x0005cad0 AUIPC
        S.R20 = 0x47cad0
        -- 0x0005cad4 ADDI
        S.R20 = BitAnd((S.R20 + (1040)), 0xFFFFFFFF)
        -- 0x0005cad8 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cadc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cae0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cae4 ADDI
        S.R15 = BitAnd((S.R13 + (-43)), 0xFFFFFFFF)
        -- 0x0005cae8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005caec BLTU
        if S.R21 < S.R15 then S.pc = 0x5cb40 else S.pc = 0x5caf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5caa4] = 19

EsoDoom.AotBlocks[0x5caf0] = function(S)
        -- 0x0005caf0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005caf4 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0005caf8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cafc ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0005cb00 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5caf0] = 5

EsoDoom.AotBlocks[0x5cb40] = function(S)
        -- 0x0005cb40 SW
        S.mem[(S.R8 + (-756))] = S.R22
        -- 0x0005cb44 ANDI
        S.R14 = EsoDoom.BitAnd(S.R18, 0x100)
        -- 0x0005cb48 ADDI
        S.R9 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cb4c ADDI
        S.R23 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005cb50 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cb64 else S.pc = 0x5cb54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb40] = 5

EsoDoom.AotBlocks[0x5cb54] = function(S)
        -- 0x0005cb54 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cb58 BLTU
        if S.R15 < S.R19 then S.pc = 0x5d2a8 else S.pc = 0x5cb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb54] = 2

EsoDoom.AotBlocks[0x5cb5c] = function(S)
        -- 0x0005cb5c LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cb60 BEQ
        if S.R19 == S.R15 then S.pc = 0x5bc5c else S.pc = 0x5cb64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb5c] = 2

EsoDoom.AotBlocks[0x5cb64] = function(S)
        -- 0x0005cb64 ANDI
        S.R14 = EsoDoom.BitAnd(S.R18, 0x10)
        -- 0x0005cb68 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5cbbc else S.pc = 0x5cb6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb64] = 2

EsoDoom.AotBlocks[0x5cb6c] = function(S)
        -- 0x0005cb6c LW
        S.R15 = S.mem[(S.R8 + (-760))] or 0
        -- 0x0005cb70 LW
        S.R13 = S.mem[(S.R8 + (-756))] or 0
        -- 0x0005cb74 LW
        S.R11 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cb78 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005cb7c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cb80 SB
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
        -- 0x0005cb84 JALR
        do local t = S.R15 + (0); S.R1 = 0x5cb88; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb6c] = 7

EsoDoom.AotBlocks[0x5cbbc] = function(S)
        -- 0x0005cbbc LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cbc0 SUB
        S.R14 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x0005cbc4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0005cbc8 ADD
        S.R26 = BitAnd((S.R26 + S.R14), 0xFFFFFFFF)
        -- 0x0005cbcc ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cbd0 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5cbbc] = 6

EsoDoom.AotBlocks[0x5cbcc] = function(S)
        -- 0x0005cbcc ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cbd0 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5cbcc] = 2

EsoDoom.AotBlocks[0x5cc7c] = function(S)
        -- 0x0005cc7c BNE
        if S.R22 ~= S.R0 then S.pc = 0x5cc84 else S.pc = 0x5cc80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cc7c] = 1

EsoDoom.AotBlocks[0x5cc80] = function(S)
        -- 0x0005cc80 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005cc84 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x1)
        -- 0x0005cc88 ANDI
        S.R25 = EsoDoom.BitAnd(S.R20, 0x10)
        -- 0x0005cc8c BEQ
        if S.R9 == S.R0 then S.pc = 0x5cec8 else S.pc = 0x5cc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cc80] = 4

EsoDoom.AotBlocks[0x5cc84] = function(S)
        -- 0x0005cc84 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x1)
        -- 0x0005cc88 ANDI
        S.R25 = EsoDoom.BitAnd(S.R20, 0x10)
        -- 0x0005cc8c BEQ
        if S.R9 == S.R0 then S.pc = 0x5cec8 else S.pc = 0x5cc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cc84] = 3

EsoDoom.AotBlocks[0x5cc90] = function(S)
        -- 0x0005cc90 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d3e4 else S.pc = 0x5cc94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cc90] = 1

EsoDoom.AotBlocks[0x5cc94] = function(S)
        -- 0x0005cc94 LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005cc98 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x80)
        -- 0x0005cc9c ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005cca0 LW
        S.R20 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0005cca4 SW
        S.mem[(S.R8 + (-752))] = S.R15
        -- 0x0005cca8 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d754 else S.pc = 0x5ccac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cc94] = 6

EsoDoom.AotBlocks[0x5ccac] = function(S)
        -- 0x0005ccac BNE
        if S.R20 ~= S.R0 then S.pc = 0x5ccb4 else S.pc = 0x5ccb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccac] = 1

EsoDoom.AotBlocks[0x5ccb0] = function(S)
        -- 0x0005ccb0 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccb0] = 1

EsoDoom.AotBlocks[0x5ccb4] = function(S)
        -- 0x0005ccb4 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005ccb8 JAL
        S.R1 = 0x5ccbc
        S.pc = 0x4bcc8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccb4] = 2

EsoDoom.AotBlocks[0x5ccbc] = function(S)
        -- 0x0005ccbc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ccc0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5ccc8 else S.pc = 0x5ccc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccbc] = 2

EsoDoom.AotBlocks[0x5ccc4] = function(S)
        -- 0x0005ccc4 JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccc4] = 1

EsoDoom.AotBlocks[0x5ccc8] = function(S)
        -- 0x0005ccc8 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cccc LHU
        do local a = S.R15 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R9 = h end
        -- 0x0005ccd0 LHU
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0005ccd4 SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x0005ccd8 BGEU
        if S.R9 >= S.R14 then S.pc = 0x5d510 else S.pc = 0x5ccdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccc8] = 5

EsoDoom.AotBlocks[0x5ccdc] = function(S)
        -- 0x0005ccdc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cce0 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cce4 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cce8 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005ccec ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005ccf0 SH
        do local a = S.R15 + (6)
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
        -- 0x0005ccf4 SW
        S.mem[(S.R10 + (0))] = S.R20
        -- 0x0005ccf8 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ccfc ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cd00 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cd04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd08 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd0c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005cd14 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cd48 else S.pc = 0x5cd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccdc] = 15

EsoDoom.AotBlocks[0x5cce0] = function(S)
        -- 0x0005cce0 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cce4 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cce8 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005ccec ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005ccf0 SH
        do local a = S.R15 + (6)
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
        -- 0x0005ccf4 SW
        S.mem[(S.R10 + (0))] = S.R20
        -- 0x0005ccf8 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ccfc ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cd00 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cd04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd08 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd0c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005cd14 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cd48 else S.pc = 0x5cd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cce0] = 14

EsoDoom.AotBlocks[0x5cd00] = function(S)
        -- 0x0005cd00 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cd04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd08 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd0c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd10 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005cd14 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cd48 else S.pc = 0x5cd18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd00] = 6

EsoDoom.AotBlocks[0x5cd18] = function(S)
        -- 0x0005cd18 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5cbcc else S.pc = 0x5cd1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd18] = 1

EsoDoom.AotBlocks[0x5cd1c] = function(S)
        -- 0x0005cd1c SUB
        S.R13 = BitAnd((S.R21 - S.R19), 0xFFFFFFFF)
        -- 0x0005cd20 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0005cd24 SW
        S.mem[(S.R21 + (0))] = S.R0
        -- 0x0005cd28 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cd2c BGEU
        if S.R14 >= S.R15 then S.pc = 0x5cd34 else S.pc = 0x5cd30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd1c] = 5

EsoDoom.AotBlocks[0x5cd30] = function(S)
        -- 0x0005cd30 BNE
        if S.R20 ~= S.R0 then S.pc = 0x5d6a0 else S.pc = 0x5cd34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd30] = 1

EsoDoom.AotBlocks[0x5cd34] = function(S)
        -- 0x0005cd34 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005cd38 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cd3c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005cd40 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005cd44 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd34] = 5

EsoDoom.AotBlocks[0x5cd48] = function(S)
        -- 0x0005cd48 SW
        S.mem[(S.R8 + (-764))] = S.R23
        -- 0x0005cd4c ADDI
        S.R23 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cd50 ADDI
        S.R15 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005cd54 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cd58 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005cd5c ADDI
        S.R20 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005cd60 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cd64 JAL
        S.R1 = 0x5cd68
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd48] = 8

EsoDoom.AotBlocks[0x5cd64] = function(S)
        -- 0x0005cd64 JAL
        S.R1 = 0x5cd68
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd64] = 1

EsoDoom.AotBlocks[0x5cd68] = function(S)
        -- 0x0005cd68 BEQ
        if S.R9 == S.R10 then S.pc = 0x5da1c else S.pc = 0x5cd6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd68] = 1

EsoDoom.AotBlocks[0x5cd6c] = function(S)
        -- 0x0005cd6c LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0005cd70 LW
        S.R13 = S.mem[(S.R27 + (4))] or 0
        -- 0x0005cd74 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005cd78 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd7c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cd80 SW
        S.mem[(S.R27 + (0))] = S.R14
        -- 0x0005cd84 ADD
        S.R14 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0005cd88 SB
        do local a = S.R14 + (-424)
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
        -- 0x0005cd8c ADDI
        S.R14 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005cd90 SW
        S.mem[(S.R27 + (4))] = S.R14
        -- 0x0005cd94 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cd98 BNE
        if S.R20 ~= S.R15 then S.pc = 0x5cdac else S.pc = 0x5cd9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd6c] = 12

EsoDoom.AotBlocks[0x5cd9c] = function(S)
        -- 0x0005cd9c LW
        S.R14 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005cda0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005cda4 ADDI
        S.R20 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005cda8 BEQ
        if S.R14 == S.R15 then S.pc = 0x5cdc0 else S.pc = 0x5cdac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd9c] = 4

EsoDoom.AotBlocks[0x5cdac] = function(S)
        -- 0x0005cdac ADDI
        S.R10 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005cdb0 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005cdb4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cdb8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cdbc JAL
        S.R1 = 0x5cdc0
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdac] = 5

EsoDoom.AotBlocks[0x5cdc0] = function(S)
        -- 0x0005cdc0 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005cdc4 ADDI
        S.R14 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005cdc8 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005cdcc ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005cdd0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005cdd4 SW
        S.mem[(S.R8 + (-768))] = S.R9
        -- 0x0005cdd8 JAL
        S.R1 = 0x5cddc
        S.pc = 0x5ed1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdc0] = 7

EsoDoom.AotBlocks[0x5cddc] = function(S)
        -- 0x0005cddc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005cde0 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cde4 BEQ
        if S.R10 == S.R15 then S.pc = 0x5da1c else S.pc = 0x5cde8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cddc] = 3

EsoDoom.AotBlocks[0x5cde8] = function(S)
        -- 0x0005cde8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5d618 else S.pc = 0x5cdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cde8] = 1

EsoDoom.AotBlocks[0x5cdec] = function(S)
        -- 0x0005cdec ADDI
        S.R14 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005cdf0 BEQ
        if S.R10 == S.R14 then S.pc = 0x5ce5c else S.pc = 0x5cdf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdec] = 2

EsoDoom.AotBlocks[0x5cdf4] = function(S)
        -- 0x0005cdf4 LW
        S.R10 = S.mem[(S.R21 + (0))] or 0
        -- 0x0005cdf8 JAL
        S.R1 = 0x5cdfc
        S.pc = 0x5ef48
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdf4] = 2

EsoDoom.AotBlocks[0x5cdfc] = function(S)
        -- 0x0005cdfc BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d964 else S.pc = 0x5ce00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdfc] = 1

EsoDoom.AotBlocks[0x5ce00] = function(S)
        -- 0x0005ce00 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005ce04 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x0005ce08 BNE
        if S.R20 ~= S.R14 then S.pc = 0x5ce18 else S.pc = 0x5ce0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce00] = 3

EsoDoom.AotBlocks[0x5ce0c] = function(S)
        -- 0x0005ce0c LW
        S.R13 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005ce10 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005ce14 BEQ
        if S.R13 == S.R14 then S.pc = 0x5ce1c else S.pc = 0x5ce18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce0c] = 3

EsoDoom.AotBlocks[0x5ce18] = function(S)
        -- 0x0005ce18 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005ce1c BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d6f8 else S.pc = 0x5ce20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce18] = 2

EsoDoom.AotBlocks[0x5ce1c] = function(S)
        -- 0x0005ce1c BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d6f8 else S.pc = 0x5ce20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce1c] = 1

EsoDoom.AotBlocks[0x5ce20] = function(S)
        -- 0x0005ce20 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0005ce24 SUB
        S.R9 = BitAnd((S.R21 - S.R19), 0xFFFFFFFF)
        -- 0x0005ce28 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 2), 0xFFFFFFFF)
        -- 0x0005ce2c BLTU
        if S.R14 < S.R23 then S.pc = 0x5d6f8 else S.pc = 0x5ce30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce20] = 4

EsoDoom.AotBlocks[0x5ce30] = function(S)
        -- 0x0005ce30 BEQ
        if S.R24 == S.R0 then S.pc = 0x5d6f8 else S.pc = 0x5ce34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce30] = 1

EsoDoom.AotBlocks[0x5ce34] = function(S)
        -- 0x0005ce34 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ce38 SLLI
        S.R11 = BitAnd((S.R23 * 8), 0xFFFFFFFF)
        -- 0x0005ce3c JAL
        S.R1 = 0x5ce40
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce34] = 3

EsoDoom.AotBlocks[0x5ce40] = function(S)
        -- 0x0005ce40 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ce44 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5ce4c else S.pc = 0x5ce48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce40] = 2

EsoDoom.AotBlocks[0x5ce48] = function(S)
        -- 0x0005ce48 JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce48] = 1

EsoDoom.AotBlocks[0x5ce4c] = function(S)
        -- 0x0005ce4c ADD
        S.R21 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0005ce50 SW
        S.mem[(S.R24 + (0))] = S.R10
        -- 0x0005ce54 SLLI
        S.R23 = BitAnd((S.R23 * 2), 0xFFFFFFFF)
        -- 0x0005ce58 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ce5c LW
        S.R14 = S.mem[(S.R27 + (4))] or 0
        -- 0x0005ce60 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5d918 else S.pc = 0x5ce64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce4c] = 6

EsoDoom.AotBlocks[0x5ce5c] = function(S)
        -- 0x0005ce5c LW
        S.R14 = S.mem[(S.R27 + (4))] or 0
        -- 0x0005ce60 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5d918 else S.pc = 0x5ce64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce5c] = 2

EsoDoom.AotBlocks[0x5ce64] = function(S)
        -- 0x0005ce64 LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0005ce68 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ce6c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005ce70 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ce74 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0005ce78 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005ce7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ce84 else S.pc = 0x5ce80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce64] = 7

EsoDoom.AotBlocks[0x5ce80] = function(S)
        -- 0x0005ce80 BNE
        if S.R22 ~= S.R0 then S.pc = 0x5cd64 else S.pc = 0x5ce84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce80] = 1

EsoDoom.AotBlocks[0x5ce84] = function(S)
        -- 0x0005ce84 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005ce88 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ce8c ADDI
        S.R27 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ce90 LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005ce94 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ce98 ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005ce9c JAL
        S.pc = 0x5cd18
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce84] = 7

EsoDoom.AotBlocks[0x5cea0] = function(S)
        -- 0x0005cea0 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005cea4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c234 else S.pc = 0x5cea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cea0] = 2

EsoDoom.AotBlocks[0x5cea8] = function(S)
        -- 0x0005cea8 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005ceac ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ceb0 JAL
        S.R1 = 0x5ceb4
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5cea8] = 3

EsoDoom.AotBlocks[0x5ceb4] = function(S)
        -- 0x0005ceb4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c234 else S.pc = 0x5ceb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ceb4] = 1

EsoDoom.AotBlocks[0x5ceb8] = function(S)
        -- 0x0005ceb8 LW
        S.R18 = S.mem[(S.R8 + (-780))] or 0
        -- 0x0005cebc ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005cec0 BEQ
        if S.R23 == S.R0 then S.pc = 0x5c3a0 else S.pc = 0x5cec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ceb8] = 3

EsoDoom.AotBlocks[0x5cec4] = function(S)
        -- 0x0005cec4 JAL
        S.pc = 0x5bb68
        return
end
EsoDoom.AotBlockInsnCounts[0x5cec4] = 1

EsoDoom.AotBlocks[0x5cec8] = function(S)
        -- 0x0005cec8 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d874 else S.pc = 0x5cecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cec8] = 1

EsoDoom.AotBlocks[0x5cecc] = function(S)
        -- 0x0005cecc LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005ced0 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x80)
        -- 0x0005ced4 LW
        S.R21 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005ced8 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d700 else S.pc = 0x5cedc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cecc] = 4

EsoDoom.AotBlocks[0x5cedc] = function(S)
        -- 0x0005cedc BNE
        if S.R21 ~= S.R0 then S.pc = 0x5cee4 else S.pc = 0x5cee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cedc] = 1

EsoDoom.AotBlocks[0x5cee0] = function(S)
        -- 0x0005cee0 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5cee0] = 1

EsoDoom.AotBlocks[0x5cee4] = function(S)
        -- 0x0005cee4 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cee8 JAL
        S.R1 = 0x5ceec
        S.pc = 0x4bcc8
        return
end
EsoDoom.AotBlockInsnCounts[0x5cee4] = 2

EsoDoom.AotBlocks[0x5ceec] = function(S)
        -- 0x0005ceec ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cef0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5cef8 else S.pc = 0x5cef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ceec] = 2

EsoDoom.AotBlocks[0x5cef4] = function(S)
        -- 0x0005cef4 JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5cef4] = 1

EsoDoom.AotBlocks[0x5cef8] = function(S)
        -- 0x0005cef8 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cefc LHU
        do local a = S.R15 + (6); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R9 = h end
        -- 0x0005cf00 LHU
        do local a = S.R15 + (4); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R14 = h end
        -- 0x0005cf04 SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0005cf08 BGEU
        if S.R9 >= S.R14 then S.pc = 0x5d2dc else S.pc = 0x5cf0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cef8] = 5

EsoDoom.AotBlocks[0x5cf0c] = function(S)
        -- 0x0005cf0c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cf10 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cf14 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cf18 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005cf1c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cf20 SH
        do local a = S.R15 + (6)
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
        -- 0x0005cf24 SW
        S.mem[(S.R10 + (0))] = S.R21
        -- 0x0005cf28 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005cf2c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cf30 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cf34 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf38 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cf3c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf40 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cf44 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d384 else S.pc = 0x5cf48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf0c] = 15

EsoDoom.AotBlocks[0x5cf10] = function(S)
        -- 0x0005cf10 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cf14 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cf18 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005cf1c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cf20 SH
        do local a = S.R15 + (6)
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
        -- 0x0005cf24 SW
        S.mem[(S.R10 + (0))] = S.R21
        -- 0x0005cf28 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005cf2c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cf30 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cf34 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf38 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cf3c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf40 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cf44 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d384 else S.pc = 0x5cf48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf10] = 14

EsoDoom.AotBlocks[0x5cf30] = function(S)
        -- 0x0005cf30 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cf34 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf38 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cf3c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf40 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cf44 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d384 else S.pc = 0x5cf48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf30] = 6

EsoDoom.AotBlocks[0x5cf48] = function(S)
        -- 0x0005cf48 SW
        S.mem[(S.R8 + (-764))] = S.R23
        -- 0x0005cf4c ADDI
        S.R9 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005cf50 ADDI
        S.R23 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005cf54 LW
        S.R13 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005cf58 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cf5c SW
        S.mem[(S.R24 + (0))] = S.R12
        -- 0x0005cf60 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005cf64 SW
        S.mem[(S.R24 + (4))] = S.R13
        -- 0x0005cf68 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf6c ADDI
        S.R20 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0005cf70 SUB
        S.R21 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x0005cf74 SB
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
        -- 0x0005cf78 BLTU
        if S.R21 < S.R15 then S.pc = 0x5cfac else S.pc = 0x5cf7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf48] = 13

EsoDoom.AotBlocks[0x5cf54] = function(S)
        -- 0x0005cf54 LW
        S.R13 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005cf58 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cf5c SW
        S.mem[(S.R24 + (0))] = S.R12
        -- 0x0005cf60 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005cf64 SW
        S.mem[(S.R24 + (4))] = S.R13
        -- 0x0005cf68 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf6c ADDI
        S.R20 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0005cf70 SUB
        S.R21 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x0005cf74 SB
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
        -- 0x0005cf78 BLTU
        if S.R21 < S.R15 then S.pc = 0x5cfac else S.pc = 0x5cf7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf54] = 10

EsoDoom.AotBlocks[0x5cf7c] = function(S)
        -- 0x0005cf7c BEQ
        if S.R25 == S.R0 then S.pc = 0x5cfac else S.pc = 0x5cf80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf7c] = 1

EsoDoom.AotBlocks[0x5cf80] = function(S)
        -- 0x0005cf80 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005cf84 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005cf88 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cf8c SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005cf90 JAL
        S.R1 = 0x5cf94
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf80] = 5

EsoDoom.AotBlocks[0x5cf94] = function(S)
        -- 0x0005cf94 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cf98 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5cfa0 else S.pc = 0x5cf9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf94] = 2

EsoDoom.AotBlocks[0x5cf9c] = function(S)
        -- 0x0005cf9c JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf9c] = 1

EsoDoom.AotBlocks[0x5cfa0] = function(S)
        -- 0x0005cfa0 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005cfa4 ADD
        S.R20 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0005cfa8 SW
        S.mem[(S.R23 + (0))] = S.R10
        -- 0x0005cfac ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005cfb0 BEQ
        if S.R22 == S.R0 then S.pc = 0x5d180 else S.pc = 0x5cfb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfa0] = 5

EsoDoom.AotBlocks[0x5cfac] = function(S)
        -- 0x0005cfac ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005cfb0 BEQ
        if S.R22 == S.R0 then S.pc = 0x5d180 else S.pc = 0x5cfb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfac] = 2

EsoDoom.AotBlocks[0x5cfb4] = function(S)
        -- 0x0005cfb4 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005cfb8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5d168 else S.pc = 0x5cfbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfb4] = 2

EsoDoom.AotBlocks[0x5cfbc] = function(S)
        -- 0x0005cfbc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cfc0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cfc4 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cfc8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cfcc ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cfd0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d180 else S.pc = 0x5cfd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfbc] = 6

EsoDoom.AotBlocks[0x5cfd4] = function(S)
        -- 0x0005cfd4 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005cfd8 JAL
        S.pc = 0x5cf54
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfd4] = 2

EsoDoom.AotBlocks[0x5d128] = function(S)
        -- 0x0005d128 LW
        S.R11 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005d12c LW
        S.R19 = S.mem[(S.R8 + (-800))] or 0
        -- 0x0005d130 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d134 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d138 JAL
        S.R1 = 0x5d13c
        S.pc = 0x5e15c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d128] = 5

EsoDoom.AotBlocks[0x5d13c] = function(S)
        -- 0x0005d13c ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffd7f)
        -- 0x0005d140 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d144 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005d148 SW
        S.mem[(S.R8 + (-784))] = S.R21
        -- 0x0005d14c AUIPC
        S.R16 = 0x47d14c
        -- 0x0005d150 ADDI
        S.R16 = BitAnd((S.R16 + (-936)), 0xFFFFFFFF)
        -- 0x0005d154 JAL
        S.pc = 0x5c764
        return
end
EsoDoom.AotBlockInsnCounts[0x5d13c] = 7

EsoDoom.AotBlocks[0x5d168] = function(S)
        -- 0x0005d168 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d16c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d170 SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005d174 JAL
        S.R1 = 0x5d178
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5d168] = 4

EsoDoom.AotBlocks[0x5d178] = function(S)
        -- 0x0005d178 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005d17c BEQ
        if S.R10 == S.R0 then S.pc = 0x5cfbc else S.pc = 0x5d180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d178] = 2

EsoDoom.AotBlocks[0x5d180] = function(S)
        -- 0x0005d180 ADDI
        S.R21 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d184 LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d188 SUB
        S.R11 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x0005d18c ADD
        S.R26 = BitAnd((S.R26 + S.R11), 0xFFFFFFFF)
        -- 0x0005d190 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d194 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005d198 LW
        S.R14 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005d19c SB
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
        -- 0x0005d1a0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005d1a4 SW
        S.mem[(S.R8 + (-752))] = S.R14
        -- 0x0005d1a8 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5c948 else S.pc = 0x5d1ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d180] = 11

EsoDoom.AotBlocks[0x5d198] = function(S)
        -- 0x0005d198 LW
        S.R14 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005d19c SB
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
        -- 0x0005d1a0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005d1a4 SW
        S.mem[(S.R8 + (-752))] = S.R14
        -- 0x0005d1a8 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5c948 else S.pc = 0x5d1ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d198] = 5

EsoDoom.AotBlocks[0x5d1ac] = function(S)
        -- 0x0005d1ac BEQ
        if S.R25 == S.R0 then S.pc = 0x5c948 else S.pc = 0x5d1b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1ac] = 1

EsoDoom.AotBlocks[0x5d1b0] = function(S)
        -- 0x0005d1b0 LW
        S.R10 = S.mem[(S.R21 + (0))] or 0
        -- 0x0005d1b4 JAL
        S.R1 = 0x5d1b8
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1b0] = 2

EsoDoom.AotBlocks[0x5d1b8] = function(S)
        -- 0x0005d1b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c948 else S.pc = 0x5d1bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1b8] = 1

EsoDoom.AotBlocks[0x5d1bc] = function(S)
        -- 0x0005d1bc SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0005d1c0 JAL
        S.pc = 0x5c948
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1bc] = 2

EsoDoom.AotBlocks[0x5d224] = function(S)
        -- 0x0005d224 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x2)
        -- 0x0005d228 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d604 else S.pc = 0x5d22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d224] = 2

EsoDoom.AotBlocks[0x5d22c] = function(S)
        -- 0x0005d22c ADDI
        S.R10 = BitAnd((S.R8 + (-736)), 0xFFFFFFFF)
        -- 0x0005d230 JAL
        S.R1 = 0x5d234
        S.pc = 0x627d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d22c] = 2

EsoDoom.AotBlocks[0x5d234] = function(S)
        -- 0x0005d234 LW
        S.R11 = S.mem[(S.R8 + (-736))] or 0
        -- 0x0005d238 LW
        S.R12 = S.mem[(S.R8 + (-732))] or 0
        -- 0x0005d23c LW
        S.R13 = S.mem[(S.R8 + (-728))] or 0
        -- 0x0005d240 LW
        S.R14 = S.mem[(S.R8 + (-724))] or 0
        -- 0x0005d244 SW
        S.mem[(S.R18 + (0))] = S.R11
        -- 0x0005d248 SW
        S.mem[(S.R18 + (4))] = S.R12
        -- 0x0005d24c SW
        S.mem[(S.R18 + (8))] = S.R13
        -- 0x0005d250 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x0005d254 JAL
        S.pc = 0x5c948
        return
end
EsoDoom.AotBlockInsnCounts[0x5d234] = 9

EsoDoom.AotBlocks[0x5d258] = function(S)
        -- 0x0005d258 ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005d25c JAL
        S.pc = 0x5bb68
        return
end
EsoDoom.AotBlockInsnCounts[0x5d258] = 2

EsoDoom.AotBlocks[0x5d2a8] = function(S)
        -- 0x0005d2a8 LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d2ac LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d2b0 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d2b4 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d2b8 JAL
        S.R1 = 0x5d2bc
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2a8] = 5

EsoDoom.AotBlocks[0x5d2bc] = function(S)
        -- 0x0005d2bc JAL
        S.pc = 0x5cb5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2bc] = 1

EsoDoom.AotBlocks[0x5d2c0] = function(S)
        -- 0x0005d2c0 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d2c4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d2c8 ADDI
        S.R26 = BitAnd((S.R26 + (-2)), 0xFFFFFFFF)
        -- 0x0005d2cc JAL
        S.R1 = 0x5d2d0
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2c0] = 4

EsoDoom.AotBlocks[0x5d2d0] = function(S)
        -- 0x0005d2d0 LBU
        do local a = S.R25 + (-2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d2d4 ADDI
        S.R25 = BitAnd((S.R25 + (-2)), 0xFFFFFFFF)
        -- 0x0005d2d8 JAL
        S.pc = 0x5c8f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2d0] = 3

EsoDoom.AotBlocks[0x5d2dc] = function(S)
        -- 0x0005d2dc LUI
        S.R13 = 0x10000
        -- 0x0005d2e0 ADDI
        S.R13 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005d2e4 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5d2ec else S.pc = 0x5d2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2dc] = 3

EsoDoom.AotBlocks[0x5d2e8] = function(S)
        -- 0x0005d2e8 JAL
        S.pc = 0x5bb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2e8] = 1

EsoDoom.AotBlocks[0x5d2ec] = function(S)
        -- 0x0005d2ec LW
        S.R25 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d2f0 ADDI
        S.R20 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0005d2f4 SLLI
        S.R11 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0005d2f8 LW
        S.R10 = S.mem[(S.R25 + (0))] or 0
        -- 0x0005d2fc JAL
        S.R1 = 0x5d300
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2ec] = 5

EsoDoom.AotBlocks[0x5d300] = function(S)
        -- 0x0005d300 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d308 else S.pc = 0x5d304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d300] = 1

EsoDoom.AotBlocks[0x5d304] = function(S)
        -- 0x0005d304 JAL
        S.pc = 0x5bb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d304] = 1

EsoDoom.AotBlocks[0x5d308] = function(S)
        -- 0x0005d308 SW
        S.mem[(S.R25 + (0))] = S.R10
        -- 0x0005d30c SH
        do local a = S.R25 + (4)
          local v = S.R20; local m = a % 4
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
        -- 0x0005d310 JAL
        S.pc = 0x5cf10
        return
end
EsoDoom.AotBlockInsnCounts[0x5d308] = 3

EsoDoom.AotBlocks[0x5d384] = function(S)
        -- 0x0005d384 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005d388 JAL
        S.pc = 0x5d198
        return
end
EsoDoom.AotBlockInsnCounts[0x5d384] = 2

EsoDoom.AotBlocks[0x5d3e4] = function(S)
        -- 0x0005d3e4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d3e8 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d3ec ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d3f0 ADDI
        S.R21 = BitAnd((S.R8 + (-716)), 0xFFFFFFFF)
        -- 0x0005d3f4 JAL
        S.pc = 0x5cd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5d3e4] = 5

EsoDoom.AotBlocks[0x5d458] = function(S)
        -- 0x0005d458 JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5d458] = 1

EsoDoom.AotBlocks[0x5d4a0] = function(S)
        -- 0x0005d4a0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005d4a4 BGEU
        if S.R14 >= S.R19 then S.pc = 0x5da24 else S.pc = 0x5d4a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4a0] = 2

EsoDoom.AotBlocks[0x5d4a8] = function(S)
        -- 0x0005d4a8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005d4ac BEQ
        if S.R19 == S.R14 then S.pc = 0x5c7c0 else S.pc = 0x5d4b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4a8] = 2

EsoDoom.AotBlocks[0x5d4b0] = function(S)
        -- 0x0005d4b0 ADDI
        S.R13 = BitAnd((S.R19 + (-4)), 0xFFFFFFFF)
        -- 0x0005d4b4 ANDI
        S.R20 = EsoDoom.BitAnd(S.R13, 0xff)
        -- 0x0005d4b8 LW
        S.R21 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d4bc XORI
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005d4c0 ADD
        S.R18 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0005d4c4 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d4c8 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d4cc LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d4d0 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d4d4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d4d8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d4dc JAL
        S.R1 = 0x5d4e0
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4b0] = 12

EsoDoom.AotBlocks[0x5d4cc] = function(S)
        -- 0x0005d4cc LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d4d0 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d4d4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d4d8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d4dc JAL
        S.R1 = 0x5d4e0
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4cc] = 5

EsoDoom.AotBlocks[0x5d4e0] = function(S)
        -- 0x0005d4e0 BNE
        if S.R19 ~= S.R18 then S.pc = 0x5d4cc else S.pc = 0x5d4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4e0] = 1

EsoDoom.AotBlocks[0x5d4e4] = function(S)
        -- 0x0005d4e4 ADDI
        S.R16 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0005d4e8 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005d4ec ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005d4f0 SUB
        S.R26 = BitAnd((S.R16 - S.R20), 0xFFFFFFFF)
        -- 0x0005d4f4 SUB
        S.R25 = BitAnd((S.R25 - S.R20), 0xFFFFFFFF)
        -- 0x0005d4f8 JAL
        S.pc = 0x5c8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4e4] = 6

EsoDoom.AotBlocks[0x5d4fc] = function(S)
        -- 0x0005d4fc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005d500 BGEU
        if S.R14 >= S.R19 then S.pc = 0x5da24 else S.pc = 0x5d504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4fc] = 2

EsoDoom.AotBlocks[0x5d504] = function(S)
        -- 0x0005d504 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005d508 BNE
        if S.R19 ~= S.R14 then S.pc = 0x5d4b0 else S.pc = 0x5d50c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d504] = 2

EsoDoom.AotBlocks[0x5d50c] = function(S)
        -- 0x0005d50c JAL
        S.pc = 0x5c8cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5d50c] = 1

EsoDoom.AotBlocks[0x5d510] = function(S)
        -- 0x0005d510 LUI
        S.R13 = 0x10000
        -- 0x0005d514 ADDI
        S.R13 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005d518 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5d520 else S.pc = 0x5d51c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d510] = 3

EsoDoom.AotBlocks[0x5d51c] = function(S)
        -- 0x0005d51c JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5d51c] = 1

EsoDoom.AotBlocks[0x5d520] = function(S)
        -- 0x0005d520 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d524 ADDI
        S.R19 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0005d528 SLLI
        S.R11 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0005d52c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005d530 JAL
        S.R1 = 0x5d534
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5d520] = 5

EsoDoom.AotBlocks[0x5d534] = function(S)
        -- 0x0005d534 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d53c else S.pc = 0x5d538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d534] = 1

EsoDoom.AotBlocks[0x5d538] = function(S)
        -- 0x0005d538 JAL
        S.pc = 0x5bb70
        return
end
EsoDoom.AotBlockInsnCounts[0x5d538] = 1

EsoDoom.AotBlocks[0x5d53c] = function(S)
        -- 0x0005d53c LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d540 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005d544 SH
        do local a = S.R15 + (4)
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
        -- 0x0005d548 JAL
        S.pc = 0x5cce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d53c] = 4

EsoDoom.AotBlocks[0x5d604] = function(S)
        -- 0x0005d604 OP_FP
        S.fpu.op_fp(14, 2, 10, 10, 81)
        -- 0x0005d608 BEQ
        if S.R14 == S.R0 then S.pc = 0x5d6e4 else S.pc = 0x5d60c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d604] = 2

EsoDoom.AotBlocks[0x5d60c] = function(S)
        -- 0x0005d60c OP_FP
        S.fpu.op_fp(15, 7, 10, 1, 32)
        -- 0x0005d610 FSW
        S.fpu.fsw(15, S.R18 + (0))
        -- 0x0005d614 JAL
        S.pc = 0x5c948
        return
end
EsoDoom.AotBlockInsnCounts[0x5d60c] = 3

EsoDoom.AotBlocks[0x5d618] = function(S)
        -- 0x0005d618 SW
        S.mem[(S.R21 + (0))] = S.R0
        -- 0x0005d61c JAL
        S.R1 = 0x5d620
        S.pc = 0x5ef48
        return
end
EsoDoom.AotBlockInsnCounts[0x5d618] = 2

EsoDoom.AotBlocks[0x5d620] = function(S)
        -- 0x0005d620 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d964 else S.pc = 0x5d624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d620] = 1

EsoDoom.AotBlocks[0x5d624] = function(S)
        -- 0x0005d624 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x0005d628 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005d62c JAL
        S.pc = 0x5ce1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d624] = 3

EsoDoom.AotBlocks[0x5d6a0] = function(S)
        -- 0x0005d6a0 LW
        S.R10 = S.mem[(S.R20 + (0))] or 0
        -- 0x0005d6a4 ADDI
        S.R11 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0005d6a8 JAL
        S.R1 = 0x5d6ac
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6a0] = 3

EsoDoom.AotBlocks[0x5d6ac] = function(S)
        -- 0x0005d6ac BEQ
        if S.R10 == S.R0 then S.pc = 0x5cd34 else S.pc = 0x5d6b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6ac] = 1

EsoDoom.AotBlocks[0x5d6b0] = function(S)
        -- 0x0005d6b0 SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x0005d6b4 JAL
        S.pc = 0x5cd34
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6b0] = 2

EsoDoom.AotBlocks[0x5d6c8] = function(S)
        -- 0x0005d6c8 LW
        S.R9 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005d6cc LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005d6d0 JAL
        S.R1 = 0x5d6d4
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6c8] = 3

EsoDoom.AotBlocks[0x5d6d4] = function(S)
        -- 0x0005d6d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d6dc else S.pc = 0x5d6d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6d4] = 1

EsoDoom.AotBlocks[0x5d6d8] = function(S)
        -- 0x0005d6d8 JAL
        S.pc = 0x5c12c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6d8] = 1

EsoDoom.AotBlocks[0x5d6dc] = function(S)
        -- 0x0005d6dc SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0005d6e0 JAL
        S.pc = 0x5c12c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6dc] = 2

EsoDoom.AotBlocks[0x5d6e4] = function(S)
        -- 0x0005d6e4 AUIPC
        S.R10 = 0x656e4
        -- 0x0005d6e8 ADDI
        S.R10 = BitAnd((S.R10 + (1048)), 0xFFFFFFFF)
        -- 0x0005d6ec JAL
        S.R1 = 0x5d6f0
        S.pc = 0x54cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6e4] = 3

EsoDoom.AotBlocks[0x5d6f0] = function(S)
        -- 0x0005d6f0 FSW
        S.fpu.fsw(10, S.R18 + (0))
        -- 0x0005d6f4 JAL
        S.pc = 0x5c948
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6f0] = 2

EsoDoom.AotBlocks[0x5d6f8] = function(S)
        -- 0x0005d6f8 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d6fc JAL
        S.pc = 0x5ce5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6f8] = 2

EsoDoom.AotBlocks[0x5d700] = function(S)
        -- 0x0005d700 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d704 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d708 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d70c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d710 JAL
        S.pc = 0x5cf30
        return
end
EsoDoom.AotBlockInsnCounts[0x5d700] = 5

EsoDoom.AotBlocks[0x5d730] = function(S)
        -- 0x0005d730 LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005d734 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d738 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d73c ADDI
        S.R11 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005d740 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005d744 JAL
        S.R1 = 0x5d748
        S.pc = 0x4e530
        return
end
EsoDoom.AotBlockInsnCounts[0x5d730] = 6

EsoDoom.AotBlocks[0x5d748] = function(S)
        -- 0x0005d748 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005d74c SUB
        S.R12 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005d750 JAL
        S.pc = 0x5c7ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5d748] = 3

EsoDoom.AotBlocks[0x5d754] = function(S)
        -- 0x0005d754 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d758 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d75c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d760 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d764 JAL
        S.pc = 0x5cd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5d754] = 5

EsoDoom.AotBlocks[0x5d820] = function(S)
        -- 0x0005d820 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005d824 LW
        S.R18 = S.mem[(S.R8 + (-780))] or 0
        -- 0x0005d828 ADDI
        S.R9 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d82c ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d830 BNE
        if S.R23 ~= S.R0 then S.pc = 0x5d838 else S.pc = 0x5d834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d820] = 5

EsoDoom.AotBlocks[0x5d834] = function(S)
        -- 0x0005d834 JAL
        S.pc = 0x5c3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d834] = 1

EsoDoom.AotBlocks[0x5d838] = function(S)
        -- 0x0005d838 LW
        S.R20 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d83c ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d840 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d844 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d848 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d84c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d850 JAL
        S.R1 = 0x5d854
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d838] = 7

EsoDoom.AotBlocks[0x5d83c] = function(S)
        -- 0x0005d83c ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d840 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d844 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d848 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d84c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d850 JAL
        S.R1 = 0x5d854
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d83c] = 6

EsoDoom.AotBlocks[0x5d854] = function(S)
        -- 0x0005d854 BNE
        if S.R9 ~= S.R0 then S.pc = 0x5d83c else S.pc = 0x5d858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d854] = 1

EsoDoom.AotBlocks[0x5d858] = function(S)
        -- 0x0005d858 JAL
        S.pc = 0x5c3a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d858] = 1

EsoDoom.AotBlocks[0x5d874] = function(S)
        -- 0x0005d874 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005d878 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d87c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005d880 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d884 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005d888 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5cbcc else S.pc = 0x5d88c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d874] = 6

EsoDoom.AotBlocks[0x5d88c] = function(S)
        -- 0x0005d88c LW
        S.R19 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d890 JAL
        S.pc = 0x5d8a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d88c] = 2

EsoDoom.AotBlocks[0x5d894] = function(S)
        -- 0x0005d894 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d898 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0005d89c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d8a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005d8a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d8e0 else S.pc = 0x5d8a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d894] = 5

EsoDoom.AotBlocks[0x5d8a8] = function(S)
        -- 0x0005d8a8 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005d8ac ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005d8b0 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005d8b4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005d8b8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005d8bc SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005d8c0 BEQ
        if S.R9 == S.R22 then S.pc = 0x5d8e0 else S.pc = 0x5d8c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8a8] = 7

EsoDoom.AotBlocks[0x5d8c4] = function(S)
        -- 0x0005d8c4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5d894 else S.pc = 0x5d8c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8c4] = 1

EsoDoom.AotBlocks[0x5d8c8] = function(S)
        -- 0x0005d8c8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d8cc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005d8d0 JAL
        S.R1 = 0x5d8d4
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8c8] = 3

EsoDoom.AotBlocks[0x5d8d4] = function(S)
        -- 0x0005d8d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d8e0 else S.pc = 0x5d8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8d4] = 1

EsoDoom.AotBlocks[0x5d8d8] = function(S)
        -- 0x0005d8d8 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005d8dc JAL
        S.pc = 0x5d894
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8d8] = 2

EsoDoom.AotBlocks[0x5d8e0] = function(S)
        -- 0x0005d8e0 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x0005d8e4 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d8e8 JAL
        S.pc = 0x5bac4
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8e0] = 3

EsoDoom.AotBlocks[0x5d918] = function(S)
        -- 0x0005d918 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d91c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005d920 JAL
        S.R1 = 0x5d924
        S.pc = 0x5f444
        return
end
EsoDoom.AotBlockInsnCounts[0x5d918] = 3

EsoDoom.AotBlocks[0x5d924] = function(S)
        -- 0x0005d924 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ce64 else S.pc = 0x5d928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d924] = 1

EsoDoom.AotBlocks[0x5d928] = function(S)
        -- 0x0005d928 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005d92c ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d930 ADDI
        S.R27 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d934 LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d938 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d93c ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005d940 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d948 else S.pc = 0x5d944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d928] = 7

EsoDoom.AotBlocks[0x5d944] = function(S)
        -- 0x0005d944 JAL
        S.pc = 0x5bb68
        return
end
EsoDoom.AotBlockInsnCounts[0x5d944] = 1

EsoDoom.AotBlocks[0x5d948] = function(S)
        -- 0x0005d948 JAL
        S.pc = 0x5cd18
        return
end
EsoDoom.AotBlockInsnCounts[0x5d948] = 1

EsoDoom.AotBlocks[0x5d958] = function(S)
        -- 0x0005d958 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005d95c SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005d960 JAL
        S.pc = 0x5bbc8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d958] = 3

EsoDoom.AotBlocks[0x5d964] = function(S)
        -- 0x0005d964 ADDI
        S.R22 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d968 LW
        S.R9 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005d96c LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d970 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d974 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005d978 ADDI
        S.R27 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d97c ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d980 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d984 ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d988 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d98c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d990 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d994 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d998 JAL
        S.R1 = 0x5d99c
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d964] = 14

EsoDoom.AotBlocks[0x5d984] = function(S)
        -- 0x0005d984 ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d988 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d98c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d990 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d994 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d998 JAL
        S.R1 = 0x5d99c
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d984] = 6

EsoDoom.AotBlocks[0x5d99c] = function(S)
        -- 0x0005d99c BNE
        if S.R9 ~= S.R0 then S.pc = 0x5d984 else S.pc = 0x5d9a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d99c] = 1

EsoDoom.AotBlocks[0x5d9a0] = function(S)
        -- 0x0005d9a0 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005d9a4 SW
        S.mem[(S.R8 + (-740))] = S.R18
        -- 0x0005d9a8 JAL
        S.pc = 0x5cd18
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9a0] = 3

EsoDoom.AotBlocks[0x5d9ac] = function(S)
        -- 0x0005d9ac LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d9b0 BLTU
        if S.R26 < S.R25 then S.pc = 0x5d9b8 else S.pc = 0x5d9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9ac] = 2

EsoDoom.AotBlocks[0x5d9b4] = function(S)
        -- 0x0005d9b4 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9b4] = 1

EsoDoom.AotBlocks[0x5d9b8] = function(S)
        -- 0x0005d9b8 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d9bc ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d9c0 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d9c4 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d9c8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9cc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d9d0 JAL
        S.R1 = 0x5d9d4
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9b8] = 7

EsoDoom.AotBlocks[0x5d9c0] = function(S)
        -- 0x0005d9c0 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d9c4 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d9c8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9cc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d9d0 JAL
        S.R1 = 0x5d9d4
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9c0] = 5

EsoDoom.AotBlocks[0x5d9d4] = function(S)
        -- 0x0005d9d4 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5d9c0 else S.pc = 0x5d9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9d4] = 1

EsoDoom.AotBlocks[0x5d9d8] = function(S)
        -- 0x0005d9d8 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9d8] = 1

EsoDoom.AotBlocks[0x5d9f0] = function(S)
        -- 0x0005d9f0 LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d9f4 BLTU
        if S.R26 < S.R25 then S.pc = 0x5d9fc else S.pc = 0x5d9f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9f0] = 2

EsoDoom.AotBlocks[0x5d9f8] = function(S)
        -- 0x0005d9f8 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9f8] = 1

EsoDoom.AotBlocks[0x5d9fc] = function(S)
        -- 0x0005d9fc ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005da00 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005da04 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005da08 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005da0c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005da10 JAL
        S.R1 = 0x5da14
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9fc] = 6

EsoDoom.AotBlocks[0x5da00] = function(S)
        -- 0x0005da00 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005da04 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005da08 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005da0c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005da10 JAL
        S.R1 = 0x5da14
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5da00] = 5

EsoDoom.AotBlocks[0x5da14] = function(S)
        -- 0x0005da14 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5da00 else S.pc = 0x5da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da14] = 1

EsoDoom.AotBlocks[0x5da18] = function(S)
        -- 0x0005da18 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da18] = 1

EsoDoom.AotBlocks[0x5da1c] = function(S)
        -- 0x0005da1c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005da20 JAL
        S.pc = 0x5bb68
        return
end
EsoDoom.AotBlockInsnCounts[0x5da1c] = 2

EsoDoom.AotBlocks[0x5da24] = function(S)
        -- 0x0005da24 LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005da28 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005da2c BLTU
        if S.R26 < S.R25 then S.pc = 0x5da34 else S.pc = 0x5da30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da24] = 3

EsoDoom.AotBlocks[0x5da30] = function(S)
        -- 0x0005da30 JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da30] = 1

EsoDoom.AotBlocks[0x5da34] = function(S)
        -- 0x0005da34 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005da38 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005da3c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005da40 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005da44 JAL
        S.R1 = 0x5da48
        S.pc = 0x5f328
        return
end
EsoDoom.AotBlockInsnCounts[0x5da34] = 5

EsoDoom.AotBlocks[0x5da48] = function(S)
        -- 0x0005da48 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5da34 else S.pc = 0x5da4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da48] = 1

EsoDoom.AotBlocks[0x5da4c] = function(S)
        -- 0x0005da4c JAL
        S.pc = 0x5bc5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da4c] = 1

EsoDoom.AotBlocks[0x5da80] = function(S)
        -- 0x0005da80 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005da84 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005da88 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005da8c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005da90 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005da94 BEQ
        if S.R14 == S.R0 then S.pc = 0x5db28 else S.pc = 0x5da98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da80] = 6

EsoDoom.AotBlocks[0x5da98] = function(S)
        -- 0x0005da98 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005da9c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0005daa0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0005daa4 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0005daa8 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005daac SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0005dab0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dab4 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dab8 ADDI
        S.R21 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005dabc JAL
        S.pc = 0x5dac8
        return
end
EsoDoom.AotBlockInsnCounts[0x5da98] = 10

EsoDoom.AotBlocks[0x5dac0] = function(S)
        -- 0x0005dac0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005dac4 BEQ
        if S.R13 == S.R0 then S.pc = 0x5db14 else S.pc = 0x5dac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dac0] = 2

EsoDoom.AotBlocks[0x5dac8] = function(S)
        -- 0x0005dac8 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005dacc ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005dad0 ADDI
        S.R12 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005dad4 SW
        S.mem[(S.R9 + (4))] = S.R12
        -- 0x0005dad8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5db14 else S.pc = 0x5dadc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dac8] = 5

EsoDoom.AotBlocks[0x5dadc] = function(S)
        -- 0x0005dadc LW
        S.R18 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005dae0 BEQ
        if S.R18 == S.R0 then S.pc = 0x5dac0 else S.pc = 0x5dae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dadc] = 2

EsoDoom.AotBlocks[0x5dae4] = function(S)
        -- 0x0005dae4 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005dae8 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005daec ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005daf0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005daf4 JAL
        S.R1 = 0x5daf8
        S.pc = 0x60f8c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dae4] = 5

EsoDoom.AotBlocks[0x5daf8] = function(S)
        -- 0x0005daf8 BEQ
        if S.R10 == S.R21 then S.pc = 0x5db44 else S.pc = 0x5dafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5daf8] = 1

EsoDoom.AotBlocks[0x5dafc] = function(S)
        -- 0x0005dafc LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0005db00 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005db04 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x0005db08 SW
        S.mem[(S.R9 + (8))] = S.R14
        -- 0x0005db0c ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005db10 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dac8 else S.pc = 0x5db14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dafc] = 6

EsoDoom.AotBlocks[0x5db14] = function(S)
        -- 0x0005db14 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005db18 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005db1c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005db20 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005db24 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005db28 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005db2c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005db30 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005db34 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db38 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005db3c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005db40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db14] = 12

EsoDoom.AotBlocks[0x5db28] = function(S)
        -- 0x0005db28 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005db2c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005db30 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005db34 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db38 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005db3c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005db40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db28] = 7

EsoDoom.AotBlocks[0x5db44] = function(S)
        -- 0x0005db44 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005db48 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005db4c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005db50 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005db54 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005db58 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005db5c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005db60 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005db64 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005db68 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005db6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db44] = 11

EsoDoom.AotBlocks[0x5db70] = function(S)
        -- 0x0005db70 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005db74 ADDI
        S.R14 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0005db78 BEQ
        if S.R15 == S.R14 then S.pc = 0x5dbfc else S.pc = 0x5db7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db70] = 3

EsoDoom.AotBlocks[0x5db7c] = function(S)
        -- 0x0005db7c ADDI
        S.R14 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x0005db80 BEQ
        if S.R15 == S.R14 then S.pc = 0x5db9c else S.pc = 0x5db84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db7c] = 2

EsoDoom.AotBlocks[0x5db84] = function(S)
        -- 0x0005db84 ADDI
        S.R14 = BitAnd((S.R0 + (97)), 0xFFFFFFFF)
        -- 0x0005db88 BEQ
        if S.R15 == S.R14 then S.pc = 0x5dc0c else S.pc = 0x5db8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db84] = 2

EsoDoom.AotBlocks[0x5db8c] = function(S)
        -- 0x0005db8c ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0005db90 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0005db94 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db8c] = 4

EsoDoom.AotBlocks[0x5db9c] = function(S)
        -- 0x0005db9c ADDI
        S.R6 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x0005dba0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dba4 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005dba8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dbdc else S.pc = 0x5dbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db9c] = 6

EsoDoom.AotBlocks[0x5dba8] = function(S)
        -- 0x0005dba8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dbdc else S.pc = 0x5dbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dba8] = 3

EsoDoom.AotBlocks[0x5dbb4] = function(S)
        -- 0x0005dbb4 LUI
        S.R17 = 0x1000
        -- 0x0005dbb8 ADDI
        S.R17 = BitAnd((S.R17 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dbbc ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005dbc0 ADDI
        S.R16 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x0005dbc4 BEQ
        if S.R15 == S.R13 then S.pc = 0x5dbe8 else S.pc = 0x5dbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbb4] = 5

EsoDoom.AotBlocks[0x5dbc4] = function(S)
        -- 0x0005dbc4 BEQ
        if S.R15 == S.R13 then S.pc = 0x5dbe8 else S.pc = 0x5dbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbc4] = 1

EsoDoom.AotBlocks[0x5dbc8] = function(S)
        -- 0x0005dbc8 BNE
        if S.R15 ~= S.R16 then S.pc = 0x5dbd0 else S.pc = 0x5dbcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbc8] = 1

EsoDoom.AotBlocks[0x5dbcc] = function(S)
        -- 0x0005dbcc OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0005dbd0 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbd4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbd8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dbc4 else S.pc = 0x5dbdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbcc] = 4

EsoDoom.AotBlocks[0x5dbd0] = function(S)
        -- 0x0005dbd0 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbd4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbd8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dbc4 else S.pc = 0x5dbdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbd0] = 3

EsoDoom.AotBlocks[0x5dbdc] = function(S)
        -- 0x0005dbdc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0005dbe0 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005dbe4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbdc] = 3

EsoDoom.AotBlocks[0x5dbe8] = function(S)
        -- 0x0005dbe8 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xffffffe3)
        -- 0x0005dbec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0005dbf0 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x10), 0xFFFFFFFF)
        -- 0x0005dbf4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x0005dbf8 JAL
        S.pc = 0x5dbd0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbe8] = 5

EsoDoom.AotBlocks[0x5dbfc] = function(S)
        -- 0x0005dbfc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dc00 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dc04 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005dc08 JAL
        S.pc = 0x5dba8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbfc] = 4

EsoDoom.AotBlocks[0x5dc0c] = function(S)
        -- 0x0005dc0c ADDI
        S.R6 = BitAnd((S.R0 + (520)), 0xFFFFFFFF)
        -- 0x0005dc10 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dc14 ADDI
        S.R10 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x0005dc18 JAL
        S.pc = 0x5dba8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc0c] = 4

EsoDoom.AotBlocks[0x5dc1c] = function(S)
        -- 0x0005dc1c LH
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
        -- 0x0005dc20 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x0005dc24 BEQ
        if S.R14 == S.R0 then S.pc = 0x5dc40 else S.pc = 0x5dc28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc1c] = 3

EsoDoom.AotBlocks[0x5dc28] = function(S)
        -- 0x0005dc28 ADDI
        S.R15 = BitAnd((S.R11 + (67)), 0xFFFFFFFF)
        -- 0x0005dc2c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dc30 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005dc34 SW
        S.mem[(S.R11 + (16))] = S.R15
        -- 0x0005dc38 SW
        S.mem[(S.R11 + (20))] = S.R14
        -- 0x0005dc3c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc28] = 6

EsoDoom.AotBlocks[0x5dc40] = function(S)
        -- 0x0005dc40 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dc44 LH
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
        -- 0x0005dc48 ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x0005dc4c SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005dc50 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005dc54 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dc58 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dcf4 else S.pc = 0x5dc5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc40] = 7

EsoDoom.AotBlocks[0x5dc5c] = function(S)
        -- 0x0005dc5c ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005dc60 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dc64 JAL
        S.R1 = 0x5dc68
        S.pc = 0x543b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc5c] = 3

EsoDoom.AotBlocks[0x5dc68] = function(S)
        -- 0x0005dc68 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dc6c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dcf0 else S.pc = 0x5dc70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc68] = 2

EsoDoom.AotBlocks[0x5dc70] = function(S)
        -- 0x0005dc70 ADDI
        S.R11 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005dc74 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dc78 SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x0005dc7c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dc80 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005dc84 JAL
        S.R1 = 0x5dc88
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc70] = 6

EsoDoom.AotBlocks[0x5dc88] = function(S)
        -- 0x0005dc88 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dc8c LH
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
        -- 0x0005dc90 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dd54 else S.pc = 0x5dc94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc88] = 3

EsoDoom.AotBlocks[0x5dc94] = function(S)
        -- 0x0005dc94 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005dc98 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005dc9c SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x0005dca0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0005dca4 SH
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
        -- 0x0005dca8 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005dcac SW
        S.mem[(S.R14 + (16))] = S.R10
        -- 0x0005dcb0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xf)
        -- 0x0005dcb4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005dcb8 BNE
        if S.R13 ~= S.R12 then S.pc = 0x5dd84 else S.pc = 0x5dcbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc94] = 10

EsoDoom.AotBlocks[0x5dcbc] = function(S)
        -- 0x0005dcbc LH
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
        -- 0x0005dcc0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dcc4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dcc8 JAL
        S.R1 = 0x5dccc
        S.pc = 0x5e26c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcbc] = 4

EsoDoom.AotBlocks[0x5dccc] = function(S)
        -- 0x0005dccc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dcd0 LH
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
        -- 0x0005dcd4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dd84 else S.pc = 0x5dcd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dccc] = 3

EsoDoom.AotBlocks[0x5dcd8] = function(S)
        -- 0x0005dcd8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x0005dcdc LUI
        S.R13 = 0x1000
        -- 0x0005dce0 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dce4 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0005dce8 ADDI
        S.R13 = BitAnd((S.R13 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dcec JAL
        S.pc = 0x5dd3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcd8] = 6

EsoDoom.AotBlocks[0x5dcf0] = function(S)
        -- 0x0005dcf0 LH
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
        -- 0x0005dcf4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x0005dcf8 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0005dcfc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0005dd00 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x3c0)
        -- 0x0005dd04 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x0005dd08 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dd0c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005dd10 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dd14 JAL
        S.R1 = 0x5dd18
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcf0] = 10

EsoDoom.AotBlocks[0x5dcf4] = function(S)
        -- 0x0005dcf4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x0005dcf8 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0005dcfc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0005dd00 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x3c0)
        -- 0x0005dd04 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x0005dd08 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dd0c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005dd10 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dd14 JAL
        S.R1 = 0x5dd18
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcf4] = 9

EsoDoom.AotBlocks[0x5dd18] = function(S)
        -- 0x0005dd18 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005dd1c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dd20 LH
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
        -- 0x0005dd24 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dd58 else S.pc = 0x5dd28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd18] = 4

EsoDoom.AotBlocks[0x5dd28] = function(S)
        -- 0x0005dd28 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005dd2c SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005dd30 SW
        S.mem[(S.R14 + (16))] = S.R10
        -- 0x0005dd34 SW
        S.mem[(S.R14 + (20))] = S.R11
        -- 0x0005dd38 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dd3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0005dd40 SH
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
        -- 0x0005dd44 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dd48 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dd4c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dd50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd28] = 11

EsoDoom.AotBlocks[0x5dd3c] = function(S)
        -- 0x0005dd3c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0005dd40 SH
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
        -- 0x0005dd44 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dd48 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dd4c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dd50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd3c] = 6

EsoDoom.AotBlocks[0x5dd44] = function(S)
        -- 0x0005dd44 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dd48 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dd4c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dd50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd44] = 4

EsoDoom.AotBlocks[0x5dd54] = function(S)
        -- 0x0005dd54 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dd58 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dd5c BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dd44 else S.pc = 0x5dd60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd54] = 3

EsoDoom.AotBlocks[0x5dd58] = function(S)
        -- 0x0005dd58 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dd5c BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dd44 else S.pc = 0x5dd60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd58] = 2

EsoDoom.AotBlocks[0x5dd60] = function(S)
        -- 0x0005dd60 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x0005dd64 ADDI
        S.R13 = BitAnd((S.R14 + (67)), 0xFFFFFFFF)
        -- 0x0005dd68 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x0005dd6c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dd70 SH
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
        -- 0x0005dd74 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005dd78 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0005dd7c SW
        S.mem[(S.R14 + (20))] = S.R12
        -- 0x0005dd80 JAL
        S.pc = 0x5dd44
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd60] = 9

EsoDoom.AotBlocks[0x5dd84] = function(S)
        -- 0x0005dd84 LUI
        S.R13 = 0x1000
        -- 0x0005dd88 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dd8c ADDI
        S.R13 = BitAnd((S.R13 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dd90 JAL
        S.pc = 0x5dd3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd84] = 4

EsoDoom.AotBlocks[0x5dd94] = function(S)
        -- 0x0005dd94 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005dd98 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005dd9c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dda0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ddac else S.pc = 0x5dda4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd94] = 4

EsoDoom.AotBlocks[0x5dda4] = function(S)
        -- 0x0005dda4 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005dda8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de80 else S.pc = 0x5ddac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dda4] = 2

EsoDoom.AotBlocks[0x5ddac] = function(S)
        -- 0x0005ddac LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005ddb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005ddb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5ddc4 else S.pc = 0x5ddb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddac] = 3

EsoDoom.AotBlocks[0x5ddb8] = function(S)
        -- 0x0005ddb8 LHU
        do local a = S.R12 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005ddbc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005ddc0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de3c else S.pc = 0x5ddc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddb8] = 3

EsoDoom.AotBlocks[0x5ddc4] = function(S)
        -- 0x0005ddc4 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005ddc8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005ddcc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005ddd0 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x0005ddd4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5dde8 else S.pc = 0x5ddd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddc4] = 5

EsoDoom.AotBlocks[0x5ddd8] = function(S)
        -- 0x0005ddd8 LW
        S.R10 = S.mem[(S.R12 + (24))] or 0
        -- 0x0005dddc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5de24 else S.pc = 0x5dde0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddd8] = 2

EsoDoom.AotBlocks[0x5dde0] = function(S)
        -- 0x0005dde0 ADDI
        S.R15 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005dde4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de24 else S.pc = 0x5dde8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dde0] = 2

EsoDoom.AotBlocks[0x5dde8] = function(S)
        -- 0x0005dde8 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005ddec ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005ddf0 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005ddf4 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0005ddf8 SB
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
        -- 0x0005ddfc LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005de00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005de04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5de14 else S.pc = 0x5de08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dde8] = 8

EsoDoom.AotBlocks[0x5ddfc] = function(S)
        -- 0x0005ddfc LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005de00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005de04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5de14 else S.pc = 0x5de08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddfc] = 3

EsoDoom.AotBlocks[0x5de08] = function(S)
        -- 0x0005de08 LHU
        do local a = S.R12 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005de0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005de10 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de60 else S.pc = 0x5de14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de08] = 3

EsoDoom.AotBlocks[0x5de14] = function(S)
        -- 0x0005de14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005de18 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de1c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005de20 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de14] = 4

EsoDoom.AotBlocks[0x5de24] = function(S)
        -- 0x0005de24 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005de28 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005de2c JAL
        S.R1 = 0x5de30
        S.pc = 0x5e008
        return
end
EsoDoom.AotBlockInsnCounts[0x5de24] = 3

EsoDoom.AotBlocks[0x5de30] = function(S)
        -- 0x0005de30 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de34 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005de38 JAL
        S.pc = 0x5ddfc
        return
end
EsoDoom.AotBlockInsnCounts[0x5de30] = 3

EsoDoom.AotBlocks[0x5de3c] = function(S)
        -- 0x0005de3c LW
        S.R10 = S.mem[(S.R12 + (88))] or 0
        -- 0x0005de40 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0005de44 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005de48 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005de4c JAL
        S.R1 = 0x5de50
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x5de3c] = 5

EsoDoom.AotBlocks[0x5de50] = function(S)
        -- 0x0005de50 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005de54 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005de58 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de5c JAL
        S.pc = 0x5ddc4
        return
end
EsoDoom.AotBlockInsnCounts[0x5de50] = 4

EsoDoom.AotBlocks[0x5de60] = function(S)
        -- 0x0005de60 LW
        S.R10 = S.mem[(S.R12 + (88))] or 0
        -- 0x0005de64 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x0005de68 JAL
        S.R1 = 0x5de6c
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x5de60] = 3

EsoDoom.AotBlocks[0x5de6c] = function(S)
        -- 0x0005de6c LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de70 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005de74 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de78 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005de7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de6c] = 5

EsoDoom.AotBlocks[0x5de80] = function(S)
        -- 0x0005de80 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005de84 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005de88 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0005de8c JAL
        S.R1 = 0x5de90
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x5de80] = 4

EsoDoom.AotBlocks[0x5de90] = function(S)
        -- 0x0005de90 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005de94 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005de98 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de9c JAL
        S.pc = 0x5ddac
        return
end
EsoDoom.AotBlockInsnCounts[0x5de90] = 4

EsoDoom.AotBlocks[0x5dea0] = function(S)
        -- 0x0005dea0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dea4 ADDI
        S.R15 = BitAnd((S.R0 + (94)), 0xFFFFFFFF)
        -- 0x0005dea8 BEQ
        if S.R12 == S.R15 then S.pc = 0x5df10 else S.pc = 0x5deac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dea0] = 3

EsoDoom.AotBlocks[0x5deac] = function(S)
        -- 0x0005deac ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005deb0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005deb4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005deb8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005debc ADDI
        S.R13 = BitAnd((S.R10 + (256)), 0xFFFFFFFF)
        -- 0x0005dec0 SB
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
        -- 0x0005dec4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dec8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5dec0 else S.pc = 0x5decc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5deac] = 8

EsoDoom.AotBlocks[0x5deb8] = function(S)
        -- 0x0005deb8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005debc ADDI
        S.R13 = BitAnd((S.R10 + (256)), 0xFFFFFFFF)
        -- 0x0005dec0 SB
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
        -- 0x0005dec4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dec8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5dec0 else S.pc = 0x5decc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5deb8] = 5

EsoDoom.AotBlocks[0x5dec0] = function(S)
        -- 0x0005dec0 SB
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
        -- 0x0005dec4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dec8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5dec0 else S.pc = 0x5decc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dec0] = 3

EsoDoom.AotBlocks[0x5decc] = function(S)
        -- 0x0005decc XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R16, 0x1), 0xFFFFFFFF)
        -- 0x0005ded0 ADDI
        S.R17 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005ded4 ADDI
        S.R6 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0005ded8 BEQ
        if S.R12 == S.R0 then S.pc = 0x5df04 else S.pc = 0x5dedc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5decc] = 4

EsoDoom.AotBlocks[0x5dedc] = function(S)
        -- 0x0005dedc ADD
        S.R15 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0005dee0 SB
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
        -- 0x0005dee4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dee8 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005deec BEQ
        if S.R15 == S.R17 then S.pc = 0x5df30 else S.pc = 0x5def0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dedc] = 5

EsoDoom.AotBlocks[0x5dee4] = function(S)
        -- 0x0005dee4 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dee8 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005deec BEQ
        if S.R15 == S.R17 then S.pc = 0x5df30 else S.pc = 0x5def0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dee4] = 3

EsoDoom.AotBlocks[0x5deec] = function(S)
        -- 0x0005deec BEQ
        if S.R15 == S.R17 then S.pc = 0x5df30 else S.pc = 0x5def0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5deec] = 1

EsoDoom.AotBlocks[0x5def0] = function(S)
        -- 0x0005def0 BEQ
        if S.R15 == S.R6 then S.pc = 0x5df24 else S.pc = 0x5def4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5def0] = 1

EsoDoom.AotBlocks[0x5def4] = function(S)
        -- 0x0005def4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5df08 else S.pc = 0x5def8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5def4] = 1

EsoDoom.AotBlocks[0x5def8] = function(S)
        -- 0x0005def8 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005defc ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005df00 JAL
        S.pc = 0x5dedc
        return
end
EsoDoom.AotBlockInsnCounts[0x5def8] = 3

EsoDoom.AotBlocks[0x5df04] = function(S)
        -- 0x0005df04 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005df08 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df04] = 3

EsoDoom.AotBlocks[0x5df08] = function(S)
        -- 0x0005df08 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df08] = 2

EsoDoom.AotBlocks[0x5df10] = function(S)
        -- 0x0005df10 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005df14 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005df18 ADDI
        S.R16 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005df1c ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0005df20 JAL
        S.pc = 0x5deb8
        return
end
EsoDoom.AotBlockInsnCounts[0x5df10] = 5

EsoDoom.AotBlocks[0x5df24] = function(S)
        -- 0x0005df24 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005df28 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df24] = 3

EsoDoom.AotBlocks[0x5df30] = function(S)
        -- 0x0005df30 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005df34 ADDI
        S.R15 = BitAnd((S.R16 + (-93)), 0xFFFFFFFF)
        -- 0x0005df38 BEQ
        if S.R15 == S.R0 then S.pc = 0x5df80 else S.pc = 0x5df3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df30] = 3

EsoDoom.AotBlocks[0x5df3c] = function(S)
        -- 0x0005df3c BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df80 else S.pc = 0x5df40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df3c] = 1

EsoDoom.AotBlocks[0x5df40] = function(S)
        -- 0x0005df40 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0005df44 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005df48 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005df4c ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0005df50 SB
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
        -- 0x0005df54 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df48 else S.pc = 0x5df58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df40] = 6

EsoDoom.AotBlocks[0x5df48] = function(S)
        -- 0x0005df48 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005df4c ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0005df50 SB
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
        -- 0x0005df54 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df48 else S.pc = 0x5df58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df48] = 4

EsoDoom.AotBlocks[0x5df58] = function(S)
        -- 0x0005df58 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005df5c BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df6c else S.pc = 0x5df60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df58] = 2

EsoDoom.AotBlocks[0x5df60] = function(S)
        -- 0x0005df60 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005df64 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005df68 JAL
        S.pc = 0x5dee4
        return
end
EsoDoom.AotBlockInsnCounts[0x5df60] = 3

EsoDoom.AotBlocks[0x5df6c] = function(S)
        -- 0x0005df6c SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x0005df70 ADDI
        S.R15 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0005df74 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005df78 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005df7c JAL
        S.pc = 0x5dee4
        return
end
EsoDoom.AotBlockInsnCounts[0x5df6c] = 5

EsoDoom.AotBlocks[0x5df80] = function(S)
        -- 0x0005df80 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005df84 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005df88 JAL
        S.pc = 0x5dedc
        return
end
EsoDoom.AotBlockInsnCounts[0x5df80] = 3

EsoDoom.AotBlocks[0x5df8c] = function(S)
        -- 0x0005df8c ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0005df90 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005df94 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005df98 ADDI
        S.R29 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x0005df9c LUI
        S.R6 = 0x80000000
        -- 0x0005dfa0 LUI
        S.R28 = 0xffff0000
        -- 0x0005dfa4 SW
        S.mem[(S.R2 + (136))] = S.R12
        -- 0x0005dfa8 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x0005dfac ADDI
        S.R6 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0005dfb0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dfb4 ADDI
        S.R28 = BitAnd((S.R28 + (520)), 0xFFFFFFFF)
        -- 0x0005dfb8 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0005dfbc ADDI
        S.R13 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005dfc0 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005dfc4 SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x0005dfc8 SW
        S.mem[(S.R2 + (8))] = S.R30
        -- 0x0005dfcc SW
        S.mem[(S.R2 + (24))] = S.R30
        -- 0x0005dfd0 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x0005dfd4 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x0005dfd8 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x0005dfdc SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x0005dfe0 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0005dfe4 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0005dfe8 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0005dfec SW
        S.mem[(S.R2 + (4))] = S.R29
        -- 0x0005dff0 JAL
        S.R1 = 0x5dff4
        S.pc = 0x58998
        return
end
EsoDoom.AotBlockInsnCounts[0x5df8c] = 26

EsoDoom.AotBlocks[0x5dff4] = function(S)
        -- 0x0005dff4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dff8 SB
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
        -- 0x0005dffc LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005e000 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0005e004 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dff4] = 5

EsoDoom.AotBlocks[0x5e008] = function(S)
        -- 0x0005e008 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005e00c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005e010 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005e014 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005e018 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e01c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e020 BEQ
        if S.R10 == S.R0 then S.pc = 0x5e02c else S.pc = 0x5e024 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e008] = 7

EsoDoom.AotBlocks[0x5e024] = function(S)
        -- 0x0005e024 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005e028 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e14c else S.pc = 0x5e02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e024] = 2

EsoDoom.AotBlocks[0x5e02c] = function(S)
        -- 0x0005e02c LW
        S.R14 = S.mem[(S.R12 + (24))] or 0
        -- 0x0005e030 LH
        do local a = S.R12 + (12); local m = a % 4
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
        -- 0x0005e034 SW
        S.mem[(S.R12 + (8))] = S.R14
        -- 0x0005e038 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005e03c BEQ
        if S.R14 == S.R0 then S.pc = 0x5e0c8 else S.pc = 0x5e040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e02c] = 5

EsoDoom.AotBlocks[0x5e040] = function(S)
        -- 0x0005e040 LW
        S.R14 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005e044 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e0c8 else S.pc = 0x5e048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e040] = 2

EsoDoom.AotBlocks[0x5e048] = function(S)
        -- 0x0005e048 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005e04c LW
        S.R14 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005e050 LUI
        S.R11 = 0x2000
        -- 0x0005e054 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e0f4 else S.pc = 0x5e058 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e048] = 4

EsoDoom.AotBlocks[0x5e058] = function(S)
        -- 0x0005e058 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005e05c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5e120 else S.pc = 0x5e060 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e058] = 2

EsoDoom.AotBlocks[0x5e060] = function(S)
        -- 0x0005e060 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005e064 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005e068 LW
        S.R13 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005e06c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005e070 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e128 else S.pc = 0x5e074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e060] = 5

EsoDoom.AotBlocks[0x5e074] = function(S)
        -- 0x0005e074 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005e078 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005e07c ADDI
        S.R11 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e080 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005e084 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e088 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x0005e08c SB
        do local a = S.R14 + (0)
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
        -- 0x0005e090 LW
        S.R14 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005e094 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0005e098 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e110 else S.pc = 0x5e09c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e074] = 10

EsoDoom.AotBlocks[0x5e078] = function(S)
        -- 0x0005e078 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005e07c ADDI
        S.R11 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e080 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005e084 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e088 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x0005e08c SB
        do local a = S.R14 + (0)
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
        -- 0x0005e090 LW
        S.R14 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005e094 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0005e098 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e110 else S.pc = 0x5e09c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e078] = 9

EsoDoom.AotBlocks[0x5e09c] = function(S)
        -- 0x0005e09c ADDI
        S.R15 = BitAnd((S.R8 + (-10)), 0xFFFFFFFF)
        -- 0x0005e0a0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e0b0 else S.pc = 0x5e0a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e09c] = 2

EsoDoom.AotBlocks[0x5e0a4] = function(S)
        -- 0x0005e0a4 LHU
        do local a = S.R12 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005e0a8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005e0ac BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e110 else S.pc = 0x5e0b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0a4] = 3

EsoDoom.AotBlocks[0x5e0b0] = function(S)
        -- 0x0005e0b0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e0b4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e0b8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005e0bc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e0c0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005e0c4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0b0] = 6

EsoDoom.AotBlocks[0x5e0c8] = function(S)
        -- 0x0005e0c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e0cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e0d0 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e0d4 JAL
        S.R1 = 0x5e0d8
        S.pc = 0x53704
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0c8] = 4

EsoDoom.AotBlocks[0x5e0d8] = function(S)
        -- 0x0005e0d8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5e120 else S.pc = 0x5e0dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0d8] = 1

EsoDoom.AotBlocks[0x5e0dc] = function(S)
        -- 0x0005e0dc LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e0e0 LUI
        S.R11 = 0x2000
        -- 0x0005e0e4 LH
        do local a = S.R12 + (12); local m = a % 4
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
        -- 0x0005e0e8 LW
        S.R14 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005e0ec SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005e0f0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5e058 else S.pc = 0x5e0f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0dc] = 6

EsoDoom.AotBlocks[0x5e0f4] = function(S)
        -- 0x0005e0f4 LUI
        S.R13 = 0xffffe000
        -- 0x0005e0f8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e0fc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0005e100 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0005e104 SH
        do local a = S.R12 + (12)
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
        -- 0x0005e108 SW
        S.mem[(S.R12 + (100))] = S.R14
        -- 0x0005e10c JAL
        S.pc = 0x5e058
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0f4] = 7

EsoDoom.AotBlocks[0x5e110] = function(S)
        -- 0x0005e110 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e114 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e118 JAL
        S.R1 = 0x5e11c
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x5e110] = 3

EsoDoom.AotBlocks[0x5e11c] = function(S)
        -- 0x0005e11c BEQ
        if S.R10 == S.R0 then S.pc = 0x5e0b0 else S.pc = 0x5e120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e11c] = 1

EsoDoom.AotBlocks[0x5e120] = function(S)
        -- 0x0005e120 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e124 JAL
        S.pc = 0x5e0b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e120] = 2

EsoDoom.AotBlocks[0x5e128] = function(S)
        -- 0x0005e128 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e12c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e130 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e134 JAL
        S.R1 = 0x5e138
        S.pc = 0x51d70
        return
end
EsoDoom.AotBlockInsnCounts[0x5e128] = 4

EsoDoom.AotBlocks[0x5e138] = function(S)
        -- 0x0005e138 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5e120 else S.pc = 0x5e13c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e138] = 1

EsoDoom.AotBlocks[0x5e13c] = function(S)
        -- 0x0005e13c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e140 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e144 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005e148 JAL
        S.pc = 0x5e078
        return
end
EsoDoom.AotBlockInsnCounts[0x5e13c] = 4

EsoDoom.AotBlocks[0x5e14c] = function(S)
        -- 0x0005e14c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e150 JAL
        S.R1 = 0x5e154
        S.pc = 0x52280
        return
end
EsoDoom.AotBlockInsnCounts[0x5e14c] = 2

EsoDoom.AotBlocks[0x5e154] = function(S)
        -- 0x0005e154 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e158 JAL
        S.pc = 0x5e02c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e154] = 2

EsoDoom.AotBlocks[0x5e15c] = function(S)
        -- 0x0005e15c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0005e160 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0005e164 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e168 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1d8 else S.pc = 0x5e16c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e15c] = 4

EsoDoom.AotBlocks[0x5e16c] = function(S)
        -- 0x0005e16c SLTIU
        S.R15 = (S.R12 < 0x4) and 1 or 0
        -- 0x0005e170 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1d8 else S.pc = 0x5e174 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e16c] = 2

EsoDoom.AotBlocks[0x5e174] = function(S)
        -- 0x0005e174 LUI
        S.R17 = 0xfeff0000
        -- 0x0005e178 LUI
        S.R16 = 0x80808000
        -- 0x0005e17c ADDI
        S.R17 = BitAnd((S.R17 + (-257)), 0xFFFFFFFF)
        -- 0x0005e180 ADDI
        S.R16 = BitAnd((S.R16 + (128)), 0xFFFFFFFF)
        -- 0x0005e184 ADDI
        S.R6 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005e188 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005e18c ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005e190 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005e194 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0005e198 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x0005e19c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1d8 else S.pc = 0x5e1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e174] = 11

EsoDoom.AotBlocks[0x5e188] = function(S)
        -- 0x0005e188 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005e18c ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005e190 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005e194 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0005e198 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x0005e19c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1d8 else S.pc = 0x5e1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e188] = 6

EsoDoom.AotBlocks[0x5e1a0] = function(S)
        -- 0x0005e1a0 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0005e1a4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005e1a8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005e1ac ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005e1b0 BLTU
        if S.R6 < S.R12 then S.pc = 0x5e188 else S.pc = 0x5e1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1a0] = 5

EsoDoom.AotBlocks[0x5e1b4] = function(S)
        -- 0x0005e1b4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e1b8 ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e1bc BEQ
        if S.R12 == S.R0 then S.pc = 0x5e1e4 else S.pc = 0x5e1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1b4] = 3

EsoDoom.AotBlocks[0x5e1c0] = function(S)
        -- 0x0005e1c0 LBU
        do local a = S.R11 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e1c4 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005e1c8 SB
        do local a = S.R10 + (-1)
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
        -- 0x0005e1cc BEQ
        if S.R15 == S.R0 then S.pc = 0x5e1ec else S.pc = 0x5e1d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1c0] = 4

EsoDoom.AotBlocks[0x5e1d0] = function(S)
        -- 0x0005e1d0 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e1d4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e1d8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e1dc ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e1e0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5e1c0 else S.pc = 0x5e1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1d0] = 5

EsoDoom.AotBlocks[0x5e1d8] = function(S)
        -- 0x0005e1d8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e1dc ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e1e0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5e1c0 else S.pc = 0x5e1e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1d8] = 3

EsoDoom.AotBlocks[0x5e1e4] = function(S)
        -- 0x0005e1e4 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e1e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1e4] = 2

EsoDoom.AotBlocks[0x5e1e8] = function(S)
        -- 0x0005e1e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1e8] = 1

EsoDoom.AotBlocks[0x5e1ec] = function(S)
        -- 0x0005e1ec ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0005e1f0 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e1f4 BEQ
        if S.R13 == S.R0 then S.pc = 0x5e208 else S.pc = 0x5e1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1ec] = 3

EsoDoom.AotBlocks[0x5e1f8] = function(S)
        -- 0x0005e1f8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005e1fc SB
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
        -- 0x0005e200 BNE
        if S.R15 ~= S.R12 then S.pc = 0x5e1f8 else S.pc = 0x5e204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1f8] = 3

EsoDoom.AotBlocks[0x5e204] = function(S)
        -- 0x0005e204 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0005e208 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e1e8 else S.pc = 0x5e20c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e204] = 2

EsoDoom.AotBlocks[0x5e208] = function(S)
        -- 0x0005e208 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e1e8 else S.pc = 0x5e20c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e208] = 1

EsoDoom.AotBlocks[0x5e20c] = function(S)
        -- 0x0005e20c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e210 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e20c] = 2

EsoDoom.AotBlocks[0x5e214] = function(S)
        -- 0x0005e214 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e218 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e21c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e220 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e224 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e228 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e22c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e230 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e234 JAL
        S.R1 = 0x5e238
        S.pc = 0x63654
        return
end
EsoDoom.AotBlockInsnCounts[0x5e214] = 9

EsoDoom.AotBlocks[0x5e238] = function(S)
        -- 0x0005e238 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e23c BEQ
        if S.R10 == S.R15 then S.pc = 0x5e250 else S.pc = 0x5e240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e238] = 2

EsoDoom.AotBlocks[0x5e240] = function(S)
        -- 0x0005e240 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e244 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e248 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e24c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e240] = 4

EsoDoom.AotBlocks[0x5e250] = function(S)
        -- 0x0005e250 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e254 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e240 else S.pc = 0x5e258 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e250] = 2

EsoDoom.AotBlocks[0x5e258] = function(S)
        -- 0x0005e258 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e25c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e260 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e264 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e268 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e258] = 5

EsoDoom.AotBlocks[0x5e26c] = function(S)
        -- 0x0005e26c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e270 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e274 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e278 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e27c SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e280 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e284 JAL
        S.R1 = 0x5e288
        S.pc = 0x636cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e26c] = 7

EsoDoom.AotBlocks[0x5e288] = function(S)
        -- 0x0005e288 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e28c BEQ
        if S.R10 == S.R15 then S.pc = 0x5e2a0 else S.pc = 0x5e290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e288] = 2

EsoDoom.AotBlocks[0x5e290] = function(S)
        -- 0x0005e290 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e294 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e298 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e29c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e290] = 4

EsoDoom.AotBlocks[0x5e2a0] = function(S)
        -- 0x0005e2a0 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e2a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e290 else S.pc = 0x5e2a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2a0] = 2

EsoDoom.AotBlocks[0x5e2a8] = function(S)
        -- 0x0005e2a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e2ac SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e2b0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e2b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e2b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2a8] = 5

EsoDoom.AotBlocks[0x5e2bc] = function(S)
        -- 0x0005e2bc ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e2c0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e2c4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e2c8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e2cc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e2d0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e2d4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e2d8 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e2dc JAL
        S.R1 = 0x5e2e0
        S.pc = 0x63730
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2bc] = 9

EsoDoom.AotBlocks[0x5e2e0] = function(S)
        -- 0x0005e2e0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e2e4 BEQ
        if S.R10 == S.R15 then S.pc = 0x5e2f8 else S.pc = 0x5e2e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2e0] = 2

EsoDoom.AotBlocks[0x5e2e8] = function(S)
        -- 0x0005e2e8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e2ec LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e2f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e2f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2e8] = 4

EsoDoom.AotBlocks[0x5e2f8] = function(S)
        -- 0x0005e2f8 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e2fc BEQ
        if S.R15 == S.R0 then S.pc = 0x5e2e8 else S.pc = 0x5e300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2f8] = 2

EsoDoom.AotBlocks[0x5e300] = function(S)
        -- 0x0005e300 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e304 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e308 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e30c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e300] = 5

EsoDoom.AotBlocks[0x5e314] = function(S)
        -- 0x0005e314 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005e318 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e31c ADDI
        S.R16 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e320 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e324 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e328 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e32c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0005e330 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e334 AUIPC
        S.R15 = 0x6a334
        -- 0x0005e338 ADDI
        S.R15 = BitAnd((S.R15 + (1964)), 0xFFFFFFFF)
        -- 0x0005e33c BEQ
        if S.R16 == S.R0 then S.pc = 0x5e354 else S.pc = 0x5e340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e314] = 11

EsoDoom.AotBlocks[0x5e340] = function(S)
        -- 0x0005e340 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005e344 AUIPC
        S.R11 = 0x6a344
        -- 0x0005e348 ADDI
        S.R11 = BitAnd((S.R11 + (1964)), 0xFFFFFFFF)
        -- 0x0005e34c JAL
        S.R1 = 0x5e350
        S.pc = 0x5f2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e340] = 4

EsoDoom.AotBlocks[0x5e350] = function(S)
        -- 0x0005e350 JAL
        S.R1 = 0x5e354
        S.pc = 0x611e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e350] = 1

EsoDoom.AotBlocks[0x5e354] = function(S)
        -- 0x0005e354 AUIPC
        S.R15 = 0x65354
        -- 0x0005e358 ADDI
        S.R15 = BitAnd((S.R15 + (1960)), 0xFFFFFFFF)
        -- 0x0005e35c ADDI
        S.R16 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e360 JAL
        S.pc = 0x5e340
        return
end
EsoDoom.AotBlockInsnCounts[0x5e354] = 4

EsoDoom.AotBlocks[0x5e364] = function(S)
        -- 0x0005e364 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005e368 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005e36c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005e370 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0005e374 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0005e378 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005e37c ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e380 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0005e384 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0005e388 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0005e38c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0005e390 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0005e394 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005e398 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0005e39c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005e3a0 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e3a4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e3a8 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e3ac ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e3b0 AUIPC
        S.R13 = 0x47c3b0
        -- 0x0005e3b4 ADDI
        S.R13 = BitAnd((S.R13 + (641)), 0xFFFFFFFF)
        -- 0x0005e3b8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e3bc LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3c0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e3c4 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e3c8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3cc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e3d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e3b8 else S.pc = 0x5e3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e364] = 28

EsoDoom.AotBlocks[0x5e3b8] = function(S)
        -- 0x0005e3b8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e3bc LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3c0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e3c4 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e3c8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3cc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e3d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e3b8 else S.pc = 0x5e3d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3b8] = 7

EsoDoom.AotBlocks[0x5e3d4] = function(S)
        -- 0x0005e3d4 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005e3d8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e550 else S.pc = 0x5e3dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3d4] = 2

EsoDoom.AotBlocks[0x5e3dc] = function(S)
        -- 0x0005e3dc ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005e3e0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e3e4 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e510 else S.pc = 0x5e3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3dc] = 3

EsoDoom.AotBlocks[0x5e3e8] = function(S)
        -- 0x0005e3e8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R22, 0xffffffef)
        -- 0x0005e3ec BEQ
        if S.R14 == S.R0 then S.pc = 0x5e4e4 else S.pc = 0x5e3f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3e8] = 2

EsoDoom.AotBlocks[0x5e3f0] = function(S)
        -- 0x0005e3f0 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e3f4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e3f8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e3fc JAL
        S.R1 = 0x5e400
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3f0] = 4

EsoDoom.AotBlocks[0x5e400] = function(S)
        -- 0x0005e400 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e404 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e408 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e40c JAL
        S.R1 = 0x5e410
        S.pc = 0x63490
        return
end
EsoDoom.AotBlockInsnCounts[0x5e400] = 4

EsoDoom.AotBlocks[0x5e410] = function(S)
        -- 0x0005e410 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e414 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e418 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e41c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e420 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e424 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e428 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e42c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e430 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e44c else S.pc = 0x5e434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e410] = 9

EsoDoom.AotBlocks[0x5e41c] = function(S)
        -- 0x0005e41c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e420 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e424 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e428 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e42c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e430 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e44c else S.pc = 0x5e434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e41c] = 6

EsoDoom.AotBlocks[0x5e42c] = function(S)
        -- 0x0005e42c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e430 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e44c else S.pc = 0x5e434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e42c] = 2

EsoDoom.AotBlocks[0x5e434] = function(S)
        -- 0x0005e434 ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005e438 ADDI
        S.R9 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005e43c BGEU
        if S.R25 >= S.R13 then S.pc = 0x5e44c else S.pc = 0x5e440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e434] = 3

EsoDoom.AotBlocks[0x5e440] = function(S)
        -- 0x0005e440 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005e444 BLTU
        if S.R25 < S.R13 then S.pc = 0x5e490 else S.pc = 0x5e448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e440] = 2

EsoDoom.AotBlocks[0x5e448] = function(S)
        -- 0x0005e448 ADDI
        S.R9 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005e44c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e490 else S.pc = 0x5e450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e448] = 2

EsoDoom.AotBlocks[0x5e44c] = function(S)
        -- 0x0005e44c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e490 else S.pc = 0x5e450 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e44c] = 1

EsoDoom.AotBlocks[0x5e450] = function(S)
        -- 0x0005e450 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e454 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e474 else S.pc = 0x5e458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e450] = 2

EsoDoom.AotBlocks[0x5e458] = function(S)
        -- 0x0005e458 BLTU
        if S.R23 < S.R10 then S.pc = 0x5e474 else S.pc = 0x5e45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e458] = 1

EsoDoom.AotBlocks[0x5e45c] = function(S)
        -- 0x0005e45c BNE
        if S.R10 ~= S.R23 then S.pc = 0x5e47c else S.pc = 0x5e460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e45c] = 1

EsoDoom.AotBlocks[0x5e460] = function(S)
        -- 0x0005e460 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e464 BGE
        do local a = S.R18; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e47c else S.pc = 0x5e468 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e460] = 2

EsoDoom.AotBlocks[0x5e468] = function(S)
        -- 0x0005e468 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e46c LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e470 JAL
        S.pc = 0x5e42c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e468] = 3

EsoDoom.AotBlocks[0x5e474] = function(S)
        -- 0x0005e474 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e478 JAL
        S.pc = 0x5e468
        return
end
EsoDoom.AotBlockInsnCounts[0x5e474] = 2

EsoDoom.AotBlocks[0x5e47c] = function(S)
        -- 0x0005e47c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005e480 JAL
        S.R1 = 0x5e484
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e47c] = 2

EsoDoom.AotBlocks[0x5e484] = function(S)
        -- 0x0005e484 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0005e488 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e48c JAL
        S.pc = 0x5e468
        return
end
EsoDoom.AotBlockInsnCounts[0x5e484] = 3

EsoDoom.AotBlocks[0x5e490] = function(S)
        -- 0x0005e490 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e494 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e51c else S.pc = 0x5e498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e490] = 2

EsoDoom.AotBlocks[0x5e498] = function(S)
        -- 0x0005e498 BNE
        if S.R26 ~= S.R0 then S.pc = 0x5e508 else S.pc = 0x5e49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e498] = 1

EsoDoom.AotBlocks[0x5e49c] = function(S)
        -- 0x0005e49c BEQ
        if S.R20 == S.R0 then S.pc = 0x5e4a8 else S.pc = 0x5e4a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e49c] = 1

EsoDoom.AotBlocks[0x5e4a0] = function(S)
        -- 0x0005e4a0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e52c else S.pc = 0x5e4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4a0] = 1

EsoDoom.AotBlocks[0x5e4a4] = function(S)
        -- 0x0005e4a4 SW
        S.mem[(S.R20 + (0))] = S.R19
        -- 0x0005e4a8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e4ac LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e4b0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e4b4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e4b8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e4bc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e4c0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e4c4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e4c8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e4cc LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005e4d0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005e4d4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005e4d8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e4dc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005e4e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4a4] = 16

EsoDoom.AotBlocks[0x5e4a8] = function(S)
        -- 0x0005e4a8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e4ac LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e4b0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e4b4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e4b8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e4bc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e4c0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e4c4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e4c8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e4cc LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005e4d0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005e4d4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005e4d8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e4dc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005e4e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4a8] = 15

EsoDoom.AotBlocks[0x5e4e4] = function(S)
        -- 0x0005e4e4 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e4e8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e560 else S.pc = 0x5e4ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4e4] = 2

EsoDoom.AotBlocks[0x5e4ec] = function(S)
        -- 0x0005e4ec BNE
        if S.R22 ~= S.R0 then S.pc = 0x5e538 else S.pc = 0x5e4f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4ec] = 1

EsoDoom.AotBlocks[0x5e4f0] = function(S)
        -- 0x0005e4f0 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e4f4 LUI
        S.R23 = 0x1999a000
        -- 0x0005e4f8 ADDI
        S.R23 = BitAnd((S.R23 + (-1639)), 0xFFFFFFFF)
        -- 0x0005e4fc ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e500 ADDI
        S.R18 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005e504 JAL
        S.pc = 0x5e41c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4f0] = 6

EsoDoom.AotBlocks[0x5e508] = function(S)
        -- 0x0005e508 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005e50c JAL
        S.pc = 0x5e49c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e508] = 2

EsoDoom.AotBlocks[0x5e510] = function(S)
        -- 0x0005e510 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e514 ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e518 JAL
        S.pc = 0x5e3e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e510] = 3

EsoDoom.AotBlocks[0x5e51c] = function(S)
        -- 0x0005e51c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005e520 SW
        S.mem[(S.R27 + (0))] = S.R15
        -- 0x0005e524 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e528 BEQ
        if S.R20 == S.R0 then S.pc = 0x5e4a8 else S.pc = 0x5e52c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e51c] = 4

EsoDoom.AotBlocks[0x5e52c] = function(S)
        -- 0x0005e52c ADDI
        S.R19 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0005e530 JAL
        S.pc = 0x5e4a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e52c] = 2

EsoDoom.AotBlocks[0x5e534] = function(S)
        -- 0x0005e534 BEQ
        if S.R22 == S.R0 then S.pc = 0x5e590 else S.pc = 0x5e538 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e534] = 1

EsoDoom.AotBlocks[0x5e538] = function(S)
        -- 0x0005e538 LUI
        S.R23 = 0x10000000
        -- 0x0005e53c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e540 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e544 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e548 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e54c JAL
        S.pc = 0x5e41c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e538] = 6

EsoDoom.AotBlocks[0x5e550] = function(S)
        -- 0x0005e550 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e554 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e558 ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e55c JAL
        S.pc = 0x5e3e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e550] = 4

EsoDoom.AotBlocks[0x5e560] = function(S)
        -- 0x0005e560 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e564 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e568 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e56c BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e534 else S.pc = 0x5e570 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e560] = 4

EsoDoom.AotBlocks[0x5e570] = function(S)
        -- 0x0005e570 LUI
        S.R23 = 0x10000000
        -- 0x0005e574 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e578 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e57c ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e580 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e584 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e588 ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0005e58c JAL
        S.pc = 0x5e41c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e570] = 8

EsoDoom.AotBlocks[0x5e590] = function(S)
        -- 0x0005e590 LUI
        S.R23 = 0x20000000
        -- 0x0005e594 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e598 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e59c ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e5a0 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e5a4 JAL
        S.pc = 0x5e41c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e590] = 6

EsoDoom.AotBlocks[0x5e5a8] = function(S)
        -- 0x0005e5a8 JAL
        S.pc = 0x5e364
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5a8] = 1

EsoDoom.AotBlocks[0x5e5ac] = function(S)
        -- 0x0005e5ac ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0005e5b0 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0005e5b4 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0005e5b8 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0005e5bc SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0005e5c0 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0005e5c4 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e5c8 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0005e5cc SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0005e5d0 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0005e5d4 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0005e5d8 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0005e5dc SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0005e5e0 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005e5e4 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0005e5e8 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e5ec SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0005e5f0 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e5f4 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e5f8 AUIPC
        S.R13 = 0x47c5f8
        -- 0x0005e5fc ADDI
        S.R13 = BitAnd((S.R13 + (57)), 0xFFFFFFFF)
        -- 0x0005e600 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e604 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e608 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e60c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e610 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e614 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e618 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e600 else S.pc = 0x5e61c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5ac] = 28

EsoDoom.AotBlocks[0x5e600] = function(S)
        -- 0x0005e600 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e604 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e608 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e60c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e610 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e614 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e618 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e600 else S.pc = 0x5e61c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e600] = 7

EsoDoom.AotBlocks[0x5e61c] = function(S)
        -- 0x0005e61c ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005e620 ANDI
        S.R9 = EsoDoom.BitAnd(S.R24, 0xffffffef)
        -- 0x0005e624 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e814 else S.pc = 0x5e628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e61c] = 3

EsoDoom.AotBlocks[0x5e628] = function(S)
        -- 0x0005e628 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005e62c BEQ
        if S.R15 == S.R14 then S.pc = 0x5e67c else S.pc = 0x5e630 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e628] = 2

EsoDoom.AotBlocks[0x5e630] = function(S)
        -- 0x0005e630 BNE
        if S.R9 ~= S.R0 then S.pc = 0x5e688 else S.pc = 0x5e634 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e630] = 1

EsoDoom.AotBlocks[0x5e634] = function(S)
        -- 0x0005e634 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e638 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e8fc else S.pc = 0x5e63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e634] = 2

EsoDoom.AotBlocks[0x5e63c] = function(S)
        -- 0x0005e63c BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e968 else S.pc = 0x5e640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e63c] = 1

EsoDoom.AotBlocks[0x5e640] = function(S)
        -- 0x0005e640 AUIPC
        S.R14 = 0x491640
        -- 0x0005e644 ADDI
        S.R14 = BitAnd((S.R14 + (-248)), 0xFFFFFFFF)
        -- 0x0005e648 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e64c LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e650 ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e654 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e658 ADDI
        S.R9 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e65c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e660 LUI
        S.R14 = 0x80000000
        -- 0x0005e664 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e668 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e66c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e670 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e674 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005e678 JAL
        S.pc = 0x5e6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e640] = 15

EsoDoom.AotBlocks[0x5e660] = function(S)
        -- 0x0005e660 LUI
        S.R14 = 0x80000000
        -- 0x0005e664 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e668 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e66c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e670 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e674 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005e678 JAL
        S.pc = 0x5e6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e660] = 7

EsoDoom.AotBlocks[0x5e67c] = function(S)
        -- 0x0005e67c LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e680 ADDI
        S.R22 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e684 BEQ
        if S.R9 == S.R0 then S.pc = 0x5e8cc else S.pc = 0x5e688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e67c] = 3

EsoDoom.AotBlocks[0x5e688] = function(S)
        -- 0x0005e688 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005e68c LUI
        S.R11 = 0x80000000
        -- 0x0005e690 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e694 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e698 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e69c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6a0 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e6a4 JAL
        S.R1 = 0x5e6a8
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e688] = 8

EsoDoom.AotBlocks[0x5e6a8] = function(S)
        -- 0x0005e6a8 LUI
        S.R11 = 0x80000000
        -- 0x0005e6ac ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e6b0 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e6b4 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e6b8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6bc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6c0 JAL
        S.R1 = 0x5e6c4
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6a8] = 7

EsoDoom.AotBlocks[0x5e6c4] = function(S)
        -- 0x0005e6c4 LUI
        S.R14 = 0x80000000
        -- 0x0005e6c8 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6cc SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0005e6d0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6d4 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005e6d8 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e6dc ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e6e0 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e6e4 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e6e8 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e6ec ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e6f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e6f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e6f8 ADDI
        S.R25 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e6fc ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e700 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e704 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e720 else S.pc = 0x5e708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6c4] = 17

EsoDoom.AotBlocks[0x5e6ec] = function(S)
        -- 0x0005e6ec ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e6f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e6f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e6f8 ADDI
        S.R25 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e6fc ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e700 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e704 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e720 else S.pc = 0x5e708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6ec] = 7

EsoDoom.AotBlocks[0x5e700] = function(S)
        -- 0x0005e700 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e704 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e720 else S.pc = 0x5e708 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e700] = 2

EsoDoom.AotBlocks[0x5e708] = function(S)
        -- 0x0005e708 ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005e70c ADDI
        S.R8 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005e710 BGEU
        if S.R27 >= S.R13 then S.pc = 0x5e720 else S.pc = 0x5e714 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e708] = 3

EsoDoom.AotBlocks[0x5e714] = function(S)
        -- 0x0005e714 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005e718 BLTU
        if S.R27 < S.R13 then S.pc = 0x5e78c else S.pc = 0x5e71c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e714] = 2

EsoDoom.AotBlocks[0x5e71c] = function(S)
        -- 0x0005e71c ADDI
        S.R8 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005e720 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e78c else S.pc = 0x5e724 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e71c] = 2

EsoDoom.AotBlocks[0x5e720] = function(S)
        -- 0x0005e720 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e78c else S.pc = 0x5e724 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e720] = 1

EsoDoom.AotBlocks[0x5e724] = function(S)
        -- 0x0005e724 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e728 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e75c else S.pc = 0x5e72c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e724] = 2

EsoDoom.AotBlocks[0x5e72c] = function(S)
        -- 0x0005e72c BLTU
        if S.R23 < S.R11 then S.pc = 0x5e75c else S.pc = 0x5e730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e72c] = 1

EsoDoom.AotBlocks[0x5e730] = function(S)
        -- 0x0005e730 BEQ
        if S.R11 == S.R23 then S.pc = 0x5e758 else S.pc = 0x5e734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e730] = 1

EsoDoom.AotBlocks[0x5e734] = function(S)
        -- 0x0005e734 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R26), 0xFFFFFFFF)
        -- 0x0005e738 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R11, S.R23), 0xFFFFFFFF)
        -- 0x0005e73c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0005e740 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e764 else S.pc = 0x5e744 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e734] = 4

EsoDoom.AotBlocks[0x5e744] = function(S)
        -- 0x0005e744 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e748 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e764 else S.pc = 0x5e74c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e744] = 2

EsoDoom.AotBlocks[0x5e74c] = function(S)
        -- 0x0005e74c ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e750 LBU
        do local a = S.R22 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e754 JAL
        S.pc = 0x5e700
        return
end
EsoDoom.AotBlockInsnCounts[0x5e74c] = 3

EsoDoom.AotBlocks[0x5e758] = function(S)
        -- 0x0005e758 BGEU
        if S.R26 >= S.R10 then S.pc = 0x5e734 else S.pc = 0x5e75c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e758] = 1

EsoDoom.AotBlocks[0x5e75c] = function(S)
        -- 0x0005e75c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e760 JAL
        S.pc = 0x5e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e75c] = 2

EsoDoom.AotBlocks[0x5e764] = function(S)
        -- 0x0005e764 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e768 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e76c JAL
        S.R1 = 0x5e770
        S.pc = 0x633b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e764] = 3

EsoDoom.AotBlocks[0x5e770] = function(S)
        -- 0x0005e770 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0005e774 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005e778 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005e77c SLTU
        S.R8 = (S.R10 < S.R8) and 1 or 0
        -- 0x0005e780 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0005e784 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e788 JAL
        S.pc = 0x5e74c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e770] = 7

EsoDoom.AotBlocks[0x5e78c] = function(S)
        -- 0x0005e78c ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e790 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e7f4 else S.pc = 0x5e794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e78c] = 2

EsoDoom.AotBlocks[0x5e794] = function(S)
        -- 0x0005e794 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e798 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e7ac else S.pc = 0x5e79c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e794] = 2

EsoDoom.AotBlocks[0x5e79c] = function(S)
        -- 0x0005e79c SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x0005e7a0 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005e7a4 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005e7a8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005e7ac BEQ
        if S.R21 == S.R0 then S.pc = 0x5e7b8 else S.pc = 0x5e7b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e79c] = 5

EsoDoom.AotBlocks[0x5e7ac] = function(S)
        -- 0x0005e7ac BEQ
        if S.R21 == S.R0 then S.pc = 0x5e7b8 else S.pc = 0x5e7b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7ac] = 1

EsoDoom.AotBlocks[0x5e7b0] = function(S)
        -- 0x0005e7b0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e8c0 else S.pc = 0x5e7b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7b0] = 1

EsoDoom.AotBlocks[0x5e7b4] = function(S)
        -- 0x0005e7b4 SW
        S.mem[(S.R21 + (0))] = S.R19
        -- 0x0005e7b8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005e7bc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005e7c0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005e7c4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005e7c8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e7cc LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e7d0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e7d4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e7d8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e7dc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e7e0 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e7e4 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e7e8 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e7ec ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005e7f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7b4] = 16

EsoDoom.AotBlocks[0x5e7b8] = function(S)
        -- 0x0005e7b8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005e7bc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005e7c0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005e7c4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005e7c8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e7cc LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e7d0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e7d4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e7d8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e7dc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e7e0 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e7e4 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e7e8 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e7ec ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005e7f0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7b8] = 15

EsoDoom.AotBlocks[0x5e7f4] = function(S)
        -- 0x0005e7f4 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005e7f8 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005e7fc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0005e800 BEQ
        if S.R21 == S.R0 then S.pc = 0x5e99c else S.pc = 0x5e804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7f4] = 4

EsoDoom.AotBlocks[0x5e804] = function(S)
        -- 0x0005e804 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005e808 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e80c ADDI
        S.R19 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005e810 JAL
        S.pc = 0x5e7b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e804] = 4

EsoDoom.AotBlocks[0x5e814] = function(S)
        -- 0x0005e814 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e818 ADDI
        S.R22 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e81c BNE
        if S.R9 ~= S.R0 then S.pc = 0x5e864 else S.pc = 0x5e820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e814] = 3

EsoDoom.AotBlocks[0x5e820] = function(S)
        -- 0x0005e820 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e824 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e9a8 else S.pc = 0x5e828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e820] = 2

EsoDoom.AotBlocks[0x5e828] = function(S)
        -- 0x0005e828 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e9d8 else S.pc = 0x5e82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e828] = 1

EsoDoom.AotBlocks[0x5e82c] = function(S)
        -- 0x0005e82c AUIPC
        S.R14 = 0x49182c
        -- 0x0005e830 ADDI
        S.R14 = BitAnd((S.R14 + (-740)), 0xFFFFFFFF)
        -- 0x0005e834 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e838 LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e83c ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e840 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e844 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e848 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e84c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005e850 LUI
        S.R14 = 0x80000000
        -- 0x0005e854 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e858 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e85c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e860 JAL
        S.pc = 0x5e6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e82c] = 14

EsoDoom.AotBlocks[0x5e848] = function(S)
        -- 0x0005e848 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e84c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005e850 LUI
        S.R14 = 0x80000000
        -- 0x0005e854 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e858 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e85c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e860 JAL
        S.pc = 0x5e6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e848] = 7

EsoDoom.AotBlocks[0x5e864] = function(S)
        -- 0x0005e864 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005e868 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e86c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e870 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e874 LUI
        S.R11 = 0x80000000
        -- 0x0005e878 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e87c JAL
        S.R1 = 0x5e880
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e864] = 7

EsoDoom.AotBlocks[0x5e880] = function(S)
        -- 0x0005e880 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e884 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e888 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e88c ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e890 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e894 LUI
        S.R11 = 0x80000000
        -- 0x0005e898 JAL
        S.R1 = 0x5e89c
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e880] = 7

EsoDoom.AotBlocks[0x5e890] = function(S)
        -- 0x0005e890 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e894 LUI
        S.R11 = 0x80000000
        -- 0x0005e898 JAL
        S.R1 = 0x5e89c
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e890] = 3

EsoDoom.AotBlocks[0x5e89c] = function(S)
        -- 0x0005e89c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e8a0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e8a4 LUI
        S.R15 = 0x80000000
        -- 0x0005e8a8 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0005e8ac ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b0 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e8b4 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b8 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e8bc JAL
        S.pc = 0x5e6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e89c] = 9

EsoDoom.AotBlocks[0x5e8c0] = function(S)
        -- 0x0005e8c0 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005e8c4 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x0005e8c8 JAL
        S.pc = 0x5e804
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8c0] = 3

EsoDoom.AotBlocks[0x5e8cc] = function(S)
        -- 0x0005e8cc ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e8d0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ea14 else S.pc = 0x5e8d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8cc] = 2

EsoDoom.AotBlocks[0x5e8d4] = function(S)
        -- 0x0005e8d4 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e968 else S.pc = 0x5e8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8d4] = 1

EsoDoom.AotBlocks[0x5e8d8] = function(S)
        -- 0x0005e8d8 AUIPC
        S.R14 = 0x4918d8
        -- 0x0005e8dc ADDI
        S.R14 = BitAnd((S.R14 + (-912)), 0xFFFFFFFF)
        -- 0x0005e8e0 ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e8e4 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e8e8 LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e8ec ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e8f0 ADDI
        S.R9 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e8f4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e8f8 JAL
        S.pc = 0x5e660
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8d8] = 9

EsoDoom.AotBlocks[0x5e8fc] = function(S)
        -- 0x0005e8fc LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e900 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e904 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e908 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e988 else S.pc = 0x5e90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8fc] = 4

EsoDoom.AotBlocks[0x5e90c] = function(S)
        -- 0x0005e90c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e910 LBU
        do local a = S.R22 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e914 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e918 ADDI
        S.R22 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x0005e91c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e920 LUI
        S.R11 = 0x80000000
        -- 0x0005e924 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e928 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e92c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e930 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e934 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e938 JAL
        S.R1 = 0x5e93c
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e90c] = 12

EsoDoom.AotBlocks[0x5e920] = function(S)
        -- 0x0005e920 LUI
        S.R11 = 0x80000000
        -- 0x0005e924 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e928 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e92c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e930 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e934 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e938 JAL
        S.R1 = 0x5e93c
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e920] = 7

EsoDoom.AotBlocks[0x5e93c] = function(S)
        -- 0x0005e93c LUI
        S.R11 = 0x80000000
        -- 0x0005e940 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e944 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e948 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e94c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e950 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e954 JAL
        S.R1 = 0x5e958
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e93c] = 7

EsoDoom.AotBlocks[0x5e958] = function(S)
        -- 0x0005e958 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e95c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e960 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e964 JAL
        S.pc = 0x5e660
        return
end
EsoDoom.AotBlockInsnCounts[0x5e958] = 4

EsoDoom.AotBlocks[0x5e968] = function(S)
        -- 0x0005e968 LUI
        S.R23 = 0x8000000
        -- 0x0005e96c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e970 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e974 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e978 ADDI
        S.R26 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e97c ADDI
        S.R9 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e980 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e984 JAL
        S.pc = 0x5e660
        return
end
EsoDoom.AotBlockInsnCounts[0x5e968] = 8

EsoDoom.AotBlocks[0x5e988] = function(S)
        -- 0x0005e988 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5ea04 else S.pc = 0x5e98c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e988] = 1

EsoDoom.AotBlocks[0x5e98c] = function(S)
        -- 0x0005e98c ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e990 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e994 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e998 JAL
        S.pc = 0x5e920
        return
end
EsoDoom.AotBlockInsnCounts[0x5e98c] = 4

EsoDoom.AotBlocks[0x5e99c] = function(S)
        -- 0x0005e99c LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005e9a0 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e9a4 JAL
        S.pc = 0x5e7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e99c] = 3

EsoDoom.AotBlocks[0x5e9a8] = function(S)
        -- 0x0005e9a8 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e9ac ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e9b0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e9b4 BEQ
        if S.R14 == S.R13 then S.pc = 0x5e9ec else S.pc = 0x5e9b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9a8] = 4

EsoDoom.AotBlocks[0x5e9b8] = function(S)
        -- 0x0005e9b8 BEQ
        if S.R24 == S.R0 then S.pc = 0x5ea3c else S.pc = 0x5e9bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9b8] = 1

EsoDoom.AotBlocks[0x5e9bc] = function(S)
        -- 0x0005e9bc ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e9c0 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9c4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9c8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e9cc ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9d0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9d4 JAL
        S.pc = 0x5e890
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9bc] = 7

EsoDoom.AotBlocks[0x5e9c8] = function(S)
        -- 0x0005e9c8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e9cc ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9d0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9d4 JAL
        S.pc = 0x5e890
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9c8] = 4

EsoDoom.AotBlocks[0x5e9d8] = function(S)
        -- 0x0005e9d8 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e9dc ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9e0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9e4 LUI
        S.R23 = 0x8000000
        -- 0x0005e9e8 JAL
        S.pc = 0x5e848
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9d8] = 5

EsoDoom.AotBlocks[0x5e9ec] = function(S)
        -- 0x0005e9ec ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e9f0 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e9f4 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f8 ADDI
        S.R22 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005e9fc ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea00 JAL
        S.pc = 0x5e9c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9ec] = 6

EsoDoom.AotBlocks[0x5ea04] = function(S)
        -- 0x0005ea04 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ea08 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea0c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea10 JAL
        S.pc = 0x5e920
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea04] = 4

EsoDoom.AotBlocks[0x5ea14] = function(S)
        -- 0x0005ea14 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea18 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005ea1c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005ea20 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e988 else S.pc = 0x5ea24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea14] = 4

EsoDoom.AotBlocks[0x5ea24] = function(S)
        -- 0x0005ea24 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ea28 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea2c ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea30 ADDI
        S.R22 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005ea34 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea38 JAL
        S.pc = 0x5e920
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea24] = 6

EsoDoom.AotBlocks[0x5ea3c] = function(S)
        -- 0x0005ea3c ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005ea40 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea44 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea48 JAL
        S.pc = 0x5e9c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea3c] = 4

EsoDoom.AotBlocks[0x5ea4c] = function(S)
        -- 0x0005ea4c JAL
        S.pc = 0x5e5ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea4c] = 1

EsoDoom.AotBlocks[0x5ea50] = function(S)
        -- 0x0005ea50 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005ea54 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0005ea58 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0005ea5c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0005ea60 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005ea64 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0005ea68 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005ea6c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005ea70 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0005ea74 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0005ea78 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005ea7c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0005ea80 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0005ea84 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005ea88 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005ea8c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ea90 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0005ea94 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ea98 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ea9c AUIPC
        S.R13 = 0x47ca9c
        -- 0x0005eaa0 ADDI
        S.R13 = BitAnd((S.R13 + (-1131)), 0xFFFFFFFF)
        -- 0x0005eaa4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005eaa8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eaac ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005eab0 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005eab4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eab8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005eabc BNE
        if S.R14 ~= S.R0 then S.pc = 0x5eaa4 else S.pc = 0x5eac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea50] = 28

EsoDoom.AotBlocks[0x5eaa4] = function(S)
        -- 0x0005eaa4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005eaa8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eaac ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005eab0 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005eab4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eab8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005eabc BNE
        if S.R14 ~= S.R0 then S.pc = 0x5eaa4 else S.pc = 0x5eac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaa4] = 7

EsoDoom.AotBlocks[0x5eac0] = function(S)
        -- 0x0005eac0 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005eac4 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ecac else S.pc = 0x5eac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eac0] = 2

EsoDoom.AotBlocks[0x5eac8] = function(S)
        -- 0x0005eac8 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005eacc SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0005ead0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ec5c else S.pc = 0x5ead4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eac8] = 3

EsoDoom.AotBlocks[0x5ead4] = function(S)
        -- 0x0005ead4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R24, 0xffffffef)
        -- 0x0005ead8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5ec18 else S.pc = 0x5eadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ead4] = 2

EsoDoom.AotBlocks[0x5eadc] = function(S)
        -- 0x0005eadc SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005eae0 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005eae4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eae8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eaec ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eaf0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005eaf4 JAL
        S.R1 = 0x5eaf8
        S.pc = 0x61ae0
        return
end
EsoDoom.AotBlockInsnCounts[0x5eadc] = 7

EsoDoom.AotBlocks[0x5eaf8] = function(S)
        -- 0x0005eaf8 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005eafc ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005eb00 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eb04 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005eb08 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb0c ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb10 JAL
        S.R1 = 0x5eb14
        S.pc = 0x6218c
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaf8] = 7

EsoDoom.AotBlocks[0x5eb14] = function(S)
        -- 0x0005eb14 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005eb18 ADDI
        S.R21 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eb1c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005eb20 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb24 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb28 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb2c ADDI
        S.R26 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005eb30 ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005eb34 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005eb38 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eb54 else S.pc = 0x5eb3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb14] = 10

EsoDoom.AotBlocks[0x5eb20] = function(S)
        -- 0x0005eb20 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb24 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb28 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb2c ADDI
        S.R26 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005eb30 ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005eb34 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005eb38 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eb54 else S.pc = 0x5eb3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb20] = 7

EsoDoom.AotBlocks[0x5eb34] = function(S)
        -- 0x0005eb34 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005eb38 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eb54 else S.pc = 0x5eb3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb34] = 2

EsoDoom.AotBlocks[0x5eb3c] = function(S)
        -- 0x0005eb3c ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005eb40 ADDI
        S.R8 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005eb44 BGEU
        if S.R27 >= S.R13 then S.pc = 0x5eb54 else S.pc = 0x5eb48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb3c] = 3

EsoDoom.AotBlocks[0x5eb48] = function(S)
        -- 0x0005eb48 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005eb4c BLTU
        if S.R27 < S.R13 then S.pc = 0x5ebc0 else S.pc = 0x5eb50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb48] = 2

EsoDoom.AotBlocks[0x5eb50] = function(S)
        -- 0x0005eb50 ADDI
        S.R8 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005eb54 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ebc0 else S.pc = 0x5eb58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb50] = 2

EsoDoom.AotBlocks[0x5eb54] = function(S)
        -- 0x0005eb54 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ebc0 else S.pc = 0x5eb58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb54] = 1

EsoDoom.AotBlocks[0x5eb58] = function(S)
        -- 0x0005eb58 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005eb5c BEQ
        if S.R14 == S.R0 then S.pc = 0x5eb90 else S.pc = 0x5eb60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb58] = 2

EsoDoom.AotBlocks[0x5eb60] = function(S)
        -- 0x0005eb60 BLTU
        if S.R25 < S.R11 then S.pc = 0x5eb90 else S.pc = 0x5eb64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb60] = 1

EsoDoom.AotBlocks[0x5eb64] = function(S)
        -- 0x0005eb64 BEQ
        if S.R11 == S.R25 then S.pc = 0x5eb8c else S.pc = 0x5eb68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb64] = 1

EsoDoom.AotBlocks[0x5eb68] = function(S)
        -- 0x0005eb68 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R9), 0xFFFFFFFF)
        -- 0x0005eb6c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R11, S.R25), 0xFFFFFFFF)
        -- 0x0005eb70 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0005eb74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5eb98 else S.pc = 0x5eb78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb68] = 4

EsoDoom.AotBlocks[0x5eb78] = function(S)
        -- 0x0005eb78 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb7c BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5eb98 else S.pc = 0x5eb80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb78] = 2

EsoDoom.AotBlocks[0x5eb80] = function(S)
        -- 0x0005eb80 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005eb84 LBU
        do local a = S.R23 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eb88 JAL
        S.pc = 0x5eb34
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb80] = 3

EsoDoom.AotBlocks[0x5eb8c] = function(S)
        -- 0x0005eb8c BGEU
        if S.R9 >= S.R10 then S.pc = 0x5eb68 else S.pc = 0x5eb90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb8c] = 1

EsoDoom.AotBlocks[0x5eb90] = function(S)
        -- 0x0005eb90 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb94 JAL
        S.pc = 0x5eb80
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb90] = 2

EsoDoom.AotBlocks[0x5eb98] = function(S)
        -- 0x0005eb98 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005eb9c ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005eba0 JAL
        S.R1 = 0x5eba4
        S.pc = 0x633b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb98] = 3

EsoDoom.AotBlocks[0x5eba4] = function(S)
        -- 0x0005eba4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0005eba8 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005ebac ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005ebb0 SLTU
        S.R8 = (S.R10 < S.R8) and 1 or 0
        -- 0x0005ebb4 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0005ebb8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ebbc JAL
        S.pc = 0x5eb80
        return
end
EsoDoom.AotBlockInsnCounts[0x5eba4] = 7

EsoDoom.AotBlocks[0x5ebc0] = function(S)
        -- 0x0005ebc0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ebc4 BEQ
        if S.R14 == S.R15 then S.pc = 0x5ec68 else S.pc = 0x5ebc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebc0] = 2

EsoDoom.AotBlocks[0x5ebc8] = function(S)
        -- 0x0005ebc8 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005ebcc BNE
        if S.R15 ~= S.R0 then S.pc = 0x5ec48 else S.pc = 0x5ebd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebc8] = 2

EsoDoom.AotBlocks[0x5ebd0] = function(S)
        -- 0x0005ebd0 BEQ
        if S.R22 == S.R0 then S.pc = 0x5ebdc else S.pc = 0x5ebd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebd0] = 1

EsoDoom.AotBlocks[0x5ebd4] = function(S)
        -- 0x0005ebd4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ec80 else S.pc = 0x5ebd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebd4] = 1

EsoDoom.AotBlocks[0x5ebd8] = function(S)
        -- 0x0005ebd8 SW
        S.mem[(S.R22 + (0))] = S.R20
        -- 0x0005ebdc LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005ebe0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ebe4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ebe8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005ebec LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005ebf0 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005ebf4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005ebf8 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ebfc LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005ec00 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005ec04 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005ec08 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ec0c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005ec10 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005ec14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebd8] = 16

EsoDoom.AotBlocks[0x5ebdc] = function(S)
        -- 0x0005ebdc LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005ebe0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ebe4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ebe8 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005ebec LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005ebf0 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005ebf4 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005ebf8 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ebfc LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005ec00 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005ec04 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005ec08 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ec0c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005ec10 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005ec14 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebdc] = 15

EsoDoom.AotBlocks[0x5ec18] = function(S)
        -- 0x0005ec18 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005ec1c BEQ
        if S.R15 == S.R14 then S.pc = 0x5ecc0 else S.pc = 0x5ec20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec18] = 2

EsoDoom.AotBlocks[0x5ec20] = function(S)
        -- 0x0005ec20 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5ec8c else S.pc = 0x5ec24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec20] = 1

EsoDoom.AotBlocks[0x5ec24] = function(S)
        -- 0x0005ec24 AUIPC
        S.R14 = 0x491c24
        -- 0x0005ec28 ADDI
        S.R14 = BitAnd((S.R14 + (-1748)), 0xFFFFFFFF)
        -- 0x0005ec2c ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005ec30 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005ec34 LW
        S.R25 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005ec38 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ec3c ADDI
        S.R18 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005ec40 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ec44 JAL
        S.pc = 0x5eb20
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec24] = 9

EsoDoom.AotBlocks[0x5ec48] = function(S)
        -- 0x0005ec48 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x0005ec4c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005ec50 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005ec54 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005ec58 JAL
        S.pc = 0x5ebd0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec48] = 5

EsoDoom.AotBlocks[0x5ec5c] = function(S)
        -- 0x0005ec5c LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ec60 ADDI
        S.R23 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005ec64 JAL
        S.pc = 0x5ead4
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec5c] = 3

EsoDoom.AotBlocks[0x5ec68] = function(S)
        -- 0x0005ec68 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005ec6c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ec70 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005ec74 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ec78 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0005ec7c BEQ
        if S.R22 == S.R0 then S.pc = 0x5ebdc else S.pc = 0x5ec80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec68] = 6

EsoDoom.AotBlocks[0x5ec80] = function(S)
        -- 0x0005ec80 ADDI
        S.R20 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005ec84 JAL
        S.pc = 0x5ebd8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec80] = 2

EsoDoom.AotBlocks[0x5ec88] = function(S)
        -- 0x0005ec88 BEQ
        if S.R24 == S.R0 then S.pc = 0x5ecf8 else S.pc = 0x5ec8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec88] = 1

EsoDoom.AotBlocks[0x5ec8c] = function(S)
        -- 0x0005ec8c LUI
        S.R25 = 0x10000000
        -- 0x0005ec90 ADDI
        S.R21 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ec94 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ec98 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ec9c ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005eca0 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eca4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eca8 JAL
        S.pc = 0x5eb20
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec8c] = 8

EsoDoom.AotBlocks[0x5ecac] = function(S)
        -- 0x0005ecac ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ecb0 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ecb4 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0005ecb8 ADDI
        S.R23 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005ecbc JAL
        S.pc = 0x5ead4
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecac] = 5

EsoDoom.AotBlocks[0x5ecc0] = function(S)
        -- 0x0005ecc0 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ecc4 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005ecc8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005eccc BNE
        if S.R14 ~= S.R13 then S.pc = 0x5ec88 else S.pc = 0x5ecd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecc0] = 4

EsoDoom.AotBlocks[0x5ecd0] = function(S)
        -- 0x0005ecd0 LUI
        S.R25 = 0x10000000
        -- 0x0005ecd4 ADDI
        S.R21 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ecd8 LBU
        do local a = S.R23 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ecdc ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ece0 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ece4 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005ece8 ADDI
        S.R23 = BitAnd((S.R23 + (2)), 0xFFFFFFFF)
        -- 0x0005ecec ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ecf0 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ecf4 JAL
        S.pc = 0x5eb20
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecd0] = 10

EsoDoom.AotBlocks[0x5ecf8] = function(S)
        -- 0x0005ecf8 LUI
        S.R25 = 0x20000000
        -- 0x0005ecfc ADDI
        S.R21 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005ed00 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed04 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ed08 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ed0c ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed10 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ed14 JAL
        S.pc = 0x5eb20
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecf8] = 8

EsoDoom.AotBlocks[0x5ed18] = function(S)
        -- 0x0005ed18 JAL
        S.pc = 0x5ea50
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed18] = 1

EsoDoom.AotBlocks[0x5ed1c] = function(S)
        -- 0x0005ed1c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005ed20 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005ed24 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005ed28 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ed2c BEQ
        if S.R14 == S.R0 then S.pc = 0x5ed64 else S.pc = 0x5ed30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed1c] = 5

EsoDoom.AotBlocks[0x5ed30] = function(S)
        -- 0x0005ed30 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005ed34 AUIPC
        S.R15 = 0x490d34
        -- 0x0005ed38 LW
        S.R15 = S.mem[(S.R15 + (1424))] or 0
        -- 0x0005ed3c BEQ
        if S.R12 == S.R0 then S.pc = 0x5ed78 else S.pc = 0x5ed40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed30] = 4

EsoDoom.AotBlocks[0x5ed40] = function(S)
        -- 0x0005ed40 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ed44 JALR
        do local t = S.R15 + (0); S.R1 = 0x5ed48; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed40] = 2

EsoDoom.AotBlocks[0x5ed64] = function(S)
        -- 0x0005ed64 ADDI
        S.R14 = BitAnd((S.R10 + (244)), 0xFFFFFFFF)
        -- 0x0005ed68 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005ed6c AUIPC
        S.R15 = 0x490d6c
        -- 0x0005ed70 LW
        S.R15 = S.mem[(S.R15 + (1368))] or 0
        -- 0x0005ed74 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5ed40 else S.pc = 0x5ed78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed64] = 5

EsoDoom.AotBlocks[0x5ed78] = function(S)
        -- 0x0005ed78 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ed7c AUIPC
        S.R12 = 0x65d7c
        -- 0x0005ed80 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x0005ed84 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ed88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ed8c JALR
        do local t = S.R15 + (0); S.R1 = 0x5ed90; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed78] = 6

EsoDoom.AotBlocks[0x5edb8] = function(S)
        -- 0x0005edb8 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0005edbc SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0005edc0 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0005edc4 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0005edc8 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0005edcc SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0005edd0 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0005edd4 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0005edd8 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0005eddc SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0005ede0 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0005ede4 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0005ede8 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0005edec SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005edf0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0005edf4 ADDI
        S.R23 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005edf8 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005edfc ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ee00 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ee04 ADDI
        S.R20 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0005ee08 ADDI
        S.R18 = BitAnd((S.R10 + (268)), 0xFFFFFFFF)
        -- 0x0005ee0c BEQ
        if S.R15 == S.R0 then S.pc = 0x5ee14 else S.pc = 0x5ee10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5edb8] = 22

EsoDoom.AotBlocks[0x5ee10] = function(S)
        -- 0x0005ee10 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ee14 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ef0c else S.pc = 0x5ee18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee10] = 2

EsoDoom.AotBlocks[0x5ee14] = function(S)
        -- 0x0005ee14 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ef0c else S.pc = 0x5ee18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee14] = 1

EsoDoom.AotBlocks[0x5ee18] = function(S)
        -- 0x0005ee18 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ee1c LW
        S.R9 = S.mem[(S.R22 + (0))] or 0
        -- 0x0005ee20 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ee24 ADDI
        S.R21 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ee28 BGEU
        if S.R24 >= S.R27 then S.pc = 0x5ee78 else S.pc = 0x5ee2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee18] = 5

EsoDoom.AotBlocks[0x5ee2c] = function(S)
        -- 0x0005ee2c BEQ
        if S.R23 == S.R0 then S.pc = 0x5ee78 else S.pc = 0x5ee30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee2c] = 1

EsoDoom.AotBlocks[0x5ee30] = function(S)
        -- 0x0005ee30 LW
        S.R15 = S.mem[(S.R20 + (224))] or 0
        -- 0x0005ee34 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005ee38 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ee3c ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ee40 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0005ee44 LW
        S.R26 = S.mem[(S.R18 + (0))] or 0
        -- 0x0005ee48 LW
        S.R25 = S.mem[(S.R18 + (4))] or 0
        -- 0x0005ee4c JALR
        do local t = S.R15 + (0); S.R1 = 0x5ee50; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee30] = 8

EsoDoom.AotBlocks[0x5ee70] = function(S)
        -- 0x0005ee70 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ee74 BLTU
        if S.R24 < S.R27 then S.pc = 0x5ee2c else S.pc = 0x5ee78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee70] = 2

EsoDoom.AotBlocks[0x5ee78] = function(S)
        -- 0x0005ee78 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005ee7c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005ee80 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005ee84 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005ee88 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005ee8c LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ee90 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ee94 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005ee98 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005ee9c LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005eea0 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005eea4 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005eea8 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eeac LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005eeb0 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005eeb4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee78] = 16

EsoDoom.AotBlocks[0x5eedc] = function(S)
        -- 0x0005eedc ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005eee0 LW
        S.R14 = S.mem[(S.R22 + (0))] or 0
        -- 0x0005eee4 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005eee8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005eeec SW
        S.mem[(S.R22 + (0))] = S.R14
        -- 0x0005eef0 LW
        S.R14 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0005eef4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ee70 else S.pc = 0x5eef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eedc] = 7

EsoDoom.AotBlocks[0x5eef8] = function(S)
        -- 0x0005eef8 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ef00 else S.pc = 0x5eefc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eef8] = 1

EsoDoom.AotBlocks[0x5eefc] = function(S)
        -- 0x0005eefc SW
        S.mem[(S.R22 + (0))] = S.R0
        -- 0x0005ef00 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x0005ef04 ADDI
        S.R24 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef08 JAL
        S.pc = 0x5ee78
        return
end
EsoDoom.AotBlockInsnCounts[0x5eefc] = 4

EsoDoom.AotBlocks[0x5ef00] = function(S)
        -- 0x0005ef00 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x0005ef04 ADDI
        S.R24 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef08 JAL
        S.pc = 0x5ee78
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef00] = 3

EsoDoom.AotBlocks[0x5ef0c] = function(S)
        -- 0x0005ef0c ADDI
        S.R27 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef10 JAL
        S.pc = 0x5ee18
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef0c] = 2

EsoDoom.AotBlocks[0x5ef38] = function(S)
        -- 0x0005ef38 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005ef3c AUIPC
        S.R16 = 0x490f3c
        -- 0x0005ef40 ADDI
        S.R16 = BitAnd((S.R16 + (676)), 0xFFFFFFFF)
        -- 0x0005ef44 JAL
        S.pc = 0x5edb8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef38] = 4

EsoDoom.AotBlocks[0x5ef48] = function(S)
        -- 0x0005ef48 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ef4c JAL
        S.pc = 0x5ef50
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef48] = 2

EsoDoom.AotBlocks[0x5ef50] = function(S)
        -- 0x0005ef50 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005ef54 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005ef58 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005ef5c JAL
        S.R1 = 0x5ef60
        S.pc = 0x5f218
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef50] = 4

EsoDoom.AotBlocks[0x5ef60] = function(S)
        -- 0x0005ef60 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ef64 JAL
        S.R1 = 0x5ef68
        S.pc = 0x611f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef60] = 2

EsoDoom.AotBlocks[0x5ef68] = function(S)
        -- 0x0005ef68 ADDI
        S.R10 = BitAnd((S.R10 + (-26)), 0xFFFFFFFF)
        -- 0x0005ef6c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005ef70 BLTU
        if S.R15 < S.R10 then S.pc = 0x5ef88 else S.pc = 0x5ef74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef68] = 3

EsoDoom.AotBlocks[0x5ef74] = function(S)
        -- 0x0005ef74 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ef78 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ef7c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ef80 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005ef84 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef74] = 5

EsoDoom.AotBlocks[0x5ef88] = function(S)
        -- 0x0005ef88 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ef8c ADDI
        S.R10 = BitAnd((S.R8 + (-9)), 0xFFFFFFFF)
        -- 0x0005ef90 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ef94 SLTIU
        S.R10 = (S.R10 < 0x5) and 1 or 0
        -- 0x0005ef98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005ef9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef88] = 6

EsoDoom.AotBlocks[0x5efa0] = function(S)
        -- 0x0005efa0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x0005efa4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005efa8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005efac ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005efb0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x0005efb4 BEQ
        if S.R11 == S.R12 then S.pc = 0x5f038 else S.pc = 0x5efb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efa0] = 6

EsoDoom.AotBlocks[0x5efb8] = function(S)
        -- 0x0005efb8 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005efbc BEQ
        if S.R11 == S.R12 then S.pc = 0x5efc8 else S.pc = 0x5efc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efb8] = 2

EsoDoom.AotBlocks[0x5efc0] = function(S)
        -- 0x0005efc0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005efc4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x80), 0xFFFFFFFF)
        -- 0x0005efc8 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005efcc ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005efd0 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005efd4 BGEU
        if S.R11 >= S.R12 then S.pc = 0x5effc else S.pc = 0x5efd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efc0] = 6

EsoDoom.AotBlocks[0x5efc8] = function(S)
        -- 0x0005efc8 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005efcc ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005efd0 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005efd4 BGEU
        if S.R11 >= S.R12 then S.pc = 0x5effc else S.pc = 0x5efd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efc8] = 4

EsoDoom.AotBlocks[0x5efd8] = function(S)
        -- 0x0005efd8 ADDI
        S.R12 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0005efdc ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005efe0 ADDI
        S.R11 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0005efe4 BLTU
        if S.R11 < S.R12 then S.pc = 0x5f0dc else S.pc = 0x5efe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efd8] = 4

EsoDoom.AotBlocks[0x5efe8] = function(S)
        -- 0x0005efe8 LUI
        S.R12 = 0xf000
        -- 0x0005efec ADDI
        S.R12 = BitAnd((S.R12 + (1190)), 0xFFFFFFFF)
        -- 0x0005eff0 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eff4 BGEU
        if S.R12 >= S.R13 then S.pc = 0x5f0b0 else S.pc = 0x5eff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efe8] = 4

EsoDoom.AotBlocks[0x5eff8] = function(S)
        -- 0x0005eff8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eff8] = 1

EsoDoom.AotBlocks[0x5effc] = function(S)
        -- 0x0005effc LUI
        S.R12 = 0xd000
        -- 0x0005f000 ADDI
        S.R12 = BitAnd((S.R12 + (-45)), 0xFFFFFFFF)
        -- 0x0005f004 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f008 BLTU
        if S.R12 < S.R13 then S.pc = 0x5eff8 else S.pc = 0x5f00c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5effc] = 4

EsoDoom.AotBlocks[0x5f00c] = function(S)
        -- 0x0005f00c ADDI
        S.R15 = BitAnd((S.R15 + (-176)), 0xFFFFFFFF)
        -- 0x0005f010 SLLI
        S.R13 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0005f014 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005f018 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f01c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005f020 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f024 AUIPC
        S.R14 = 0x47f024
        -- 0x0005f028 ADDI
        S.R14 = BitAnd((S.R14 + (-1356)), 0xFFFFFFFF)
        -- 0x0005f02c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005f030 LHU
        do local a = S.R15 + (-322); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0005f034 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f00c] = 11

EsoDoom.AotBlocks[0x5f038] = function(S)
        -- 0x0005f038 ADDI
        S.R12 = BitAnd((S.R0 + (158)), 0xFFFFFFFF)
        -- 0x0005f03c BGEU
        if S.R12 >= S.R14 then S.pc = 0x5f078 else S.pc = 0x5f040 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f038] = 2

EsoDoom.AotBlocks[0x5f040] = function(S)
        -- 0x0005f040 ADDI
        S.R14 = BitAnd((S.R14 + (35)), 0xFFFFFFFF)
        -- 0x0005f044 ADDI
        S.R11 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0005f048 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005f04c ADDI
        S.R12 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005f050 BLTU
        if S.R11 < S.R15 then S.pc = 0x5f08c else S.pc = 0x5f054 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f040] = 5

EsoDoom.AotBlocks[0x5f054] = function(S)
        -- 0x0005f054 ADDI
        S.R15 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0005f058 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f05c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005f060 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f064 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005f068 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f06c ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005f070 BLTU
        if S.R11 < S.R12 then S.pc = 0x5efd8 else S.pc = 0x5f074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f054] = 8

EsoDoom.AotBlocks[0x5f074] = function(S)
        -- 0x0005f074 JAL
        S.pc = 0x5effc
        return
end
EsoDoom.AotBlockInsnCounts[0x5f074] = 1

EsoDoom.AotBlocks[0x5f078] = function(S)
        -- 0x0005f078 ADDI
        S.R14 = BitAnd((S.R14 + (-126)), 0xFFFFFFFF)
        -- 0x0005f07c ADDI
        S.R11 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0005f080 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005f084 ADDI
        S.R12 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0005f088 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5f054 else S.pc = 0x5f08c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f078] = 5

EsoDoom.AotBlocks[0x5f08c] = function(S)
        -- 0x0005f08c ADDI
        S.R15 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005f090 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f094 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005f098 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f09c ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005f0a0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f0a4 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005f0a8 BLTU
        if S.R11 < S.R12 then S.pc = 0x5efd8 else S.pc = 0x5f0ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f08c] = 8

EsoDoom.AotBlocks[0x5f0ac] = function(S)
        -- 0x0005f0ac JAL
        S.pc = 0x5effc
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0ac] = 1

EsoDoom.AotBlocks[0x5f0b0] = function(S)
        -- 0x0005f0b0 ADDI
        S.R15 = BitAnd((S.R15 + (-208)), 0xFFFFFFFF)
        -- 0x0005f0b4 SLLI
        S.R13 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0005f0b8 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005f0bc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f0c0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005f0c4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f0c8 AUIPC
        S.R14 = 0x47d0c8
        -- 0x0005f0cc ADDI
        S.R14 = BitAnd((S.R14 + (-108)), 0xFFFFFFFF)
        -- 0x0005f0d0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005f0d4 LHU
        do local a = S.R15 + (-322); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R10 = h end
        -- 0x0005f0d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0b0] = 11

EsoDoom.AotBlocks[0x5f0dc] = function(S)
        -- 0x0005f0dc ADDI
        S.R15 = BitAnd((S.R15 + (95)), 0xFFFFFFFF)
        -- 0x0005f0e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005f0e4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f0e8 BLTU
        if S.R13 < S.R15 then S.pc = 0x5f12c else S.pc = 0x5f0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0dc] = 4

EsoDoom.AotBlocks[0x5f0e0] = function(S)
        -- 0x0005f0e0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005f0e4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f0e8 BLTU
        if S.R13 < S.R15 then S.pc = 0x5f12c else S.pc = 0x5f0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0e0] = 3

EsoDoom.AotBlocks[0x5f0ec] = function(S)
        -- 0x0005f0ec AUIPC
        S.R13 = 0x47d0ec
        -- 0x0005f0f0 ADDI
        S.R13 = BitAnd((S.R13 + (-176)), 0xFFFFFFFF)
        -- 0x0005f0f4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005f0f8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005f0fc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005f100 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005f104 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0ec] = 7

EsoDoom.AotBlocks[0x5f12c] = function(S)
        -- 0x0005f12c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f130 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f12c] = 2

EsoDoom.AotBlocks[0x5f218] = function(S)
        -- 0x0005f218 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005f21c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005f220 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0005f224 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005f228 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f22c ADDI
        S.R8 = BitAnd((S.R11 + (298)), 0xFFFFFFFF)
        -- 0x0005f230 BEQ
        if S.R11 == S.R0 then S.pc = 0x5f294 else S.pc = 0x5f234 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f218] = 7

EsoDoom.AotBlocks[0x5f234] = function(S)
        -- 0x0005f234 AUIPC
        S.R11 = 0x6b234
        -- 0x0005f238 ADDI
        S.R11 = BitAnd((S.R11 + (-1812)), 0xFFFFFFFF)
        -- 0x0005f23c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f240 JAL
        S.R1 = 0x5f244
        S.pc = 0x54b38
        return
end
EsoDoom.AotBlockInsnCounts[0x5f234] = 4

EsoDoom.AotBlocks[0x5f244] = function(S)
        -- 0x0005f244 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f264 else S.pc = 0x5f248 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f244] = 1

EsoDoom.AotBlocks[0x5f248] = function(S)
        -- 0x0005f248 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f24c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f250 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f254 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f258 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f25c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f260 JAL
        S.pc = 0x5efa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f248] = 7

EsoDoom.AotBlocks[0x5f250] = function(S)
        -- 0x0005f250 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f254 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f258 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f25c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f260 JAL
        S.pc = 0x5efa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f250] = 5

EsoDoom.AotBlocks[0x5f264] = function(S)
        -- 0x0005f264 AUIPC
        S.R11 = 0x6b264
        -- 0x0005f268 ADDI
        S.R11 = BitAnd((S.R11 + (-1856)), 0xFFFFFFFF)
        -- 0x0005f26c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f270 JAL
        S.R1 = 0x5f274
        S.pc = 0x54b38
        return
end
EsoDoom.AotBlockInsnCounts[0x5f264] = 4

EsoDoom.AotBlocks[0x5f274] = function(S)
        -- 0x0005f274 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f2a0 else S.pc = 0x5f278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f274] = 1

EsoDoom.AotBlocks[0x5f278] = function(S)
        -- 0x0005f278 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f27c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f280 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f284 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f288 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005f28c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f290 JAL
        S.pc = 0x5efa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f278] = 7

EsoDoom.AotBlocks[0x5f294] = function(S)
        -- 0x0005f294 AUIPC
        S.R8 = 0x491294
        -- 0x0005f298 ADDI
        S.R8 = BitAnd((S.R8 + (118)), 0xFFFFFFFF)
        -- 0x0005f29c JAL
        S.pc = 0x5f234
        return
end
EsoDoom.AotBlockInsnCounts[0x5f294] = 3

EsoDoom.AotBlocks[0x5f2a0] = function(S)
        -- 0x0005f2a0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f2a4 AUIPC
        S.R11 = 0x6b2a4
        -- 0x0005f2a8 ADDI
        S.R11 = BitAnd((S.R11 + (-1912)), 0xFFFFFFFF)
        -- 0x0005f2ac JAL
        S.R1 = 0x5f2b0
        S.pc = 0x54b38
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2a0] = 4

EsoDoom.AotBlocks[0x5f2b0] = function(S)
        -- 0x0005f2b0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f2c0 else S.pc = 0x5f2b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2b0] = 1

EsoDoom.AotBlocks[0x5f2b4] = function(S)
        -- 0x0005f2b4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f2b8 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005f2bc JAL
        S.pc = 0x5f250
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2b4] = 3

EsoDoom.AotBlocks[0x5f2c0] = function(S)
        -- 0x0005f2c0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f2c4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f2c8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f2cc LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f2d0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f2d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2c0] = 6

EsoDoom.AotBlocks[0x5f2d8] = function(S)
        -- 0x0005f2d8 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005f2dc ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f2e0 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005f2e4 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x0005f2e8 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f2ec SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x0005f2f0 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x0005f2f4 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f2f8 ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005f2fc ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005f300 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f304 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x0005f308 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0005f30c SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x0005f310 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x0005f314 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005f318 JAL
        S.R1 = 0x5f31c
        S.pc = 0x5f648
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2d8] = 17

EsoDoom.AotBlocks[0x5f314] = function(S)
        -- 0x0005f314 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005f318 JAL
        S.R1 = 0x5f31c
        S.pc = 0x5f648
        return
end
EsoDoom.AotBlockInsnCounts[0x5f314] = 2

EsoDoom.AotBlocks[0x5f31c] = function(S)
        -- 0x0005f31c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f320 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005f324 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f31c] = 3

EsoDoom.AotBlocks[0x5f328] = function(S)
        -- 0x0005f328 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f32c BEQ
        if S.R11 == S.R15 then S.pc = 0x5f434 else S.pc = 0x5f330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f328] = 2

EsoDoom.AotBlocks[0x5f330] = function(S)
        -- 0x0005f330 LHU
        do local a = S.R12 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005f334 LW
        S.R16 = S.mem[(S.R12 + (48))] or 0
        -- 0x0005f338 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f33c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0005f340 SH
        do local a = S.R12 + (12)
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
        -- 0x0005f344 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005f348 BEQ
        if S.R16 == S.R0 then S.pc = 0x5f3d4 else S.pc = 0x5f34c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f330] = 7

EsoDoom.AotBlocks[0x5f34c] = function(S)
        -- 0x0005f34c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f350 LW
        S.R11 = S.mem[(S.R12 + (52))] or 0
        -- 0x0005f354 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f37c else S.pc = 0x5f358 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f34c] = 3

EsoDoom.AotBlocks[0x5f358] = function(S)
        -- 0x0005f358 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f35c ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f360 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005f364 SB
        do local a = S.R13 + (-1)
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
        -- 0x0005f368 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f36c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005f370 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0005f374 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f378 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f358] = 9

EsoDoom.AotBlocks[0x5f374] = function(S)
        -- 0x0005f374 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f378 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f374] = 2

EsoDoom.AotBlocks[0x5f37c] = function(S)
        -- 0x0005f37c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005f380 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f384 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005f388 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005f38c SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005f390 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f394 JAL
        S.R1 = 0x5f398
        S.pc = 0x61114
        return
end
EsoDoom.AotBlockInsnCounts[0x5f37c] = 7

EsoDoom.AotBlocks[0x5f398] = function(S)
        -- 0x0005f398 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f39c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f3a0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f3a4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f43c else S.pc = 0x5f3a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f398] = 4

EsoDoom.AotBlocks[0x5f3a8] = function(S)
        -- 0x0005f3a8 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f3ac ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f3b0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005f3b4 SB
        do local a = S.R13 + (-1)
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
        -- 0x0005f3b8 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f3bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005f3c0 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0005f3c4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f3c8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f3cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f3d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3a8] = 11

EsoDoom.AotBlocks[0x5f3c4] = function(S)
        -- 0x0005f3c4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f3c8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f3cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f3d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3c4] = 4

EsoDoom.AotBlocks[0x5f3d4] = function(S)
        -- 0x0005f3d4 LW
        S.R10 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005f3d8 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f3dc BEQ
        if S.R10 == S.R0 then S.pc = 0x5f3ec else S.pc = 0x5f3e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3d4] = 3

EsoDoom.AotBlocks[0x5f3e0] = function(S)
        -- 0x0005f3e0 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5f3ec else S.pc = 0x5f3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3e0] = 1

EsoDoom.AotBlocks[0x5f3e4] = function(S)
        -- 0x0005f3e4 LBU
        do local a = S.R15 + (-1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005f3e8 BEQ
        if S.R10 == S.R14 then S.pc = 0x5f420 else S.pc = 0x5f3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3e4] = 2

EsoDoom.AotBlocks[0x5f3ec] = function(S)
        -- 0x0005f3ec ADDI
        S.R6 = BitAnd((S.R12 + (64)), 0xFFFFFFFF)
        -- 0x0005f3f0 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005f3f4 ADDI
        S.R16 = BitAnd((S.R12 + (66)), 0xFFFFFFFF)
        -- 0x0005f3f8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f3fc SW
        S.mem[(S.R12 + (4))] = S.R10
        -- 0x0005f400 SW
        S.mem[(S.R12 + (60))] = S.R13
        -- 0x0005f404 SW
        S.mem[(S.R12 + (56))] = S.R15
        -- 0x0005f408 SB
        do local a = S.R12 + (66)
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
        -- 0x0005f40c SW
        S.mem[(S.R12 + (48))] = S.R6
        -- 0x0005f410 SW
        S.mem[(S.R12 + (52))] = S.R17
        -- 0x0005f414 SW
        S.mem[(S.R12 + (0))] = S.R16
        -- 0x0005f418 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f41c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3ec] = 13

EsoDoom.AotBlocks[0x5f420] = function(S)
        -- 0x0005f420 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005f424 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005f428 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005f42c SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x0005f430 JAL
        S.pc = 0x5f374
        return
end
EsoDoom.AotBlockInsnCounts[0x5f420] = 5

EsoDoom.AotBlocks[0x5f434] = function(S)
        -- 0x0005f434 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f438 JAL
        S.pc = 0x5f374
        return
end
EsoDoom.AotBlockInsnCounts[0x5f434] = 2

EsoDoom.AotBlocks[0x5f43c] = function(S)
        -- 0x0005f43c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f440 JAL
        S.pc = 0x5f3c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f43c] = 2

EsoDoom.AotBlocks[0x5f444] = function(S)
        -- 0x0005f444 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f448 LW
        S.R11 = S.mem[(S.R11 + (48))] or 0
        -- 0x0005f44c BEQ
        if S.R11 == S.R0 then S.pc = 0x5f4d0 else S.pc = 0x5f450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f444] = 3

EsoDoom.AotBlocks[0x5f450] = function(S)
        -- 0x0005f450 ADDI
        S.R14 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x0005f454 BEQ
        if S.R11 == S.R14 then S.pc = 0x5f494 else S.pc = 0x5f458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f450] = 2

EsoDoom.AotBlocks[0x5f458] = function(S)
        -- 0x0005f458 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005f45c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005f460 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f464 JAL
        S.R1 = 0x5f468
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x5f458] = 4

EsoDoom.AotBlocks[0x5f468] = function(S)
        -- 0x0005f468 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f46c LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x0005f470 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x0005f474 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0005f478 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f4b4 else S.pc = 0x5f47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f468] = 5

EsoDoom.AotBlocks[0x5f47c] = function(S)
        -- 0x0005f47c LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0005f480 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f484 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f488 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f48c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f490 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f47c] = 6

EsoDoom.AotBlocks[0x5f484] = function(S)
        -- 0x0005f484 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f488 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f48c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005f490 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f484] = 4

EsoDoom.AotBlocks[0x5f494] = function(S)
        -- 0x0005f494 LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x0005f498 SW
        S.mem[(S.R15 + (48))] = S.R0
        -- 0x0005f49c SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0005f4a0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f4d0 else S.pc = 0x5f4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f494] = 4

EsoDoom.AotBlocks[0x5f4a4] = function(S)
        -- 0x0005f4a4 LW
        S.R14 = S.mem[(S.R15 + (56))] or 0
        -- 0x0005f4a8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f4ac SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f4b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4a4] = 4

EsoDoom.AotBlocks[0x5f4ac] = function(S)
        -- 0x0005f4ac SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0005f4b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4ac] = 2

EsoDoom.AotBlocks[0x5f4b4] = function(S)
        -- 0x0005f4b4 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0005f4b8 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005f4bc SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005f4c0 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x20), 0xFFFFFFFF)
        -- 0x0005f4c4 SH
        do local a = S.R15 + (12)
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
        -- 0x0005f4c8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f4cc JAL
        S.pc = 0x5f484
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4b4] = 7

EsoDoom.AotBlocks[0x5f4d0] = function(S)
        -- 0x0005f4d0 LHU
        do local a = S.R15 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R13 = h end
        -- 0x0005f4d4 LW
        S.R14 = S.mem[(S.R15 + (16))] or 0
        -- 0x0005f4d8 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x0005f4dc ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x20), 0xFFFFFFFF)
        -- 0x0005f4e0 SH
        do local a = S.R15 + (12)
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
        -- 0x0005f4e4 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f4e8 JAL
        S.pc = 0x5f4ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4d0] = 7

EsoDoom.AotBlocks[0x5f4ec] = function(S)
        -- 0x0005f4ec ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0005f4f0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005f4f4 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0005f4f8 ADDI
        S.R18 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f4fc ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f500 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f504 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f508 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005f50c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0005f510 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0005f514 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0005f518 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0005f51c ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f520 ADDI
        S.R23 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f524 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f528 JAL
        S.R1 = 0x5f52c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x5f4ec] = 16

EsoDoom.AotBlocks[0x5f52c] = function(S)
        -- 0x0005f52c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f530 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f5e4 else S.pc = 0x5f534 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f52c] = 2

EsoDoom.AotBlocks[0x5f534] = function(S)
        -- 0x0005f534 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0005f538 LW
        S.R9 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005f53c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0005f540 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0005f544 LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f548 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f54c ADDI
        S.R21 = BitAnd((S.R8 + (64)), 0xFFFFFFFF)
        -- 0x0005f550 BGEU
        if S.R9 >= S.R10 then S.pc = 0x5f5b0 else S.pc = 0x5f554 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f534] = 8

EsoDoom.AotBlocks[0x5f554] = function(S)
        -- 0x0005f554 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f558 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005f55c JAL
        S.R1 = 0x5f560
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x5f554] = 3

EsoDoom.AotBlocks[0x5f560] = function(S)
        -- 0x0005f560 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f564 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x0005f568 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005f56c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0005f570 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005f574 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f578 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f57c BEQ
        if S.R14 == S.R0 then S.pc = 0x5f60c else S.pc = 0x5f580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f560] = 8

EsoDoom.AotBlocks[0x5f580] = function(S)
        -- 0x0005f580 BEQ
        if S.R14 == S.R21 then S.pc = 0x5f588 else S.pc = 0x5f584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f580] = 1

EsoDoom.AotBlocks[0x5f584] = function(S)
        -- 0x0005f584 JAL
        S.R1 = 0x5f588
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x5f584] = 1

EsoDoom.AotBlocks[0x5f588] = function(S)
        -- 0x0005f588 LW
        S.R15 = S.mem[(S.R8 + (60))] or 0
        -- 0x0005f58c SW
        S.mem[(S.R8 + (48))] = S.R0
        -- 0x0005f590 ADD
        S.R18 = BitAnd((S.R18 + S.R9), 0xFFFFFFFF)
        -- 0x0005f594 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005f598 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f60c else S.pc = 0x5f59c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f588] = 5

EsoDoom.AotBlocks[0x5f59c] = function(S)
        -- 0x0005f59c LW
        S.R11 = S.mem[(S.R8 + (56))] or 0
        -- 0x0005f5a0 SUB
        S.R22 = BitAnd((S.R22 - S.R9), 0xFFFFFFFF)
        -- 0x0005f5a4 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005f5a8 SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x0005f5ac BLTU
        if S.R15 < S.R22 then S.pc = 0x5f554 else S.pc = 0x5f5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f59c] = 5

EsoDoom.AotBlocks[0x5f5b0] = function(S)
        -- 0x0005f5b0 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f5b4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005f5b8 JAL
        S.R1 = 0x5f5bc
        S.pc = 0x54984
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5b0] = 3

EsoDoom.AotBlocks[0x5f5bc] = function(S)
        -- 0x0005f5bc LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005f5c0 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005f5c4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005f5c8 SUB
        S.R14 = BitAnd((S.R14 - S.R22), 0xFFFFFFFF)
        -- 0x0005f5cc ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x0005f5d0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f5d4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f5d8 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005f5dc SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0005f5e0 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005f5e4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005f5e8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005f5ec LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005f5f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005f5f4 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f5f8 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f5fc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005f600 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f604 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0005f608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5bc] = 20

EsoDoom.AotBlocks[0x5f5e4] = function(S)
        -- 0x0005f5e4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005f5e8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005f5ec LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005f5f0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005f5f4 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f5f8 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f5fc ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005f600 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f604 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0005f608 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f5e4] = 10

EsoDoom.AotBlocks[0x5f60c] = function(S)
        -- 0x0005f60c LHU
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
        -- 0x0005f610 LW
        S.R14 = S.mem[(S.R8 + (16))] or 0
        -- 0x0005f614 ADD
        S.R10 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x0005f618 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x20), 0xFFFFFFFF)
        -- 0x0005f61c SUB
        S.R10 = BitAnd((S.R10 - S.R22), 0xFFFFFFFF)
        -- 0x0005f620 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x0005f624 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005f628 SH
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
        -- 0x0005f62c SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0005f630 JAL
        S.R1 = 0x5f634
        S.pc = 0x63448
        return
end
EsoDoom.AotBlockInsnCounts[0x5f60c] = 10

EsoDoom.AotBlocks[0x5f634] = function(S)
        -- 0x0005f634 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f638 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005f63c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f640 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f644 JAL
        S.pc = 0x5f5e4
        return
end
EsoDoom.AotBlockInsnCounts[0x5f634] = 5

EsoDoom.AotBlocks[0x5f648] = function(S)
        -- 0x0005f648 ADDI
        S.R2 = BitAnd((S.R2 + (-336)), 0xFFFFFFFF)
        -- 0x0005f64c SW
        S.mem[(S.R2 + (328))] = S.R8
        -- 0x0005f650 SW
        S.mem[(S.R2 + (312))] = S.R20
        -- 0x0005f654 SW
        S.mem[(S.R2 + (304))] = S.R22
        -- 0x0005f658 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f65c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f660 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f664 ADDI
        S.R10 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005f668 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005f66c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f670 SW
        S.mem[(S.R2 + (288))] = S.R26
        -- 0x0005f674 SW
        S.mem[(S.R2 + (332))] = S.R1
        -- 0x0005f678 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005f67c JAL
        S.R1 = 0x5f680
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f648] = 14

EsoDoom.AotBlocks[0x5f680] = function(S)
        -- 0x0005f680 BEQ
        if S.R8 == S.R0 then S.pc = 0x5f690 else S.pc = 0x5f684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f680] = 1

EsoDoom.AotBlocks[0x5f684] = function(S)
        -- 0x0005f684 LW
        S.R15 = S.mem[(S.R8 + (52))] or 0
        -- 0x0005f688 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5f690 else S.pc = 0x5f68c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f684] = 2

EsoDoom.AotBlocks[0x5f68c] = function(S)
        -- 0x0005f68c JAL
        S.pc = 0x60b80
        return
end
EsoDoom.AotBlockInsnCounts[0x5f68c] = 1

EsoDoom.AotBlocks[0x5f690] = function(S)
        -- 0x0005f690 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005f694 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005f698 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005f69c BEQ
        if S.R13 == S.R0 then S.pc = 0x5fa6c else S.pc = 0x5f6a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f690] = 4

EsoDoom.AotBlocks[0x5f6a0] = function(S)
        -- 0x0005f6a0 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005f6a4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60630 else S.pc = 0x5f6a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6a0] = 2

EsoDoom.AotBlocks[0x5f6a8] = function(S)
        -- 0x0005f6a8 LUI
        S.R13 = 0xffffe000
        -- 0x0005f6ac ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f6b0 LUI
        S.R12 = 0x2000
        -- 0x0005f6b4 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0005f6b8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0005f6bc SW
        S.mem[(S.R20 + (100))] = S.R14
        -- 0x0005f6c0 SH
        do local a = S.R20 + (12)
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
        -- 0x0005f6c4 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f6c8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6d0 else S.pc = 0x5f6cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6a8] = 9

EsoDoom.AotBlocks[0x5f6c4] = function(S)
        -- 0x0005f6c4 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005f6c8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6d0 else S.pc = 0x5f6cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6c4] = 2

EsoDoom.AotBlocks[0x5f6cc] = function(S)
        -- 0x0005f6cc JAL
        S.pc = 0x60e40
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6cc] = 1

EsoDoom.AotBlocks[0x5f6d0] = function(S)
        -- 0x0005f6d0 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005f6d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005f6d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f93c else S.pc = 0x5f6dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6d0] = 3

EsoDoom.AotBlocks[0x5f6d4] = function(S)
        -- 0x0005f6d4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005f6d8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f93c else S.pc = 0x5f6dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6d4] = 2

EsoDoom.AotBlocks[0x5f6dc] = function(S)
        -- 0x0005f6dc LW
        S.R14 = S.mem[(S.R20 + (16))] or 0
        -- 0x0005f6e0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5f93c else S.pc = 0x5f6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6dc] = 2

EsoDoom.AotBlocks[0x5f6e4] = function(S)
        -- 0x0005f6e4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0005f6e8 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005f6ec BEQ
        if S.R14 == S.R13 then S.pc = 0x5f960 else S.pc = 0x5f6f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6e4] = 3

EsoDoom.AotBlocks[0x5f6f0] = function(S)
        -- 0x0005f6f0 SW
        S.mem[(S.R2 + (308))] = S.R21
        -- 0x0005f6f4 ADDI
        S.R21 = BitAnd((S.R2 + (108)), 0xFFFFFFFF)
        -- 0x0005f6f8 SW
        S.mem[(S.R2 + (324))] = S.R9
        -- 0x0005f6fc SW
        S.mem[(S.R2 + (320))] = S.R18
        -- 0x0005f700 SW
        S.mem[(S.R2 + (316))] = S.R19
        -- 0x0005f704 SW
        S.mem[(S.R2 + (300))] = S.R23
        -- 0x0005f708 SW
        S.mem[(S.R2 + (284))] = S.R27
        -- 0x0005f70c SW
        S.mem[(S.R2 + (12))] = S.R20
        -- 0x0005f710 SW
        S.mem[(S.R2 + (296))] = S.R24
        -- 0x0005f714 SW
        S.mem[(S.R2 + (292))] = S.R25
        -- 0x0005f718 SW
        S.mem[(S.R2 + (104))] = S.R0
        -- 0x0005f71c SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f720 SW
        S.mem[(S.R2 + (96))] = S.R21
        -- 0x0005f724 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005f728 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x0005f72c SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x0005f730 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x0005f734 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005f738 AUIPC
        S.R9 = 0x491738
        -- 0x0005f73c ADDI
        S.R9 = BitAnd((S.R9 + (-1368)), 0xFFFFFFFF)
        -- 0x0005f740 ADDI
        S.R19 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x0005f744 AUIPC
        S.R23 = 0x480744
        -- 0x0005f748 ADDI
        S.R23 = BitAnd((S.R23 + (-536)), 0xFFFFFFFF)
        -- 0x0005f74c ADDI
        S.R18 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005f750 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f754 ADDI
        S.R25 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f758 LW
        S.R22 = S.mem[(S.R9 + (228))] or 0
        -- 0x0005f75c JAL
        S.R1 = 0x5f760
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5f6f0] = 28

EsoDoom.AotBlocks[0x5f754] = function(S)
        -- 0x0005f754 ADDI
        S.R25 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f758 LW
        S.R22 = S.mem[(S.R9 + (228))] or 0
        -- 0x0005f75c JAL
        S.R1 = 0x5f760
        S.pc = 0x54348
        return
end
EsoDoom.AotBlockInsnCounts[0x5f754] = 3

EsoDoom.AotBlocks[0x5f760] = function(S)
        -- 0x0005f760 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f764 ADDI
        S.R14 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005f768 ADDI
        S.R12 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f76c ADDI
        S.R11 = BitAnd((S.R2 + (72)), 0xFFFFFFFF)
        -- 0x0005f770 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f774 JALR
        do local t = S.R22 + (0); S.R1 = 0x5f778; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f760] = 6

EsoDoom.AotBlocks[0x5f7b8] = function(S)
        -- 0x0005f7b8 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x0005f7bc ADDI
        S.R15 = BitAnd((S.R12 + (-32)), 0xFFFFFFFF)
        -- 0x0005f7c0 BLTU
        if S.R24 < S.R15 then S.pc = 0x5f80c else S.pc = 0x5f7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7b8] = 3

EsoDoom.AotBlocks[0x5f7bc] = function(S)
        -- 0x0005f7bc ADDI
        S.R15 = BitAnd((S.R12 + (-32)), 0xFFFFFFFF)
        -- 0x0005f7c0 BLTU
        if S.R24 < S.R15 then S.pc = 0x5f80c else S.pc = 0x5f7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7bc] = 2

EsoDoom.AotBlocks[0x5f7c4] = function(S)
        -- 0x0005f7c4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005f7c8 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x0005f7cc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005f7d0 ADD
        S.R15 = BitAnd((S.R15 + S.R23), 0xFFFFFFFF)
        -- 0x0005f7d4 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f7c4] = 5

EsoDoom.AotBlocks[0x5f80c] = function(S)
        -- 0x0005f80c ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f810 ADDI
        S.R6 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f814 BEQ
        if S.R12 == S.R0 then S.pc = 0x5fa30 else S.pc = 0x5f818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f80c] = 3

EsoDoom.AotBlocks[0x5f818] = function(S)
        -- 0x0005f818 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f81c SB
        do local a = S.R2 + (172)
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
        -- 0x0005f820 SB
        do local a = S.R2 + (67)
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
        -- 0x0005f824 ADDI
        S.R25 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f828 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005f82c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f830 ADDI
        S.R28 = BitAnd((S.R2 + (172)), 0xFFFFFFFF)
        -- 0x0005f834 LW
        S.R10 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f838 LW
        S.R11 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005f83c ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005f840 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f844 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f848 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5f8c0 else S.pc = 0x5f84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f818] = 13

EsoDoom.AotBlocks[0x5f834] = function(S)
        -- 0x0005f834 LW
        S.R10 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005f838 LW
        S.R11 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005f83c ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005f840 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f844 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f848 BNE
        if S.R31 ~= S.R0 then S.pc = 0x5f8c0 else S.pc = 0x5f84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f834] = 6

EsoDoom.AotBlocks[0x5f84c] = function(S)
        -- 0x0005f84c SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x0005f850 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x604f0 else S.pc = 0x5f854 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f84c] = 2

EsoDoom.AotBlocks[0x5f854] = function(S)
        -- 0x0005f854 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005f858 BEQ
        if S.R11 == S.R0 then S.pc = 0x5f8c8 else S.pc = 0x5f85c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f854] = 2

EsoDoom.AotBlocks[0x5f85c] = function(S)
        -- 0x0005f85c ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f860 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005f864 ADDI
        S.R11 = BitAnd((S.R2 + (67)), 0xFFFFFFFF)
        -- 0x0005f868 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005f86c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f870 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f874 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f878 SW
        S.mem[(S.R27 + (4))] = S.R15
        -- 0x0005f87c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f880 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f884 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f888 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f88c BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5faa0 else S.pc = 0x5f890 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f85c] = 13

EsoDoom.AotBlocks[0x5f864] = function(S)
        -- 0x0005f864 ADDI
        S.R11 = BitAnd((S.R2 + (67)), 0xFFFFFFFF)
        -- 0x0005f868 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005f86c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f870 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f874 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f878 SW
        S.mem[(S.R27 + (4))] = S.R15
        -- 0x0005f87c SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f880 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f884 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f888 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f88c BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5faa0 else S.pc = 0x5f890 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f864] = 11

EsoDoom.AotBlocks[0x5f890] = function(S)
        -- 0x0005f890 BEQ
        if S.R30 == S.R0 then S.pc = 0x5f8c0 else S.pc = 0x5f894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f890] = 1

EsoDoom.AotBlocks[0x5f894] = function(S)
        -- 0x0005f894 ADDI
        S.R11 = BitAnd((S.R2 + (68)), 0xFFFFFFFF)
        -- 0x0005f898 SW
        S.mem[(S.R27 + (0))] = S.R11
        -- 0x0005f89c ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005f8a0 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005f8a4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f8a8 SW
        S.mem[(S.R27 + (4))] = S.R11
        -- 0x0005f8ac SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f8b0 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f8b4 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f8b8 ADDI
        S.R27 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f8bc BLT
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60444 else S.pc = 0x5f8c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f894] = 11

EsoDoom.AotBlocks[0x5f8c0] = function(S)
        -- 0x0005f8c0 ADDI
        S.R11 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005f8c4 BEQ
        if S.R31 == S.R11 then S.pc = 0x60130 else S.pc = 0x5f8c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8c0] = 2

EsoDoom.AotBlocks[0x5f8c8] = function(S)
        -- 0x0005f8c8 SUB
        S.R22 = BitAnd((S.R13 - S.R29), 0xFFFFFFFF)
        -- 0x0005f8cc BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x6026c else S.pc = 0x5f8d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8c8] = 2

EsoDoom.AotBlocks[0x5f8d0] = function(S)
        -- 0x0005f8d0 ADD
        S.R12 = BitAnd((S.R29 + S.R12), 0xFFFFFFFF)
        -- 0x0005f8d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005f8d8 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005f8dc SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005f8e0 SW
        S.mem[(S.R27 + (0))] = S.R28
        -- 0x0005f8e4 SW
        S.mem[(S.R27 + (4))] = S.R29
        -- 0x0005f8e8 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f8ec ADDI
        S.R15 = BitAnd((S.R27 + (8)), 0xFFFFFFFF)
        -- 0x0005f8f0 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60388 else S.pc = 0x5f8f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8d0] = 9

EsoDoom.AotBlocks[0x5f8f4] = function(S)
        -- 0x0005f8f4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x0005f8f8 BEQ
        if S.R6 == S.R0 then S.pc = 0x5f904 else S.pc = 0x5f8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8f4] = 2

EsoDoom.AotBlocks[0x5f8fc] = function(S)
        -- 0x0005f8fc SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x0005f900 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fafc else S.pc = 0x5f904 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f8fc] = 2

EsoDoom.AotBlocks[0x5f904] = function(S)
        -- 0x0005f904 BGE
        do local a = S.R17; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f90c else S.pc = 0x5f908 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f904] = 1

EsoDoom.AotBlocks[0x5f908] = function(S)
        -- 0x0005f908 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005f90c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f910 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0005f914 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005f918 BNE
        if S.R12 ~= S.R0 then S.pc = 0x603b8 else S.pc = 0x5f91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f908] = 5

EsoDoom.AotBlocks[0x5f90c] = function(S)
        -- 0x0005f90c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f910 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x0005f914 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005f918 BNE
        if S.R12 ~= S.R0 then S.pc = 0x603b8 else S.pc = 0x5f91c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f90c] = 4

EsoDoom.AotBlocks[0x5f91c] = function(S)
        -- 0x0005f91c LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f920 SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005f924 BEQ
        if S.R15 == S.R0 then S.pc = 0x5f934 else S.pc = 0x5f928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f91c] = 3

EsoDoom.AotBlocks[0x5f928] = function(S)
        -- 0x0005f928 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005f92c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f930 JAL
        S.R1 = 0x5f934
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x5f928] = 3

EsoDoom.AotBlocks[0x5f934] = function(S)
        -- 0x0005f934 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005f938 JAL
        S.pc = 0x5f754
        return
end
EsoDoom.AotBlockInsnCounts[0x5f934] = 2

EsoDoom.AotBlocks[0x5f93c] = function(S)
        -- 0x0005f93c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f940 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f944 JAL
        S.R1 = 0x5f948
        S.pc = 0x53704
        return
end
EsoDoom.AotBlockInsnCounts[0x5f93c] = 3

EsoDoom.AotBlocks[0x5f948] = function(S)
        -- 0x0005f948 BEQ
        if S.R10 == S.R0 then S.pc = 0x5f950 else S.pc = 0x5f94c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f948] = 1

EsoDoom.AotBlocks[0x5f94c] = function(S)
        -- 0x0005f94c JAL
        S.pc = 0x60e5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5f94c] = 1

EsoDoom.AotBlocks[0x5f950] = function(S)
        -- 0x0005f950 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005f954 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005f958 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x1a)
        -- 0x0005f95c BNE
        if S.R14 ~= S.R13 then S.pc = 0x5f6f0 else S.pc = 0x5f960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f950] = 4

EsoDoom.AotBlocks[0x5f960] = function(S)
        -- 0x0005f960 LH
        do local a = S.R20 + (14); local m = a % 4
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
        -- 0x0005f964 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f6f0 else S.pc = 0x5f968 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f960] = 2

EsoDoom.AotBlocks[0x5f968] = function(S)
        -- 0x0005f968 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005f96c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005f970 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5f980 else S.pc = 0x5f974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f968] = 3

EsoDoom.AotBlocks[0x5f974] = function(S)
        -- 0x0005f974 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005f978 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5f980 else S.pc = 0x5f97c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f974] = 2

EsoDoom.AotBlocks[0x5f97c] = function(S)
        -- 0x0005f97c JAL
        S.pc = 0x60d18
        return
end
EsoDoom.AotBlockInsnCounts[0x5f97c] = 1

EsoDoom.AotBlocks[0x5f980] = function(S)
        -- 0x0005f980 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005f984 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005f988 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005f98c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f990 JAL
        S.R1 = 0x5f994
        S.pc = 0x60ea8
        return
end
EsoDoom.AotBlockInsnCounts[0x5f980] = 5

EsoDoom.AotBlocks[0x5f994] = function(S)
        -- 0x0005f994 LW
        S.R1 = S.mem[(S.R2 + (332))] or 0
        -- 0x0005f998 LW
        S.R8 = S.mem[(S.R2 + (328))] or 0
        -- 0x0005f99c SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005f9a0 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005f9a4 LW
        S.R20 = S.mem[(S.R2 + (312))] or 0
        -- 0x0005f9a8 LW
        S.R22 = S.mem[(S.R2 + (304))] or 0
        -- 0x0005f9ac LW
        S.R26 = S.mem[(S.R2 + (288))] or 0
        -- 0x0005f9b0 ADDI
        S.R2 = BitAnd((S.R2 + (336)), 0xFFFFFFFF)
        -- 0x0005f9b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f994] = 9

EsoDoom.AotBlocks[0x5fa30] = function(S)
        -- 0x0005fa30 LW
        S.R15 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fa34 LW
        S.R20 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fa38 BEQ
        if S.R15 == S.R0 then S.pc = 0x5fa40 else S.pc = 0x5fa3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa30] = 3

EsoDoom.AotBlocks[0x5fa3c] = function(S)
        -- 0x0005fa3c JAL
        S.pc = 0x60dbc
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa3c] = 1

EsoDoom.AotBlocks[0x5fa40] = function(S)
        -- 0x0005fa40 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005fa44 SW
        S.mem[(S.R2 + (100))] = S.R0
        -- 0x0005fa48 JAL
        S.pc = 0x603e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa40] = 3

EsoDoom.AotBlocks[0x5fa6c] = function(S)
        -- 0x0005fa6c ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005fa70 BEQ
        if S.R13 == S.R0 then S.pc = 0x5fd7c else S.pc = 0x5fa74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa6c] = 2

EsoDoom.AotBlocks[0x5fa74] = function(S)
        -- 0x0005fa74 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005fa78 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6a8 else S.pc = 0x5fa7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa74] = 2

EsoDoom.AotBlocks[0x5fa7c] = function(S)
        -- 0x0005fa7c SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005fa80 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f6d4 else S.pc = 0x5fa84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa7c] = 2

EsoDoom.AotBlocks[0x5fa84] = function(S)
        -- 0x0005fa84 LHU
        do local a = S.R20 + (12); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R15 = h end
        -- 0x0005fa88 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005fa8c BEQ
        if S.R15 == S.R0 then S.pc = 0x5fa94 else S.pc = 0x5fa90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa84] = 3

EsoDoom.AotBlocks[0x5fa90] = function(S)
        -- 0x0005fa90 JAL
        S.pc = 0x60df8
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa90] = 1

EsoDoom.AotBlocks[0x5fa94] = function(S)
        -- 0x0005fa94 LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x0005fa98 JAL
        S.R1 = 0x5fa9c
        S.pc = 0x54768
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa94] = 2

EsoDoom.AotBlocks[0x5fa9c] = function(S)
        -- 0x0005fa9c JAL
        S.pc = 0x60df8
        return
end
EsoDoom.AotBlockInsnCounts[0x5fa9c] = 1

EsoDoom.AotBlocks[0x5faa0] = function(S)
        -- 0x0005faa0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005faa4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005faa8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005faac SW
        S.mem[(S.R2 + (60))] = S.R29
        -- 0x0005fab0 SW
        S.mem[(S.R2 + (56))] = S.R13
        -- 0x0005fab4 SW
        S.mem[(S.R2 + (52))] = S.R6
        -- 0x0005fab8 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005fabc SW
        S.mem[(S.R2 + (32))] = S.R31
        -- 0x0005fac0 SW
        S.mem[(S.R2 + (28))] = S.R30
        -- 0x0005fac4 SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fac8 JAL
        S.R1 = 0x5facc
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x5faa0] = 11

EsoDoom.AotBlocks[0x5facc] = function(S)
        -- 0x0005facc BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x5fad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5facc] = 1

EsoDoom.AotBlocks[0x5fad0] = function(S)
        -- 0x0005fad0 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fad4 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fad8 LW
        S.R29 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005fadc LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005fae0 LW
        S.R6 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005fae4 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005fae8 LW
        S.R31 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005faec LW
        S.R30 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005faf0 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005faf4 ADDI
        S.R27 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005faf8 JAL
        S.pc = 0x5f890
        return
end
EsoDoom.AotBlockInsnCounts[0x5fad0] = 11

EsoDoom.AotBlocks[0x5fafc] = function(S)
        -- 0x0005fafc ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005fb00 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fb04 AUIPC
        S.R31 = 0x480b04
        -- 0x0005fb08 ADDI
        S.R31 = BitAnd((S.R31 + (-1116)), 0xFFFFFFFF)
        -- 0x0005fb0c BGE
        do local a = S.R13; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fb90 else S.pc = 0x5fb10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fafc] = 5

EsoDoom.AotBlocks[0x5fb10] = function(S)
        -- 0x0005fb10 ADDI
        S.R24 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005fb14 ADDI
        S.R27 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fb18 ADDI
        S.R22 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005fb1c SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fb20 AUIPC
        S.R20 = 0x480b20
        -- 0x0005fb24 ADDI
        S.R20 = BitAnd((S.R20 + (-1144)), 0xFFFFFFFF)
        -- 0x0005fb28 JAL
        S.pc = 0x5fb34
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb10] = 7

EsoDoom.AotBlocks[0x5fb2c] = function(S)
        -- 0x0005fb2c ADDI
        S.R24 = BitAnd((S.R24 + (-16)), 0xFFFFFFFF)
        -- 0x0005fb30 BGE
        do local a = S.R13; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fb80 else S.pc = 0x5fb34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb2c] = 2

EsoDoom.AotBlocks[0x5fb34] = function(S)
        -- 0x0005fb34 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005fb38 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fb3c SW
        S.mem[(S.R15 + (0))] = S.R20
        -- 0x0005fb40 SW
        S.mem[(S.R15 + (4))] = S.R13
        -- 0x0005fb44 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fb48 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fb4c ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005fb50 BGE
        do local a = S.R27; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5fb2c else S.pc = 0x5fb54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb34] = 8

EsoDoom.AotBlocks[0x5fb54] = function(S)
        -- 0x0005fb54 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fb58 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005fb5c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005fb60 JAL
        S.R1 = 0x5fb64
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb54] = 4

EsoDoom.AotBlocks[0x5fb64] = function(S)
        -- 0x0005fb64 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x5fb68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb64] = 1

EsoDoom.AotBlocks[0x5fb68] = function(S)
        -- 0x0005fb68 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005fb6c ADDI
        S.R24 = BitAnd((S.R24 + (-16)), 0xFFFFFFFF)
        -- 0x0005fb70 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fb74 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fb78 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005fb7c BLT
        do local a = S.R13; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fb34 else S.pc = 0x5fb80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb68] = 6

EsoDoom.AotBlocks[0x5fb80] = function(S)
        -- 0x0005fb80 LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fb84 ADDI
        S.R31 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005fb88 ADDI
        S.R20 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005fb8c ADDI
        S.R22 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005fb90 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x0005fb94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fb98 SW
        S.mem[(S.R15 + (0))] = S.R31
        -- 0x0005fb9c SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005fba0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fba4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fba8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fbac BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f904 else S.pc = 0x5fbb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb80] = 12

EsoDoom.AotBlocks[0x5fb90] = function(S)
        -- 0x0005fb90 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x0005fb94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005fb98 SW
        S.mem[(S.R15 + (0))] = S.R31
        -- 0x0005fb9c SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005fba0 SW
        S.mem[(S.R2 + (104))] = S.R12
        -- 0x0005fba4 SW
        S.mem[(S.R2 + (100))] = S.R14
        -- 0x0005fba8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005fbac BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f904 else S.pc = 0x5fbb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fb90] = 8

EsoDoom.AotBlocks[0x5fbb0] = function(S)
        -- 0x0005fbb0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005fbb4 ADDI
        S.R12 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005fbb8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005fbbc SW
        S.mem[(S.R2 + (24))] = S.R17
        -- 0x0005fbc0 JAL
        S.R1 = 0x5fbc4
        S.pc = 0x51960
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbb0] = 5

EsoDoom.AotBlocks[0x5fbc4] = function(S)
        -- 0x0005fbc4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x603cc else S.pc = 0x5fbc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbc4] = 1

EsoDoom.AotBlocks[0x5fbc8] = function(S)
        -- 0x0005fbc8 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fbcc LW
        S.R17 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005fbd0 JAL
        S.pc = 0x5f904
        return
end
EsoDoom.AotBlockInsnCounts[0x5fbc8] = 3

EsoDoom.AotBlocks[0x5fc14] = function(S)
        -- 0x0005fc14 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fdc8 else S.pc = 0x5fc18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc14] = 1

EsoDoom.AotBlocks[0x5fc18] = function(S)
        -- 0x0005fc18 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fde8 else S.pc = 0x5fc1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc18] = 1

EsoDoom.AotBlocks[0x5fc1c] = function(S)
        -- 0x0005fc1c ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xffffff7f)
        -- 0x0005fc20 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5fde8 else S.pc = 0x5fc24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc1c] = 2

EsoDoom.AotBlocks[0x5fc24] = function(S)
        -- 0x0005fc24 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R14, S.R22), 0xFFFFFFFF)
        -- 0x0005fc28 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5fde8 else S.pc = 0x5fc2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc24] = 2

EsoDoom.AotBlocks[0x5fc2c] = function(S)
        -- 0x0005fc2c LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005fc30 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fc34 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fc38 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fc3c ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x0005fc40 BEQ
        if S.R14 == S.R0 then S.pc = 0x5ff58 else S.pc = 0x5fc44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc2c] = 6

EsoDoom.AotBlocks[0x5fc44] = function(S)
        -- 0x0005fc44 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005fc48 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fc4c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fc50 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005fc54 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005fc58 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005fc5c BEQ
        if S.R31 == S.R0 then S.pc = 0x5f84c else S.pc = 0x5fc60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc44] = 7

EsoDoom.AotBlocks[0x5fc48] = function(S)
        -- 0x0005fc48 LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x0005fc4c LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x0005fc50 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0005fc54 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005fc58 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005fc5c BEQ
        if S.R31 == S.R0 then S.pc = 0x5f84c else S.pc = 0x5fc60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc48] = 6

EsoDoom.AotBlocks[0x5fc60] = function(S)
        -- 0x0005fc60 ADDI
        S.R30 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005fc64 JAL
        S.pc = 0x5f864
        return
end
EsoDoom.AotBlockInsnCounts[0x5fc60] = 2

EsoDoom.AotBlocks[0x5fd7c] = function(S)
        -- 0x0005fd7c LW
        S.R10 = S.mem[(S.R20 + (88))] or 0
        -- 0x0005fd80 JAL
        S.R1 = 0x5fd84
        S.pc = 0x54764
        return
end
EsoDoom.AotBlockInsnCounts[0x5fd7c] = 2

EsoDoom.AotBlocks[0x5fd84] = function(S)
        -- 0x0005fd84 LH
        do local a = S.R20 + (12); local m = a % 4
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
        -- 0x0005fd88 LW
        S.R14 = S.mem[(S.R20 + (100))] or 0
        -- 0x0005fd8c SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005fd90 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5f6c4 else S.pc = 0x5fd94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fd84] = 4

EsoDoom.AotBlocks[0x5fd94] = function(S)
        -- 0x0005fd94 JAL
        S.pc = 0x5f6a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5fd94] = 1

EsoDoom.AotBlocks[0x5fdc8] = function(S)
        -- 0x0005fdc8 SLTU
        S.R12 = (S.R0 < S.R14) and 1 or 0
        -- 0x0005fdcc SUB
        S.R29 = BitAnd((S.R0 - S.R22), 0xFFFFFFFF)
        -- 0x0005fdd0 SUB
        S.R22 = BitAnd((S.R29 - S.R12), 0xFFFFFFFF)
        -- 0x0005fdd4 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005fdd8 SB
        do local a = S.R2 + (67)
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
        -- 0x0005fddc SUB
        S.R14 = BitAnd((S.R0 - S.R14), 0xFFFFFFFF)
        -- 0x0005fde0 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5fde8 else S.pc = 0x5fde4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdc8] = 7

EsoDoom.AotBlocks[0x5fde4] = function(S)
        -- 0x0005fde4 ANDI
        S.R6 = EsoDoom.BitAnd(S.R6, 0xffffff7f)
        -- 0x0005fde8 BNE
        if S.R22 ~= S.R0 then S.pc = 0x6098c else S.pc = 0x5fdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fde4] = 2

EsoDoom.AotBlocks[0x5fde8] = function(S)
        -- 0x0005fde8 BNE
        if S.R22 ~= S.R0 then S.pc = 0x6098c else S.pc = 0x5fdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fde8] = 1

EsoDoom.AotBlocks[0x5fdec] = function(S)
        -- 0x0005fdec ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005fdf0 BLTU
        if S.R12 < S.R14 then S.pc = 0x6098c else S.pc = 0x5fdf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdec] = 2

EsoDoom.AotBlocks[0x5fdf4] = function(S)
        -- 0x0005fdf4 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x0005fdf8 SB
        do local a = S.R2 + (271)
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
        -- 0x0005fdfc ADDI
        S.R25 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005fe00 BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x606d4 else S.pc = 0x5fe04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fdf4] = 4

EsoDoom.AotBlocks[0x5fe04] = function(S)
        -- 0x0005fe04 LBU
        do local a = S.R2 + (67); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005fe08 BNE
        if S.R14 ~= S.R0 then S.pc = 0x6061c else S.pc = 0x5fe0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe04] = 2

EsoDoom.AotBlocks[0x5fe0c] = function(S)
        -- 0x0005fe0c SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fe10 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005fe14 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0005fe18 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe0c] = 4

EsoDoom.AotBlocks[0x5fe70] = function(S)
        -- 0x0005fe70 SB
        do local a = S.R2 + (67)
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
        -- 0x0005fe74 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffbff)
        -- 0x0005fe78 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60498 else S.pc = 0x5fe7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe70] = 3

EsoDoom.AotBlocks[0x5fe7c] = function(S)
        -- 0x0005fe7c OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x0005fe80 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xfffffb7f)
        -- 0x0005fe84 BNE
        if S.R12 ~= S.R0 then S.pc = 0x60498 else S.pc = 0x5fe88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe7c] = 3

EsoDoom.AotBlocks[0x5fe88] = function(S)
        -- 0x0005fe88 BNE
        if S.R13 ~= S.R0 then S.pc = 0x60498 else S.pc = 0x5fe8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe88] = 1

EsoDoom.AotBlocks[0x5fe8c] = function(S)
        -- 0x0005fe8c ANDI
        S.R25 = EsoDoom.BitAnd(S.R25, 0x1)
        -- 0x0005fe90 BEQ
        if S.R25 == S.R0 then S.pc = 0x60608 else S.pc = 0x5fe94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe8c] = 2

EsoDoom.AotBlocks[0x5fe94] = function(S)
        -- 0x0005fe94 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005fe98 SB
        do local a = S.R2 + (271)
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
        -- 0x0005fe9c ADDI
        S.R29 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005fea0 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0005fea4 ADDI
        S.R28 = BitAnd((S.R2 + (271)), 0xFFFFFFFF)
        -- 0x0005fea8 JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x5fe94] = 6

EsoDoom.AotBlocks[0x5ff58] = function(S)
        -- 0x0005ff58 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ff5c JAL
        S.pc = 0x5f834
        return
end
EsoDoom.AotBlockInsnCounts[0x5ff58] = 2

EsoDoom.AotBlocks[0x5ffc8] = function(S)
        -- 0x0005ffc8 LBU
        do local a = S.R20 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ffcc ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x80), 0xFFFFFFFF)
        -- 0x0005ffd0 JAL
        S.pc = 0x5f7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ffc8] = 3

EsoDoom.AotBlocks[0x5fff4] = function(S)
        -- 0x0005fff4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005fff8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005fffc ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00060000 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00060004 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060008 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fff4] = 8

EsoDoom.AotBlocks[0x5fff8] = function(S)
        -- 0x0005fff8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005fffc ADD
        S.R13 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00060000 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00060004 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060008 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5fff8] = 7

EsoDoom.AotBlocks[0x60000] = function(S)
        -- 0x00060000 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00060004 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060008 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60000] = 5

EsoDoom.AotBlocks[0x60004] = function(S)
        -- 0x00060004 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00060008 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60004] = 4

EsoDoom.AotBlocks[0x60008] = function(S)
        -- 0x00060008 ADDI
        S.R15 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x0006000c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60008] = 3

EsoDoom.AotBlocks[0x6000c] = function(S)
        -- 0x0006000c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6000c] = 2

EsoDoom.AotBlocks[0x60010] = function(S)
        -- 0x00060010 BGEU
        if S.R10 >= S.R15 then S.pc = 0x5fff4 else S.pc = 0x60014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60010] = 1

EsoDoom.AotBlocks[0x60014] = function(S)
        -- 0x00060014 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x60788 else S.pc = 0x60018 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60014] = 1

EsoDoom.AotBlocks[0x60018] = function(S)
        -- 0x00060018 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0006001c JAL
        S.pc = 0x5f7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x60018] = 2

EsoDoom.AotBlocks[0x60020] = function(S)
        -- 0x00060020 LBU
        do local a = S.R20 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060024 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x1), 0xFFFFFFFF)
        -- 0x00060028 JAL
        S.pc = 0x5f7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60020] = 3

EsoDoom.AotBlocks[0x60024] = function(S)
        -- 0x00060024 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x1), 0xFFFFFFFF)
        -- 0x00060028 JAL
        S.pc = 0x5f7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60024] = 2

EsoDoom.AotBlocks[0x60058] = function(S)
        -- 0x00060058 ADDI
        S.R17 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0006005c ADDI
        S.R12 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x00060060 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060064 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x606e4 else S.pc = 0x60068 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60058] = 4

EsoDoom.AotBlocks[0x60068] = function(S)
        -- 0x00060068 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0xffffff7f)
        -- 0x0006006c ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060070 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060074 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60e4c else S.pc = 0x60078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60068] = 4

EsoDoom.AotBlocks[0x6006c] = function(S)
        -- 0x0006006c ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00060070 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00060074 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60e4c else S.pc = 0x60078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6006c] = 3

EsoDoom.AotBlocks[0x60078] = function(S)
        -- 0x00060078 BNE
        if S.R13 ~= S.R0 then S.pc = 0x60e4c else S.pc = 0x6007c end
        return
end
EsoDoom.AotBlockInsnCounts[0x60078] = 1

EsoDoom.AotBlocks[0x6007c] = function(S)
        -- 0x0006007c LW
        S.R12 = S.mem[(S.R2 + (104))] or 0
        -- 0x00060080 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060084 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060088 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0006008c ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060090 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060094 ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x00060098 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006009c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000600a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6075c else S.pc = 0x600a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6007c] = 10

EsoDoom.AotBlocks[0x60080] = function(S)
        -- 0x00060080 LW
        S.R14 = S.mem[(S.R2 + (100))] or 0
        -- 0x00060084 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060088 ANDI
        S.R31 = EsoDoom.BitAnd(S.R6, 0x84)
        -- 0x0006008c ADDI
        S.R28 = BitAnd((S.R2 + (272)), 0xFFFFFFFF)
        -- 0x00060090 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00060094 ADDI
        S.R25 = BitAnd((S.R25 + (2)), 0xFFFFFFFF)
        -- 0x00060098 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006009c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000600a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6075c else S.pc = 0x600a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60080] = 9

EsoDoom.AotBlocks[0x60098] = function(S)
        -- 0x00060098 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0006009c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000600a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6075c else S.pc = 0x600a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60098] = 3

EsoDoom.AotBlocks[0x6009c] = function(S)
        -- 0x0006009c ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000600a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6075c else S.pc = 0x600a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6009c] = 2

EsoDoom.AotBlocks[0x600a0] = function(S)
        -- 0x000600a0 BEQ
        if S.R31 == S.R0 then S.pc = 0x6075c else S.pc = 0x600a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x600a0] = 1

EsoDoom.AotBlocks[0x600a4] = function(S)
        -- 0x000600a4 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000600a8 JAL
        S.pc = 0x5f894
        return
end
EsoDoom.AotBlockInsnCounts[0x600a4] = 2

EsoDoom.AotBlocks[0x600f4] = function(S)
        -- 0x000600f4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x60b8c else S.pc = 0x600f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x600f4] = 1

EsoDoom.AotBlocks[0x600f8] = function(S)
        -- 0x000600f8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R25, 0x40)
        -- 0x000600fc BNE
        if S.R14 ~= S.R0 then S.pc = 0x60c60 else S.pc = 0x60100 end
        return
end
EsoDoom.AotBlockInsnCounts[0x600f8] = 2

EsoDoom.AotBlocks[0x60100] = function(S)
        -- 0x00060100 ANDI
        S.R6 = EsoDoom.BitAnd(S.R25, 0x200)
        -- 0x00060104 BEQ
        if S.R6 == S.R0 then S.pc = 0x60b8c else S.pc = 0x60108 end
        return
end
EsoDoom.AotBlockInsnCounts[0x60100] = 2

EsoDoom.AotBlocks[0x60108] = function(S)
        -- 0x00060108 LW
        S.R14 = S.mem[(S.R26 + (0))] or 0
        -- 0x0006010c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00060110 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00060114 SB
        do local a = S.R14 + (0)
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
        -- 0x00060118 JAL
        S.pc = 0x5f754
        return
end
EsoDoom.AotBlockInsnCounts[0x60108] = 5

EsoDoom.AotBlocks[0x6011c] = function(S)
        -- 0x0006011c LBU
        do local a = S.R20 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00060120 ADDI
        S.R15 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x00060124 BEQ
        if S.R12 == S.R15 then S.pc = 0x60794 else S.pc = 0x60128 end
        return
end
EsoDoom.AotBlockInsnCounts[0x6011c] = 3

EsoDoom.AotBlocks[0x60128] = function(S)
        -- 0x00060128 ORI
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, 0x10), 0xFFFFFFFF)
        -- 0x0006012c JAL
        S.pc = 0x5f7b8
        return
end
EsoDoom.AotBlockInsnCounts[0x60128] = 2

EsoDoom.AotBlocks[0x60130] = function(S)
        -- 0x00060130 SUB
        S.R22 = BitAnd((S.R17 - S.R25), 0xFFFFFFFF)
        -- 0x00060134 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f8c8 else S.pc = 0x60138 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x60130] = 2

