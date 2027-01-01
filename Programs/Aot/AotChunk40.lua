-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x58858] = function(S)
        -- 0x00058858 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0005885c ADDI
        S.R13 = BitAnd((S.R13 + (-21)), 0xFFFFFFFF)
        -- 0x00058860 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x00058864 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00058868 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0005886c BGEU
        if S.R10 >= S.R11 then S.pc = 0x5887c else S.pc = 0x58870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58858] = 6

EsoDoom.AotBlocks[0x5886c] = function(S)
        -- 0x0005886c BGEU
        if S.R10 >= S.R11 then S.pc = 0x5887c else S.pc = 0x58870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5886c] = 1

EsoDoom.AotBlocks[0x58870] = function(S)
        -- 0x00058870 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00058874 SW
        S.mem[(S.R10 + (-4))] = S.R0
        -- 0x00058878 BLTU
        if S.R10 < S.R11 then S.pc = 0x58870 else S.pc = 0x5887c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58870] = 3

EsoDoom.AotBlocks[0x5887c] = function(S)
        -- 0x0005887c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5887c] = 1

EsoDoom.AotBlocks[0x58880] = function(S)
        -- 0x00058880 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00058884 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00058888 ADDI
        S.R13 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x0005888c BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x588b0 else S.pc = 0x58890 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58880] = 4

EsoDoom.AotBlocks[0x58890] = function(S)
        -- 0x00058890 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00058894 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00058898 BGEU
        if S.R13 >= S.R15 then S.pc = 0x588dc else S.pc = 0x5889c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58890] = 3

EsoDoom.AotBlocks[0x58898] = function(S)
        -- 0x00058898 BGEU
        if S.R13 >= S.R15 then S.pc = 0x588dc else S.pc = 0x5889c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58898] = 1

EsoDoom.AotBlocks[0x5889c] = function(S)
        -- 0x0005889c LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000588a0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000588a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x58898 else S.pc = 0x588a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5889c] = 3

EsoDoom.AotBlocks[0x588a8] = function(S)
        -- 0x000588a8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000588ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588a8] = 2

EsoDoom.AotBlocks[0x588b0] = function(S)
        -- 0x000588b0 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000588b4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000588b8 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58898 else S.pc = 0x588bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x588b0] = 3

EsoDoom.AotBlocks[0x588bc] = function(S)
        -- 0x000588bc ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1f)
        -- 0x000588c0 BEQ
        if S.R11 == S.R0 then S.pc = 0x58898 else S.pc = 0x588c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588bc] = 2

EsoDoom.AotBlocks[0x588c4] = function(S)
        -- 0x000588c4 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000588c8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000588cc SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x000588d0 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x000588d4 BEQ
        if S.R12 == S.R14 then S.pc = 0x58898 else S.pc = 0x588d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588c4] = 5

EsoDoom.AotBlocks[0x588d8] = function(S)
        -- 0x000588d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588d8] = 1

EsoDoom.AotBlocks[0x588dc] = function(S)
        -- 0x000588dc ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000588e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588dc] = 2

EsoDoom.AotBlocks[0x588e4] = function(S)
        -- 0x000588e4 BEQ
        if S.R11 == S.R0 then S.pc = 0x5890c else S.pc = 0x588e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588e4] = 1

EsoDoom.AotBlocks[0x588e8] = function(S)
        -- 0x000588e8 ADDI
        S.R15 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x000588ec BLTU
        if S.R15 < S.R12 then S.pc = 0x588fc else S.pc = 0x588f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588e8] = 2

EsoDoom.AotBlocks[0x588f0] = function(S)
        -- 0x000588f0 SB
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
        -- 0x000588f4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000588f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588f0] = 3

EsoDoom.AotBlocks[0x588fc] = function(S)
        -- 0x000588fc ADDI
        S.R15 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x00058900 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00058904 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00058908 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588fc] = 4

EsoDoom.AotBlocks[0x5890c] = function(S)
        -- 0x0005890c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058910 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5890c] = 2

EsoDoom.AotBlocks[0x58914] = function(S)
        -- 0x00058914 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00058918 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005891c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058920 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058924 BEQ
        if S.R13 == S.R0 then S.pc = 0x5895c else S.pc = 0x58928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58914] = 5

EsoDoom.AotBlocks[0x58928] = function(S)
        -- 0x00058928 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005892c AUIPC
        S.R15 = 0x49192c
        -- 0x00058930 LW
        S.R15 = S.mem[(S.R15 + (-1644))] or 0
        -- 0x00058934 BEQ
        if S.R11 == S.R0 then S.pc = 0x58970 else S.pc = 0x58938 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58928] = 4

EsoDoom.AotBlocks[0x58938] = function(S)
        -- 0x00058938 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005893c JALR
        do local t = S.R15 + (0); S.R1 = 0x58940; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58938] = 2

EsoDoom.AotBlocks[0x5895c] = function(S)
        -- 0x0005895c ADDI
        S.R13 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x00058960 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00058964 AUIPC
        S.R15 = 0x491964
        -- 0x00058968 LW
        S.R15 = S.mem[(S.R15 + (-1700))] or 0
        -- 0x0005896c BNE
        if S.R11 ~= S.R0 then S.pc = 0x58938 else S.pc = 0x58970 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5895c] = 5

EsoDoom.AotBlocks[0x58970] = function(S)
        -- 0x00058970 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058974 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00058978 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005897c JALR
        do local t = S.R15 + (0); S.R1 = 0x58980; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58970] = 4

EsoDoom.AotBlocks[0x589a8] = function(S)
        -- 0x000589a8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000589ac ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000589b0 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000589b4 JAL
        S.pc = 0x5ef58
        return
end
EsoDoom.AotBlockInsnCounts[0x589a8] = 4

EsoDoom.AotBlocks[0x589b8] = function(S)
        -- 0x000589b8 ADDI
        S.R2 = BitAnd((S.R2 + (-416)), 0xFFFFFFFF)
        -- 0x000589bc SW
        S.mem[(S.R2 + (412))] = S.R1
        -- 0x000589c0 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x000589c4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000589c8 SW
        S.mem[(S.R2 + (408))] = S.R8
        -- 0x000589cc SW
        S.mem[(S.R2 + (400))] = S.R18
        -- 0x000589d0 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000589d4 SW
        S.mem[(S.R2 + (364))] = S.R27
        -- 0x000589d8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000589dc ADDI
        S.R27 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000589e0 JAL
        S.R1 = 0x589e4
        S.pc = 0x54374
        return
end
EsoDoom.AotBlockInsnCounts[0x589b8] = 11

EsoDoom.AotBlocks[0x589e4] = function(S)
        -- 0x000589e4 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x000589e8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000589ec SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x000589f0 JAL
        S.R1 = 0x589f4
        S.pc = 0x54acc
        return
end
EsoDoom.AotBlockInsnCounts[0x589e4] = 4

EsoDoom.AotBlocks[0x589f4] = function(S)
        -- 0x000589f4 SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x000589f8 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000589fc ADDI
        S.R10 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00058a00 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058a04 JAL
        S.R1 = 0x58a08
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x589f4] = 5

EsoDoom.AotBlocks[0x58a08] = function(S)
        -- 0x00058a08 LHU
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
        -- 0x00058a0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x00058a10 BEQ
        if S.R15 == S.R0 then S.pc = 0x58a20 else S.pc = 0x58a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a08] = 3

EsoDoom.AotBlocks[0x58a10] = function(S)
        -- 0x00058a10 BEQ
        if S.R15 == S.R0 then S.pc = 0x58a20 else S.pc = 0x58a14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a10] = 1

EsoDoom.AotBlocks[0x58a14] = function(S)
        -- 0x00058a14 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00058a18 BNE
        if S.R15 ~= S.R0 then S.pc = 0x58a20 else S.pc = 0x58a1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a14] = 2

EsoDoom.AotBlocks[0x58a1c] = function(S)
        -- 0x00058a1c JAL
        S.pc = 0x5a590
        return
end
EsoDoom.AotBlockInsnCounts[0x58a1c] = 1

EsoDoom.AotBlocks[0x58a20] = function(S)
        -- 0x00058a20 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x00058a24 SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x00058a28 SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x00058a2c SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x00058a30 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x00058a34 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x00058a38 SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x00058a3c SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x00058a40 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x00058a44 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058a48 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058a58 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x00058a5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058a60 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a64 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a68 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a6c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a70 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a74 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a78 AUIPC
        S.R19 = 0x490a78
        -- 0x00058a7c ADDI
        S.R19 = BitAnd((S.R19 + (1896)), 0xFFFFFFFF)
        -- 0x00058a80 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a84 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a88 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a8c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a90 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a94 JAL
        S.R1 = 0x58a98
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x58a20] = 30

EsoDoom.AotBlocks[0x58a40] = function(S)
        -- 0x00058a40 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x00058a44 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058a48 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058a58 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x00058a5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058a60 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a64 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a68 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a6c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a70 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a74 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a78 AUIPC
        S.R19 = 0x490a78
        -- 0x00058a7c ADDI
        S.R19 = BitAnd((S.R19 + (1896)), 0xFFFFFFFF)
        -- 0x00058a80 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a84 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a88 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a8c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a90 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a94 JAL
        S.R1 = 0x58a98
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x58a40] = 22

EsoDoom.AotBlocks[0x58a44] = function(S)
        -- 0x00058a44 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058a48 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x00058a4c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058a50 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058a54 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058a58 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x00058a5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058a60 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058a64 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058a68 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x00058a6c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x00058a70 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x00058a74 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x00058a78 AUIPC
        S.R19 = 0x490a78
        -- 0x00058a7c ADDI
        S.R19 = BitAnd((S.R19 + (1896)), 0xFFFFFFFF)
        -- 0x00058a80 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x00058a84 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058a88 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x00058a8c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a90 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a94 JAL
        S.R1 = 0x58a98
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x58a44] = 21

EsoDoom.AotBlocks[0x58a8c] = function(S)
        -- 0x00058a8c LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058a90 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x00058a94 JAL
        S.R1 = 0x58a98
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x58a8c] = 3

EsoDoom.AotBlocks[0x58a98] = function(S)
        -- 0x00058a98 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058a9c ADDI
        S.R14 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00058aa0 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00058aa4 ADDI
        S.R11 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x00058aa8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058aac JALR
        do local t = S.R9 + (0); S.R1 = 0x58ab0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a98] = 6

EsoDoom.AotBlocks[0x58c0c] = function(S)
        -- 0x00058c0c SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00058c10 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5916c else S.pc = 0x58c14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c0c] = 2

EsoDoom.AotBlocks[0x58c14] = function(S)
        -- 0x00058c14 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x100)
        -- 0x00058c18 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5927c else S.pc = 0x58c1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c14] = 2

EsoDoom.AotBlocks[0x58c1c] = function(S)
        -- 0x00058c1c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058c20 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00058c24 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058c28 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058c2c SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00058c30 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00058c34 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058c38 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058c3c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58f04 else S.pc = 0x58c40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c1c] = 9

EsoDoom.AotBlocks[0x58c40] = function(S)
        -- 0x00058c40 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058c44 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x4)
        -- 0x00058c48 BEQ
        if S.R6 == S.R0 then S.pc = 0x58c54 else S.pc = 0x58c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c40] = 3

EsoDoom.AotBlocks[0x58c44] = function(S)
        -- 0x00058c44 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x4)
        -- 0x00058c48 BEQ
        if S.R6 == S.R0 then S.pc = 0x58c54 else S.pc = 0x58c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c44] = 2

EsoDoom.AotBlocks[0x58c4c] = function(S)
        -- 0x00058c4c SUB
        S.R9 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x00058c50 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58f34 else S.pc = 0x58c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c4c] = 2

EsoDoom.AotBlocks[0x58c54] = function(S)
        -- 0x00058c54 BGE
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c5c else S.pc = 0x58c58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c54] = 1

EsoDoom.AotBlocks[0x58c58] = function(S)
        -- 0x00058c58 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00058c5c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058c60 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058c64 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00058c68 BNE
        if S.R12 ~= S.R0 then S.pc = 0x59a88 else S.pc = 0x58c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c58] = 5

EsoDoom.AotBlocks[0x58c5c] = function(S)
        -- 0x00058c5c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058c60 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058c64 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00058c68 BNE
        if S.R12 ~= S.R0 then S.pc = 0x59a88 else S.pc = 0x58c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c5c] = 4

EsoDoom.AotBlocks[0x58c6c] = function(S)
        -- 0x00058c6c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00058c70 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058c74 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c84 else S.pc = 0x58c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c6c] = 3

EsoDoom.AotBlocks[0x58c78] = function(S)
        -- 0x00058c78 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00058c7c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058c80 JAL
        S.R1 = 0x58c84
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x58c78] = 3

EsoDoom.AotBlocks[0x58c84] = function(S)
        -- 0x00058c84 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058c88 JAL
        S.pc = 0x58a8c
        return
end
EsoDoom.AotBlockInsnCounts[0x58c84] = 2

EsoDoom.AotBlocks[0x58d18] = function(S)
        -- 0x00058d18 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058d1c LHU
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
        -- 0x00058d20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00058d24 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x00058d28 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00058d2c LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00058d30 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00058d34 LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x00058d38 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x00058d3c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00058d40 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00058d44 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00058d48 BEQ
        if S.R15 == S.R0 then S.pc = 0x58d50 else S.pc = 0x58d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58d18] = 13

EsoDoom.AotBlocks[0x58d4c] = function(S)
        -- 0x00058d4c JAL
        S.pc = 0x5b940
        return
end
EsoDoom.AotBlockInsnCounts[0x58d4c] = 1

EsoDoom.AotBlocks[0x58d50] = function(S)
        -- 0x00058d50 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x00058d54 LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x00058d58 LW
        S.R10 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058d5c LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x00058d60 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x00058d64 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x00058d68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58d50] = 7

EsoDoom.AotBlocks[0x58e5c] = function(S)
        -- 0x00058e5c LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058e60 AUIPC
        S.R13 = 0x67e60
        -- 0x00058e64 ADDI
        S.R13 = BitAnd((S.R13 + (1208)), 0xFFFFFFFF)
        -- 0x00058e68 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00058e6c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00058e70 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058e74 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00058e78 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00058e7c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058e80 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00058e84 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058e88 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058e8c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e94 else S.pc = 0x58e90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e5c] = 13

EsoDoom.AotBlocks[0x58e90] = function(S)
        -- 0x00058e90 JAL
        S.pc = 0x5ad30
        return
end
EsoDoom.AotBlockInsnCounts[0x58e90] = 1

EsoDoom.AotBlocks[0x58e94] = function(S)
        -- 0x00058e94 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00058e98 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x00058e9c BNE
        if S.R14 ~= S.R0 then S.pc = 0x58ea4 else S.pc = 0x58ea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e94] = 3

EsoDoom.AotBlocks[0x58ea0] = function(S)
        -- 0x00058ea0 JAL
        S.pc = 0x5adb8
        return
end
EsoDoom.AotBlockInsnCounts[0x58ea0] = 1

EsoDoom.AotBlocks[0x58ea4] = function(S)
        -- 0x00058ea4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058ea8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00058eac LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00058eb0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00058eb4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00058eb8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00058ebc SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058ec0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058ec4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00058ec8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058ecc ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058ed0 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58ed8 else S.pc = 0x58ed4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ea4] = 12

EsoDoom.AotBlocks[0x58ed4] = function(S)
        -- 0x00058ed4 JAL
        S.pc = 0x5adf0
        return
end
EsoDoom.AotBlockInsnCounts[0x58ed4] = 1

EsoDoom.AotBlocks[0x58ed8] = function(S)
        -- 0x00058ed8 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58ee0 else S.pc = 0x58edc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ed8] = 1

EsoDoom.AotBlocks[0x58edc] = function(S)
        -- 0x00058edc JAL
        S.pc = 0x5b45c
        return
end
EsoDoom.AotBlockInsnCounts[0x58edc] = 1

EsoDoom.AotBlocks[0x58ee0] = function(S)
        -- 0x00058ee0 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00058ee4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00058ee8 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00058eec ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00058ef0 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058ef4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058ef8 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00058efc ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058f00 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c40 else S.pc = 0x58f04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ee0] = 9

EsoDoom.AotBlocks[0x58f04] = function(S)
        -- 0x00058f04 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058f08 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058f0c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058f10 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00058f14 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00058f18 JAL
        S.R1 = 0x58f1c
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x58f04] = 6

EsoDoom.AotBlocks[0x58f1c] = function(S)
        -- 0x00058f1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x58f20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f1c] = 1

EsoDoom.AotBlocks[0x58f20] = function(S)
        -- 0x00058f20 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058f24 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058f28 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058f2c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058f30 JAL
        S.pc = 0x58c44
        return
end
EsoDoom.AotBlockInsnCounts[0x58f20] = 5

EsoDoom.AotBlocks[0x58f34] = function(S)
        -- 0x00058f34 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058f38 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058f3c AUIPC
        S.R30 = 0x47cf3c
        -- 0x00058f40 ADDI
        S.R30 = BitAnd((S.R30 + (-696)), 0xFFFFFFFF)
        -- 0x00058f44 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58fbc else S.pc = 0x58f48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f34] = 5

EsoDoom.AotBlocks[0x58f48] = function(S)
        -- 0x00058f48 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058f4c ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00058f50 ADDI
        S.R27 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00058f54 AUIPC
        S.R24 = 0x47cf54
        -- 0x00058f58 ADDI
        S.R24 = BitAnd((S.R24 + (-720)), 0xFFFFFFFF)
        -- 0x00058f5c JAL
        S.pc = 0x58f68
        return
end
EsoDoom.AotBlockInsnCounts[0x58f48] = 6

EsoDoom.AotBlocks[0x58f60] = function(S)
        -- 0x00058f60 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00058f64 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58fb0 else S.pc = 0x58f68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f60] = 2

EsoDoom.AotBlocks[0x58f68] = function(S)
        -- 0x00058f68 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00058f6c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058f70 SW
        S.mem[(S.R8 + (0))] = S.R24
        -- 0x00058f74 SW
        S.mem[(S.R8 + (4))] = S.R22
        -- 0x00058f78 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058f7c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058f80 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058f84 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58f60 else S.pc = 0x58f88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f68] = 8

EsoDoom.AotBlocks[0x58f88] = function(S)
        -- 0x00058f88 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058f8c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058f90 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058f94 JAL
        S.R1 = 0x58f98
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x58f88] = 4

EsoDoom.AotBlocks[0x58f98] = function(S)
        -- 0x00058f98 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x58f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f98] = 1

EsoDoom.AotBlocks[0x58f9c] = function(S)
        -- 0x00058f9c ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00058fa0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058fa4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058fa8 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058fac BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58f68 else S.pc = 0x58fb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f9c] = 5

EsoDoom.AotBlocks[0x58fb0] = function(S)
        -- 0x00058fb0 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00058fb4 ADDI
        S.R28 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00058fb8 ADDI
        S.R30 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00058fbc ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00058fc0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058fc4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058fc8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058fcc SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00058fd0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00058fd4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058fd8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c54 else S.pc = 0x58fdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58fb0] = 11

EsoDoom.AotBlocks[0x58fbc] = function(S)
        -- 0x00058fbc ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00058fc0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058fc4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058fc8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058fcc SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00058fd0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00058fd4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058fd8 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c54 else S.pc = 0x58fdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58fbc] = 8

EsoDoom.AotBlocks[0x58fdc] = function(S)
        -- 0x00058fdc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058fe0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058fe4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058fe8 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00058fec SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00058ff0 JAL
        S.R1 = 0x58ff4
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x58fdc] = 6

EsoDoom.AotBlocks[0x58ff4] = function(S)
        -- 0x00058ff4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x58ff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ff4] = 1

EsoDoom.AotBlocks[0x58ff8] = function(S)
        -- 0x00058ff8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058ffc LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059000 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059004 JAL
        S.pc = 0x58c54
        return
end
EsoDoom.AotBlockInsnCounts[0x58ff8] = 4

EsoDoom.AotBlocks[0x5916c] = function(S)
        -- 0x0005916c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059170 AUIPC
        S.R26 = 0x47d170
        -- 0x00059174 ADDI
        S.R26 = BitAnd((S.R26 + (-1276)), 0xFFFFFFFF)
        -- 0x00059178 BGE
        do local a = S.R20; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59214 else S.pc = 0x5917c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5916c] = 4

EsoDoom.AotBlocks[0x5917c] = function(S)
        -- 0x0005917c ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059180 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059184 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059188 ADDI
        S.R24 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005918c SW
        S.mem[(S.R2 + (68))] = S.R31
        -- 0x00059190 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x00059194 AUIPC
        S.R9 = 0x47d194
        -- 0x00059198 ADDI
        S.R9 = BitAnd((S.R9 + (-1312)), 0xFFFFFFFF)
        -- 0x0005919c ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000591a0 JAL
        S.pc = 0x591ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5917c] = 10

EsoDoom.AotBlocks[0x591a4] = function(S)
        -- 0x000591a4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000591a8 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x591f8 else S.pc = 0x591ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591a4] = 2

EsoDoom.AotBlocks[0x591ac] = function(S)
        -- 0x000591ac ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000591b0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000591b4 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x000591b8 SW
        S.mem[(S.R15 + (4))] = S.R20
        -- 0x000591bc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000591c0 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x000591c4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000591c8 BGE
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x591a4 else S.pc = 0x591cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591ac] = 8

EsoDoom.AotBlocks[0x591cc] = function(S)
        -- 0x000591cc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000591d0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000591d4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000591d8 JAL
        S.R1 = 0x591dc
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x591cc] = 4

EsoDoom.AotBlocks[0x591dc] = function(S)
        -- 0x000591dc BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x591e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x591dc] = 1

EsoDoom.AotBlocks[0x591e0] = function(S)
        -- 0x000591e0 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000591e4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000591e8 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x000591ec ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000591f0 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000591f4 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x591ac else S.pc = 0x591f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591e0] = 6

EsoDoom.AotBlocks[0x591f8] = function(S)
        -- 0x000591f8 LW
        S.R31 = S.mem[(S.R2 + (68))] or 0
        -- 0x000591fc LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059200 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00059204 ADDI
        S.R17 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00059208 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005920c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059210 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00059214 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059218 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005921c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059220 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059224 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059228 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005922c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059230 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059234 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c14 else S.pc = 0x59238 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591f8] = 16

EsoDoom.AotBlocks[0x59214] = function(S)
        -- 0x00059214 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059218 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005921c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059220 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059224 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059228 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005922c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059230 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059234 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c14 else S.pc = 0x59238 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59214] = 9

EsoDoom.AotBlocks[0x59238] = function(S)
        -- 0x00059238 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005923c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059240 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059244 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059248 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005924c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059250 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059254 JAL
        S.R1 = 0x59258
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59238] = 8

EsoDoom.AotBlocks[0x59258] = function(S)
        -- 0x00059258 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5925c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59258] = 1

EsoDoom.AotBlocks[0x5925c] = function(S)
        -- 0x0005925c ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x100)
        -- 0x00059260 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059264 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059268 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005926c LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059270 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00059274 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059278 BEQ
        if S.R14 == S.R0 then S.pc = 0x58c1c else S.pc = 0x5927c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5925c] = 8

EsoDoom.AotBlocks[0x5927c] = function(S)
        -- 0x0005927c ADDI
        S.R14 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x00059280 BGE
        do local a = S.R14; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ad4 else S.pc = 0x59284 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5927c] = 2

EsoDoom.AotBlocks[0x59284] = function(S)
        -- 0x00059284 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00059288 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x0005928c OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x00059290 BEQ
        if S.R14 == S.R0 then S.pc = 0x59c78 else S.pc = 0x59294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59284] = 4

EsoDoom.AotBlocks[0x59294] = function(S)
        -- 0x00059294 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059298 AUIPC
        S.R14 = 0x68298
        -- 0x0005929c ADDI
        S.R14 = BitAnd((S.R14 + (128)), 0xFFFFFFFF)
        -- 0x000592a0 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000592a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000592a8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000592ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000592b0 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x000592b4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000592b8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x000592bc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000592c0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000592c4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x592cc else S.pc = 0x592c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59294] = 13

EsoDoom.AotBlocks[0x59298] = function(S)
        -- 0x00059298 AUIPC
        S.R14 = 0x68298
        -- 0x0005929c ADDI
        S.R14 = BitAnd((S.R14 + (128)), 0xFFFFFFFF)
        -- 0x000592a0 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000592a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000592a8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000592ac ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000592b0 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x000592b4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000592b8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x000592bc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000592c0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000592c4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x592cc else S.pc = 0x592c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59298] = 12

EsoDoom.AotBlocks[0x592c8] = function(S)
        -- 0x000592c8 JAL
        S.pc = 0x5a924
        return
end
EsoDoom.AotBlockInsnCounts[0x592c8] = 1

EsoDoom.AotBlocks[0x592cc] = function(S)
        -- 0x000592cc LW
        S.R15 = S.mem[(S.R2 + (132))] or 0
        -- 0x000592d0 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x000592d4 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a064 else S.pc = 0x592d8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x592cc] = 3

EsoDoom.AotBlocks[0x592d8] = function(S)
        -- 0x000592d8 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x000592dc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x000592e0 LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x000592e4 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000592e8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000592ec SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x000592f0 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x000592f4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000592f8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x000592fc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059300 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059304 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5930c else S.pc = 0x59308 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x592d8] = 12

EsoDoom.AotBlocks[0x59308] = function(S)
        -- 0x00059308 JAL
        S.pc = 0x5a52c
        return
end
EsoDoom.AotBlockInsnCounts[0x59308] = 1

EsoDoom.AotBlocks[0x5930c] = function(S)
        -- 0x0005930c LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059310 ADDI
        S.R9 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00059314 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c44 else S.pc = 0x59318 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5930c] = 3

EsoDoom.AotBlocks[0x59318] = function(S)
        -- 0x00059318 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005931c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059320 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59328 else S.pc = 0x59324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59318] = 3

EsoDoom.AotBlocks[0x59324] = function(S)
        -- 0x00059324 JAL
        S.pc = 0x5b810
        return
end
EsoDoom.AotBlockInsnCounts[0x59324] = 1

EsoDoom.AotBlocks[0x59328] = function(S)
        -- 0x00059328 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005932c ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059330 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059334 ADDI
        S.R8 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059338 AUIPC
        S.R25 = 0x47d338
        -- 0x0005933c ADDI
        S.R25 = BitAnd((S.R25 + (-1732)), 0xFFFFFFFF)
        -- 0x00059340 ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059344 JAL
        S.pc = 0x59354
        return
end
EsoDoom.AotBlockInsnCounts[0x59328] = 8

EsoDoom.AotBlocks[0x59348] = function(S)
        -- 0x00059348 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x0005934c BLT
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59354 else S.pc = 0x59350 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59348] = 2

EsoDoom.AotBlocks[0x59350] = function(S)
        -- 0x00059350 JAL
        S.pc = 0x5aa80
        return
end
EsoDoom.AotBlockInsnCounts[0x59350] = 1

EsoDoom.AotBlocks[0x59354] = function(S)
        -- 0x00059354 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059358 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005935c SW
        S.mem[(S.R14 + (0))] = S.R25
        -- 0x00059360 SW
        S.mem[(S.R14 + (4))] = S.R22
        -- 0x00059364 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059368 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005936c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00059370 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59348 else S.pc = 0x59374 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59354] = 8

EsoDoom.AotBlocks[0x59374] = function(S)
        -- 0x00059374 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059378 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005937c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059380 JAL
        S.R1 = 0x59384
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59374] = 4

EsoDoom.AotBlocks[0x59384] = function(S)
        -- 0x00059384 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x59388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59384] = 1

EsoDoom.AotBlocks[0x59388] = function(S)
        -- 0x00059388 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005938c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059390 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059394 JAL
        S.pc = 0x59348
        return
end
EsoDoom.AotBlockInsnCounts[0x59388] = 4

EsoDoom.AotBlocks[0x59a38] = function(S)
        -- 0x00059a38 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x00059a3c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059a40 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059a44 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c0c else S.pc = 0x59a48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a38] = 4

EsoDoom.AotBlocks[0x59a48] = function(S)
        -- 0x00059a48 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059a4c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059a50 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059a54 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059a58 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00059a5c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059a60 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059a64 JAL
        S.R1 = 0x59a68
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59a48] = 8

EsoDoom.AotBlocks[0x59a68] = function(S)
        -- 0x00059a68 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x59a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a68] = 1

EsoDoom.AotBlocks[0x59a6c] = function(S)
        -- 0x00059a6c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059a70 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00059a74 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059a78 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00059a7c LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059a80 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059a84 JAL
        S.pc = 0x58c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x59a6c] = 7

EsoDoom.AotBlocks[0x59a88] = function(S)
        -- 0x00059a88 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059a8c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059a90 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059a94 JAL
        S.R1 = 0x59a98
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59a88] = 4

EsoDoom.AotBlocks[0x59a98] = function(S)
        -- 0x00059a98 BEQ
        if S.R10 == S.R0 then S.pc = 0x58c6c else S.pc = 0x59a9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a98] = 1

EsoDoom.AotBlocks[0x59a9c] = function(S)
        -- 0x00059a9c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00059aa0 BEQ
        if S.R15 == S.R0 then S.pc = 0x58d18 else S.pc = 0x59aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a9c] = 2

EsoDoom.AotBlocks[0x59aa4] = function(S)
        -- 0x00059aa4 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00059aa8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059aac JAL
        S.R1 = 0x59ab0
        S.pc = 0x56678
        return
end
EsoDoom.AotBlockInsnCounts[0x59aa4] = 3

EsoDoom.AotBlocks[0x59ab0] = function(S)
        -- 0x00059ab0 JAL
        S.pc = 0x58d18
        return
end
EsoDoom.AotBlockInsnCounts[0x59ab0] = 1

EsoDoom.AotBlocks[0x59ad4] = function(S)
        -- 0x00059ad4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059ad8 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059adc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059ae0 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00059ae4 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00059ae8 ADDI
        S.R11 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059aec BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59e24 else S.pc = 0x59af0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ad4] = 7

EsoDoom.AotBlocks[0x59af0] = function(S)
        -- 0x00059af0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059af4 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059af8 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059afc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b00 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b04 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b08 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a030 else S.pc = 0x59b0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59af0] = 7

EsoDoom.AotBlocks[0x59b0c] = function(S)
        -- 0x00059b0c LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00059b10 LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059b14 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b18 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00059b1c SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x00059b20 SW
        S.mem[(S.R11 + (4))] = S.R15
        -- 0x00059b24 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b28 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b2c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b30 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059b34 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59ffc else S.pc = 0x59b38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b0c] = 11

EsoDoom.AotBlocks[0x59b38] = function(S)
        -- 0x00059b38 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00059b3c FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00059b40 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059b44 OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x00059b48 ADDI
        S.R8 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00059b4c BNE
        if S.R14 ~= S.R0 then S.pc = 0x59f74 else S.pc = 0x59b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b38] = 6

EsoDoom.AotBlocks[0x59b50] = function(S)
        -- 0x00059b50 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b54 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00059b58 ADDI
        S.R15 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00059b5c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b60 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b64 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059b68 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00059b6c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b70 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a460 else S.pc = 0x59b74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b50] = 9

EsoDoom.AotBlocks[0x59b74] = function(S)
        -- 0x00059b74 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059b78 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00059b7c ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00059b80 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b84 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00059b88 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059b8c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b90 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b94 SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x00059b98 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b9c ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059ba0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c44 else S.pc = 0x59ba4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b74] = 12

EsoDoom.AotBlocks[0x59b78] = function(S)
        -- 0x00059b78 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00059b7c ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00059b80 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059b84 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00059b88 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059b8c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059b90 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059b94 SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x00059b98 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059b9c ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059ba0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58c44 else S.pc = 0x59ba4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b78] = 11

EsoDoom.AotBlocks[0x59ba4] = function(S)
        -- 0x00059ba4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059ba8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059bac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059bb0 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059bb4 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059bb8 JAL
        S.R1 = 0x59bbc
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59ba4] = 6

EsoDoom.AotBlocks[0x59bbc] = function(S)
        -- 0x00059bbc BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x59bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59bbc] = 1

EsoDoom.AotBlocks[0x59bc0] = function(S)
        -- 0x00059bc0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059bc4 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059bc8 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059bcc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059bd0 JAL
        S.pc = 0x58c44
        return
end
EsoDoom.AotBlockInsnCounts[0x59bc0] = 5

EsoDoom.AotBlocks[0x59c78] = function(S)
        -- 0x00059c78 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059c7c BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e5c else S.pc = 0x59c80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c78] = 2

EsoDoom.AotBlocks[0x59c80] = function(S)
        -- 0x00059c80 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059c84 ADDI
        S.R9 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00059c88 BLT
        do local a = S.R15; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a424 else S.pc = 0x59c8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c80] = 3

EsoDoom.AotBlocks[0x59c8c] = function(S)
        -- 0x00059c8c BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59cbc else S.pc = 0x59c90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c8c] = 1

EsoDoom.AotBlocks[0x59c90] = function(S)
        -- 0x00059c90 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059c94 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059c98 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059c9c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00059ca0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059ca4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059ca8 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00059cac ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059cb0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059cb4 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59cbc else S.pc = 0x59cb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c90] = 10

EsoDoom.AotBlocks[0x59cb8] = function(S)
        -- 0x00059cb8 JAL
        S.pc = 0x5ad7c
        return
end
EsoDoom.AotBlockInsnCounts[0x59cb8] = 1

EsoDoom.AotBlocks[0x59cbc] = function(S)
        -- 0x00059cbc XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R9, 0xffffffff), 0xFFFFFFFF)
        -- 0x00059cc0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00059cc4 AND
        S.R9 = EsoDoom.BitAnd(S.R9, S.R14)
        -- 0x00059cc8 SUB
        S.R9 = BitAnd((S.R31 - S.R9), 0xFFFFFFFF)
        -- 0x00059ccc BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a5e4 else S.pc = 0x59cd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cbc] = 5

EsoDoom.AotBlocks[0x59cd0] = function(S)
        -- 0x00059cd0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x00059cd4 ADD
        S.R26 = BitAnd((S.R25 + S.R31), 0xFFFFFFFF)
        -- 0x00059cd8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5a670 else S.pc = 0x59cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cd0] = 3

EsoDoom.AotBlocks[0x59cdc] = function(S)
        -- 0x00059cdc LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059ce0 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059ce4 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59cf4 else S.pc = 0x59ce8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cdc] = 3

EsoDoom.AotBlocks[0x59ce8] = function(S)
        -- 0x00059ce8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x00059cec BNE
        if S.R14 ~= S.R0 then S.pc = 0x59cf4 else S.pc = 0x59cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ce8] = 2

EsoDoom.AotBlocks[0x59cf0] = function(S)
        -- 0x00059cf0 JAL
        S.pc = 0x5ae34
        return
end
EsoDoom.AotBlockInsnCounts[0x59cf0] = 1

EsoDoom.AotBlocks[0x59cf4] = function(S)
        -- 0x00059cf4 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059cf8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00059cfc LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059d00 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00059d04 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00059d08 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00059d0c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00059d10 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059d14 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00059d18 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059d1c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059d20 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d28 else S.pc = 0x59d24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cf4] = 12

EsoDoom.AotBlocks[0x59d24] = function(S)
        -- 0x00059d24 JAL
        S.pc = 0x5b2d8
        return
end
EsoDoom.AotBlockInsnCounts[0x59d24] = 1

EsoDoom.AotBlocks[0x59d28] = function(S)
        -- 0x00059d28 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059d2c ADD
        S.R15 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00059d30 SUB
        S.R22 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x00059d34 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00059d38 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d40 else S.pc = 0x59d3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d28] = 5

EsoDoom.AotBlocks[0x59d3c] = function(S)
        -- 0x00059d3c ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059d40 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d70 else S.pc = 0x59d44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d3c] = 2

EsoDoom.AotBlocks[0x59d40] = function(S)
        -- 0x00059d40 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d70 else S.pc = 0x59d44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d40] = 1

EsoDoom.AotBlocks[0x59d44] = function(S)
        -- 0x00059d44 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059d48 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00059d4c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059d50 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059d54 SW
        S.mem[(S.R8 + (4))] = S.R22
        -- 0x00059d58 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059d5c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00059d60 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059d64 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059d68 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d70 else S.pc = 0x59d6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d44] = 10

EsoDoom.AotBlocks[0x59d6c] = function(S)
        -- 0x00059d6c JAL
        S.pc = 0x5b41c
        return
end
EsoDoom.AotBlockInsnCounts[0x59d6c] = 1

EsoDoom.AotBlocks[0x59d70] = function(S)
        -- 0x00059d70 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R22, 0xffffffff), 0xFFFFFFFF)
        -- 0x00059d74 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00059d78 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R15)
        -- 0x00059d7c SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00059d80 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59d88 else S.pc = 0x59d84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d70] = 5

EsoDoom.AotBlocks[0x59d84] = function(S)
        -- 0x00059d84 JAL
        S.pc = 0x58c44
        return
end
EsoDoom.AotBlockInsnCounts[0x59d84] = 1

EsoDoom.AotBlocks[0x59d88] = function(S)
        -- 0x00059d88 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059d8c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059d90 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59d98 else S.pc = 0x59d94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d88] = 3

EsoDoom.AotBlocks[0x59d94] = function(S)
        -- 0x00059d94 JAL
        S.pc = 0x5b810
        return
end
EsoDoom.AotBlockInsnCounts[0x59d94] = 1

EsoDoom.AotBlocks[0x59d98] = function(S)
        -- 0x00059d98 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059d9c ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059da0 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059da4 ADDI
        S.R8 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059da8 AUIPC
        S.R25 = 0x47cda8
        -- 0x00059dac ADDI
        S.R25 = BitAnd((S.R25 + (-308)), 0xFFFFFFFF)
        -- 0x00059db0 ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059db4 JAL
        S.pc = 0x59dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x59d98] = 8

EsoDoom.AotBlocks[0x59db8] = function(S)
        -- 0x00059db8 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x00059dbc BGE
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5aa80 else S.pc = 0x59dc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59db8] = 2

EsoDoom.AotBlocks[0x59dc0] = function(S)
        -- 0x00059dc0 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059dc4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059dc8 SW
        S.mem[(S.R14 + (0))] = S.R25
        -- 0x00059dcc SW
        S.mem[(S.R14 + (4))] = S.R22
        -- 0x00059dd0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059dd4 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00059dd8 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00059ddc BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59db8 else S.pc = 0x59de0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59dc0] = 8

EsoDoom.AotBlocks[0x59de0] = function(S)
        -- 0x00059de0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059de4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059de8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059dec JAL
        S.R1 = 0x59df0
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59de0] = 4

EsoDoom.AotBlocks[0x59df0] = function(S)
        -- 0x00059df0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x59df4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59df0] = 1

EsoDoom.AotBlocks[0x59df4] = function(S)
        -- 0x00059df4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059df8 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059dfc ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059e00 JAL
        S.pc = 0x59db8
        return
end
EsoDoom.AotBlockInsnCounts[0x59df4] = 4

EsoDoom.AotBlocks[0x59e24] = function(S)
        -- 0x00059e24 AND
        S.R10 = EsoDoom.BitAnd(S.R27, S.R14)
        -- 0x00059e28 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59af0 else S.pc = 0x59e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e24] = 2

EsoDoom.AotBlocks[0x59e2c] = function(S)
        -- 0x00059e2c SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059e30 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059e34 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059e38 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059e3c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059e40 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b78 else S.pc = 0x59e44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e2c] = 6

EsoDoom.AotBlocks[0x59e44] = function(S)
        -- 0x00059e44 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059e48 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059e4c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059e50 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059e54 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059e58 JAL
        S.R1 = 0x59e5c
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59e44] = 6

EsoDoom.AotBlocks[0x59e5c] = function(S)
        -- 0x00059e5c BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x59e60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e5c] = 1

EsoDoom.AotBlocks[0x59e60] = function(S)
        -- 0x00059e60 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059e64 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059e68 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059e6c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059e70 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059e74 JAL
        S.pc = 0x59b78
        return
end
EsoDoom.AotBlockInsnCounts[0x59e60] = 6

EsoDoom.AotBlocks[0x59f74] = function(S)
        -- 0x00059f74 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059f78 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059f7c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b78 else S.pc = 0x59f80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f74] = 3

EsoDoom.AotBlocks[0x59f80] = function(S)
        -- 0x00059f80 ADDI
        S.R15 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00059f84 AUIPC
        S.R26 = 0x47cf84
        -- 0x00059f88 ADDI
        S.R26 = BitAnd((S.R26 + (-784)), 0xFFFFFFFF)
        -- 0x00059f8c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a440 else S.pc = 0x59f90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f80] = 4

EsoDoom.AotBlocks[0x59f90] = function(S)
        -- 0x00059f90 ADDI
        S.R26 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059f94 ADDI
        S.R9 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059f98 ADDI
        S.R22 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059f9c ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059fa0 AUIPC
        S.R24 = 0x47cfa0
        -- 0x00059fa4 ADDI
        S.R24 = BitAnd((S.R24 + (-812)), 0xFFFFFFFF)
        -- 0x00059fa8 ADDI
        S.R8 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059fac JAL
        S.pc = 0x59fb8
        return
end
EsoDoom.AotBlockInsnCounts[0x59f90] = 8

EsoDoom.AotBlocks[0x59fb0] = function(S)
        -- 0x00059fb0 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x00059fb4 BGE
        do local a = S.R9; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a430 else S.pc = 0x59fb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59fb0] = 2

EsoDoom.AotBlocks[0x59fb8] = function(S)
        -- 0x00059fb8 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059fbc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059fc0 SW
        S.mem[(S.R11 + (0))] = S.R24
        -- 0x00059fc4 SW
        S.mem[(S.R11 + (4))] = S.R9
        -- 0x00059fc8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059fcc SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059fd0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059fd4 BGE
        do local a = S.R22; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59fb0 else S.pc = 0x59fd8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59fb8] = 8

EsoDoom.AotBlocks[0x59fd8] = function(S)
        -- 0x00059fd8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059fdc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059fe0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059fe4 JAL
        S.R1 = 0x59fe8
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59fd8] = 4

EsoDoom.AotBlocks[0x59fe8] = function(S)
        -- 0x00059fe8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x59fec end
        return
end
EsoDoom.AotBlockInsnCounts[0x59fe8] = 1

EsoDoom.AotBlocks[0x59fec] = function(S)
        -- 0x00059fec LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059ff0 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059ff4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059ff8 JAL
        S.pc = 0x59fb0
        return
end
EsoDoom.AotBlockInsnCounts[0x59fec] = 4

EsoDoom.AotBlocks[0x59ffc] = function(S)
        -- 0x00059ffc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a000 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a004 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a008 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a00c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a010 JAL
        S.R1 = 0x5a014
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x59ffc] = 6

EsoDoom.AotBlocks[0x5a014] = function(S)
        -- 0x0005a014 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5a018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a014] = 1

EsoDoom.AotBlocks[0x5a018] = function(S)
        -- 0x0005a018 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a01c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a020 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a024 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a028 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a02c JAL
        S.pc = 0x59b38
        return
end
EsoDoom.AotBlockInsnCounts[0x5a018] = 6

EsoDoom.AotBlocks[0x5a030] = function(S)
        -- 0x0005a030 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a034 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a038 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a03c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a040 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a044 JAL
        S.R1 = 0x5a048
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a030] = 6

EsoDoom.AotBlocks[0x5a048] = function(S)
        -- 0x0005a048 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5a04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a048] = 1

EsoDoom.AotBlocks[0x5a04c] = function(S)
        -- 0x0005a04c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a050 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a054 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a058 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a05c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a060 JAL
        S.pc = 0x59b0c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a04c] = 6

EsoDoom.AotBlocks[0x5a064] = function(S)
        -- 0x0005a064 ANDI
        S.R15 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005a068 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5a070 else S.pc = 0x5a06c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a064] = 2

EsoDoom.AotBlocks[0x5a06c] = function(S)
        -- 0x0005a06c JAL
        S.pc = 0x58c44
        return
end
EsoDoom.AotBlockInsnCounts[0x5a06c] = 1

EsoDoom.AotBlocks[0x5a070] = function(S)
        -- 0x0005a070 JAL
        S.pc = 0x592d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5a070] = 1

EsoDoom.AotBlocks[0x5a424] = function(S)
        -- 0x0005a424 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005a428 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59c90 else S.pc = 0x5a42c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a424] = 2

EsoDoom.AotBlocks[0x5a42c] = function(S)
        -- 0x0005a42c JAL
        S.pc = 0x59cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x5a42c] = 1

EsoDoom.AotBlocks[0x5a430] = function(S)
        -- 0x0005a430 ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a434 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005a438 ADDI
        S.R8 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a43c ADDI
        S.R26 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005a440 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0005a444 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005a448 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a44c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005a450 SW
        S.mem[(S.R11 + (0))] = S.R26
        -- 0x0005a454 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0005a458 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a45c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b74 else S.pc = 0x5a460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a430] = 12

EsoDoom.AotBlocks[0x5a440] = function(S)
        -- 0x0005a440 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0005a444 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005a448 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a44c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005a450 SW
        S.mem[(S.R11 + (0))] = S.R26
        -- 0x0005a454 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0005a458 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a45c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59b74 else S.pc = 0x5a460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a440] = 8

EsoDoom.AotBlocks[0x5a460] = function(S)
        -- 0x0005a460 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a464 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a468 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a46c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a470 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a474 JAL
        S.R1 = 0x5a478
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a460] = 6

EsoDoom.AotBlocks[0x5a478] = function(S)
        -- 0x0005a478 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5a47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a478] = 1

EsoDoom.AotBlocks[0x5a47c] = function(S)
        -- 0x0005a47c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a480 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a484 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a488 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a48c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a490 JAL
        S.pc = 0x59b78
        return
end
EsoDoom.AotBlockInsnCounts[0x5a47c] = 6

EsoDoom.AotBlocks[0x5a52c] = function(S)
        -- 0x0005a52c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a530 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a534 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a538 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a53c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a540 JAL
        S.R1 = 0x5a544
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a52c] = 6

EsoDoom.AotBlocks[0x5a544] = function(S)
        -- 0x0005a544 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5a548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a544] = 1

EsoDoom.AotBlocks[0x5a548] = function(S)
        -- 0x0005a548 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a54c LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a550 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a554 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a558 JAL
        S.pc = 0x5930c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a548] = 5

EsoDoom.AotBlocks[0x5a590] = function(S)
        -- 0x0005a590 ADDI
        S.R11 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0005a594 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a598 JAL
        S.R1 = 0x5a59c
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5a590] = 3

EsoDoom.AotBlocks[0x5a59c] = function(S)
        -- 0x0005a59c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a5a0 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005a5a4 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0005a5a8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5a5b0 else S.pc = 0x5a5ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a59c] = 4

EsoDoom.AotBlocks[0x5a5ac] = function(S)
        -- 0x0005a5ac JAL
        S.pc = 0x5ba1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5ac] = 1

EsoDoom.AotBlocks[0x5a5b0] = function(S)
        -- 0x0005a5b0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a5b4 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x0005a5b8 SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x0005a5bc SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0005a5c0 SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x0005a5c4 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x0005a5c8 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x0005a5cc SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0005a5d0 SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x0005a5d4 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x0005a5d8 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0005a5dc SW
        S.mem[(S.R14 + (20))] = S.R15
        -- 0x0005a5e0 JAL
        S.pc = 0x58a44
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5b0] = 13

EsoDoom.AotBlocks[0x5a5e4] = function(S)
        -- 0x0005a5e4 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005a5e8 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a5ec AUIPC
        S.R26 = 0x47c5ec
        -- 0x0005a5f0 ADDI
        S.R26 = BitAnd((S.R26 + (1672)), 0xFFFFFFFF)
        -- 0x0005a5f4 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ac14 else S.pc = 0x5a5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5e4] = 5

EsoDoom.AotBlocks[0x5a5f8] = function(S)
        -- 0x0005a5f8 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a5fc LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a600 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a604 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a608 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a60c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005a610 AUIPC
        S.R9 = 0x47c610
        -- 0x0005a614 ADDI
        S.R9 = BitAnd((S.R9 + (1636)), 0xFFFFFFFF)
        -- 0x0005a618 ADDI
        S.R26 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005a61c JAL
        S.pc = 0x5a628
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5f8] = 10

EsoDoom.AotBlocks[0x5a620] = function(S)
        -- 0x0005a620 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a624 BGE
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5abfc else S.pc = 0x5a628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a620] = 2

EsoDoom.AotBlocks[0x5a628] = function(S)
        -- 0x0005a628 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005a62c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005a630 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0005a634 SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005a638 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a63c SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005a640 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005a644 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a620 else S.pc = 0x5a648 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a628] = 8

EsoDoom.AotBlocks[0x5a648] = function(S)
        -- 0x0005a648 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a64c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005a650 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a654 JAL
        S.R1 = 0x5a658
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a648] = 4

EsoDoom.AotBlocks[0x5a658] = function(S)
        -- 0x0005a658 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5a65c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a658] = 1

EsoDoom.AotBlocks[0x5a65c] = function(S)
        -- 0x0005a65c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a660 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a664 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a668 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a66c JAL
        S.pc = 0x5a620
        return
end
EsoDoom.AotBlockInsnCounts[0x5a65c] = 5

EsoDoom.AotBlocks[0x5a670] = function(S)
        -- 0x0005a670 LW
        S.R24 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a674 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a678 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R24, S.R15), 0xFFFFFFFF)
        -- 0x0005a67c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5a684 else S.pc = 0x5a680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a670] = 4

EsoDoom.AotBlocks[0x5a680] = function(S)
        -- 0x0005a680 JAL
        S.pc = 0x5b9e4
        return
end
EsoDoom.AotBlockInsnCounts[0x5a680] = 1

EsoDoom.AotBlocks[0x5a684] = function(S)
        -- 0x0005a684 LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005a688 SW
        S.mem[(S.R2 + (72))] = S.R25
        -- 0x0005a68c SW
        S.mem[(S.R2 + (84))] = S.R27
        -- 0x0005a690 ADD
        S.R9 = BitAnd((S.R25 + S.R13), 0xFFFFFFFF)
        -- 0x0005a694 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005a698 ADDI
        S.R25 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a69c LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005a6a0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a6a4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a6a8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005a6ac AUIPC
        S.R13 = 0x47c6ac
        -- 0x0005a6b0 ADDI
        S.R13 = BitAnd((S.R13 + (1480)), 0xFFFFFFFF)
        -- 0x0005a6b4 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a6b8 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005a6bc SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x0005a6c0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005a6c4 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a758 else S.pc = 0x5a6c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a684] = 17

EsoDoom.AotBlocks[0x5a6c4] = function(S)
        -- 0x0005a6c4 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a758 else S.pc = 0x5a6c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6c4] = 1

EsoDoom.AotBlocks[0x5a6c8] = function(S)
        -- 0x0005a6c8 ADDI
        S.R27 = BitAnd((S.R27 + (-1)), 0xFFFFFFFF)
        -- 0x0005a6cc ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x0005a6d0 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a6d4 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005a6d8 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x0005a6dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a6e0 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0005a6e4 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x0005a6e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a6ec SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a6f0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a6f4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a8c4 else S.pc = 0x5a6f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6c8] = 12

EsoDoom.AotBlocks[0x5a6d0] = function(S)
        -- 0x0005a6d0 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a6d4 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005a6d8 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x0005a6dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a6e0 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0005a6e4 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x0005a6e8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a6ec SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a6f0 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a6f4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a8c4 else S.pc = 0x5a6f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6d0] = 10

EsoDoom.AotBlocks[0x5a6f8] = function(S)
        -- 0x0005a6f8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a6fc SUB
        S.R18 = BitAnd((S.R9 - S.R25), 0xFFFFFFFF)
        -- 0x0005a700 ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a704 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a70c else S.pc = 0x5a708 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6f8] = 4

EsoDoom.AotBlocks[0x5a708] = function(S)
        -- 0x0005a708 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005a70c BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a738 else S.pc = 0x5a710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a708] = 2

EsoDoom.AotBlocks[0x5a70c] = function(S)
        -- 0x0005a70c BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a738 else S.pc = 0x5a710 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a70c] = 1

EsoDoom.AotBlocks[0x5a710] = function(S)
        -- 0x0005a710 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a714 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a718 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a71c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a720 SW
        S.mem[(S.R11 + (0))] = S.R25
        -- 0x0005a724 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a728 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a72c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5aabc else S.pc = 0x5a730 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a710] = 8

EsoDoom.AotBlocks[0x5a730] = function(S)
        -- 0x0005a730 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a734 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a738 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005a73c SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0005a740 AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x0005a744 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005a748 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7b0 else S.pc = 0x5a74c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a730] = 7

EsoDoom.AotBlocks[0x5a738] = function(S)
        -- 0x0005a738 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005a73c SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0005a740 AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x0005a744 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005a748 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7b0 else S.pc = 0x5a74c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a738] = 5

EsoDoom.AotBlocks[0x5a74c] = function(S)
        -- 0x0005a74c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x0005a750 BLT
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a6c4 else S.pc = 0x5a754 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a74c] = 2

EsoDoom.AotBlocks[0x5a754] = function(S)
        -- 0x0005a754 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b260 else S.pc = 0x5a758 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a754] = 1

EsoDoom.AotBlocks[0x5a758] = function(S)
        -- 0x0005a758 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0005a75c JAL
        S.pc = 0x5a6d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a758] = 2

EsoDoom.AotBlocks[0x5a7b0] = function(S)
        -- 0x0005a7b0 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a7b4 AUIPC
        S.R31 = 0x47c7b4
        -- 0x0005a7b8 ADDI
        S.R31 = BitAnd((S.R31 + (1216)), 0xFFFFFFFF)
        -- 0x0005a7bc BGE
        do local a = S.R22; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a848 else S.pc = 0x5a7c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7b0] = 4

EsoDoom.AotBlocks[0x5a7c0] = function(S)
        -- 0x0005a7c0 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x0005a7c4 SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005a7c8 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a7cc ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a7d0 JAL
        S.pc = 0x5a7dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7c0] = 5

EsoDoom.AotBlocks[0x5a7d4] = function(S)
        -- 0x0005a7d4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a7d8 BGE
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a830 else S.pc = 0x5a7dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7d4] = 2

EsoDoom.AotBlocks[0x5a7dc] = function(S)
        -- 0x0005a7dc ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005a7e0 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a7e4 SW
        S.mem[(S.R11 + (0))] = S.R13
        -- 0x0005a7e8 SW
        S.mem[(S.R11 + (4))] = S.R22
        -- 0x0005a7ec SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a7f0 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a7f4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a7f8 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a7d4 else S.pc = 0x5a7fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7dc] = 8

EsoDoom.AotBlocks[0x5a7fc] = function(S)
        -- 0x0005a7fc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a800 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a804 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a808 JAL
        S.R1 = 0x5a80c
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7fc] = 4

EsoDoom.AotBlocks[0x5a80c] = function(S)
        -- 0x0005a80c BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b298 else S.pc = 0x5a810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a80c] = 1

EsoDoom.AotBlocks[0x5a810] = function(S)
        -- 0x0005a810 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a814 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a818 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a81c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a820 AUIPC
        S.R13 = 0x47c820
        -- 0x0005a824 ADDI
        S.R13 = BitAnd((S.R13 + (1108)), 0xFFFFFFFF)
        -- 0x0005a828 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a82c BLT
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7dc else S.pc = 0x5a830 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a810] = 8

EsoDoom.AotBlocks[0x5a830] = function(S)
        -- 0x0005a830 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a834 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a838 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a83c LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005a840 AUIPC
        S.R31 = 0x47c840
        -- 0x0005a844 ADDI
        S.R31 = BitAnd((S.R31 + (1076)), 0xFFFFFFFF)
        -- 0x0005a848 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a84c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a850 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a854 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a858 SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x0005a85c SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a860 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b2a0 else S.pc = 0x5a864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a830] = 13

EsoDoom.AotBlocks[0x5a848] = function(S)
        -- 0x0005a848 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a84c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a850 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a854 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a858 SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x0005a85c SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a860 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b2a0 else S.pc = 0x5a864 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a848] = 7

EsoDoom.AotBlocks[0x5a864] = function(S)
        -- 0x0005a864 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a868 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a86c JAL
        S.pc = 0x5a74c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a864] = 3

EsoDoom.AotBlocks[0x5a8c4] = function(S)
        -- 0x0005a8c4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a8c8 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a8cc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a8d0 JAL
        S.R1 = 0x5a8d4
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a8c4] = 4

EsoDoom.AotBlocks[0x5a8d4] = function(S)
        -- 0x0005a8d4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b298 else S.pc = 0x5a8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a8d4] = 1

EsoDoom.AotBlocks[0x5a8d8] = function(S)
        -- 0x0005a8d8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a8dc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a8e0 AUIPC
        S.R13 = 0x47c8e0
        -- 0x0005a8e4 ADDI
        S.R13 = BitAnd((S.R13 + (916)), 0xFFFFFFFF)
        -- 0x0005a8e8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a8ec JAL
        S.pc = 0x5a6f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5a8d8] = 6

EsoDoom.AotBlocks[0x5a924] = function(S)
        -- 0x0005a924 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a928 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a92c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a930 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a934 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a938 JAL
        S.R1 = 0x5a93c
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a924] = 6

EsoDoom.AotBlocks[0x5a93c] = function(S)
        -- 0x0005a93c BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a9c else S.pc = 0x5a940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a93c] = 1

EsoDoom.AotBlocks[0x5a940] = function(S)
        -- 0x0005a940 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a944 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a948 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a94c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a950 JAL
        S.pc = 0x592cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5a940] = 5

EsoDoom.AotBlocks[0x5aa80] = function(S)
        -- 0x0005aa80 ADDI
        S.R17 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005aa84 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005aa88 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005aa8c ADDI
        S.R9 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005aa90 ADDI
        S.R26 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005aa94 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005aa98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005aa9c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005aaa0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005aaa4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005aaa8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005aaac ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aab0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5aab8 else S.pc = 0x5aab4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa80] = 13

EsoDoom.AotBlocks[0x5aa94] = function(S)
        -- 0x0005aa94 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005aa98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005aa9c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005aaa0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005aaa4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005aaa8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005aaac ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aab0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5aab8 else S.pc = 0x5aab4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa94] = 8

EsoDoom.AotBlocks[0x5aab4] = function(S)
        -- 0x0005aab4 JAL
        S.pc = 0x58c40
        return
end
EsoDoom.AotBlockInsnCounts[0x5aab4] = 1

EsoDoom.AotBlocks[0x5aab8] = function(S)
        -- 0x0005aab8 JAL
        S.pc = 0x58f04
        return
end
EsoDoom.AotBlockInsnCounts[0x5aab8] = 1

EsoDoom.AotBlocks[0x5aabc] = function(S)
        -- 0x0005aabc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005aac0 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005aac4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005aac8 SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005aacc JAL
        S.R1 = 0x5aad0
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5aabc] = 5

EsoDoom.AotBlocks[0x5aad0] = function(S)
        -- 0x0005aad0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b298 else S.pc = 0x5aad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aad0] = 1

EsoDoom.AotBlocks[0x5aad4] = function(S)
        -- 0x0005aad4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005aad8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005aadc LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005aae0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005aae4 AUIPC
        S.R13 = 0x47cae4
        -- 0x0005aae8 ADDI
        S.R13 = BitAnd((S.R13 + (400)), 0xFFFFFFFF)
        -- 0x0005aaec ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aaf0 JAL
        S.pc = 0x5a738
        return
end
EsoDoom.AotBlockInsnCounts[0x5aad4] = 8

EsoDoom.AotBlocks[0x5abfc] = function(S)
        -- 0x0005abfc LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ac00 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ac04 ADDI
        S.R28 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005ac08 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ac0c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ac10 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ac14 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005ac18 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005ac1c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005ac20 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005ac24 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ac28 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005ac2c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ac30 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005ac34 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59cd0 else S.pc = 0x5ac38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5abfc] = 15

EsoDoom.AotBlocks[0x5ac14] = function(S)
        -- 0x0005ac14 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005ac18 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005ac1c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005ac20 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005ac24 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ac28 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005ac2c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ac30 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005ac34 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59cd0 else S.pc = 0x5ac38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac14] = 9

EsoDoom.AotBlocks[0x5ac38] = function(S)
        -- 0x0005ac38 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ac3c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ac40 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ac44 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005ac48 SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005ac4c SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005ac50 JAL
        S.R1 = 0x5ac54
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac38] = 7

EsoDoom.AotBlocks[0x5ac54] = function(S)
        -- 0x0005ac54 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ac5c else S.pc = 0x5ac58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac54] = 1

EsoDoom.AotBlocks[0x5ac58] = function(S)
        -- 0x0005ac58 JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac58] = 1

EsoDoom.AotBlocks[0x5ac5c] = function(S)
        -- 0x0005ac5c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ac60 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005ac64 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ac68 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ac6c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ac70 JAL
        S.pc = 0x59cd0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac5c] = 6

EsoDoom.AotBlocks[0x5ad30] = function(S)
        -- 0x0005ad30 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ad34 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ad38 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ad3c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005ad40 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005ad44 JAL
        S.R1 = 0x5ad48
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad30] = 6

EsoDoom.AotBlocks[0x5ad48] = function(S)
        -- 0x0005ad48 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ad50 else S.pc = 0x5ad4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad48] = 1

EsoDoom.AotBlocks[0x5ad4c] = function(S)
        -- 0x0005ad4c JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad4c] = 1

EsoDoom.AotBlocks[0x5ad50] = function(S)
        -- 0x0005ad50 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005ad54 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ad58 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ad5c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ad60 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ad64 JAL
        S.pc = 0x58e94
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad50] = 6

EsoDoom.AotBlocks[0x5ad7c] = function(S)
        -- 0x0005ad7c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ad80 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ad84 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ad88 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005ad8c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005ad90 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005ad94 JAL
        S.R1 = 0x5ad98
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad7c] = 7

EsoDoom.AotBlocks[0x5ad98] = function(S)
        -- 0x0005ad98 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ada0 else S.pc = 0x5ad9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad98] = 1

EsoDoom.AotBlocks[0x5ad9c] = function(S)
        -- 0x0005ad9c JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad9c] = 1

EsoDoom.AotBlocks[0x5ada0] = function(S)
        -- 0x0005ada0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ada4 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005ada8 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005adac LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005adb0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005adb4 JAL
        S.pc = 0x59cbc
        return
end
EsoDoom.AotBlockInsnCounts[0x5ada0] = 6

EsoDoom.AotBlocks[0x5adb8] = function(S)
        -- 0x0005adb8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005adbc BNE
        if S.R14 ~= S.R0 then S.pc = 0x5adc4 else S.pc = 0x5adc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5adb8] = 2

EsoDoom.AotBlocks[0x5adc0] = function(S)
        -- 0x0005adc0 JAL
        S.pc = 0x58c44
        return
end
EsoDoom.AotBlockInsnCounts[0x5adc0] = 1

EsoDoom.AotBlocks[0x5adc4] = function(S)
        -- 0x0005adc4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005adc8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005adcc LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005add0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005add4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005add8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0005addc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ade0 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005ade4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005ade8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005adec BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b374 else S.pc = 0x5adf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5adc4] = 11

EsoDoom.AotBlocks[0x5adf0] = function(S)
        -- 0x0005adf0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005adf4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005adf8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005adfc SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005ae00 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005ae04 JAL
        S.R1 = 0x5ae08
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5adf0] = 6

EsoDoom.AotBlocks[0x5ae08] = function(S)
        -- 0x0005ae08 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ae10 else S.pc = 0x5ae0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae08] = 1

EsoDoom.AotBlocks[0x5ae0c] = function(S)
        -- 0x0005ae0c JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae0c] = 1

EsoDoom.AotBlocks[0x5ae10] = function(S)
        -- 0x0005ae10 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005ae14 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ae18 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005ae1c LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ae20 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ae24 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ae28 JAL
        S.pc = 0x58ed8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae10] = 7

EsoDoom.AotBlocks[0x5ae34] = function(S)
        -- 0x0005ae34 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ae38 ADD
        S.R15 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005ae3c SUB
        S.R22 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005ae40 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x0005ae44 BLT
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5ae4c else S.pc = 0x5ae48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae34] = 5

EsoDoom.AotBlocks[0x5ae48] = function(S)
        -- 0x0005ae48 JAL
        S.pc = 0x59d70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae48] = 1

EsoDoom.AotBlocks[0x5ae4c] = function(S)
        -- 0x0005ae4c ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ae50 JAL
        S.pc = 0x59d70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae4c] = 2

EsoDoom.AotBlocks[0x5b260] = function(S)
        -- 0x0005b260 ADDI
        S.R26 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005b264 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x0005b268 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005b26c LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005b270 LW
        S.R27 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005b274 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005b278 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b27c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005b280 BLTU
        if S.R30 < S.R26 then S.pc = 0x5b288 else S.pc = 0x5b284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b260] = 9

EsoDoom.AotBlocks[0x5b280] = function(S)
        -- 0x0005b280 BLTU
        if S.R30 < S.R26 then S.pc = 0x5b288 else S.pc = 0x5b284 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b280] = 1

EsoDoom.AotBlocks[0x5b284] = function(S)
        -- 0x0005b284 JAL
        S.pc = 0x59cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b284] = 1

EsoDoom.AotBlocks[0x5b288] = function(S)
        -- 0x0005b288 ADDI
        S.R26 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0005b28c JAL
        S.pc = 0x59cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b288] = 2

EsoDoom.AotBlocks[0x5b298] = function(S)
        -- 0x0005b298 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b29c JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b298] = 2

EsoDoom.AotBlocks[0x5b2a0] = function(S)
        -- 0x0005b2a0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b2a4 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b2a8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b2ac SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005b2b0 JAL
        S.R1 = 0x5b2b4
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2a0] = 5

EsoDoom.AotBlocks[0x5b2b4] = function(S)
        -- 0x0005b2b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b298 else S.pc = 0x5b2b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2b4] = 1

EsoDoom.AotBlocks[0x5b2b8] = function(S)
        -- 0x0005b2b8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b2bc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b2c0 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b2c4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b2c8 AUIPC
        S.R13 = 0x47d2c8
        -- 0x0005b2cc ADDI
        S.R13 = BitAnd((S.R13 + (-1620)), 0xFFFFFFFF)
        -- 0x0005b2d0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b2d4 JAL
        S.pc = 0x5a74c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2b8] = 8

EsoDoom.AotBlocks[0x5b2c0] = function(S)
        -- 0x0005b2c0 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b2c4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b2c8 AUIPC
        S.R13 = 0x47d2c8
        -- 0x0005b2cc ADDI
        S.R13 = BitAnd((S.R13 + (-1620)), 0xFFFFFFFF)
        -- 0x0005b2d0 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b2d4 JAL
        S.pc = 0x5a74c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2c0] = 6

EsoDoom.AotBlocks[0x5b2d8] = function(S)
        -- 0x0005b2d8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b2dc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b2e0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b2e4 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b2e8 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b2ec JAL
        S.R1 = 0x5b2f0
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2d8] = 6

EsoDoom.AotBlocks[0x5b2f0] = function(S)
        -- 0x0005b2f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b2f8 else S.pc = 0x5b2f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2f0] = 1

EsoDoom.AotBlocks[0x5b2f4] = function(S)
        -- 0x0005b2f4 JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2f4] = 1

EsoDoom.AotBlocks[0x5b2f8] = function(S)
        -- 0x0005b2f8 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b2fc LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b300 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b304 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b308 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b30c JAL
        S.pc = 0x59d28
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2f8] = 6

EsoDoom.AotBlocks[0x5b374] = function(S)
        -- 0x0005b374 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005b378 JAL
        S.pc = 0x58ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b374] = 2

EsoDoom.AotBlocks[0x5b41c] = function(S)
        -- 0x0005b41c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b420 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b424 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b428 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b42c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b430 JAL
        S.R1 = 0x5b434
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b41c] = 6

EsoDoom.AotBlocks[0x5b434] = function(S)
        -- 0x0005b434 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b43c else S.pc = 0x5b438 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b434] = 1

EsoDoom.AotBlocks[0x5b438] = function(S)
        -- 0x0005b438 JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b438] = 1

EsoDoom.AotBlocks[0x5b43c] = function(S)
        -- 0x0005b43c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b440 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b444 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b448 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b44c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b450 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b454 SUB
        S.R9 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0005b458 JAL
        S.pc = 0x59d70
        return
end
EsoDoom.AotBlockInsnCounts[0x5b43c] = 8

EsoDoom.AotBlocks[0x5b45c] = function(S)
        -- 0x0005b45c ADDI
        S.R14 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x0005b460 SUB
        S.R9 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005b464 AUIPC
        S.R26 = 0x47d464
        -- 0x0005b468 ADDI
        S.R26 = BitAnd((S.R26 + (-2032)), 0xFFFFFFFF)
        -- 0x0005b46c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b550 else S.pc = 0x5b470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b45c] = 5

EsoDoom.AotBlocks[0x5b470] = function(S)
        -- 0x0005b470 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b474 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b478 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005b47c ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b480 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b484 AUIPC
        S.R8 = 0x47c484
        -- 0x0005b488 ADDI
        S.R8 = BitAnd((S.R8 + (2032)), 0xFFFFFFFF)
        -- 0x0005b48c ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005b490 JAL
        S.pc = 0x5b49c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b470] = 9

EsoDoom.AotBlocks[0x5b494] = function(S)
        -- 0x0005b494 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x0005b498 BGE
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b53c else S.pc = 0x5b49c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b494] = 2

EsoDoom.AotBlocks[0x5b49c] = function(S)
        -- 0x0005b49c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005b4a0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b4a4 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x0005b4a8 SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005b4ac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b4b0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b4b4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005b4b8 BGE
        do local a = S.R24; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b494 else S.pc = 0x5b4bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b49c] = 8

EsoDoom.AotBlocks[0x5b4bc] = function(S)
        -- 0x0005b4bc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b4c0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b4c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b4c8 JAL
        S.R1 = 0x5b4cc
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4bc] = 4

EsoDoom.AotBlocks[0x5b4cc] = function(S)
        -- 0x0005b4cc BEQ
        if S.R10 == S.R0 then S.pc = 0x5b4d4 else S.pc = 0x5b4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4cc] = 1

EsoDoom.AotBlocks[0x5b4d0] = function(S)
        -- 0x0005b4d0 JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4d0] = 1

EsoDoom.AotBlocks[0x5b4d4] = function(S)
        -- 0x0005b4d4 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b4d8 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005b4dc ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b4e0 JAL
        S.pc = 0x5b494
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4d4] = 4

EsoDoom.AotBlocks[0x5b53c] = function(S)
        -- 0x0005b53c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b540 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b544 ADDI
        S.R9 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005b548 ADDI
        S.R26 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b54c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005b550 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005b554 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b558 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b55c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b560 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005b564 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005b568 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b56c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b374 else S.pc = 0x5b570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b53c] = 13

EsoDoom.AotBlocks[0x5b550] = function(S)
        -- 0x0005b550 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005b554 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b558 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b55c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b560 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005b564 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005b568 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b56c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b374 else S.pc = 0x5b570 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b550] = 8

EsoDoom.AotBlocks[0x5b570] = function(S)
        -- 0x0005b570 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b574 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b578 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b57c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b580 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b584 JAL
        S.R1 = 0x5b588
        S.pc = 0x5daa0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b570] = 6

EsoDoom.AotBlocks[0x5b588] = function(S)
        -- 0x0005b588 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b590 else S.pc = 0x5b58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b588] = 1

EsoDoom.AotBlocks[0x5b58c] = function(S)
        -- 0x0005b58c JAL
        S.pc = 0x59a9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b58c] = 1

EsoDoom.AotBlocks[0x5b590] = function(S)
        -- 0x0005b590 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b594 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005b598 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b59c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b5a0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b5a4 JAL
        S.pc = 0x58ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b590] = 6

EsoDoom.AotBlocks[0x5b810] = function(S)
        -- 0x0005b810 AUIPC
        S.R26 = 0x47c810
        -- 0x0005b814 ADDI
        S.R26 = BitAnd((S.R26 + (1124)), 0xFFFFFFFF)
        -- 0x0005b818 JAL
        S.pc = 0x5aa94
        return
end
EsoDoom.AotBlockInsnCounts[0x5b810] = 3

EsoDoom.AotBlocks[0x5b940] = function(S)
        -- 0x0005b940 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005b944 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0005b948 JAL
        S.pc = 0x58d50
        return
end
EsoDoom.AotBlockInsnCounts[0x5b940] = 3

EsoDoom.AotBlocks[0x5b9e4] = function(S)
        -- 0x0005b9e4 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b9e8 ADD
        S.R30 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005b9ec JAL
        S.pc = 0x5b280
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9e4] = 3

EsoDoom.AotBlocks[0x5ba1c] = function(S)
        -- 0x0005ba1c ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0005ba20 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x0005ba24 JAL
        S.pc = 0x5b940
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba1c] = 3

EsoDoom.AotBlocks[0x5ba38] = function(S)
        -- 0x0005ba38 ADDI
        S.R2 = BitAnd((S.R2 + (-800)), 0xFFFFFFFF)
        -- 0x0005ba3c SW
        S.mem[(S.R2 + (792))] = S.R8
        -- 0x0005ba40 SW
        S.mem[(S.R2 + (784))] = S.R18
        -- 0x0005ba44 SW
        S.mem[(S.R2 + (796))] = S.R1
        -- 0x0005ba48 SW
        S.mem[(S.R2 + (788))] = S.R9
        -- 0x0005ba4c SW
        S.mem[(S.R2 + (780))] = S.R19
        -- 0x0005ba50 SW
        S.mem[(S.R2 + (776))] = S.R20
        -- 0x0005ba54 SW
        S.mem[(S.R2 + (772))] = S.R21
        -- 0x0005ba58 SW
        S.mem[(S.R2 + (768))] = S.R22
        -- 0x0005ba5c SW
        S.mem[(S.R2 + (764))] = S.R23
        -- 0x0005ba60 SW
        S.mem[(S.R2 + (760))] = S.R24
        -- 0x0005ba64 SW
        S.mem[(S.R2 + (756))] = S.R25
        -- 0x0005ba68 SW
        S.mem[(S.R2 + (752))] = S.R26
        -- 0x0005ba6c SW
        S.mem[(S.R2 + (748))] = S.R27
        -- 0x0005ba70 ADDI
        S.R8 = BitAnd((S.R2 + (800)), 0xFFFFFFFF)
        -- 0x0005ba74 LH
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
        -- 0x0005ba78 SW
        S.mem[(S.R8 + (-752))] = S.R13
        -- 0x0005ba7c LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x0005ba80 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005ba84 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ba88 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5baa8 else S.pc = 0x5ba8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba38] = 21

EsoDoom.AotBlocks[0x5ba8c] = function(S)
        -- 0x0005ba8c LUI
        S.R13 = 0xffffe000
        -- 0x0005ba90 LUI
        S.R12 = 0x2000
        -- 0x0005ba94 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005ba98 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005ba9c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0005baa0 SH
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
        -- 0x0005baa4 SW
        S.mem[(S.R11 + (100))] = S.R15
        -- 0x0005baa8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005baac BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5bab4 else S.pc = 0x5bab0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba8c] = 9

EsoDoom.AotBlocks[0x5baa8] = function(S)
        -- 0x0005baa8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005baac BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5bab4 else S.pc = 0x5bab0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5baa8] = 2

EsoDoom.AotBlocks[0x5bab0] = function(S)
        -- 0x0005bab0 JAL
        S.pc = 0x5d978
        return
end
EsoDoom.AotBlockInsnCounts[0x5bab0] = 1

EsoDoom.AotBlocks[0x5bab4] = function(S)
        -- 0x0005bab4 SW
        S.mem[(S.R8 + (-740))] = S.R10
        -- 0x0005bab8 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005babc ADDI
        S.R10 = BitAnd((S.R8 + (-712)), 0xFFFFFFFF)
        -- 0x0005bac0 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005bac4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bac8 JAL
        S.R1 = 0x5bacc
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5bab4] = 6

EsoDoom.AotBlocks[0x5bacc] = function(S)
        -- 0x0005bacc ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bad0 SW
        S.mem[(S.R8 + (-760))] = S.R0
        -- 0x0005bad4 SW
        S.mem[(S.R8 + (-748))] = S.R0
        -- 0x0005bad8 SW
        S.mem[(S.R8 + (-756))] = S.R0
        -- 0x0005badc SW
        S.mem[(S.R8 + (-744))] = S.R0
        -- 0x0005bae0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bae4 AUIPC
        S.R9 = 0x490ae4
        -- 0x0005bae8 LW
        S.R9 = S.mem[(S.R9 + (2016))] or 0
        -- 0x0005baec JAL
        S.R1 = 0x5baf0
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5bacc] = 9

EsoDoom.AotBlocks[0x5bae4] = function(S)
        -- 0x0005bae4 AUIPC
        S.R9 = 0x490ae4
        -- 0x0005bae8 LW
        S.R9 = S.mem[(S.R9 + (2016))] or 0
        -- 0x0005baec JAL
        S.R1 = 0x5baf0
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5bae4] = 3

EsoDoom.AotBlocks[0x5baf0] = function(S)
        -- 0x0005baf0 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005baf4 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005baf8 ADDI
        S.R14 = BitAnd((S.R8 + (-712)), 0xFFFFFFFF)
        -- 0x0005bafc ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005bb00 ADDI
        S.R11 = BitAnd((S.R8 + (-716)), 0xFFFFFFFF)
        -- 0x0005bb04 JALR
        do local t = S.R9 + (0); S.R1 = 0x5bb08; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5baf0] = 6

EsoDoom.AotBlocks[0x5bb88] = function(S)
        -- 0x0005bb88 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bb8c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bc70 else S.pc = 0x5bb90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb88] = 2

EsoDoom.AotBlocks[0x5bb90] = function(S)
        -- 0x0005bb90 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bb94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bb9c else S.pc = 0x5bb98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb90] = 2

EsoDoom.AotBlocks[0x5bb98] = function(S)
        -- 0x0005bb98 JAL
        S.pc = 0x5d978
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb98] = 1

EsoDoom.AotBlocks[0x5bb9c] = function(S)
        -- 0x0005bb9c LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bba0 LHU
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
        -- 0x0005bba4 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bba8 BEQ
        if S.R19 == S.R0 then S.pc = 0x5bbd4 else S.pc = 0x5bbac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb9c] = 4

EsoDoom.AotBlocks[0x5bbac] = function(S)
        -- 0x0005bbac ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005bbb0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bbb4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005bbb8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005bbbc ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005bbc0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bbc4 JAL
        S.R1 = 0x5bbc8
        S.pc = 0x4bcf4
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbac] = 7

EsoDoom.AotBlocks[0x5bbb4] = function(S)
        -- 0x0005bbb4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005bbb8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005bbbc ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005bbc0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bbc4 JAL
        S.R1 = 0x5bbc8
        S.pc = 0x4bcf4
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbb4] = 5

EsoDoom.AotBlocks[0x5bbc8] = function(S)
        -- 0x0005bbc8 LW
        S.R15 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0005bbcc SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0005bbd0 BNE
        if S.R18 ~= S.R19 then S.pc = 0x5bbb4 else S.pc = 0x5bbd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbc8] = 3

EsoDoom.AotBlocks[0x5bbd4] = function(S)
        -- 0x0005bbd4 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005bbd8 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005bbdc BEQ
        if S.R20 == S.R0 then S.pc = 0x5bbe8 else S.pc = 0x5bbe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbd4] = 3

EsoDoom.AotBlocks[0x5bbdc] = function(S)
        -- 0x0005bbdc BEQ
        if S.R20 == S.R0 then S.pc = 0x5bbe8 else S.pc = 0x5bbe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbdc] = 1

EsoDoom.AotBlocks[0x5bbe0] = function(S)
        -- 0x0005bbe0 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005bbe4 JAL
        S.R1 = 0x5bbe8
        S.pc = 0x4bcf4
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbe0] = 2

EsoDoom.AotBlocks[0x5bbe8] = function(S)
        -- 0x0005bbe8 LW
        S.R10 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bbec ADDI
        S.R2 = BitAnd((S.R8 + (-800)), 0xFFFFFFFF)
        -- 0x0005bbf0 LW
        S.R1 = S.mem[(S.R2 + (796))] or 0
        -- 0x0005bbf4 LW
        S.R8 = S.mem[(S.R2 + (792))] or 0
        -- 0x0005bbf8 LW
        S.R9 = S.mem[(S.R2 + (788))] or 0
        -- 0x0005bbfc LW
        S.R18 = S.mem[(S.R2 + (784))] or 0
        -- 0x0005bc00 LW
        S.R19 = S.mem[(S.R2 + (780))] or 0
        -- 0x0005bc04 LW
        S.R20 = S.mem[(S.R2 + (776))] or 0
        -- 0x0005bc08 LW
        S.R21 = S.mem[(S.R2 + (772))] or 0
        -- 0x0005bc0c LW
        S.R22 = S.mem[(S.R2 + (768))] or 0
        -- 0x0005bc10 LW
        S.R23 = S.mem[(S.R2 + (764))] or 0
        -- 0x0005bc14 LW
        S.R24 = S.mem[(S.R2 + (760))] or 0
        -- 0x0005bc18 LW
        S.R25 = S.mem[(S.R2 + (756))] or 0
        -- 0x0005bc1c LW
        S.R26 = S.mem[(S.R2 + (752))] or 0
        -- 0x0005bc20 LW
        S.R27 = S.mem[(S.R2 + (748))] or 0
        -- 0x0005bc24 ADDI
        S.R2 = BitAnd((S.R2 + (800)), 0xFFFFFFFF)
        -- 0x0005bc28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbe8] = 17

EsoDoom.AotBlocks[0x5bc70] = function(S)
        -- 0x0005bc70 LHU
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
        -- 0x0005bc74 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0005bc78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bb90 else S.pc = 0x5bc7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc70] = 3

EsoDoom.AotBlocks[0x5bc7c] = function(S)
        -- 0x0005bc7c LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bc80 BEQ
        if S.R15 == S.R0 then S.pc = 0x5bbe8 else S.pc = 0x5bc84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc7c] = 2

EsoDoom.AotBlocks[0x5bc84] = function(S)
        -- 0x0005bc84 LW
        S.R14 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bc88 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005bc8c BEQ
        if S.R14 == S.R15 then S.pc = 0x5bb9c else S.pc = 0x5bc90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc84] = 3

EsoDoom.AotBlocks[0x5bc90] = function(S)
        -- 0x0005bc90 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bc94 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bc98 JAL
        S.pc = 0x5bbdc
        return
end
EsoDoom.AotBlockInsnCounts[0x5bc90] = 3

EsoDoom.AotBlocks[0x5bddc] = function(S)
        -- 0x0005bddc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005bde0 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005bde4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bde8 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005bdec ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0005bdf0 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bdf4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005bdf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5be38 else S.pc = 0x5bdfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bddc] = 8

EsoDoom.AotBlocks[0x5bdfc] = function(S)
        -- 0x0005bdfc LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005be00 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005be04 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005be08 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5bddc else S.pc = 0x5be0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bdfc] = 4

EsoDoom.AotBlocks[0x5be0c] = function(S)
        -- 0x0005be0c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005be10 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005be14 JAL
        S.R1 = 0x5be18
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5be0c] = 3

EsoDoom.AotBlocks[0x5be10] = function(S)
        -- 0x0005be10 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005be14 JAL
        S.R1 = 0x5be18
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5be10] = 2

EsoDoom.AotBlocks[0x5be18] = function(S)
        -- 0x0005be18 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5bb88 else S.pc = 0x5be1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be18] = 1

EsoDoom.AotBlocks[0x5be1c] = function(S)
        -- 0x0005be1c LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005be20 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005be24 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005be28 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0005be2c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005be30 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005be34 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bdfc else S.pc = 0x5be38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be1c] = 7

EsoDoom.AotBlocks[0x5be38] = function(S)
        -- 0x0005be38 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005be3c BEQ
        if S.R9 == S.R14 then S.pc = 0x5cc9c else S.pc = 0x5be40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be38] = 2

EsoDoom.AotBlocks[0x5be40] = function(S)
        -- 0x0005be40 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005be44 BEQ
        if S.R9 == S.R14 then S.pc = 0x5caac else S.pc = 0x5be48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be40] = 2

EsoDoom.AotBlocks[0x5be48] = function(S)
        -- 0x0005be48 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005be4c JAL
        S.R1 = 0x5be50
        S.pc = 0x54374
        return
end
EsoDoom.AotBlockInsnCounts[0x5be48] = 2

EsoDoom.AotBlocks[0x5be50] = function(S)
        -- 0x0005be50 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x0005be54 ADDI
        S.R14 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005be58 ADDI
        S.R13 = BitAnd((S.R0 + (355)), 0xFFFFFFFF)
        -- 0x0005be5c SW
        S.mem[(S.R8 + (-776))] = S.R15
        -- 0x0005be60 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be64 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5be70 else S.pc = 0x5be68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be50] = 6

EsoDoom.AotBlocks[0x5be68] = function(S)
        -- 0x0005be68 ADDI
        S.R5 = BitAnd((S.R22 + (-356)), 0xFFFFFFFF)
        -- 0x0005be6c ADDI
        S.R22 = BitAnd((S.R0 + (356)), 0xFFFFFFFF)
        -- 0x0005be70 LUI
        S.R15 = 0xfffff000
        -- 0x0005be74 ADDI
        S.R25 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005be78 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x0005be7c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be80 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R20, 0x780), 0xFFFFFFFF)
        -- 0x0005be84 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005be88 SW
        S.mem[(S.R8 + (-764))] = S.R25
        -- 0x0005be8c SW
        S.mem[(S.R8 + (-780))] = S.R15
        -- 0x0005be90 SW
        S.mem[(S.R8 + (-788))] = S.R0
        -- 0x0005be94 SW
        S.mem[(S.R8 + (-792))] = S.R0
        -- 0x0005be98 SW
        S.mem[(S.R8 + (-784))] = S.R0
        -- 0x0005be9c ADDI
        S.R20 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0005bea0 AUIPC
        S.R16 = 0x47cea0
        -- 0x0005bea4 ADDI
        S.R16 = BitAnd((S.R16 + (-180)), 0xFFFFFFFF)
        -- 0x0005bea8 SW
        S.mem[(S.R8 + (-768))] = S.R27
        -- 0x0005beac ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005beb0 SW
        S.mem[(S.R8 + (-796))] = S.R5
        -- 0x0005beb4 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005beb8 SW
        S.mem[(S.R8 + (-772))] = S.R23
        -- 0x0005bebc LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bec0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bec4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bec8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005becc BLTU
        if S.R20 < S.R14 then S.pc = 0x5c670 else S.pc = 0x5bed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be68] = 26

EsoDoom.AotBlocks[0x5be70] = function(S)
        -- 0x0005be70 LUI
        S.R15 = 0xfffff000
        -- 0x0005be74 ADDI
        S.R25 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005be78 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x0005be7c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005be80 ORI
        S.R9 = BitAnd(EsoDoom.BitOr(S.R20, 0x780), 0xFFFFFFFF)
        -- 0x0005be84 ADDI
        S.R19 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005be88 SW
        S.mem[(S.R8 + (-764))] = S.R25
        -- 0x0005be8c SW
        S.mem[(S.R8 + (-780))] = S.R15
        -- 0x0005be90 SW
        S.mem[(S.R8 + (-788))] = S.R0
        -- 0x0005be94 SW
        S.mem[(S.R8 + (-792))] = S.R0
        -- 0x0005be98 SW
        S.mem[(S.R8 + (-784))] = S.R0
        -- 0x0005be9c ADDI
        S.R20 = BitAnd((S.R0 + (78)), 0xFFFFFFFF)
        -- 0x0005bea0 AUIPC
        S.R16 = 0x47cea0
        -- 0x0005bea4 ADDI
        S.R16 = BitAnd((S.R16 + (-180)), 0xFFFFFFFF)
        -- 0x0005bea8 SW
        S.mem[(S.R8 + (-768))] = S.R27
        -- 0x0005beac ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005beb0 SW
        S.mem[(S.R8 + (-796))] = S.R5
        -- 0x0005beb4 ADDI
        S.R22 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005beb8 SW
        S.mem[(S.R8 + (-772))] = S.R23
        -- 0x0005bebc LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bec0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bec4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bec8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005becc BLTU
        if S.R20 < S.R14 then S.pc = 0x5c670 else S.pc = 0x5bed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be70] = 24

EsoDoom.AotBlocks[0x5bebc] = function(S)
        -- 0x0005bebc LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bec0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bec4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bec8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005becc BLTU
        if S.R20 < S.R14 then S.pc = 0x5c670 else S.pc = 0x5bed0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bebc] = 5

EsoDoom.AotBlocks[0x5bed0] = function(S)
        -- 0x0005bed0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005bed4 ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0005bed8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005bedc ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0005bee0 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bed0] = 5

EsoDoom.AotBlocks[0x5bff8] = function(S)
        -- 0x0005bff8 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005bffc SLLI
        S.R14 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0005c000 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005c004 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0005c008 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005c00c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005c010 ADDI
        S.R21 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c014 SH
        do local a = S.R15 + (6)
          local v = S.R18; local m = a % 4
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
        -- 0x0005c018 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c01c SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005c020 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005c024 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c028 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c02c ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005c030 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005c034 JAL
        S.R1 = 0x5c038
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5bff8] = 16

EsoDoom.AotBlocks[0x5c000] = function(S)
        -- 0x0005c000 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005c004 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0005c008 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005c00c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005c010 ADDI
        S.R21 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c014 SH
        do local a = S.R15 + (6)
          local v = S.R18; local m = a % 4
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
        -- 0x0005c018 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c01c SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005c020 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005c024 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c028 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c02c ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005c030 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005c034 JAL
        S.R1 = 0x5c038
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5c000] = 14

EsoDoom.AotBlocks[0x5c014] = function(S)
        -- 0x0005c014 SH
        do local a = S.R15 + (6)
          local v = S.R18; local m = a % 4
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
        -- 0x0005c018 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c01c SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005c020 ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005c024 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c028 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c02c ADDI
        S.R20 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005c030 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005c034 JAL
        S.R1 = 0x5c038
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5c014] = 9

EsoDoom.AotBlocks[0x5c034] = function(S)
        -- 0x0005c034 JAL
        S.R1 = 0x5c038
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5c034] = 1

EsoDoom.AotBlocks[0x5c038] = function(S)
        -- 0x0005c038 BEQ
        if S.R10 == S.R18 then S.pc = 0x5bb88 else S.pc = 0x5c03c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c038] = 1

EsoDoom.AotBlocks[0x5c03c] = function(S)
        -- 0x0005c03c LW
        S.R15 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c040 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c044 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c048 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c04c SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x0005c050 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0005c054 SB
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
        -- 0x0005c058 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c05c SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005c060 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005c064 BNE
        if S.R27 ~= S.R20 then S.pc = 0x5c074 else S.pc = 0x5c068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c03c] = 11

EsoDoom.AotBlocks[0x5c068] = function(S)
        -- 0x0005c068 LW
        S.R15 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005c06c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c070 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c084 else S.pc = 0x5c074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c068] = 3

EsoDoom.AotBlocks[0x5c074] = function(S)
        -- 0x0005c074 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c078 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c07c ADDI
        S.R10 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005c080 JAL
        S.R1 = 0x5c084
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c074] = 4

EsoDoom.AotBlocks[0x5c084] = function(S)
        -- 0x0005c084 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c088 ADDI
        S.R14 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005c08c ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c090 ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005c094 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c098 JAL
        S.R1 = 0x5c09c
        S.pc = 0x5ed3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c084] = 6

EsoDoom.AotBlocks[0x5c09c] = function(S)
        -- 0x0005c09c ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c0a0 BEQ
        if S.R10 == S.R22 then S.pc = 0x5bb88 else S.pc = 0x5c0a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c09c] = 2

EsoDoom.AotBlocks[0x5c0a4] = function(S)
        -- 0x0005c0a4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c634 else S.pc = 0x5c0a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0a4] = 1

EsoDoom.AotBlocks[0x5c0a8] = function(S)
        -- 0x0005c0a8 ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005c0ac ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c0b0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5c100 else S.pc = 0x5c0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0a8] = 3

EsoDoom.AotBlocks[0x5c0b4] = function(S)
        -- 0x0005c0b4 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005c0b8 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c0bc SUB
        S.R18 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c0c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005c0c4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c0fc else S.pc = 0x5c0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0b4] = 5

EsoDoom.AotBlocks[0x5c0b8] = function(S)
        -- 0x0005c0b8 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c0bc SUB
        S.R18 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c0c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005c0c4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c0fc else S.pc = 0x5c0c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0b8] = 4

EsoDoom.AotBlocks[0x5c0c8] = function(S)
        -- 0x0005c0c8 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c0cc BEQ
        if S.R15 == S.R0 then S.pc = 0x5c0fc else S.pc = 0x5c0d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0c8] = 2

EsoDoom.AotBlocks[0x5c0d0] = function(S)
        -- 0x0005c0d0 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c0d4 SLLI
        S.R11 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0005c0d8 JAL
        S.R1 = 0x5c0dc
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0d0] = 3

EsoDoom.AotBlocks[0x5c0dc] = function(S)
        -- 0x0005c0dc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c0e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5bb90 else S.pc = 0x5c0e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0dc] = 2

EsoDoom.AotBlocks[0x5c0e4] = function(S)
        -- 0x0005c0e4 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c0e8 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c0ec ADD
        S.R19 = BitAnd((S.R10 + S.R18), 0xFFFFFFFF)
        -- 0x0005c0f0 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005c0f4 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0005c0f8 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c0fc ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c100 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c104 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c120 else S.pc = 0x5c108 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0e4] = 9

EsoDoom.AotBlocks[0x5c0fc] = function(S)
        -- 0x0005c0fc ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c100 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c104 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c120 else S.pc = 0x5c108 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c0fc] = 3

EsoDoom.AotBlocks[0x5c100] = function(S)
        -- 0x0005c100 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c104 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c120 else S.pc = 0x5c108 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c100] = 2

EsoDoom.AotBlocks[0x5c108] = function(S)
        -- 0x0005c108 BEQ
        if S.R9 == S.R0 then S.pc = 0x5c130 else S.pc = 0x5c10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c108] = 1

EsoDoom.AotBlocks[0x5c10c] = function(S)
        -- 0x0005c10c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c110 JAL
        S.pc = 0x5c034
        return
end
EsoDoom.AotBlockInsnCounts[0x5c10c] = 2

EsoDoom.AotBlocks[0x5c114] = function(S)
        -- 0x0005c114 BEQ
        if S.R25 == S.R0 then S.pc = 0x5c0b8 else S.pc = 0x5c118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c114] = 1

EsoDoom.AotBlocks[0x5c118] = function(S)
        -- 0x0005c118 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c11c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c10c else S.pc = 0x5c120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c118] = 2

EsoDoom.AotBlocks[0x5c120] = function(S)
        -- 0x0005c120 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c124 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c128 JAL
        S.R1 = 0x5c12c
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5c120] = 3

EsoDoom.AotBlocks[0x5c12c] = function(S)
        -- 0x0005c12c BEQ
        if S.R10 == S.R0 then S.pc = 0x5c108 else S.pc = 0x5c130 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c12c] = 1

EsoDoom.AotBlocks[0x5c130] = function(S)
        -- 0x0005c130 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c134 SUB
        S.R11 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c138 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0005c13c BGEU
        if S.R14 >= S.R15 then S.pc = 0x5c14c else S.pc = 0x5c140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c130] = 4

EsoDoom.AotBlocks[0x5c140] = function(S)
        -- 0x0005c140 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c144 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c14c else S.pc = 0x5c148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c140] = 2

EsoDoom.AotBlocks[0x5c148] = function(S)
        -- 0x0005c148 JAL
        S.pc = 0x5d6e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c148] = 1

EsoDoom.AotBlocks[0x5c14c] = function(S)
        -- 0x0005c14c LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c150 SLTIU
        S.R25 = (S.R25 < 0x1) and 1 or 0
        -- 0x0005c154 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c158 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0005c15c SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c160 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c14c] = 6

EsoDoom.AotBlocks[0x5c254] = function(S)
        -- 0x0005c254 JAL
        S.R1 = 0x5c258
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5c254] = 1

EsoDoom.AotBlocks[0x5c258] = function(S)
        -- 0x0005c258 BNE
        if S.R10 ~= S.R23 then S.pc = 0x5c260 else S.pc = 0x5c25c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c258] = 1

EsoDoom.AotBlocks[0x5c25c] = function(S)
        -- 0x0005c25c JAL
        S.pc = 0x5d278
        return
end
EsoDoom.AotBlockInsnCounts[0x5c25c] = 1

EsoDoom.AotBlocks[0x5c260] = function(S)
        -- 0x0005c260 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005c264 LW
        S.R14 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c268 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c26c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c270 SW
        S.mem[(S.R9 + (0))] = S.R15
        -- 0x0005c274 ADD
        S.R15 = BitAnd((S.R23 + S.R8), 0xFFFFFFFF)
        -- 0x0005c278 SB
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
        -- 0x0005c27c ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c280 SW
        S.mem[(S.R9 + (4))] = S.R15
        -- 0x0005c284 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c288 BNE
        if S.R27 ~= S.R20 then S.pc = 0x5c298 else S.pc = 0x5c28c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c260] = 11

EsoDoom.AotBlocks[0x5c28c] = function(S)
        -- 0x0005c28c LW
        S.R15 = S.mem[(S.R8 + (-704))] or 0
        -- 0x0005c290 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c294 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c2a8 else S.pc = 0x5c298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c28c] = 3

EsoDoom.AotBlocks[0x5c298] = function(S)
        -- 0x0005c298 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c29c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2a0 ADDI
        S.R10 = BitAnd((S.R8 + (-704)), 0xFFFFFFFF)
        -- 0x0005c2a4 JAL
        S.R1 = 0x5c2a8
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c298] = 4

EsoDoom.AotBlocks[0x5c2a8] = function(S)
        -- 0x0005c2a8 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c2ac ADDI
        S.R14 = BitAnd((S.R8 + (-704)), 0xFFFFFFFF)
        -- 0x0005c2b0 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c2b4 ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005c2b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c2bc JAL
        S.R1 = 0x5c2c0
        S.pc = 0x5ed3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2a8] = 6

EsoDoom.AotBlocks[0x5c2c0] = function(S)
        -- 0x0005c2c0 ADDI
        S.R24 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c2c4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c2c8 BNE
        if S.R10 ~= S.R21 then S.pc = 0x5c2d0 else S.pc = 0x5c2cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2c0] = 3

EsoDoom.AotBlocks[0x5c2cc] = function(S)
        -- 0x0005c2cc JAL
        S.pc = 0x5d278
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2cc] = 1

EsoDoom.AotBlocks[0x5c2d0] = function(S)
        -- 0x0005c2d0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c65c else S.pc = 0x5c2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2d0] = 1

EsoDoom.AotBlocks[0x5c2d4] = function(S)
        -- 0x0005c2d4 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005c2d8 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2dc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c2e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2e4 ADDI
        S.R10 = BitAnd((S.R8 + (-696)), 0xFFFFFFFF)
        -- 0x0005c2e8 JAL
        S.R1 = 0x5c2ec
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2d4] = 6

EsoDoom.AotBlocks[0x5c2dc] = function(S)
        -- 0x0005c2dc ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005c2e0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c2e4 ADDI
        S.R10 = BitAnd((S.R8 + (-696)), 0xFFFFFFFF)
        -- 0x0005c2e8 JAL
        S.R1 = 0x5c2ec
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2dc] = 4

EsoDoom.AotBlocks[0x5c2ec] = function(S)
        -- 0x0005c2ec AUIPC
        S.R14 = 0x4912ec
        -- 0x0005c2f0 LW
        S.R14 = S.mem[(S.R14 + (-44))] or 0
        -- 0x0005c2f4 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c2f8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c2fc ADDI
        S.R13 = BitAnd((S.R8 + (-696)), 0xFFFFFFFF)
        -- 0x0005c300 ADDI
        S.R11 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005c304 JALR
        do local t = S.R14 + (0); S.R1 = 0x5c308; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c2ec] = 7

EsoDoom.AotBlocks[0x5c314] = function(S)
        -- 0x0005c314 LBU
        do local a = S.R8 + (-688); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c318 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0005c31c LBU
        do local a = S.R15 + (-680); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c320 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5c328 else S.pc = 0x5c324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c314] = 4

EsoDoom.AotBlocks[0x5c318] = function(S)
        -- 0x0005c318 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0005c31c LBU
        do local a = S.R15 + (-680); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c320 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5c328 else S.pc = 0x5c324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c318] = 3

EsoDoom.AotBlocks[0x5c324] = function(S)
        -- 0x0005c324 JAL
        S.pc = 0x5d840
        return
end
EsoDoom.AotBlockInsnCounts[0x5c324] = 1

EsoDoom.AotBlocks[0x5c328] = function(S)
        -- 0x0005c328 ADD
        S.R26 = BitAnd((S.R26 + S.R23), 0xFFFFFFFF)
        -- 0x0005c32c BEQ
        if S.R27 == S.R20 then S.pc = 0x5c390 else S.pc = 0x5c330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c328] = 2

EsoDoom.AotBlocks[0x5c330] = function(S)
        -- 0x0005c330 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005c334 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5c37c else S.pc = 0x5c338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c330] = 2

EsoDoom.AotBlocks[0x5c338] = function(S)
        -- 0x0005c338 LW
        S.R10 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c33c ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c340 LW
        S.R18 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c344 SUB
        S.R23 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x0005c348 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R23, 2), 0xFFFFFFFF)
        -- 0x0005c34c BLTU
        if S.R15 < S.R18 then S.pc = 0x5c37c else S.pc = 0x5c350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c338] = 6

EsoDoom.AotBlocks[0x5c350] = function(S)
        -- 0x0005c350 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c354 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c37c else S.pc = 0x5c358 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c350] = 2

EsoDoom.AotBlocks[0x5c358] = function(S)
        -- 0x0005c358 SLLI
        S.R11 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x0005c35c JAL
        S.R1 = 0x5c360
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5c358] = 2

EsoDoom.AotBlocks[0x5c360] = function(S)
        -- 0x0005c360 SW
        S.mem[(S.R8 + (-764))] = S.R10
        -- 0x0005c364 BEQ
        if S.R10 == S.R0 then S.pc = 0x5bb90 else S.pc = 0x5c368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c360] = 2

EsoDoom.AotBlocks[0x5c368] = function(S)
        -- 0x0005c368 LW
        S.R14 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c36c SLLI
        S.R15 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x0005c370 ADD
        S.R19 = BitAnd((S.R10 + S.R23), 0xFFFFFFFF)
        -- 0x0005c374 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005c378 SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005c37c LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c380 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c3a8 else S.pc = 0x5c384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c368] = 7

EsoDoom.AotBlocks[0x5c37c] = function(S)
        -- 0x0005c37c LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c380 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c3a8 else S.pc = 0x5c384 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c37c] = 2

EsoDoom.AotBlocks[0x5c384] = function(S)
        -- 0x0005c384 BEQ
        if S.R22 == S.R0 then S.pc = 0x5c3b8 else S.pc = 0x5c388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c384] = 1

EsoDoom.AotBlocks[0x5c388] = function(S)
        -- 0x0005c388 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c38c JAL
        S.pc = 0x5c254
        return
end
EsoDoom.AotBlockInsnCounts[0x5c388] = 2

EsoDoom.AotBlocks[0x5c390] = function(S)
        -- 0x0005c390 LW
        S.R15 = S.mem[(S.R8 + (-704))] or 0
        -- 0x0005c394 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c398 BNE
        if S.R15 ~= S.R14 then S.pc = 0x5c330 else S.pc = 0x5c39c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c390] = 3

EsoDoom.AotBlocks[0x5c39c] = function(S)
        -- 0x0005c39c BEQ
        if S.R25 == S.R0 then S.pc = 0x5c338 else S.pc = 0x5c3a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c39c] = 1

EsoDoom.AotBlocks[0x5c3a0] = function(S)
        -- 0x0005c3a0 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005c3a4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c388 else S.pc = 0x5c3a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3a0] = 2

EsoDoom.AotBlocks[0x5c3a8] = function(S)
        -- 0x0005c3a8 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c3ac ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005c3b0 JAL
        S.R1 = 0x5c3b4
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3a8] = 3

EsoDoom.AotBlocks[0x5c3b4] = function(S)
        -- 0x0005c3b4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c384 else S.pc = 0x5c3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3b4] = 1

EsoDoom.AotBlocks[0x5c3b8] = function(S)
        -- 0x0005c3b8 LW
        S.R18 = S.mem[(S.R8 + (-780))] or 0
        -- 0x0005c3bc ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005c3c0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5bae4 else S.pc = 0x5c3c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3b8] = 3

EsoDoom.AotBlocks[0x5c3c0] = function(S)
        -- 0x0005c3c0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5bae4 else S.pc = 0x5c3c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3c0] = 1

EsoDoom.AotBlocks[0x5c3c4] = function(S)
        -- 0x0005c3c4 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c3c8 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005c3cc SUB
        S.R11 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x0005c3d0 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c3d4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0005c3d8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005c3dc BGEU
        if S.R14 >= S.R15 then S.pc = 0x5c400 else S.pc = 0x5c3e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3c4] = 7

EsoDoom.AotBlocks[0x5c3e0] = function(S)
        -- 0x0005c3e0 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c3e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c400 else S.pc = 0x5c3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3e0] = 2

EsoDoom.AotBlocks[0x5c3e8] = function(S)
        -- 0x0005c3e8 LW
        S.R9 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c3ec ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005c3f0 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005c3f4 JAL
        S.R1 = 0x5c3f8
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3e8] = 4

EsoDoom.AotBlocks[0x5c3f8] = function(S)
        -- 0x0005c3f8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c400 else S.pc = 0x5c3fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3f8] = 1

EsoDoom.AotBlocks[0x5c3fc] = function(S)
        -- 0x0005c3fc SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0005c400 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c404 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c408 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c40c JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c3fc] = 5

EsoDoom.AotBlocks[0x5c400] = function(S)
        -- 0x0005c400 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c404 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c408 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c40c JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c400] = 4

EsoDoom.AotBlocks[0x5c614] = function(S)
        -- 0x0005c614 LW
        S.R10 = S.mem[(S.R21 + (0))] or 0
        -- 0x0005c618 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c61c JAL
        S.R1 = 0x5c620
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5c614] = 3

EsoDoom.AotBlocks[0x5c620] = function(S)
        -- 0x0005c620 BEQ
        if S.R10 == S.R0 then S.pc = 0x5d2a4 else S.pc = 0x5c624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c620] = 1

EsoDoom.AotBlocks[0x5c624] = function(S)
        -- 0x0005c624 SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0005c628 JAL
        S.pc = 0x5d2a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c624] = 2

EsoDoom.AotBlocks[0x5c634] = function(S)
        -- 0x0005c634 ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005c638 BEQ
        if S.R10 == S.R15 then S.pc = 0x5ca8c else S.pc = 0x5c63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c634] = 2

EsoDoom.AotBlocks[0x5c63c] = function(S)
        -- 0x0005c63c ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005c640 BNE
        if S.R10 ~= S.R20 then S.pc = 0x5c650 else S.pc = 0x5c644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c63c] = 2

EsoDoom.AotBlocks[0x5c644] = function(S)
        -- 0x0005c644 LW
        S.R15 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005c648 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c64c BEQ
        if S.R15 == S.R14 then S.pc = 0x5c114 else S.pc = 0x5c650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c644] = 3

EsoDoom.AotBlocks[0x5c650] = function(S)
        -- 0x0005c650 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c654 BEQ
        if S.R25 == S.R0 then S.pc = 0x5c0b8 else S.pc = 0x5c658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c650] = 2

EsoDoom.AotBlocks[0x5c658] = function(S)
        -- 0x0005c658 JAL
        S.pc = 0x5c100
        return
end
EsoDoom.AotBlockInsnCounts[0x5c658] = 1

EsoDoom.AotBlocks[0x5c65c] = function(S)
        -- 0x0005c65c ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005c660 BEQ
        if S.R10 == S.R15 then S.pc = 0x5cec0 else S.pc = 0x5c664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c65c] = 2

EsoDoom.AotBlocks[0x5c664] = function(S)
        -- 0x0005c664 LW
        S.R18 = S.mem[(S.R19 + (0))] or 0
        -- 0x0005c668 BNE
        if S.R18 ~= S.R21 then S.pc = 0x5c2dc else S.pc = 0x5c66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c664] = 2

EsoDoom.AotBlocks[0x5c66c] = function(S)
        -- 0x0005c66c JAL
        S.pc = 0x5c318
        return
end
EsoDoom.AotBlockInsnCounts[0x5c66c] = 1

EsoDoom.AotBlocks[0x5c670] = function(S)
        -- 0x0005c670 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x200)
        -- 0x0005c674 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c7a8 else S.pc = 0x5c678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c670] = 2

EsoDoom.AotBlocks[0x5c678] = function(S)
        -- 0x0005c678 LW
        S.R15 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c67c LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c680 BNE
        if S.R14 ~= S.R12 then S.pc = 0x5c7a8 else S.pc = 0x5c684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c678] = 3

EsoDoom.AotBlocks[0x5c684] = function(S)
        -- 0x0005c684 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c688 SW
        S.mem[(S.R8 + (-800))] = S.R19
        -- 0x0005c68c ADDI
        S.R27 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c690 JAL
        S.pc = 0x5c6b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5c684] = 4

EsoDoom.AotBlocks[0x5c694] = function(S)
        -- 0x0005c694 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005c698 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005c69c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6a0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6a4 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c6a8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x5c6f4 else S.pc = 0x5c6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c694] = 6

EsoDoom.AotBlocks[0x5c6ac] = function(S)
        -- 0x0005c6ac ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005c6b0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6b4 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c6b8 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c6bc BEQ
        if S.R15 == S.R0 then S.pc = 0x5d148 else S.pc = 0x5c6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6ac] = 5

EsoDoom.AotBlocks[0x5c6b0] = function(S)
        -- 0x0005c6b0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6b4 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c6b8 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c6bc BEQ
        if S.R15 == S.R0 then S.pc = 0x5d148 else S.pc = 0x5c6c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6b0] = 4

EsoDoom.AotBlocks[0x5c6c0] = function(S)
        -- 0x0005c6c0 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c6c4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005c6c8 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005c6cc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c694 else S.pc = 0x5c6d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6c0] = 4

EsoDoom.AotBlocks[0x5c6d0] = function(S)
        -- 0x0005c6d0 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c6d4 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c6d8 JAL
        S.R1 = 0x5c6dc
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6d0] = 3

EsoDoom.AotBlocks[0x5c6dc] = function(S)
        -- 0x0005c6dc BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c6f4 else S.pc = 0x5c6e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6dc] = 1

EsoDoom.AotBlocks[0x5c6e0] = function(S)
        -- 0x0005c6e0 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c6e4 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6e8 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c6ec LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c6f0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5c6ac else S.pc = 0x5c6f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6e0] = 5

EsoDoom.AotBlocks[0x5c6f4] = function(S)
        -- 0x0005c6f4 LW
        S.R14 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c6f8 ADDI
        S.R31 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c6fc ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c700 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c704 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c708 ADDI
        S.R21 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c70c LW
        S.R23 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c710 SW
        S.mem[(S.R8 + (-772))] = S.R18
        -- 0x0005c714 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c718 ADDI
        S.R20 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c71c LW
        S.R27 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c720 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005c724 SW
        S.mem[(S.R8 + (-768))] = S.R9
        -- 0x0005c728 ADD
        S.R9 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x0005c72c ADDI
        S.R21 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0005c730 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c734 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c738 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c73c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c740 JAL
        S.R1 = 0x5c744
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6f4] = 20

EsoDoom.AotBlocks[0x5c730] = function(S)
        -- 0x0005c730 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c734 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c738 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c73c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c740 JAL
        S.R1 = 0x5c744
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c730] = 5

EsoDoom.AotBlocks[0x5c744] = function(S)
        -- 0x0005c744 BNE
        if S.R20 ~= S.R9 then S.pc = 0x5c730 else S.pc = 0x5c748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c744] = 1

EsoDoom.AotBlocks[0x5c748] = function(S)
        -- 0x0005c748 LW
        S.R9 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c74c LW
        S.R18 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c750 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c754 SUB
        S.R26 = BitAnd((S.R26 - S.R21), 0xFFFFFFFF)
        -- 0x0005c758 JAL
        S.pc = 0x5c7bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c748] = 5

EsoDoom.AotBlocks[0x5c784] = function(S)
        -- 0x0005c784 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c788 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005c78c ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c790 SW
        S.mem[(S.R24 + (4))] = S.R14
        -- 0x0005c794 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ca6c else S.pc = 0x5c798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c784] = 5

EsoDoom.AotBlocks[0x5c798] = function(S)
        -- 0x0005c798 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c79c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005c7a0 SW
        S.mem[(S.R24 + (0))] = S.R14
        -- 0x0005c7a4 BNE
        if S.R19 ~= S.R0 then S.pc = 0x5bebc else S.pc = 0x5c7a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c798] = 4

EsoDoom.AotBlocks[0x5c7a8] = function(S)
        -- 0x0005c7a8 LW
        S.R27 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c7ac LW
        S.R23 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c7b0 ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c7b4 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c7b8 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c7bc ADDI
        S.R28 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x0005c7c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c8d0 else S.pc = 0x5c7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7a8] = 7

EsoDoom.AotBlocks[0x5c7bc] = function(S)
        -- 0x0005c7bc ADDI
        S.R28 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x0005c7c0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c8d0 else S.pc = 0x5c7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7bc] = 2

EsoDoom.AotBlocks[0x5c7c4] = function(S)
        -- 0x0005c7c4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c7c8 BLTU
        if S.R14 < S.R28 then S.pc = 0x5c7d0 else S.pc = 0x5c7cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7c4] = 2

EsoDoom.AotBlocks[0x5c7cc] = function(S)
        -- 0x0005c7cc JAL
        S.pc = 0x5d9cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7cc] = 1

EsoDoom.AotBlocks[0x5c7d0] = function(S)
        -- 0x0005c7d0 ADDI
        S.R14 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005c7d4 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0005c7d8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffeff)
        -- 0x0005c7dc BGEU
        if S.R12 >= S.R14 then S.pc = 0x5d4c0 else S.pc = 0x5c7e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7d0] = 4

EsoDoom.AotBlocks[0x5c7e0] = function(S)
        -- 0x0005c7e0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x10)
        -- 0x0005c7e4 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c7e8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5bae4 else S.pc = 0x5c7ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7e0] = 3

EsoDoom.AotBlocks[0x5c7ec] = function(S)
        -- 0x0005c7ec SB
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
        -- 0x0005c7f0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x600)
        -- 0x0005c7f4 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005c7f8 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5c934 else S.pc = 0x5c7fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7ec] = 4

EsoDoom.AotBlocks[0x5c7fc] = function(S)
        -- 0x0005c7fc LW
        S.R14 = S.mem[(S.R8 + (-784))] or 0
        -- 0x0005c800 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c93c else S.pc = 0x5c804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c7fc] = 2

EsoDoom.AotBlocks[0x5c804] = function(S)
        -- 0x0005c804 SUB
        S.R12 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005c808 SW
        S.mem[(S.R8 + (-788))] = S.R25
        -- 0x0005c80c LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c810 ADDI
        S.R14 = BitAnd((S.R8 + (-78)), 0xFFFFFFFF)
        -- 0x0005c814 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c820 else S.pc = 0x5c818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c804] = 5

EsoDoom.AotBlocks[0x5c80c] = function(S)
        -- 0x0005c80c LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c810 ADDI
        S.R14 = BitAnd((S.R8 + (-78)), 0xFFFFFFFF)
        -- 0x0005c814 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c820 else S.pc = 0x5c818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c80c] = 3

EsoDoom.AotBlocks[0x5c818] = function(S)
        -- 0x0005c818 ADDI
        S.R15 = BitAnd((S.R8 + (-79)), 0xFFFFFFFF)
        -- 0x0005c81c SW
        S.mem[(S.R8 + (-788))] = S.R15
        -- 0x0005c820 LW
        S.R10 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c824 AUIPC
        S.R11 = 0x6a824
        -- 0x0005c828 ADDI
        S.R11 = BitAnd((S.R11 + (764)), 0xFFFFFFFF)
        -- 0x0005c82c JAL
        S.R1 = 0x5c830
        S.pc = 0x5dfac
        return
end
EsoDoom.AotBlockInsnCounts[0x5c818] = 6

EsoDoom.AotBlocks[0x5c820] = function(S)
        -- 0x0005c820 LW
        S.R10 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c824 AUIPC
        S.R11 = 0x6a824
        -- 0x0005c828 ADDI
        S.R11 = BitAnd((S.R11 + (764)), 0xFFFFFFFF)
        -- 0x0005c82c JAL
        S.R1 = 0x5c830
        S.pc = 0x5dfac
        return
end
EsoDoom.AotBlockInsnCounts[0x5c820] = 4

EsoDoom.AotBlocks[0x5c830] = function(S)
        -- 0x0005c830 JAL
        S.pc = 0x5c93c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c830] = 1

EsoDoom.AotBlocks[0x5c8d0] = function(S)
        -- 0x0005c8d0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c8d4 BLTU
        if S.R14 < S.R28 then S.pc = 0x5c8dc else S.pc = 0x5c8d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8d0] = 2

EsoDoom.AotBlocks[0x5c8d8] = function(S)
        -- 0x0005c8d8 JAL
        S.pc = 0x5d9cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8d8] = 1

EsoDoom.AotBlocks[0x5c8dc] = function(S)
        -- 0x0005c8dc ADDI
        S.R14 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005c8e0 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0005c8e4 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c8e8 BGEU
        if S.R12 >= S.R14 then S.pc = 0x5d51c else S.pc = 0x5c8ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8dc] = 4

EsoDoom.AotBlocks[0x5c8ec] = function(S)
        -- 0x0005c8ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x100)
        -- 0x0005c8f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c7e0 else S.pc = 0x5c8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8ec] = 2

EsoDoom.AotBlocks[0x5c8f4] = function(S)
        -- 0x0005c8f4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x400)
        -- 0x0005c8f8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c900 else S.pc = 0x5c8fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8f4] = 2

EsoDoom.AotBlocks[0x5c8fc] = function(S)
        -- 0x0005c8fc JAL
        S.pc = 0x5da10
        return
end
EsoDoom.AotBlockInsnCounts[0x5c8fc] = 1

EsoDoom.AotBlocks[0x5c900] = function(S)
        -- 0x0005c900 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c904 ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0005c908 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xdf)
        -- 0x0005c90c BNE
        if S.R13 ~= S.R14 then S.pc = 0x5d2e0 else S.pc = 0x5c910 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c900] = 4

EsoDoom.AotBlocks[0x5c910] = function(S)
        -- 0x0005c910 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005c914 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0005c918 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c91c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c920 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c924 JAL
        S.R1 = 0x5c928
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c910] = 6

EsoDoom.AotBlocks[0x5c918] = function(S)
        -- 0x0005c918 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c91c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c920 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c924 JAL
        S.R1 = 0x5c928
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5c918] = 4

EsoDoom.AotBlocks[0x5c928] = function(S)
        -- 0x0005c928 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x10)
        -- 0x0005c92c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5bae4 else S.pc = 0x5c930 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c928] = 2

EsoDoom.AotBlocks[0x5c930] = function(S)
        -- 0x0005c930 SB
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
        -- 0x0005c934 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005c938 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d750 else S.pc = 0x5c93c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c930] = 3

EsoDoom.AotBlocks[0x5c934] = function(S)
        -- 0x0005c934 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005c938 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d750 else S.pc = 0x5c93c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c934] = 2

EsoDoom.AotBlocks[0x5c93c] = function(S)
        -- 0x0005c93c LW
        S.R11 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c940 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c944 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c948 JAL
        S.R1 = 0x5c94c
        S.pc = 0x4e1d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c93c] = 4

EsoDoom.AotBlocks[0x5c94c] = function(S)
        -- 0x0005c94c LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005c950 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x1)
        -- 0x0005c954 LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005c958 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005c95c SW
        S.mem[(S.R8 + (-752))] = S.R15
        -- 0x0005c960 BEQ
        if S.R14 == S.R0 then S.pc = 0x5d244 else S.pc = 0x5c964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c94c] = 6

EsoDoom.AotBlocks[0x5c964] = function(S)
        -- 0x0005c964 FSD
        S.fpu.fsd(10, S.R18 + (0))
        -- 0x0005c968 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c96c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c970 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c974 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c978 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c964] = 6

EsoDoom.AotBlocks[0x5c968] = function(S)
        -- 0x0005c968 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c96c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c970 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c974 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c978 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5c968] = 5

EsoDoom.AotBlocks[0x5ca6c] = function(S)
        -- 0x0005ca6c LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005ca70 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ca74 JAL
        S.R1 = 0x5ca78
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca6c] = 3

EsoDoom.AotBlocks[0x5ca78] = function(S)
        -- 0x0005ca78 AUIPC
        S.R16 = 0x47ca78
        -- 0x0005ca7c ADDI
        S.R16 = BitAnd((S.R16 + (884)), 0xFFFFFFFF)
        -- 0x0005ca80 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c7a8 else S.pc = 0x5ca84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca78] = 3

EsoDoom.AotBlocks[0x5ca84] = function(S)
        -- 0x0005ca84 BNE
        if S.R19 ~= S.R0 then S.pc = 0x5bebc else S.pc = 0x5ca88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca84] = 1

EsoDoom.AotBlocks[0x5ca88] = function(S)
        -- 0x0005ca88 JAL
        S.pc = 0x5c7a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca88] = 1

EsoDoom.AotBlocks[0x5ca8c] = function(S)
        -- 0x0005ca8c LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005ca90 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c034 else S.pc = 0x5ca94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca8c] = 2

EsoDoom.AotBlocks[0x5ca94] = function(S)
        -- 0x0005ca94 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005ca98 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ca9c JAL
        S.R1 = 0x5caa0
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5ca94] = 3

EsoDoom.AotBlocks[0x5caa0] = function(S)
        -- 0x0005caa0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c034 else S.pc = 0x5caa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5caa0] = 1

EsoDoom.AotBlocks[0x5caa4] = function(S)
        -- 0x0005caa4 BEQ
        if S.R18 == S.R0 then S.pc = 0x5c130 else S.pc = 0x5caa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5caa4] = 1

EsoDoom.AotBlocks[0x5caa8] = function(S)
        -- 0x0005caa8 JAL
        S.pc = 0x5bb88
        return
end
EsoDoom.AotBlockInsnCounts[0x5caa8] = 1

EsoDoom.AotBlocks[0x5caac] = function(S)
        -- 0x0005caac ADDI
        S.R14 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005cab0 ADDI
        S.R13 = BitAnd((S.R0 + (355)), 0xFFFFFFFF)
        -- 0x0005cab4 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cab8 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5cac4 else S.pc = 0x5cabc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5caac] = 4

EsoDoom.AotBlocks[0x5cabc] = function(S)
        -- 0x0005cabc ADDI
        S.R25 = BitAnd((S.R22 + (-356)), 0xFFFFFFFF)
        -- 0x0005cac0 ADDI
        S.R22 = BitAnd((S.R0 + (356)), 0xFFFFFFFF)
        -- 0x0005cac4 LUI
        S.R18 = 0x1000
        -- 0x0005cac8 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005cacc LW
        S.R22 = S.mem[(S.R8 + (-756))] or 0
        -- 0x0005cad0 ADDI
        S.R15 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005cad4 ADDI
        S.R18 = BitAnd((S.R18 + (-640)), 0xFFFFFFFF)
        -- 0x0005cad8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0005cadc SW
        S.mem[(S.R8 + (-768))] = S.R25
        -- 0x0005cae0 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005cae4 ADDI
        S.R25 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cae8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005caec ADDI
        S.R21 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x0005caf0 AUIPC
        S.R20 = 0x47caf0
        -- 0x0005caf4 ADDI
        S.R20 = BitAnd((S.R20 + (1080)), 0xFFFFFFFF)
        -- 0x0005caf8 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cafc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cb00 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cb04 ADDI
        S.R15 = BitAnd((S.R13 + (-43)), 0xFFFFFFFF)
        -- 0x0005cb08 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005cb0c BLTU
        if S.R21 < S.R15 then S.pc = 0x5cb60 else S.pc = 0x5cb10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cabc] = 21

EsoDoom.AotBlocks[0x5cac4] = function(S)
        -- 0x0005cac4 LUI
        S.R18 = 0x1000
        -- 0x0005cac8 ADDI
        S.R9 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005cacc LW
        S.R22 = S.mem[(S.R8 + (-756))] or 0
        -- 0x0005cad0 ADDI
        S.R15 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005cad4 ADDI
        S.R18 = BitAnd((S.R18 + (-640)), 0xFFFFFFFF)
        -- 0x0005cad8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x0005cadc SW
        S.mem[(S.R8 + (-768))] = S.R25
        -- 0x0005cae0 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005cae4 ADDI
        S.R25 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cae8 ADDI
        S.R19 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005caec ADDI
        S.R21 = BitAnd((S.R0 + (77)), 0xFFFFFFFF)
        -- 0x0005caf0 AUIPC
        S.R20 = 0x47caf0
        -- 0x0005caf4 ADDI
        S.R20 = BitAnd((S.R20 + (1080)), 0xFFFFFFFF)
        -- 0x0005caf8 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cafc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cb00 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cb04 ADDI
        S.R15 = BitAnd((S.R13 + (-43)), 0xFFFFFFFF)
        -- 0x0005cb08 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005cb0c BLTU
        if S.R21 < S.R15 then S.pc = 0x5cb60 else S.pc = 0x5cb10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cac4] = 19

EsoDoom.AotBlocks[0x5cb10] = function(S)
        -- 0x0005cb10 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005cb14 ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0005cb18 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cb1c ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0005cb20 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb10] = 5

EsoDoom.AotBlocks[0x5cb60] = function(S)
        -- 0x0005cb60 SW
        S.mem[(S.R8 + (-756))] = S.R22
        -- 0x0005cb64 ANDI
        S.R14 = EsoDoom.BitAnd(S.R18, 0x100)
        -- 0x0005cb68 ADDI
        S.R9 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cb6c ADDI
        S.R23 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005cb70 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cb84 else S.pc = 0x5cb74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb60] = 5

EsoDoom.AotBlocks[0x5cb74] = function(S)
        -- 0x0005cb74 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cb78 BLTU
        if S.R15 < S.R19 then S.pc = 0x5d2c8 else S.pc = 0x5cb7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb74] = 2

EsoDoom.AotBlocks[0x5cb7c] = function(S)
        -- 0x0005cb7c LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cb80 BEQ
        if S.R19 == S.R15 then S.pc = 0x5bc7c else S.pc = 0x5cb84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb7c] = 2

EsoDoom.AotBlocks[0x5cb84] = function(S)
        -- 0x0005cb84 ANDI
        S.R14 = EsoDoom.BitAnd(S.R18, 0x10)
        -- 0x0005cb88 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5cbdc else S.pc = 0x5cb8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb84] = 2

EsoDoom.AotBlocks[0x5cb8c] = function(S)
        -- 0x0005cb8c LW
        S.R15 = S.mem[(S.R8 + (-760))] or 0
        -- 0x0005cb90 LW
        S.R13 = S.mem[(S.R8 + (-756))] or 0
        -- 0x0005cb94 LW
        S.R11 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cb98 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005cb9c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cba0 SB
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
        -- 0x0005cba4 JALR
        do local t = S.R15 + (0); S.R1 = 0x5cba8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cb8c] = 7

EsoDoom.AotBlocks[0x5cbdc] = function(S)
        -- 0x0005cbdc LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005cbe0 SUB
        S.R14 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x0005cbe4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0005cbe8 ADD
        S.R26 = BitAnd((S.R26 + S.R14), 0xFFFFFFFF)
        -- 0x0005cbec ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cbf0 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5cbdc] = 6

EsoDoom.AotBlocks[0x5cbec] = function(S)
        -- 0x0005cbec ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cbf0 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5cbec] = 2

EsoDoom.AotBlocks[0x5cc9c] = function(S)
        -- 0x0005cc9c BNE
        if S.R22 ~= S.R0 then S.pc = 0x5cca4 else S.pc = 0x5cca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cc9c] = 1

EsoDoom.AotBlocks[0x5cca0] = function(S)
        -- 0x0005cca0 ADDI
        S.R22 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005cca4 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x1)
        -- 0x0005cca8 ANDI
        S.R25 = EsoDoom.BitAnd(S.R20, 0x10)
        -- 0x0005ccac BEQ
        if S.R9 == S.R0 then S.pc = 0x5cee8 else S.pc = 0x5ccb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cca0] = 4

EsoDoom.AotBlocks[0x5cca4] = function(S)
        -- 0x0005cca4 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x1)
        -- 0x0005cca8 ANDI
        S.R25 = EsoDoom.BitAnd(S.R20, 0x10)
        -- 0x0005ccac BEQ
        if S.R9 == S.R0 then S.pc = 0x5cee8 else S.pc = 0x5ccb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cca4] = 3

EsoDoom.AotBlocks[0x5ccb0] = function(S)
        -- 0x0005ccb0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d404 else S.pc = 0x5ccb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccb0] = 1

EsoDoom.AotBlocks[0x5ccb4] = function(S)
        -- 0x0005ccb4 LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005ccb8 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x80)
        -- 0x0005ccbc ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005ccc0 LW
        S.R20 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0005ccc4 SW
        S.mem[(S.R8 + (-752))] = S.R15
        -- 0x0005ccc8 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d774 else S.pc = 0x5cccc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccb4] = 6

EsoDoom.AotBlocks[0x5cccc] = function(S)
        -- 0x0005cccc BNE
        if S.R20 ~= S.R0 then S.pc = 0x5ccd4 else S.pc = 0x5ccd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cccc] = 1

EsoDoom.AotBlocks[0x5ccd0] = function(S)
        -- 0x0005ccd0 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccd0] = 1

EsoDoom.AotBlocks[0x5ccd4] = function(S)
        -- 0x0005ccd4 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005ccd8 JAL
        S.R1 = 0x5ccdc
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccd4] = 2

EsoDoom.AotBlocks[0x5ccdc] = function(S)
        -- 0x0005ccdc ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cce0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5cce8 else S.pc = 0x5cce4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccdc] = 2

EsoDoom.AotBlocks[0x5cce4] = function(S)
        -- 0x0005cce4 JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5cce4] = 1

EsoDoom.AotBlocks[0x5cce8] = function(S)
        -- 0x0005cce8 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005ccec LHU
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
        -- 0x0005ccf0 LHU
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
        -- 0x0005ccf4 SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x0005ccf8 BGEU
        if S.R9 >= S.R14 then S.pc = 0x5d530 else S.pc = 0x5ccfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cce8] = 5

EsoDoom.AotBlocks[0x5ccfc] = function(S)
        -- 0x0005ccfc LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cd00 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cd04 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cd08 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd0c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cd10 SH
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
        -- 0x0005cd14 SW
        S.mem[(S.R10 + (0))] = S.R20
        -- 0x0005cd18 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005cd1c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cd20 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cd24 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd28 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd2c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005cd34 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cd68 else S.pc = 0x5cd38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ccfc] = 15

EsoDoom.AotBlocks[0x5cd00] = function(S)
        -- 0x0005cd00 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cd04 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cd08 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd0c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cd10 SH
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
        -- 0x0005cd14 SW
        S.mem[(S.R10 + (0))] = S.R20
        -- 0x0005cd18 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005cd1c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cd20 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cd24 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd28 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd2c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005cd34 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cd68 else S.pc = 0x5cd38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd00] = 14

EsoDoom.AotBlocks[0x5cd20] = function(S)
        -- 0x0005cd20 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cd24 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd28 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005cd2c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005cd34 BEQ
        if S.R14 == S.R0 then S.pc = 0x5cd68 else S.pc = 0x5cd38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd20] = 6

EsoDoom.AotBlocks[0x5cd38] = function(S)
        -- 0x0005cd38 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5cbec else S.pc = 0x5cd3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd38] = 1

EsoDoom.AotBlocks[0x5cd3c] = function(S)
        -- 0x0005cd3c SUB
        S.R13 = BitAnd((S.R21 - S.R19), 0xFFFFFFFF)
        -- 0x0005cd40 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x0005cd44 SW
        S.mem[(S.R21 + (0))] = S.R0
        -- 0x0005cd48 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cd4c BGEU
        if S.R14 >= S.R15 then S.pc = 0x5cd54 else S.pc = 0x5cd50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd3c] = 5

EsoDoom.AotBlocks[0x5cd50] = function(S)
        -- 0x0005cd50 BNE
        if S.R20 ~= S.R0 then S.pc = 0x5d6c0 else S.pc = 0x5cd54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd50] = 1

EsoDoom.AotBlocks[0x5cd54] = function(S)
        -- 0x0005cd54 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005cd58 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005cd5c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005cd60 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005cd64 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd54] = 5

EsoDoom.AotBlocks[0x5cd68] = function(S)
        -- 0x0005cd68 SW
        S.mem[(S.R8 + (-764))] = S.R23
        -- 0x0005cd6c ADDI
        S.R23 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cd70 ADDI
        S.R15 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005cd74 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cd78 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005cd7c ADDI
        S.R20 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005cd80 ADDI
        S.R27 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cd84 JAL
        S.R1 = 0x5cd88
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd68] = 8

EsoDoom.AotBlocks[0x5cd84] = function(S)
        -- 0x0005cd84 JAL
        S.R1 = 0x5cd88
        S.pc = 0x54368
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd84] = 1

EsoDoom.AotBlocks[0x5cd88] = function(S)
        -- 0x0005cd88 BEQ
        if S.R9 == S.R10 then S.pc = 0x5da3c else S.pc = 0x5cd8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd88] = 1

EsoDoom.AotBlocks[0x5cd8c] = function(S)
        -- 0x0005cd8c LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0005cd90 LW
        S.R13 = S.mem[(S.R27 + (4))] or 0
        -- 0x0005cd94 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005cd98 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cd9c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cda0 SW
        S.mem[(S.R27 + (0))] = S.R14
        -- 0x0005cda4 ADD
        S.R14 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0005cda8 SB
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
        -- 0x0005cdac ADDI
        S.R14 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005cdb0 SW
        S.mem[(S.R27 + (4))] = S.R14
        -- 0x0005cdb4 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cdb8 BNE
        if S.R20 ~= S.R15 then S.pc = 0x5cdcc else S.pc = 0x5cdbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cd8c] = 12

EsoDoom.AotBlocks[0x5cdbc] = function(S)
        -- 0x0005cdbc LW
        S.R14 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005cdc0 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005cdc4 ADDI
        S.R20 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005cdc8 BEQ
        if S.R14 == S.R15 then S.pc = 0x5cde0 else S.pc = 0x5cdcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdbc] = 4

EsoDoom.AotBlocks[0x5cdcc] = function(S)
        -- 0x0005cdcc ADDI
        S.R10 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005cdd0 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005cdd4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005cdd8 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cddc JAL
        S.R1 = 0x5cde0
        S.pc = 0x548c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdcc] = 5

EsoDoom.AotBlocks[0x5cde0] = function(S)
        -- 0x0005cde0 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005cde4 ADDI
        S.R14 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005cde8 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005cdec ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005cdf0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005cdf4 SW
        S.mem[(S.R8 + (-768))] = S.R9
        -- 0x0005cdf8 JAL
        S.R1 = 0x5cdfc
        S.pc = 0x5ed3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5cde0] = 7

EsoDoom.AotBlocks[0x5cdfc] = function(S)
        -- 0x0005cdfc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ce00 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ce04 BEQ
        if S.R10 == S.R15 then S.pc = 0x5da3c else S.pc = 0x5ce08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cdfc] = 3

EsoDoom.AotBlocks[0x5ce08] = function(S)
        -- 0x0005ce08 BEQ
        if S.R10 == S.R0 then S.pc = 0x5d638 else S.pc = 0x5ce0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce08] = 1

EsoDoom.AotBlocks[0x5ce0c] = function(S)
        -- 0x0005ce0c ADDI
        S.R14 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005ce10 BEQ
        if S.R10 == S.R14 then S.pc = 0x5ce7c else S.pc = 0x5ce14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce0c] = 2

EsoDoom.AotBlocks[0x5ce14] = function(S)
        -- 0x0005ce14 LW
        S.R10 = S.mem[(S.R21 + (0))] or 0
        -- 0x0005ce18 JAL
        S.R1 = 0x5ce1c
        S.pc = 0x5ef68
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce14] = 2

EsoDoom.AotBlocks[0x5ce1c] = function(S)
        -- 0x0005ce1c BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d984 else S.pc = 0x5ce20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce1c] = 1

EsoDoom.AotBlocks[0x5ce20] = function(S)
        -- 0x0005ce20 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005ce24 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x0005ce28 BNE
        if S.R20 ~= S.R14 then S.pc = 0x5ce38 else S.pc = 0x5ce2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce20] = 3

EsoDoom.AotBlocks[0x5ce2c] = function(S)
        -- 0x0005ce2c LW
        S.R13 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005ce30 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005ce34 BEQ
        if S.R13 == S.R14 then S.pc = 0x5ce3c else S.pc = 0x5ce38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce2c] = 3

EsoDoom.AotBlocks[0x5ce38] = function(S)
        -- 0x0005ce38 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005ce3c BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d718 else S.pc = 0x5ce40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce38] = 2

EsoDoom.AotBlocks[0x5ce3c] = function(S)
        -- 0x0005ce3c BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d718 else S.pc = 0x5ce40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce3c] = 1

EsoDoom.AotBlocks[0x5ce40] = function(S)
        -- 0x0005ce40 ADDI
        S.R21 = BitAnd((S.R21 + (4)), 0xFFFFFFFF)
        -- 0x0005ce44 SUB
        S.R9 = BitAnd((S.R21 - S.R19), 0xFFFFFFFF)
        -- 0x0005ce48 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 2), 0xFFFFFFFF)
        -- 0x0005ce4c BLTU
        if S.R14 < S.R23 then S.pc = 0x5d718 else S.pc = 0x5ce50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce40] = 4

EsoDoom.AotBlocks[0x5ce50] = function(S)
        -- 0x0005ce50 BEQ
        if S.R24 == S.R0 then S.pc = 0x5d718 else S.pc = 0x5ce54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce50] = 1

EsoDoom.AotBlocks[0x5ce54] = function(S)
        -- 0x0005ce54 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ce58 SLLI
        S.R11 = BitAnd((S.R23 * 8), 0xFFFFFFFF)
        -- 0x0005ce5c JAL
        S.R1 = 0x5ce60
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce54] = 3

EsoDoom.AotBlocks[0x5ce60] = function(S)
        -- 0x0005ce60 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ce64 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5ce6c else S.pc = 0x5ce68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce60] = 2

EsoDoom.AotBlocks[0x5ce68] = function(S)
        -- 0x0005ce68 JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce68] = 1

EsoDoom.AotBlocks[0x5ce6c] = function(S)
        -- 0x0005ce6c ADD
        S.R21 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0005ce70 SW
        S.mem[(S.R24 + (0))] = S.R10
        -- 0x0005ce74 SLLI
        S.R23 = BitAnd((S.R23 * 2), 0xFFFFFFFF)
        -- 0x0005ce78 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ce7c LW
        S.R14 = S.mem[(S.R27 + (4))] or 0
        -- 0x0005ce80 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5d938 else S.pc = 0x5ce84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce6c] = 6

EsoDoom.AotBlocks[0x5ce7c] = function(S)
        -- 0x0005ce7c LW
        S.R14 = S.mem[(S.R27 + (4))] or 0
        -- 0x0005ce80 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5d938 else S.pc = 0x5ce84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce7c] = 2

EsoDoom.AotBlocks[0x5ce84] = function(S)
        -- 0x0005ce84 LW
        S.R14 = S.mem[(S.R27 + (0))] or 0
        -- 0x0005ce88 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ce8c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005ce90 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ce94 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0005ce98 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x0005ce9c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5cea4 else S.pc = 0x5cea0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ce84] = 7

EsoDoom.AotBlocks[0x5cea0] = function(S)
        -- 0x0005cea0 BNE
        if S.R22 ~= S.R0 then S.pc = 0x5cd84 else S.pc = 0x5cea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cea0] = 1

EsoDoom.AotBlocks[0x5cea4] = function(S)
        -- 0x0005cea4 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005cea8 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ceac ADDI
        S.R27 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ceb0 LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005ceb4 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ceb8 ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005cebc JAL
        S.pc = 0x5cd38
        return
end
EsoDoom.AotBlockInsnCounts[0x5cea4] = 7

EsoDoom.AotBlocks[0x5cec0] = function(S)
        -- 0x0005cec0 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005cec4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c254 else S.pc = 0x5cec8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cec0] = 2

EsoDoom.AotBlocks[0x5cec8] = function(S)
        -- 0x0005cec8 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005cecc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ced0 JAL
        S.R1 = 0x5ced4
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5cec8] = 3

EsoDoom.AotBlocks[0x5ced4] = function(S)
        -- 0x0005ced4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c254 else S.pc = 0x5ced8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ced4] = 1

EsoDoom.AotBlocks[0x5ced8] = function(S)
        -- 0x0005ced8 LW
        S.R18 = S.mem[(S.R8 + (-780))] or 0
        -- 0x0005cedc ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005cee0 BEQ
        if S.R23 == S.R0 then S.pc = 0x5c3c0 else S.pc = 0x5cee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ced8] = 3

EsoDoom.AotBlocks[0x5cee4] = function(S)
        -- 0x0005cee4 JAL
        S.pc = 0x5bb88
        return
end
EsoDoom.AotBlockInsnCounts[0x5cee4] = 1

EsoDoom.AotBlocks[0x5cee8] = function(S)
        -- 0x0005cee8 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5d894 else S.pc = 0x5ceec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cee8] = 1

EsoDoom.AotBlocks[0x5ceec] = function(S)
        -- 0x0005ceec LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005cef0 ANDI
        S.R9 = EsoDoom.BitAnd(S.R20, 0x80)
        -- 0x0005cef4 LW
        S.R21 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cef8 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d720 else S.pc = 0x5cefc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ceec] = 4

EsoDoom.AotBlocks[0x5cefc] = function(S)
        -- 0x0005cefc BNE
        if S.R21 ~= S.R0 then S.pc = 0x5cf04 else S.pc = 0x5cf00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cefc] = 1

EsoDoom.AotBlocks[0x5cf00] = function(S)
        -- 0x0005cf00 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf00] = 1

EsoDoom.AotBlocks[0x5cf04] = function(S)
        -- 0x0005cf04 ADDI
        S.R10 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cf08 JAL
        S.R1 = 0x5cf0c
        S.pc = 0x4bce8
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf04] = 2

EsoDoom.AotBlocks[0x5cf0c] = function(S)
        -- 0x0005cf0c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cf10 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5cf18 else S.pc = 0x5cf14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf0c] = 2

EsoDoom.AotBlocks[0x5cf14] = function(S)
        -- 0x0005cf14 JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf14] = 1

EsoDoom.AotBlocks[0x5cf18] = function(S)
        -- 0x0005cf18 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cf1c LHU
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
        -- 0x0005cf20 LHU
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
        -- 0x0005cf24 SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0005cf28 BGEU
        if S.R9 >= S.R14 then S.pc = 0x5d2fc else S.pc = 0x5cf2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf18] = 5

EsoDoom.AotBlocks[0x5cf2c] = function(S)
        -- 0x0005cf2c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005cf30 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cf34 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cf38 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005cf3c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cf40 SH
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
        -- 0x0005cf44 SW
        S.mem[(S.R10 + (0))] = S.R21
        -- 0x0005cf48 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005cf4c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cf50 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cf54 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf58 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cf5c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf60 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cf64 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d3a4 else S.pc = 0x5cf68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf2c] = 15

EsoDoom.AotBlocks[0x5cf30] = function(S)
        -- 0x0005cf30 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005cf34 SLLI
        S.R14 = BitAnd((S.R9 * 4), 0xFFFFFFFF)
        -- 0x0005cf38 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0005cf3c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005cf40 SH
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
        -- 0x0005cf44 SW
        S.mem[(S.R10 + (0))] = S.R21
        -- 0x0005cf48 ADDI
        S.R25 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005cf4c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005cf50 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cf54 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf58 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cf5c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf60 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cf64 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d3a4 else S.pc = 0x5cf68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf30] = 14

EsoDoom.AotBlocks[0x5cf50] = function(S)
        -- 0x0005cf50 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cf54 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf58 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cf5c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf60 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cf64 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d3a4 else S.pc = 0x5cf68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf50] = 6

EsoDoom.AotBlocks[0x5cf68] = function(S)
        -- 0x0005cf68 SW
        S.mem[(S.R8 + (-764))] = S.R23
        -- 0x0005cf6c ADDI
        S.R9 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005cf70 ADDI
        S.R23 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005cf74 LW
        S.R13 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005cf78 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cf7c SW
        S.mem[(S.R24 + (0))] = S.R12
        -- 0x0005cf80 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005cf84 SW
        S.mem[(S.R24 + (4))] = S.R13
        -- 0x0005cf88 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf8c ADDI
        S.R20 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0005cf90 SUB
        S.R21 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x0005cf94 SB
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
        -- 0x0005cf98 BLTU
        if S.R21 < S.R15 then S.pc = 0x5cfcc else S.pc = 0x5cf9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf68] = 13

EsoDoom.AotBlocks[0x5cf74] = function(S)
        -- 0x0005cf74 LW
        S.R13 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005cf78 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005cf7c SW
        S.mem[(S.R24 + (0))] = S.R12
        -- 0x0005cf80 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005cf84 SW
        S.mem[(S.R24 + (4))] = S.R13
        -- 0x0005cf88 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cf8c ADDI
        S.R20 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x0005cf90 SUB
        S.R21 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x0005cf94 SB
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
        -- 0x0005cf98 BLTU
        if S.R21 < S.R15 then S.pc = 0x5cfcc else S.pc = 0x5cf9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf74] = 10

EsoDoom.AotBlocks[0x5cf9c] = function(S)
        -- 0x0005cf9c BEQ
        if S.R25 == S.R0 then S.pc = 0x5cfcc else S.pc = 0x5cfa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cf9c] = 1

EsoDoom.AotBlocks[0x5cfa0] = function(S)
        -- 0x0005cfa0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005cfa4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005cfa8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005cfac SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005cfb0 JAL
        S.R1 = 0x5cfb4
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfa0] = 5

EsoDoom.AotBlocks[0x5cfb4] = function(S)
        -- 0x0005cfb4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005cfb8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5cfc0 else S.pc = 0x5cfbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfb4] = 2

EsoDoom.AotBlocks[0x5cfbc] = function(S)
        -- 0x0005cfbc JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfbc] = 1

EsoDoom.AotBlocks[0x5cfc0] = function(S)
        -- 0x0005cfc0 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005cfc4 ADD
        S.R20 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x0005cfc8 SW
        S.mem[(S.R23 + (0))] = S.R10
        -- 0x0005cfcc ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005cfd0 BEQ
        if S.R22 == S.R0 then S.pc = 0x5d1a0 else S.pc = 0x5cfd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfc0] = 5

EsoDoom.AotBlocks[0x5cfcc] = function(S)
        -- 0x0005cfcc ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005cfd0 BEQ
        if S.R22 == S.R0 then S.pc = 0x5d1a0 else S.pc = 0x5cfd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfcc] = 2

EsoDoom.AotBlocks[0x5cfd4] = function(S)
        -- 0x0005cfd4 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005cfd8 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5d188 else S.pc = 0x5cfdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfd4] = 2

EsoDoom.AotBlocks[0x5cfdc] = function(S)
        -- 0x0005cfdc LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005cfe0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cfe4 ADD
        S.R13 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x0005cfe8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005cfec ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x8)
        -- 0x0005cff0 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5d1a0 else S.pc = 0x5cff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5cfdc] = 6

EsoDoom.AotBlocks[0x5cff4] = function(S)
        -- 0x0005cff4 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005cff8 JAL
        S.pc = 0x5cf74
        return
end
EsoDoom.AotBlockInsnCounts[0x5cff4] = 2

EsoDoom.AotBlocks[0x5d148] = function(S)
        -- 0x0005d148 LW
        S.R11 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005d14c LW
        S.R19 = S.mem[(S.R8 + (-800))] or 0
        -- 0x0005d150 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d154 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d158 JAL
        S.R1 = 0x5d15c
        S.pc = 0x5e17c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d148] = 5

EsoDoom.AotBlocks[0x5d15c] = function(S)
        -- 0x0005d15c ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffd7f)
        -- 0x0005d160 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d164 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005d168 SW
        S.mem[(S.R8 + (-784))] = S.R21
        -- 0x0005d16c AUIPC
        S.R16 = 0x47d16c
        -- 0x0005d170 ADDI
        S.R16 = BitAnd((S.R16 + (-896)), 0xFFFFFFFF)
        -- 0x0005d174 JAL
        S.pc = 0x5c784
        return
end
EsoDoom.AotBlockInsnCounts[0x5d15c] = 7

EsoDoom.AotBlocks[0x5d188] = function(S)
        -- 0x0005d188 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d18c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d190 SW
        S.mem[(S.R8 + (-768))] = S.R15
        -- 0x0005d194 JAL
        S.R1 = 0x5d198
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5d188] = 4

EsoDoom.AotBlocks[0x5d198] = function(S)
        -- 0x0005d198 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005d19c BEQ
        if S.R10 == S.R0 then S.pc = 0x5cfdc else S.pc = 0x5d1a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d198] = 2

EsoDoom.AotBlocks[0x5d1a0] = function(S)
        -- 0x0005d1a0 ADDI
        S.R21 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d1a4 LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d1a8 SUB
        S.R11 = BitAnd((S.R20 - S.R9), 0xFFFFFFFF)
        -- 0x0005d1ac ADD
        S.R26 = BitAnd((S.R26 + S.R11), 0xFFFFFFFF)
        -- 0x0005d1b0 ADDI
        S.R19 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d1b4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005d1b8 LW
        S.R14 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005d1bc SB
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
        -- 0x0005d1c0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005d1c4 SW
        S.mem[(S.R8 + (-752))] = S.R14
        -- 0x0005d1c8 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5c968 else S.pc = 0x5d1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1a0] = 11

EsoDoom.AotBlocks[0x5d1b8] = function(S)
        -- 0x0005d1b8 LW
        S.R14 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005d1bc SB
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
        -- 0x0005d1c0 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005d1c4 SW
        S.mem[(S.R8 + (-752))] = S.R14
        -- 0x0005d1c8 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5c968 else S.pc = 0x5d1cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1b8] = 5

EsoDoom.AotBlocks[0x5d1cc] = function(S)
        -- 0x0005d1cc BEQ
        if S.R25 == S.R0 then S.pc = 0x5c968 else S.pc = 0x5d1d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1cc] = 1

EsoDoom.AotBlocks[0x5d1d0] = function(S)
        -- 0x0005d1d0 LW
        S.R10 = S.mem[(S.R21 + (0))] or 0
        -- 0x0005d1d4 JAL
        S.R1 = 0x5d1d8
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1d0] = 2

EsoDoom.AotBlocks[0x5d1d8] = function(S)
        -- 0x0005d1d8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c968 else S.pc = 0x5d1dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1d8] = 1

EsoDoom.AotBlocks[0x5d1dc] = function(S)
        -- 0x0005d1dc SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0005d1e0 JAL
        S.pc = 0x5c968
        return
end
EsoDoom.AotBlockInsnCounts[0x5d1dc] = 2

EsoDoom.AotBlocks[0x5d244] = function(S)
        -- 0x0005d244 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x2)
        -- 0x0005d248 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d624 else S.pc = 0x5d24c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d244] = 2

EsoDoom.AotBlocks[0x5d24c] = function(S)
        -- 0x0005d24c ADDI
        S.R10 = BitAnd((S.R8 + (-736)), 0xFFFFFFFF)
        -- 0x0005d250 JAL
        S.R1 = 0x5d254
        S.pc = 0x627f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d24c] = 2

EsoDoom.AotBlocks[0x5d254] = function(S)
        -- 0x0005d254 LW
        S.R11 = S.mem[(S.R8 + (-736))] or 0
        -- 0x0005d258 LW
        S.R12 = S.mem[(S.R8 + (-732))] or 0
        -- 0x0005d25c LW
        S.R13 = S.mem[(S.R8 + (-728))] or 0
        -- 0x0005d260 LW
        S.R14 = S.mem[(S.R8 + (-724))] or 0
        -- 0x0005d264 SW
        S.mem[(S.R18 + (0))] = S.R11
        -- 0x0005d268 SW
        S.mem[(S.R18 + (4))] = S.R12
        -- 0x0005d26c SW
        S.mem[(S.R18 + (8))] = S.R13
        -- 0x0005d270 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x0005d274 JAL
        S.pc = 0x5c968
        return
end
EsoDoom.AotBlockInsnCounts[0x5d254] = 9

EsoDoom.AotBlocks[0x5d278] = function(S)
        -- 0x0005d278 ADDI
        S.R24 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005d27c JAL
        S.pc = 0x5bb88
        return
end
EsoDoom.AotBlockInsnCounts[0x5d278] = 2

EsoDoom.AotBlocks[0x5d2a4] = function(S)
        -- 0x0005d2a4 LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005d2a8 ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005d2ac ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d2b0 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005d2b4 SW
        S.mem[(S.R8 + (-752))] = S.R15
        -- 0x0005d2b8 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005d2bc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005d2c0 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005d2c4 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2a4] = 9

EsoDoom.AotBlocks[0x5d2c8] = function(S)
        -- 0x0005d2c8 LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d2cc LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d2d0 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d2d4 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d2d8 JAL
        S.R1 = 0x5d2dc
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2c8] = 5

EsoDoom.AotBlocks[0x5d2dc] = function(S)
        -- 0x0005d2dc JAL
        S.pc = 0x5cb7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2dc] = 1

EsoDoom.AotBlocks[0x5d2e0] = function(S)
        -- 0x0005d2e0 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d2e4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d2e8 ADDI
        S.R26 = BitAnd((S.R26 + (-2)), 0xFFFFFFFF)
        -- 0x0005d2ec JAL
        S.R1 = 0x5d2f0
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2e0] = 4

EsoDoom.AotBlocks[0x5d2f0] = function(S)
        -- 0x0005d2f0 LBU
        do local a = S.R25 + (-2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d2f4 ADDI
        S.R25 = BitAnd((S.R25 + (-2)), 0xFFFFFFFF)
        -- 0x0005d2f8 JAL
        S.pc = 0x5c918
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2f0] = 3

EsoDoom.AotBlocks[0x5d2fc] = function(S)
        -- 0x0005d2fc LUI
        S.R13 = 0x10000
        -- 0x0005d300 ADDI
        S.R13 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005d304 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5d30c else S.pc = 0x5d308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d2fc] = 3

EsoDoom.AotBlocks[0x5d308] = function(S)
        -- 0x0005d308 JAL
        S.pc = 0x5bb9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d308] = 1

EsoDoom.AotBlocks[0x5d30c] = function(S)
        -- 0x0005d30c LW
        S.R25 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d310 ADDI
        S.R20 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0005d314 SLLI
        S.R11 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0005d318 LW
        S.R10 = S.mem[(S.R25 + (0))] or 0
        -- 0x0005d31c JAL
        S.R1 = 0x5d320
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5d30c] = 5

EsoDoom.AotBlocks[0x5d320] = function(S)
        -- 0x0005d320 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d328 else S.pc = 0x5d324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d320] = 1

EsoDoom.AotBlocks[0x5d324] = function(S)
        -- 0x0005d324 JAL
        S.pc = 0x5bb9c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d324] = 1

EsoDoom.AotBlocks[0x5d328] = function(S)
        -- 0x0005d328 SW
        S.mem[(S.R25 + (0))] = S.R10
        -- 0x0005d32c SH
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
        -- 0x0005d330 JAL
        S.pc = 0x5cf30
        return
end
EsoDoom.AotBlockInsnCounts[0x5d328] = 3

EsoDoom.AotBlocks[0x5d3a4] = function(S)
        -- 0x0005d3a4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005d3a8 JAL
        S.pc = 0x5d1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d3a4] = 2

EsoDoom.AotBlocks[0x5d404] = function(S)
        -- 0x0005d404 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d408 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d40c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d410 ADDI
        S.R21 = BitAnd((S.R8 + (-716)), 0xFFFFFFFF)
        -- 0x0005d414 JAL
        S.pc = 0x5cd20
        return
end
EsoDoom.AotBlockInsnCounts[0x5d404] = 5

EsoDoom.AotBlocks[0x5d458] = function(S)
        -- 0x0005d458 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5d460 else S.pc = 0x5d45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d458] = 1

EsoDoom.AotBlocks[0x5d45c] = function(S)
        -- 0x0005d45c JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5d45c] = 1

EsoDoom.AotBlocks[0x5d460] = function(S)
        -- 0x0005d460 LW
        S.R21 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d464 ADDI
        S.R20 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0005d468 SLLI
        S.R11 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0005d46c LW
        S.R10 = S.mem[(S.R21 + (0))] or 0
        -- 0x0005d470 JAL
        S.R1 = 0x5d474
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5d460] = 5

EsoDoom.AotBlocks[0x5d474] = function(S)
        -- 0x0005d474 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d47c else S.pc = 0x5d478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d474] = 1

EsoDoom.AotBlocks[0x5d478] = function(S)
        -- 0x0005d478 JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5d478] = 1

EsoDoom.AotBlocks[0x5d47c] = function(S)
        -- 0x0005d47c SW
        S.mem[(S.R21 + (0))] = S.R10
        -- 0x0005d480 SH
        do local a = S.R21 + (4)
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
        -- 0x0005d484 JAL
        S.pc = 0x5bff8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d47c] = 3

EsoDoom.AotBlocks[0x5d4c0] = function(S)
        -- 0x0005d4c0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005d4c4 BGEU
        if S.R14 >= S.R19 then S.pc = 0x5da44 else S.pc = 0x5d4c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4c0] = 2

EsoDoom.AotBlocks[0x5d4c8] = function(S)
        -- 0x0005d4c8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005d4cc BEQ
        if S.R19 == S.R14 then S.pc = 0x5c7e0 else S.pc = 0x5d4d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4c8] = 2

EsoDoom.AotBlocks[0x5d4d0] = function(S)
        -- 0x0005d4d0 ADDI
        S.R13 = BitAnd((S.R19 + (-4)), 0xFFFFFFFF)
        -- 0x0005d4d4 ANDI
        S.R20 = EsoDoom.BitAnd(S.R13, 0xff)
        -- 0x0005d4d8 LW
        S.R21 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d4dc XORI
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005d4e0 ADD
        S.R18 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0005d4e4 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d4e8 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d4ec LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d4f0 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d4f4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d4f8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d4fc JAL
        S.R1 = 0x5d500
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4d0] = 12

EsoDoom.AotBlocks[0x5d4ec] = function(S)
        -- 0x0005d4ec LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d4f0 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d4f4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d4f8 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d4fc JAL
        S.R1 = 0x5d500
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d4ec] = 5

EsoDoom.AotBlocks[0x5d500] = function(S)
        -- 0x0005d500 BNE
        if S.R19 ~= S.R18 then S.pc = 0x5d4ec else S.pc = 0x5d504 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d500] = 1

EsoDoom.AotBlocks[0x5d504] = function(S)
        -- 0x0005d504 ADDI
        S.R16 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0005d508 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005d50c ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005d510 SUB
        S.R26 = BitAnd((S.R16 - S.R20), 0xFFFFFFFF)
        -- 0x0005d514 SUB
        S.R25 = BitAnd((S.R25 - S.R20), 0xFFFFFFFF)
        -- 0x0005d518 JAL
        S.pc = 0x5c8ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5d504] = 6

EsoDoom.AotBlocks[0x5d51c] = function(S)
        -- 0x0005d51c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005d520 BGEU
        if S.R14 >= S.R19 then S.pc = 0x5da44 else S.pc = 0x5d524 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d51c] = 2

EsoDoom.AotBlocks[0x5d524] = function(S)
        -- 0x0005d524 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005d528 BNE
        if S.R19 ~= S.R14 then S.pc = 0x5d4d0 else S.pc = 0x5d52c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d524] = 2

EsoDoom.AotBlocks[0x5d52c] = function(S)
        -- 0x0005d52c JAL
        S.pc = 0x5c8ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5d52c] = 1

EsoDoom.AotBlocks[0x5d530] = function(S)
        -- 0x0005d530 LUI
        S.R13 = 0x10000
        -- 0x0005d534 ADDI
        S.R13 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005d538 BGEU
        if S.R13 >= S.R14 then S.pc = 0x5d540 else S.pc = 0x5d53c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d530] = 3

EsoDoom.AotBlocks[0x5d53c] = function(S)
        -- 0x0005d53c JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5d53c] = 1

EsoDoom.AotBlocks[0x5d540] = function(S)
        -- 0x0005d540 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d544 ADDI
        S.R19 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x0005d548 SLLI
        S.R11 = BitAnd((S.R19 * 4), 0xFFFFFFFF)
        -- 0x0005d54c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005d550 JAL
        S.R1 = 0x5d554
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5d540] = 5

EsoDoom.AotBlocks[0x5d554] = function(S)
        -- 0x0005d554 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d55c else S.pc = 0x5d558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d554] = 1

EsoDoom.AotBlocks[0x5d558] = function(S)
        -- 0x0005d558 JAL
        S.pc = 0x5bb90
        return
end
EsoDoom.AotBlockInsnCounts[0x5d558] = 1

EsoDoom.AotBlocks[0x5d55c] = function(S)
        -- 0x0005d55c LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005d560 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005d564 SH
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
        -- 0x0005d568 JAL
        S.pc = 0x5cd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5d55c] = 4

EsoDoom.AotBlocks[0x5d624] = function(S)
        -- 0x0005d624 OP_FP
        S.fpu.op_fp(14, 2, 10, 10, 81)
        -- 0x0005d628 BEQ
        if S.R14 == S.R0 then S.pc = 0x5d704 else S.pc = 0x5d62c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d624] = 2

EsoDoom.AotBlocks[0x5d62c] = function(S)
        -- 0x0005d62c OP_FP
        S.fpu.op_fp(15, 7, 10, 1, 32)
        -- 0x0005d630 FSW
        S.fpu.fsw(15, S.R18 + (0))
        -- 0x0005d634 JAL
        S.pc = 0x5c968
        return
end
EsoDoom.AotBlockInsnCounts[0x5d62c] = 3

EsoDoom.AotBlocks[0x5d638] = function(S)
        -- 0x0005d638 SW
        S.mem[(S.R21 + (0))] = S.R0
        -- 0x0005d63c JAL
        S.R1 = 0x5d640
        S.pc = 0x5ef68
        return
end
EsoDoom.AotBlockInsnCounts[0x5d638] = 2

EsoDoom.AotBlocks[0x5d640] = function(S)
        -- 0x0005d640 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d984 else S.pc = 0x5d644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d640] = 1

EsoDoom.AotBlocks[0x5d644] = function(S)
        -- 0x0005d644 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x0005d648 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005d64c JAL
        S.pc = 0x5ce3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d644] = 3

EsoDoom.AotBlocks[0x5d6c0] = function(S)
        -- 0x0005d6c0 LW
        S.R10 = S.mem[(S.R20 + (0))] or 0
        -- 0x0005d6c4 ADDI
        S.R11 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x0005d6c8 JAL
        S.R1 = 0x5d6cc
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6c0] = 3

EsoDoom.AotBlocks[0x5d6cc] = function(S)
        -- 0x0005d6cc BEQ
        if S.R10 == S.R0 then S.pc = 0x5cd54 else S.pc = 0x5d6d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6cc] = 1

EsoDoom.AotBlocks[0x5d6d0] = function(S)
        -- 0x0005d6d0 SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x0005d6d4 JAL
        S.pc = 0x5cd54
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6d0] = 2

EsoDoom.AotBlocks[0x5d6e8] = function(S)
        -- 0x0005d6e8 LW
        S.R9 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005d6ec LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005d6f0 JAL
        S.R1 = 0x5d6f4
        S.pc = 0x4c598
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6e8] = 3

EsoDoom.AotBlocks[0x5d6f4] = function(S)
        -- 0x0005d6f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d6fc else S.pc = 0x5d6f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6f4] = 1

EsoDoom.AotBlocks[0x5d6f8] = function(S)
        -- 0x0005d6f8 JAL
        S.pc = 0x5c14c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6f8] = 1

EsoDoom.AotBlocks[0x5d6fc] = function(S)
        -- 0x0005d6fc SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0005d700 JAL
        S.pc = 0x5c14c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d6fc] = 2

EsoDoom.AotBlocks[0x5d704] = function(S)
        -- 0x0005d704 AUIPC
        S.R10 = 0x65704
        -- 0x0005d708 ADDI
        S.R10 = BitAnd((S.R10 + (1048)), 0xFFFFFFFF)
        -- 0x0005d70c JAL
        S.R1 = 0x5d710
        S.pc = 0x54ce0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d704] = 3

EsoDoom.AotBlocks[0x5d710] = function(S)
        -- 0x0005d710 FSW
        S.fpu.fsw(10, S.R18 + (0))
        -- 0x0005d714 JAL
        S.pc = 0x5c968
        return
end
EsoDoom.AotBlockInsnCounts[0x5d710] = 2

EsoDoom.AotBlocks[0x5d718] = function(S)
        -- 0x0005d718 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d71c JAL
        S.pc = 0x5ce7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d718] = 2

EsoDoom.AotBlocks[0x5d720] = function(S)
        -- 0x0005d720 ADDI
        S.R19 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d724 ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d728 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d72c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d730 JAL
        S.pc = 0x5cf50
        return
end
EsoDoom.AotBlockInsnCounts[0x5d720] = 5

EsoDoom.AotBlocks[0x5d750] = function(S)
        -- 0x0005d750 LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005d754 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d758 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d75c ADDI
        S.R11 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005d760 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005d764 JAL
        S.R1 = 0x5d768
        S.pc = 0x4e550
        return
end
EsoDoom.AotBlockInsnCounts[0x5d750] = 6

EsoDoom.AotBlocks[0x5d768] = function(S)
        -- 0x0005d768 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005d76c SUB
        S.R12 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005d770 JAL
        S.pc = 0x5c80c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d768] = 3

EsoDoom.AotBlocks[0x5d774] = function(S)
        -- 0x0005d774 ADDI
        S.R21 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d778 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d77c ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d780 ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d784 JAL
        S.pc = 0x5cd20
        return
end
EsoDoom.AotBlockInsnCounts[0x5d774] = 5

EsoDoom.AotBlocks[0x5d840] = function(S)
        -- 0x0005d840 ADDI
        S.R15 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005d844 LW
        S.R18 = S.mem[(S.R8 + (-780))] or 0
        -- 0x0005d848 ADDI
        S.R9 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d84c ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d850 BNE
        if S.R23 ~= S.R0 then S.pc = 0x5d858 else S.pc = 0x5d854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d840] = 5

EsoDoom.AotBlocks[0x5d854] = function(S)
        -- 0x0005d854 JAL
        S.pc = 0x5c3c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d854] = 1

EsoDoom.AotBlocks[0x5d858] = function(S)
        -- 0x0005d858 LW
        S.R20 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d85c ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d860 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d864 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d868 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d86c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d870 JAL
        S.R1 = 0x5d874
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d858] = 7

EsoDoom.AotBlocks[0x5d85c] = function(S)
        -- 0x0005d85c ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d860 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d864 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d868 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d86c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d870 JAL
        S.R1 = 0x5d874
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d85c] = 6

EsoDoom.AotBlocks[0x5d874] = function(S)
        -- 0x0005d874 BNE
        if S.R9 ~= S.R0 then S.pc = 0x5d85c else S.pc = 0x5d878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d874] = 1

EsoDoom.AotBlocks[0x5d878] = function(S)
        -- 0x0005d878 JAL
        S.pc = 0x5c3c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5d878] = 1

EsoDoom.AotBlocks[0x5d894] = function(S)
        -- 0x0005d894 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005d898 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d89c ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0005d8a0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d8a4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005d8a8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5cbec else S.pc = 0x5d8ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d894] = 6

EsoDoom.AotBlocks[0x5d8ac] = function(S)
        -- 0x0005d8ac LW
        S.R19 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d8b0 JAL
        S.pc = 0x5d8c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8ac] = 2

EsoDoom.AotBlocks[0x5d8b4] = function(S)
        -- 0x0005d8b4 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d8b8 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0005d8bc LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d8c0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005d8c4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d900 else S.pc = 0x5d8c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8b4] = 5

EsoDoom.AotBlocks[0x5d8c8] = function(S)
        -- 0x0005d8c8 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005d8cc ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005d8d0 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005d8d4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005d8d8 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0005d8dc SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005d8e0 BEQ
        if S.R9 == S.R22 then S.pc = 0x5d900 else S.pc = 0x5d8e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8c8] = 7

EsoDoom.AotBlocks[0x5d8e4] = function(S)
        -- 0x0005d8e4 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5d8b4 else S.pc = 0x5d8e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8e4] = 1

EsoDoom.AotBlocks[0x5d8e8] = function(S)
        -- 0x0005d8e8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d8ec ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005d8f0 JAL
        S.R1 = 0x5d8f4
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8e8] = 3

EsoDoom.AotBlocks[0x5d8f4] = function(S)
        -- 0x0005d8f4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d900 else S.pc = 0x5d8f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8f4] = 1

EsoDoom.AotBlocks[0x5d8f8] = function(S)
        -- 0x0005d8f8 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005d8fc JAL
        S.pc = 0x5d8b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8f8] = 2

EsoDoom.AotBlocks[0x5d900] = function(S)
        -- 0x0005d900 ADD
        S.R26 = BitAnd((S.R26 + S.R9), 0xFFFFFFFF)
        -- 0x0005d904 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d908 JAL
        S.pc = 0x5bae4
        return
end
EsoDoom.AotBlockInsnCounts[0x5d900] = 3

EsoDoom.AotBlocks[0x5d938] = function(S)
        -- 0x0005d938 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d93c ADDI
        S.R11 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005d940 JAL
        S.R1 = 0x5d944
        S.pc = 0x5f464
        return
end
EsoDoom.AotBlockInsnCounts[0x5d938] = 3

EsoDoom.AotBlocks[0x5d944] = function(S)
        -- 0x0005d944 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ce84 else S.pc = 0x5d948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d944] = 1

EsoDoom.AotBlocks[0x5d948] = function(S)
        -- 0x0005d948 ADDI
        S.R14 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005d94c ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d950 ADDI
        S.R27 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d954 LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d958 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d95c ADDI
        S.R24 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005d960 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d968 else S.pc = 0x5d964 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d948] = 7

EsoDoom.AotBlocks[0x5d964] = function(S)
        -- 0x0005d964 JAL
        S.pc = 0x5bb88
        return
end
EsoDoom.AotBlockInsnCounts[0x5d964] = 1

EsoDoom.AotBlocks[0x5d968] = function(S)
        -- 0x0005d968 JAL
        S.pc = 0x5cd38
        return
end
EsoDoom.AotBlockInsnCounts[0x5d968] = 1

EsoDoom.AotBlocks[0x5d978] = function(S)
        -- 0x0005d978 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005d97c SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005d980 JAL
        S.pc = 0x5bbe8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d978] = 3

EsoDoom.AotBlocks[0x5d984] = function(S)
        -- 0x0005d984 ADDI
        S.R22 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d988 LW
        S.R9 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005d98c LW
        S.R23 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d990 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d994 ADDI
        S.R15 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005d998 ADDI
        S.R27 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005d99c ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9a0 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d9a4 ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d9a8 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d9ac ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9b0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d9b4 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d9b8 JAL
        S.R1 = 0x5d9bc
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d984] = 14

EsoDoom.AotBlocks[0x5d9a4] = function(S)
        -- 0x0005d9a4 ADD
        S.R15 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x0005d9a8 LBU
        do local a = S.R15 + (-425); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d9ac ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9b0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d9b4 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d9b8 JAL
        S.R1 = 0x5d9bc
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9a4] = 6

EsoDoom.AotBlocks[0x5d9bc] = function(S)
        -- 0x0005d9bc BNE
        if S.R9 ~= S.R0 then S.pc = 0x5d9a4 else S.pc = 0x5d9c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9bc] = 1

EsoDoom.AotBlocks[0x5d9c0] = function(S)
        -- 0x0005d9c0 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005d9c4 SW
        S.mem[(S.R8 + (-740))] = S.R18
        -- 0x0005d9c8 JAL
        S.pc = 0x5cd38
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9c0] = 3

EsoDoom.AotBlocks[0x5d9cc] = function(S)
        -- 0x0005d9cc LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d9d0 BLTU
        if S.R26 < S.R25 then S.pc = 0x5d9d8 else S.pc = 0x5d9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9cc] = 2

EsoDoom.AotBlocks[0x5d9d4] = function(S)
        -- 0x0005d9d4 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9d4] = 1

EsoDoom.AotBlocks[0x5d9d8] = function(S)
        -- 0x0005d9d8 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d9dc ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d9e0 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d9e4 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d9e8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d9f0 JAL
        S.R1 = 0x5d9f4
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9d8] = 7

EsoDoom.AotBlocks[0x5d9e0] = function(S)
        -- 0x0005d9e0 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d9e4 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d9e8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d9ec ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d9f0 JAL
        S.R1 = 0x5d9f4
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9e0] = 5

EsoDoom.AotBlocks[0x5d9f4] = function(S)
        -- 0x0005d9f4 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5d9e0 else S.pc = 0x5d9f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9f4] = 1

EsoDoom.AotBlocks[0x5d9f8] = function(S)
        -- 0x0005d9f8 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9f8] = 1

EsoDoom.AotBlocks[0x5da10] = function(S)
        -- 0x0005da10 LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005da14 BLTU
        if S.R26 < S.R25 then S.pc = 0x5da1c else S.pc = 0x5da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da10] = 2

EsoDoom.AotBlocks[0x5da18] = function(S)
        -- 0x0005da18 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da18] = 1

EsoDoom.AotBlocks[0x5da1c] = function(S)
        -- 0x0005da1c ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005da20 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005da24 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005da28 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005da2c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005da30 JAL
        S.R1 = 0x5da34
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5da1c] = 6

EsoDoom.AotBlocks[0x5da20] = function(S)
        -- 0x0005da20 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005da24 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005da28 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005da2c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005da30 JAL
        S.R1 = 0x5da34
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5da20] = 5

EsoDoom.AotBlocks[0x5da34] = function(S)
        -- 0x0005da34 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5da20 else S.pc = 0x5da38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da34] = 1

EsoDoom.AotBlocks[0x5da38] = function(S)
        -- 0x0005da38 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da38] = 1

EsoDoom.AotBlocks[0x5da3c] = function(S)
        -- 0x0005da3c ADDI
        S.R24 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005da40 JAL
        S.pc = 0x5bb88
        return
end
EsoDoom.AotBlockInsnCounts[0x5da3c] = 2

EsoDoom.AotBlocks[0x5da44] = function(S)
        -- 0x0005da44 LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005da48 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005da4c BLTU
        if S.R26 < S.R25 then S.pc = 0x5da54 else S.pc = 0x5da50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da44] = 3

EsoDoom.AotBlocks[0x5da50] = function(S)
        -- 0x0005da50 JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da50] = 1

EsoDoom.AotBlocks[0x5da54] = function(S)
        -- 0x0005da54 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005da58 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005da5c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005da60 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005da64 JAL
        S.R1 = 0x5da68
        S.pc = 0x5f348
        return
end
EsoDoom.AotBlockInsnCounts[0x5da54] = 5

EsoDoom.AotBlocks[0x5da68] = function(S)
        -- 0x0005da68 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5da54 else S.pc = 0x5da6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da68] = 1

EsoDoom.AotBlocks[0x5da6c] = function(S)
        -- 0x0005da6c JAL
        S.pc = 0x5bc7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5da6c] = 1

EsoDoom.AotBlocks[0x5daa0] = function(S)
        -- 0x0005daa0 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005daa4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005daa8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005daac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005dab0 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005dab4 BEQ
        if S.R14 == S.R0 then S.pc = 0x5db48 else S.pc = 0x5dab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5daa0] = 6

EsoDoom.AotBlocks[0x5dab8] = function(S)
        -- 0x0005dab8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005dabc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0005dac0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0005dac4 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0005dac8 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005dacc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0005dad0 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dad4 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dad8 ADDI
        S.R21 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005dadc JAL
        S.pc = 0x5dae8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dab8] = 10

EsoDoom.AotBlocks[0x5dae0] = function(S)
        -- 0x0005dae0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005dae4 BEQ
        if S.R13 == S.R0 then S.pc = 0x5db34 else S.pc = 0x5dae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dae0] = 2

EsoDoom.AotBlocks[0x5dae8] = function(S)
        -- 0x0005dae8 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005daec ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005daf0 ADDI
        S.R12 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005daf4 SW
        S.mem[(S.R9 + (4))] = S.R12
        -- 0x0005daf8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5db34 else S.pc = 0x5dafc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dae8] = 5

EsoDoom.AotBlocks[0x5dafc] = function(S)
        -- 0x0005dafc LW
        S.R18 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005db00 BEQ
        if S.R18 == S.R0 then S.pc = 0x5dae0 else S.pc = 0x5db04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dafc] = 2

EsoDoom.AotBlocks[0x5db04] = function(S)
        -- 0x0005db04 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005db08 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005db0c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005db10 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005db14 JAL
        S.R1 = 0x5db18
        S.pc = 0x60fac
        return
end
EsoDoom.AotBlockInsnCounts[0x5db04] = 5

EsoDoom.AotBlocks[0x5db18] = function(S)
        -- 0x0005db18 BEQ
        if S.R10 == S.R21 then S.pc = 0x5db64 else S.pc = 0x5db1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db18] = 1

EsoDoom.AotBlocks[0x5db1c] = function(S)
        -- 0x0005db1c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0005db20 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005db24 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x0005db28 SW
        S.mem[(S.R9 + (8))] = S.R14
        -- 0x0005db2c ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005db30 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dae8 else S.pc = 0x5db34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db1c] = 6

EsoDoom.AotBlocks[0x5db34] = function(S)
        -- 0x0005db34 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005db38 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005db3c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005db40 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005db44 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005db48 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005db4c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005db50 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005db54 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db58 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005db5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005db60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db34] = 12

EsoDoom.AotBlocks[0x5db48] = function(S)
        -- 0x0005db48 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005db4c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005db50 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005db54 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db58 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005db5c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005db60 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db48] = 7

EsoDoom.AotBlocks[0x5db64] = function(S)
        -- 0x0005db64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005db68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005db6c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005db70 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005db74 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005db78 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005db7c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005db80 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005db84 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005db88 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005db8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db64] = 11

EsoDoom.AotBlocks[0x5db90] = function(S)
        -- 0x0005db90 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005db94 ADDI
        S.R14 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0005db98 BEQ
        if S.R15 == S.R14 then S.pc = 0x5dc1c else S.pc = 0x5db9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db90] = 3

EsoDoom.AotBlocks[0x5db9c] = function(S)
        -- 0x0005db9c ADDI
        S.R14 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x0005dba0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5dbbc else S.pc = 0x5dba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db9c] = 2

EsoDoom.AotBlocks[0x5dba4] = function(S)
        -- 0x0005dba4 ADDI
        S.R14 = BitAnd((S.R0 + (97)), 0xFFFFFFFF)
        -- 0x0005dba8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5dc2c else S.pc = 0x5dbac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dba4] = 2

EsoDoom.AotBlocks[0x5dbac] = function(S)
        -- 0x0005dbac ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0005dbb0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0005dbb4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dbb8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbac] = 4

EsoDoom.AotBlocks[0x5dbbc] = function(S)
        -- 0x0005dbbc ADDI
        S.R6 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x0005dbc0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dbc4 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005dbc8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbcc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dbfc else S.pc = 0x5dbd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbbc] = 6

EsoDoom.AotBlocks[0x5dbc8] = function(S)
        -- 0x0005dbc8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbcc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbd0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dbfc else S.pc = 0x5dbd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbc8] = 3

EsoDoom.AotBlocks[0x5dbd4] = function(S)
        -- 0x0005dbd4 LUI
        S.R17 = 0x1000
        -- 0x0005dbd8 ADDI
        S.R17 = BitAnd((S.R17 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dbdc ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005dbe0 ADDI
        S.R16 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x0005dbe4 BEQ
        if S.R15 == S.R13 then S.pc = 0x5dc08 else S.pc = 0x5dbe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbd4] = 5

EsoDoom.AotBlocks[0x5dbe4] = function(S)
        -- 0x0005dbe4 BEQ
        if S.R15 == S.R13 then S.pc = 0x5dc08 else S.pc = 0x5dbe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbe4] = 1

EsoDoom.AotBlocks[0x5dbe8] = function(S)
        -- 0x0005dbe8 BNE
        if S.R15 ~= S.R16 then S.pc = 0x5dbf0 else S.pc = 0x5dbec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbe8] = 1

EsoDoom.AotBlocks[0x5dbec] = function(S)
        -- 0x0005dbec OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0005dbf0 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbf4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbf8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dbe4 else S.pc = 0x5dbfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbec] = 4

EsoDoom.AotBlocks[0x5dbf0] = function(S)
        -- 0x0005dbf0 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dbf4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005dbf8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dbe4 else S.pc = 0x5dbfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbf0] = 3

EsoDoom.AotBlocks[0x5dbfc] = function(S)
        -- 0x0005dbfc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0005dc00 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005dc04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbfc] = 3

EsoDoom.AotBlocks[0x5dc08] = function(S)
        -- 0x0005dc08 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xffffffe3)
        -- 0x0005dc0c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0005dc10 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x10), 0xFFFFFFFF)
        -- 0x0005dc14 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x0005dc18 JAL
        S.pc = 0x5dbf0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc08] = 5

EsoDoom.AotBlocks[0x5dc1c] = function(S)
        -- 0x0005dc1c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dc20 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dc24 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005dc28 JAL
        S.pc = 0x5dbc8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc1c] = 4

EsoDoom.AotBlocks[0x5dc2c] = function(S)
        -- 0x0005dc2c ADDI
        S.R6 = BitAnd((S.R0 + (520)), 0xFFFFFFFF)
        -- 0x0005dc30 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dc34 ADDI
        S.R10 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x0005dc38 JAL
        S.pc = 0x5dbc8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc2c] = 4

EsoDoom.AotBlocks[0x5dc3c] = function(S)
        -- 0x0005dc3c LH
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
        -- 0x0005dc40 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x0005dc44 BEQ
        if S.R14 == S.R0 then S.pc = 0x5dc60 else S.pc = 0x5dc48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc3c] = 3

EsoDoom.AotBlocks[0x5dc48] = function(S)
        -- 0x0005dc48 ADDI
        S.R15 = BitAnd((S.R11 + (67)), 0xFFFFFFFF)
        -- 0x0005dc4c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dc50 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005dc54 SW
        S.mem[(S.R11 + (16))] = S.R15
        -- 0x0005dc58 SW
        S.mem[(S.R11 + (20))] = S.R14
        -- 0x0005dc5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc48] = 6

EsoDoom.AotBlocks[0x5dc60] = function(S)
        -- 0x0005dc60 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dc64 LH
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
        -- 0x0005dc68 ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x0005dc6c SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005dc70 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005dc74 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dc78 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dd14 else S.pc = 0x5dc7c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc60] = 7

EsoDoom.AotBlocks[0x5dc7c] = function(S)
        -- 0x0005dc7c ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005dc80 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dc84 JAL
        S.R1 = 0x5dc88
        S.pc = 0x543d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc7c] = 3

EsoDoom.AotBlocks[0x5dc88] = function(S)
        -- 0x0005dc88 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dc8c BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dd10 else S.pc = 0x5dc90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc88] = 2

EsoDoom.AotBlocks[0x5dc90] = function(S)
        -- 0x0005dc90 ADDI
        S.R11 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005dc94 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dc98 SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x0005dc9c SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dca0 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005dca4 JAL
        S.R1 = 0x5dca8
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc90] = 6

EsoDoom.AotBlocks[0x5dca8] = function(S)
        -- 0x0005dca8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dcac LH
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
        -- 0x0005dcb0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dd74 else S.pc = 0x5dcb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dca8] = 3

EsoDoom.AotBlocks[0x5dcb4] = function(S)
        -- 0x0005dcb4 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005dcb8 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005dcbc SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x0005dcc0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0005dcc4 SH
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
        -- 0x0005dcc8 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005dccc SW
        S.mem[(S.R14 + (16))] = S.R10
        -- 0x0005dcd0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xf)
        -- 0x0005dcd4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005dcd8 BNE
        if S.R13 ~= S.R12 then S.pc = 0x5dda4 else S.pc = 0x5dcdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcb4] = 10

EsoDoom.AotBlocks[0x5dcdc] = function(S)
        -- 0x0005dcdc LH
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
        -- 0x0005dce0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dce4 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dce8 JAL
        S.R1 = 0x5dcec
        S.pc = 0x5e28c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcdc] = 4

EsoDoom.AotBlocks[0x5dcec] = function(S)
        -- 0x0005dcec LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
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
        -- 0x0005dcf4 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dda4 else S.pc = 0x5dcf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcec] = 3

EsoDoom.AotBlocks[0x5dcf8] = function(S)
        -- 0x0005dcf8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x0005dcfc LUI
        S.R13 = 0x1000
        -- 0x0005dd00 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dd04 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0005dd08 ADDI
        S.R13 = BitAnd((S.R13 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dd0c JAL
        S.pc = 0x5dd5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcf8] = 6

EsoDoom.AotBlocks[0x5dd10] = function(S)
        -- 0x0005dd10 LH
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
        -- 0x0005dd14 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x0005dd18 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0005dd1c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0005dd20 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x3c0)
        -- 0x0005dd24 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x0005dd28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dd2c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005dd30 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dd34 JAL
        S.R1 = 0x5dd38
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd10] = 10

EsoDoom.AotBlocks[0x5dd14] = function(S)
        -- 0x0005dd14 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x0005dd18 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0005dd1c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0005dd20 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x3c0)
        -- 0x0005dd24 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x0005dd28 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dd2c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005dd30 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dd34 JAL
        S.R1 = 0x5dd38
        S.pc = 0x4bd00
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd14] = 9

EsoDoom.AotBlocks[0x5dd38] = function(S)
        -- 0x0005dd38 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005dd3c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dd40 LH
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
        -- 0x0005dd44 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dd78 else S.pc = 0x5dd48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd38] = 4

EsoDoom.AotBlocks[0x5dd48] = function(S)
        -- 0x0005dd48 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005dd4c SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005dd50 SW
        S.mem[(S.R14 + (16))] = S.R10
        -- 0x0005dd54 SW
        S.mem[(S.R14 + (20))] = S.R11
        -- 0x0005dd58 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dd5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0005dd60 SH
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
        -- 0x0005dd64 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dd68 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dd6c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dd70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd48] = 11

EsoDoom.AotBlocks[0x5dd5c] = function(S)
        -- 0x0005dd5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0005dd60 SH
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
        -- 0x0005dd64 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dd68 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dd6c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dd70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd5c] = 6

EsoDoom.AotBlocks[0x5dd64] = function(S)
        -- 0x0005dd64 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dd68 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dd6c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dd70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd64] = 4

EsoDoom.AotBlocks[0x5dd74] = function(S)
        -- 0x0005dd74 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dd78 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dd7c BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dd64 else S.pc = 0x5dd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd74] = 3

EsoDoom.AotBlocks[0x5dd78] = function(S)
        -- 0x0005dd78 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dd7c BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dd64 else S.pc = 0x5dd80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd78] = 2

EsoDoom.AotBlocks[0x5dd80] = function(S)
        -- 0x0005dd80 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x0005dd84 ADDI
        S.R13 = BitAnd((S.R14 + (67)), 0xFFFFFFFF)
        -- 0x0005dd88 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x0005dd8c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dd90 SH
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
        -- 0x0005dd94 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005dd98 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0005dd9c SW
        S.mem[(S.R14 + (20))] = S.R12
        -- 0x0005dda0 JAL
        S.pc = 0x5dd64
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd80] = 9

EsoDoom.AotBlocks[0x5dda4] = function(S)
        -- 0x0005dda4 LUI
        S.R13 = 0x1000
        -- 0x0005dda8 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005ddac ADDI
        S.R13 = BitAnd((S.R13 + (-2048)), 0xFFFFFFFF)
        -- 0x0005ddb0 JAL
        S.pc = 0x5dd5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dda4] = 4

EsoDoom.AotBlocks[0x5ddb4] = function(S)
        -- 0x0005ddb4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005ddb8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005ddbc ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ddc0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ddcc else S.pc = 0x5ddc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddb4] = 4

EsoDoom.AotBlocks[0x5ddc4] = function(S)
        -- 0x0005ddc4 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005ddc8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dea0 else S.pc = 0x5ddcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddc4] = 2

EsoDoom.AotBlocks[0x5ddcc] = function(S)
        -- 0x0005ddcc LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005ddd0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005ddd4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dde4 else S.pc = 0x5ddd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddcc] = 3

EsoDoom.AotBlocks[0x5ddd8] = function(S)
        -- 0x0005ddd8 LHU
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
        -- 0x0005dddc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dde0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de5c else S.pc = 0x5dde4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddd8] = 3

EsoDoom.AotBlocks[0x5dde4] = function(S)
        -- 0x0005dde4 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005dde8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005ddec ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005ddf0 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x0005ddf4 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5de08 else S.pc = 0x5ddf8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dde4] = 5

EsoDoom.AotBlocks[0x5ddf8] = function(S)
        -- 0x0005ddf8 LW
        S.R10 = S.mem[(S.R12 + (24))] or 0
        -- 0x0005ddfc BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5de44 else S.pc = 0x5de00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddf8] = 2

EsoDoom.AotBlocks[0x5de00] = function(S)
        -- 0x0005de00 ADDI
        S.R15 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005de04 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de44 else S.pc = 0x5de08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de00] = 2

EsoDoom.AotBlocks[0x5de08] = function(S)
        -- 0x0005de08 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005de0c ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005de10 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005de14 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0005de18 SB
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
        -- 0x0005de1c LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005de20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005de24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5de34 else S.pc = 0x5de28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de08] = 8

EsoDoom.AotBlocks[0x5de1c] = function(S)
        -- 0x0005de1c LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005de20 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005de24 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5de34 else S.pc = 0x5de28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de1c] = 3

EsoDoom.AotBlocks[0x5de28] = function(S)
        -- 0x0005de28 LHU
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
        -- 0x0005de2c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005de30 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de80 else S.pc = 0x5de34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de28] = 3

EsoDoom.AotBlocks[0x5de34] = function(S)
        -- 0x0005de34 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005de38 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de3c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005de40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de34] = 4

EsoDoom.AotBlocks[0x5de44] = function(S)
        -- 0x0005de44 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005de48 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005de4c JAL
        S.R1 = 0x5de50
        S.pc = 0x5e028
        return
end
EsoDoom.AotBlockInsnCounts[0x5de44] = 3

EsoDoom.AotBlocks[0x5de50] = function(S)
        -- 0x0005de50 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de54 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005de58 JAL
        S.pc = 0x5de1c
        return
end
EsoDoom.AotBlockInsnCounts[0x5de50] = 3

EsoDoom.AotBlocks[0x5de5c] = function(S)
        -- 0x0005de5c LW
        S.R10 = S.mem[(S.R12 + (88))] or 0
        -- 0x0005de60 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0005de64 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005de68 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005de6c JAL
        S.R1 = 0x5de70
        S.pc = 0x54784
        return
end
EsoDoom.AotBlockInsnCounts[0x5de5c] = 5

EsoDoom.AotBlocks[0x5de70] = function(S)
        -- 0x0005de70 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005de74 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005de78 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de7c JAL
        S.pc = 0x5dde4
        return
end
EsoDoom.AotBlockInsnCounts[0x5de70] = 4

EsoDoom.AotBlocks[0x5de80] = function(S)
        -- 0x0005de80 LW
        S.R10 = S.mem[(S.R12 + (88))] or 0
        -- 0x0005de84 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x0005de88 JAL
        S.R1 = 0x5de8c
        S.pc = 0x54788
        return
end
EsoDoom.AotBlockInsnCounts[0x5de80] = 3

EsoDoom.AotBlocks[0x5de8c] = function(S)
        -- 0x0005de8c LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005de90 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005de94 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de98 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005de9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de8c] = 5

EsoDoom.AotBlocks[0x5dea0] = function(S)
        -- 0x0005dea0 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005dea4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dea8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0005deac JAL
        S.R1 = 0x5deb0
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5dea0] = 4

EsoDoom.AotBlocks[0x5deb0] = function(S)
        -- 0x0005deb0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005deb4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005deb8 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005debc JAL
        S.pc = 0x5ddcc
        return
end
EsoDoom.AotBlockInsnCounts[0x5deb0] = 4

EsoDoom.AotBlocks[0x5dec0] = function(S)
        -- 0x0005dec0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dec4 ADDI
        S.R15 = BitAnd((S.R0 + (94)), 0xFFFFFFFF)
        -- 0x0005dec8 BEQ
        if S.R12 == S.R15 then S.pc = 0x5df30 else S.pc = 0x5decc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dec0] = 3

EsoDoom.AotBlocks[0x5decc] = function(S)
        -- 0x0005decc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005ded0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ded4 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ded8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dedc ADDI
        S.R13 = BitAnd((S.R10 + (256)), 0xFFFFFFFF)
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
        -- 0x0005dee4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dee8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5dee0 else S.pc = 0x5deec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5decc] = 8

EsoDoom.AotBlocks[0x5ded8] = function(S)
        -- 0x0005ded8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dedc ADDI
        S.R13 = BitAnd((S.R10 + (256)), 0xFFFFFFFF)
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
        -- 0x0005dee4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dee8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5dee0 else S.pc = 0x5deec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ded8] = 5

EsoDoom.AotBlocks[0x5dee0] = function(S)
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
        -- 0x0005dee4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dee8 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5dee0 else S.pc = 0x5deec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dee0] = 3

EsoDoom.AotBlocks[0x5deec] = function(S)
        -- 0x0005deec XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R16, 0x1), 0xFFFFFFFF)
        -- 0x0005def0 ADDI
        S.R17 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005def4 ADDI
        S.R6 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0005def8 BEQ
        if S.R12 == S.R0 then S.pc = 0x5df24 else S.pc = 0x5defc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5deec] = 4

EsoDoom.AotBlocks[0x5defc] = function(S)
        -- 0x0005defc ADD
        S.R15 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0005df00 SB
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
        -- 0x0005df04 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005df08 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005df0c BEQ
        if S.R15 == S.R17 then S.pc = 0x5df50 else S.pc = 0x5df10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5defc] = 5

EsoDoom.AotBlocks[0x5df04] = function(S)
        -- 0x0005df04 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005df08 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005df0c BEQ
        if S.R15 == S.R17 then S.pc = 0x5df50 else S.pc = 0x5df10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df04] = 3

EsoDoom.AotBlocks[0x5df10] = function(S)
        -- 0x0005df10 BEQ
        if S.R15 == S.R6 then S.pc = 0x5df44 else S.pc = 0x5df14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df10] = 1

EsoDoom.AotBlocks[0x5df14] = function(S)
        -- 0x0005df14 BEQ
        if S.R15 == S.R0 then S.pc = 0x5df28 else S.pc = 0x5df18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df14] = 1

EsoDoom.AotBlocks[0x5df18] = function(S)
        -- 0x0005df18 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005df1c ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005df20 JAL
        S.pc = 0x5defc
        return
end
EsoDoom.AotBlockInsnCounts[0x5df18] = 3

EsoDoom.AotBlocks[0x5df24] = function(S)
        -- 0x0005df24 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005df28 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df24] = 3

EsoDoom.AotBlocks[0x5df28] = function(S)
        -- 0x0005df28 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df2c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df28] = 2

EsoDoom.AotBlocks[0x5df30] = function(S)
        -- 0x0005df30 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005df34 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005df38 ADDI
        S.R16 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005df3c ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0005df40 JAL
        S.pc = 0x5ded8
        return
end
EsoDoom.AotBlockInsnCounts[0x5df30] = 5

EsoDoom.AotBlocks[0x5df44] = function(S)
        -- 0x0005df44 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005df48 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df44] = 3

EsoDoom.AotBlocks[0x5df50] = function(S)
        -- 0x0005df50 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005df54 ADDI
        S.R15 = BitAnd((S.R16 + (-93)), 0xFFFFFFFF)
        -- 0x0005df58 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dfa0 else S.pc = 0x5df5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df50] = 3

EsoDoom.AotBlocks[0x5df5c] = function(S)
        -- 0x0005df5c BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dfa0 else S.pc = 0x5df60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df5c] = 1

EsoDoom.AotBlocks[0x5df60] = function(S)
        -- 0x0005df60 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0005df64 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005df68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005df6c ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0005df70 SB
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
        -- 0x0005df74 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df68 else S.pc = 0x5df78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df60] = 6

EsoDoom.AotBlocks[0x5df68] = function(S)
        -- 0x0005df68 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005df6c ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0005df70 SB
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
        -- 0x0005df74 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df68 else S.pc = 0x5df78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df68] = 4

EsoDoom.AotBlocks[0x5df78] = function(S)
        -- 0x0005df78 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005df7c BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5df8c else S.pc = 0x5df80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df78] = 2

EsoDoom.AotBlocks[0x5df80] = function(S)
        -- 0x0005df80 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005df84 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005df88 JAL
        S.pc = 0x5df04
        return
end
EsoDoom.AotBlockInsnCounts[0x5df80] = 3

EsoDoom.AotBlocks[0x5df8c] = function(S)
        -- 0x0005df8c SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x0005df90 ADDI
        S.R15 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0005df94 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005df98 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005df9c JAL
        S.pc = 0x5df04
        return
end
EsoDoom.AotBlockInsnCounts[0x5df8c] = 5

EsoDoom.AotBlocks[0x5dfa0] = function(S)
        -- 0x0005dfa0 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005dfa4 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005dfa8 JAL
        S.pc = 0x5defc
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfa0] = 3

EsoDoom.AotBlocks[0x5dfac] = function(S)
        -- 0x0005dfac ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0005dfb0 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dfb4 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005dfb8 ADDI
        S.R29 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x0005dfbc LUI
        S.R6 = 0x80000000
        -- 0x0005dfc0 LUI
        S.R28 = 0xffff0000
        -- 0x0005dfc4 SW
        S.mem[(S.R2 + (136))] = S.R12
        -- 0x0005dfc8 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x0005dfcc ADDI
        S.R6 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0005dfd0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dfd4 ADDI
        S.R28 = BitAnd((S.R28 + (520)), 0xFFFFFFFF)
        -- 0x0005dfd8 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0005dfdc ADDI
        S.R13 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005dfe0 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005dfe4 SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x0005dfe8 SW
        S.mem[(S.R2 + (8))] = S.R30
        -- 0x0005dfec SW
        S.mem[(S.R2 + (24))] = S.R30
        -- 0x0005dff0 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x0005dff4 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x0005dff8 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x0005dffc SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x0005e000 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0005e004 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0005e008 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0005e00c SW
        S.mem[(S.R2 + (4))] = S.R29
        -- 0x0005e010 JAL
        S.R1 = 0x5e014
        S.pc = 0x589b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfac] = 26

EsoDoom.AotBlocks[0x5e014] = function(S)
        -- 0x0005e014 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e018 SB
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
        -- 0x0005e01c LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005e020 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0005e024 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e014] = 5

EsoDoom.AotBlocks[0x5e028] = function(S)
        -- 0x0005e028 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005e02c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005e030 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005e034 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005e038 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e03c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e040 BEQ
        if S.R10 == S.R0 then S.pc = 0x5e04c else S.pc = 0x5e044 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e028] = 7

EsoDoom.AotBlocks[0x5e044] = function(S)
        -- 0x0005e044 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005e048 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e16c else S.pc = 0x5e04c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e044] = 2

EsoDoom.AotBlocks[0x5e04c] = function(S)
        -- 0x0005e04c LW
        S.R14 = S.mem[(S.R12 + (24))] or 0
        -- 0x0005e050 LH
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
        -- 0x0005e054 SW
        S.mem[(S.R12 + (8))] = S.R14
        -- 0x0005e058 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005e05c BEQ
        if S.R14 == S.R0 then S.pc = 0x5e0e8 else S.pc = 0x5e060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e04c] = 5

EsoDoom.AotBlocks[0x5e060] = function(S)
        -- 0x0005e060 LW
        S.R14 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005e064 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e0e8 else S.pc = 0x5e068 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e060] = 2

EsoDoom.AotBlocks[0x5e068] = function(S)
        -- 0x0005e068 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005e06c LW
        S.R14 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005e070 LUI
        S.R11 = 0x2000
        -- 0x0005e074 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e114 else S.pc = 0x5e078 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e068] = 4

EsoDoom.AotBlocks[0x5e078] = function(S)
        -- 0x0005e078 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005e07c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5e140 else S.pc = 0x5e080 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e078] = 2

EsoDoom.AotBlocks[0x5e080] = function(S)
        -- 0x0005e080 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005e084 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005e088 LW
        S.R13 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005e08c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005e090 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e148 else S.pc = 0x5e094 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e080] = 5

EsoDoom.AotBlocks[0x5e094] = function(S)
        -- 0x0005e094 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005e098 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005e09c ADDI
        S.R11 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e0a0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005e0a4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e0a8 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x0005e0ac SB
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
        -- 0x0005e0b0 LW
        S.R14 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005e0b4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0005e0b8 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e130 else S.pc = 0x5e0bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e094] = 10

EsoDoom.AotBlocks[0x5e098] = function(S)
        -- 0x0005e098 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005e09c ADDI
        S.R11 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e0a0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005e0a4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e0a8 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x0005e0ac SB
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
        -- 0x0005e0b0 LW
        S.R14 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005e0b4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0005e0b8 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e130 else S.pc = 0x5e0bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e098] = 9

EsoDoom.AotBlocks[0x5e0bc] = function(S)
        -- 0x0005e0bc ADDI
        S.R15 = BitAnd((S.R8 + (-10)), 0xFFFFFFFF)
        -- 0x0005e0c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e0d0 else S.pc = 0x5e0c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0bc] = 2

EsoDoom.AotBlocks[0x5e0c4] = function(S)
        -- 0x0005e0c4 LHU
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
        -- 0x0005e0c8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005e0cc BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e130 else S.pc = 0x5e0d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0c4] = 3

EsoDoom.AotBlocks[0x5e0d0] = function(S)
        -- 0x0005e0d0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e0d4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e0d8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005e0dc LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e0e0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005e0e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0d0] = 6

EsoDoom.AotBlocks[0x5e0e8] = function(S)
        -- 0x0005e0e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e0ec ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e0f0 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e0f4 JAL
        S.R1 = 0x5e0f8
        S.pc = 0x53724
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0e8] = 4

EsoDoom.AotBlocks[0x5e0f8] = function(S)
        -- 0x0005e0f8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5e140 else S.pc = 0x5e0fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0f8] = 1

EsoDoom.AotBlocks[0x5e0fc] = function(S)
        -- 0x0005e0fc LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e100 LUI
        S.R11 = 0x2000
        -- 0x0005e104 LH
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
        -- 0x0005e108 LW
        S.R14 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005e10c SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005e110 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5e078 else S.pc = 0x5e114 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0fc] = 6

EsoDoom.AotBlocks[0x5e114] = function(S)
        -- 0x0005e114 LUI
        S.R13 = 0xffffe000
        -- 0x0005e118 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e11c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0005e120 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0005e124 SH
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
        -- 0x0005e128 SW
        S.mem[(S.R12 + (100))] = S.R14
        -- 0x0005e12c JAL
        S.pc = 0x5e078
        return
end
EsoDoom.AotBlockInsnCounts[0x5e114] = 7

EsoDoom.AotBlocks[0x5e130] = function(S)
        -- 0x0005e130 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e134 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e138 JAL
        S.R1 = 0x5e13c
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x5e130] = 3

EsoDoom.AotBlocks[0x5e13c] = function(S)
        -- 0x0005e13c BEQ
        if S.R10 == S.R0 then S.pc = 0x5e0d0 else S.pc = 0x5e140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e13c] = 1

EsoDoom.AotBlocks[0x5e140] = function(S)
        -- 0x0005e140 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e144 JAL
        S.pc = 0x5e0d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e140] = 2

EsoDoom.AotBlocks[0x5e148] = function(S)
        -- 0x0005e148 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e14c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e150 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e154 JAL
        S.R1 = 0x5e158
        S.pc = 0x51d90
        return
end
EsoDoom.AotBlockInsnCounts[0x5e148] = 4

EsoDoom.AotBlocks[0x5e158] = function(S)
        -- 0x0005e158 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5e140 else S.pc = 0x5e15c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e158] = 1

EsoDoom.AotBlocks[0x5e15c] = function(S)
        -- 0x0005e15c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e160 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e164 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005e168 JAL
        S.pc = 0x5e098
        return
end
EsoDoom.AotBlockInsnCounts[0x5e15c] = 4

EsoDoom.AotBlocks[0x5e16c] = function(S)
        -- 0x0005e16c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e170 JAL
        S.R1 = 0x5e174
        S.pc = 0x522a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e16c] = 2

EsoDoom.AotBlocks[0x5e174] = function(S)
        -- 0x0005e174 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e178 JAL
        S.pc = 0x5e04c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e174] = 2

EsoDoom.AotBlocks[0x5e17c] = function(S)
        -- 0x0005e17c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0005e180 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0005e184 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e188 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1f8 else S.pc = 0x5e18c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e17c] = 4

EsoDoom.AotBlocks[0x5e18c] = function(S)
        -- 0x0005e18c SLTIU
        S.R15 = (S.R12 < 0x4) and 1 or 0
        -- 0x0005e190 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1f8 else S.pc = 0x5e194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e18c] = 2

EsoDoom.AotBlocks[0x5e194] = function(S)
        -- 0x0005e194 LUI
        S.R17 = 0xfeff0000
        -- 0x0005e198 LUI
        S.R16 = 0x80808000
        -- 0x0005e19c ADDI
        S.R17 = BitAnd((S.R17 + (-257)), 0xFFFFFFFF)
        -- 0x0005e1a0 ADDI
        S.R16 = BitAnd((S.R16 + (128)), 0xFFFFFFFF)
        -- 0x0005e1a4 ADDI
        S.R6 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005e1a8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005e1ac ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005e1b0 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005e1b4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0005e1b8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x0005e1bc BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1f8 else S.pc = 0x5e1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e194] = 11

EsoDoom.AotBlocks[0x5e1a8] = function(S)
        -- 0x0005e1a8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005e1ac ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005e1b0 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005e1b4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0005e1b8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x0005e1bc BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e1f8 else S.pc = 0x5e1c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1a8] = 6

EsoDoom.AotBlocks[0x5e1c0] = function(S)
        -- 0x0005e1c0 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0005e1c4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005e1c8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005e1cc ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005e1d0 BLTU
        if S.R6 < S.R12 then S.pc = 0x5e1a8 else S.pc = 0x5e1d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1c0] = 5

EsoDoom.AotBlocks[0x5e1d4] = function(S)
        -- 0x0005e1d4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e1d8 ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e1dc BEQ
        if S.R12 == S.R0 then S.pc = 0x5e204 else S.pc = 0x5e1e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1d4] = 3

EsoDoom.AotBlocks[0x5e1e0] = function(S)
        -- 0x0005e1e0 LBU
        do local a = S.R11 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e1e4 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005e1e8 SB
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
        -- 0x0005e1ec BEQ
        if S.R15 == S.R0 then S.pc = 0x5e20c else S.pc = 0x5e1f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1e0] = 4

EsoDoom.AotBlocks[0x5e1f0] = function(S)
        -- 0x0005e1f0 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e1f4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e1f8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e1fc ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e200 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5e1e0 else S.pc = 0x5e204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1f0] = 5

EsoDoom.AotBlocks[0x5e1f8] = function(S)
        -- 0x0005e1f8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e1fc ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e200 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5e1e0 else S.pc = 0x5e204 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1f8] = 3

EsoDoom.AotBlocks[0x5e204] = function(S)
        -- 0x0005e204 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e204] = 2

EsoDoom.AotBlocks[0x5e208] = function(S)
        -- 0x0005e208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e208] = 1

EsoDoom.AotBlocks[0x5e20c] = function(S)
        -- 0x0005e20c ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0005e210 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e214 BEQ
        if S.R13 == S.R0 then S.pc = 0x5e228 else S.pc = 0x5e218 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e20c] = 3

EsoDoom.AotBlocks[0x5e218] = function(S)
        -- 0x0005e218 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005e21c SB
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
        -- 0x0005e220 BNE
        if S.R15 ~= S.R12 then S.pc = 0x5e218 else S.pc = 0x5e224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e218] = 3

EsoDoom.AotBlocks[0x5e224] = function(S)
        -- 0x0005e224 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0005e228 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e208 else S.pc = 0x5e22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e224] = 2

EsoDoom.AotBlocks[0x5e228] = function(S)
        -- 0x0005e228 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e208 else S.pc = 0x5e22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e228] = 1

EsoDoom.AotBlocks[0x5e22c] = function(S)
        -- 0x0005e22c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e230 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e22c] = 2

EsoDoom.AotBlocks[0x5e234] = function(S)
        -- 0x0005e234 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e238 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e23c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e240 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e244 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e248 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e24c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e250 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e254 JAL
        S.R1 = 0x5e258
        S.pc = 0x63674
        return
end
EsoDoom.AotBlockInsnCounts[0x5e234] = 9

EsoDoom.AotBlocks[0x5e258] = function(S)
        -- 0x0005e258 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e25c BEQ
        if S.R10 == S.R15 then S.pc = 0x5e270 else S.pc = 0x5e260 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e258] = 2

EsoDoom.AotBlocks[0x5e260] = function(S)
        -- 0x0005e260 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e264 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e268 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e26c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e260] = 4

EsoDoom.AotBlocks[0x5e270] = function(S)
        -- 0x0005e270 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e274 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e260 else S.pc = 0x5e278 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e270] = 2

EsoDoom.AotBlocks[0x5e278] = function(S)
        -- 0x0005e278 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e27c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e280 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e284 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e288 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e278] = 5

EsoDoom.AotBlocks[0x5e28c] = function(S)
        -- 0x0005e28c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e290 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e294 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e298 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e29c SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e2a0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e2a4 JAL
        S.R1 = 0x5e2a8
        S.pc = 0x636ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e28c] = 7

EsoDoom.AotBlocks[0x5e2a8] = function(S)
        -- 0x0005e2a8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e2ac BEQ
        if S.R10 == S.R15 then S.pc = 0x5e2c0 else S.pc = 0x5e2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2a8] = 2

EsoDoom.AotBlocks[0x5e2b0] = function(S)
        -- 0x0005e2b0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e2b4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e2b8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e2bc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2b0] = 4

EsoDoom.AotBlocks[0x5e2c0] = function(S)
        -- 0x0005e2c0 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e2c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e2b0 else S.pc = 0x5e2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2c0] = 2

EsoDoom.AotBlocks[0x5e2c8] = function(S)
        -- 0x0005e2c8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e2cc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e2d0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e2d4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e2d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2c8] = 5

EsoDoom.AotBlocks[0x5e2dc] = function(S)
        -- 0x0005e2dc ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e2e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e2e4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e2e8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e2ec ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e2f0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e2f4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e2f8 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e2fc JAL
        S.R1 = 0x5e300
        S.pc = 0x63750
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2dc] = 9

EsoDoom.AotBlocks[0x5e300] = function(S)
        -- 0x0005e300 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e304 BEQ
        if S.R10 == S.R15 then S.pc = 0x5e318 else S.pc = 0x5e308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e300] = 2

EsoDoom.AotBlocks[0x5e308] = function(S)
        -- 0x0005e308 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e30c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e310 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e308] = 4

EsoDoom.AotBlocks[0x5e318] = function(S)
        -- 0x0005e318 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e31c BEQ
        if S.R15 == S.R0 then S.pc = 0x5e308 else S.pc = 0x5e320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e318] = 2

EsoDoom.AotBlocks[0x5e320] = function(S)
        -- 0x0005e320 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e324 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e328 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e32c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e330 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e320] = 5

EsoDoom.AotBlocks[0x5e334] = function(S)
        -- 0x0005e334 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005e338 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e33c ADDI
        S.R16 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e340 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e344 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e348 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e34c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0005e350 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e354 AUIPC
        S.R15 = 0x6a354
        -- 0x0005e358 ADDI
        S.R15 = BitAnd((S.R15 + (2004)), 0xFFFFFFFF)
        -- 0x0005e35c BEQ
        if S.R16 == S.R0 then S.pc = 0x5e374 else S.pc = 0x5e360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e334] = 11

EsoDoom.AotBlocks[0x5e360] = function(S)
        -- 0x0005e360 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005e364 AUIPC
        S.R11 = 0x6a364
        -- 0x0005e368 ADDI
        S.R11 = BitAnd((S.R11 + (2004)), 0xFFFFFFFF)
        -- 0x0005e36c JAL
        S.R1 = 0x5e370
        S.pc = 0x5f2f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e360] = 4

EsoDoom.AotBlocks[0x5e370] = function(S)
        -- 0x0005e370 JAL
        S.R1 = 0x5e374
        S.pc = 0x61200
        return
end
EsoDoom.AotBlockInsnCounts[0x5e370] = 1

EsoDoom.AotBlocks[0x5e374] = function(S)
        -- 0x0005e374 AUIPC
        S.R15 = 0x65374
        -- 0x0005e378 ADDI
        S.R15 = BitAnd((S.R15 + (1960)), 0xFFFFFFFF)
        -- 0x0005e37c ADDI
        S.R16 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e380 JAL
        S.pc = 0x5e360
        return
end
EsoDoom.AotBlockInsnCounts[0x5e374] = 4

EsoDoom.AotBlocks[0x5e384] = function(S)
        -- 0x0005e384 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005e388 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005e38c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005e390 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0005e394 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0005e398 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005e39c ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e3a0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0005e3a4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0005e3a8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0005e3ac SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0005e3b0 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0005e3b4 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005e3b8 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0005e3bc SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005e3c0 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e3c4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e3c8 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e3cc ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e3d0 AUIPC
        S.R13 = 0x47c3d0
        -- 0x0005e3d4 ADDI
        S.R13 = BitAnd((S.R13 + (681)), 0xFFFFFFFF)
        -- 0x0005e3d8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e3dc LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3e0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e3e4 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e3e8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e3f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e3d8 else S.pc = 0x5e3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e384] = 28

EsoDoom.AotBlocks[0x5e3d8] = function(S)
        -- 0x0005e3d8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e3dc LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3e0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e3e4 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e3e8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e3f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e3d8 else S.pc = 0x5e3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3d8] = 7

EsoDoom.AotBlocks[0x5e3f4] = function(S)
        -- 0x0005e3f4 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005e3f8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e570 else S.pc = 0x5e3fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3f4] = 2

EsoDoom.AotBlocks[0x5e3fc] = function(S)
        -- 0x0005e3fc ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005e400 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e404 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e530 else S.pc = 0x5e408 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3fc] = 3

EsoDoom.AotBlocks[0x5e408] = function(S)
        -- 0x0005e408 ANDI
        S.R14 = EsoDoom.BitAnd(S.R22, 0xffffffef)
        -- 0x0005e40c BEQ
        if S.R14 == S.R0 then S.pc = 0x5e504 else S.pc = 0x5e410 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e408] = 2

EsoDoom.AotBlocks[0x5e410] = function(S)
        -- 0x0005e410 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e414 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e418 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e41c JAL
        S.R1 = 0x5e420
        S.pc = 0x63468
        return
end
EsoDoom.AotBlockInsnCounts[0x5e410] = 4

EsoDoom.AotBlocks[0x5e420] = function(S)
        -- 0x0005e420 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e424 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e428 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e42c JAL
        S.R1 = 0x5e430
        S.pc = 0x634b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e420] = 4

EsoDoom.AotBlocks[0x5e430] = function(S)
        -- 0x0005e430 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e434 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e438 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e43c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e440 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e444 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e448 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e44c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e450 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e46c else S.pc = 0x5e454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e430] = 9

EsoDoom.AotBlocks[0x5e43c] = function(S)
        -- 0x0005e43c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e440 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e444 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e448 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e44c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e450 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e46c else S.pc = 0x5e454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e43c] = 6

EsoDoom.AotBlocks[0x5e44c] = function(S)
        -- 0x0005e44c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e450 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e46c else S.pc = 0x5e454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e44c] = 2

EsoDoom.AotBlocks[0x5e454] = function(S)
        -- 0x0005e454 ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005e458 ADDI
        S.R9 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005e45c BGEU
        if S.R25 >= S.R13 then S.pc = 0x5e46c else S.pc = 0x5e460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e454] = 3

EsoDoom.AotBlocks[0x5e460] = function(S)
        -- 0x0005e460 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005e464 BLTU
        if S.R25 < S.R13 then S.pc = 0x5e4b0 else S.pc = 0x5e468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e460] = 2

EsoDoom.AotBlocks[0x5e468] = function(S)
        -- 0x0005e468 ADDI
        S.R9 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005e46c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e4b0 else S.pc = 0x5e470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e468] = 2

EsoDoom.AotBlocks[0x5e46c] = function(S)
        -- 0x0005e46c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e4b0 else S.pc = 0x5e470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e46c] = 1

EsoDoom.AotBlocks[0x5e470] = function(S)
        -- 0x0005e470 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e474 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e494 else S.pc = 0x5e478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e470] = 2

EsoDoom.AotBlocks[0x5e478] = function(S)
        -- 0x0005e478 BLTU
        if S.R23 < S.R10 then S.pc = 0x5e494 else S.pc = 0x5e47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e478] = 1

EsoDoom.AotBlocks[0x5e47c] = function(S)
        -- 0x0005e47c BNE
        if S.R10 ~= S.R23 then S.pc = 0x5e49c else S.pc = 0x5e480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e47c] = 1

EsoDoom.AotBlocks[0x5e480] = function(S)
        -- 0x0005e480 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e484 BGE
        do local a = S.R18; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e49c else S.pc = 0x5e488 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e480] = 2

EsoDoom.AotBlocks[0x5e488] = function(S)
        -- 0x0005e488 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e48c LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e490 JAL
        S.pc = 0x5e44c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e488] = 3

EsoDoom.AotBlocks[0x5e494] = function(S)
        -- 0x0005e494 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e498 JAL
        S.pc = 0x5e488
        return
end
EsoDoom.AotBlockInsnCounts[0x5e494] = 2

EsoDoom.AotBlocks[0x5e49c] = function(S)
        -- 0x0005e49c ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005e4a0 JAL
        S.R1 = 0x5e4a4
        S.pc = 0x633ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5e49c] = 2

EsoDoom.AotBlocks[0x5e4a4] = function(S)
        -- 0x0005e4a4 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0005e4a8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e4ac JAL
        S.pc = 0x5e488
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4a4] = 3

EsoDoom.AotBlocks[0x5e4b0] = function(S)
        -- 0x0005e4b0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e4b4 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e53c else S.pc = 0x5e4b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4b0] = 2

EsoDoom.AotBlocks[0x5e4b8] = function(S)
        -- 0x0005e4b8 BNE
        if S.R26 ~= S.R0 then S.pc = 0x5e528 else S.pc = 0x5e4bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4b8] = 1

EsoDoom.AotBlocks[0x5e4bc] = function(S)
        -- 0x0005e4bc BEQ
        if S.R20 == S.R0 then S.pc = 0x5e4c8 else S.pc = 0x5e4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4bc] = 1

EsoDoom.AotBlocks[0x5e4c0] = function(S)
        -- 0x0005e4c0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e54c else S.pc = 0x5e4c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4c0] = 1

EsoDoom.AotBlocks[0x5e4c4] = function(S)
        -- 0x0005e4c4 SW
        S.mem[(S.R20 + (0))] = S.R19
        -- 0x0005e4c8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e4cc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e4d0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e4d4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e4d8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e4dc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e4e0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e4e4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e4e8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e4ec LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005e4f0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005e4f4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005e4f8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e4fc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005e500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4c4] = 16

EsoDoom.AotBlocks[0x5e4c8] = function(S)
        -- 0x0005e4c8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e4cc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e4d0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e4d4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e4d8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e4dc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e4e0 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e4e4 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e4e8 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e4ec LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005e4f0 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005e4f4 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005e4f8 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e4fc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005e500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4c8] = 15

EsoDoom.AotBlocks[0x5e504] = function(S)
        -- 0x0005e504 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e508 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e580 else S.pc = 0x5e50c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e504] = 2

EsoDoom.AotBlocks[0x5e50c] = function(S)
        -- 0x0005e50c BNE
        if S.R22 ~= S.R0 then S.pc = 0x5e558 else S.pc = 0x5e510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e50c] = 1

EsoDoom.AotBlocks[0x5e510] = function(S)
        -- 0x0005e510 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e514 LUI
        S.R23 = 0x1999a000
        -- 0x0005e518 ADDI
        S.R23 = BitAnd((S.R23 + (-1639)), 0xFFFFFFFF)
        -- 0x0005e51c ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e520 ADDI
        S.R18 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005e524 JAL
        S.pc = 0x5e43c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e510] = 6

EsoDoom.AotBlocks[0x5e528] = function(S)
        -- 0x0005e528 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005e52c JAL
        S.pc = 0x5e4bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e528] = 2

EsoDoom.AotBlocks[0x5e530] = function(S)
        -- 0x0005e530 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e534 ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e538 JAL
        S.pc = 0x5e408
        return
end
EsoDoom.AotBlockInsnCounts[0x5e530] = 3

EsoDoom.AotBlocks[0x5e53c] = function(S)
        -- 0x0005e53c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005e540 SW
        S.mem[(S.R27 + (0))] = S.R15
        -- 0x0005e544 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e548 BEQ
        if S.R20 == S.R0 then S.pc = 0x5e4c8 else S.pc = 0x5e54c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e53c] = 4

EsoDoom.AotBlocks[0x5e54c] = function(S)
        -- 0x0005e54c ADDI
        S.R19 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0005e550 JAL
        S.pc = 0x5e4c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e54c] = 2

EsoDoom.AotBlocks[0x5e554] = function(S)
        -- 0x0005e554 BEQ
        if S.R22 == S.R0 then S.pc = 0x5e5b0 else S.pc = 0x5e558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e554] = 1

EsoDoom.AotBlocks[0x5e558] = function(S)
        -- 0x0005e558 LUI
        S.R23 = 0x10000000
        -- 0x0005e55c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e560 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e564 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e568 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e56c JAL
        S.pc = 0x5e43c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e558] = 6

EsoDoom.AotBlocks[0x5e570] = function(S)
        -- 0x0005e570 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e574 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e578 ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e57c JAL
        S.pc = 0x5e408
        return
end
EsoDoom.AotBlockInsnCounts[0x5e570] = 4

EsoDoom.AotBlocks[0x5e580] = function(S)
        -- 0x0005e580 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e584 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e588 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e58c BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e554 else S.pc = 0x5e590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e580] = 4

EsoDoom.AotBlocks[0x5e590] = function(S)
        -- 0x0005e590 LUI
        S.R23 = 0x10000000
        -- 0x0005e594 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e598 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e59c ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5a0 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e5a4 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e5a8 ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0005e5ac JAL
        S.pc = 0x5e43c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e590] = 8

EsoDoom.AotBlocks[0x5e5b0] = function(S)
        -- 0x0005e5b0 LUI
        S.R23 = 0x20000000
        -- 0x0005e5b4 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e5b8 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5bc ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e5c0 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e5c4 JAL
        S.pc = 0x5e43c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5b0] = 6

EsoDoom.AotBlocks[0x5e5c8] = function(S)
        -- 0x0005e5c8 JAL
        S.pc = 0x5e384
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5c8] = 1

EsoDoom.AotBlocks[0x5e5cc] = function(S)
        -- 0x0005e5cc ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0005e5d0 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0005e5d4 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0005e5d8 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0005e5dc SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0005e5e0 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0005e5e4 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e5e8 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0005e5ec SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0005e5f0 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0005e5f4 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0005e5f8 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0005e5fc SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0005e600 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005e604 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0005e608 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e60c SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0005e610 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e614 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e618 AUIPC
        S.R13 = 0x47c618
        -- 0x0005e61c ADDI
        S.R13 = BitAnd((S.R13 + (97)), 0xFFFFFFFF)
        -- 0x0005e620 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e624 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e628 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e62c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e630 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e634 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e638 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e620 else S.pc = 0x5e63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5cc] = 28

EsoDoom.AotBlocks[0x5e620] = function(S)
        -- 0x0005e620 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e624 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e628 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e62c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e630 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e634 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e638 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e620 else S.pc = 0x5e63c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e620] = 7

EsoDoom.AotBlocks[0x5e63c] = function(S)
        -- 0x0005e63c ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005e640 ANDI
        S.R9 = EsoDoom.BitAnd(S.R24, 0xffffffef)
        -- 0x0005e644 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e834 else S.pc = 0x5e648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e63c] = 3

EsoDoom.AotBlocks[0x5e648] = function(S)
        -- 0x0005e648 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005e64c BEQ
        if S.R15 == S.R14 then S.pc = 0x5e69c else S.pc = 0x5e650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e648] = 2

EsoDoom.AotBlocks[0x5e650] = function(S)
        -- 0x0005e650 BNE
        if S.R9 ~= S.R0 then S.pc = 0x5e6a8 else S.pc = 0x5e654 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e650] = 1

EsoDoom.AotBlocks[0x5e654] = function(S)
        -- 0x0005e654 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e658 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e91c else S.pc = 0x5e65c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e654] = 2

EsoDoom.AotBlocks[0x5e65c] = function(S)
        -- 0x0005e65c BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e988 else S.pc = 0x5e660 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e65c] = 1

EsoDoom.AotBlocks[0x5e660] = function(S)
        -- 0x0005e660 AUIPC
        S.R14 = 0x491660
        -- 0x0005e664 ADDI
        S.R14 = BitAnd((S.R14 + (-280)), 0xFFFFFFFF)
        -- 0x0005e668 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e66c LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e670 ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e674 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e678 ADDI
        S.R9 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e67c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e680 LUI
        S.R14 = 0x80000000
        -- 0x0005e684 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e688 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e68c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e690 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e694 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005e698 JAL
        S.pc = 0x5e70c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e660] = 15

EsoDoom.AotBlocks[0x5e680] = function(S)
        -- 0x0005e680 LUI
        S.R14 = 0x80000000
        -- 0x0005e684 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e688 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e68c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e690 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e694 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005e698 JAL
        S.pc = 0x5e70c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e680] = 7

EsoDoom.AotBlocks[0x5e69c] = function(S)
        -- 0x0005e69c LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e6a0 ADDI
        S.R22 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e6a4 BEQ
        if S.R9 == S.R0 then S.pc = 0x5e8ec else S.pc = 0x5e6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e69c] = 3

EsoDoom.AotBlocks[0x5e6a8] = function(S)
        -- 0x0005e6a8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005e6ac LUI
        S.R11 = 0x80000000
        -- 0x0005e6b0 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e6b4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e6b8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6bc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6c0 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e6c4 JAL
        S.R1 = 0x5e6c8
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6a8] = 8

EsoDoom.AotBlocks[0x5e6c8] = function(S)
        -- 0x0005e6c8 LUI
        S.R11 = 0x80000000
        -- 0x0005e6cc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e6d0 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e6d4 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e6d8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6dc ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6e0 JAL
        S.R1 = 0x5e6e4
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6c8] = 7

EsoDoom.AotBlocks[0x5e6e4] = function(S)
        -- 0x0005e6e4 LUI
        S.R14 = 0x80000000
        -- 0x0005e6e8 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6ec SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0005e6f0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6f4 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005e6f8 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e6fc ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e700 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e704 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e708 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e70c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e710 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e714 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e718 ADDI
        S.R25 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e71c ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e720 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e724 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e740 else S.pc = 0x5e728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6e4] = 17

EsoDoom.AotBlocks[0x5e70c] = function(S)
        -- 0x0005e70c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e710 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e714 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e718 ADDI
        S.R25 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e71c ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e720 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e724 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e740 else S.pc = 0x5e728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e70c] = 7

EsoDoom.AotBlocks[0x5e720] = function(S)
        -- 0x0005e720 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e724 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e740 else S.pc = 0x5e728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e720] = 2

EsoDoom.AotBlocks[0x5e728] = function(S)
        -- 0x0005e728 ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005e72c ADDI
        S.R8 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005e730 BGEU
        if S.R27 >= S.R13 then S.pc = 0x5e740 else S.pc = 0x5e734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e728] = 3

EsoDoom.AotBlocks[0x5e734] = function(S)
        -- 0x0005e734 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005e738 BLTU
        if S.R27 < S.R13 then S.pc = 0x5e7ac else S.pc = 0x5e73c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e734] = 2

EsoDoom.AotBlocks[0x5e73c] = function(S)
        -- 0x0005e73c ADDI
        S.R8 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005e740 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e7ac else S.pc = 0x5e744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e73c] = 2

EsoDoom.AotBlocks[0x5e740] = function(S)
        -- 0x0005e740 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e7ac else S.pc = 0x5e744 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e740] = 1

EsoDoom.AotBlocks[0x5e744] = function(S)
        -- 0x0005e744 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e748 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e77c else S.pc = 0x5e74c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e744] = 2

EsoDoom.AotBlocks[0x5e74c] = function(S)
        -- 0x0005e74c BLTU
        if S.R23 < S.R11 then S.pc = 0x5e77c else S.pc = 0x5e750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e74c] = 1

EsoDoom.AotBlocks[0x5e750] = function(S)
        -- 0x0005e750 BEQ
        if S.R11 == S.R23 then S.pc = 0x5e778 else S.pc = 0x5e754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e750] = 1

EsoDoom.AotBlocks[0x5e754] = function(S)
        -- 0x0005e754 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R26), 0xFFFFFFFF)
        -- 0x0005e758 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R11, S.R23), 0xFFFFFFFF)
        -- 0x0005e75c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0005e760 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e784 else S.pc = 0x5e764 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e754] = 4

EsoDoom.AotBlocks[0x5e764] = function(S)
        -- 0x0005e764 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e768 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e784 else S.pc = 0x5e76c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e764] = 2

EsoDoom.AotBlocks[0x5e76c] = function(S)
        -- 0x0005e76c ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e770 LBU
        do local a = S.R22 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e774 JAL
        S.pc = 0x5e720
        return
end
EsoDoom.AotBlockInsnCounts[0x5e76c] = 3

EsoDoom.AotBlocks[0x5e778] = function(S)
        -- 0x0005e778 BGEU
        if S.R26 >= S.R10 then S.pc = 0x5e754 else S.pc = 0x5e77c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e778] = 1

EsoDoom.AotBlocks[0x5e77c] = function(S)
        -- 0x0005e77c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e780 JAL
        S.pc = 0x5e76c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e77c] = 2

EsoDoom.AotBlocks[0x5e784] = function(S)
        -- 0x0005e784 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e788 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e78c JAL
        S.R1 = 0x5e790
        S.pc = 0x633d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e784] = 3

EsoDoom.AotBlocks[0x5e790] = function(S)
        -- 0x0005e790 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0005e794 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005e798 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005e79c SLTU
        S.R8 = (S.R10 < S.R8) and 1 or 0
        -- 0x0005e7a0 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0005e7a4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e7a8 JAL
        S.pc = 0x5e76c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e790] = 7

EsoDoom.AotBlocks[0x5e7ac] = function(S)
        -- 0x0005e7ac ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e7b0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e814 else S.pc = 0x5e7b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7ac] = 2

EsoDoom.AotBlocks[0x5e7b4] = function(S)
        -- 0x0005e7b4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e7b8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e7cc else S.pc = 0x5e7bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7b4] = 2

EsoDoom.AotBlocks[0x5e7bc] = function(S)
        -- 0x0005e7bc SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x0005e7c0 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005e7c4 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005e7c8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005e7cc BEQ
        if S.R21 == S.R0 then S.pc = 0x5e7d8 else S.pc = 0x5e7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7bc] = 5

EsoDoom.AotBlocks[0x5e7cc] = function(S)
        -- 0x0005e7cc BEQ
        if S.R21 == S.R0 then S.pc = 0x5e7d8 else S.pc = 0x5e7d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7cc] = 1

EsoDoom.AotBlocks[0x5e7d0] = function(S)
        -- 0x0005e7d0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e8e0 else S.pc = 0x5e7d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7d0] = 1

EsoDoom.AotBlocks[0x5e7d4] = function(S)
        -- 0x0005e7d4 SW
        S.mem[(S.R21 + (0))] = S.R19
        -- 0x0005e7d8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005e7dc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005e7e0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005e7e4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005e7e8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e7ec LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e7f0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e7f4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e7f8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e7fc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e800 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e804 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e808 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e80c ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005e810 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7d4] = 16

EsoDoom.AotBlocks[0x5e7d8] = function(S)
        -- 0x0005e7d8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005e7dc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005e7e0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005e7e4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005e7e8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e7ec LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e7f0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e7f4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e7f8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e7fc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e800 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e804 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e808 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e80c ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005e810 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7d8] = 15

EsoDoom.AotBlocks[0x5e814] = function(S)
        -- 0x0005e814 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005e818 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005e81c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0005e820 BEQ
        if S.R21 == S.R0 then S.pc = 0x5e9bc else S.pc = 0x5e824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e814] = 4

EsoDoom.AotBlocks[0x5e824] = function(S)
        -- 0x0005e824 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005e828 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e82c ADDI
        S.R19 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005e830 JAL
        S.pc = 0x5e7d4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e824] = 4

EsoDoom.AotBlocks[0x5e834] = function(S)
        -- 0x0005e834 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e838 ADDI
        S.R22 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e83c BNE
        if S.R9 ~= S.R0 then S.pc = 0x5e884 else S.pc = 0x5e840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e834] = 3

EsoDoom.AotBlocks[0x5e840] = function(S)
        -- 0x0005e840 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e844 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e9c8 else S.pc = 0x5e848 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e840] = 2

EsoDoom.AotBlocks[0x5e848] = function(S)
        -- 0x0005e848 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e9f8 else S.pc = 0x5e84c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e848] = 1

EsoDoom.AotBlocks[0x5e84c] = function(S)
        -- 0x0005e84c AUIPC
        S.R14 = 0x49184c
        -- 0x0005e850 ADDI
        S.R14 = BitAnd((S.R14 + (-772)), 0xFFFFFFFF)
        -- 0x0005e854 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e858 LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e85c ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e860 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e864 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e868 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e86c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005e870 LUI
        S.R14 = 0x80000000
        -- 0x0005e874 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e878 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e87c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e880 JAL
        S.pc = 0x5e70c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e84c] = 14

EsoDoom.AotBlocks[0x5e868] = function(S)
        -- 0x0005e868 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e86c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005e870 LUI
        S.R14 = 0x80000000
        -- 0x0005e874 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e878 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e87c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e880 JAL
        S.pc = 0x5e70c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e868] = 7

EsoDoom.AotBlocks[0x5e884] = function(S)
        -- 0x0005e884 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005e888 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e88c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e890 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e894 LUI
        S.R11 = 0x80000000
        -- 0x0005e898 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e89c JAL
        S.R1 = 0x5e8a0
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5e884] = 7

EsoDoom.AotBlocks[0x5e8a0] = function(S)
        -- 0x0005e8a0 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e8a4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e8a8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e8ac ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b4 LUI
        S.R11 = 0x80000000
        -- 0x0005e8b8 JAL
        S.R1 = 0x5e8bc
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8a0] = 7

EsoDoom.AotBlocks[0x5e8b0] = function(S)
        -- 0x0005e8b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b4 LUI
        S.R11 = 0x80000000
        -- 0x0005e8b8 JAL
        S.R1 = 0x5e8bc
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8b0] = 3

EsoDoom.AotBlocks[0x5e8bc] = function(S)
        -- 0x0005e8bc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e8c0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e8c4 LUI
        S.R15 = 0x80000000
        -- 0x0005e8c8 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0005e8cc ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e8d0 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e8d4 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e8d8 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e8dc JAL
        S.pc = 0x5e70c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8bc] = 9

EsoDoom.AotBlocks[0x5e8e0] = function(S)
        -- 0x0005e8e0 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005e8e4 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x0005e8e8 JAL
        S.pc = 0x5e824
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8e0] = 3

EsoDoom.AotBlocks[0x5e8ec] = function(S)
        -- 0x0005e8ec ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e8f0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ea34 else S.pc = 0x5e8f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8ec] = 2

EsoDoom.AotBlocks[0x5e8f4] = function(S)
        -- 0x0005e8f4 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e988 else S.pc = 0x5e8f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8f4] = 1

EsoDoom.AotBlocks[0x5e8f8] = function(S)
        -- 0x0005e8f8 AUIPC
        S.R14 = 0x4918f8
        -- 0x0005e8fc ADDI
        S.R14 = BitAnd((S.R14 + (-944)), 0xFFFFFFFF)
        -- 0x0005e900 ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e904 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e908 LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e90c ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e910 ADDI
        S.R9 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e914 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e918 JAL
        S.pc = 0x5e680
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8f8] = 9

EsoDoom.AotBlocks[0x5e91c] = function(S)
        -- 0x0005e91c LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e920 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e924 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e928 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e9a8 else S.pc = 0x5e92c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e91c] = 4

EsoDoom.AotBlocks[0x5e92c] = function(S)
        -- 0x0005e92c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e930 LBU
        do local a = S.R22 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e934 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e938 ADDI
        S.R22 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x0005e93c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e940 LUI
        S.R11 = 0x80000000
        -- 0x0005e944 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e948 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e94c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e950 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e954 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e958 JAL
        S.R1 = 0x5e95c
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5e92c] = 12

EsoDoom.AotBlocks[0x5e940] = function(S)
        -- 0x0005e940 LUI
        S.R11 = 0x80000000
        -- 0x0005e944 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e948 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e94c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e950 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e954 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e958 JAL
        S.R1 = 0x5e95c
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5e940] = 7

EsoDoom.AotBlocks[0x5e95c] = function(S)
        -- 0x0005e95c LUI
        S.R11 = 0x80000000
        -- 0x0005e960 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e964 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e968 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e96c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e970 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e974 JAL
        S.R1 = 0x5e978
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x5e95c] = 7

EsoDoom.AotBlocks[0x5e978] = function(S)
        -- 0x0005e978 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e97c ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e980 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e984 JAL
        S.pc = 0x5e680
        return
end
EsoDoom.AotBlockInsnCounts[0x5e978] = 4

EsoDoom.AotBlocks[0x5e988] = function(S)
        -- 0x0005e988 LUI
        S.R23 = 0x8000000
        -- 0x0005e98c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e990 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e994 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e998 ADDI
        S.R26 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e99c ADDI
        S.R9 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e9a0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9a4 JAL
        S.pc = 0x5e680
        return
end
EsoDoom.AotBlockInsnCounts[0x5e988] = 8

EsoDoom.AotBlocks[0x5e9a8] = function(S)
        -- 0x0005e9a8 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5ea24 else S.pc = 0x5e9ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9a8] = 1

EsoDoom.AotBlocks[0x5e9ac] = function(S)
        -- 0x0005e9ac ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e9b0 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9b4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9b8 JAL
        S.pc = 0x5e940
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9ac] = 4

EsoDoom.AotBlocks[0x5e9bc] = function(S)
        -- 0x0005e9bc LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005e9c0 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e9c4 JAL
        S.pc = 0x5e7d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9bc] = 3

EsoDoom.AotBlocks[0x5e9c8] = function(S)
        -- 0x0005e9c8 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e9cc ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e9d0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e9d4 BEQ
        if S.R14 == S.R13 then S.pc = 0x5ea0c else S.pc = 0x5e9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9c8] = 4

EsoDoom.AotBlocks[0x5e9d8] = function(S)
        -- 0x0005e9d8 BEQ
        if S.R24 == S.R0 then S.pc = 0x5ea5c else S.pc = 0x5e9dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9d8] = 1

EsoDoom.AotBlocks[0x5e9dc] = function(S)
        -- 0x0005e9dc ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e9e0 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9e4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9e8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e9ec ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f4 JAL
        S.pc = 0x5e8b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9dc] = 7

EsoDoom.AotBlocks[0x5e9e8] = function(S)
        -- 0x0005e9e8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e9ec ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f4 JAL
        S.pc = 0x5e8b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9e8] = 4

EsoDoom.AotBlocks[0x5e9f8] = function(S)
        -- 0x0005e9f8 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e9fc ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea00 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea04 LUI
        S.R23 = 0x8000000
        -- 0x0005ea08 JAL
        S.pc = 0x5e868
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9f8] = 5

EsoDoom.AotBlocks[0x5ea0c] = function(S)
        -- 0x0005ea0c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ea10 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea14 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea18 ADDI
        S.R22 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005ea1c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea20 JAL
        S.pc = 0x5e9e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea0c] = 6

EsoDoom.AotBlocks[0x5ea24] = function(S)
        -- 0x0005ea24 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ea28 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea2c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea30 JAL
        S.pc = 0x5e940
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea24] = 4

EsoDoom.AotBlocks[0x5ea34] = function(S)
        -- 0x0005ea34 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea38 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005ea3c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005ea40 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e9a8 else S.pc = 0x5ea44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea34] = 4

EsoDoom.AotBlocks[0x5ea44] = function(S)
        -- 0x0005ea44 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ea48 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea4c ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea50 ADDI
        S.R22 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005ea54 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea58 JAL
        S.pc = 0x5e940
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea44] = 6

EsoDoom.AotBlocks[0x5ea5c] = function(S)
        -- 0x0005ea5c ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005ea60 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005ea64 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea68 JAL
        S.pc = 0x5e9e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea5c] = 4

EsoDoom.AotBlocks[0x5ea6c] = function(S)
        -- 0x0005ea6c JAL
        S.pc = 0x5e5cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea6c] = 1

EsoDoom.AotBlocks[0x5ea70] = function(S)
        -- 0x0005ea70 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005ea74 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0005ea78 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0005ea7c SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0005ea80 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005ea84 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0005ea88 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005ea8c SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005ea90 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0005ea94 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0005ea98 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005ea9c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0005eaa0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0005eaa4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005eaa8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005eaac ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005eab0 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0005eab4 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005eab8 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005eabc AUIPC
        S.R13 = 0x47cabc
        -- 0x0005eac0 ADDI
        S.R13 = BitAnd((S.R13 + (-1091)), 0xFFFFFFFF)
        -- 0x0005eac4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005eac8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eacc ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005ead0 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005ead4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ead8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005eadc BNE
        if S.R14 ~= S.R0 then S.pc = 0x5eac4 else S.pc = 0x5eae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea70] = 28

EsoDoom.AotBlocks[0x5eac4] = function(S)
        -- 0x0005eac4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005eac8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eacc ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005ead0 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005ead4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ead8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005eadc BNE
        if S.R14 ~= S.R0 then S.pc = 0x5eac4 else S.pc = 0x5eae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eac4] = 7

EsoDoom.AotBlocks[0x5eae0] = function(S)
        -- 0x0005eae0 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005eae4 BEQ
        if S.R15 == S.R14 then S.pc = 0x5eccc else S.pc = 0x5eae8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eae0] = 2

EsoDoom.AotBlocks[0x5eae8] = function(S)
        -- 0x0005eae8 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005eaec SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0005eaf0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ec7c else S.pc = 0x5eaf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eae8] = 3

EsoDoom.AotBlocks[0x5eaf4] = function(S)
        -- 0x0005eaf4 ANDI
        S.R14 = EsoDoom.BitAnd(S.R24, 0xffffffef)
        -- 0x0005eaf8 BEQ
        if S.R14 == S.R0 then S.pc = 0x5ec38 else S.pc = 0x5eafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaf4] = 2

EsoDoom.AotBlocks[0x5eafc] = function(S)
        -- 0x0005eafc SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005eb00 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005eb04 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eb08 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb0c ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb10 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005eb14 JAL
        S.R1 = 0x5eb18
        S.pc = 0x61b00
        return
end
EsoDoom.AotBlockInsnCounts[0x5eafc] = 7

EsoDoom.AotBlocks[0x5eb18] = function(S)
        -- 0x0005eb18 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005eb1c ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005eb20 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eb24 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005eb28 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb2c ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb30 JAL
        S.R1 = 0x5eb34
        S.pc = 0x621ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb18] = 7

EsoDoom.AotBlocks[0x5eb34] = function(S)
        -- 0x0005eb34 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005eb38 ADDI
        S.R21 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eb3c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005eb40 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb44 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb48 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb4c ADDI
        S.R26 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005eb50 ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005eb54 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005eb58 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eb74 else S.pc = 0x5eb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb34] = 10

EsoDoom.AotBlocks[0x5eb40] = function(S)
        -- 0x0005eb40 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb44 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb48 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb4c ADDI
        S.R26 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005eb50 ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005eb54 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005eb58 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eb74 else S.pc = 0x5eb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb40] = 7

EsoDoom.AotBlocks[0x5eb54] = function(S)
        -- 0x0005eb54 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005eb58 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eb74 else S.pc = 0x5eb5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb54] = 2

EsoDoom.AotBlocks[0x5eb5c] = function(S)
        -- 0x0005eb5c ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005eb60 ADDI
        S.R8 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005eb64 BGEU
        if S.R27 >= S.R13 then S.pc = 0x5eb74 else S.pc = 0x5eb68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb5c] = 3

EsoDoom.AotBlocks[0x5eb68] = function(S)
        -- 0x0005eb68 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005eb6c BLTU
        if S.R27 < S.R13 then S.pc = 0x5ebe0 else S.pc = 0x5eb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb68] = 2

EsoDoom.AotBlocks[0x5eb70] = function(S)
        -- 0x0005eb70 ADDI
        S.R8 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005eb74 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ebe0 else S.pc = 0x5eb78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb70] = 2

EsoDoom.AotBlocks[0x5eb74] = function(S)
        -- 0x0005eb74 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ebe0 else S.pc = 0x5eb78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb74] = 1

EsoDoom.AotBlocks[0x5eb78] = function(S)
        -- 0x0005eb78 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005eb7c BEQ
        if S.R14 == S.R0 then S.pc = 0x5ebb0 else S.pc = 0x5eb80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb78] = 2

EsoDoom.AotBlocks[0x5eb80] = function(S)
        -- 0x0005eb80 BLTU
        if S.R25 < S.R11 then S.pc = 0x5ebb0 else S.pc = 0x5eb84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb80] = 1

EsoDoom.AotBlocks[0x5eb84] = function(S)
        -- 0x0005eb84 BEQ
        if S.R11 == S.R25 then S.pc = 0x5ebac else S.pc = 0x5eb88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb84] = 1

EsoDoom.AotBlocks[0x5eb88] = function(S)
        -- 0x0005eb88 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R9), 0xFFFFFFFF)
        -- 0x0005eb8c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R11, S.R25), 0xFFFFFFFF)
        -- 0x0005eb90 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0005eb94 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5ebb8 else S.pc = 0x5eb98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb88] = 4

EsoDoom.AotBlocks[0x5eb98] = function(S)
        -- 0x0005eb98 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb9c BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ebb8 else S.pc = 0x5eba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb98] = 2

EsoDoom.AotBlocks[0x5eba0] = function(S)
        -- 0x0005eba0 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005eba4 LBU
        do local a = S.R23 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eba8 JAL
        S.pc = 0x5eb54
        return
end
EsoDoom.AotBlockInsnCounts[0x5eba0] = 3

EsoDoom.AotBlocks[0x5ebac] = function(S)
        -- 0x0005ebac BGEU
        if S.R9 >= S.R10 then S.pc = 0x5eb88 else S.pc = 0x5ebb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebac] = 1

EsoDoom.AotBlocks[0x5ebb0] = function(S)
        -- 0x0005ebb0 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ebb4 JAL
        S.pc = 0x5eba0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebb0] = 2

EsoDoom.AotBlocks[0x5ebb8] = function(S)
        -- 0x0005ebb8 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ebbc ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ebc0 JAL
        S.R1 = 0x5ebc4
        S.pc = 0x633d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebb8] = 3

EsoDoom.AotBlocks[0x5ebc4] = function(S)
        -- 0x0005ebc4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0005ebc8 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005ebcc ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005ebd0 SLTU
        S.R8 = (S.R10 < S.R8) and 1 or 0
        -- 0x0005ebd4 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0005ebd8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ebdc JAL
        S.pc = 0x5eba0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebc4] = 7

EsoDoom.AotBlocks[0x5ebe0] = function(S)
        -- 0x0005ebe0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ebe4 BEQ
        if S.R14 == S.R15 then S.pc = 0x5ec88 else S.pc = 0x5ebe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebe0] = 2

EsoDoom.AotBlocks[0x5ebe8] = function(S)
        -- 0x0005ebe8 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005ebec BNE
        if S.R15 ~= S.R0 then S.pc = 0x5ec68 else S.pc = 0x5ebf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebe8] = 2

EsoDoom.AotBlocks[0x5ebf0] = function(S)
        -- 0x0005ebf0 BEQ
        if S.R22 == S.R0 then S.pc = 0x5ebfc else S.pc = 0x5ebf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebf0] = 1

EsoDoom.AotBlocks[0x5ebf4] = function(S)
        -- 0x0005ebf4 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5eca0 else S.pc = 0x5ebf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebf4] = 1

EsoDoom.AotBlocks[0x5ebf8] = function(S)
        -- 0x0005ebf8 SW
        S.mem[(S.R22 + (0))] = S.R20
        -- 0x0005ebfc LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005ec00 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ec04 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ec08 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005ec0c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005ec10 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005ec14 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005ec18 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ec1c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005ec20 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005ec24 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005ec28 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ec2c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005ec30 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005ec34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebf8] = 16

EsoDoom.AotBlocks[0x5ebfc] = function(S)
        -- 0x0005ebfc LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005ec00 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ec04 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ec08 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005ec0c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005ec10 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005ec14 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005ec18 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ec1c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005ec20 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005ec24 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005ec28 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ec2c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005ec30 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005ec34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebfc] = 15

EsoDoom.AotBlocks[0x5ec38] = function(S)
        -- 0x0005ec38 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005ec3c BEQ
        if S.R15 == S.R14 then S.pc = 0x5ece0 else S.pc = 0x5ec40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec38] = 2

EsoDoom.AotBlocks[0x5ec40] = function(S)
        -- 0x0005ec40 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5ecac else S.pc = 0x5ec44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec40] = 1

EsoDoom.AotBlocks[0x5ec44] = function(S)
        -- 0x0005ec44 AUIPC
        S.R14 = 0x491c44
        -- 0x0005ec48 ADDI
        S.R14 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x0005ec4c ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005ec50 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005ec54 LW
        S.R25 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005ec58 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ec5c ADDI
        S.R18 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005ec60 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ec64 JAL
        S.pc = 0x5eb40
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec44] = 9

EsoDoom.AotBlocks[0x5ec68] = function(S)
        -- 0x0005ec68 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x0005ec6c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005ec70 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005ec74 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005ec78 JAL
        S.pc = 0x5ebf0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec68] = 5

EsoDoom.AotBlocks[0x5ec7c] = function(S)
        -- 0x0005ec7c LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ec80 ADDI
        S.R23 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005ec84 JAL
        S.pc = 0x5eaf4
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec7c] = 3

EsoDoom.AotBlocks[0x5ec88] = function(S)
        -- 0x0005ec88 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005ec8c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ec90 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005ec94 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ec98 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0005ec9c BEQ
        if S.R22 == S.R0 then S.pc = 0x5ebfc else S.pc = 0x5eca0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec88] = 6

EsoDoom.AotBlocks[0x5eca0] = function(S)
        -- 0x0005eca0 ADDI
        S.R20 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005eca4 JAL
        S.pc = 0x5ebf8
        return
end
EsoDoom.AotBlockInsnCounts[0x5eca0] = 2

EsoDoom.AotBlocks[0x5eca8] = function(S)
        -- 0x0005eca8 BEQ
        if S.R24 == S.R0 then S.pc = 0x5ed18 else S.pc = 0x5ecac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eca8] = 1

EsoDoom.AotBlocks[0x5ecac] = function(S)
        -- 0x0005ecac LUI
        S.R25 = 0x10000000
        -- 0x0005ecb0 ADDI
        S.R21 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ecb4 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ecb8 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ecbc ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005ecc0 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ecc4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ecc8 JAL
        S.pc = 0x5eb40
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecac] = 8

EsoDoom.AotBlocks[0x5eccc] = function(S)
        -- 0x0005eccc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ecd0 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ecd4 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0005ecd8 ADDI
        S.R23 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005ecdc JAL
        S.pc = 0x5eaf4
        return
end
EsoDoom.AotBlockInsnCounts[0x5eccc] = 5

EsoDoom.AotBlocks[0x5ece0] = function(S)
        -- 0x0005ece0 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ece4 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005ece8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005ecec BNE
        if S.R14 ~= S.R13 then S.pc = 0x5eca8 else S.pc = 0x5ecf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ece0] = 4

EsoDoom.AotBlocks[0x5ecf0] = function(S)
        -- 0x0005ecf0 LUI
        S.R25 = 0x10000000
        -- 0x0005ecf4 ADDI
        S.R21 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ecf8 LBU
        do local a = S.R23 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ecfc ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed00 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ed04 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005ed08 ADDI
        S.R23 = BitAnd((S.R23 + (2)), 0xFFFFFFFF)
        -- 0x0005ed0c ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed10 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ed14 JAL
        S.pc = 0x5eb40
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecf0] = 10

EsoDoom.AotBlocks[0x5ed18] = function(S)
        -- 0x0005ed18 LUI
        S.R25 = 0x20000000
        -- 0x0005ed1c ADDI
        S.R21 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005ed20 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed24 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ed28 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ed2c ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed30 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ed34 JAL
        S.pc = 0x5eb40
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed18] = 8

EsoDoom.AotBlocks[0x5ed38] = function(S)
        -- 0x0005ed38 JAL
        S.pc = 0x5ea70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed38] = 1

EsoDoom.AotBlocks[0x5ed3c] = function(S)
        -- 0x0005ed3c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005ed40 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005ed44 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005ed48 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ed4c BEQ
        if S.R14 == S.R0 then S.pc = 0x5ed84 else S.pc = 0x5ed50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed3c] = 5

EsoDoom.AotBlocks[0x5ed50] = function(S)
        -- 0x0005ed50 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005ed54 AUIPC
        S.R15 = 0x490d54
        -- 0x0005ed58 LW
        S.R15 = S.mem[(S.R15 + (1392))] or 0
        -- 0x0005ed5c BEQ
        if S.R12 == S.R0 then S.pc = 0x5ed98 else S.pc = 0x5ed60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed50] = 4

EsoDoom.AotBlocks[0x5ed60] = function(S)
        -- 0x0005ed60 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ed64 JALR
        do local t = S.R15 + (0); S.R1 = 0x5ed68; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed60] = 2

EsoDoom.AotBlocks[0x5ed84] = function(S)
        -- 0x0005ed84 ADDI
        S.R14 = BitAnd((S.R10 + (244)), 0xFFFFFFFF)
        -- 0x0005ed88 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005ed8c AUIPC
        S.R15 = 0x490d8c
        -- 0x0005ed90 LW
        S.R15 = S.mem[(S.R15 + (1336))] or 0
        -- 0x0005ed94 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5ed60 else S.pc = 0x5ed98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed84] = 5

EsoDoom.AotBlocks[0x5ed98] = function(S)
        -- 0x0005ed98 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ed9c AUIPC
        S.R12 = 0x65d9c
        -- 0x0005eda0 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x0005eda4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eda8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005edac JALR
        do local t = S.R15 + (0); S.R1 = 0x5edb0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed98] = 6

EsoDoom.AotBlocks[0x5edd8] = function(S)
        -- 0x0005edd8 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0005eddc SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0005ede0 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0005ede4 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0005ede8 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0005edec SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0005edf0 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0005edf4 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0005edf8 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0005edfc SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0005ee00 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0005ee04 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0005ee08 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0005ee0c SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005ee10 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0005ee14 ADDI
        S.R23 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005ee18 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005ee1c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ee20 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ee24 ADDI
        S.R20 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0005ee28 ADDI
        S.R18 = BitAnd((S.R10 + (268)), 0xFFFFFFFF)
        -- 0x0005ee2c BEQ
        if S.R15 == S.R0 then S.pc = 0x5ee34 else S.pc = 0x5ee30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5edd8] = 22

EsoDoom.AotBlocks[0x5ee30] = function(S)
        -- 0x0005ee30 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ee34 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ef2c else S.pc = 0x5ee38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee30] = 2

EsoDoom.AotBlocks[0x5ee34] = function(S)
        -- 0x0005ee34 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ef2c else S.pc = 0x5ee38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee34] = 1

EsoDoom.AotBlocks[0x5ee38] = function(S)
        -- 0x0005ee38 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ee3c LW
        S.R9 = S.mem[(S.R22 + (0))] or 0
        -- 0x0005ee40 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ee44 ADDI
        S.R21 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ee48 BGEU
        if S.R24 >= S.R27 then S.pc = 0x5ee98 else S.pc = 0x5ee4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee38] = 5

EsoDoom.AotBlocks[0x5ee4c] = function(S)
        -- 0x0005ee4c BEQ
        if S.R23 == S.R0 then S.pc = 0x5ee98 else S.pc = 0x5ee50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee4c] = 1

EsoDoom.AotBlocks[0x5ee50] = function(S)
        -- 0x0005ee50 LW
        S.R15 = S.mem[(S.R20 + (224))] or 0
        -- 0x0005ee54 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005ee58 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ee5c ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ee60 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0005ee64 LW
        S.R26 = S.mem[(S.R18 + (0))] or 0
        -- 0x0005ee68 LW
        S.R25 = S.mem[(S.R18 + (4))] or 0
        -- 0x0005ee6c JALR
        do local t = S.R15 + (0); S.R1 = 0x5ee70; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee50] = 8

EsoDoom.AotBlocks[0x5ee90] = function(S)
        -- 0x0005ee90 ADDI
        S.R24 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ee94 BLTU
        if S.R24 < S.R27 then S.pc = 0x5ee4c else S.pc = 0x5ee98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee90] = 2

EsoDoom.AotBlocks[0x5ee98] = function(S)
        -- 0x0005ee98 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005ee9c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005eea0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005eea4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005eea8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005eeac LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005eeb0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005eeb4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005eeb8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005eebc LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005eec0 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005eec4 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005eec8 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005eecc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005eed0 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005eed4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ee98] = 16

EsoDoom.AotBlocks[0x5eedc] = function(S)
        -- 0x0005eedc ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005eee0 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005eee4 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0005eee8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eeec ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005eef0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005eef4 SB
        do local a = S.R12 + (-1)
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
        -- 0x0005eef8 BNE
        if S.R12 ~= S.R10 then S.pc = 0x5eee8 else S.pc = 0x5eefc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eedc] = 8

EsoDoom.AotBlocks[0x5eee8] = function(S)
        -- 0x0005eee8 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005eeec ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005eef0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005eef4 SB
        do local a = S.R12 + (-1)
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
        -- 0x0005eef8 BNE
        if S.R12 ~= S.R10 then S.pc = 0x5eee8 else S.pc = 0x5eefc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eee8] = 5

EsoDoom.AotBlocks[0x5eefc] = function(S)
        -- 0x0005eefc ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ef00 LW
        S.R14 = S.mem[(S.R22 + (0))] or 0
        -- 0x0005ef04 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005ef08 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005ef0c SW
        S.mem[(S.R22 + (0))] = S.R14
        -- 0x0005ef10 LW
        S.R14 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0005ef14 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ee90 else S.pc = 0x5ef18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eefc] = 7

EsoDoom.AotBlocks[0x5ef18] = function(S)
        -- 0x0005ef18 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ef20 else S.pc = 0x5ef1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef18] = 1

EsoDoom.AotBlocks[0x5ef1c] = function(S)
        -- 0x0005ef1c SW
        S.mem[(S.R22 + (0))] = S.R0
        -- 0x0005ef20 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x0005ef24 ADDI
        S.R24 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef28 JAL
        S.pc = 0x5ee98
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef1c] = 4

EsoDoom.AotBlocks[0x5ef20] = function(S)
        -- 0x0005ef20 SW
        S.mem[(S.R18 + (0))] = S.R0
        -- 0x0005ef24 ADDI
        S.R24 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef28 JAL
        S.pc = 0x5ee98
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef20] = 3

EsoDoom.AotBlocks[0x5ef2c] = function(S)
        -- 0x0005ef2c ADDI
        S.R27 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ef30 JAL
        S.pc = 0x5ee38
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef2c] = 2

EsoDoom.AotBlocks[0x5ef58] = function(S)
        -- 0x0005ef58 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005ef5c AUIPC
        S.R16 = 0x490f5c
        -- 0x0005ef60 ADDI
        S.R16 = BitAnd((S.R16 + (644)), 0xFFFFFFFF)
        -- 0x0005ef64 JAL
        S.pc = 0x5edd8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef58] = 4

EsoDoom.AotBlocks[0x5ef68] = function(S)
        -- 0x0005ef68 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ef6c JAL
        S.pc = 0x5ef70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef68] = 2

EsoDoom.AotBlocks[0x5ef70] = function(S)
        -- 0x0005ef70 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005ef74 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005ef78 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005ef7c JAL
        S.R1 = 0x5ef80
        S.pc = 0x5f238
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef70] = 4

EsoDoom.AotBlocks[0x5ef80] = function(S)
        -- 0x0005ef80 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ef84 JAL
        S.R1 = 0x5ef88
        S.pc = 0x61218
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef80] = 2

EsoDoom.AotBlocks[0x5ef88] = function(S)
        -- 0x0005ef88 ADDI
        S.R10 = BitAnd((S.R10 + (-26)), 0xFFFFFFFF)
        -- 0x0005ef8c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005ef90 BLTU
        if S.R15 < S.R10 then S.pc = 0x5efa8 else S.pc = 0x5ef94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef88] = 3

EsoDoom.AotBlocks[0x5ef94] = function(S)
        -- 0x0005ef94 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ef98 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ef9c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005efa0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005efa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ef94] = 5

EsoDoom.AotBlocks[0x5efa8] = function(S)
        -- 0x0005efa8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005efac ADDI
        S.R10 = BitAnd((S.R8 + (-9)), 0xFFFFFFFF)
        -- 0x0005efb0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005efb4 SLTIU
        S.R10 = (S.R10 < 0x5) and 1 or 0
        -- 0x0005efb8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005efbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efa8] = 6

EsoDoom.AotBlocks[0x5efc0] = function(S)
        -- 0x0005efc0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 8), 0xFFFFFFFF)
        -- 0x0005efc4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005efc8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005efcc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005efd0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R10, 0xff)
        -- 0x0005efd4 BEQ
        if S.R11 == S.R12 then S.pc = 0x5f058 else S.pc = 0x5efd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efc0] = 6

EsoDoom.AotBlocks[0x5efd8] = function(S)
        -- 0x0005efd8 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005efdc BEQ
        if S.R11 == S.R12 then S.pc = 0x5efe8 else S.pc = 0x5efe0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efd8] = 2

EsoDoom.AotBlocks[0x5efe0] = function(S)
        -- 0x0005efe0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005efe4 XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x80), 0xFFFFFFFF)
        -- 0x0005efe8 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005efec ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005eff0 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005eff4 BGEU
        if S.R11 >= S.R12 then S.pc = 0x5f01c else S.pc = 0x5eff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efe0] = 6

EsoDoom.AotBlocks[0x5efe8] = function(S)
        -- 0x0005efe8 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005efec ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005eff0 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005eff4 BGEU
        if S.R11 >= S.R12 then S.pc = 0x5f01c else S.pc = 0x5eff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5efe8] = 4

EsoDoom.AotBlocks[0x5eff8] = function(S)
        -- 0x0005eff8 ADDI
        S.R12 = BitAnd((S.R15 + (48)), 0xFFFFFFFF)
        -- 0x0005effc ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f000 ADDI
        S.R11 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0005f004 BLTU
        if S.R11 < S.R12 then S.pc = 0x5f0fc else S.pc = 0x5f008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eff8] = 4

EsoDoom.AotBlocks[0x5f008] = function(S)
        -- 0x0005f008 LUI
        S.R12 = 0xf000
        -- 0x0005f00c ADDI
        S.R12 = BitAnd((S.R12 + (1190)), 0xFFFFFFFF)
        -- 0x0005f010 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f014 BGEU
        if S.R12 >= S.R13 then S.pc = 0x5f0d0 else S.pc = 0x5f018 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f008] = 4

EsoDoom.AotBlocks[0x5f018] = function(S)
        -- 0x0005f018 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f018] = 1

EsoDoom.AotBlocks[0x5f01c] = function(S)
        -- 0x0005f01c LUI
        S.R12 = 0xd000
        -- 0x0005f020 ADDI
        S.R12 = BitAnd((S.R12 + (-45)), 0xFFFFFFFF)
        -- 0x0005f024 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f028 BLTU
        if S.R12 < S.R13 then S.pc = 0x5f018 else S.pc = 0x5f02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f01c] = 4

EsoDoom.AotBlocks[0x5f02c] = function(S)
        -- 0x0005f02c ADDI
        S.R15 = BitAnd((S.R15 + (-176)), 0xFFFFFFFF)
        -- 0x0005f030 SLLI
        S.R13 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0005f034 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005f038 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f03c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005f040 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f044 AUIPC
        S.R14 = 0x47f044
        -- 0x0005f048 ADDI
        S.R14 = BitAnd((S.R14 + (-1316)), 0xFFFFFFFF)
        -- 0x0005f04c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005f050 LHU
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
        -- 0x0005f054 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f02c] = 11

EsoDoom.AotBlocks[0x5f058] = function(S)
        -- 0x0005f058 ADDI
        S.R12 = BitAnd((S.R0 + (158)), 0xFFFFFFFF)
        -- 0x0005f05c BGEU
        if S.R12 >= S.R14 then S.pc = 0x5f098 else S.pc = 0x5f060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f058] = 2

EsoDoom.AotBlocks[0x5f060] = function(S)
        -- 0x0005f060 ADDI
        S.R14 = BitAnd((S.R14 + (35)), 0xFFFFFFFF)
        -- 0x0005f064 ADDI
        S.R11 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0005f068 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005f06c ADDI
        S.R12 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x0005f070 BLTU
        if S.R11 < S.R15 then S.pc = 0x5f0ac else S.pc = 0x5f074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f060] = 5

EsoDoom.AotBlocks[0x5f074] = function(S)
        -- 0x0005f074 ADDI
        S.R15 = BitAnd((S.R15 + (-112)), 0xFFFFFFFF)
        -- 0x0005f078 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f07c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005f080 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f084 ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005f088 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f08c ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005f090 BLTU
        if S.R11 < S.R12 then S.pc = 0x5eff8 else S.pc = 0x5f094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f074] = 8

EsoDoom.AotBlocks[0x5f094] = function(S)
        -- 0x0005f094 JAL
        S.pc = 0x5f01c
        return
end
EsoDoom.AotBlockInsnCounts[0x5f094] = 1

EsoDoom.AotBlocks[0x5f098] = function(S)
        -- 0x0005f098 ADDI
        S.R14 = BitAnd((S.R14 + (-126)), 0xFFFFFFFF)
        -- 0x0005f09c ADDI
        S.R11 = BitAnd((S.R0 + (159)), 0xFFFFFFFF)
        -- 0x0005f0a0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005f0a4 ADDI
        S.R12 = BitAnd((S.R0 + (127)), 0xFFFFFFFF)
        -- 0x0005f0a8 BGEU
        if S.R11 >= S.R15 then S.pc = 0x5f074 else S.pc = 0x5f0ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f098] = 5

EsoDoom.AotBlocks[0x5f0ac] = function(S)
        -- 0x0005f0ac ADDI
        S.R15 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005f0b0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f0b4 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0005f0b8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f0bc ADDI
        S.R12 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x0005f0c0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x0005f0c4 ADDI
        S.R11 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x0005f0c8 BLTU
        if S.R11 < S.R12 then S.pc = 0x5eff8 else S.pc = 0x5f0cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0ac] = 8

EsoDoom.AotBlocks[0x5f0cc] = function(S)
        -- 0x0005f0cc JAL
        S.pc = 0x5f01c
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0cc] = 1

EsoDoom.AotBlocks[0x5f0d0] = function(S)
        -- 0x0005f0d0 ADDI
        S.R15 = BitAnd((S.R15 + (-208)), 0xFFFFFFFF)
        -- 0x0005f0d4 SLLI
        S.R13 = BitAnd((S.R15 * 128), 0xFFFFFFFF)
        -- 0x0005f0d8 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0005f0dc SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f0e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005f0e4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f0e8 AUIPC
        S.R14 = 0x47d0e8
        -- 0x0005f0ec ADDI
        S.R14 = BitAnd((S.R14 + (-68)), 0xFFFFFFFF)
        -- 0x0005f0f0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005f0f4 LHU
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
        -- 0x0005f0f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0d0] = 11

EsoDoom.AotBlocks[0x5f0e0] = function(S)
        -- 0x0005f0e0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005f0e4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0005f0e8 AUIPC
        S.R14 = 0x47d0e8
        -- 0x0005f0ec ADDI
        S.R14 = BitAnd((S.R14 + (-68)), 0xFFFFFFFF)
        -- 0x0005f0f0 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0005f0f4 LHU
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
        -- 0x0005f0f8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0e0] = 7

EsoDoom.AotBlocks[0x5f0fc] = function(S)
        -- 0x0005f0fc ADDI
        S.R15 = BitAnd((S.R15 + (95)), 0xFFFFFFFF)
        -- 0x0005f100 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0005f104 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005f108 BLTU
        if S.R13 < S.R15 then S.pc = 0x5f14c else S.pc = 0x5f10c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f0fc] = 4

EsoDoom.AotBlocks[0x5f10c] = function(S)
        -- 0x0005f10c AUIPC
        S.R13 = 0x47d10c
        -- 0x0005f110 ADDI
        S.R13 = BitAnd((S.R13 + (-136)), 0xFFFFFFFF)
        -- 0x0005f114 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0005f118 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005f11c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005f120 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005f124 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f10c] = 7

EsoDoom.AotBlocks[0x5f14c] = function(S)
        -- 0x0005f14c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f150 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f14c] = 2

EsoDoom.AotBlocks[0x5f238] = function(S)
        -- 0x0005f238 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005f23c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005f240 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0005f244 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005f248 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f24c ADDI
        S.R8 = BitAnd((S.R11 + (298)), 0xFFFFFFFF)
        -- 0x0005f250 BEQ
        if S.R11 == S.R0 then S.pc = 0x5f2b4 else S.pc = 0x5f254 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f238] = 7

EsoDoom.AotBlocks[0x5f254] = function(S)
        -- 0x0005f254 AUIPC
        S.R11 = 0x6b254
        -- 0x0005f258 ADDI
        S.R11 = BitAnd((S.R11 + (-1772)), 0xFFFFFFFF)
        -- 0x0005f25c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f260 JAL
        S.R1 = 0x5f264
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x5f254] = 4

EsoDoom.AotBlocks[0x5f264] = function(S)
        -- 0x0005f264 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f284 else S.pc = 0x5f268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f264] = 1

EsoDoom.AotBlocks[0x5f268] = function(S)
        -- 0x0005f268 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f26c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005f270 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f274 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f278 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f27c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f280 JAL
        S.pc = 0x5efc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f268] = 7

EsoDoom.AotBlocks[0x5f270] = function(S)
        -- 0x0005f270 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f274 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f278 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f27c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f280 JAL
        S.pc = 0x5efc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f270] = 5

EsoDoom.AotBlocks[0x5f284] = function(S)
        -- 0x0005f284 AUIPC
        S.R11 = 0x6b284
        -- 0x0005f288 ADDI
        S.R11 = BitAnd((S.R11 + (-1816)), 0xFFFFFFFF)
        -- 0x0005f28c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f290 JAL
        S.R1 = 0x5f294
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x5f284] = 4

EsoDoom.AotBlocks[0x5f294] = function(S)
        -- 0x0005f294 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f2c0 else S.pc = 0x5f298 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f294] = 1

EsoDoom.AotBlocks[0x5f298] = function(S)
        -- 0x0005f298 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f29c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f2a0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f2a4 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f2a8 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005f2ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f2b0 JAL
        S.pc = 0x5efc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5f298] = 7

EsoDoom.AotBlocks[0x5f2b4] = function(S)
        -- 0x0005f2b4 AUIPC
        S.R8 = 0x4912b4
        -- 0x0005f2b8 ADDI
        S.R8 = BitAnd((S.R8 + (86)), 0xFFFFFFFF)
        -- 0x0005f2bc JAL
        S.pc = 0x5f254
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2b4] = 3

EsoDoom.AotBlocks[0x5f2c0] = function(S)
        -- 0x0005f2c0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005f2c4 AUIPC
        S.R11 = 0x6b2c4
        -- 0x0005f2c8 ADDI
        S.R11 = BitAnd((S.R11 + (-1872)), 0xFFFFFFFF)
        -- 0x0005f2cc JAL
        S.R1 = 0x5f2d0
        S.pc = 0x54b58
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2c0] = 4

EsoDoom.AotBlocks[0x5f2d0] = function(S)
        -- 0x0005f2d0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f2e0 else S.pc = 0x5f2d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2d0] = 1

EsoDoom.AotBlocks[0x5f2d4] = function(S)
        -- 0x0005f2d4 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f2d8 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005f2dc JAL
        S.pc = 0x5f270
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2d4] = 3

EsoDoom.AotBlocks[0x5f2e0] = function(S)
        -- 0x0005f2e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f2e4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f2e8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005f2ec LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f2f0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005f2f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2e0] = 6

EsoDoom.AotBlocks[0x5f2f8] = function(S)
        -- 0x0005f2f8 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005f2fc ADDI
        S.R29 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005f300 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005f304 ADDI
        S.R6 = BitAnd((S.R2 + (40)), 0xFFFFFFFF)
        -- 0x0005f308 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f30c SW
        S.mem[(S.R2 + (40))] = S.R12
        -- 0x0005f310 SW
        S.mem[(S.R2 + (44))] = S.R13
        -- 0x0005f314 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f318 ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005f31c ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005f320 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f324 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x0005f328 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0005f32c SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x0005f330 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x0005f334 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005f338 JAL
        S.R1 = 0x5f33c
        S.pc = 0x5f668
        return
end
EsoDoom.AotBlockInsnCounts[0x5f2f8] = 17

EsoDoom.AotBlocks[0x5f314] = function(S)
        -- 0x0005f314 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005f318 ADDI
        S.R12 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005f31c ADDI
        S.R13 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0005f320 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f324 SW
        S.mem[(S.R2 + (48))] = S.R14
        -- 0x0005f328 SW
        S.mem[(S.R2 + (52))] = S.R15
        -- 0x0005f32c SW
        S.mem[(S.R2 + (56))] = S.R16
        -- 0x0005f330 SW
        S.mem[(S.R2 + (60))] = S.R17
        -- 0x0005f334 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x0005f338 JAL
        S.R1 = 0x5f33c
        S.pc = 0x5f668
        return
end
EsoDoom.AotBlockInsnCounts[0x5f314] = 10

EsoDoom.AotBlocks[0x5f33c] = function(S)
        -- 0x0005f33c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005f340 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005f344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f33c] = 3

EsoDoom.AotBlocks[0x5f348] = function(S)
        -- 0x0005f348 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005f34c BEQ
        if S.R11 == S.R15 then S.pc = 0x5f454 else S.pc = 0x5f350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f348] = 2

EsoDoom.AotBlocks[0x5f350] = function(S)
        -- 0x0005f350 LHU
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
        -- 0x0005f354 LW
        S.R16 = S.mem[(S.R12 + (48))] or 0
        -- 0x0005f358 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f35c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xffffffdf)
        -- 0x0005f360 SH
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
        -- 0x0005f364 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005f368 BEQ
        if S.R16 == S.R0 then S.pc = 0x5f3f4 else S.pc = 0x5f36c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f350] = 7

EsoDoom.AotBlocks[0x5f36c] = function(S)
        -- 0x0005f36c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005f370 LW
        S.R11 = S.mem[(S.R12 + (52))] or 0
        -- 0x0005f374 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5f39c else S.pc = 0x5f378 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f36c] = 3

EsoDoom.AotBlocks[0x5f378] = function(S)
        -- 0x0005f378 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005f37c ADDI
        S.R11 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005f380 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005f384 SB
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
        -- 0x0005f388 LW
        S.R15 = S.mem[(S.R12 + (4))] or 0
        -- 0x0005f38c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005f390 SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x0005f394 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f398 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f378] = 9

EsoDoom.AotBlocks[0x5f394] = function(S)
        -- 0x0005f394 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005f398 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f394] = 2

EsoDoom.AotBlocks[0x5f39c] = function(S)
        -- 0x0005f39c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005f3a0 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005f3a4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005f3a8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005f3ac SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005f3b0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005f3b4 JAL
        S.R1 = 0x5f3b8
        S.pc = 0x61134
        return
end
EsoDoom.AotBlockInsnCounts[0x5f39c] = 7

EsoDoom.AotBlocks[0x5f3b8] = function(S)
        -- 0x0005f3b8 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005f3bc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005f3c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005f3c4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5f45c else S.pc = 0x5f3c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5f3b8] = 4

