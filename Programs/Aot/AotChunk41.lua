-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x582a0] = function(S)
        -- 0x000582a0 LW
        S.R13 = S.mem[(S.R12 + (0))] or 0
        -- 0x000582a4 ADD
        S.R11 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x000582a8 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000582ac SLLI
        S.R14 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x000582b0 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000582b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000582b8 ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x000582bc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000582c0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000582c4 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000582c8 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000582cc SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000582d0 SLLI
        S.R13 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x000582d4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x000582d8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x000582dc SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000582e0 BLTU
        if S.R12 < S.R6 then S.pc = 0x582a0 else S.pc = 0x582e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x582a0] = 17

EsoDoom.AotBlocks[0x582e4] = function(S)
        -- 0x000582e4 ADDI
        S.R14 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x000582e8 SUB
        S.R14 = BitAnd((S.R14 - S.R29), 0xFFFFFFFF)
        -- 0x000582ec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x000582f0 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x000582f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x58308 else S.pc = 0x582f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x582e4] = 5

EsoDoom.AotBlocks[0x582f4] = function(S)
        -- 0x000582f4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x58308 else S.pc = 0x582f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x582f4] = 1

EsoDoom.AotBlocks[0x582f8] = function(S)
        -- 0x000582f8 LW
        S.R15 = S.mem[(S.R14 + (-4))] or 0
        -- 0x000582fc ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x00058300 ADDI
        S.R16 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x00058304 BEQ
        if S.R15 == S.R0 then S.pc = 0x582f8 else S.pc = 0x58308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x582f8] = 4

EsoDoom.AotBlocks[0x58308] = function(S)
        -- 0x00058308 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005830c SW
        S.mem[(S.R10 + (16))] = S.R16
        -- 0x00058310 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00058314 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58308] = 4

EsoDoom.AotBlocks[0x58318] = function(S)
        -- 0x00058318 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005831c JAL
        S.R1 = 0x58320
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x58318] = 2

EsoDoom.AotBlocks[0x58320] = function(S)
        -- 0x00058320 BEQ
        if S.R10 == S.R0 then S.pc = 0x5834c else S.pc = 0x58324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58320] = 1

EsoDoom.AotBlocks[0x58324] = function(S)
        -- 0x00058324 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058328 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005832c SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00058330 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00058334 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00058338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58324] = 6

EsoDoom.AotBlocks[0x5833c] = function(S)
        -- 0x0005833c ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058340 ADDI
        S.R12 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00058344 ADDI
        S.R30 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00058348 JAL
        S.pc = 0x581b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5833c] = 4

EsoDoom.AotBlocks[0x5834c] = function(S)
        -- 0x0005834c AUIPC
        S.R13 = 0x6a34c
        -- 0x00058350 ADDI
        S.R13 = BitAnd((S.R13 + (1164)), 0xFFFFFFFF)
        -- 0x00058354 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058358 ADDI
        S.R11 = BitAnd((S.R0 + (567)), 0xFFFFFFFF)
        -- 0x0005835c AUIPC
        S.R10 = 0x6a35c
        -- 0x00058360 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x00058364 JAL
        S.R1 = 0x58368
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x5834c] = 7

EsoDoom.AotBlocks[0x58368] = function(S)
        -- 0x00058368 AUIPC
        S.R13 = 0x6a368
        -- 0x0005836c ADDI
        S.R13 = BitAnd((S.R13 + (1136)), 0xFFFFFFFF)
        -- 0x00058370 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058374 ADDI
        S.R11 = BitAnd((S.R0 + (581)), 0xFFFFFFFF)
        -- 0x00058378 AUIPC
        S.R10 = 0x6a378
        -- 0x0005837c ADDI
        S.R10 = BitAnd((S.R10 + (1524)), 0xFFFFFFFF)
        -- 0x00058380 JAL
        S.R1 = 0x58384
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x58368] = 7

EsoDoom.AotBlocks[0x58384] = function(S)
        -- 0x00058384 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00058388 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x0005838c LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058390 LUI
        S.R15 = 0x7ff00000
        -- 0x00058394 LUI
        S.R14 = 0xfcc00000
        -- 0x00058398 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0005839c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000583a0 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000583a4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x583bc else S.pc = 0x583a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58384] = 9

EsoDoom.AotBlocks[0x583a8] = function(S)
        -- 0x000583a8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000583ac SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000583b0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000583b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000583b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583a8] = 5

EsoDoom.AotBlocks[0x583bc] = function(S)
        -- 0x000583bc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000583c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 20), 0xFFFFFFFF)
        -- 0x000583c4 ADDI
        S.R14 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x000583c8 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x583ec else S.pc = 0x583cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x583bc] = 4

EsoDoom.AotBlocks[0x583cc] = function(S)
        -- 0x000583cc LUI
        S.R14 = 0x80000
        -- 0x000583d0 SRA
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x000583d4 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000583d8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000583dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000583e0 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000583e4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000583e8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583cc] = 8

EsoDoom.AotBlocks[0x583ec] = function(S)
        -- 0x000583ec ADDI
        S.R15 = BitAnd((S.R15 + (-20)), 0xFFFFFFFF)
        -- 0x000583f0 ADDI
        S.R13 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x000583f4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000583f8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58404 else S.pc = 0x583fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x583ec] = 4

EsoDoom.AotBlocks[0x583fc] = function(S)
        -- 0x000583fc LUI
        S.R14 = 0x80000000
        -- 0x00058400 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, S.R15 % 0x20), 0xFFFFFFFF)
        -- 0x00058404 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058408 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005840c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00058410 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00058414 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00058418 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x583fc] = 8

EsoDoom.AotBlocks[0x58404] = function(S)
        -- 0x00058404 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058408 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005840c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00058410 FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x00058414 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00058418 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58404] = 6

EsoDoom.AotBlocks[0x5841c] = function(S)
        -- 0x0005841c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00058420 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00058424 LW
        S.R8 = S.mem[(S.R10 + (16))] or 0
        -- 0x00058428 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0005842c ADDI
        S.R9 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x00058430 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00058434 ADD
        S.R8 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x00058438 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005843c LW
        S.R18 = S.mem[(S.R8 + (-4))] or 0
        -- 0x00058440 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00058444 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00058448 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005844c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058450 JAL
        S.R1 = 0x58454
        S.pc = 0x578b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5841c] = 14

EsoDoom.AotBlocks[0x58454] = function(S)
        -- 0x00058454 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058458 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0005845c SUB
        S.R15 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00058460 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00058464 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00058468 ADDI
        S.R19 = BitAnd((S.R8 + (-4)), 0xFFFFFFFF)
        -- 0x0005846c BGE
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58504 else S.pc = 0x58470 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58454] = 7

EsoDoom.AotBlocks[0x58470] = function(S)
        -- 0x00058470 ADDI
        S.R13 = BitAnd((S.R10 + (-11)), 0xFFFFFFFF)
        -- 0x00058474 BGEU
        if S.R9 >= S.R19 then S.pc = 0x584b4 else S.pc = 0x58478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58470] = 2

EsoDoom.AotBlocks[0x58478] = function(S)
        -- 0x00058478 LW
        S.R15 = S.mem[(S.R8 + (-8))] or 0
        -- 0x0005847c BEQ
        if S.R13 == S.R0 then S.pc = 0x584d4 else S.pc = 0x58480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58478] = 2

EsoDoom.AotBlocks[0x58480] = function(S)
        -- 0x00058480 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x00058484 SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x00058488 SRL
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x0005848c OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R12), 0xFFFFFFFF)
        -- 0x00058490 LUI
        S.R10 = 0x3ff00000
        -- 0x00058494 ADDI
        S.R11 = BitAnd((S.R8 + (-8)), 0xFFFFFFFF)
        -- 0x00058498 SLL
        S.R15 = BitAnd((S.R15 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x0005849c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R10), 0xFFFFFFFF)
        -- 0x000584a0 BGEU
        if S.R9 >= S.R11 then S.pc = 0x584dc else S.pc = 0x584a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58480] = 9

EsoDoom.AotBlocks[0x584a4] = function(S)
        -- 0x000584a4 LW
        S.R11 = S.mem[(S.R8 + (-12))] or 0
        -- 0x000584a8 SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x000584ac OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000584b0 JAL
        S.pc = 0x584dc
        return
end
EsoDoom.AotBlockInsnCounts[0x584a4] = 4

EsoDoom.AotBlocks[0x584b4] = function(S)
        -- 0x000584b4 ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x000584b8 BEQ
        if S.R10 == S.R15 then S.pc = 0x584d0 else S.pc = 0x584bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x584b4] = 2

EsoDoom.AotBlocks[0x584bc] = function(S)
        -- 0x000584bc LUI
        S.R15 = 0x3ff00000
        -- 0x000584c0 SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R13 % 0x20)), 0xFFFFFFFF)
        -- 0x000584c4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000584c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584cc JAL
        S.pc = 0x584dc
        return
end
EsoDoom.AotBlockInsnCounts[0x584bc] = 5

EsoDoom.AotBlocks[0x584d0] = function(S)
        -- 0x000584d0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000584d4 LUI
        S.R14 = 0x3ff00000
        -- 0x000584d8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x000584dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000584e0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000584e4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000584e8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000584ec FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584f0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000584f4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000584f8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000584fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584d0] = 13

EsoDoom.AotBlocks[0x584d4] = function(S)
        -- 0x000584d4 LUI
        S.R14 = 0x3ff00000
        -- 0x000584d8 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x000584dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000584e0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000584e4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000584e8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000584ec FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584f0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000584f4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000584f8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000584fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584d4] = 12

EsoDoom.AotBlocks[0x584dc] = function(S)
        -- 0x000584dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000584e0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000584e4 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000584e8 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000584ec FLD
        S.fpu.fld(10, S.R2 + (8))
        -- 0x000584f0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000584f4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000584f8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000584fc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00058500 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x584dc] = 10

EsoDoom.AotBlocks[0x58504] = function(S)
        -- 0x00058504 ADDI
        S.R14 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00058508 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x0005850c LUI
        S.R15 = 0x3ff00000
        -- 0x00058510 SRL
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R18, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00058514 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00058518 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005851c BGEU
        if S.R9 >= S.R19 then S.pc = 0x58528 else S.pc = 0x58520 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58504] = 7

EsoDoom.AotBlocks[0x58520] = function(S)
        -- 0x00058520 LW
        S.R15 = S.mem[(S.R8 + (-8))] or 0
        -- 0x00058524 SRL
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, S.R14 % 0x20), 0xFFFFFFFF)
        -- 0x00058528 ADDI
        S.R10 = BitAnd((S.R10 + (21)), 0xFFFFFFFF)
        -- 0x0005852c SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00058530 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00058534 JAL
        S.pc = 0x584dc
        return
end
EsoDoom.AotBlockInsnCounts[0x58520] = 6

EsoDoom.AotBlocks[0x58528] = function(S)
        -- 0x00058528 ADDI
        S.R10 = BitAnd((S.R10 + (21)), 0xFFFFFFFF)
        -- 0x0005852c SLL
        S.R18 = BitAnd((S.R18 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x00058530 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00058534 JAL
        S.pc = 0x584dc
        return
end
EsoDoom.AotBlockInsnCounts[0x58528] = 4

EsoDoom.AotBlocks[0x58538] = function(S)
        -- 0x00058538 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005853c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00058540 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x00058544 ADDI
        S.R21 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058548 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005854c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00058550 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00058554 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00058558 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005855c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00058560 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00058564 LW
        S.R18 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058568 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005856c ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058570 JAL
        S.R1 = 0x58574
        S.pc = 0x57540
        return
end
EsoDoom.AotBlockInsnCounts[0x58538] = 15

EsoDoom.AotBlocks[0x58574] = function(S)
        -- 0x00058574 BEQ
        if S.R10 == S.R0 then S.pc = 0x5866c else S.pc = 0x58578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58574] = 1

EsoDoom.AotBlocks[0x58578] = function(S)
        -- 0x00058578 LUI
        S.R14 = 0x100000
        -- 0x0005857c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R19, 20), 0xFFFFFFFF)
        -- 0x00058580 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00058584 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0x7ff)
        -- 0x00058588 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005858c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R19)
        -- 0x00058590 BEQ
        if S.R8 == S.R0 then S.pc = 0x58598 else S.pc = 0x58594 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58578] = 7

EsoDoom.AotBlocks[0x58594] = function(S)
        -- 0x00058594 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00058598 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005859c BNE
        if S.R18 ~= S.R0 then S.pc = 0x58600 else S.pc = 0x585a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58594] = 3

EsoDoom.AotBlocks[0x58598] = function(S)
        -- 0x00058598 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005859c BNE
        if S.R18 ~= S.R0 then S.pc = 0x58600 else S.pc = 0x585a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58598] = 2

EsoDoom.AotBlocks[0x585a0] = function(S)
        -- 0x000585a0 ADDI
        S.R10 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x000585a4 JAL
        S.R1 = 0x585a8
        S.pc = 0x5793c
        return
end
EsoDoom.AotBlockInsnCounts[0x585a0] = 2

EsoDoom.AotBlocks[0x585a8] = function(S)
        -- 0x000585a8 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x000585ac ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000585b0 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x000585b4 SW
        S.mem[(S.R9 + (20))] = S.R13
        -- 0x000585b8 ADDI
        S.R14 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x000585bc BEQ
        if S.R8 == S.R0 then S.pc = 0x58648 else S.pc = 0x585c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585a8] = 6

EsoDoom.AotBlocks[0x585c0] = function(S)
        -- 0x000585c0 ADDI
        S.R8 = BitAnd((S.R8 + (-1075)), 0xFFFFFFFF)
        -- 0x000585c4 ADD
        S.R8 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x000585c8 ADDI
        S.R15 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x000585cc SW
        S.mem[(S.R21 + (0))] = S.R8
        -- 0x000585d0 SUB
        S.R10 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000585d4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000585d8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000585dc SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x000585e0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000585e4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000585e8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000585ec LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000585f4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000585f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000585fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585c0] = 16

EsoDoom.AotBlocks[0x585d4] = function(S)
        -- 0x000585d4 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x000585d8 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x000585dc SW
        S.mem[(S.R20 + (0))] = S.R10
        -- 0x000585e0 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x000585e4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x000585e8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x000585ec LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x000585f0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000585f4 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x000585f8 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x000585fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x585d4] = 11

EsoDoom.AotBlocks[0x58600] = function(S)
        -- 0x00058600 ADDI
        S.R10 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00058604 SW
        S.mem[(S.R2 + (24))] = S.R18
        -- 0x00058608 JAL
        S.R1 = 0x5860c
        S.pc = 0x5793c
        return
end
EsoDoom.AotBlockInsnCounts[0x58600] = 3

EsoDoom.AotBlocks[0x5860c] = function(S)
        -- 0x0005860c LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x00058610 LW
        S.R12 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058614 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058618 BEQ
        if S.R10 == S.R0 then S.pc = 0x58630 else S.pc = 0x5861c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5860c] = 4

EsoDoom.AotBlocks[0x5861c] = function(S)
        -- 0x0005861c ADDI
        S.R15 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00058620 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00058624 SLL
        S.R15 = BitAnd((S.R13 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x00058628 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x0005862c SRL
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, S.R10 % 0x20), 0xFFFFFFFF)
        -- 0x00058630 SLTU
        S.R18 = (S.R0 < S.R13) and 1 or 0
        -- 0x00058634 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00058638 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x0005863c SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x00058640 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058644 BNE
        if S.R8 ~= S.R0 then S.pc = 0x585c0 else S.pc = 0x58648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5861c] = 11

EsoDoom.AotBlocks[0x58630] = function(S)
        -- 0x00058630 SLTU
        S.R18 = (S.R0 < S.R13) and 1 or 0
        -- 0x00058634 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00058638 SW
        S.mem[(S.R9 + (20))] = S.R12
        -- 0x0005863c SW
        S.mem[(S.R9 + (24))] = S.R13
        -- 0x00058640 SW
        S.mem[(S.R9 + (16))] = S.R18
        -- 0x00058644 BNE
        if S.R8 ~= S.R0 then S.pc = 0x585c0 else S.pc = 0x58648 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58630] = 6

EsoDoom.AotBlocks[0x58648] = function(S)
        -- 0x00058648 SLLI
        S.R13 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x0005864c ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00058650 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x00058654 ADDI
        S.R14 = BitAnd((S.R14 + (-1074)), 0xFFFFFFFF)
        -- 0x00058658 SW
        S.mem[(S.R21 + (0))] = S.R14
        -- 0x0005865c JAL
        S.R1 = 0x58660
        S.pc = 0x578b0
        return
end
EsoDoom.AotBlockInsnCounts[0x58648] = 6

EsoDoom.AotBlocks[0x58660] = function(S)
        -- 0x00058660 SLLI
        S.R15 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00058664 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00058668 JAL
        S.pc = 0x585d4
        return
end
EsoDoom.AotBlockInsnCounts[0x58660] = 3

EsoDoom.AotBlocks[0x5866c] = function(S)
        -- 0x0005866c AUIPC
        S.R13 = 0x6a66c
        -- 0x00058670 ADDI
        S.R13 = BitAnd((S.R13 + (364)), 0xFFFFFFFF)
        -- 0x00058674 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058678 ADDI
        S.R11 = BitAnd((S.R0 + (783)), 0xFFFFFFFF)
        -- 0x0005867c AUIPC
        S.R10 = 0x6a67c
        -- 0x00058680 ADDI
        S.R10 = BitAnd((S.R10 + (752)), 0xFFFFFFFF)
        -- 0x00058684 JAL
        S.R1 = 0x58688
        S.pc = 0x5e264
        return
end
EsoDoom.AotBlockInsnCounts[0x5866c] = 7

EsoDoom.AotBlocks[0x58688] = function(S)
        -- 0x00058688 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0005868c SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00058690 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058694 ADDI
        S.R11 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x00058698 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0005869c SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x000586a0 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x000586a4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000586a8 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x000586ac JAL
        S.R1 = 0x586b0
        S.pc = 0x5841c
        return
end
EsoDoom.AotBlockInsnCounts[0x58688] = 10

EsoDoom.AotBlocks[0x586b0] = function(S)
        -- 0x000586b0 FSD
        S.fpu.fsd(10, S.R2 + (0))
        -- 0x000586b4 LW
        S.R15 = S.mem[(S.R2 + (0))] or 0
        -- 0x000586b8 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x000586bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000586c0 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000586c4 JAL
        S.R1 = 0x586c8
        S.pc = 0x5841c
        return
end
EsoDoom.AotBlockInsnCounts[0x586b0] = 6

EsoDoom.AotBlocks[0x586c8] = function(S)
        -- 0x000586c8 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x000586cc LW
        S.R15 = S.mem[(S.R9 + (16))] or 0
        -- 0x000586d0 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x000586d4 LW
        S.R13 = S.mem[(S.R2 + (28))] or 0
        -- 0x000586d8 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000586dc SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000586e0 SUB
        S.R14 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x000586e4 FSD
        S.fpu.fsd(10, S.R2 + (8))
        -- 0x000586e8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000586ec LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x000586f0 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58730 else S.pc = 0x586f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x586c8] = 11

EsoDoom.AotBlocks[0x586f4] = function(S)
        -- 0x000586f4 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x000586f8 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x000586fc SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00058700 ADD
        S.R19 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00058704 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x00058708 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0005870c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00058710 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00058714 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00058718 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005871c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058720 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058724 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x00058728 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005872c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x586f4] = 15

EsoDoom.AotBlocks[0x58704] = function(S)
        -- 0x00058704 SW
        S.mem[(S.R2 + (4))] = S.R19
        -- 0x00058708 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0005870c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00058710 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00058714 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00058718 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005871c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058720 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058724 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x00058728 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005872c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58704] = 11

EsoDoom.AotBlocks[0x58708] = function(S)
        -- 0x00058708 FLD
        S.fpu.fld(15, S.R2 + (0))
        -- 0x0005870c FLD
        S.fpu.fld(14, S.R2 + (8))
        -- 0x00058710 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00058714 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00058718 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005871c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058720 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00058724 OP_FP
        S.fpu.op_fp(10, 7, 15, 14, 13)
        -- 0x00058728 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0005872c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58708] = 10

EsoDoom.AotBlocks[0x58730] = function(S)
        -- 0x00058730 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00058734 SLLI
        S.R15 = BitAnd((S.R15 * 1048576), 0xFFFFFFFF)
        -- 0x00058738 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0005873c SUB
        S.R13 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00058740 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00058744 JAL
        S.pc = 0x58708
        return
end
EsoDoom.AotBlockInsnCounts[0x58730] = 6

EsoDoom.AotBlocks[0x58748] = function(S)
        -- 0x00058748 LW
        S.R13 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005874c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00058750 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x00058754 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00058758 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0005875c ADDI
        S.R15 = BitAnd((S.R12 + (20)), 0xFFFFFFFF)
        -- 0x00058760 SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00058764 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00058768 ADD
        S.R11 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0005876c BGEU
        if S.R15 >= S.R13 then S.pc = 0x5879c else S.pc = 0x58770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58748] = 10

EsoDoom.AotBlocks[0x58770] = function(S)
        -- 0x00058770 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058774 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058778 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005877c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00058780 SW
        S.mem[(S.R14 + (-4))] = S.R16
        -- 0x00058784 BLTU
        if S.R15 < S.R13 then S.pc = 0x58774 else S.pc = 0x58788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58770] = 6

EsoDoom.AotBlocks[0x58774] = function(S)
        -- 0x00058774 LW
        S.R16 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058778 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005877c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00058780 SW
        S.mem[(S.R14 + (-4))] = S.R16
        -- 0x00058784 BLTU
        if S.R15 < S.R13 then S.pc = 0x58774 else S.pc = 0x58788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58774] = 5

EsoDoom.AotBlocks[0x58788] = function(S)
        -- 0x00058788 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0005878c ADDI
        S.R13 = BitAnd((S.R13 + (-21)), 0xFFFFFFFF)
        -- 0x00058790 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xfffffffc)
        -- 0x00058794 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x00058798 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0005879c BGEU
        if S.R10 >= S.R11 then S.pc = 0x587ac else S.pc = 0x587a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58788] = 6

EsoDoom.AotBlocks[0x5879c] = function(S)
        -- 0x0005879c BGEU
        if S.R10 >= S.R11 then S.pc = 0x587ac else S.pc = 0x587a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5879c] = 1

EsoDoom.AotBlocks[0x587a0] = function(S)
        -- 0x000587a0 ADDI
        S.R10 = BitAnd((S.R10 + (4)), 0xFFFFFFFF)
        -- 0x000587a4 SW
        S.mem[(S.R10 + (-4))] = S.R0
        -- 0x000587a8 BLTU
        if S.R10 < S.R11 then S.pc = 0x587a0 else S.pc = 0x587ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x587a0] = 3

EsoDoom.AotBlocks[0x587ac] = function(S)
        -- 0x000587ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587ac] = 1

EsoDoom.AotBlocks[0x587b0] = function(S)
        -- 0x000587b0 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x000587b4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 5), 0xFFFFFFFF)
        -- 0x000587b8 ADDI
        S.R13 = BitAnd((S.R10 + (20)), 0xFFFFFFFF)
        -- 0x000587bc BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x587e0 else S.pc = 0x587c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x587b0] = 4

EsoDoom.AotBlocks[0x587c0] = function(S)
        -- 0x000587c0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000587c4 ADD
        S.R15 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000587c8 BGEU
        if S.R13 >= S.R15 then S.pc = 0x5880c else S.pc = 0x587cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x587c0] = 3

EsoDoom.AotBlocks[0x587c8] = function(S)
        -- 0x000587c8 BGEU
        if S.R13 >= S.R15 then S.pc = 0x5880c else S.pc = 0x587cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x587c8] = 1

EsoDoom.AotBlocks[0x587cc] = function(S)
        -- 0x000587cc LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x000587d0 ADDI
        S.R15 = BitAnd((S.R15 + (-4)), 0xFFFFFFFF)
        -- 0x000587d4 BEQ
        if S.R14 == S.R0 then S.pc = 0x587c8 else S.pc = 0x587d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587cc] = 3

EsoDoom.AotBlocks[0x587d8] = function(S)
        -- 0x000587d8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000587dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587d8] = 2

EsoDoom.AotBlocks[0x587e0] = function(S)
        -- 0x000587e0 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000587e4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000587e8 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x587c8 else S.pc = 0x587ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x587e0] = 3

EsoDoom.AotBlocks[0x587ec] = function(S)
        -- 0x000587ec ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1f)
        -- 0x000587f0 BEQ
        if S.R11 == S.R0 then S.pc = 0x587c8 else S.pc = 0x587f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587ec] = 2

EsoDoom.AotBlocks[0x587f4] = function(S)
        -- 0x000587f4 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000587f8 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000587fc SRL
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, S.R11 % 0x20), 0xFFFFFFFF)
        -- 0x00058800 SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R11 % 0x20)), 0xFFFFFFFF)
        -- 0x00058804 BEQ
        if S.R12 == S.R14 then S.pc = 0x587c8 else S.pc = 0x58808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x587f4] = 5

EsoDoom.AotBlocks[0x58808] = function(S)
        -- 0x00058808 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58808] = 1

EsoDoom.AotBlocks[0x5880c] = function(S)
        -- 0x0005880c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058810 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5880c] = 2

EsoDoom.AotBlocks[0x58814] = function(S)
        -- 0x00058814 BEQ
        if S.R11 == S.R0 then S.pc = 0x5883c else S.pc = 0x58818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58814] = 1

EsoDoom.AotBlocks[0x58818] = function(S)
        -- 0x00058818 ADDI
        S.R15 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x0005881c BLTU
        if S.R15 < S.R12 then S.pc = 0x5882c else S.pc = 0x58820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58818] = 2

EsoDoom.AotBlocks[0x58820] = function(S)
        -- 0x00058820 SB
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
        -- 0x00058824 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058828 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58820] = 3

EsoDoom.AotBlocks[0x5882c] = function(S)
        -- 0x0005882c ADDI
        S.R15 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x00058830 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00058834 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00058838 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5882c] = 4

EsoDoom.AotBlocks[0x5883c] = function(S)
        -- 0x0005883c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058840 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5883c] = 2

EsoDoom.AotBlocks[0x58844] = function(S)
        -- 0x00058844 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00058848 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0005884c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00058850 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00058854 BEQ
        if S.R13 == S.R0 then S.pc = 0x5888c else S.pc = 0x58858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58844] = 5

EsoDoom.AotBlocks[0x58858] = function(S)
        -- 0x00058858 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0005885c AUIPC
        S.R15 = 0x49185c
        -- 0x00058860 LW
        S.R15 = S.mem[(S.R15 + (-1436))] or 0
        -- 0x00058864 BEQ
        if S.R11 == S.R0 then S.pc = 0x588a0 else S.pc = 0x58868 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58858] = 4

EsoDoom.AotBlocks[0x58868] = function(S)
        -- 0x00058868 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005886c JALR
        do local t = S.R15 + (0); S.R1 = 0x58870; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58868] = 2

EsoDoom.AotBlocks[0x5888c] = function(S)
        -- 0x0005888c ADDI
        S.R13 = BitAnd((S.R10 + (260)), 0xFFFFFFFF)
        -- 0x00058890 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x00058894 AUIPC
        S.R15 = 0x491894
        -- 0x00058898 LW
        S.R15 = S.mem[(S.R15 + (-1492))] or 0
        -- 0x0005889c BNE
        if S.R11 ~= S.R0 then S.pc = 0x58868 else S.pc = 0x588a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5888c] = 5

EsoDoom.AotBlocks[0x588a0] = function(S)
        -- 0x000588a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000588a4 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x000588a8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000588ac JALR
        do local t = S.R15 + (0); S.R1 = 0x588b0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x588a0] = 4

EsoDoom.AotBlocks[0x588d8] = function(S)
        -- 0x000588d8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000588dc ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000588e0 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000588e4 JAL
        S.pc = 0x5ee88
        return
end
EsoDoom.AotBlockInsnCounts[0x588d8] = 4

EsoDoom.AotBlocks[0x588e8] = function(S)
        -- 0x000588e8 ADDI
        S.R2 = BitAnd((S.R2 + (-416)), 0xFFFFFFFF)
        -- 0x000588ec SW
        S.mem[(S.R2 + (412))] = S.R1
        -- 0x000588f0 SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x000588f4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x000588f8 SW
        S.mem[(S.R2 + (408))] = S.R8
        -- 0x000588fc SW
        S.mem[(S.R2 + (400))] = S.R18
        -- 0x00058900 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00058904 SW
        S.mem[(S.R2 + (364))] = S.R27
        -- 0x00058908 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005890c ADDI
        S.R27 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058910 JAL
        S.R1 = 0x58914
        S.pc = 0x542a4
        return
end
EsoDoom.AotBlockInsnCounts[0x588e8] = 11

EsoDoom.AotBlocks[0x58914] = function(S)
        -- 0x00058914 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00058918 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005891c SW
        S.mem[(S.R2 + (56))] = S.R15
        -- 0x00058920 JAL
        S.R1 = 0x58924
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x58914] = 4

EsoDoom.AotBlocks[0x58924] = function(S)
        -- 0x00058924 SW
        S.mem[(S.R2 + (52))] = S.R10
        -- 0x00058928 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005892c ADDI
        S.R10 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x00058930 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058934 JAL
        S.R1 = 0x58938
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x58924] = 5

EsoDoom.AotBlocks[0x58938] = function(S)
        -- 0x00058938 LHU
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
        -- 0x0005893c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x00058940 BEQ
        if S.R15 == S.R0 then S.pc = 0x58950 else S.pc = 0x58944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58938] = 3

EsoDoom.AotBlocks[0x58944] = function(S)
        -- 0x00058944 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00058948 BNE
        if S.R15 ~= S.R0 then S.pc = 0x58950 else S.pc = 0x5894c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58944] = 2

EsoDoom.AotBlocks[0x5894c] = function(S)
        -- 0x0005894c JAL
        S.pc = 0x5a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x5894c] = 1

EsoDoom.AotBlocks[0x58950] = function(S)
        -- 0x00058950 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x00058954 SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x00058958 SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0005895c SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x00058960 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x00058964 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x00058968 SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0005896c SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x00058970 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x00058974 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058978 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x0005897c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058980 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058984 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058988 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x0005898c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058990 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058994 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058998 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x0005899c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x000589a0 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x000589a4 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x000589a8 AUIPC
        S.R19 = 0x4919a8
        -- 0x000589ac ADDI
        S.R19 = BitAnd((S.R19 + (-1992)), 0xFFFFFFFF)
        -- 0x000589b0 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x000589b4 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000589b8 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x000589bc LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x000589c0 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x000589c4 JAL
        S.R1 = 0x589c8
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x58950] = 30

EsoDoom.AotBlocks[0x58974] = function(S)
        -- 0x00058974 ADDI
        S.R23 = BitAnd((S.R2 + (188)), 0xFFFFFFFF)
        -- 0x00058978 SW
        S.mem[(S.R2 + (184))] = S.R0
        -- 0x0005897c SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058980 SW
        S.mem[(S.R2 + (40))] = S.R0
        -- 0x00058984 SW
        S.mem[(S.R2 + (44))] = S.R0
        -- 0x00058988 SW
        S.mem[(S.R2 + (176))] = S.R23
        -- 0x0005898c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058990 SW
        S.mem[(S.R2 + (36))] = S.R0
        -- 0x00058994 SW
        S.mem[(S.R2 + (64))] = S.R0
        -- 0x00058998 SW
        S.mem[(S.R2 + (60))] = S.R0
        -- 0x0005899c SW
        S.mem[(S.R2 + (80))] = S.R0
        -- 0x000589a0 SW
        S.mem[(S.R2 + (76))] = S.R0
        -- 0x000589a4 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x000589a8 AUIPC
        S.R19 = 0x4919a8
        -- 0x000589ac ADDI
        S.R19 = BitAnd((S.R19 + (-1992)), 0xFFFFFFFF)
        -- 0x000589b0 ADDI
        S.R21 = BitAnd((S.R0 + (37)), 0xFFFFFFFF)
        -- 0x000589b4 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000589b8 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x000589bc LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x000589c0 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x000589c4 JAL
        S.R1 = 0x589c8
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x58974] = 21

EsoDoom.AotBlocks[0x589bc] = function(S)
        -- 0x000589bc LW
        S.R22 = S.mem[(S.R2 + (12))] or 0
        -- 0x000589c0 LW
        S.R9 = S.mem[(S.R19 + (228))] or 0
        -- 0x000589c4 JAL
        S.R1 = 0x589c8
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x589bc] = 3

EsoDoom.AotBlocks[0x589c8] = function(S)
        -- 0x000589c8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000589cc ADDI
        S.R14 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x000589d0 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000589d4 ADDI
        S.R11 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x000589d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000589dc JALR
        do local t = S.R9 + (0); S.R1 = 0x589e0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x589c8] = 6

EsoDoom.AotBlocks[0x58a10] = function(S)
        -- 0x00058a10 SB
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
        -- 0x00058a14 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00058a18 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058a1c ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058a20 ADDI
        S.R26 = BitAnd((S.R0 + (90)), 0xFFFFFFFF)
        -- 0x00058a24 AUIPC
        S.R25 = 0x47ca24
        -- 0x00058a28 ADDI
        S.R25 = BitAnd((S.R25 + (-20)), 0xFFFFFFFF)
        -- 0x00058a2c ADDI
        S.R24 = BitAnd((S.R24 + (1)), 0xFFFFFFFF)
        -- 0x00058a30 ADDI
        S.R15 = BitAnd((S.R22 + (-32)), 0xFFFFFFFF)
        -- 0x00058a34 BLTU
        if S.R26 < S.R15 then S.pc = 0x58a80 else S.pc = 0x58a38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a10] = 10

EsoDoom.AotBlocks[0x58a38] = function(S)
        -- 0x00058a38 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00058a3c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00058a40 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058a44 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00058a48 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a38] = 5

EsoDoom.AotBlocks[0x58a40] = function(S)
        -- 0x00058a40 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00058a44 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00058a48 JALR
        do local t = S.R15 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a40] = 3

EsoDoom.AotBlocks[0x58a80] = function(S)
        -- 0x00058a80 SW
        S.mem[(S.R2 + (12))] = S.R24
        -- 0x00058a84 BEQ
        if S.R22 == S.R0 then S.pc = 0x58c3c else S.pc = 0x58a88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a80] = 2

EsoDoom.AotBlocks[0x58a88] = function(S)
        -- 0x00058a88 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058a8c SB
        do local a = S.R2 + (252)
          local v = S.R22; local m = a % 4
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
        -- 0x00058a90 SB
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
        -- 0x00058a94 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00058a98 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x00058a9c ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058aa0 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00058aa4 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00058aa8 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058aac ADDI
        S.R25 = BitAnd((S.R2 + (252)), 0xFFFFFFFF)
        -- 0x00058ab0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058ab4 ANDI
        S.R26 = EsoDoom.BitAnd(S.R27, 0x84)
        -- 0x00058ab8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058abc BEQ
        if S.R26 == S.R0 then S.pc = 0x59084 else S.pc = 0x58ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58a88] = 14

EsoDoom.AotBlocks[0x58ab0] = function(S)
        -- 0x00058ab0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058ab4 ANDI
        S.R26 = EsoDoom.BitAnd(S.R27, 0x84)
        -- 0x00058ab8 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00058abc BEQ
        if S.R26 == S.R0 then S.pc = 0x59084 else S.pc = 0x58ac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ab0] = 4

EsoDoom.AotBlocks[0x58ac0] = function(S)
        -- 0x00058ac0 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00058ac4 BEQ
        if S.R14 == S.R0 then S.pc = 0x58b34 else S.pc = 0x58ac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ac0] = 2

EsoDoom.AotBlocks[0x58ac8] = function(S)
        -- 0x00058ac8 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058acc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00058ad0 ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x00058ad4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00058ad8 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x00058adc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058ae0 SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x00058ae4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058ae8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058aec SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x00058af0 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058af4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058af8 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58d44 else S.pc = 0x58afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ac8] = 13

EsoDoom.AotBlocks[0x58ad0] = function(S)
        -- 0x00058ad0 ADDI
        S.R11 = BitAnd((S.R2 + (127)), 0xFFFFFFFF)
        -- 0x00058ad4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00058ad8 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x00058adc ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058ae0 SW
        S.mem[(S.R8 + (0))] = S.R11
        -- 0x00058ae4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058ae8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058aec SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x00058af0 ADDI
        S.R11 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058af4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058af8 BLT
        do local a = S.R11; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58d44 else S.pc = 0x58afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ad0] = 11

EsoDoom.AotBlocks[0x58afc] = function(S)
        -- 0x00058afc BEQ
        if S.R14 == S.R0 then S.pc = 0x58b34 else S.pc = 0x58b00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58afc] = 1

EsoDoom.AotBlocks[0x58b00] = function(S)
        -- 0x00058b00 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058b04 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00058b08 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00058b0c ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00058b10 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00058b14 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x00058b18 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00058b1c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058b20 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x00058b24 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058b28 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058b2c BGE
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b34 else S.pc = 0x58b30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b00] = 12

EsoDoom.AotBlocks[0x58b04] = function(S)
        -- 0x00058b04 ADDI
        S.R14 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x00058b08 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00058b0c ADDI
        S.R12 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x00058b10 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00058b14 ADDI
        S.R29 = BitAnd((S.R29 + (1)), 0xFFFFFFFF)
        -- 0x00058b18 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00058b1c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058b20 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x00058b24 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058b28 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058b2c BGE
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b34 else S.pc = 0x58b30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b04] = 11

EsoDoom.AotBlocks[0x58b30] = function(S)
        -- 0x00058b30 JAL
        S.pc = 0x59b04
        return
end
EsoDoom.AotBlockInsnCounts[0x58b30] = 1

EsoDoom.AotBlocks[0x58b34] = function(S)
        -- 0x00058b34 ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00058b38 BEQ
        if S.R26 == S.R14 then S.pc = 0x59894 else S.pc = 0x58b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b34] = 2

EsoDoom.AotBlocks[0x58b3c] = function(S)
        -- 0x00058b3c SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00058b40 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5909c else S.pc = 0x58b44 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b3c] = 2

EsoDoom.AotBlocks[0x58b44] = function(S)
        -- 0x00058b44 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x100)
        -- 0x00058b48 BNE
        if S.R14 ~= S.R0 then S.pc = 0x591ac else S.pc = 0x58b4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b44] = 2

EsoDoom.AotBlocks[0x58b4c] = function(S)
        -- 0x00058b4c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058b50 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00058b54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058b58 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058b5c SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00058b60 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00058b64 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058b68 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058b6c BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58e34 else S.pc = 0x58b70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b4c] = 9

EsoDoom.AotBlocks[0x58b70] = function(S)
        -- 0x00058b70 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058b74 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x4)
        -- 0x00058b78 BEQ
        if S.R6 == S.R0 then S.pc = 0x58b84 else S.pc = 0x58b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b70] = 3

EsoDoom.AotBlocks[0x58b74] = function(S)
        -- 0x00058b74 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x4)
        -- 0x00058b78 BEQ
        if S.R6 == S.R0 then S.pc = 0x58b84 else S.pc = 0x58b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b74] = 2

EsoDoom.AotBlocks[0x58b7c] = function(S)
        -- 0x00058b7c SUB
        S.R9 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x00058b80 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58e64 else S.pc = 0x58b84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b7c] = 2

EsoDoom.AotBlocks[0x58b84] = function(S)
        -- 0x00058b84 BGE
        do local a = S.R17; local b = S.R28
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b8c else S.pc = 0x58b88 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b84] = 1

EsoDoom.AotBlocks[0x58b88] = function(S)
        -- 0x00058b88 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00058b8c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058b90 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058b94 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00058b98 BNE
        if S.R12 ~= S.R0 then S.pc = 0x599b8 else S.pc = 0x58b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b88] = 5

EsoDoom.AotBlocks[0x58b8c] = function(S)
        -- 0x00058b8c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058b90 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x00058b94 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x00058b98 BNE
        if S.R12 ~= S.R0 then S.pc = 0x599b8 else S.pc = 0x58b9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b8c] = 4

EsoDoom.AotBlocks[0x58b9c] = function(S)
        -- 0x00058b9c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00058ba0 SW
        S.mem[(S.R2 + (180))] = S.R0
        -- 0x00058ba4 BEQ
        if S.R15 == S.R0 then S.pc = 0x58bb4 else S.pc = 0x58ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58b9c] = 3

EsoDoom.AotBlocks[0x58ba8] = function(S)
        -- 0x00058ba8 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x00058bac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058bb0 JAL
        S.R1 = 0x58bb4
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x58ba8] = 3

EsoDoom.AotBlocks[0x58bb4] = function(S)
        -- 0x00058bb4 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058bb8 JAL
        S.pc = 0x589bc
        return
end
EsoDoom.AotBlockInsnCounts[0x58bb4] = 2

EsoDoom.AotBlocks[0x58c3c] = function(S)
        -- 0x00058c3c LW
        S.R15 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058c40 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c48 else S.pc = 0x58c44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c3c] = 2

EsoDoom.AotBlocks[0x58c44] = function(S)
        -- 0x00058c44 JAL
        S.pc = 0x5ae1c
        return
end
EsoDoom.AotBlockInsnCounts[0x58c44] = 1

EsoDoom.AotBlocks[0x58c48] = function(S)
        -- 0x00058c48 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058c4c LHU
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
        -- 0x00058c50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x00058c54 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x00058c58 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00058c5c LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00058c60 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00058c64 LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x00058c68 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x00058c6c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00058c70 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00058c74 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00058c78 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c80 else S.pc = 0x58c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c48] = 13

EsoDoom.AotBlocks[0x58c54] = function(S)
        -- 0x00058c54 LW
        S.R9 = S.mem[(S.R2 + (404))] or 0
        -- 0x00058c58 LW
        S.R19 = S.mem[(S.R2 + (396))] or 0
        -- 0x00058c5c LW
        S.R20 = S.mem[(S.R2 + (392))] or 0
        -- 0x00058c60 LW
        S.R21 = S.mem[(S.R2 + (388))] or 0
        -- 0x00058c64 LW
        S.R22 = S.mem[(S.R2 + (384))] or 0
        -- 0x00058c68 LW
        S.R23 = S.mem[(S.R2 + (380))] or 0
        -- 0x00058c6c LW
        S.R24 = S.mem[(S.R2 + (376))] or 0
        -- 0x00058c70 LW
        S.R25 = S.mem[(S.R2 + (372))] or 0
        -- 0x00058c74 LW
        S.R26 = S.mem[(S.R2 + (368))] or 0
        -- 0x00058c78 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c80 else S.pc = 0x58c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c54] = 10

EsoDoom.AotBlocks[0x58c7c] = function(S)
        -- 0x00058c7c JAL
        S.pc = 0x5b870
        return
end
EsoDoom.AotBlockInsnCounts[0x58c7c] = 1

EsoDoom.AotBlocks[0x58c80] = function(S)
        -- 0x00058c80 LW
        S.R1 = S.mem[(S.R2 + (412))] or 0
        -- 0x00058c84 LW
        S.R8 = S.mem[(S.R2 + (408))] or 0
        -- 0x00058c88 LW
        S.R10 = S.mem[(S.R2 + (24))] or 0
        -- 0x00058c8c LW
        S.R18 = S.mem[(S.R2 + (400))] or 0
        -- 0x00058c90 LW
        S.R27 = S.mem[(S.R2 + (364))] or 0
        -- 0x00058c94 ADDI
        S.R2 = BitAnd((S.R2 + (416)), 0xFFFFFFFF)
        -- 0x00058c98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58c80] = 7

EsoDoom.AotBlocks[0x58d44] = function(S)
        -- 0x00058d44 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058d48 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058d4c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058d50 SW
        S.mem[(S.R2 + (92))] = S.R13
        -- 0x00058d54 SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x00058d58 SW
        S.mem[(S.R2 + (84))] = S.R14
        -- 0x00058d5c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00058d60 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00058d64 JAL
        S.R1 = 0x58d68
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x58d44] = 9

EsoDoom.AotBlocks[0x58d68] = function(S)
        -- 0x00058d68 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x58d6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x58d68] = 1

EsoDoom.AotBlocks[0x58d6c] = function(S)
        -- 0x00058d6c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058d70 LW
        S.R13 = S.mem[(S.R2 + (92))] or 0
        -- 0x00058d74 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x00058d78 LW
        S.R14 = S.mem[(S.R2 + (84))] or 0
        -- 0x00058d7c LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00058d80 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00058d84 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058d88 JAL
        S.pc = 0x58afc
        return
end
EsoDoom.AotBlockInsnCounts[0x58d6c] = 8

EsoDoom.AotBlocks[0x58d8c] = function(S)
        -- 0x00058d8c LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058d90 AUIPC
        S.R13 = 0x67d90
        -- 0x00058d94 ADDI
        S.R13 = BitAnd((S.R13 + (1208)), 0xFFFFFFFF)
        -- 0x00058d98 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00058d9c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00058da0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00058da4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00058da8 SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x00058dac SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058db0 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00058db4 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058db8 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058dbc BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58dc4 else S.pc = 0x58dc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58d8c] = 13

EsoDoom.AotBlocks[0x58dc0] = function(S)
        -- 0x00058dc0 JAL
        S.pc = 0x5ac60
        return
end
EsoDoom.AotBlockInsnCounts[0x58dc0] = 1

EsoDoom.AotBlocks[0x58dc4] = function(S)
        -- 0x00058dc4 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00058dc8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x00058dcc BNE
        if S.R14 ~= S.R0 then S.pc = 0x58dd4 else S.pc = 0x58dd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58dc4] = 3

EsoDoom.AotBlocks[0x58dd0] = function(S)
        -- 0x00058dd0 JAL
        S.pc = 0x5ace8
        return
end
EsoDoom.AotBlockInsnCounts[0x58dd0] = 1

EsoDoom.AotBlocks[0x58dd4] = function(S)
        -- 0x00058dd4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058dd8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00058ddc LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00058de0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00058de4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00058de8 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x00058dec SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058df0 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058df4 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00058df8 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058dfc ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058e00 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e08 else S.pc = 0x58e04 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58dd4] = 12

EsoDoom.AotBlocks[0x58e04] = function(S)
        -- 0x00058e04 JAL
        S.pc = 0x5ad20
        return
end
EsoDoom.AotBlockInsnCounts[0x58e04] = 1

EsoDoom.AotBlocks[0x58e08] = function(S)
        -- 0x00058e08 BGE
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e10 else S.pc = 0x58e0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e08] = 1

EsoDoom.AotBlocks[0x58e0c] = function(S)
        -- 0x00058e0c JAL
        S.pc = 0x5b38c
        return
end
EsoDoom.AotBlockInsnCounts[0x58e0c] = 1

EsoDoom.AotBlocks[0x58e10] = function(S)
        -- 0x00058e10 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00058e14 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00058e18 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00058e1c ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00058e20 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00058e24 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058e28 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00058e2c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058e30 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b70 else S.pc = 0x58e34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e10] = 9

EsoDoom.AotBlocks[0x58e34] = function(S)
        -- 0x00058e34 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058e38 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058e3c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058e40 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00058e44 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00058e48 JAL
        S.R1 = 0x58e4c
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x58e34] = 6

EsoDoom.AotBlocks[0x58e4c] = function(S)
        -- 0x00058e4c BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x58e50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e4c] = 1

EsoDoom.AotBlocks[0x58e50] = function(S)
        -- 0x00058e50 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058e54 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058e58 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058e5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058e60 JAL
        S.pc = 0x58b74
        return
end
EsoDoom.AotBlockInsnCounts[0x58e50] = 5

EsoDoom.AotBlocks[0x58e64] = function(S)
        -- 0x00058e64 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00058e68 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058e6c AUIPC
        S.R30 = 0x47ce6c
        -- 0x00058e70 ADDI
        S.R30 = BitAnd((S.R30 + (-736)), 0xFFFFFFFF)
        -- 0x00058e74 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58eec else S.pc = 0x58e78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e64] = 5

EsoDoom.AotBlocks[0x58e78] = function(S)
        -- 0x00058e78 ADDI
        S.R26 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058e7c ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00058e80 ADDI
        S.R27 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00058e84 AUIPC
        S.R24 = 0x47ce84
        -- 0x00058e88 ADDI
        S.R24 = BitAnd((S.R24 + (-760)), 0xFFFFFFFF)
        -- 0x00058e8c JAL
        S.pc = 0x58e98
        return
end
EsoDoom.AotBlockInsnCounts[0x58e78] = 6

EsoDoom.AotBlocks[0x58e90] = function(S)
        -- 0x00058e90 ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00058e94 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58ee0 else S.pc = 0x58e98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e90] = 2

EsoDoom.AotBlocks[0x58e98] = function(S)
        -- 0x00058e98 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00058e9c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058ea0 SW
        S.mem[(S.R8 + (0))] = S.R24
        -- 0x00058ea4 SW
        S.mem[(S.R8 + (4))] = S.R22
        -- 0x00058ea8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058eac SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058eb0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00058eb4 BGE
        do local a = S.R26; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58e90 else S.pc = 0x58eb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58e98] = 8

EsoDoom.AotBlocks[0x58eb8] = function(S)
        -- 0x00058eb8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058ebc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058ec0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058ec4 JAL
        S.R1 = 0x58ec8
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x58eb8] = 4

EsoDoom.AotBlocks[0x58ec8] = function(S)
        -- 0x00058ec8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x58ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ec8] = 1

EsoDoom.AotBlocks[0x58ecc] = function(S)
        -- 0x00058ecc ADDI
        S.R9 = BitAnd((S.R9 + (-16)), 0xFFFFFFFF)
        -- 0x00058ed0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058ed4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00058ed8 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00058edc BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x58e98 else S.pc = 0x58ee0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ecc] = 5

EsoDoom.AotBlocks[0x58ee0] = function(S)
        -- 0x00058ee0 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00058ee4 ADDI
        S.R28 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00058ee8 ADDI
        S.R30 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00058eec ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00058ef0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058ef4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058ef8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058efc SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00058f00 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00058f04 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058f08 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b84 else S.pc = 0x58f0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58ee0] = 11

EsoDoom.AotBlocks[0x58eec] = function(S)
        -- 0x00058eec ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00058ef0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00058ef4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00058ef8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00058efc SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00058f00 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00058f04 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00058f08 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b84 else S.pc = 0x58f0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x58eec] = 8

EsoDoom.AotBlocks[0x58f0c] = function(S)
        -- 0x00058f0c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00058f10 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00058f14 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00058f18 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00058f1c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00058f20 JAL
        S.R1 = 0x58f24
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x58f0c] = 6

EsoDoom.AotBlocks[0x58f24] = function(S)
        -- 0x00058f24 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x58f28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x58f24] = 1

EsoDoom.AotBlocks[0x58f28] = function(S)
        -- 0x00058f28 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00058f2c LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00058f30 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00058f34 JAL
        S.pc = 0x58b84
        return
end
EsoDoom.AotBlockInsnCounts[0x58f28] = 4

EsoDoom.AotBlocks[0x59084] = function(S)
        -- 0x00059084 SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x00059088 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59e9c else S.pc = 0x5908c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59084] = 2

EsoDoom.AotBlocks[0x5908c] = function(S)
        -- 0x0005908c LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00059090 BNE
        if S.R14 ~= S.R0 then S.pc = 0x58ac8 else S.pc = 0x59094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5908c] = 2

EsoDoom.AotBlocks[0x59094] = function(S)
        -- 0x00059094 SUB
        S.R9 = BitAnd((S.R9 - S.R13), 0xFFFFFFFF)
        -- 0x00059098 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b44 else S.pc = 0x5909c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59094] = 2

EsoDoom.AotBlocks[0x5909c] = function(S)
        -- 0x0005909c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x000590a0 AUIPC
        S.R26 = 0x47d0a0
        -- 0x000590a4 ADDI
        S.R26 = BitAnd((S.R26 + (-1316)), 0xFFFFFFFF)
        -- 0x000590a8 BGE
        do local a = S.R20; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59144 else S.pc = 0x590ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5909c] = 4

EsoDoom.AotBlocks[0x590ac] = function(S)
        -- 0x000590ac ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000590b0 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000590b4 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000590b8 ADDI
        S.R24 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x000590bc SW
        S.mem[(S.R2 + (68))] = S.R31
        -- 0x000590c0 SW
        S.mem[(S.R2 + (72))] = S.R28
        -- 0x000590c4 AUIPC
        S.R9 = 0x47d0c4
        -- 0x000590c8 ADDI
        S.R9 = BitAnd((S.R9 + (-1352)), 0xFFFFFFFF)
        -- 0x000590cc ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000590d0 JAL
        S.pc = 0x590dc
        return
end
EsoDoom.AotBlockInsnCounts[0x590ac] = 10

EsoDoom.AotBlocks[0x590d4] = function(S)
        -- 0x000590d4 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000590d8 BGE
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59128 else S.pc = 0x590dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x590d4] = 2

EsoDoom.AotBlocks[0x590dc] = function(S)
        -- 0x000590dc ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000590e0 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000590e4 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x000590e8 SW
        S.mem[(S.R15 + (4))] = S.R20
        -- 0x000590ec SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000590f0 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x000590f4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000590f8 BGE
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x590d4 else S.pc = 0x590fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x590dc] = 8

EsoDoom.AotBlocks[0x590fc] = function(S)
        -- 0x000590fc LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059100 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059104 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059108 JAL
        S.R1 = 0x5910c
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x590fc] = 4

EsoDoom.AotBlocks[0x5910c] = function(S)
        -- 0x0005910c BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5910c] = 1

EsoDoom.AotBlocks[0x59110] = function(S)
        -- 0x00059110 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00059114 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059118 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005911c ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059120 ADDI
        S.R29 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059124 BLT
        do local a = S.R20; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x590dc else S.pc = 0x59128 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59110] = 6

EsoDoom.AotBlocks[0x59128] = function(S)
        -- 0x00059128 LW
        S.R31 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005912c LW
        S.R28 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059130 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00059134 ADDI
        S.R17 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00059138 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005913c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059140 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00059144 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059148 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005914c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059150 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059154 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059158 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005915c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059160 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059164 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b44 else S.pc = 0x59168 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59128] = 16

EsoDoom.AotBlocks[0x59144] = function(S)
        -- 0x00059144 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059148 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005914c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059150 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059154 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059158 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005915c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059160 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059164 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b44 else S.pc = 0x59168 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59144] = 9

EsoDoom.AotBlocks[0x59168] = function(S)
        -- 0x00059168 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005916c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059170 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059174 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059178 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005917c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059180 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059184 JAL
        S.R1 = 0x59188
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59168] = 8

EsoDoom.AotBlocks[0x59188] = function(S)
        -- 0x00059188 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5918c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59188] = 1

EsoDoom.AotBlocks[0x5918c] = function(S)
        -- 0x0005918c ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x100)
        -- 0x00059190 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059194 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059198 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005919c LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x000591a0 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x000591a4 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000591a8 BEQ
        if S.R14 == S.R0 then S.pc = 0x58b4c else S.pc = 0x591ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5918c] = 8

EsoDoom.AotBlocks[0x591ac] = function(S)
        -- 0x000591ac ADDI
        S.R14 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x000591b0 BGE
        do local a = S.R14; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59a04 else S.pc = 0x591b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591ac] = 2

EsoDoom.AotBlocks[0x591b4] = function(S)
        -- 0x000591b4 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x000591b8 FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x000591bc OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x000591c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x59ba8 else S.pc = 0x591c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x591b4] = 4

EsoDoom.AotBlocks[0x591c4] = function(S)
        -- 0x000591c4 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x000591c8 AUIPC
        S.R14 = 0x681c8
        -- 0x000591cc ADDI
        S.R14 = BitAnd((S.R14 + (128)), 0xFFFFFFFF)
        -- 0x000591d0 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x000591d4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000591d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000591dc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000591e0 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x000591e4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000591e8 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x000591ec ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000591f0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x000591f4 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x591fc else S.pc = 0x591f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591c4] = 13

EsoDoom.AotBlocks[0x591f8] = function(S)
        -- 0x000591f8 JAL
        S.pc = 0x5a854
        return
end
EsoDoom.AotBlockInsnCounts[0x591f8] = 1

EsoDoom.AotBlocks[0x591fc] = function(S)
        -- 0x000591fc LW
        S.R15 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059200 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059204 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59f94 else S.pc = 0x59208 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x591fc] = 3

EsoDoom.AotBlocks[0x59208] = function(S)
        -- 0x00059208 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005920c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059210 LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059214 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00059218 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005921c SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059220 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00059224 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059228 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005922c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059230 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059234 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5923c else S.pc = 0x59238 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59208] = 12

EsoDoom.AotBlocks[0x59238] = function(S)
        -- 0x00059238 JAL
        S.pc = 0x5a45c
        return
end
EsoDoom.AotBlockInsnCounts[0x59238] = 1

EsoDoom.AotBlocks[0x5923c] = function(S)
        -- 0x0005923c LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059240 ADDI
        S.R9 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00059244 BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b74 else S.pc = 0x59248 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5923c] = 3

EsoDoom.AotBlocks[0x59248] = function(S)
        -- 0x00059248 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005924c LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059250 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59258 else S.pc = 0x59254 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59248] = 3

EsoDoom.AotBlocks[0x59254] = function(S)
        -- 0x00059254 JAL
        S.pc = 0x5b740
        return
end
EsoDoom.AotBlockInsnCounts[0x59254] = 1

EsoDoom.AotBlocks[0x59258] = function(S)
        -- 0x00059258 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005925c ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059260 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059264 ADDI
        S.R8 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059268 AUIPC
        S.R25 = 0x47d268
        -- 0x0005926c ADDI
        S.R25 = BitAnd((S.R25 + (-1772)), 0xFFFFFFFF)
        -- 0x00059270 ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059274 JAL
        S.pc = 0x59284
        return
end
EsoDoom.AotBlockInsnCounts[0x59258] = 8

EsoDoom.AotBlocks[0x59278] = function(S)
        -- 0x00059278 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x0005927c BLT
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59284 else S.pc = 0x59280 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59278] = 2

EsoDoom.AotBlocks[0x59280] = function(S)
        -- 0x00059280 JAL
        S.pc = 0x5a9b0
        return
end
EsoDoom.AotBlockInsnCounts[0x59280] = 1

EsoDoom.AotBlocks[0x59284] = function(S)
        -- 0x00059284 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059288 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005928c SW
        S.mem[(S.R14 + (0))] = S.R25
        -- 0x00059290 SW
        S.mem[(S.R14 + (4))] = S.R22
        -- 0x00059294 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059298 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005929c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x000592a0 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59278 else S.pc = 0x592a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59284] = 8

EsoDoom.AotBlocks[0x59298] = function(S)
        -- 0x00059298 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005929c ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x000592a0 BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59278 else S.pc = 0x592a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59298] = 3

EsoDoom.AotBlocks[0x592a4] = function(S)
        -- 0x000592a4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000592a8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000592ac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000592b0 JAL
        S.R1 = 0x592b4
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x592a4] = 4

EsoDoom.AotBlocks[0x592b4] = function(S)
        -- 0x000592b4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x592b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x592b4] = 1

EsoDoom.AotBlocks[0x592b8] = function(S)
        -- 0x000592b8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000592bc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x000592c0 ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000592c4 JAL
        S.pc = 0x59278
        return
end
EsoDoom.AotBlockInsnCounts[0x592b8] = 4

EsoDoom.AotBlocks[0x5934c] = function(S)
        -- 0x0005934c BNE
        if S.R31 ~= S.R0 then S.pc = 0x59354 else S.pc = 0x59350 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5934c] = 1

EsoDoom.AotBlocks[0x59350] = function(S)
        -- 0x00059350 JAL
        S.pc = 0x5b928
        return
end
EsoDoom.AotBlockInsnCounts[0x59350] = 1

EsoDoom.AotBlocks[0x59354] = function(S)
        -- 0x00059354 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059358 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005935c ANDI
        S.R26 = EsoDoom.BitAnd(S.R27, 0x84)
        -- 0x00059360 ADDI
        S.R28 = BitAnd((S.R28 + (2)), 0xFFFFFFFF)
        -- 0x00059364 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00059368 ADDI
        S.R11 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005936c BEQ
        if S.R26 == S.R0 then S.pc = 0x599e4 else S.pc = 0x59370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59354] = 7

EsoDoom.AotBlocks[0x59370] = function(S)
        -- 0x00059370 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x00059374 SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x00059378 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005937c BEQ
        if S.R30 == S.R0 then S.pc = 0x58b04 else S.pc = 0x59380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59370] = 4

EsoDoom.AotBlocks[0x59380] = function(S)
        -- 0x00059380 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00059384 JAL
        S.pc = 0x58ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x59380] = 2

EsoDoom.AotBlocks[0x5956c] = function(S)
        -- 0x0005956c ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x00059570 JAL
        S.pc = 0x5934c
        return
end
EsoDoom.AotBlockInsnCounts[0x5956c] = 2

EsoDoom.AotBlocks[0x59894] = function(S)
        -- 0x00059894 SUB
        S.R29 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x00059898 BGE
        do local a = S.R0; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b3c else S.pc = 0x5989c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59894] = 2

EsoDoom.AotBlocks[0x5989c] = function(S)
        -- 0x0005989c ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x000598a0 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x000598a4 AUIPC
        S.R26 = 0x47c8a4
        -- 0x000598a8 ADDI
        S.R26 = BitAnd((S.R26 + (728)), 0xFFFFFFFF)
        -- 0x000598ac BGE
        do local a = S.R30; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59954 else S.pc = 0x598b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5989c] = 5

EsoDoom.AotBlocks[0x598b0] = function(S)
        -- 0x000598b0 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000598b4 SW
        S.mem[(S.R2 + (72))] = S.R9
        -- 0x000598b8 ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000598bc SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x000598c0 ADDI
        S.R8 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x000598c4 ADDI
        S.R24 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x000598c8 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x000598cc AUIPC
        S.R9 = 0x47c8cc
        -- 0x000598d0 ADDI
        S.R9 = BitAnd((S.R9 + (688)), 0xFFFFFFFF)
        -- 0x000598d4 ADDI
        S.R26 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000598d8 JAL
        S.pc = 0x598e4
        return
end
EsoDoom.AotBlockInsnCounts[0x598b0] = 11

EsoDoom.AotBlocks[0x598dc] = function(S)
        -- 0x000598dc ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x000598e0 BGE
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59934 else S.pc = 0x598e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x598dc] = 2

EsoDoom.AotBlocks[0x598e4] = function(S)
        -- 0x000598e4 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x000598e8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000598ec SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x000598f0 SW
        S.mem[(S.R15 + (4))] = S.R30
        -- 0x000598f4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x000598f8 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x000598fc ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00059900 BGE
        do local a = S.R5; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x598dc else S.pc = 0x59904 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x598e4] = 8

EsoDoom.AotBlocks[0x59904] = function(S)
        -- 0x00059904 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059908 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005990c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059910 JAL
        S.R1 = 0x59914
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59904] = 4

EsoDoom.AotBlocks[0x59914] = function(S)
        -- 0x00059914 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59918 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59914] = 1

EsoDoom.AotBlocks[0x59918] = function(S)
        -- 0x00059918 ADDI
        S.R30 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005991c ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00059920 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059924 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059928 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005992c ADDI
        S.R5 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059930 BLT
        do local a = S.R30; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x598e4 else S.pc = 0x59934 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59918] = 7

EsoDoom.AotBlocks[0x59934] = function(S)
        -- 0x00059934 ADDI
        S.R13 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00059938 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005993c ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059940 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00059944 LW
        S.R9 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059948 ADDI
        S.R29 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005994c ADDI
        S.R31 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00059950 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00059954 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x00059958 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005995c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059960 SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x00059964 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059968 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005996c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059970 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059974 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b3c else S.pc = 0x59978 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59934] = 17

EsoDoom.AotBlocks[0x59954] = function(S)
        -- 0x00059954 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x00059958 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005995c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059960 SW
        S.mem[(S.R8 + (4))] = S.R29
        -- 0x00059964 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059968 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005996c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059970 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059974 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b3c else S.pc = 0x59978 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59954] = 9

EsoDoom.AotBlocks[0x59978] = function(S)
        -- 0x00059978 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005997c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059980 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059984 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059988 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005998c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059990 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059994 JAL
        S.R1 = 0x59998
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59978] = 8

EsoDoom.AotBlocks[0x59998] = function(S)
        -- 0x00059998 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5999c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59998] = 1

EsoDoom.AotBlocks[0x5999c] = function(S)
        -- 0x0005999c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x000599a0 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x000599a4 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x000599a8 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x000599ac LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x000599b0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000599b4 JAL
        S.pc = 0x58b3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5999c] = 7

EsoDoom.AotBlocks[0x599b8] = function(S)
        -- 0x000599b8 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000599bc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x000599c0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000599c4 JAL
        S.R1 = 0x599c8
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x599b8] = 4

EsoDoom.AotBlocks[0x599c8] = function(S)
        -- 0x000599c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x58b9c else S.pc = 0x599cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x599c8] = 1

EsoDoom.AotBlocks[0x599cc] = function(S)
        -- 0x000599cc LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x000599d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x58c48 else S.pc = 0x599d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x599cc] = 2

EsoDoom.AotBlocks[0x599d4] = function(S)
        -- 0x000599d4 LW
        S.R11 = S.mem[(S.R2 + (16))] or 0
        -- 0x000599d8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000599dc JAL
        S.R1 = 0x599e0
        S.pc = 0x565a8
        return
end
EsoDoom.AotBlockInsnCounts[0x599d4] = 3

EsoDoom.AotBlocks[0x599e0] = function(S)
        -- 0x000599e0 JAL
        S.pc = 0x58c48
        return
end
EsoDoom.AotBlockInsnCounts[0x599e0] = 1

EsoDoom.AotBlocks[0x599e4] = function(S)
        -- 0x000599e4 SUB
        S.R14 = BitAnd((S.R17 - S.R28), 0xFFFFFFFF)
        -- 0x000599e8 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x000599ec SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x000599f0 ADDI
        S.R31 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000599f4 BLT
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59da8 else S.pc = 0x599f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x599e4] = 5

EsoDoom.AotBlocks[0x599f8] = function(S)
        -- 0x000599f8 BEQ
        if S.R30 == S.R0 then S.pc = 0x58b04 else S.pc = 0x599fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x599f8] = 1

EsoDoom.AotBlocks[0x599fc] = function(S)
        -- 0x000599fc ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00059a00 JAL
        S.pc = 0x58ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x599fc] = 2

EsoDoom.AotBlocks[0x59a04] = function(S)
        -- 0x00059a04 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059a08 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059a0c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059a10 ADD
        S.R12 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x00059a14 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00059a18 ADDI
        S.R11 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059a1c BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59d54 else S.pc = 0x59a20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a04] = 7

EsoDoom.AotBlocks[0x59a20] = function(S)
        -- 0x00059a20 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059a24 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059a28 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059a2c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059a30 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059a34 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059a38 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59f60 else S.pc = 0x59a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a20] = 7

EsoDoom.AotBlocks[0x59a38] = function(S)
        -- 0x00059a38 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59f60 else S.pc = 0x59a3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a38] = 1

EsoDoom.AotBlocks[0x59a3c] = function(S)
        -- 0x00059a3c LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00059a40 LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059a44 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059a48 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00059a4c SW
        S.mem[(S.R11 + (0))] = S.R14
        -- 0x00059a50 SW
        S.mem[(S.R11 + (4))] = S.R15
        -- 0x00059a54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059a58 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059a5c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059a60 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059a64 BLT
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59f2c else S.pc = 0x59a68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a3c] = 11

EsoDoom.AotBlocks[0x59a68] = function(S)
        -- 0x00059a68 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x00059a6c FLD
        S.fpu.fld(14, S.R2 + (40))
        -- 0x00059a70 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059a74 OP_FP
        S.fpu.op_fp(14, 2, 14, 15, 81)
        -- 0x00059a78 ADDI
        S.R8 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00059a7c BNE
        if S.R14 ~= S.R0 then S.pc = 0x59ea4 else S.pc = 0x59a80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a68] = 6

EsoDoom.AotBlocks[0x59a80] = function(S)
        -- 0x00059a80 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059a84 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x00059a88 ADDI
        S.R15 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00059a8c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059a90 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059a94 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059a98 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x00059a9c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059aa0 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a390 else S.pc = 0x59aa4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59a80] = 9

EsoDoom.AotBlocks[0x59aa4] = function(S)
        -- 0x00059aa4 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059aa8 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00059aac ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00059ab0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059ab4 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00059ab8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059abc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059ac0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059ac4 SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x00059ac8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059acc ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059ad0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b74 else S.pc = 0x59ad4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59aa4] = 12

EsoDoom.AotBlocks[0x59aa8] = function(S)
        -- 0x00059aa8 LW
        S.R14 = S.mem[(S.R2 + (64))] or 0
        -- 0x00059aac ADDI
        S.R15 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x00059ab0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059ab4 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00059ab8 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x00059abc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059ac0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059ac4 SW
        S.mem[(S.R11 + (4))] = S.R14
        -- 0x00059ac8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059acc ADDI
        S.R8 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059ad0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58b74 else S.pc = 0x59ad4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59aa8] = 11

EsoDoom.AotBlocks[0x59ad4] = function(S)
        -- 0x00059ad4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059ad8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059adc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059ae0 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059ae4 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059ae8 JAL
        S.R1 = 0x59aec
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59ad4] = 6

EsoDoom.AotBlocks[0x59aec] = function(S)
        -- 0x00059aec BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59aec] = 1

EsoDoom.AotBlocks[0x59af0] = function(S)
        -- 0x00059af0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059af4 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059af8 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059afc ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059b00 JAL
        S.pc = 0x58b74
        return
end
EsoDoom.AotBlockInsnCounts[0x59af0] = 5

EsoDoom.AotBlocks[0x59b04] = function(S)
        -- 0x00059b04 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059b08 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059b0c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059b10 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059b14 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x00059b18 SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059b1c SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059b20 JAL
        S.R1 = 0x59b24
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59b04] = 8

EsoDoom.AotBlocks[0x59b24] = function(S)
        -- 0x00059b24 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59b28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59b24] = 1

EsoDoom.AotBlocks[0x59b28] = function(S)
        -- 0x00059b28 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059b2c LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059b30 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x00059b34 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059b38 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00059b3c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059b40 JAL
        S.pc = 0x58b34
        return
end
EsoDoom.AotBlockInsnCounts[0x59b28] = 7

EsoDoom.AotBlocks[0x59ba8] = function(S)
        -- 0x00059ba8 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059bac BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x58d8c else S.pc = 0x59bb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ba8] = 2

EsoDoom.AotBlocks[0x59bb0] = function(S)
        -- 0x00059bb0 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059bb4 ADDI
        S.R9 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x00059bb8 BLT
        do local a = S.R15; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a354 else S.pc = 0x59bbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59bb0] = 3

EsoDoom.AotBlocks[0x59bbc] = function(S)
        -- 0x00059bbc BGE
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59bec else S.pc = 0x59bc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59bbc] = 1

EsoDoom.AotBlocks[0x59bc0] = function(S)
        -- 0x00059bc0 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059bc4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00059bc8 SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059bcc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00059bd0 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x00059bd4 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059bd8 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00059bdc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059be0 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059be4 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59bec else S.pc = 0x59be8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59bc0] = 10

EsoDoom.AotBlocks[0x59be8] = function(S)
        -- 0x00059be8 JAL
        S.pc = 0x5acac
        return
end
EsoDoom.AotBlockInsnCounts[0x59be8] = 1

EsoDoom.AotBlocks[0x59bec] = function(S)
        -- 0x00059bec XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R9, 0xffffffff), 0xFFFFFFFF)
        -- 0x00059bf0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00059bf4 AND
        S.R9 = EsoDoom.BitAnd(S.R9, S.R14)
        -- 0x00059bf8 SUB
        S.R9 = BitAnd((S.R31 - S.R9), 0xFFFFFFFF)
        -- 0x00059bfc BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a514 else S.pc = 0x59c00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59bec] = 5

EsoDoom.AotBlocks[0x59c00] = function(S)
        -- 0x00059c00 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x00059c04 ADD
        S.R26 = BitAnd((S.R25 + S.R31), 0xFFFFFFFF)
        -- 0x00059c08 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5a5a0 else S.pc = 0x59c0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c00] = 3

EsoDoom.AotBlocks[0x59c0c] = function(S)
        -- 0x00059c0c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x00059c10 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059c14 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59c24 else S.pc = 0x59c18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c0c] = 3

EsoDoom.AotBlocks[0x59c18] = function(S)
        -- 0x00059c18 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x00059c1c BNE
        if S.R14 ~= S.R0 then S.pc = 0x59c24 else S.pc = 0x59c20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c18] = 2

EsoDoom.AotBlocks[0x59c20] = function(S)
        -- 0x00059c20 JAL
        S.pc = 0x5ad64
        return
end
EsoDoom.AotBlockInsnCounts[0x59c20] = 1

EsoDoom.AotBlocks[0x59c24] = function(S)
        -- 0x00059c24 LW
        S.R14 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059c28 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x00059c2c LW
        S.R13 = S.mem[(S.R2 + (56))] or 0
        -- 0x00059c30 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00059c34 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00059c38 SW
        S.mem[(S.R8 + (0))] = S.R13
        -- 0x00059c3c SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x00059c40 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059c44 SW
        S.mem[(S.R2 + (180))] = S.R14
        -- 0x00059c48 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059c4c ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059c50 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59c58 else S.pc = 0x59c54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c24] = 12

EsoDoom.AotBlocks[0x59c54] = function(S)
        -- 0x00059c54 JAL
        S.pc = 0x5b208
        return
end
EsoDoom.AotBlockInsnCounts[0x59c54] = 1

EsoDoom.AotBlocks[0x59c58] = function(S)
        -- 0x00059c58 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059c5c ADD
        S.R15 = BitAnd((S.R25 + S.R14), 0xFFFFFFFF)
        -- 0x00059c60 SUB
        S.R22 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x00059c64 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x00059c68 BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59c70 else S.pc = 0x59c6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c58] = 5

EsoDoom.AotBlocks[0x59c6c] = function(S)
        -- 0x00059c6c ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059c70 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ca0 else S.pc = 0x59c74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c6c] = 2

EsoDoom.AotBlocks[0x59c70] = function(S)
        -- 0x00059c70 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ca0 else S.pc = 0x59c74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c70] = 1

EsoDoom.AotBlocks[0x59c74] = function(S)
        -- 0x00059c74 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059c78 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00059c7c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x00059c80 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059c84 SW
        S.mem[(S.R8 + (4))] = S.R22
        -- 0x00059c88 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059c8c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00059c90 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059c94 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059c98 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ca0 else S.pc = 0x59c9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59c74] = 10

EsoDoom.AotBlocks[0x59c9c] = function(S)
        -- 0x00059c9c JAL
        S.pc = 0x5b34c
        return
end
EsoDoom.AotBlockInsnCounts[0x59c9c] = 1

EsoDoom.AotBlocks[0x59ca0] = function(S)
        -- 0x00059ca0 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R22, 0xffffffff), 0xFFFFFFFF)
        -- 0x00059ca4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00059ca8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R15)
        -- 0x00059cac SUB
        S.R9 = BitAnd((S.R9 - S.R22), 0xFFFFFFFF)
        -- 0x00059cb0 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59cb8 else S.pc = 0x59cb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ca0] = 5

EsoDoom.AotBlocks[0x59cb4] = function(S)
        -- 0x00059cb4 JAL
        S.pc = 0x58b74
        return
end
EsoDoom.AotBlockInsnCounts[0x59cb4] = 1

EsoDoom.AotBlocks[0x59cb8] = function(S)
        -- 0x00059cb8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059cbc LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059cc0 BLT
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59cc8 else S.pc = 0x59cc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cb8] = 3

EsoDoom.AotBlocks[0x59cc4] = function(S)
        -- 0x00059cc4 JAL
        S.pc = 0x5b740
        return
end
EsoDoom.AotBlockInsnCounts[0x59cc4] = 1

EsoDoom.AotBlocks[0x59cc8] = function(S)
        -- 0x00059cc8 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059ccc ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059cd0 ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059cd4 ADDI
        S.R8 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059cd8 AUIPC
        S.R25 = 0x47ccd8
        -- 0x00059cdc ADDI
        S.R25 = BitAnd((S.R25 + (-348)), 0xFFFFFFFF)
        -- 0x00059ce0 ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059ce4 JAL
        S.pc = 0x59cf0
        return
end
EsoDoom.AotBlockInsnCounts[0x59cc8] = 8

EsoDoom.AotBlocks[0x59ce8] = function(S)
        -- 0x00059ce8 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x00059cec BGE
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a9b0 else S.pc = 0x59cf0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ce8] = 2

EsoDoom.AotBlocks[0x59cf0] = function(S)
        -- 0x00059cf0 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059cf4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00059cf8 SW
        S.mem[(S.R14 + (0))] = S.R25
        -- 0x00059cfc SW
        S.mem[(S.R14 + (4))] = S.R22
        -- 0x00059d00 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059d04 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x00059d08 ADDI
        S.R14 = BitAnd((S.R14 + (8)), 0xFFFFFFFF)
        -- 0x00059d0c BGE
        do local a = S.R24; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ce8 else S.pc = 0x59d10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59cf0] = 8

EsoDoom.AotBlocks[0x59d10] = function(S)
        -- 0x00059d10 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059d14 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059d18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059d1c JAL
        S.R1 = 0x59d20
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59d10] = 4

EsoDoom.AotBlocks[0x59d20] = function(S)
        -- 0x00059d20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59d24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d20] = 1

EsoDoom.AotBlocks[0x59d24] = function(S)
        -- 0x00059d24 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059d28 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059d2c ADDI
        S.R14 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059d30 JAL
        S.pc = 0x59ce8
        return
end
EsoDoom.AotBlockInsnCounts[0x59d24] = 4

EsoDoom.AotBlocks[0x59d54] = function(S)
        -- 0x00059d54 AND
        S.R10 = EsoDoom.BitAnd(S.R27, S.R14)
        -- 0x00059d58 BNE
        if S.R10 ~= S.R0 then S.pc = 0x59a20 else S.pc = 0x59d5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d54] = 2

EsoDoom.AotBlocks[0x59d5c] = function(S)
        -- 0x00059d5c SW
        S.mem[(S.R8 + (0))] = S.R25
        -- 0x00059d60 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059d64 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059d68 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059d6c ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059d70 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59aa8 else S.pc = 0x59d74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d5c] = 6

EsoDoom.AotBlocks[0x59d74] = function(S)
        -- 0x00059d74 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059d78 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059d7c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059d80 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059d84 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059d88 JAL
        S.R1 = 0x59d8c
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59d74] = 6

EsoDoom.AotBlocks[0x59d8c] = function(S)
        -- 0x00059d8c BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59d90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59d8c] = 1

EsoDoom.AotBlocks[0x59d90] = function(S)
        -- 0x00059d90 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059d94 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059d98 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059d9c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059da0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059da4 JAL
        S.pc = 0x59aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x59d90] = 6

EsoDoom.AotBlocks[0x59da8] = function(S)
        -- 0x00059da8 ADDI
        S.R26 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00059dac ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059db0 AUIPC
        S.R30 = 0x47cdb0
        -- 0x00059db4 ADDI
        S.R30 = BitAnd((S.R30 + (-548)), 0xFFFFFFFF)
        -- 0x00059db8 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59e60 else S.pc = 0x59dbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59da8] = 5

EsoDoom.AotBlocks[0x59dac] = function(S)
        -- 0x00059dac ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059db0 AUIPC
        S.R30 = 0x47cdb0
        -- 0x00059db4 ADDI
        S.R30 = BitAnd((S.R30 + (-548)), 0xFFFFFFFF)
        -- 0x00059db8 BGE
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59e60 else S.pc = 0x59dbc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59dac] = 4

EsoDoom.AotBlocks[0x59dbc] = function(S)
        -- 0x00059dbc ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059dc0 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x00059dc4 ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059dc8 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x00059dcc ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00059dd0 SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x00059dd4 ADDI
        S.R24 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059dd8 SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x00059ddc AUIPC
        S.R9 = 0x47cddc
        -- 0x00059de0 ADDI
        S.R9 = BitAnd((S.R9 + (-592)), 0xFFFFFFFF)
        -- 0x00059de4 JAL
        S.pc = 0x59df0
        return
end
EsoDoom.AotBlockInsnCounts[0x59dbc] = 11

EsoDoom.AotBlocks[0x59de8] = function(S)
        -- 0x00059de8 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00059dec BGE
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59e40 else S.pc = 0x59df0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59de8] = 2

EsoDoom.AotBlocks[0x59df0] = function(S)
        -- 0x00059df0 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00059df4 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00059df8 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x00059dfc SW
        S.mem[(S.R15 + (4))] = S.R29
        -- 0x00059e00 SW
        S.mem[(S.R2 + (184))] = S.R10
        -- 0x00059e04 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x00059e08 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x00059e0c BGE
        do local a = S.R7; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59de8 else S.pc = 0x59e10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59df0] = 8

EsoDoom.AotBlocks[0x59e10] = function(S)
        -- 0x00059e10 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059e14 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059e18 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059e1c JAL
        S.R1 = 0x59e20
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59e10] = 4

EsoDoom.AotBlocks[0x59e20] = function(S)
        -- 0x00059e20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59e24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e20] = 1

EsoDoom.AotBlocks[0x59e24] = function(S)
        -- 0x00059e24 ADDI
        S.R29 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059e28 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x00059e2c LW
        S.R10 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059e30 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059e34 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059e38 ADDI
        S.R7 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059e3c BLT
        do local a = S.R29; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59df0 else S.pc = 0x59e40 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e24] = 7

EsoDoom.AotBlocks[0x59e40] = function(S)
        -- 0x00059e40 ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00059e44 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x00059e48 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x00059e4c LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x00059e50 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x00059e54 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059e58 ADDI
        S.R28 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00059e5c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00059e60 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00059e64 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00059e68 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059e6c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059e70 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x00059e74 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00059e78 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059e7c BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7a0 else S.pc = 0x59e80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e40] = 16

EsoDoom.AotBlocks[0x59e60] = function(S)
        -- 0x00059e60 ADD
        S.R12 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00059e64 ADDI
        S.R29 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00059e68 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00059e6c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059e70 SW
        S.mem[(S.R2 + (180))] = S.R29
        -- 0x00059e74 SW
        S.mem[(S.R8 + (0))] = S.R30
        -- 0x00059e78 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059e7c BLT
        do local a = S.R14; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7a0 else S.pc = 0x59e80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e60] = 8

EsoDoom.AotBlocks[0x59e80] = function(S)
        -- 0x00059e80 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00059e84 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00059e88 BNE
        if S.R14 ~= S.R0 then S.pc = 0x59fb4 else S.pc = 0x59e8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e80] = 3

EsoDoom.AotBlocks[0x59e8c] = function(S)
        -- 0x00059e8c BNE
        if S.R26 ~= S.R0 then S.pc = 0x59e94 else S.pc = 0x59e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59e8c] = 1

EsoDoom.AotBlocks[0x59e90] = function(S)
        -- 0x00059e90 JAL
        S.pc = 0x58b3c
        return
end
EsoDoom.AotBlockInsnCounts[0x59e90] = 1

EsoDoom.AotBlocks[0x59e94] = function(S)
        -- 0x00059e94 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00059e98 JAL
        S.pc = 0x58b04
        return
end
EsoDoom.AotBlockInsnCounts[0x59e94] = 2

EsoDoom.AotBlocks[0x59e9c] = function(S)
        -- 0x00059e9c LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059ea0 JAL
        S.pc = 0x59dac
        return
end
EsoDoom.AotBlockInsnCounts[0x59e9c] = 2

EsoDoom.AotBlocks[0x59ea4] = function(S)
        -- 0x00059ea4 LW
        S.R14 = S.mem[(S.R2 + (36))] or 0
        -- 0x00059ea8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00059eac BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59aa8 else S.pc = 0x59eb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ea4] = 3

EsoDoom.AotBlocks[0x59eb0] = function(S)
        -- 0x00059eb0 ADDI
        S.R15 = BitAnd((S.R0 + (17)), 0xFFFFFFFF)
        -- 0x00059eb4 AUIPC
        S.R26 = 0x47ceb4
        -- 0x00059eb8 ADDI
        S.R26 = BitAnd((S.R26 + (-824)), 0xFFFFFFFF)
        -- 0x00059ebc BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a370 else S.pc = 0x59ec0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59eb0] = 4

EsoDoom.AotBlocks[0x59ec0] = function(S)
        -- 0x00059ec0 ADDI
        S.R26 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00059ec4 ADDI
        S.R9 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00059ec8 ADDI
        S.R22 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00059ecc ADDI
        S.R25 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00059ed0 AUIPC
        S.R24 = 0x47ced0
        -- 0x00059ed4 ADDI
        S.R24 = BitAnd((S.R24 + (-852)), 0xFFFFFFFF)
        -- 0x00059ed8 ADDI
        S.R8 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x00059edc JAL
        S.pc = 0x59ee8
        return
end
EsoDoom.AotBlockInsnCounts[0x59ec0] = 8

EsoDoom.AotBlocks[0x59ee0] = function(S)
        -- 0x00059ee0 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x00059ee4 BGE
        do local a = S.R9; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a360 else S.pc = 0x59ee8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ee0] = 2

EsoDoom.AotBlocks[0x59ee8] = function(S)
        -- 0x00059ee8 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x00059eec ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00059ef0 SW
        S.mem[(S.R11 + (0))] = S.R24
        -- 0x00059ef4 SW
        S.mem[(S.R11 + (4))] = S.R9
        -- 0x00059ef8 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x00059efc SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x00059f00 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x00059f04 BGE
        do local a = S.R22; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59ee0 else S.pc = 0x59f08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x59ee8] = 8

EsoDoom.AotBlocks[0x59f08] = function(S)
        -- 0x00059f08 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059f0c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059f10 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059f14 JAL
        S.R1 = 0x59f18
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59f08] = 4

EsoDoom.AotBlocks[0x59f18] = function(S)
        -- 0x00059f18 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f18] = 1

EsoDoom.AotBlocks[0x59f1c] = function(S)
        -- 0x00059f1c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059f20 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059f24 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059f28 JAL
        S.pc = 0x59ee0
        return
end
EsoDoom.AotBlockInsnCounts[0x59f1c] = 4

EsoDoom.AotBlocks[0x59f2c] = function(S)
        -- 0x00059f2c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059f30 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059f34 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059f38 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059f3c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059f40 JAL
        S.R1 = 0x59f44
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59f2c] = 6

EsoDoom.AotBlocks[0x59f44] = function(S)
        -- 0x00059f44 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59f48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f44] = 1

EsoDoom.AotBlocks[0x59f48] = function(S)
        -- 0x00059f48 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059f4c LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059f50 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059f54 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059f58 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059f5c JAL
        S.pc = 0x59a68
        return
end
EsoDoom.AotBlockInsnCounts[0x59f48] = 6

EsoDoom.AotBlocks[0x59f60] = function(S)
        -- 0x00059f60 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00059f64 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00059f68 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00059f6c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x00059f70 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x00059f74 JAL
        S.R1 = 0x59f78
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x59f60] = 6

EsoDoom.AotBlocks[0x59f78] = function(S)
        -- 0x00059f78 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x59f7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f78] = 1

EsoDoom.AotBlocks[0x59f7c] = function(S)
        -- 0x00059f7c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x00059f80 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x00059f84 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x00059f88 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x00059f8c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00059f90 JAL
        S.pc = 0x59a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x59f7c] = 6

EsoDoom.AotBlocks[0x59f94] = function(S)
        -- 0x00059f94 ANDI
        S.R15 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x00059f98 BNE
        if S.R15 ~= S.R0 then S.pc = 0x59fa0 else S.pc = 0x59f9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x59f94] = 2

EsoDoom.AotBlocks[0x59f9c] = function(S)
        -- 0x00059f9c JAL
        S.pc = 0x58b74
        return
end
EsoDoom.AotBlockInsnCounts[0x59f9c] = 1

EsoDoom.AotBlocks[0x59fa0] = function(S)
        -- 0x00059fa0 JAL
        S.pc = 0x59208
        return
end
EsoDoom.AotBlockInsnCounts[0x59fa0] = 1

EsoDoom.AotBlocks[0x59fb4] = function(S)
        -- 0x00059fb4 ADDI
        S.R14 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00059fb8 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00059fbc JAL
        S.pc = 0x58ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x59fb4] = 3

EsoDoom.AotBlocks[0x5a240] = function(S)
        -- 0x0005a240 ADDI
        S.R15 = BitAnd((S.R2 + (352)), 0xFFFFFFFF)
        -- 0x0005a244 ADDI
        S.R13 = BitAnd((S.R13 + (48)), 0xFFFFFFFF)
        -- 0x0005a248 SB
        do local a = S.R14 + (0)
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
        -- 0x0005a24c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005a250 ADDI
        S.R15 = BitAnd((S.R14 + (209)), 0xFFFFFFFF)
        -- 0x0005a254 SW
        S.mem[(S.R2 + (64))] = S.R15
        -- 0x0005a258 JAL
        S.pc = 0x5b108
        return
end
EsoDoom.AotBlockInsnCounts[0x5a240] = 7

EsoDoom.AotBlocks[0x5a354] = function(S)
        -- 0x0005a354 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005a358 BLT
        do local a = S.R0; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x59bc0 else S.pc = 0x5a35c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a354] = 2

EsoDoom.AotBlocks[0x5a35c] = function(S)
        -- 0x0005a35c JAL
        S.pc = 0x59bec
        return
end
EsoDoom.AotBlockInsnCounts[0x5a35c] = 1

EsoDoom.AotBlocks[0x5a360] = function(S)
        -- 0x0005a360 ADDI
        S.R28 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a364 ADDI
        S.R17 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005a368 ADDI
        S.R8 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a36c ADDI
        S.R26 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005a370 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0005a374 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005a378 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a37c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005a380 SW
        S.mem[(S.R11 + (0))] = S.R26
        -- 0x0005a384 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0005a388 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a38c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59aa4 else S.pc = 0x5a390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a360] = 12

EsoDoom.AotBlocks[0x5a370] = function(S)
        -- 0x0005a370 ADD
        S.R12 = BitAnd((S.R12 + S.R8), 0xFFFFFFFF)
        -- 0x0005a374 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005a378 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a37c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005a380 SW
        S.mem[(S.R11 + (0))] = S.R26
        -- 0x0005a384 SW
        S.mem[(S.R11 + (4))] = S.R8
        -- 0x0005a388 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a38c BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59aa4 else S.pc = 0x5a390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a370] = 8

EsoDoom.AotBlocks[0x5a390] = function(S)
        -- 0x0005a390 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a394 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a398 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a39c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a3a0 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a3a4 JAL
        S.R1 = 0x5a3a8
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a390] = 6

EsoDoom.AotBlocks[0x5a3a8] = function(S)
        -- 0x0005a3a8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5a3ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a3a8] = 1

EsoDoom.AotBlocks[0x5a3ac] = function(S)
        -- 0x0005a3ac LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a3b0 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a3b4 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a3b8 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a3bc ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a3c0 JAL
        S.pc = 0x59aa8
        return
end
EsoDoom.AotBlockInsnCounts[0x5a3ac] = 6

EsoDoom.AotBlocks[0x5a45c] = function(S)
        -- 0x0005a45c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a460 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a464 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a468 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a46c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a470 JAL
        S.R1 = 0x5a474
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a45c] = 6

EsoDoom.AotBlocks[0x5a474] = function(S)
        -- 0x0005a474 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5a478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a474] = 1

EsoDoom.AotBlocks[0x5a478] = function(S)
        -- 0x0005a478 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a47c LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a480 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a484 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a488 JAL
        S.pc = 0x5923c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a478] = 5

EsoDoom.AotBlocks[0x5a4c0] = function(S)
        -- 0x0005a4c0 ADDI
        S.R11 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0005a4c4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a4c8 JAL
        S.R1 = 0x5a4cc
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x5a4c0] = 3

EsoDoom.AotBlocks[0x5a4cc] = function(S)
        -- 0x0005a4cc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a4d0 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005a4d4 SW
        S.mem[(S.R15 + (16))] = S.R10
        -- 0x0005a4d8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5a4e0 else S.pc = 0x5a4dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a4cc] = 4

EsoDoom.AotBlocks[0x5a4dc] = function(S)
        -- 0x0005a4dc JAL
        S.pc = 0x5b94c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a4dc] = 1

EsoDoom.AotBlocks[0x5a4e0] = function(S)
        -- 0x0005a4e0 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a4e4 SW
        S.mem[(S.R2 + (404))] = S.R9
        -- 0x0005a4e8 SW
        S.mem[(S.R2 + (396))] = S.R19
        -- 0x0005a4ec SW
        S.mem[(S.R2 + (392))] = S.R20
        -- 0x0005a4f0 SW
        S.mem[(S.R2 + (388))] = S.R21
        -- 0x0005a4f4 SW
        S.mem[(S.R2 + (384))] = S.R22
        -- 0x0005a4f8 SW
        S.mem[(S.R2 + (380))] = S.R23
        -- 0x0005a4fc SW
        S.mem[(S.R2 + (376))] = S.R24
        -- 0x0005a500 SW
        S.mem[(S.R2 + (372))] = S.R25
        -- 0x0005a504 SW
        S.mem[(S.R2 + (368))] = S.R26
        -- 0x0005a508 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0005a50c SW
        S.mem[(S.R14 + (20))] = S.R15
        -- 0x0005a510 JAL
        S.pc = 0x58974
        return
end
EsoDoom.AotBlockInsnCounts[0x5a4e0] = 13

EsoDoom.AotBlocks[0x5a514] = function(S)
        -- 0x0005a514 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005a518 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a51c AUIPC
        S.R26 = 0x47c51c
        -- 0x0005a520 ADDI
        S.R26 = BitAnd((S.R26 + (1632)), 0xFFFFFFFF)
        -- 0x0005a524 BGE
        do local a = S.R22; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ab44 else S.pc = 0x5a528 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a514] = 5

EsoDoom.AotBlocks[0x5a528] = function(S)
        -- 0x0005a528 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a52c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a530 ADDI
        S.R8 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a534 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a538 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a53c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005a540 AUIPC
        S.R9 = 0x47c540
        -- 0x0005a544 ADDI
        S.R9 = BitAnd((S.R9 + (1596)), 0xFFFFFFFF)
        -- 0x0005a548 ADDI
        S.R26 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005a54c JAL
        S.pc = 0x5a558
        return
end
EsoDoom.AotBlockInsnCounts[0x5a528] = 10

EsoDoom.AotBlocks[0x5a550] = function(S)
        -- 0x0005a550 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a554 BGE
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5ab2c else S.pc = 0x5a558 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a550] = 2

EsoDoom.AotBlocks[0x5a558] = function(S)
        -- 0x0005a558 ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005a55c ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005a560 SW
        S.mem[(S.R15 + (0))] = S.R9
        -- 0x0005a564 SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005a568 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a56c SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005a570 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005a574 BGE
        do local a = S.R13; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a550 else S.pc = 0x5a578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a558] = 8

EsoDoom.AotBlocks[0x5a578] = function(S)
        -- 0x0005a578 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a57c ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005a580 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a584 JAL
        S.R1 = 0x5a588
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a578] = 4

EsoDoom.AotBlocks[0x5a588] = function(S)
        -- 0x0005a588 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5a58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a588] = 1

EsoDoom.AotBlocks[0x5a58c] = function(S)
        -- 0x0005a58c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a590 LW
        S.R11 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a594 ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a598 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a59c JAL
        S.pc = 0x5a550
        return
end
EsoDoom.AotBlockInsnCounts[0x5a58c] = 5

EsoDoom.AotBlocks[0x5a5a0] = function(S)
        -- 0x0005a5a0 LW
        S.R24 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a5a4 LW
        S.R15 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a5a8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R24, S.R15), 0xFFFFFFFF)
        -- 0x0005a5ac BNE
        if S.R14 ~= S.R0 then S.pc = 0x5a5b4 else S.pc = 0x5a5b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5a0] = 4

EsoDoom.AotBlocks[0x5a5b0] = function(S)
        -- 0x0005a5b0 JAL
        S.pc = 0x5b914
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5b0] = 1

EsoDoom.AotBlocks[0x5a5b4] = function(S)
        -- 0x0005a5b4 LW
        S.R13 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005a5b8 SW
        S.mem[(S.R2 + (72))] = S.R25
        -- 0x0005a5bc SW
        S.mem[(S.R2 + (84))] = S.R27
        -- 0x0005a5c0 ADD
        S.R9 = BitAnd((S.R25 + S.R13), 0xFFFFFFFF)
        -- 0x0005a5c4 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005a5c8 ADDI
        S.R25 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a5cc LW
        S.R26 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005a5d0 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a5d4 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a5d8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005a5dc AUIPC
        S.R13 = 0x47c5dc
        -- 0x0005a5e0 ADDI
        S.R13 = BitAnd((S.R13 + (1440)), 0xFFFFFFFF)
        -- 0x0005a5e4 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a5e8 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005a5ec SW
        S.mem[(S.R2 + (88))] = S.R28
        -- 0x0005a5f0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0005a5f4 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a688 else S.pc = 0x5a5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5b4] = 17

EsoDoom.AotBlocks[0x5a5f4] = function(S)
        -- 0x0005a5f4 BLT
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a688 else S.pc = 0x5a5f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5f4] = 1

EsoDoom.AotBlocks[0x5a5f8] = function(S)
        -- 0x0005a5f8 ADDI
        S.R27 = BitAnd((S.R27 + (-1)), 0xFFFFFFFF)
        -- 0x0005a5fc ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x0005a600 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a604 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005a608 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x0005a60c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a610 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0005a614 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x0005a618 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a61c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a620 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a624 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7f4 else S.pc = 0x5a628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a5f8] = 12

EsoDoom.AotBlocks[0x5a600] = function(S)
        -- 0x0005a600 LW
        S.R15 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a604 LW
        S.R10 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005a608 ADD
        S.R12 = BitAnd((S.R12 + S.R26), 0xFFFFFFFF)
        -- 0x0005a60c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a610 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0005a614 SW
        S.mem[(S.R11 + (4))] = S.R26
        -- 0x0005a618 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a61c SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a620 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a624 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a7f4 else S.pc = 0x5a628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a600] = 10

EsoDoom.AotBlocks[0x5a628] = function(S)
        -- 0x0005a628 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a62c SUB
        S.R18 = BitAnd((S.R9 - S.R25), 0xFFFFFFFF)
        -- 0x0005a630 ADDI
        S.R30 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a634 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a63c else S.pc = 0x5a638 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a628] = 4

EsoDoom.AotBlocks[0x5a638] = function(S)
        -- 0x0005a638 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005a63c BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a668 else S.pc = 0x5a640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a638] = 2

EsoDoom.AotBlocks[0x5a63c] = function(S)
        -- 0x0005a63c BGE
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a668 else S.pc = 0x5a640 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a63c] = 1

EsoDoom.AotBlocks[0x5a640] = function(S)
        -- 0x0005a640 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a644 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a648 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a64c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a650 SW
        S.mem[(S.R11 + (0))] = S.R25
        -- 0x0005a654 SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a658 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a65c BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a9ec else S.pc = 0x5a660 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a640] = 8

EsoDoom.AotBlocks[0x5a660] = function(S)
        -- 0x0005a660 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a664 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a668 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005a66c SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0005a670 AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x0005a674 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005a678 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a6e0 else S.pc = 0x5a67c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a660] = 7

EsoDoom.AotBlocks[0x5a668] = function(S)
        -- 0x0005a668 XORI
        S.R31 = BitAnd(EsoDoom.BitXor(S.R18, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005a66c SRAI
        S.R31 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x0005a670 AND
        S.R15 = EsoDoom.BitAnd(S.R18, S.R31)
        -- 0x0005a674 SUB
        S.R18 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005a678 BLT
        do local a = S.R0; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a6e0 else S.pc = 0x5a67c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a668] = 5

EsoDoom.AotBlocks[0x5a67c] = function(S)
        -- 0x0005a67c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x0005a680 BLT
        do local a = S.R0; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a5f4 else S.pc = 0x5a684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a67c] = 2

EsoDoom.AotBlocks[0x5a684] = function(S)
        -- 0x0005a684 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b190 else S.pc = 0x5a688 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a684] = 1

EsoDoom.AotBlocks[0x5a688] = function(S)
        -- 0x0005a688 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0005a68c JAL
        S.pc = 0x5a600
        return
end
EsoDoom.AotBlockInsnCounts[0x5a688] = 2

EsoDoom.AotBlocks[0x5a6e0] = function(S)
        -- 0x0005a6e0 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a6e4 AUIPC
        S.R31 = 0x47c6e4
        -- 0x0005a6e8 ADDI
        S.R31 = BitAnd((S.R31 + (1176)), 0xFFFFFFFF)
        -- 0x0005a6ec BGE
        do local a = S.R22; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a778 else S.pc = 0x5a6f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6e0] = 4

EsoDoom.AotBlocks[0x5a6f0] = function(S)
        -- 0x0005a6f0 SW
        S.mem[(S.R2 + (60))] = S.R8
        -- 0x0005a6f4 SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005a6f8 ADDI
        S.R8 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a6fc ADDI
        S.R18 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a700 JAL
        S.pc = 0x5a70c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a6f0] = 5

EsoDoom.AotBlocks[0x5a704] = function(S)
        -- 0x0005a704 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a708 BGE
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a760 else S.pc = 0x5a70c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a704] = 2

EsoDoom.AotBlocks[0x5a70c] = function(S)
        -- 0x0005a70c ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005a710 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a714 SW
        S.mem[(S.R11 + (0))] = S.R13
        -- 0x0005a718 SW
        S.mem[(S.R11 + (4))] = S.R22
        -- 0x0005a71c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a720 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a724 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a728 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5a704 else S.pc = 0x5a72c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a70c] = 8

EsoDoom.AotBlocks[0x5a72c] = function(S)
        -- 0x0005a72c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a730 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a734 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a738 JAL
        S.R1 = 0x5a73c
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a72c] = 4

EsoDoom.AotBlocks[0x5a73c] = function(S)
        -- 0x0005a73c BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b1c8 else S.pc = 0x5a740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a73c] = 1

EsoDoom.AotBlocks[0x5a740] = function(S)
        -- 0x0005a740 ADDI
        S.R8 = BitAnd((S.R8 + (-16)), 0xFFFFFFFF)
        -- 0x0005a744 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a748 LW
        S.R10 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a74c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a750 AUIPC
        S.R13 = 0x47c750
        -- 0x0005a754 ADDI
        S.R13 = BitAnd((S.R13 + (1068)), 0xFFFFFFFF)
        -- 0x0005a758 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a75c BLT
        do local a = S.R22; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a70c else S.pc = 0x5a760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a740] = 8

EsoDoom.AotBlocks[0x5a760] = function(S)
        -- 0x0005a760 ADDI
        S.R9 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a764 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a768 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a76c LW
        S.R8 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005a770 AUIPC
        S.R31 = 0x47c770
        -- 0x0005a774 ADDI
        S.R31 = BitAnd((S.R31 + (1036)), 0xFFFFFFFF)
        -- 0x0005a778 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a77c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a780 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a784 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a788 SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x0005a78c SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a790 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b1d0 else S.pc = 0x5a794 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a760] = 13

EsoDoom.AotBlocks[0x5a778] = function(S)
        -- 0x0005a778 ADD
        S.R12 = BitAnd((S.R12 + S.R18), 0xFFFFFFFF)
        -- 0x0005a77c ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x0005a780 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a784 SW
        S.mem[(S.R2 + (180))] = S.R10
        -- 0x0005a788 SW
        S.mem[(S.R11 + (0))] = S.R31
        -- 0x0005a78c SW
        S.mem[(S.R11 + (4))] = S.R18
        -- 0x0005a790 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b1d0 else S.pc = 0x5a794 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a778] = 7

EsoDoom.AotBlocks[0x5a794] = function(S)
        -- 0x0005a794 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a798 ADDI
        S.R11 = BitAnd((S.R11 + (8)), 0xFFFFFFFF)
        -- 0x0005a79c JAL
        S.pc = 0x5a67c
        return
end
EsoDoom.AotBlockInsnCounts[0x5a794] = 3

EsoDoom.AotBlocks[0x5a7a0] = function(S)
        -- 0x0005a7a0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a7a4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a7a8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a7ac SW
        S.mem[(S.R2 + (88))] = S.R13
        -- 0x0005a7b0 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005a7b4 SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005a7b8 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005a7bc JAL
        S.R1 = 0x5a7c0
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7a0] = 8

EsoDoom.AotBlocks[0x5a7c0] = function(S)
        -- 0x0005a7c0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5a7c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7c0] = 1

EsoDoom.AotBlocks[0x5a7c4] = function(S)
        -- 0x0005a7c4 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005a7c8 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a7cc LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005a7d0 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005a7d4 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005a7d8 LW
        S.R13 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005a7dc BEQ
        if S.R14 == S.R0 then S.pc = 0x5aa50 else S.pc = 0x5a7e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7c4] = 7

EsoDoom.AotBlocks[0x5a7e0] = function(S)
        -- 0x0005a7e0 ADDI
        S.R14 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a7e4 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005a7e8 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005a7ec ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a7f0 JAL
        S.pc = 0x58ad0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7e0] = 5

EsoDoom.AotBlocks[0x5a7f4] = function(S)
        -- 0x0005a7f4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a7f8 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a7fc ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a800 JAL
        S.R1 = 0x5a804
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a7f4] = 4

EsoDoom.AotBlocks[0x5a804] = function(S)
        -- 0x0005a804 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b1c8 else S.pc = 0x5a808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a804] = 1

EsoDoom.AotBlocks[0x5a808] = function(S)
        -- 0x0005a808 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a80c ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a810 AUIPC
        S.R13 = 0x47c810
        -- 0x0005a814 ADDI
        S.R13 = BitAnd((S.R13 + (876)), 0xFFFFFFFF)
        -- 0x0005a818 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a81c JAL
        S.pc = 0x5a628
        return
end
EsoDoom.AotBlockInsnCounts[0x5a808] = 6

EsoDoom.AotBlocks[0x5a854] = function(S)
        -- 0x0005a854 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a858 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a85c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005a860 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005a864 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005a868 JAL
        S.R1 = 0x5a86c
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a854] = 6

EsoDoom.AotBlocks[0x5a86c] = function(S)
        -- 0x0005a86c BNE
        if S.R10 ~= S.R0 then S.pc = 0x599cc else S.pc = 0x5a870 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a86c] = 1

EsoDoom.AotBlocks[0x5a870] = function(S)
        -- 0x0005a870 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005a874 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005a878 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a87c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005a880 JAL
        S.pc = 0x591fc
        return
end
EsoDoom.AotBlockInsnCounts[0x5a870] = 5

EsoDoom.AotBlocks[0x5a9b0] = function(S)
        -- 0x0005a9b0 ADDI
        S.R17 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005a9b4 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005a9b8 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005a9bc ADDI
        S.R9 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005a9c0 ADDI
        S.R26 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005a9c4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005a9c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a9cc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a9d0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a9d4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005a9d8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005a9dc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a9e0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a9e8 else S.pc = 0x5a9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a9b0] = 13

EsoDoom.AotBlocks[0x5a9c4] = function(S)
        -- 0x0005a9c4 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005a9c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005a9cc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005a9d0 SW
        S.mem[(S.R2 + (180))] = S.R15
        -- 0x0005a9d4 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005a9d8 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005a9dc ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005a9e0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5a9e8 else S.pc = 0x5a9e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5a9c4] = 8

EsoDoom.AotBlocks[0x5a9e4] = function(S)
        -- 0x0005a9e4 JAL
        S.pc = 0x58b70
        return
end
EsoDoom.AotBlockInsnCounts[0x5a9e4] = 1

EsoDoom.AotBlocks[0x5a9e8] = function(S)
        -- 0x0005a9e8 JAL
        S.pc = 0x58e34
        return
end
EsoDoom.AotBlockInsnCounts[0x5a9e8] = 1

EsoDoom.AotBlocks[0x5a9ec] = function(S)
        -- 0x0005a9ec LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005a9f0 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005a9f4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005a9f8 SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005a9fc JAL
        S.R1 = 0x5aa00
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5a9ec] = 5

EsoDoom.AotBlocks[0x5aa00] = function(S)
        -- 0x0005aa00 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b1c8 else S.pc = 0x5aa04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa00] = 1

EsoDoom.AotBlocks[0x5aa04] = function(S)
        -- 0x0005aa04 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005aa08 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005aa0c LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005aa10 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005aa14 AUIPC
        S.R13 = 0x47ca14
        -- 0x0005aa18 ADDI
        S.R13 = BitAnd((S.R13 + (360)), 0xFFFFFFFF)
        -- 0x0005aa1c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005aa20 JAL
        S.pc = 0x5a668
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa04] = 8

EsoDoom.AotBlocks[0x5aa50] = function(S)
        -- 0x0005aa50 BEQ
        if S.R26 == S.R0 then S.pc = 0x5ad5c else S.pc = 0x5aa54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa50] = 1

EsoDoom.AotBlocks[0x5aa54] = function(S)
        -- 0x0005aa54 LW
        S.R29 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005aa58 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005aa5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005aa60 JAL
        S.pc = 0x58b04
        return
end
EsoDoom.AotBlockInsnCounts[0x5aa54] = 4

EsoDoom.AotBlocks[0x5ab2c] = function(S)
        -- 0x0005ab2c LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ab30 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ab34 ADDI
        S.R28 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005ab38 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ab3c ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ab40 ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ab44 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005ab48 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005ab4c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005ab50 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005ab54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ab58 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005ab5c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ab60 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005ab64 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59c00 else S.pc = 0x5ab68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ab2c] = 15

EsoDoom.AotBlocks[0x5ab44] = function(S)
        -- 0x0005ab44 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005ab48 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005ab4c SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005ab50 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005ab54 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ab58 SW
        S.mem[(S.R2 + (180))] = S.R11
        -- 0x0005ab5c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ab60 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005ab64 BGE
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x59c00 else S.pc = 0x5ab68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ab44] = 9

EsoDoom.AotBlocks[0x5ab68] = function(S)
        -- 0x0005ab68 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ab6c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ab70 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ab74 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005ab78 SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005ab7c SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005ab80 JAL
        S.R1 = 0x5ab84
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ab68] = 7

EsoDoom.AotBlocks[0x5ab84] = function(S)
        -- 0x0005ab84 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ab8c else S.pc = 0x5ab88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ab84] = 1

EsoDoom.AotBlocks[0x5ab88] = function(S)
        -- 0x0005ab88 JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5ab88] = 1

EsoDoom.AotBlocks[0x5ab8c] = function(S)
        -- 0x0005ab8c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ab90 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005ab94 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ab98 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ab9c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005aba0 JAL
        S.pc = 0x59c00
        return
end
EsoDoom.AotBlockInsnCounts[0x5ab8c] = 6

EsoDoom.AotBlocks[0x5ac60] = function(S)
        -- 0x0005ac60 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ac64 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ac68 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ac6c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005ac70 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005ac74 JAL
        S.R1 = 0x5ac78
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac60] = 6

EsoDoom.AotBlocks[0x5ac78] = function(S)
        -- 0x0005ac78 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ac80 else S.pc = 0x5ac7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac78] = 1

EsoDoom.AotBlocks[0x5ac7c] = function(S)
        -- 0x0005ac7c JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac7c] = 1

EsoDoom.AotBlocks[0x5ac80] = function(S)
        -- 0x0005ac80 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005ac84 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ac88 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ac8c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ac90 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ac94 JAL
        S.pc = 0x58dc4
        return
end
EsoDoom.AotBlockInsnCounts[0x5ac80] = 6

EsoDoom.AotBlocks[0x5acac] = function(S)
        -- 0x0005acac LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005acb0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005acb4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005acb8 SW
        S.mem[(S.R2 + (84))] = S.R28
        -- 0x0005acbc SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005acc0 SW
        S.mem[(S.R2 + (68))] = S.R17
        -- 0x0005acc4 JAL
        S.R1 = 0x5acc8
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5acac] = 7

EsoDoom.AotBlocks[0x5acc8] = function(S)
        -- 0x0005acc8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5acd0 else S.pc = 0x5accc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5acc8] = 1

EsoDoom.AotBlocks[0x5accc] = function(S)
        -- 0x0005accc JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5accc] = 1

EsoDoom.AotBlocks[0x5acd0] = function(S)
        -- 0x0005acd0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005acd4 LW
        S.R28 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005acd8 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005acdc LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ace0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ace4 JAL
        S.pc = 0x59bec
        return
end
EsoDoom.AotBlockInsnCounts[0x5acd0] = 6

EsoDoom.AotBlocks[0x5ace8] = function(S)
        -- 0x0005ace8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005acec BNE
        if S.R14 ~= S.R0 then S.pc = 0x5acf4 else S.pc = 0x5acf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ace8] = 2

EsoDoom.AotBlocks[0x5acf0] = function(S)
        -- 0x0005acf0 JAL
        S.pc = 0x58b74
        return
end
EsoDoom.AotBlockInsnCounts[0x5acf0] = 1

EsoDoom.AotBlocks[0x5acf4] = function(S)
        -- 0x0005acf4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005acf8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005acfc LW
        S.R14 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005ad00 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005ad04 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005ad08 SW
        S.mem[(S.R8 + (0))] = S.R14
        -- 0x0005ad0c SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005ad10 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0005ad14 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005ad18 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ad1c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b2a4 else S.pc = 0x5ad20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5acf4] = 11

EsoDoom.AotBlocks[0x5ad20] = function(S)
        -- 0x0005ad20 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ad24 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ad28 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ad2c SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005ad30 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005ad34 JAL
        S.R1 = 0x5ad38
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad20] = 6

EsoDoom.AotBlocks[0x5ad38] = function(S)
        -- 0x0005ad38 BEQ
        if S.R10 == S.R0 then S.pc = 0x5ad40 else S.pc = 0x5ad3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad38] = 1

EsoDoom.AotBlocks[0x5ad3c] = function(S)
        -- 0x0005ad3c JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad3c] = 1

EsoDoom.AotBlocks[0x5ad40] = function(S)
        -- 0x0005ad40 LW
        S.R11 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005ad44 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005ad48 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005ad4c LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005ad50 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005ad54 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ad58 JAL
        S.pc = 0x58e08
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad40] = 7

EsoDoom.AotBlocks[0x5ad5c] = function(S)
        -- 0x0005ad5c ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005ad60 JAL
        S.pc = 0x58b3c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad5c] = 2

EsoDoom.AotBlocks[0x5ad64] = function(S)
        -- 0x0005ad64 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ad68 ADD
        S.R15 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005ad6c SUB
        S.R22 = BitAnd((S.R15 - S.R26), 0xFFFFFFFF)
        -- 0x0005ad70 SUB
        S.R9 = BitAnd((S.R14 - S.R9), 0xFFFFFFFF)
        -- 0x0005ad74 BLT
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5ad7c else S.pc = 0x5ad78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad64] = 5

EsoDoom.AotBlocks[0x5ad78] = function(S)
        -- 0x0005ad78 JAL
        S.pc = 0x59ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad78] = 1

EsoDoom.AotBlocks[0x5ad7c] = function(S)
        -- 0x0005ad7c ADDI
        S.R22 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005ad80 JAL
        S.pc = 0x59ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ad7c] = 2

EsoDoom.AotBlocks[0x5ae1c] = function(S)
        -- 0x0005ae1c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ae20 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ae24 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005ae28 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ae2c JAL
        S.R1 = 0x5ae30
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae1c] = 5

EsoDoom.AotBlocks[0x5ae30] = function(S)
        -- 0x0005ae30 LHU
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
        -- 0x0005ae34 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0005ae38 JAL
        S.pc = 0x58c54
        return
end
EsoDoom.AotBlockInsnCounts[0x5ae30] = 3

EsoDoom.AotBlocks[0x5aefc] = function(S)
        -- 0x0005aefc ADDI
        S.R11 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005af00 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005af04 SW
        S.mem[(S.R2 + (168))] = S.R15
        -- 0x0005af08 SB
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
        -- 0x0005af0c LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x0005af10 BLTU
        if S.R14 < S.R12 then S.pc = 0x5af00 else S.pc = 0x5af14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5aefc] = 6

EsoDoom.AotBlocks[0x5af00] = function(S)
        -- 0x0005af00 ADDI
        S.R15 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005af04 SW
        S.mem[(S.R2 + (168))] = S.R15
        -- 0x0005af08 SB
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
        -- 0x0005af0c LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x0005af10 BLTU
        if S.R14 < S.R12 then S.pc = 0x5af00 else S.pc = 0x5af14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af00] = 5

EsoDoom.AotBlocks[0x5af14] = function(S)
        -- 0x0005af14 SUB
        S.R15 = BitAnd((S.R14 - S.R25), 0xFFFFFFFF)
        -- 0x0005af18 ADDI
        S.R13 = BitAnd((S.R0 + (71)), 0xFFFFFFFF)
        -- 0x0005af1c SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0005af20 LW
        S.R31 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005af24 BEQ
        if S.R26 == S.R13 then S.pc = 0x5b024 else S.pc = 0x5af28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af14] = 5

EsoDoom.AotBlocks[0x5af28] = function(S)
        -- 0x0005af28 ADDI
        S.R14 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x0005af2c BNE
        if S.R26 ~= S.R14 then S.pc = 0x5b034 else S.pc = 0x5af30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af28] = 2

EsoDoom.AotBlocks[0x5af30] = function(S)
        -- 0x0005af30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005af34 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R9), 0xFFFFFFFF)
        -- 0x0005af38 BGE
        do local a = S.R0; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b88c else S.pc = 0x5af3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af30] = 3

EsoDoom.AotBlocks[0x5af3c] = function(S)
        -- 0x0005af3c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b6c8 else S.pc = 0x5af40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af3c] = 1

EsoDoom.AotBlocks[0x5af40] = function(S)
        -- 0x0005af40 ADDI
        S.R13 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0005af44 ADDI
        S.R22 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0005af48 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x0005af4c BNE
        if S.R6 ~= S.R0 then S.pc = 0x5b610 else S.pc = 0x5af50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af40] = 4

EsoDoom.AotBlocks[0x5af48] = function(S)
        -- 0x0005af48 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x0005af4c BNE
        if S.R6 ~= S.R0 then S.pc = 0x5b610 else S.pc = 0x5af50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af48] = 2

EsoDoom.AotBlocks[0x5af50] = function(S)
        -- 0x0005af50 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005af54 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005af58 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005af5c BEQ
        if S.R29 == S.R0 then S.pc = 0x5b328 else S.pc = 0x5af60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af50] = 4

EsoDoom.AotBlocks[0x5af5c] = function(S)
        -- 0x0005af5c BEQ
        if S.R29 == S.R0 then S.pc = 0x5b328 else S.pc = 0x5af60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5af5c] = 1

EsoDoom.AotBlocks[0x5af60] = function(S)
        -- 0x0005af60 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005af64 SB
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
        -- 0x0005af68 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005af6c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005af70 ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005af74 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005af78 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005af7c SW
        S.mem[(S.R2 + (48))] = S.R15
        -- 0x0005af80 JAL
        S.pc = 0x58ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x5af60] = 9

EsoDoom.AotBlocks[0x5af6c] = function(S)
        -- 0x0005af6c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005af70 ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005af74 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005af78 ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005af7c SW
        S.mem[(S.R2 + (48))] = S.R15
        -- 0x0005af80 JAL
        S.pc = 0x58ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x5af6c] = 6

EsoDoom.AotBlocks[0x5b00c] = function(S)
        -- 0x0005b00c ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005b010 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b414 else S.pc = 0x5b014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b00c] = 2

EsoDoom.AotBlocks[0x5b014] = function(S)
        -- 0x0005b014 LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x0005b018 LW
        S.R31 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b01c SUB
        S.R15 = BitAnd((S.R14 - S.R25), 0xFFFFFFFF)
        -- 0x0005b020 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0005b024 SLTI
        do local a = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (-3)) and 1 or 0 end
        -- 0x0005b028 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b030 else S.pc = 0x5b02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b014] = 6

EsoDoom.AotBlocks[0x5b024] = function(S)
        -- 0x0005b024 SLTI
        do local a = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (-3)) and 1 or 0 end
        -- 0x0005b028 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b030 else S.pc = 0x5b02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b024] = 2

EsoDoom.AotBlocks[0x5b02c] = function(S)
        -- 0x0005b02c BGE
        do local a = S.R9; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b154 else S.pc = 0x5b030 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b02c] = 1

EsoDoom.AotBlocks[0x5b030] = function(S)
        -- 0x0005b030 ADDI
        S.R22 = BitAnd((S.R22 + (-2)), 0xFFFFFFFF)
        -- 0x0005b034 ADDI
        S.R13 = BitAnd((S.R31 + (-1)), 0xFFFFFFFF)
        -- 0x0005b038 SB
        do local a = S.R2 + (144)
          local v = S.R22; local m = a % 4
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
        -- 0x0005b03c SW
        S.mem[(S.R2 + (132))] = S.R13
        -- 0x0005b040 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b708 else S.pc = 0x5b044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b030] = 5

EsoDoom.AotBlocks[0x5b034] = function(S)
        -- 0x0005b034 ADDI
        S.R13 = BitAnd((S.R31 + (-1)), 0xFFFFFFFF)
        -- 0x0005b038 SB
        do local a = S.R2 + (144)
          local v = S.R22; local m = a % 4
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
        -- 0x0005b03c SW
        S.mem[(S.R2 + (132))] = S.R13
        -- 0x0005b040 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b708 else S.pc = 0x5b044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b034] = 4

EsoDoom.AotBlocks[0x5b044] = function(S)
        -- 0x0005b044 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005b048 SB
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
        -- 0x0005b04c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005b050 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b720 else S.pc = 0x5b054 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b044] = 4

EsoDoom.AotBlocks[0x5b054] = function(S)
        -- 0x0005b054 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005b058 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005b05c SW
        S.mem[(S.R2 + (64))] = S.R8
        -- 0x0005b060 ADDI
        S.R9 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x0005b064 ADDI
        S.R24 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x0005b068 SW
        S.mem[(S.R2 + (48))] = S.R17
        -- 0x0005b06c ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005b070 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x0005b074 SW
        S.mem[(S.R2 + (72))] = S.R18
        -- 0x0005b078 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005b07c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b080 JAL
        S.R1 = 0x5b084
        S.pc = 0x63414
        return
end
EsoDoom.AotBlockInsnCounts[0x5b054] = 12

EsoDoom.AotBlocks[0x5b078] = function(S)
        -- 0x0005b078 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005b07c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b080 JAL
        S.R1 = 0x5b084
        S.pc = 0x63414
        return
end
EsoDoom.AotBlockInsnCounts[0x5b078] = 3

EsoDoom.AotBlocks[0x5b084] = function(S)
        -- 0x0005b084 ADDI
        S.R15 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x0005b088 ADDI
        S.R27 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b08c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b090 SB
        do local a = S.R27 + (-1)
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
        -- 0x0005b094 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005b098 ADDI
        S.R18 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b09c JAL
        S.R1 = 0x5b0a0
        S.pc = 0x63390
        return
end
EsoDoom.AotBlockInsnCounts[0x5b084] = 7

EsoDoom.AotBlocks[0x5b0a0] = function(S)
        -- 0x0005b0a0 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005b0a4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005b0a8 BLT
        do local a = S.R24; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b078 else S.pc = 0x5b0ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b0a0] = 3

EsoDoom.AotBlocks[0x5b0ac] = function(S)
        -- 0x0005b0ac ADDI
        S.R13 = BitAnd((S.R10 + (48)), 0xFFFFFFFF)
        -- 0x0005b0b0 SB
        do local a = S.R9 + (-1)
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
        -- 0x0005b0b4 ADDI
        S.R14 = BitAnd((S.R27 + (-2)), 0xFFFFFFFF)
        -- 0x0005b0b8 ADDI
        S.R15 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x0005b0bc LW
        S.R17 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b0c0 LW
        S.R8 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005b0c4 LW
        S.R29 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005b0c8 LW
        S.R18 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005b0cc BGEU
        if S.R14 >= S.R15 then S.pc = 0x5b8c0 else S.pc = 0x5b0d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b0ac] = 9

EsoDoom.AotBlocks[0x5b0d0] = function(S)
        -- 0x0005b0d0 ADDI
        S.R10 = BitAnd((S.R2 + (146)), 0xFFFFFFFF)
        -- 0x0005b0d4 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005b0d8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b0dc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005b0e0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b0e4 SB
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
        -- 0x0005b0e8 ADDI
        S.R15 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x0005b0ec BNE
        if S.R14 ~= S.R15 then S.pc = 0x5b0d8 else S.pc = 0x5b0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b0d0] = 8

EsoDoom.AotBlocks[0x5b0d8] = function(S)
        -- 0x0005b0d8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b0dc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005b0e0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b0e4 SB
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
        -- 0x0005b0e8 ADDI
        S.R15 = BitAnd((S.R2 + (159)), 0xFFFFFFFF)
        -- 0x0005b0ec BNE
        if S.R14 ~= S.R15 then S.pc = 0x5b0d8 else S.pc = 0x5b0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b0d8] = 6

EsoDoom.AotBlocks[0x5b0f0] = function(S)
        -- 0x0005b0f0 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0005b0f4 ADDI
        S.R14 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x0005b0f8 SUB
        S.R14 = BitAnd((S.R14 - S.R27), 0xFFFFFFFF)
        -- 0x0005b0fc ADDI
        S.R13 = BitAnd((S.R2 + (144)), 0xFFFFFFFF)
        -- 0x0005b100 SUB
        S.R15 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0005b104 SW
        S.mem[(S.R2 + (64))] = S.R15
        -- 0x0005b108 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b10c LW
        S.R13 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005b110 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005b114 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005b118 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b4ec else S.pc = 0x5b11c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b0f0] = 11

EsoDoom.AotBlocks[0x5b108] = function(S)
        -- 0x0005b108 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b10c LW
        S.R13 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005b110 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005b114 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0005b118 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b4ec else S.pc = 0x5b11c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b108] = 5

EsoDoom.AotBlocks[0x5b11c] = function(S)
        -- 0x0005b11c LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005b120 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005b124 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b128 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b12c ANDI
        S.R6 = EsoDoom.BitAnd(S.R26, 0xfffffbff)
        -- 0x0005b130 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b134 ORI
        S.R27 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x0005b138 ANDI
        S.R31 = EsoDoom.BitAnd(S.R26, 0x2)
        -- 0x0005b13c BEQ
        if S.R29 == S.R0 then S.pc = 0x5b4d8 else S.pc = 0x5b140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b11c] = 9

EsoDoom.AotBlocks[0x5b124] = function(S)
        -- 0x0005b124 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b128 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b12c ANDI
        S.R6 = EsoDoom.BitAnd(S.R26, 0xfffffbff)
        -- 0x0005b130 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b134 ORI
        S.R27 = BitAnd(EsoDoom.BitOr(S.R6, 0x100), 0xFFFFFFFF)
        -- 0x0005b138 ANDI
        S.R31 = EsoDoom.BitAnd(S.R26, 0x2)
        -- 0x0005b13c BEQ
        if S.R29 == S.R0 then S.pc = 0x5b4d8 else S.pc = 0x5b140 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b124] = 7

EsoDoom.AotBlocks[0x5b140] = function(S)
        -- 0x0005b140 ADDI
        S.R30 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005b144 LW
        S.R9 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b148 SB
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
        -- 0x0005b14c ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005b150 JAL
        S.pc = 0x5934c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b140] = 5

EsoDoom.AotBlocks[0x5b154] = function(S)
        -- 0x0005b154 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b158 BLT
        do local a = S.R31; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b440 else S.pc = 0x5b15c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b154] = 2

EsoDoom.AotBlocks[0x5b15c] = function(S)
        -- 0x0005b15c ANDI
        S.R14 = EsoDoom.BitAnd(S.R27, 0x1)
        -- 0x0005b160 ADDI
        S.R13 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0005b164 BEQ
        if S.R14 == S.R0 then S.pc = 0x5b170 else S.pc = 0x5b168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b15c] = 3

EsoDoom.AotBlocks[0x5b168] = function(S)
        -- 0x0005b168 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005b16c ADD
        S.R13 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x0005b170 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x0005b174 BEQ
        if S.R6 == S.R0 then S.pc = 0x5b17c else S.pc = 0x5b178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b168] = 4

EsoDoom.AotBlocks[0x5b170] = function(S)
        -- 0x0005b170 ANDI
        S.R6 = EsoDoom.BitAnd(S.R27, 0x400)
        -- 0x0005b174 BEQ
        if S.R6 == S.R0 then S.pc = 0x5b17c else S.pc = 0x5b178 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b170] = 2

EsoDoom.AotBlocks[0x5b178] = function(S)
        -- 0x0005b178 BLT
        do local a = S.R0; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b60c else S.pc = 0x5b17c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b178] = 1

EsoDoom.AotBlocks[0x5b17c] = function(S)
        -- 0x0005b17c XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b180 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b184 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b188 ADDI
        S.R22 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0005b18c JAL
        S.pc = 0x5af5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b17c] = 5

EsoDoom.AotBlocks[0x5b190] = function(S)
        -- 0x0005b190 ADDI
        S.R26 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005b194 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x0005b198 LW
        S.R17 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005b19c LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005b1a0 LW
        S.R27 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005b1a4 LW
        S.R28 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005b1a8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b1ac ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005b1b0 BLTU
        if S.R30 < S.R26 then S.pc = 0x5b1b8 else S.pc = 0x5b1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b190] = 9

EsoDoom.AotBlocks[0x5b1b0] = function(S)
        -- 0x0005b1b0 BLTU
        if S.R30 < S.R26 then S.pc = 0x5b1b8 else S.pc = 0x5b1b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1b0] = 1

EsoDoom.AotBlocks[0x5b1b4] = function(S)
        -- 0x0005b1b4 JAL
        S.pc = 0x59c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1b4] = 1

EsoDoom.AotBlocks[0x5b1b8] = function(S)
        -- 0x0005b1b8 ADDI
        S.R26 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0005b1bc JAL
        S.pc = 0x59c0c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1b8] = 2

EsoDoom.AotBlocks[0x5b1c8] = function(S)
        -- 0x0005b1c8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b1cc JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1c8] = 2

EsoDoom.AotBlocks[0x5b1d0] = function(S)
        -- 0x0005b1d0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b1d4 LW
        S.R10 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b1d8 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b1dc SW
        S.mem[(S.R2 + (48))] = S.R30
        -- 0x0005b1e0 JAL
        S.R1 = 0x5b1e4
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1d0] = 5

EsoDoom.AotBlocks[0x5b1e4] = function(S)
        -- 0x0005b1e4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5b1c8 else S.pc = 0x5b1e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1e4] = 1

EsoDoom.AotBlocks[0x5b1e8] = function(S)
        -- 0x0005b1e8 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b1ec LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b1f0 LW
        S.R30 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b1f4 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b1f8 AUIPC
        S.R13 = 0x47d1f8
        -- 0x0005b1fc ADDI
        S.R13 = BitAnd((S.R13 + (-1660)), 0xFFFFFFFF)
        -- 0x0005b200 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b204 JAL
        S.pc = 0x5a67c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b1e8] = 8

EsoDoom.AotBlocks[0x5b208] = function(S)
        -- 0x0005b208 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b20c ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b210 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b214 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b218 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b21c JAL
        S.R1 = 0x5b220
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b208] = 6

EsoDoom.AotBlocks[0x5b220] = function(S)
        -- 0x0005b220 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b228 else S.pc = 0x5b224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b220] = 1

EsoDoom.AotBlocks[0x5b224] = function(S)
        -- 0x0005b224 JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b224] = 1

EsoDoom.AotBlocks[0x5b228] = function(S)
        -- 0x0005b228 LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b22c LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b230 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b234 LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b238 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b23c JAL
        S.pc = 0x59c58
        return
end
EsoDoom.AotBlockInsnCounts[0x5b228] = 6

EsoDoom.AotBlocks[0x5b2a4] = function(S)
        -- 0x0005b2a4 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005b2a8 JAL
        S.pc = 0x58e10
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2a4] = 2

EsoDoom.AotBlocks[0x5b2c0] = function(S)
        -- 0x0005b2c0 ADDI
        S.R14 = BitAnd((S.R2 + (140)), 0xFFFFFFFF)
        -- 0x0005b2c4 ADDI
        S.R15 = BitAnd((S.R2 + (168)), 0xFFFFFFFF)
        -- 0x0005b2c8 ADDI
        S.R13 = BitAnd((S.R2 + (132)), 0xFFFFFFFF)
        -- 0x0005b2cc ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005b2d0 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b2d4 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x0005b2d8 SW
        S.mem[(S.R2 + (48))] = S.R17
        -- 0x0005b2dc FSD
        S.fpu.fsd(10, S.R2 + (16))
        -- 0x0005b2e0 JAL
        S.R1 = 0x5b2e4
        S.pc = 0x5516c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2c0] = 9

EsoDoom.AotBlocks[0x5b2e4] = function(S)
        -- 0x0005b2e4 ADDI
        S.R14 = BitAnd((S.R0 + (71)), 0xFFFFFFFF)
        -- 0x0005b2e8 FLD
        S.fpu.fld(10, S.R2 + (16))
        -- 0x0005b2ec LW
        S.R17 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b2f0 LW
        S.R29 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005b2f4 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005b2f8 BEQ
        if S.R26 == S.R14 then S.pc = 0x5b00c else S.pc = 0x5b2fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2e4] = 6

EsoDoom.AotBlocks[0x5b2fc] = function(S)
        -- 0x0005b2fc OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0005b300 OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x0005b304 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b920 else S.pc = 0x5b308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b2fc] = 3

EsoDoom.AotBlocks[0x5b308] = function(S)
        -- 0x0005b308 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b30c LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x0005b310 ADD
        S.R12 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005b314 BLTU
        if S.R14 < S.R12 then S.pc = 0x5aefc else S.pc = 0x5b318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b308] = 4

EsoDoom.AotBlocks[0x5b318] = function(S)
        -- 0x0005b318 SUB
        S.R15 = BitAnd((S.R14 - S.R25), 0xFFFFFFFF)
        -- 0x0005b31c LW
        S.R31 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b320 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0005b324 JAL
        S.pc = 0x5b034
        return
end
EsoDoom.AotBlockInsnCounts[0x5b318] = 4

EsoDoom.AotBlocks[0x5b328] = function(S)
        -- 0x0005b328 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b32c BEQ
        if S.R14 == S.R0 then S.pc = 0x5af6c else S.pc = 0x5b330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b328] = 2

EsoDoom.AotBlocks[0x5b330] = function(S)
        -- 0x0005b330 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005b334 JAL
        S.pc = 0x5af6c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b330] = 2

EsoDoom.AotBlocks[0x5b34c] = function(S)
        -- 0x0005b34c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b350 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b354 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b358 SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b35c SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b360 JAL
        S.R1 = 0x5b364
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b34c] = 6

EsoDoom.AotBlocks[0x5b364] = function(S)
        -- 0x0005b364 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b36c else S.pc = 0x5b368 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b364] = 1

EsoDoom.AotBlocks[0x5b368] = function(S)
        -- 0x0005b368 JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b368] = 1

EsoDoom.AotBlocks[0x5b36c] = function(S)
        -- 0x0005b36c LW
        S.R9 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b370 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b374 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b378 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b37c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b380 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b384 SUB
        S.R9 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0005b388 JAL
        S.pc = 0x59ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b36c] = 8

EsoDoom.AotBlocks[0x5b38c] = function(S)
        -- 0x0005b38c ADDI
        S.R14 = BitAnd((S.R0 + (-16)), 0xFFFFFFFF)
        -- 0x0005b390 SUB
        S.R9 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005b394 AUIPC
        S.R26 = 0x47c394
        -- 0x0005b398 ADDI
        S.R26 = BitAnd((S.R26 + (2024)), 0xFFFFFFFF)
        -- 0x0005b39c BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b480 else S.pc = 0x5b3a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b38c] = 5

EsoDoom.AotBlocks[0x5b3a0] = function(S)
        -- 0x0005b3a0 ADDI
        S.R15 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b3a4 ADDI
        S.R26 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b3a8 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005b3ac ADDI
        S.R24 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b3b0 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b3b4 AUIPC
        S.R8 = 0x47c3b4
        -- 0x0005b3b8 ADDI
        S.R8 = BitAnd((S.R8 + (1992)), 0xFFFFFFFF)
        -- 0x0005b3bc ADDI
        S.R9 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005b3c0 JAL
        S.pc = 0x5b3cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b3a0] = 9

EsoDoom.AotBlocks[0x5b3c4] = function(S)
        -- 0x0005b3c4 ADDI
        S.R26 = BitAnd((S.R26 + (-16)), 0xFFFFFFFF)
        -- 0x0005b3c8 BGE
        do local a = S.R22; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b46c else S.pc = 0x5b3cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b3c4] = 2

EsoDoom.AotBlocks[0x5b3cc] = function(S)
        -- 0x0005b3cc ADDI
        S.R12 = BitAnd((S.R12 + (16)), 0xFFFFFFFF)
        -- 0x0005b3d0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b3d4 SW
        S.mem[(S.R15 + (0))] = S.R8
        -- 0x0005b3d8 SW
        S.mem[(S.R15 + (4))] = S.R22
        -- 0x0005b3dc SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b3e0 SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b3e4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0005b3e8 BGE
        do local a = S.R24; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b3c4 else S.pc = 0x5b3ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b3cc] = 8

EsoDoom.AotBlocks[0x5b3ec] = function(S)
        -- 0x0005b3ec LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b3f0 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b3f4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b3f8 JAL
        S.R1 = 0x5b3fc
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b3ec] = 4

EsoDoom.AotBlocks[0x5b3fc] = function(S)
        -- 0x0005b3fc BEQ
        if S.R10 == S.R0 then S.pc = 0x5b404 else S.pc = 0x5b400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b3fc] = 1

EsoDoom.AotBlocks[0x5b400] = function(S)
        -- 0x0005b400 JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b400] = 1

EsoDoom.AotBlocks[0x5b404] = function(S)
        -- 0x0005b404 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b408 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005b40c ADDI
        S.R15 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b410 JAL
        S.pc = 0x5b3c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5b404] = 4

EsoDoom.AotBlocks[0x5b414] = function(S)
        -- 0x0005b414 OP_FP
        S.fpu.op_fp(15, 0, 0, 0, 105)
        -- 0x0005b418 OP_FP
        S.fpu.op_fp(14, 2, 10, 15, 81)
        -- 0x0005b41c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b438 else S.pc = 0x5b420 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b414] = 3

EsoDoom.AotBlocks[0x5b420] = function(S)
        -- 0x0005b420 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b424 LW
        S.R14 = S.mem[(S.R2 + (168))] or 0
        -- 0x0005b428 ADD
        S.R12 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005b42c BLTU
        if S.R14 < S.R12 then S.pc = 0x5aefc else S.pc = 0x5b430 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b420] = 4

EsoDoom.AotBlocks[0x5b430] = function(S)
        -- 0x0005b430 SUB
        S.R15 = BitAnd((S.R14 - S.R25), 0xFFFFFFFF)
        -- 0x0005b434 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0005b438 LW
        S.R31 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b43c JAL
        S.pc = 0x5b024
        return
end
EsoDoom.AotBlockInsnCounts[0x5b430] = 4

EsoDoom.AotBlocks[0x5b438] = function(S)
        -- 0x0005b438 LW
        S.R31 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b43c JAL
        S.pc = 0x5b024
        return
end
EsoDoom.AotBlockInsnCounts[0x5b438] = 2

EsoDoom.AotBlocks[0x5b440] = function(S)
        -- 0x0005b440 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b444 LW
        S.R14 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005b448 ADDI
        S.R22 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0005b44c ADD
        S.R13 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0005b450 BLT
        do local a = S.R0; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5af48 else S.pc = 0x5b454 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b440] = 5

EsoDoom.AotBlocks[0x5b454] = function(S)
        -- 0x0005b454 SUB
        S.R13 = BitAnd((S.R13 - S.R31), 0xFFFFFFFF)
        -- 0x0005b458 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b45c XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b460 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b464 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b468 JAL
        S.pc = 0x5af5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b454] = 6

EsoDoom.AotBlocks[0x5b46c] = function(S)
        -- 0x0005b46c LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b470 ADDI
        S.R28 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005b474 ADDI
        S.R9 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005b478 ADDI
        S.R26 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005b47c ADDI
        S.R8 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005b480 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005b484 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b488 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b48c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b490 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005b494 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005b498 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b49c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b2a4 else S.pc = 0x5b4a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b46c] = 13

EsoDoom.AotBlocks[0x5b480] = function(S)
        -- 0x0005b480 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x0005b484 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005b488 SW
        S.mem[(S.R2 + (184))] = S.R12
        -- 0x0005b48c SW
        S.mem[(S.R2 + (180))] = S.R13
        -- 0x0005b490 SW
        S.mem[(S.R8 + (0))] = S.R26
        -- 0x0005b494 SW
        S.mem[(S.R8 + (4))] = S.R9
        -- 0x0005b498 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005b49c BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b2a4 else S.pc = 0x5b4a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b480] = 8

EsoDoom.AotBlocks[0x5b4a0] = function(S)
        -- 0x0005b4a0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005b4a4 ADDI
        S.R12 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x0005b4a8 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005b4ac SW
        S.mem[(S.R2 + (48))] = S.R28
        -- 0x0005b4b0 SW
        S.mem[(S.R2 + (32))] = S.R17
        -- 0x0005b4b4 JAL
        S.R1 = 0x5b4b8
        S.pc = 0x5d9d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4a0] = 6

EsoDoom.AotBlocks[0x5b4b8] = function(S)
        -- 0x0005b4b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x5b4c0 else S.pc = 0x5b4bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4b8] = 1

EsoDoom.AotBlocks[0x5b4bc] = function(S)
        -- 0x0005b4bc JAL
        S.pc = 0x599cc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4bc] = 1

EsoDoom.AotBlocks[0x5b4c0] = function(S)
        -- 0x0005b4c0 LW
        S.R12 = S.mem[(S.R2 + (184))] or 0
        -- 0x0005b4c4 LW
        S.R13 = S.mem[(S.R2 + (180))] or 0
        -- 0x0005b4c8 LW
        S.R28 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005b4cc LW
        S.R17 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b4d0 ADDI
        S.R8 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005b4d4 JAL
        S.pc = 0x58e10
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4c0] = 6

EsoDoom.AotBlocks[0x5b4d8] = function(S)
        -- 0x0005b4d8 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b4dc LW
        S.R9 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b4e0 BEQ
        if S.R30 == S.R0 then S.pc = 0x5b4e8 else S.pc = 0x5b4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4d8] = 3

EsoDoom.AotBlocks[0x5b4e4] = function(S)
        -- 0x0005b4e4 JAL
        S.pc = 0x5956c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4e4] = 1

EsoDoom.AotBlocks[0x5b4e8] = function(S)
        -- 0x0005b4e8 JAL
        S.pc = 0x5934c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4e8] = 1

EsoDoom.AotBlocks[0x5b4ec] = function(S)
        -- 0x0005b4ec AND
        S.R14 = EsoDoom.BitAnd(S.R26, S.R14)
        -- 0x0005b4f0 BEQ
        if S.R14 == S.R0 then S.pc = 0x5b124 else S.pc = 0x5b4f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4ec] = 2

EsoDoom.AotBlocks[0x5b4f4] = function(S)
        -- 0x0005b4f4 JAL
        S.pc = 0x5b11c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b4f4] = 1

EsoDoom.AotBlocks[0x5b60c] = function(S)
        -- 0x0005b60c ADDI
        S.R22 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0005b610 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005b614 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b618 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b61c ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x0005b620 BEQ
        if S.R12 == S.R0 then S.pc = 0x5b8f8 else S.pc = 0x5b624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b60c] = 6

EsoDoom.AotBlocks[0x5b610] = function(S)
        -- 0x0005b610 LW
        S.R15 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005b614 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b618 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b61c ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x0005b620 BEQ
        if S.R12 == S.R0 then S.pc = 0x5b8f8 else S.pc = 0x5b624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b610] = 5

EsoDoom.AotBlocks[0x5b624] = function(S)
        -- 0x0005b624 BGE
        do local a = S.R14; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b8f8 else S.pc = 0x5b628 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b624] = 1

EsoDoom.AotBlocks[0x5b628] = function(S)
        -- 0x0005b628 ADDI
        S.R11 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x0005b62c JAL
        S.pc = 0x5b644
        return
end
EsoDoom.AotBlockInsnCounts[0x5b628] = 2

EsoDoom.AotBlocks[0x5b630] = function(S)
        -- 0x0005b630 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005b634 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005b638 ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x0005b63c BEQ
        if S.R12 == S.R0 then S.pc = 0x5b65c else S.pc = 0x5b640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b630] = 4

EsoDoom.AotBlocks[0x5b638] = function(S)
        -- 0x0005b638 ADDI
        S.R12 = BitAnd((S.R14 + (-255)), 0xFFFFFFFF)
        -- 0x0005b63c BEQ
        if S.R12 == S.R0 then S.pc = 0x5b65c else S.pc = 0x5b640 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b638] = 2

EsoDoom.AotBlocks[0x5b640] = function(S)
        -- 0x0005b640 BGE
        do local a = S.R14; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b65c else S.pc = 0x5b644 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b640] = 1

EsoDoom.AotBlocks[0x5b644] = function(S)
        -- 0x0005b644 SUB
        S.R31 = BitAnd((S.R31 - S.R14), 0xFFFFFFFF)
        -- 0x0005b648 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b64c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b630 else S.pc = 0x5b650 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b644] = 3

EsoDoom.AotBlocks[0x5b650] = function(S)
        -- 0x0005b650 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b654 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005b658 JAL
        S.pc = 0x5b638
        return
end
EsoDoom.AotBlockInsnCounts[0x5b650] = 3

EsoDoom.AotBlocks[0x5b65c] = function(S)
        -- 0x0005b65c SW
        S.mem[(S.R2 + (48))] = S.R11
        -- 0x0005b660 ADD
        S.R10 = BitAnd((S.R26 + S.R11), 0xFFFFFFFF)
        -- 0x0005b664 LW
        S.R11 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005b668 SW
        S.mem[(S.R2 + (84))] = S.R17
        -- 0x0005b66c SW
        S.mem[(S.R2 + (72))] = S.R31
        -- 0x0005b670 SW
        S.mem[(S.R2 + (68))] = S.R29
        -- 0x0005b674 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0005b678 SW
        S.mem[(S.R2 + (60))] = S.R15
        -- 0x0005b67c JAL
        S.R1 = 0x5b680
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5b65c] = 9

EsoDoom.AotBlocks[0x5b680] = function(S)
        -- 0x0005b680 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005b684 LW
        S.R29 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005b688 LW
        S.R31 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005b68c LW
        S.R17 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005b690 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005b694 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0005b698 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b69c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b6a0 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b6a4 BEQ
        if S.R29 == S.R0 then S.pc = 0x5b788 else S.pc = 0x5b6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b680] = 10

EsoDoom.AotBlocks[0x5b694] = function(S)
        -- 0x0005b694 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x0005b698 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b69c SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b6a0 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b6a4 BEQ
        if S.R29 == S.R0 then S.pc = 0x5b788 else S.pc = 0x5b6a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b694] = 5

EsoDoom.AotBlocks[0x5b6a8] = function(S)
        -- 0x0005b6a8 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005b6ac LW
        S.R9 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b6b0 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005b6b4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005b6b8 ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005b6bc SB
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
        -- 0x0005b6c0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005b6c4 JAL
        S.pc = 0x58ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b6a8] = 8

EsoDoom.AotBlocks[0x5b6c8] = function(S)
        -- 0x0005b6c8 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005b6cc ADD
        S.R13 = BitAnd((S.R9 + S.R31), 0xFFFFFFFF)
        -- 0x0005b6d0 ADDI
        S.R22 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0005b6d4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005b6d8 JAL
        S.pc = 0x5af48
        return
end
EsoDoom.AotBlockInsnCounts[0x5b6c8] = 5

EsoDoom.AotBlocks[0x5b708] = function(S)
        -- 0x0005b708 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005b70c SB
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
        -- 0x0005b710 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005b714 ADDI
        S.R14 = BitAnd((S.R0 + (-8)), 0xFFFFFFFF)
        -- 0x0005b718 SUB
        S.R13 = BitAnd((S.R13 - S.R31), 0xFFFFFFFF)
        -- 0x0005b71c BLT
        do local a = S.R31; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b054 else S.pc = 0x5b720 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b708] = 6

EsoDoom.AotBlocks[0x5b720] = function(S)
        -- 0x0005b720 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005b724 SB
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
        -- 0x0005b728 ADDI
        S.R26 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x0005b72c SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005b730 ADDI
        S.R14 = BitAnd((S.R2 + (147)), 0xFFFFFFFF)
        -- 0x0005b734 JAL
        S.pc = 0x5a240
        return
end
EsoDoom.AotBlockInsnCounts[0x5b720] = 6

EsoDoom.AotBlocks[0x5b740] = function(S)
        -- 0x0005b740 AUIPC
        S.R26 = 0x47c740
        -- 0x0005b744 ADDI
        S.R26 = BitAnd((S.R26 + (1084)), 0xFFFFFFFF)
        -- 0x0005b748 JAL
        S.pc = 0x5a9c4
        return
end
EsoDoom.AotBlockInsnCounts[0x5b740] = 3

EsoDoom.AotBlocks[0x5b788] = function(S)
        -- 0x0005b788 LBU
        do local a = S.R2 + (127); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005b78c LW
        S.R9 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005b790 BEQ
        if S.R14 == S.R0 then S.pc = 0x5b82c else S.pc = 0x5b794 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b788] = 3

EsoDoom.AotBlocks[0x5b794] = function(S)
        -- 0x0005b794 ADDI
        S.R28 = BitAnd((S.R28 + (1)), 0xFFFFFFFF)
        -- 0x0005b798 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005b79c ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005b7a0 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005b7a4 JAL
        S.pc = 0x58ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b794] = 5

EsoDoom.AotBlocks[0x5b82c] = function(S)
        -- 0x0005b82c ADDI
        S.R27 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005b830 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005b834 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005b838 JAL
        S.pc = 0x58ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b82c] = 4

EsoDoom.AotBlocks[0x5b870] = function(S)
        -- 0x0005b870 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005b874 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0005b878 JAL
        S.pc = 0x58c80
        return
end
EsoDoom.AotBlockInsnCounts[0x5b870] = 3

EsoDoom.AotBlocks[0x5b88c] = function(S)
        -- 0x0005b88c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5b8a0 else S.pc = 0x5b890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b88c] = 1

EsoDoom.AotBlocks[0x5b890] = function(S)
        -- 0x0005b890 ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005b894 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0005b898 ADDI
        S.R22 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0005b89c JAL
        S.pc = 0x5af5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b890] = 4

EsoDoom.AotBlocks[0x5b8a0] = function(S)
        -- 0x0005b8a0 LW
        S.R15 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005b8a4 ADDI
        S.R22 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0005b8a8 ADDI
        S.R13 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005b8ac ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0005b8b0 XORI
        S.R28 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005b8b4 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0005b8b8 AND
        S.R28 = EsoDoom.BitAnd(S.R13, S.R28)
        -- 0x0005b8bc JAL
        S.pc = 0x5af5c
        return
end
EsoDoom.AotBlockInsnCounts[0x5b8a0] = 8

EsoDoom.AotBlocks[0x5b8c0] = function(S)
        -- 0x0005b8c0 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005b8c4 SW
        S.mem[(S.R2 + (64))] = S.R15
        -- 0x0005b8c8 JAL
        S.pc = 0x5b108
        return
end
EsoDoom.AotBlockInsnCounts[0x5b8c0] = 3

EsoDoom.AotBlocks[0x5b8f8] = function(S)
        -- 0x0005b8f8 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005b8fc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005b900 JAL
        S.pc = 0x5b694
        return
end
EsoDoom.AotBlockInsnCounts[0x5b8f8] = 3

EsoDoom.AotBlocks[0x5b914] = function(S)
        -- 0x0005b914 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005b918 ADD
        S.R30 = BitAnd((S.R25 + S.R15), 0xFFFFFFFF)
        -- 0x0005b91c JAL
        S.pc = 0x5b1b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b914] = 3

EsoDoom.AotBlocks[0x5b920] = function(S)
        -- 0x0005b920 LW
        S.R31 = S.mem[(S.R2 + (132))] or 0
        -- 0x0005b924 JAL
        S.pc = 0x5b034
        return
end
EsoDoom.AotBlockInsnCounts[0x5b920] = 2

EsoDoom.AotBlocks[0x5b928] = function(S)
        -- 0x0005b928 SW
        S.mem[(S.R2 + (48))] = S.R0
        -- 0x0005b92c SW
        S.mem[(S.R2 + (32))] = S.R0
        -- 0x0005b930 JAL
        S.pc = 0x58ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x5b928] = 3

EsoDoom.AotBlocks[0x5b94c] = function(S)
        -- 0x0005b94c ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0005b950 SW
        S.mem[(S.R18 + (0))] = S.R15
        -- 0x0005b954 JAL
        S.pc = 0x5b870
        return
end
EsoDoom.AotBlockInsnCounts[0x5b94c] = 3

EsoDoom.AotBlocks[0x5b968] = function(S)
        -- 0x0005b968 ADDI
        S.R2 = BitAnd((S.R2 + (-800)), 0xFFFFFFFF)
        -- 0x0005b96c SW
        S.mem[(S.R2 + (792))] = S.R8
        -- 0x0005b970 SW
        S.mem[(S.R2 + (784))] = S.R18
        -- 0x0005b974 SW
        S.mem[(S.R2 + (796))] = S.R1
        -- 0x0005b978 SW
        S.mem[(S.R2 + (788))] = S.R9
        -- 0x0005b97c SW
        S.mem[(S.R2 + (780))] = S.R19
        -- 0x0005b980 SW
        S.mem[(S.R2 + (776))] = S.R20
        -- 0x0005b984 SW
        S.mem[(S.R2 + (772))] = S.R21
        -- 0x0005b988 SW
        S.mem[(S.R2 + (768))] = S.R22
        -- 0x0005b98c SW
        S.mem[(S.R2 + (764))] = S.R23
        -- 0x0005b990 SW
        S.mem[(S.R2 + (760))] = S.R24
        -- 0x0005b994 SW
        S.mem[(S.R2 + (756))] = S.R25
        -- 0x0005b998 SW
        S.mem[(S.R2 + (752))] = S.R26
        -- 0x0005b99c SW
        S.mem[(S.R2 + (748))] = S.R27
        -- 0x0005b9a0 ADDI
        S.R8 = BitAnd((S.R2 + (800)), 0xFFFFFFFF)
        -- 0x0005b9a4 LH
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
        -- 0x0005b9a8 SW
        S.mem[(S.R8 + (-752))] = S.R13
        -- 0x0005b9ac LW
        S.R15 = S.mem[(S.R11 + (100))] or 0
        -- 0x0005b9b0 SLLI
        S.R13 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005b9b4 ADDI
        S.R18 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005b9b8 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5b9d8 else S.pc = 0x5b9bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b968] = 21

EsoDoom.AotBlocks[0x5b9bc] = function(S)
        -- 0x0005b9bc LUI
        S.R13 = 0xffffe000
        -- 0x0005b9c0 LUI
        S.R12 = 0x2000
        -- 0x0005b9c4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005b9c8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x0005b9cc AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0005b9d0 SH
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
        -- 0x0005b9d4 SW
        S.mem[(S.R11 + (100))] = S.R15
        -- 0x0005b9d8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005b9dc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b9e4 else S.pc = 0x5b9e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9bc] = 9

EsoDoom.AotBlocks[0x5b9d8] = function(S)
        -- 0x0005b9d8 SLLI
        S.R14 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005b9dc BGE
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5b9e4 else S.pc = 0x5b9e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9d8] = 2

EsoDoom.AotBlocks[0x5b9e0] = function(S)
        -- 0x0005b9e0 JAL
        S.pc = 0x5d8a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9e0] = 1

EsoDoom.AotBlocks[0x5b9e4] = function(S)
        -- 0x0005b9e4 SW
        S.mem[(S.R8 + (-740))] = S.R10
        -- 0x0005b9e8 ADDI
        S.R24 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005b9ec ADDI
        S.R10 = BitAnd((S.R8 + (-712)), 0xFFFFFFFF)
        -- 0x0005b9f0 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005b9f4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005b9f8 JAL
        S.R1 = 0x5b9fc
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9e4] = 6

EsoDoom.AotBlocks[0x5b9fc] = function(S)
        -- 0x0005b9fc ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ba00 SW
        S.mem[(S.R8 + (-760))] = S.R0
        -- 0x0005ba04 SW
        S.mem[(S.R8 + (-748))] = S.R0
        -- 0x0005ba08 SW
        S.mem[(S.R8 + (-756))] = S.R0
        -- 0x0005ba0c SW
        S.mem[(S.R8 + (-744))] = S.R0
        -- 0x0005ba10 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ba14 AUIPC
        S.R9 = 0x491a14
        -- 0x0005ba18 LW
        S.R9 = S.mem[(S.R9 + (-1872))] or 0
        -- 0x0005ba1c JAL
        S.R1 = 0x5ba20
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x5b9fc] = 9

EsoDoom.AotBlocks[0x5ba14] = function(S)
        -- 0x0005ba14 AUIPC
        S.R9 = 0x491a14
        -- 0x0005ba18 LW
        S.R9 = S.mem[(S.R9 + (-1872))] or 0
        -- 0x0005ba1c JAL
        S.R1 = 0x5ba20
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba14] = 3

EsoDoom.AotBlocks[0x5ba20] = function(S)
        -- 0x0005ba20 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ba24 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005ba28 ADDI
        S.R14 = BitAnd((S.R8 + (-712)), 0xFFFFFFFF)
        -- 0x0005ba2c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ba30 ADDI
        S.R11 = BitAnd((S.R8 + (-716)), 0xFFFFFFFF)
        -- 0x0005ba34 JALR
        do local t = S.R9 + (0); S.R1 = 0x5ba38; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ba20] = 6

EsoDoom.AotBlocks[0x5bab8] = function(S)
        -- 0x0005bab8 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005babc BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bba0 else S.pc = 0x5bac0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bab8] = 2

EsoDoom.AotBlocks[0x5bac0] = function(S)
        -- 0x0005bac0 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bac4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bacc else S.pc = 0x5bac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bac0] = 2

EsoDoom.AotBlocks[0x5bac8] = function(S)
        -- 0x0005bac8 JAL
        S.pc = 0x5d8a8
        return
end
EsoDoom.AotBlockInsnCounts[0x5bac8] = 1

EsoDoom.AotBlocks[0x5bacc] = function(S)
        -- 0x0005bacc LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bad0 LHU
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
        -- 0x0005bad4 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bad8 BEQ
        if S.R19 == S.R0 then S.pc = 0x5bb04 else S.pc = 0x5badc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bacc] = 4

EsoDoom.AotBlocks[0x5badc] = function(S)
        -- 0x0005badc ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005bae0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bae4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005bae8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005baec ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005baf0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005baf4 JAL
        S.R1 = 0x5baf8
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x5badc] = 7

EsoDoom.AotBlocks[0x5bae4] = function(S)
        -- 0x0005bae4 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005bae8 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005baec ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0005baf0 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005baf4 JAL
        S.R1 = 0x5baf8
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x5bae4] = 5

EsoDoom.AotBlocks[0x5baf8] = function(S)
        -- 0x0005baf8 LW
        S.R15 = S.mem[(S.R9 + (-4))] or 0
        -- 0x0005bafc SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x0005bb00 BNE
        if S.R18 ~= S.R19 then S.pc = 0x5bae4 else S.pc = 0x5bb04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5baf8] = 3

EsoDoom.AotBlocks[0x5bb04] = function(S)
        -- 0x0005bb04 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005bb08 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005bb0c BEQ
        if S.R20 == S.R0 then S.pc = 0x5bb18 else S.pc = 0x5bb10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb04] = 3

EsoDoom.AotBlocks[0x5bb0c] = function(S)
        -- 0x0005bb0c BEQ
        if S.R20 == S.R0 then S.pc = 0x5bb18 else S.pc = 0x5bb10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb0c] = 1

EsoDoom.AotBlocks[0x5bb10] = function(S)
        -- 0x0005bb10 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005bb14 JAL
        S.R1 = 0x5bb18
        S.pc = 0x4bc24
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb10] = 2

EsoDoom.AotBlocks[0x5bb18] = function(S)
        -- 0x0005bb18 LW
        S.R10 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bb1c ADDI
        S.R2 = BitAnd((S.R8 + (-800)), 0xFFFFFFFF)
        -- 0x0005bb20 LW
        S.R1 = S.mem[(S.R2 + (796))] or 0
        -- 0x0005bb24 LW
        S.R8 = S.mem[(S.R2 + (792))] or 0
        -- 0x0005bb28 LW
        S.R9 = S.mem[(S.R2 + (788))] or 0
        -- 0x0005bb2c LW
        S.R18 = S.mem[(S.R2 + (784))] or 0
        -- 0x0005bb30 LW
        S.R19 = S.mem[(S.R2 + (780))] or 0
        -- 0x0005bb34 LW
        S.R20 = S.mem[(S.R2 + (776))] or 0
        -- 0x0005bb38 LW
        S.R21 = S.mem[(S.R2 + (772))] or 0
        -- 0x0005bb3c LW
        S.R22 = S.mem[(S.R2 + (768))] or 0
        -- 0x0005bb40 LW
        S.R23 = S.mem[(S.R2 + (764))] or 0
        -- 0x0005bb44 LW
        S.R24 = S.mem[(S.R2 + (760))] or 0
        -- 0x0005bb48 LW
        S.R25 = S.mem[(S.R2 + (756))] or 0
        -- 0x0005bb4c LW
        S.R26 = S.mem[(S.R2 + (752))] or 0
        -- 0x0005bb50 LW
        S.R27 = S.mem[(S.R2 + (748))] or 0
        -- 0x0005bb54 ADDI
        S.R2 = BitAnd((S.R2 + (800)), 0xFFFFFFFF)
        -- 0x0005bb58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bb18] = 17

EsoDoom.AotBlocks[0x5bba0] = function(S)
        -- 0x0005bba0 LHU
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
        -- 0x0005bba4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x40)
        -- 0x0005bba8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5bac0 else S.pc = 0x5bbac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bba0] = 3

EsoDoom.AotBlocks[0x5bbac] = function(S)
        -- 0x0005bbac LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bbb0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5bb18 else S.pc = 0x5bbb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbac] = 2

EsoDoom.AotBlocks[0x5bbb4] = function(S)
        -- 0x0005bbb4 LW
        S.R14 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005bbb8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005bbbc BEQ
        if S.R14 == S.R15 then S.pc = 0x5bacc else S.pc = 0x5bbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbb4] = 3

EsoDoom.AotBlocks[0x5bbc0] = function(S)
        -- 0x0005bbc0 LW
        S.R15 = S.mem[(S.R8 + (-748))] or 0
        -- 0x0005bbc4 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005bbc8 JAL
        S.pc = 0x5bb0c
        return
end
EsoDoom.AotBlockInsnCounts[0x5bbc0] = 3

EsoDoom.AotBlocks[0x5bdec] = function(S)
        -- 0x0005bdec LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bdf0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bdf4 ADDI
        S.R14 = BitAnd((S.R12 + (-43)), 0xFFFFFFFF)
        -- 0x0005bdf8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xff)
        -- 0x0005bdfc BLTU
        if S.R20 < S.R14 then S.pc = 0x5c5a0 else S.pc = 0x5be00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bdec] = 5

EsoDoom.AotBlocks[0x5be00] = function(S)
        -- 0x0005be00 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0005be04 ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0005be08 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005be0c ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x0005be10 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be00] = 5

EsoDoom.AotBlocks[0x5be10] = function(S)
        -- 0x0005be10 JALR
        do local t = S.R14 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5be10] = 1

EsoDoom.AotBlocks[0x5bf64] = function(S)
        -- 0x0005bf64 JAL
        S.R1 = 0x5bf68
        S.pc = 0x54298
        return
end
EsoDoom.AotBlockInsnCounts[0x5bf64] = 1

EsoDoom.AotBlocks[0x5bf68] = function(S)
        -- 0x0005bf68 BEQ
        if S.R10 == S.R18 then S.pc = 0x5bab8 else S.pc = 0x5bf6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bf68] = 1

EsoDoom.AotBlocks[0x5bf6c] = function(S)
        -- 0x0005bf6c LW
        S.R15 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005bf70 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005bf74 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005bf78 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005bf7c SW
        S.mem[(S.R24 + (0))] = S.R15
        -- 0x0005bf80 ADD
        S.R15 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0005bf84 SB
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
        -- 0x0005bf88 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005bf8c SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005bf90 ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x0005bf94 BNE
        if S.R27 ~= S.R20 then S.pc = 0x5bfa4 else S.pc = 0x5bf98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bf6c] = 11

EsoDoom.AotBlocks[0x5bf98] = function(S)
        -- 0x0005bf98 LW
        S.R15 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005bf9c ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005bfa0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5bfb4 else S.pc = 0x5bfa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bf98] = 3

EsoDoom.AotBlocks[0x5bfa4] = function(S)
        -- 0x0005bfa4 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005bfa8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005bfac ADDI
        S.R10 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005bfb0 JAL
        S.R1 = 0x5bfb4
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfa4] = 4

EsoDoom.AotBlocks[0x5bfb4] = function(S)
        -- 0x0005bfb4 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005bfb8 ADDI
        S.R14 = BitAnd((S.R8 + (-688)), 0xFFFFFFFF)
        -- 0x0005bfbc ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005bfc0 ADDI
        S.R12 = BitAnd((S.R8 + (-424)), 0xFFFFFFFF)
        -- 0x0005bfc4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005bfc8 JAL
        S.R1 = 0x5bfcc
        S.pc = 0x5ec6c
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfb4] = 6

EsoDoom.AotBlocks[0x5bfcc] = function(S)
        -- 0x0005bfcc ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005bfd0 BEQ
        if S.R10 == S.R22 then S.pc = 0x5bab8 else S.pc = 0x5bfd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfcc] = 2

EsoDoom.AotBlocks[0x5bfd4] = function(S)
        -- 0x0005bfd4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c564 else S.pc = 0x5bfd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfd4] = 1

EsoDoom.AotBlocks[0x5bfd8] = function(S)
        -- 0x0005bfd8 ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005bfdc ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005bfe0 BNE
        if S.R25 ~= S.R0 then S.pc = 0x5c030 else S.pc = 0x5bfe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfd8] = 3

EsoDoom.AotBlocks[0x5bfe4] = function(S)
        -- 0x0005bfe4 SW
        S.mem[(S.R19 + (0))] = S.R0
        -- 0x0005bfe8 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005bfec SUB
        S.R18 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005bff0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005bff4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c02c else S.pc = 0x5bff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfe4] = 5

EsoDoom.AotBlocks[0x5bfe8] = function(S)
        -- 0x0005bfe8 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005bfec SUB
        S.R18 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005bff0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0005bff4 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c02c else S.pc = 0x5bff8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bfe8] = 4

EsoDoom.AotBlocks[0x5bff8] = function(S)
        -- 0x0005bff8 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005bffc BEQ
        if S.R15 == S.R0 then S.pc = 0x5c02c else S.pc = 0x5c000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5bff8] = 2

EsoDoom.AotBlocks[0x5c000] = function(S)
        -- 0x0005c000 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c004 SLLI
        S.R11 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x0005c008 JAL
        S.R1 = 0x5c00c
        S.pc = 0x4c4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c000] = 3

EsoDoom.AotBlocks[0x5c00c] = function(S)
        -- 0x0005c00c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005c010 BEQ
        if S.R10 == S.R0 then S.pc = 0x5bac0 else S.pc = 0x5c014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c00c] = 2

EsoDoom.AotBlocks[0x5c014] = function(S)
        -- 0x0005c014 LW
        S.R15 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c018 LW
        S.R14 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c01c ADD
        S.R19 = BitAnd((S.R10 + S.R18), 0xFFFFFFFF)
        -- 0x0005c020 SW
        S.mem[(S.R15 + (0))] = S.R10
        -- 0x0005c024 SLLI
        S.R15 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0005c028 SW
        S.mem[(S.R8 + (-764))] = S.R15
        -- 0x0005c02c ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c030 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c034 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c050 else S.pc = 0x5c038 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c014] = 9

EsoDoom.AotBlocks[0x5c02c] = function(S)
        -- 0x0005c02c ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x0005c030 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c034 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c050 else S.pc = 0x5c038 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c02c] = 3

EsoDoom.AotBlocks[0x5c030] = function(S)
        -- 0x0005c030 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c034 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c050 else S.pc = 0x5c038 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c030] = 2

EsoDoom.AotBlocks[0x5c038] = function(S)
        -- 0x0005c038 BEQ
        if S.R9 == S.R0 then S.pc = 0x5c060 else S.pc = 0x5c03c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c038] = 1

EsoDoom.AotBlocks[0x5c03c] = function(S)
        -- 0x0005c03c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c040 JAL
        S.pc = 0x5bf64
        return
end
EsoDoom.AotBlockInsnCounts[0x5c03c] = 2

EsoDoom.AotBlocks[0x5c044] = function(S)
        -- 0x0005c044 BEQ
        if S.R25 == S.R0 then S.pc = 0x5bfe8 else S.pc = 0x5c048 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c044] = 1

EsoDoom.AotBlocks[0x5c048] = function(S)
        -- 0x0005c048 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c04c BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c03c else S.pc = 0x5c050 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c048] = 2

EsoDoom.AotBlocks[0x5c050] = function(S)
        -- 0x0005c050 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c054 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c058 JAL
        S.R1 = 0x5c05c
        S.pc = 0x5f394
        return
end
EsoDoom.AotBlockInsnCounts[0x5c050] = 3

EsoDoom.AotBlocks[0x5c05c] = function(S)
        -- 0x0005c05c BEQ
        if S.R10 == S.R0 then S.pc = 0x5c038 else S.pc = 0x5c060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c05c] = 1

EsoDoom.AotBlocks[0x5c060] = function(S)
        -- 0x0005c060 LW
        S.R15 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c064 SUB
        S.R11 = BitAnd((S.R19 - S.R21), 0xFFFFFFFF)
        -- 0x0005c068 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0005c06c BGEU
        if S.R14 >= S.R15 then S.pc = 0x5c07c else S.pc = 0x5c070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c060] = 4

EsoDoom.AotBlocks[0x5c070] = function(S)
        -- 0x0005c070 LW
        S.R15 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c074 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c07c else S.pc = 0x5c078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c070] = 2

EsoDoom.AotBlocks[0x5c078] = function(S)
        -- 0x0005c078 JAL
        S.pc = 0x5d618
        return
end
EsoDoom.AotBlockInsnCounts[0x5c078] = 1

EsoDoom.AotBlocks[0x5c07c] = function(S)
        -- 0x0005c07c LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c080 SLTIU
        S.R25 = (S.R25 < 0x1) and 1 or 0
        -- 0x0005c084 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c088 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0005c08c SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c090 JAL
        S.pc = 0x5ba14
        return
end
EsoDoom.AotBlockInsnCounts[0x5c07c] = 6

EsoDoom.AotBlocks[0x5c314] = function(S)
        -- 0x0005c314 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c330 else S.pc = 0x5c318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c314] = 1

EsoDoom.AotBlocks[0x5c318] = function(S)
        -- 0x0005c318 LW
        S.R9 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c31c ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005c320 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005c324 JAL
        S.R1 = 0x5c328
        S.pc = 0x4c4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c318] = 4

EsoDoom.AotBlocks[0x5c328] = function(S)
        -- 0x0005c328 BEQ
        if S.R10 == S.R0 then S.pc = 0x5c330 else S.pc = 0x5c32c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c328] = 1

EsoDoom.AotBlocks[0x5c32c] = function(S)
        -- 0x0005c32c SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0005c330 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c334 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c338 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c33c JAL
        S.pc = 0x5ba14
        return
end
EsoDoom.AotBlockInsnCounts[0x5c32c] = 5

EsoDoom.AotBlocks[0x5c330] = function(S)
        -- 0x0005c330 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c334 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c338 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c33c JAL
        S.pc = 0x5ba14
        return
end
EsoDoom.AotBlockInsnCounts[0x5c330] = 4

EsoDoom.AotBlocks[0x5c564] = function(S)
        -- 0x0005c564 ADDI
        S.R15 = BitAnd((S.R0 + (-2)), 0xFFFFFFFF)
        -- 0x0005c568 BEQ
        if S.R10 == S.R15 then S.pc = 0x5c9bc else S.pc = 0x5c56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c564] = 2

EsoDoom.AotBlocks[0x5c56c] = function(S)
        -- 0x0005c56c ADD
        S.R26 = BitAnd((S.R26 + S.R18), 0xFFFFFFFF)
        -- 0x0005c570 BNE
        if S.R10 ~= S.R20 then S.pc = 0x5c580 else S.pc = 0x5c574 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c56c] = 2

EsoDoom.AotBlocks[0x5c574] = function(S)
        -- 0x0005c574 LW
        S.R15 = S.mem[(S.R8 + (-688))] or 0
        -- 0x0005c578 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005c57c BEQ
        if S.R15 == S.R14 then S.pc = 0x5c044 else S.pc = 0x5c580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c574] = 3

EsoDoom.AotBlocks[0x5c580] = function(S)
        -- 0x0005c580 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c584 BEQ
        if S.R25 == S.R0 then S.pc = 0x5bfe8 else S.pc = 0x5c588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c580] = 2

EsoDoom.AotBlocks[0x5c588] = function(S)
        -- 0x0005c588 JAL
        S.pc = 0x5c030
        return
end
EsoDoom.AotBlockInsnCounts[0x5c588] = 1

EsoDoom.AotBlocks[0x5c5a0] = function(S)
        -- 0x0005c5a0 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x200)
        -- 0x0005c5a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c6d8 else S.pc = 0x5c5a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5a0] = 2

EsoDoom.AotBlocks[0x5c5a8] = function(S)
        -- 0x0005c5a8 LW
        S.R15 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c5ac LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c5b0 BNE
        if S.R14 ~= S.R12 then S.pc = 0x5c6d8 else S.pc = 0x5c5b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5a8] = 3

EsoDoom.AotBlocks[0x5c5b4] = function(S)
        -- 0x0005c5b4 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c5b8 SW
        S.mem[(S.R8 + (-800))] = S.R19
        -- 0x0005c5bc ADDI
        S.R27 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c5c0 JAL
        S.pc = 0x5c5e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5b4] = 4

EsoDoom.AotBlocks[0x5c5c4] = function(S)
        -- 0x0005c5c4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x0005c5c8 SW
        S.mem[(S.R24 + (0))] = S.R13
        -- 0x0005c5cc LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c5d0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c5d4 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c5d8 BNE
        if S.R14 ~= S.R15 then S.pc = 0x5c624 else S.pc = 0x5c5dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5c4] = 6

EsoDoom.AotBlocks[0x5c5dc] = function(S)
        -- 0x0005c5dc ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005c5e0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c5e4 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c5e8 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c5ec BEQ
        if S.R15 == S.R0 then S.pc = 0x5d078 else S.pc = 0x5c5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5dc] = 5

EsoDoom.AotBlocks[0x5c5e0] = function(S)
        -- 0x0005c5e0 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c5e4 ADDI
        S.R19 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c5e8 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005c5ec BEQ
        if S.R15 == S.R0 then S.pc = 0x5d078 else S.pc = 0x5c5f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5e0] = 4

EsoDoom.AotBlocks[0x5c5f0] = function(S)
        -- 0x0005c5f0 LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c5f4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005c5f8 SW
        S.mem[(S.R24 + (4))] = S.R15
        -- 0x0005c5fc BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5c5c4 else S.pc = 0x5c600 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c5f0] = 4

EsoDoom.AotBlocks[0x5c600] = function(S)
        -- 0x0005c600 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c604 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c608 JAL
        S.R1 = 0x5c60c
        S.pc = 0x5f394
        return
end
EsoDoom.AotBlockInsnCounts[0x5c600] = 3

EsoDoom.AotBlocks[0x5c60c] = function(S)
        -- 0x0005c60c BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c624 else S.pc = 0x5c610 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c60c] = 1

EsoDoom.AotBlocks[0x5c610] = function(S)
        -- 0x0005c610 LW
        S.R13 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c614 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c618 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c61c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c620 BEQ
        if S.R14 == S.R15 then S.pc = 0x5c5dc else S.pc = 0x5c624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c610] = 5

EsoDoom.AotBlocks[0x5c614] = function(S)
        -- 0x0005c614 LBU
        do local a = S.R27 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c618 ADDI
        S.R27 = BitAnd((S.R27 + (1)), 0xFFFFFFFF)
        -- 0x0005c61c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c620 BEQ
        if S.R14 == S.R15 then S.pc = 0x5c5dc else S.pc = 0x5c624 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c614] = 4

EsoDoom.AotBlocks[0x5c624] = function(S)
        -- 0x0005c624 LW
        S.R14 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005c628 ADDI
        S.R31 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005c62c ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c630 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c634 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c638 ADDI
        S.R21 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c63c LW
        S.R23 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c640 SW
        S.mem[(S.R8 + (-772))] = S.R18
        -- 0x0005c644 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c648 ADDI
        S.R20 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c64c LW
        S.R27 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c650 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005c654 SW
        S.mem[(S.R8 + (-768))] = S.R9
        -- 0x0005c658 ADD
        S.R9 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x0005c65c ADDI
        S.R21 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0005c660 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c664 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c668 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c66c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c670 JAL
        S.R1 = 0x5c674
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5c624] = 20

EsoDoom.AotBlocks[0x5c660] = function(S)
        -- 0x0005c660 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c664 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c668 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c66c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005c670 JAL
        S.R1 = 0x5c674
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5c660] = 5

EsoDoom.AotBlocks[0x5c674] = function(S)
        -- 0x0005c674 BNE
        if S.R20 ~= S.R9 then S.pc = 0x5c660 else S.pc = 0x5c678 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c674] = 1

EsoDoom.AotBlocks[0x5c678] = function(S)
        -- 0x0005c678 LW
        S.R9 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c67c LW
        S.R18 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c680 ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c684 SUB
        S.R26 = BitAnd((S.R26 - S.R21), 0xFFFFFFFF)
        -- 0x0005c688 JAL
        S.pc = 0x5c6ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5c678] = 5

EsoDoom.AotBlocks[0x5c6b4] = function(S)
        -- 0x0005c6b4 LW
        S.R14 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c6b8 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x0005c6bc ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005c6c0 SW
        S.mem[(S.R24 + (4))] = S.R14
        -- 0x0005c6c4 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5c99c else S.pc = 0x5c6c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6b4] = 5

EsoDoom.AotBlocks[0x5c6c8] = function(S)
        -- 0x0005c6c8 LW
        S.R14 = S.mem[(S.R24 + (0))] or 0
        -- 0x0005c6cc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005c6d0 SW
        S.mem[(S.R24 + (0))] = S.R14
        -- 0x0005c6d4 BNE
        if S.R19 ~= S.R0 then S.pc = 0x5bdec else S.pc = 0x5c6d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6c8] = 4

EsoDoom.AotBlocks[0x5c6d8] = function(S)
        -- 0x0005c6d8 LW
        S.R27 = S.mem[(S.R8 + (-768))] or 0
        -- 0x0005c6dc LW
        S.R23 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005c6e0 ADDI
        S.R19 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005c6e4 ADDI
        S.R15 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005c6e8 ADDI
        S.R18 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005c6ec ADDI
        S.R28 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x0005c6f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c800 else S.pc = 0x5c6f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6d8] = 7

EsoDoom.AotBlocks[0x5c6ec] = function(S)
        -- 0x0005c6ec ADDI
        S.R28 = BitAnd((S.R18 + (-1)), 0xFFFFFFFF)
        -- 0x0005c6f0 BEQ
        if S.R15 == S.R0 then S.pc = 0x5c800 else S.pc = 0x5c6f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6ec] = 2

EsoDoom.AotBlocks[0x5c6f4] = function(S)
        -- 0x0005c6f4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c6f8 BLTU
        if S.R14 < S.R28 then S.pc = 0x5c700 else S.pc = 0x5c6fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6f4] = 2

EsoDoom.AotBlocks[0x5c6fc] = function(S)
        -- 0x0005c6fc JAL
        S.pc = 0x5d8fc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c6fc] = 1

EsoDoom.AotBlocks[0x5c700] = function(S)
        -- 0x0005c700 ADDI
        S.R14 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005c704 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0005c708 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffeff)
        -- 0x0005c70c BGEU
        if S.R12 >= S.R14 then S.pc = 0x5d3f0 else S.pc = 0x5c710 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c700] = 4

EsoDoom.AotBlocks[0x5c710] = function(S)
        -- 0x0005c710 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x10)
        -- 0x0005c714 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c718 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ba14 else S.pc = 0x5c71c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c710] = 3

EsoDoom.AotBlocks[0x5c71c] = function(S)
        -- 0x0005c71c SB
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
        -- 0x0005c720 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x600)
        -- 0x0005c724 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005c728 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5c864 else S.pc = 0x5c72c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c71c] = 4

EsoDoom.AotBlocks[0x5c72c] = function(S)
        -- 0x0005c72c LW
        S.R14 = S.mem[(S.R8 + (-784))] or 0
        -- 0x0005c730 BEQ
        if S.R15 == S.R14 then S.pc = 0x5c86c else S.pc = 0x5c734 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c72c] = 2

EsoDoom.AotBlocks[0x5c734] = function(S)
        -- 0x0005c734 SUB
        S.R12 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005c738 SW
        S.mem[(S.R8 + (-788))] = S.R25
        -- 0x0005c73c LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c740 ADDI
        S.R14 = BitAnd((S.R8 + (-78)), 0xFFFFFFFF)
        -- 0x0005c744 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c750 else S.pc = 0x5c748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c734] = 5

EsoDoom.AotBlocks[0x5c73c] = function(S)
        -- 0x0005c73c LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c740 ADDI
        S.R14 = BitAnd((S.R8 + (-78)), 0xFFFFFFFF)
        -- 0x0005c744 BLTU
        if S.R15 < S.R14 then S.pc = 0x5c750 else S.pc = 0x5c748 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c73c] = 3

EsoDoom.AotBlocks[0x5c748] = function(S)
        -- 0x0005c748 ADDI
        S.R15 = BitAnd((S.R8 + (-79)), 0xFFFFFFFF)
        -- 0x0005c74c SW
        S.mem[(S.R8 + (-788))] = S.R15
        -- 0x0005c750 LW
        S.R10 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c754 AUIPC
        S.R11 = 0x6a754
        -- 0x0005c758 ADDI
        S.R11 = BitAnd((S.R11 + (724)), 0xFFFFFFFF)
        -- 0x0005c75c JAL
        S.R1 = 0x5c760
        S.pc = 0x5dedc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c748] = 6

EsoDoom.AotBlocks[0x5c750] = function(S)
        -- 0x0005c750 LW
        S.R10 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005c754 AUIPC
        S.R11 = 0x6a754
        -- 0x0005c758 ADDI
        S.R11 = BitAnd((S.R11 + (724)), 0xFFFFFFFF)
        -- 0x0005c75c JAL
        S.R1 = 0x5c760
        S.pc = 0x5dedc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c750] = 4

EsoDoom.AotBlocks[0x5c760] = function(S)
        -- 0x0005c760 JAL
        S.pc = 0x5c86c
        return
end
EsoDoom.AotBlockInsnCounts[0x5c760] = 1

EsoDoom.AotBlocks[0x5c800] = function(S)
        -- 0x0005c800 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005c804 BLTU
        if S.R14 < S.R28 then S.pc = 0x5c80c else S.pc = 0x5c808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c800] = 2

EsoDoom.AotBlocks[0x5c808] = function(S)
        -- 0x0005c808 JAL
        S.pc = 0x5d8fc
        return
end
EsoDoom.AotBlockInsnCounts[0x5c808] = 1

EsoDoom.AotBlocks[0x5c80c] = function(S)
        -- 0x0005c80c ADDI
        S.R14 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005c810 ADDI
        S.R12 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0005c814 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c818 BGEU
        if S.R12 >= S.R14 then S.pc = 0x5d44c else S.pc = 0x5c81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c80c] = 4

EsoDoom.AotBlocks[0x5c81c] = function(S)
        -- 0x0005c81c ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x100)
        -- 0x0005c820 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c710 else S.pc = 0x5c824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c81c] = 2

EsoDoom.AotBlocks[0x5c824] = function(S)
        -- 0x0005c824 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x400)
        -- 0x0005c828 BEQ
        if S.R14 == S.R0 then S.pc = 0x5c830 else S.pc = 0x5c82c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c824] = 2

EsoDoom.AotBlocks[0x5c82c] = function(S)
        -- 0x0005c82c JAL
        S.pc = 0x5d940
        return
end
EsoDoom.AotBlockInsnCounts[0x5c82c] = 1

EsoDoom.AotBlocks[0x5c830] = function(S)
        -- 0x0005c830 LBU
        do local a = S.R25 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005c834 ADDI
        S.R14 = BitAnd((S.R0 + (69)), 0xFFFFFFFF)
        -- 0x0005c838 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xdf)
        -- 0x0005c83c BNE
        if S.R13 ~= S.R14 then S.pc = 0x5d210 else S.pc = 0x5c840 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c830] = 4

EsoDoom.AotBlocks[0x5c840] = function(S)
        -- 0x0005c840 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005c844 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0005c848 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c84c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c850 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c854 JAL
        S.R1 = 0x5c858
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5c840] = 6

EsoDoom.AotBlocks[0x5c848] = function(S)
        -- 0x0005c848 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c84c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c850 ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c854 JAL
        S.R1 = 0x5c858
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5c848] = 4

EsoDoom.AotBlocks[0x5c858] = function(S)
        -- 0x0005c858 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x10)
        -- 0x0005c85c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ba14 else S.pc = 0x5c860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c858] = 2

EsoDoom.AotBlocks[0x5c860] = function(S)
        -- 0x0005c860 SB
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
        -- 0x0005c864 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005c868 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d680 else S.pc = 0x5c86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c860] = 3

EsoDoom.AotBlocks[0x5c864] = function(S)
        -- 0x0005c864 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005c868 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5d680 else S.pc = 0x5c86c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c864] = 2

EsoDoom.AotBlocks[0x5c86c] = function(S)
        -- 0x0005c86c LW
        S.R11 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005c870 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c874 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005c878 JAL
        S.R1 = 0x5c87c
        S.pc = 0x4e104
        return
end
EsoDoom.AotBlockInsnCounts[0x5c86c] = 4

EsoDoom.AotBlocks[0x5c87c] = function(S)
        -- 0x0005c87c LW
        S.R15 = S.mem[(S.R8 + (-752))] or 0
        -- 0x0005c880 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0x1)
        -- 0x0005c884 LW
        S.R18 = S.mem[(S.R15 + (0))] or 0
        -- 0x0005c888 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0005c88c SW
        S.mem[(S.R8 + (-752))] = S.R15
        -- 0x0005c890 BEQ
        if S.R14 == S.R0 then S.pc = 0x5d174 else S.pc = 0x5c894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c87c] = 6

EsoDoom.AotBlocks[0x5c894] = function(S)
        -- 0x0005c894 FSD
        S.fpu.fsd(10, S.R18 + (0))
        -- 0x0005c898 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c89c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c8a0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c8a4 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c8a8 JAL
        S.pc = 0x5ba14
        return
end
EsoDoom.AotBlockInsnCounts[0x5c894] = 6

EsoDoom.AotBlocks[0x5c898] = function(S)
        -- 0x0005c898 LW
        S.R15 = S.mem[(S.R8 + (-744))] or 0
        -- 0x0005c89c ADDI
        S.R18 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005c8a0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005c8a4 SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005c8a8 JAL
        S.pc = 0x5ba14
        return
end
EsoDoom.AotBlockInsnCounts[0x5c898] = 5

EsoDoom.AotBlocks[0x5c99c] = function(S)
        -- 0x0005c99c LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c9a0 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c9a4 JAL
        S.R1 = 0x5c9a8
        S.pc = 0x5f394
        return
end
EsoDoom.AotBlockInsnCounts[0x5c99c] = 3

EsoDoom.AotBlocks[0x5c9a8] = function(S)
        -- 0x0005c9a8 AUIPC
        S.R16 = 0x47c9a8
        -- 0x0005c9ac ADDI
        S.R16 = BitAnd((S.R16 + (844)), 0xFFFFFFFF)
        -- 0x0005c9b0 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5c6d8 else S.pc = 0x5c9b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9a8] = 3

EsoDoom.AotBlocks[0x5c9b4] = function(S)
        -- 0x0005c9b4 BNE
        if S.R19 ~= S.R0 then S.pc = 0x5bdec else S.pc = 0x5c9b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9b4] = 1

EsoDoom.AotBlocks[0x5c9b8] = function(S)
        -- 0x0005c9b8 JAL
        S.pc = 0x5c6d8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9b8] = 1

EsoDoom.AotBlocks[0x5c9bc] = function(S)
        -- 0x0005c9bc LW
        S.R15 = S.mem[(S.R24 + (4))] or 0
        -- 0x0005c9c0 BLT
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5bf64 else S.pc = 0x5c9c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9bc] = 2

EsoDoom.AotBlocks[0x5c9c4] = function(S)
        -- 0x0005c9c4 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005c9c8 ADDI
        S.R11 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005c9cc JAL
        S.R1 = 0x5c9d0
        S.pc = 0x5f394
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9c4] = 3

EsoDoom.AotBlocks[0x5c9d0] = function(S)
        -- 0x0005c9d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5bf64 else S.pc = 0x5c9d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9d0] = 1

EsoDoom.AotBlocks[0x5c9d4] = function(S)
        -- 0x0005c9d4 BEQ
        if S.R18 == S.R0 then S.pc = 0x5c060 else S.pc = 0x5c9d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9d4] = 1

EsoDoom.AotBlocks[0x5c9d8] = function(S)
        -- 0x0005c9d8 JAL
        S.pc = 0x5bab8
        return
end
EsoDoom.AotBlockInsnCounts[0x5c9d8] = 1

EsoDoom.AotBlocks[0x5d078] = function(S)
        -- 0x0005d078 LW
        S.R11 = S.mem[(S.R8 + (-776))] or 0
        -- 0x0005d07c LW
        S.R19 = S.mem[(S.R8 + (-800))] or 0
        -- 0x0005d080 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d084 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005d088 JAL
        S.R1 = 0x5d08c
        S.pc = 0x5e0ac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d078] = 5

EsoDoom.AotBlocks[0x5d08c] = function(S)
        -- 0x0005d08c ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0xfffffd7f)
        -- 0x0005d090 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d094 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005d098 SW
        S.mem[(S.R8 + (-784))] = S.R21
        -- 0x0005d09c AUIPC
        S.R16 = 0x47d09c
        -- 0x0005d0a0 ADDI
        S.R16 = BitAnd((S.R16 + (-936)), 0xFFFFFFFF)
        -- 0x0005d0a4 JAL
        S.pc = 0x5c6b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5d08c] = 7

EsoDoom.AotBlocks[0x5d174] = function(S)
        -- 0x0005d174 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x2)
        -- 0x0005d178 BEQ
        if S.R9 == S.R0 then S.pc = 0x5d554 else S.pc = 0x5d17c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d174] = 2

EsoDoom.AotBlocks[0x5d17c] = function(S)
        -- 0x0005d17c ADDI
        S.R10 = BitAnd((S.R8 + (-736)), 0xFFFFFFFF)
        -- 0x0005d180 JAL
        S.R1 = 0x5d184
        S.pc = 0x62728
        return
end
EsoDoom.AotBlockInsnCounts[0x5d17c] = 2

EsoDoom.AotBlocks[0x5d184] = function(S)
        -- 0x0005d184 LW
        S.R11 = S.mem[(S.R8 + (-736))] or 0
        -- 0x0005d188 LW
        S.R12 = S.mem[(S.R8 + (-732))] or 0
        -- 0x0005d18c LW
        S.R13 = S.mem[(S.R8 + (-728))] or 0
        -- 0x0005d190 LW
        S.R14 = S.mem[(S.R8 + (-724))] or 0
        -- 0x0005d194 SW
        S.mem[(S.R18 + (0))] = S.R11
        -- 0x0005d198 SW
        S.mem[(S.R18 + (4))] = S.R12
        -- 0x0005d19c SW
        S.mem[(S.R18 + (8))] = S.R13
        -- 0x0005d1a0 SW
        S.mem[(S.R18 + (12))] = S.R14
        -- 0x0005d1a4 JAL
        S.pc = 0x5c898
        return
end
EsoDoom.AotBlockInsnCounts[0x5d184] = 9

EsoDoom.AotBlocks[0x5d210] = function(S)
        -- 0x0005d210 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d214 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d218 ADDI
        S.R26 = BitAnd((S.R26 + (-2)), 0xFFFFFFFF)
        -- 0x0005d21c JAL
        S.R1 = 0x5d220
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d210] = 4

EsoDoom.AotBlocks[0x5d220] = function(S)
        -- 0x0005d220 LBU
        do local a = S.R25 + (-2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d224 ADDI
        S.R25 = BitAnd((S.R25 + (-2)), 0xFFFFFFFF)
        -- 0x0005d228 JAL
        S.pc = 0x5c848
        return
end
EsoDoom.AotBlockInsnCounts[0x5d220] = 3

EsoDoom.AotBlocks[0x5d3f0] = function(S)
        -- 0x0005d3f0 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005d3f4 BGEU
        if S.R14 >= S.R19 then S.pc = 0x5d974 else S.pc = 0x5d3f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d3f0] = 2

EsoDoom.AotBlocks[0x5d3f8] = function(S)
        -- 0x0005d3f8 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005d3fc BEQ
        if S.R19 == S.R14 then S.pc = 0x5c710 else S.pc = 0x5d400 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d3f8] = 2

EsoDoom.AotBlocks[0x5d400] = function(S)
        -- 0x0005d400 ADDI
        S.R13 = BitAnd((S.R19 + (-4)), 0xFFFFFFFF)
        -- 0x0005d404 ANDI
        S.R20 = EsoDoom.BitAnd(S.R13, 0xff)
        -- 0x0005d408 LW
        S.R21 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d40c XORI
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005d410 ADD
        S.R18 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0005d414 ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d418 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005d41c LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d420 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d424 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d428 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d42c JAL
        S.R1 = 0x5d430
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d400] = 12

EsoDoom.AotBlocks[0x5d41c] = function(S)
        -- 0x0005d41c LBU
        do local a = S.R19 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d420 ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x0005d424 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d428 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005d42c JAL
        S.R1 = 0x5d430
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d41c] = 5

EsoDoom.AotBlocks[0x5d430] = function(S)
        -- 0x0005d430 BNE
        if S.R19 ~= S.R18 then S.pc = 0x5d41c else S.pc = 0x5d434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d430] = 1

EsoDoom.AotBlocks[0x5d434] = function(S)
        -- 0x0005d434 ADDI
        S.R16 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x0005d438 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005d43c ADDI
        S.R15 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005d440 SUB
        S.R26 = BitAnd((S.R16 - S.R20), 0xFFFFFFFF)
        -- 0x0005d444 SUB
        S.R25 = BitAnd((S.R25 - S.R20), 0xFFFFFFFF)
        -- 0x0005d448 JAL
        S.pc = 0x5c81c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d434] = 6

EsoDoom.AotBlocks[0x5d44c] = function(S)
        -- 0x0005d44c ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005d450 BGEU
        if S.R14 >= S.R19 then S.pc = 0x5d974 else S.pc = 0x5d454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d44c] = 2

EsoDoom.AotBlocks[0x5d454] = function(S)
        -- 0x0005d454 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005d458 BNE
        if S.R19 ~= S.R14 then S.pc = 0x5d400 else S.pc = 0x5d45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d454] = 2

EsoDoom.AotBlocks[0x5d458] = function(S)
        -- 0x0005d458 BNE
        if S.R19 ~= S.R14 then S.pc = 0x5d400 else S.pc = 0x5d45c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d458] = 1

EsoDoom.AotBlocks[0x5d45c] = function(S)
        -- 0x0005d45c JAL
        S.pc = 0x5c81c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d45c] = 1

EsoDoom.AotBlocks[0x5d554] = function(S)
        -- 0x0005d554 OP_FP
        S.fpu.op_fp(14, 2, 10, 10, 81)
        -- 0x0005d558 BEQ
        if S.R14 == S.R0 then S.pc = 0x5d634 else S.pc = 0x5d55c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d554] = 2

EsoDoom.AotBlocks[0x5d55c] = function(S)
        -- 0x0005d55c OP_FP
        S.fpu.op_fp(15, 7, 10, 1, 32)
        -- 0x0005d560 FSW
        S.fpu.fsw(15, S.R18 + (0))
        -- 0x0005d564 JAL
        S.pc = 0x5c898
        return
end
EsoDoom.AotBlockInsnCounts[0x5d55c] = 3

EsoDoom.AotBlocks[0x5d618] = function(S)
        -- 0x0005d618 LW
        S.R9 = S.mem[(S.R8 + (-772))] or 0
        -- 0x0005d61c LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005d620 JAL
        S.R1 = 0x5d624
        S.pc = 0x4c4c8
        return
end
EsoDoom.AotBlockInsnCounts[0x5d618] = 3

EsoDoom.AotBlocks[0x5d624] = function(S)
        -- 0x0005d624 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5d62c else S.pc = 0x5d628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d624] = 1

EsoDoom.AotBlocks[0x5d628] = function(S)
        -- 0x0005d628 JAL
        S.pc = 0x5c07c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d628] = 1

EsoDoom.AotBlocks[0x5d62c] = function(S)
        -- 0x0005d62c SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x0005d630 JAL
        S.pc = 0x5c07c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d62c] = 2

EsoDoom.AotBlocks[0x5d634] = function(S)
        -- 0x0005d634 AUIPC
        S.R10 = 0x65634
        -- 0x0005d638 ADDI
        S.R10 = BitAnd((S.R10 + (1048)), 0xFFFFFFFF)
        -- 0x0005d63c JAL
        S.R1 = 0x5d640
        S.pc = 0x54c10
        return
end
EsoDoom.AotBlockInsnCounts[0x5d634] = 3

EsoDoom.AotBlocks[0x5d640] = function(S)
        -- 0x0005d640 FSW
        S.fpu.fsw(10, S.R18 + (0))
        -- 0x0005d644 JAL
        S.pc = 0x5c898
        return
end
EsoDoom.AotBlockInsnCounts[0x5d640] = 2

EsoDoom.AotBlocks[0x5d680] = function(S)
        -- 0x0005d680 LW
        S.R15 = S.mem[(S.R8 + (-788))] or 0
        -- 0x0005d684 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d688 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005d68c ADDI
        S.R11 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005d690 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005d694 JAL
        S.R1 = 0x5d698
        S.pc = 0x4e480
        return
end
EsoDoom.AotBlockInsnCounts[0x5d680] = 6

EsoDoom.AotBlocks[0x5d698] = function(S)
        -- 0x0005d698 LW
        S.R15 = S.mem[(S.R8 + (-792))] or 0
        -- 0x0005d69c SUB
        S.R12 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0005d6a0 JAL
        S.pc = 0x5c73c
        return
end
EsoDoom.AotBlockInsnCounts[0x5d698] = 3

EsoDoom.AotBlocks[0x5d8a8] = function(S)
        -- 0x0005d8a8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005d8ac SW
        S.mem[(S.R8 + (-744))] = S.R15
        -- 0x0005d8b0 JAL
        S.pc = 0x5bb18
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8a8] = 3

EsoDoom.AotBlocks[0x5d8fc] = function(S)
        -- 0x0005d8fc LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d900 BLTU
        if S.R26 < S.R25 then S.pc = 0x5d908 else S.pc = 0x5d904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d8fc] = 2

EsoDoom.AotBlocks[0x5d904] = function(S)
        -- 0x0005d904 JAL
        S.pc = 0x5bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d904] = 1

EsoDoom.AotBlocks[0x5d908] = function(S)
        -- 0x0005d908 LW
        S.R18 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d90c ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d910 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d914 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d918 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d91c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d920 JAL
        S.R1 = 0x5d924
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d908] = 7

EsoDoom.AotBlocks[0x5d910] = function(S)
        -- 0x0005d910 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d914 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d918 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d91c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005d920 JAL
        S.R1 = 0x5d924
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d910] = 5

EsoDoom.AotBlocks[0x5d924] = function(S)
        -- 0x0005d924 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5d910 else S.pc = 0x5d928 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d924] = 1

EsoDoom.AotBlocks[0x5d928] = function(S)
        -- 0x0005d928 JAL
        S.pc = 0x5bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d928] = 1

EsoDoom.AotBlocks[0x5d940] = function(S)
        -- 0x0005d940 LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d944 BLTU
        if S.R26 < S.R25 then S.pc = 0x5d94c else S.pc = 0x5d948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d940] = 2

EsoDoom.AotBlocks[0x5d948] = function(S)
        -- 0x0005d948 JAL
        S.pc = 0x5bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d948] = 1

EsoDoom.AotBlocks[0x5d94c] = function(S)
        -- 0x0005d94c ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d950 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d954 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d958 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d95c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d960 JAL
        S.R1 = 0x5d964
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d94c] = 6

EsoDoom.AotBlocks[0x5d950] = function(S)
        -- 0x0005d950 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d954 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d958 ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d95c ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d960 JAL
        S.R1 = 0x5d964
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d950] = 5

EsoDoom.AotBlocks[0x5d964] = function(S)
        -- 0x0005d964 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5d950 else S.pc = 0x5d968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d964] = 1

EsoDoom.AotBlocks[0x5d968] = function(S)
        -- 0x0005d968 JAL
        S.pc = 0x5bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d968] = 1

EsoDoom.AotBlocks[0x5d974] = function(S)
        -- 0x0005d974 LW
        S.R26 = S.mem[(S.R8 + (-764))] or 0
        -- 0x0005d978 ADDI
        S.R9 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0005d97c BLTU
        if S.R26 < S.R25 then S.pc = 0x5d984 else S.pc = 0x5d980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d974] = 3

EsoDoom.AotBlocks[0x5d980] = function(S)
        -- 0x0005d980 JAL
        S.pc = 0x5bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d980] = 1

EsoDoom.AotBlocks[0x5d984] = function(S)
        -- 0x0005d984 LW
        S.R10 = S.mem[(S.R8 + (-740))] or 0
        -- 0x0005d988 LBU
        do local a = S.R9 + (-1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005d98c ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x0005d990 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005d994 JAL
        S.R1 = 0x5d998
        S.pc = 0x5f278
        return
end
EsoDoom.AotBlockInsnCounts[0x5d984] = 5

EsoDoom.AotBlocks[0x5d998] = function(S)
        -- 0x0005d998 BNE
        if S.R9 ~= S.R26 then S.pc = 0x5d984 else S.pc = 0x5d99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d998] = 1

EsoDoom.AotBlocks[0x5d99c] = function(S)
        -- 0x0005d99c JAL
        S.pc = 0x5bbac
        return
end
EsoDoom.AotBlockInsnCounts[0x5d99c] = 1

EsoDoom.AotBlocks[0x5d9d0] = function(S)
        -- 0x0005d9d0 LW
        S.R14 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005d9d4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005d9d8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005d9dc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005d9e0 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005d9e4 BEQ
        if S.R14 == S.R0 then S.pc = 0x5da78 else S.pc = 0x5d9e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9d0] = 6

EsoDoom.AotBlocks[0x5d9e8] = function(S)
        -- 0x0005d9e8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005d9ec SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0005d9f0 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0005d9f4 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x0005d9f8 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005d9fc SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0005da00 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005da04 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005da08 ADDI
        S.R21 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005da0c JAL
        S.pc = 0x5da18
        return
end
EsoDoom.AotBlockInsnCounts[0x5d9e8] = 10

EsoDoom.AotBlocks[0x5da10] = function(S)
        -- 0x0005da10 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005da14 BEQ
        if S.R13 == S.R0 then S.pc = 0x5da64 else S.pc = 0x5da18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da10] = 2

EsoDoom.AotBlocks[0x5da18] = function(S)
        -- 0x0005da18 LW
        S.R15 = S.mem[(S.R9 + (4))] or 0
        -- 0x0005da1c ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005da20 ADDI
        S.R12 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005da24 SW
        S.mem[(S.R9 + (4))] = S.R12
        -- 0x0005da28 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5da64 else S.pc = 0x5da2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da18] = 5

EsoDoom.AotBlocks[0x5da2c] = function(S)
        -- 0x0005da2c LW
        S.R18 = S.mem[(S.R8 + (4))] or 0
        -- 0x0005da30 BEQ
        if S.R18 == S.R0 then S.pc = 0x5da10 else S.pc = 0x5da34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da2c] = 2

EsoDoom.AotBlocks[0x5da34] = function(S)
        -- 0x0005da34 LW
        S.R12 = S.mem[(S.R8 + (0))] or 0
        -- 0x0005da38 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005da3c ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005da40 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005da44 JAL
        S.R1 = 0x5da48
        S.pc = 0x60edc
        return
end
EsoDoom.AotBlockInsnCounts[0x5da34] = 5

EsoDoom.AotBlocks[0x5da48] = function(S)
        -- 0x0005da48 BEQ
        if S.R10 == S.R21 then S.pc = 0x5da94 else S.pc = 0x5da4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da48] = 1

EsoDoom.AotBlocks[0x5da4c] = function(S)
        -- 0x0005da4c LW
        S.R14 = S.mem[(S.R9 + (8))] or 0
        -- 0x0005da50 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x0005da54 SUB
        S.R14 = BitAnd((S.R14 - S.R18), 0xFFFFFFFF)
        -- 0x0005da58 SW
        S.mem[(S.R9 + (8))] = S.R14
        -- 0x0005da5c ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005da60 BNE
        if S.R13 ~= S.R0 then S.pc = 0x5da18 else S.pc = 0x5da64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da4c] = 6

EsoDoom.AotBlocks[0x5da64] = function(S)
        -- 0x0005da64 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005da68 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005da6c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005da70 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005da74 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005da78 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005da7c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005da80 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005da84 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005da88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005da8c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005da90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da64] = 12

EsoDoom.AotBlocks[0x5da78] = function(S)
        -- 0x0005da78 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005da7c SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005da80 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005da84 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005da88 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005da8c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005da90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da78] = 7

EsoDoom.AotBlocks[0x5da94] = function(S)
        -- 0x0005da94 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005da98 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005da9c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005daa0 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005daa4 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005daa8 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005daac SW
        S.mem[(S.R9 + (8))] = S.R0
        -- 0x0005dab0 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0005dab4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005dab8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005dabc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5da94] = 11

EsoDoom.AotBlocks[0x5dac0] = function(S)
        -- 0x0005dac0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dac4 ADDI
        S.R14 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0005dac8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5db4c else S.pc = 0x5dacc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dac0] = 3

EsoDoom.AotBlocks[0x5dacc] = function(S)
        -- 0x0005dacc ADDI
        S.R14 = BitAnd((S.R0 + (119)), 0xFFFFFFFF)
        -- 0x0005dad0 BEQ
        if S.R15 == S.R14 then S.pc = 0x5daec else S.pc = 0x5dad4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dacc] = 2

EsoDoom.AotBlocks[0x5dad4] = function(S)
        -- 0x0005dad4 ADDI
        S.R14 = BitAnd((S.R0 + (97)), 0xFFFFFFFF)
        -- 0x0005dad8 BEQ
        if S.R15 == S.R14 then S.pc = 0x5db5c else S.pc = 0x5dadc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dad4] = 2

EsoDoom.AotBlocks[0x5dadc] = function(S)
        -- 0x0005dadc ADDI
        S.R15 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0005dae0 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0005dae4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dae8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dadc] = 4

EsoDoom.AotBlocks[0x5daec] = function(S)
        -- 0x0005daec ADDI
        S.R6 = BitAnd((S.R0 + (1536)), 0xFFFFFFFF)
        -- 0x0005daf0 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005daf4 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005daf8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dafc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005db00 BEQ
        if S.R15 == S.R0 then S.pc = 0x5db2c else S.pc = 0x5db04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5daec] = 6

EsoDoom.AotBlocks[0x5daf8] = function(S)
        -- 0x0005daf8 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005dafc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005db00 BEQ
        if S.R15 == S.R0 then S.pc = 0x5db2c else S.pc = 0x5db04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5daf8] = 3

EsoDoom.AotBlocks[0x5db04] = function(S)
        -- 0x0005db04 LUI
        S.R17 = 0x1000
        -- 0x0005db08 ADDI
        S.R17 = BitAnd((S.R17 + (-2048)), 0xFFFFFFFF)
        -- 0x0005db0c ADDI
        S.R13 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005db10 ADDI
        S.R16 = BitAnd((S.R0 + (120)), 0xFFFFFFFF)
        -- 0x0005db14 BEQ
        if S.R15 == S.R13 then S.pc = 0x5db38 else S.pc = 0x5db18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db04] = 5

EsoDoom.AotBlocks[0x5db14] = function(S)
        -- 0x0005db14 BEQ
        if S.R15 == S.R13 then S.pc = 0x5db38 else S.pc = 0x5db18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db14] = 1

EsoDoom.AotBlocks[0x5db18] = function(S)
        -- 0x0005db18 BNE
        if S.R15 ~= S.R16 then S.pc = 0x5db20 else S.pc = 0x5db1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db18] = 1

EsoDoom.AotBlocks[0x5db1c] = function(S)
        -- 0x0005db1c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x0005db20 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005db24 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005db28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5db14 else S.pc = 0x5db2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db1c] = 4

EsoDoom.AotBlocks[0x5db20] = function(S)
        -- 0x0005db20 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005db24 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005db28 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5db14 else S.pc = 0x5db2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db20] = 3

EsoDoom.AotBlocks[0x5db2c] = function(S)
        -- 0x0005db2c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0005db30 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0005db34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db2c] = 3

EsoDoom.AotBlocks[0x5db38] = function(S)
        -- 0x0005db38 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0xffffffe3)
        -- 0x0005db3c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0005db40 ORI
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, 0x10), 0xFFFFFFFF)
        -- 0x0005db44 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x0005db48 JAL
        S.pc = 0x5db20
        return
end
EsoDoom.AotBlockInsnCounts[0x5db38] = 5

EsoDoom.AotBlocks[0x5db4c] = function(S)
        -- 0x0005db4c ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db50 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005db54 ADDI
        S.R10 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0005db58 JAL
        S.pc = 0x5daf8
        return
end
EsoDoom.AotBlockInsnCounts[0x5db4c] = 4

EsoDoom.AotBlocks[0x5db5c] = function(S)
        -- 0x0005db5c ADDI
        S.R6 = BitAnd((S.R0 + (520)), 0xFFFFFFFF)
        -- 0x0005db60 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005db64 ADDI
        S.R10 = BitAnd((S.R0 + (264)), 0xFFFFFFFF)
        -- 0x0005db68 JAL
        S.pc = 0x5daf8
        return
end
EsoDoom.AotBlockInsnCounts[0x5db5c] = 4

EsoDoom.AotBlocks[0x5db6c] = function(S)
        -- 0x0005db6c LH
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
        -- 0x0005db70 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x0005db74 BEQ
        if S.R14 == S.R0 then S.pc = 0x5db90 else S.pc = 0x5db78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db6c] = 3

EsoDoom.AotBlocks[0x5db78] = function(S)
        -- 0x0005db78 ADDI
        S.R15 = BitAnd((S.R11 + (67)), 0xFFFFFFFF)
        -- 0x0005db7c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005db80 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0005db84 SW
        S.mem[(S.R11 + (16))] = S.R15
        -- 0x0005db88 SW
        S.mem[(S.R11 + (20))] = S.R14
        -- 0x0005db8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db78] = 6

EsoDoom.AotBlocks[0x5db90] = function(S)
        -- 0x0005db90 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005db94 LH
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
        -- 0x0005db98 ADDI
        S.R2 = BitAnd((S.R2 + (-128)), 0xFFFFFFFF)
        -- 0x0005db9c SW
        S.mem[(S.R2 + (120))] = S.R8
        -- 0x0005dba0 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005dba4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dba8 BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dc44 else S.pc = 0x5dbac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5db90] = 7

EsoDoom.AotBlocks[0x5dbac] = function(S)
        -- 0x0005dbac ADDI
        S.R12 = BitAnd((S.R2 + (24)), 0xFFFFFFFF)
        -- 0x0005dbb0 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dbb4 JAL
        S.R1 = 0x5dbb8
        S.pc = 0x54300
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbac] = 3

EsoDoom.AotBlocks[0x5dbb8] = function(S)
        -- 0x0005dbb8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dbbc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dc40 else S.pc = 0x5dbc0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbb8] = 2

EsoDoom.AotBlocks[0x5dbc0] = function(S)
        -- 0x0005dbc0 ADDI
        S.R11 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005dbc4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dbc8 SW
        S.mem[(S.R2 + (116))] = S.R9
        -- 0x0005dbcc SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dbd0 LW
        S.R9 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005dbd4 JAL
        S.R1 = 0x5dbd8
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbc0] = 6

EsoDoom.AotBlocks[0x5dbd8] = function(S)
        -- 0x0005dbd8 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dbdc LH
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
        -- 0x0005dbe0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dca4 else S.pc = 0x5dbe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbd8] = 3

EsoDoom.AotBlocks[0x5dbe4] = function(S)
        -- 0x0005dbe4 ADDI
        S.R13 = BitAnd((S.R0 + (1024)), 0xFFFFFFFF)
        -- 0x0005dbe8 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005dbec SW
        S.mem[(S.R14 + (20))] = S.R13
        -- 0x0005dbf0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 12), 0xFFFFFFFF)
        -- 0x0005dbf4 SH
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
        -- 0x0005dbf8 SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005dbfc SW
        S.mem[(S.R14 + (16))] = S.R10
        -- 0x0005dc00 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xf)
        -- 0x0005dc04 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0005dc08 BNE
        if S.R13 ~= S.R12 then S.pc = 0x5dcd4 else S.pc = 0x5dc0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dbe4] = 10

EsoDoom.AotBlocks[0x5dc0c] = function(S)
        -- 0x0005dc0c LH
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
        -- 0x0005dc10 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dc14 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dc18 JAL
        S.R1 = 0x5dc1c
        S.pc = 0x5e1bc
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc0c] = 4

EsoDoom.AotBlocks[0x5dc1c] = function(S)
        -- 0x0005dc1c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dc20 LH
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
        -- 0x0005dc24 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dcd4 else S.pc = 0x5dc28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc1c] = 3

EsoDoom.AotBlocks[0x5dc28] = function(S)
        -- 0x0005dc28 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x0005dc2c LUI
        S.R13 = 0x1000
        -- 0x0005dc30 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dc34 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0005dc38 ADDI
        S.R13 = BitAnd((S.R13 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dc3c JAL
        S.pc = 0x5dc8c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc28] = 6

EsoDoom.AotBlocks[0x5dc40] = function(S)
        -- 0x0005dc40 LH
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
        -- 0x0005dc44 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x0005dc48 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0005dc4c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0005dc50 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x3c0)
        -- 0x0005dc54 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x0005dc58 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dc5c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005dc60 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dc64 JAL
        S.R1 = 0x5dc68
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc40] = 10

EsoDoom.AotBlocks[0x5dc44] = function(S)
        -- 0x0005dc44 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x80)
        -- 0x0005dc48 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x0005dc4c SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0005dc50 ANDI
        S.R11 = EsoDoom.BitAnd(S.R15, 0x3c0)
        -- 0x0005dc54 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x0005dc58 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005dc5c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005dc60 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005dc64 JAL
        S.R1 = 0x5dc68
        S.pc = 0x4bc30
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc44] = 9

EsoDoom.AotBlocks[0x5dc68] = function(S)
        -- 0x0005dc68 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005dc6c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dc70 LH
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
        -- 0x0005dc74 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dca8 else S.pc = 0x5dc78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc68] = 4

EsoDoom.AotBlocks[0x5dc78] = function(S)
        -- 0x0005dc78 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x80), 0xFFFFFFFF)
        -- 0x0005dc7c SW
        S.mem[(S.R14 + (0))] = S.R10
        -- 0x0005dc80 SW
        S.mem[(S.R14 + (16))] = S.R10
        -- 0x0005dc84 SW
        S.mem[(S.R14 + (20))] = S.R11
        -- 0x0005dc88 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005dc8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0005dc90 SH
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
        -- 0x0005dc94 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dc98 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dc9c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dca0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc78] = 11

EsoDoom.AotBlocks[0x5dc8c] = function(S)
        -- 0x0005dc8c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0005dc90 SH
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
        -- 0x0005dc94 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dc98 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dc9c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dca0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc8c] = 6

EsoDoom.AotBlocks[0x5dc94] = function(S)
        -- 0x0005dc94 LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005dc98 LW
        S.R8 = S.mem[(S.R2 + (120))] or 0
        -- 0x0005dc9c ADDI
        S.R2 = BitAnd((S.R2 + (128)), 0xFFFFFFFF)
        -- 0x0005dca0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dc94] = 4

EsoDoom.AotBlocks[0x5dca4] = function(S)
        -- 0x0005dca4 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dca8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dcac BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dc94 else S.pc = 0x5dcb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dca4] = 3

EsoDoom.AotBlocks[0x5dca8] = function(S)
        -- 0x0005dca8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dcac BNE
        if S.R13 ~= S.R0 then S.pc = 0x5dc94 else S.pc = 0x5dcb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dca8] = 2

EsoDoom.AotBlocks[0x5dcb0] = function(S)
        -- 0x0005dcb0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffc)
        -- 0x0005dcb4 ADDI
        S.R13 = BitAnd((S.R14 + (67)), 0xFFFFFFFF)
        -- 0x0005dcb8 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x0005dcbc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005dcc0 SH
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
        -- 0x0005dcc4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005dcc8 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0005dccc SW
        S.mem[(S.R14 + (20))] = S.R12
        -- 0x0005dcd0 JAL
        S.pc = 0x5dc94
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcb0] = 9

EsoDoom.AotBlocks[0x5dcd4] = function(S)
        -- 0x0005dcd4 LUI
        S.R13 = 0x1000
        -- 0x0005dcd8 LW
        S.R9 = S.mem[(S.R2 + (116))] or 0
        -- 0x0005dcdc ADDI
        S.R13 = BitAnd((S.R13 + (-2048)), 0xFFFFFFFF)
        -- 0x0005dce0 JAL
        S.pc = 0x5dc8c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcd4] = 4

EsoDoom.AotBlocks[0x5dce4] = function(S)
        -- 0x0005dce4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005dce8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005dcec ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dcf0 BEQ
        if S.R10 == S.R0 then S.pc = 0x5dcfc else S.pc = 0x5dcf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dce4] = 4

EsoDoom.AotBlocks[0x5dcf4] = function(S)
        -- 0x0005dcf4 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005dcf8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5ddd0 else S.pc = 0x5dcfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcf4] = 2

EsoDoom.AotBlocks[0x5dcfc] = function(S)
        -- 0x0005dcfc LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005dd00 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005dd04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dd14 else S.pc = 0x5dd08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dcfc] = 3

EsoDoom.AotBlocks[0x5dd08] = function(S)
        -- 0x0005dd08 LHU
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
        -- 0x0005dd0c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dd10 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dd8c else S.pc = 0x5dd14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd08] = 3

EsoDoom.AotBlocks[0x5dd14] = function(S)
        -- 0x0005dd14 LW
        S.R15 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005dd18 ANDI
        S.R13 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005dd1c ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0005dd20 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x0005dd24 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5dd38 else S.pc = 0x5dd28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd14] = 5

EsoDoom.AotBlocks[0x5dd28] = function(S)
        -- 0x0005dd28 LW
        S.R10 = S.mem[(S.R12 + (24))] or 0
        -- 0x0005dd2c BLT
        do local a = S.R15; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dd74 else S.pc = 0x5dd30 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd28] = 2

EsoDoom.AotBlocks[0x5dd30] = function(S)
        -- 0x0005dd30 ADDI
        S.R15 = BitAnd((S.R13 + (-10)), 0xFFFFFFFF)
        -- 0x0005dd34 BEQ
        if S.R15 == S.R0 then S.pc = 0x5dd74 else S.pc = 0x5dd38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd30] = 2

EsoDoom.AotBlocks[0x5dd38] = function(S)
        -- 0x0005dd38 LW
        S.R15 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005dd3c ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x0005dd40 ADDI
        S.R14 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dd44 SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0005dd48 SB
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
        -- 0x0005dd4c LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005dd50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005dd54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dd64 else S.pc = 0x5dd58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd38] = 8

EsoDoom.AotBlocks[0x5dd4c] = function(S)
        -- 0x0005dd4c LW
        S.R15 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005dd50 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005dd54 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5dd64 else S.pc = 0x5dd58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd4c] = 3

EsoDoom.AotBlocks[0x5dd58] = function(S)
        -- 0x0005dd58 LHU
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
        -- 0x0005dd5c ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x200)
        -- 0x0005dd60 BEQ
        if S.R15 == S.R0 then S.pc = 0x5ddb0 else S.pc = 0x5dd64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd58] = 3

EsoDoom.AotBlocks[0x5dd64] = function(S)
        -- 0x0005dd64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005dd68 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005dd6c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005dd70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd64] = 4

EsoDoom.AotBlocks[0x5dd74] = function(S)
        -- 0x0005dd74 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005dd78 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005dd7c JAL
        S.R1 = 0x5dd80
        S.pc = 0x5df58
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd74] = 3

EsoDoom.AotBlocks[0x5dd80] = function(S)
        -- 0x0005dd80 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005dd84 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dd88 JAL
        S.pc = 0x5dd4c
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd80] = 3

EsoDoom.AotBlocks[0x5dd8c] = function(S)
        -- 0x0005dd8c LW
        S.R10 = S.mem[(S.R12 + (88))] or 0
        -- 0x0005dd90 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0005dd94 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0005dd98 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x0005dd9c JAL
        S.R1 = 0x5dda0
        S.pc = 0x546b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5dd8c] = 5

EsoDoom.AotBlocks[0x5dda0] = function(S)
        -- 0x0005dda0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005dda4 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dda8 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005ddac JAL
        S.pc = 0x5dd14
        return
end
EsoDoom.AotBlockInsnCounts[0x5dda0] = 4

EsoDoom.AotBlocks[0x5ddb0] = function(S)
        -- 0x0005ddb0 LW
        S.R10 = S.mem[(S.R12 + (88))] or 0
        -- 0x0005ddb4 SW
        S.mem[(S.R2 + (4))] = S.R11
        -- 0x0005ddb8 JAL
        S.R1 = 0x5ddbc
        S.pc = 0x546b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddb0] = 3

EsoDoom.AotBlocks[0x5ddbc] = function(S)
        -- 0x0005ddbc LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005ddc0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005ddc4 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ddc8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005ddcc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddbc] = 5

EsoDoom.AotBlocks[0x5ddd0] = function(S)
        -- 0x0005ddd0 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005ddd4 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0005ddd8 SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x0005dddc JAL
        S.R1 = 0x5dde0
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddd0] = 4

EsoDoom.AotBlocks[0x5dde0] = function(S)
        -- 0x0005dde0 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005dde4 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005dde8 LW
        S.R14 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005ddec JAL
        S.pc = 0x5dcfc
        return
end
EsoDoom.AotBlockInsnCounts[0x5dde0] = 4

EsoDoom.AotBlocks[0x5ddf0] = function(S)
        -- 0x0005ddf0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ddf4 ADDI
        S.R15 = BitAnd((S.R0 + (94)), 0xFFFFFFFF)
        -- 0x0005ddf8 BEQ
        if S.R12 == S.R15 then S.pc = 0x5de60 else S.pc = 0x5ddfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddf0] = 3

EsoDoom.AotBlocks[0x5ddfc] = function(S)
        -- 0x0005ddfc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005de00 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005de04 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005de08 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005de0c ADDI
        S.R13 = BitAnd((S.R10 + (256)), 0xFFFFFFFF)
        -- 0x0005de10 SB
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
        -- 0x0005de14 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005de18 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5de10 else S.pc = 0x5de1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ddfc] = 8

EsoDoom.AotBlocks[0x5de08] = function(S)
        -- 0x0005de08 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005de0c ADDI
        S.R13 = BitAnd((S.R10 + (256)), 0xFFFFFFFF)
        -- 0x0005de10 SB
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
        -- 0x0005de14 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005de18 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5de10 else S.pc = 0x5de1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de08] = 5

EsoDoom.AotBlocks[0x5de10] = function(S)
        -- 0x0005de10 SB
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
        -- 0x0005de14 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005de18 BNE
        if S.R15 ~= S.R13 then S.pc = 0x5de10 else S.pc = 0x5de1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de10] = 3

EsoDoom.AotBlocks[0x5de1c] = function(S)
        -- 0x0005de1c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R16, 0x1), 0xFFFFFFFF)
        -- 0x0005de20 ADDI
        S.R17 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005de24 ADDI
        S.R6 = BitAnd((S.R0 + (93)), 0xFFFFFFFF)
        -- 0x0005de28 BEQ
        if S.R12 == S.R0 then S.pc = 0x5de54 else S.pc = 0x5de2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de1c] = 4

EsoDoom.AotBlocks[0x5de2c] = function(S)
        -- 0x0005de2c ADD
        S.R15 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0005de30 SB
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
        -- 0x0005de34 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005de38 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005de3c BEQ
        if S.R15 == S.R17 then S.pc = 0x5de80 else S.pc = 0x5de40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de2c] = 5

EsoDoom.AotBlocks[0x5de34] = function(S)
        -- 0x0005de34 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005de38 ADDI
        S.R13 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005de3c BEQ
        if S.R15 == S.R17 then S.pc = 0x5de80 else S.pc = 0x5de40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de34] = 3

EsoDoom.AotBlocks[0x5de40] = function(S)
        -- 0x0005de40 BEQ
        if S.R15 == S.R6 then S.pc = 0x5de74 else S.pc = 0x5de44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de40] = 1

EsoDoom.AotBlocks[0x5de44] = function(S)
        -- 0x0005de44 BEQ
        if S.R15 == S.R0 then S.pc = 0x5de58 else S.pc = 0x5de48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de44] = 1

EsoDoom.AotBlocks[0x5de48] = function(S)
        -- 0x0005de48 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005de4c ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005de50 JAL
        S.pc = 0x5de2c
        return
end
EsoDoom.AotBlockInsnCounts[0x5de48] = 3

EsoDoom.AotBlocks[0x5de54] = function(S)
        -- 0x0005de54 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005de58 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de54] = 3

EsoDoom.AotBlocks[0x5de58] = function(S)
        -- 0x0005de58 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de5c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de58] = 2

EsoDoom.AotBlocks[0x5de60] = function(S)
        -- 0x0005de60 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005de64 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005de68 ADDI
        S.R16 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005de6c ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0005de70 JAL
        S.pc = 0x5de08
        return
end
EsoDoom.AotBlockInsnCounts[0x5de60] = 5

EsoDoom.AotBlocks[0x5de74] = function(S)
        -- 0x0005de74 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005de78 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005de7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de74] = 3

EsoDoom.AotBlocks[0x5de80] = function(S)
        -- 0x0005de80 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005de84 ADDI
        S.R15 = BitAnd((S.R16 + (-93)), 0xFFFFFFFF)
        -- 0x0005de88 BEQ
        if S.R15 == S.R0 then S.pc = 0x5ded0 else S.pc = 0x5de8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de80] = 3

EsoDoom.AotBlocks[0x5de8c] = function(S)
        -- 0x0005de8c BLT
        do local a = S.R16; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5ded0 else S.pc = 0x5de90 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de8c] = 1

EsoDoom.AotBlocks[0x5de90] = function(S)
        -- 0x0005de90 ADDI
        S.R11 = BitAnd((S.R11 + (2)), 0xFFFFFFFF)
        -- 0x0005de94 ADDI
        S.R15 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005de98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005de9c ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0005dea0 SB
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
        -- 0x0005dea4 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5de98 else S.pc = 0x5dea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de90] = 6

EsoDoom.AotBlocks[0x5de98] = function(S)
        -- 0x0005de98 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005de9c ADD
        S.R13 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0005dea0 SB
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
        -- 0x0005dea4 BLT
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5de98 else S.pc = 0x5dea8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5de98] = 4

EsoDoom.AotBlocks[0x5dea8] = function(S)
        -- 0x0005dea8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005deac BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5debc else S.pc = 0x5deb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dea8] = 2

EsoDoom.AotBlocks[0x5deb0] = function(S)
        -- 0x0005deb0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005deb4 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005deb8 JAL
        S.pc = 0x5de34
        return
end
EsoDoom.AotBlockInsnCounts[0x5deb0] = 3

EsoDoom.AotBlocks[0x5debc] = function(S)
        -- 0x0005debc SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x0005dec0 ADDI
        S.R15 = BitAnd((S.R16 + (-1)), 0xFFFFFFFF)
        -- 0x0005dec4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0005dec8 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0005decc JAL
        S.pc = 0x5de34
        return
end
EsoDoom.AotBlockInsnCounts[0x5debc] = 5

EsoDoom.AotBlocks[0x5ded0] = function(S)
        -- 0x0005ded0 ADDI
        S.R12 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005ded4 ADDI
        S.R11 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005ded8 JAL
        S.pc = 0x5de2c
        return
end
EsoDoom.AotBlockInsnCounts[0x5ded0] = 3

EsoDoom.AotBlocks[0x5dedc] = function(S)
        -- 0x0005dedc ADDI
        S.R2 = BitAnd((S.R2 + (-160)), 0xFFFFFFFF)
        -- 0x0005dee0 ADDI
        S.R30 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005dee4 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005dee8 ADDI
        S.R29 = BitAnd((S.R2 + (136)), 0xFFFFFFFF)
        -- 0x0005deec LUI
        S.R6 = 0x80000000
        -- 0x0005def0 LUI
        S.R28 = 0xffff0000
        -- 0x0005def4 SW
        S.mem[(S.R2 + (136))] = S.R12
        -- 0x0005def8 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x0005defc ADDI
        S.R6 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0005df00 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df04 ADDI
        S.R28 = BitAnd((S.R28 + (520)), 0xFFFFFFFF)
        -- 0x0005df08 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0005df0c ADDI
        S.R13 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005df10 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005df14 SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x0005df18 SW
        S.mem[(S.R2 + (8))] = S.R30
        -- 0x0005df1c SW
        S.mem[(S.R2 + (24))] = S.R30
        -- 0x0005df20 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x0005df24 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x0005df28 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x0005df2c SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x0005df30 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0005df34 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0005df38 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0005df3c SW
        S.mem[(S.R2 + (4))] = S.R29
        -- 0x0005df40 JAL
        S.R1 = 0x5df44
        S.pc = 0x588e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5dedc] = 26

EsoDoom.AotBlocks[0x5deec] = function(S)
        -- 0x0005deec LUI
        S.R6 = 0x80000000
        -- 0x0005def0 LUI
        S.R28 = 0xffff0000
        -- 0x0005def4 SW
        S.mem[(S.R2 + (136))] = S.R12
        -- 0x0005def8 SW
        S.mem[(S.R2 + (140))] = S.R13
        -- 0x0005defc ADDI
        S.R6 = BitAnd((S.R6 + (-1)), 0xFFFFFFFF)
        -- 0x0005df00 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df04 ADDI
        S.R28 = BitAnd((S.R28 + (520)), 0xFFFFFFFF)
        -- 0x0005df08 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0005df0c ADDI
        S.R13 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0005df10 SW
        S.mem[(S.R2 + (124))] = S.R1
        -- 0x0005df14 SW
        S.mem[(S.R2 + (148))] = S.R15
        -- 0x0005df18 SW
        S.mem[(S.R2 + (8))] = S.R30
        -- 0x0005df1c SW
        S.mem[(S.R2 + (24))] = S.R30
        -- 0x0005df20 SW
        S.mem[(S.R2 + (144))] = S.R14
        -- 0x0005df24 SW
        S.mem[(S.R2 + (152))] = S.R16
        -- 0x0005df28 SW
        S.mem[(S.R2 + (156))] = S.R17
        -- 0x0005df2c SW
        S.mem[(S.R2 + (108))] = S.R0
        -- 0x0005df30 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0005df34 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0005df38 SW
        S.mem[(S.R2 + (20))] = S.R28
        -- 0x0005df3c SW
        S.mem[(S.R2 + (4))] = S.R29
        -- 0x0005df40 JAL
        S.R1 = 0x5df44
        S.pc = 0x588e8
        return
end
EsoDoom.AotBlockInsnCounts[0x5deec] = 22

EsoDoom.AotBlocks[0x5df44] = function(S)
        -- 0x0005df44 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005df48 SB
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
        -- 0x0005df4c LW
        S.R1 = S.mem[(S.R2 + (124))] or 0
        -- 0x0005df50 ADDI
        S.R2 = BitAnd((S.R2 + (160)), 0xFFFFFFFF)
        -- 0x0005df54 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df44] = 5

EsoDoom.AotBlocks[0x5df58] = function(S)
        -- 0x0005df58 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005df5c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005df60 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0005df64 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005df68 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005df6c ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005df70 BEQ
        if S.R10 == S.R0 then S.pc = 0x5df7c else S.pc = 0x5df74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df58] = 7

EsoDoom.AotBlocks[0x5df74] = function(S)
        -- 0x0005df74 LW
        S.R15 = S.mem[(S.R10 + (52))] or 0
        -- 0x0005df78 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e09c else S.pc = 0x5df7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df74] = 2

EsoDoom.AotBlocks[0x5df7c] = function(S)
        -- 0x0005df7c LW
        S.R14 = S.mem[(S.R12 + (24))] or 0
        -- 0x0005df80 LH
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
        -- 0x0005df84 SW
        S.mem[(S.R12 + (8))] = S.R14
        -- 0x0005df88 ANDI
        S.R14 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0005df8c BEQ
        if S.R14 == S.R0 then S.pc = 0x5e018 else S.pc = 0x5df90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df7c] = 5

EsoDoom.AotBlocks[0x5df90] = function(S)
        -- 0x0005df90 LW
        S.R14 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005df94 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e018 else S.pc = 0x5df98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df90] = 2

EsoDoom.AotBlocks[0x5df98] = function(S)
        -- 0x0005df98 SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005df9c LW
        S.R14 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005dfa0 LUI
        S.R11 = 0x2000
        -- 0x0005dfa4 BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e044 else S.pc = 0x5dfa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5df98] = 4

EsoDoom.AotBlocks[0x5dfa8] = function(S)
        -- 0x0005dfa8 SLLI
        S.R15 = BitAnd((S.R14 * 262144), 0xFFFFFFFF)
        -- 0x0005dfac BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5e070 else S.pc = 0x5dfb0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfa8] = 2

EsoDoom.AotBlocks[0x5dfb0] = function(S)
        -- 0x0005dfb0 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005dfb4 LW
        S.R15 = S.mem[(S.R12 + (16))] or 0
        -- 0x0005dfb8 LW
        S.R13 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005dfbc SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x0005dfc0 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e078 else S.pc = 0x5dfc4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfb0] = 5

EsoDoom.AotBlocks[0x5dfc4] = function(S)
        -- 0x0005dfc4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005dfc8 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005dfcc ADDI
        S.R11 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005dfd0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005dfd4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005dfd8 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x0005dfdc SB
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
        -- 0x0005dfe0 LW
        S.R14 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005dfe4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0005dfe8 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e060 else S.pc = 0x5dfec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfc4] = 10

EsoDoom.AotBlocks[0x5dfc8] = function(S)
        -- 0x0005dfc8 LW
        S.R13 = S.mem[(S.R12 + (8))] or 0
        -- 0x0005dfcc ADDI
        S.R11 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005dfd0 SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0005dfd4 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005dfd8 SW
        S.mem[(S.R12 + (8))] = S.R13
        -- 0x0005dfdc SB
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
        -- 0x0005dfe0 LW
        S.R14 = S.mem[(S.R12 + (20))] or 0
        -- 0x0005dfe4 ANDI
        S.R8 = EsoDoom.BitAnd(S.R8, 0xff)
        -- 0x0005dfe8 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e060 else S.pc = 0x5dfec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfc8] = 9

EsoDoom.AotBlocks[0x5dfec] = function(S)
        -- 0x0005dfec ADDI
        S.R15 = BitAnd((S.R8 + (-10)), 0xFFFFFFFF)
        -- 0x0005dff0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e000 else S.pc = 0x5dff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dfec] = 2

EsoDoom.AotBlocks[0x5dff4] = function(S)
        -- 0x0005dff4 LHU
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
        -- 0x0005dff8 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x0005dffc BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e060 else S.pc = 0x5e000 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5dff4] = 3

EsoDoom.AotBlocks[0x5e000] = function(S)
        -- 0x0005e000 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e004 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e008 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005e00c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e010 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0005e014 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e000] = 6

EsoDoom.AotBlocks[0x5e018] = function(S)
        -- 0x0005e018 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e01c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e020 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e024 JAL
        S.R1 = 0x5e028
        S.pc = 0x53654
        return
end
EsoDoom.AotBlockInsnCounts[0x5e018] = 4

EsoDoom.AotBlocks[0x5e028] = function(S)
        -- 0x0005e028 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5e070 else S.pc = 0x5e02c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e028] = 1

EsoDoom.AotBlocks[0x5e02c] = function(S)
        -- 0x0005e02c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e030 LUI
        S.R11 = 0x2000
        -- 0x0005e034 LH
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
        -- 0x0005e038 LW
        S.R14 = S.mem[(S.R12 + (100))] or 0
        -- 0x0005e03c SLLI
        S.R13 = BitAnd((S.R15 * 262144), 0xFFFFFFFF)
        -- 0x0005e040 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x5dfa8 else S.pc = 0x5e044 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e02c] = 6

EsoDoom.AotBlocks[0x5e044] = function(S)
        -- 0x0005e044 LUI
        S.R13 = 0xffffe000
        -- 0x0005e048 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0005e04c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0005e050 AND
        S.R14 = EsoDoom.BitAnd(S.R14, S.R13)
        -- 0x0005e054 SH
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
        -- 0x0005e058 SW
        S.mem[(S.R12 + (100))] = S.R14
        -- 0x0005e05c JAL
        S.pc = 0x5dfa8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e044] = 7

EsoDoom.AotBlocks[0x5e060] = function(S)
        -- 0x0005e060 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e064 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e068 JAL
        S.R1 = 0x5e06c
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e060] = 3

EsoDoom.AotBlocks[0x5e06c] = function(S)
        -- 0x0005e06c BEQ
        if S.R10 == S.R0 then S.pc = 0x5e000 else S.pc = 0x5e070 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e06c] = 1

EsoDoom.AotBlocks[0x5e070] = function(S)
        -- 0x0005e070 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e074 JAL
        S.pc = 0x5e000
        return
end
EsoDoom.AotBlockInsnCounts[0x5e070] = 2

EsoDoom.AotBlocks[0x5e078] = function(S)
        -- 0x0005e078 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e07c ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0005e080 SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e084 JAL
        S.R1 = 0x5e088
        S.pc = 0x51cc0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e078] = 4

EsoDoom.AotBlocks[0x5e088] = function(S)
        -- 0x0005e088 BNE
        if S.R10 ~= S.R0 then S.pc = 0x5e070 else S.pc = 0x5e08c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e088] = 1

EsoDoom.AotBlocks[0x5e08c] = function(S)
        -- 0x0005e08c LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e090 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e094 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0005e098 JAL
        S.pc = 0x5dfc8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e08c] = 4

EsoDoom.AotBlocks[0x5e09c] = function(S)
        -- 0x0005e09c SW
        S.mem[(S.R2 + (12))] = S.R12
        -- 0x0005e0a0 JAL
        S.R1 = 0x5e0a4
        S.pc = 0x521d0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e09c] = 2

EsoDoom.AotBlocks[0x5e0a4] = function(S)
        -- 0x0005e0a4 LW
        S.R12 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e0a8 JAL
        S.pc = 0x5df7c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0a4] = 2

EsoDoom.AotBlocks[0x5e0ac] = function(S)
        -- 0x0005e0ac OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0005e0b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x3)
        -- 0x0005e0b4 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e0b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e128 else S.pc = 0x5e0bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0ac] = 4

EsoDoom.AotBlocks[0x5e0bc] = function(S)
        -- 0x0005e0bc SLTIU
        S.R15 = (S.R12 < 0x4) and 1 or 0
        -- 0x0005e0c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e128 else S.pc = 0x5e0c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0bc] = 2

EsoDoom.AotBlocks[0x5e0c4] = function(S)
        -- 0x0005e0c4 LUI
        S.R17 = 0xfeff0000
        -- 0x0005e0c8 LUI
        S.R16 = 0x80808000
        -- 0x0005e0cc ADDI
        S.R17 = BitAnd((S.R17 + (-257)), 0xFFFFFFFF)
        -- 0x0005e0d0 ADDI
        S.R16 = BitAnd((S.R16 + (128)), 0xFFFFFFFF)
        -- 0x0005e0d4 ADDI
        S.R6 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0005e0d8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005e0dc ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005e0e0 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005e0e4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0005e0e8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x0005e0ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e128 else S.pc = 0x5e0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0c4] = 11

EsoDoom.AotBlocks[0x5e0d8] = function(S)
        -- 0x0005e0d8 LW
        S.R13 = S.mem[(S.R11 + (0))] or 0
        -- 0x0005e0dc ADD
        S.R15 = BitAnd((S.R13 + S.R17), 0xFFFFFFFF)
        -- 0x0005e0e0 XORI
        S.R10 = BitAnd(EsoDoom.BitXor(S.R13, 0xffffffff), 0xFFFFFFFF)
        -- 0x0005e0e4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R10)
        -- 0x0005e0e8 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R16)
        -- 0x0005e0ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e128 else S.pc = 0x5e0f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0d8] = 6

EsoDoom.AotBlocks[0x5e0f0] = function(S)
        -- 0x0005e0f0 ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0005e0f4 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0005e0f8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0005e0fc ADDI
        S.R11 = BitAnd((S.R11 + (4)), 0xFFFFFFFF)
        -- 0x0005e100 BLTU
        if S.R6 < S.R12 then S.pc = 0x5e0d8 else S.pc = 0x5e104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e0f0] = 5

EsoDoom.AotBlocks[0x5e104] = function(S)
        -- 0x0005e104 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e108 ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e10c BEQ
        if S.R12 == S.R0 then S.pc = 0x5e134 else S.pc = 0x5e110 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e104] = 3

EsoDoom.AotBlocks[0x5e110] = function(S)
        -- 0x0005e110 LBU
        do local a = S.R11 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e114 ADDI
        S.R13 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0005e118 SB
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
        -- 0x0005e11c BEQ
        if S.R15 == S.R0 then S.pc = 0x5e13c else S.pc = 0x5e120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e110] = 4

EsoDoom.AotBlocks[0x5e120] = function(S)
        -- 0x0005e120 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e124 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e128 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e12c ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e130 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5e110 else S.pc = 0x5e134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e120] = 5

EsoDoom.AotBlocks[0x5e128] = function(S)
        -- 0x0005e128 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0005e12c ADDI
        S.R10 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e130 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5e110 else S.pc = 0x5e134 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e128] = 3

EsoDoom.AotBlocks[0x5e134] = function(S)
        -- 0x0005e134 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e138 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e134] = 2

EsoDoom.AotBlocks[0x5e138] = function(S)
        -- 0x0005e138 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e138] = 1

EsoDoom.AotBlocks[0x5e13c] = function(S)
        -- 0x0005e13c ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0005e140 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e144 BEQ
        if S.R13 == S.R0 then S.pc = 0x5e158 else S.pc = 0x5e148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e13c] = 3

EsoDoom.AotBlocks[0x5e148] = function(S)
        -- 0x0005e148 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0005e14c SB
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
        -- 0x0005e150 BNE
        if S.R15 ~= S.R12 then S.pc = 0x5e148 else S.pc = 0x5e154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e148] = 3

EsoDoom.AotBlocks[0x5e154] = function(S)
        -- 0x0005e154 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x0005e158 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e138 else S.pc = 0x5e15c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e154] = 2

EsoDoom.AotBlocks[0x5e158] = function(S)
        -- 0x0005e158 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e138 else S.pc = 0x5e15c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e158] = 1

EsoDoom.AotBlocks[0x5e15c] = function(S)
        -- 0x0005e15c ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e160 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e15c] = 2

EsoDoom.AotBlocks[0x5e164] = function(S)
        -- 0x0005e164 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e168 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e16c SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e170 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e174 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e178 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e17c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e180 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e184 JAL
        S.R1 = 0x5e188
        S.pc = 0x635a4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e164] = 9

EsoDoom.AotBlocks[0x5e188] = function(S)
        -- 0x0005e188 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e18c BEQ
        if S.R10 == S.R15 then S.pc = 0x5e1a0 else S.pc = 0x5e190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e188] = 2

EsoDoom.AotBlocks[0x5e190] = function(S)
        -- 0x0005e190 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e194 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e198 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e19c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e190] = 4

EsoDoom.AotBlocks[0x5e1a0] = function(S)
        -- 0x0005e1a0 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e1a4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e190 else S.pc = 0x5e1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1a0] = 2

EsoDoom.AotBlocks[0x5e1a8] = function(S)
        -- 0x0005e1a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e1ac SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e1b0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e1b4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e1b8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1a8] = 5

EsoDoom.AotBlocks[0x5e1bc] = function(S)
        -- 0x0005e1bc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e1c0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e1c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e1c8 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e1cc SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e1d0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e1d4 JAL
        S.R1 = 0x5e1d8
        S.pc = 0x6361c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1bc] = 7

EsoDoom.AotBlocks[0x5e1d8] = function(S)
        -- 0x0005e1d8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e1dc BEQ
        if S.R10 == S.R15 then S.pc = 0x5e1f0 else S.pc = 0x5e1e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1d8] = 2

EsoDoom.AotBlocks[0x5e1e0] = function(S)
        -- 0x0005e1e0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e1e4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e1e8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e1ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1e0] = 4

EsoDoom.AotBlocks[0x5e1f0] = function(S)
        -- 0x0005e1f0 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e1f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e1e0 else S.pc = 0x5e1f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1f0] = 2

EsoDoom.AotBlocks[0x5e1f8] = function(S)
        -- 0x0005e1f8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e1fc SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e200 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e204 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e208 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e1f8] = 5

EsoDoom.AotBlocks[0x5e20c] = function(S)
        -- 0x0005e20c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e210 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e214 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x0005e218 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e21c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e220 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e224 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e228 SW
        S.mem[(S.R3 + (792))] = S.R0
        -- 0x0005e22c JAL
        S.R1 = 0x5e230
        S.pc = 0x63680
        return
end
EsoDoom.AotBlockInsnCounts[0x5e20c] = 9

EsoDoom.AotBlocks[0x5e230] = function(S)
        -- 0x0005e230 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e234 BEQ
        if S.R10 == S.R15 then S.pc = 0x5e248 else S.pc = 0x5e238 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e230] = 2

EsoDoom.AotBlocks[0x5e238] = function(S)
        -- 0x0005e238 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e23c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e240 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e244 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e238] = 4

EsoDoom.AotBlocks[0x5e248] = function(S)
        -- 0x0005e248 LW
        S.R15 = S.mem[(S.R3 + (792))] or 0
        -- 0x0005e24c BEQ
        if S.R15 == S.R0 then S.pc = 0x5e238 else S.pc = 0x5e250 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e248] = 2

EsoDoom.AotBlocks[0x5e250] = function(S)
        -- 0x0005e250 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e254 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0005e258 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005e25c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0005e260 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e250] = 5

EsoDoom.AotBlocks[0x5e264] = function(S)
        -- 0x0005e264 LW
        S.R15 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0005e268 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0005e26c ADDI
        S.R16 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e270 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0005e274 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e278 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e27c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x0005e280 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e284 AUIPC
        S.R15 = 0x6a284
        -- 0x0005e288 ADDI
        S.R15 = BitAnd((S.R15 + (1964)), 0xFFFFFFFF)
        -- 0x0005e28c BEQ
        if S.R16 == S.R0 then S.pc = 0x5e2a4 else S.pc = 0x5e290 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e264] = 11

EsoDoom.AotBlocks[0x5e290] = function(S)
        -- 0x0005e290 ADDI
        S.R13 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0005e294 AUIPC
        S.R11 = 0x6a294
        -- 0x0005e298 ADDI
        S.R11 = BitAnd((S.R11 + (1964)), 0xFFFFFFFF)
        -- 0x0005e29c JAL
        S.R1 = 0x5e2a0
        S.pc = 0x5f228
        return
end
EsoDoom.AotBlockInsnCounts[0x5e290] = 4

EsoDoom.AotBlocks[0x5e2a0] = function(S)
        -- 0x0005e2a0 JAL
        S.R1 = 0x5e2a4
        S.pc = 0x61130
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2a0] = 1

EsoDoom.AotBlocks[0x5e2a4] = function(S)
        -- 0x0005e2a4 AUIPC
        S.R15 = 0x652a4
        -- 0x0005e2a8 ADDI
        S.R15 = BitAnd((S.R15 + (1960)), 0xFFFFFFFF)
        -- 0x0005e2ac ADDI
        S.R16 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005e2b0 JAL
        S.pc = 0x5e290
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2a4] = 4

EsoDoom.AotBlocks[0x5e2b4] = function(S)
        -- 0x0005e2b4 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005e2b8 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005e2bc SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005e2c0 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0005e2c4 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0005e2c8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005e2cc ADDI
        S.R22 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e2d0 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0005e2d4 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0005e2d8 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0005e2dc SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0005e2e0 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0005e2e4 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005e2e8 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0005e2ec SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005e2f0 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e2f4 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e2f8 ADDI
        S.R20 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e2fc ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e300 AUIPC
        S.R13 = 0x47c300
        -- 0x0005e304 ADDI
        S.R13 = BitAnd((S.R13 + (641)), 0xFFFFFFFF)
        -- 0x0005e308 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e30c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e310 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e314 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e318 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e31c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e320 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e308 else S.pc = 0x5e324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e2b4] = 28

EsoDoom.AotBlocks[0x5e308] = function(S)
        -- 0x0005e308 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005e30c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e310 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e314 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e318 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e31c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e320 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e308 else S.pc = 0x5e324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e308] = 7

EsoDoom.AotBlocks[0x5e324] = function(S)
        -- 0x0005e324 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005e328 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e4a0 else S.pc = 0x5e32c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e324] = 2

EsoDoom.AotBlocks[0x5e32c] = function(S)
        -- 0x0005e32c ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005e330 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e334 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e460 else S.pc = 0x5e338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e32c] = 3

EsoDoom.AotBlocks[0x5e338] = function(S)
        -- 0x0005e338 ANDI
        S.R14 = EsoDoom.BitAnd(S.R22, 0xffffffef)
        -- 0x0005e33c BEQ
        if S.R14 == S.R0 then S.pc = 0x5e434 else S.pc = 0x5e340 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e338] = 2

EsoDoom.AotBlocks[0x5e340] = function(S)
        -- 0x0005e340 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e344 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e348 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e34c JAL
        S.R1 = 0x5e350
        S.pc = 0x63398
        return
end
EsoDoom.AotBlockInsnCounts[0x5e340] = 4

EsoDoom.AotBlocks[0x5e350] = function(S)
        -- 0x0005e350 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e354 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e358 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e35c JAL
        S.R1 = 0x5e360
        S.pc = 0x633e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e350] = 4

EsoDoom.AotBlocks[0x5e360] = function(S)
        -- 0x0005e360 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e364 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e368 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e36c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e370 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e374 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e378 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e37c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e380 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e39c else S.pc = 0x5e384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e360] = 9

EsoDoom.AotBlocks[0x5e36c] = function(S)
        -- 0x0005e36c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e370 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e374 ADDI
        S.R24 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e378 ADDI
        S.R25 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e37c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e380 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e39c else S.pc = 0x5e384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e36c] = 6

EsoDoom.AotBlocks[0x5e37c] = function(S)
        -- 0x0005e37c ADDI
        S.R9 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e380 BGEU
        if S.R24 >= S.R9 then S.pc = 0x5e39c else S.pc = 0x5e384 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e37c] = 2

EsoDoom.AotBlocks[0x5e384] = function(S)
        -- 0x0005e384 ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005e388 ADDI
        S.R9 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005e38c BGEU
        if S.R25 >= S.R13 then S.pc = 0x5e39c else S.pc = 0x5e390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e384] = 3

EsoDoom.AotBlocks[0x5e390] = function(S)
        -- 0x0005e390 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005e394 BLTU
        if S.R25 < S.R13 then S.pc = 0x5e3e0 else S.pc = 0x5e398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e390] = 2

EsoDoom.AotBlocks[0x5e398] = function(S)
        -- 0x0005e398 ADDI
        S.R9 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005e39c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e3e0 else S.pc = 0x5e3a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e398] = 2

EsoDoom.AotBlocks[0x5e39c] = function(S)
        -- 0x0005e39c BGE
        do local a = S.R9; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e3e0 else S.pc = 0x5e3a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e39c] = 1

EsoDoom.AotBlocks[0x5e3a0] = function(S)
        -- 0x0005e3a0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e3a4 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e3c4 else S.pc = 0x5e3a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3a0] = 2

EsoDoom.AotBlocks[0x5e3a8] = function(S)
        -- 0x0005e3a8 BLTU
        if S.R23 < S.R10 then S.pc = 0x5e3c4 else S.pc = 0x5e3ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3a8] = 1

EsoDoom.AotBlocks[0x5e3ac] = function(S)
        -- 0x0005e3ac BNE
        if S.R10 ~= S.R23 then S.pc = 0x5e3cc else S.pc = 0x5e3b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3ac] = 1

EsoDoom.AotBlocks[0x5e3b0] = function(S)
        -- 0x0005e3b0 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e3b4 BGE
        do local a = S.R18; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e3cc else S.pc = 0x5e3b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3b0] = 2

EsoDoom.AotBlocks[0x5e3b8] = function(S)
        -- 0x0005e3b8 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x0005e3bc LBU
        do local a = S.R8 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e3c0 JAL
        S.pc = 0x5e37c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3b8] = 3

EsoDoom.AotBlocks[0x5e3c4] = function(S)
        -- 0x0005e3c4 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e3c8 JAL
        S.pc = 0x5e3b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3c4] = 2

EsoDoom.AotBlocks[0x5e3cc] = function(S)
        -- 0x0005e3cc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005e3d0 JAL
        S.R1 = 0x5e3d4
        S.pc = 0x632dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3cc] = 2

EsoDoom.AotBlocks[0x5e3d4] = function(S)
        -- 0x0005e3d4 ADD
        S.R10 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x0005e3d8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e3dc JAL
        S.pc = 0x5e3b8
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3d4] = 3

EsoDoom.AotBlocks[0x5e3e0] = function(S)
        -- 0x0005e3e0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e3e4 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e46c else S.pc = 0x5e3e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3e0] = 2

EsoDoom.AotBlocks[0x5e3e8] = function(S)
        -- 0x0005e3e8 BNE
        if S.R26 ~= S.R0 then S.pc = 0x5e458 else S.pc = 0x5e3ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3e8] = 1

EsoDoom.AotBlocks[0x5e3ec] = function(S)
        -- 0x0005e3ec BEQ
        if S.R20 == S.R0 then S.pc = 0x5e3f8 else S.pc = 0x5e3f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3ec] = 1

EsoDoom.AotBlocks[0x5e3f0] = function(S)
        -- 0x0005e3f0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e47c else S.pc = 0x5e3f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3f0] = 1

EsoDoom.AotBlocks[0x5e3f4] = function(S)
        -- 0x0005e3f4 SW
        S.mem[(S.R20 + (0))] = S.R19
        -- 0x0005e3f8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e3fc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e400 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e404 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e408 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e40c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e410 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e414 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e418 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e41c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005e420 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005e424 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005e428 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e42c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005e430 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3f4] = 16

EsoDoom.AotBlocks[0x5e3f8] = function(S)
        -- 0x0005e3f8 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e3fc LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e400 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e404 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e408 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e40c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e410 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e414 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e418 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e41c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005e420 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005e424 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005e428 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e42c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005e430 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e3f8] = 15

EsoDoom.AotBlocks[0x5e434] = function(S)
        -- 0x0005e434 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e438 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e4b0 else S.pc = 0x5e43c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e434] = 2

EsoDoom.AotBlocks[0x5e43c] = function(S)
        -- 0x0005e43c BNE
        if S.R22 ~= S.R0 then S.pc = 0x5e488 else S.pc = 0x5e440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e43c] = 1

EsoDoom.AotBlocks[0x5e440] = function(S)
        -- 0x0005e440 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e444 LUI
        S.R23 = 0x1999a000
        -- 0x0005e448 ADDI
        S.R23 = BitAnd((S.R23 + (-1639)), 0xFFFFFFFF)
        -- 0x0005e44c ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e450 ADDI
        S.R18 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005e454 JAL
        S.pc = 0x5e36c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e440] = 6

EsoDoom.AotBlocks[0x5e458] = function(S)
        -- 0x0005e458 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005e45c JAL
        S.pc = 0x5e3ec
        return
end
EsoDoom.AotBlockInsnCounts[0x5e458] = 2

EsoDoom.AotBlocks[0x5e460] = function(S)
        -- 0x0005e460 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e464 ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e468 JAL
        S.pc = 0x5e338
        return
end
EsoDoom.AotBlockInsnCounts[0x5e460] = 3

EsoDoom.AotBlocks[0x5e46c] = function(S)
        -- 0x0005e46c ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005e470 SW
        S.mem[(S.R27 + (0))] = S.R15
        -- 0x0005e474 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005e478 BEQ
        if S.R20 == S.R0 then S.pc = 0x5e3f8 else S.pc = 0x5e47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e46c] = 4

EsoDoom.AotBlocks[0x5e47c] = function(S)
        -- 0x0005e47c ADDI
        S.R19 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0005e480 JAL
        S.pc = 0x5e3f4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e47c] = 2

EsoDoom.AotBlocks[0x5e484] = function(S)
        -- 0x0005e484 BEQ
        if S.R22 == S.R0 then S.pc = 0x5e4e0 else S.pc = 0x5e488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e484] = 1

EsoDoom.AotBlocks[0x5e488] = function(S)
        -- 0x0005e488 LUI
        S.R23 = 0x10000000
        -- 0x0005e48c ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e490 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e494 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e498 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e49c JAL
        S.pc = 0x5e36c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e488] = 6

EsoDoom.AotBlocks[0x5e4a0] = function(S)
        -- 0x0005e4a0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e4a4 ADDI
        S.R26 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e4a8 ADDI
        S.R8 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e4ac JAL
        S.pc = 0x5e338
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4a0] = 4

EsoDoom.AotBlocks[0x5e4b0] = function(S)
        -- 0x0005e4b0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e4b4 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e4b8 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e4bc BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e484 else S.pc = 0x5e4c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4b0] = 4

EsoDoom.AotBlocks[0x5e4c0] = function(S)
        -- 0x0005e4c0 LUI
        S.R23 = 0x10000000
        -- 0x0005e4c4 ADDI
        S.R22 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e4c8 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e4cc ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e4d0 ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e4d4 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e4d8 ADDI
        S.R8 = BitAnd((S.R8 + (2)), 0xFFFFFFFF)
        -- 0x0005e4dc JAL
        S.pc = 0x5e36c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4c0] = 8

EsoDoom.AotBlocks[0x5e4e0] = function(S)
        -- 0x0005e4e0 LUI
        S.R23 = 0x20000000
        -- 0x0005e4e4 ADDI
        S.R22 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e4e8 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e4ec ADDI
        S.R21 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e4f0 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e4f4 JAL
        S.pc = 0x5e36c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4e0] = 6

EsoDoom.AotBlocks[0x5e4f8] = function(S)
        -- 0x0005e4f8 JAL
        S.pc = 0x5e2b4
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4f8] = 1

EsoDoom.AotBlocks[0x5e4fc] = function(S)
        -- 0x0005e4fc ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0005e500 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0005e504 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0005e508 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0005e50c SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0005e510 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0005e514 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e518 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0005e51c SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0005e520 SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0005e524 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0005e528 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0005e52c SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0005e530 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005e534 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0005e538 ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e53c SW
        S.mem[(S.R2 + (24))] = S.R10
        -- 0x0005e540 ADDI
        S.R21 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e544 ADDI
        S.R22 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e548 AUIPC
        S.R13 = 0x47c548
        -- 0x0005e54c ADDI
        S.R13 = BitAnd((S.R13 + (57)), 0xFFFFFFFF)
        -- 0x0005e550 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e554 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e558 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e55c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e560 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e564 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e568 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e550 else S.pc = 0x5e56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e4fc] = 28

EsoDoom.AotBlocks[0x5e550] = function(S)
        -- 0x0005e550 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0005e554 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e558 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e55c ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005e560 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e564 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005e568 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e550 else S.pc = 0x5e56c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e550] = 7

EsoDoom.AotBlocks[0x5e56c] = function(S)
        -- 0x0005e56c ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005e570 ANDI
        S.R9 = EsoDoom.BitAnd(S.R24, 0xffffffef)
        -- 0x0005e574 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e764 else S.pc = 0x5e578 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e56c] = 3

EsoDoom.AotBlocks[0x5e578] = function(S)
        -- 0x0005e578 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005e57c BEQ
        if S.R15 == S.R14 then S.pc = 0x5e5cc else S.pc = 0x5e580 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e578] = 2

EsoDoom.AotBlocks[0x5e580] = function(S)
        -- 0x0005e580 BNE
        if S.R9 ~= S.R0 then S.pc = 0x5e5d8 else S.pc = 0x5e584 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e580] = 1

EsoDoom.AotBlocks[0x5e584] = function(S)
        -- 0x0005e584 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e588 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e84c else S.pc = 0x5e58c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e584] = 2

EsoDoom.AotBlocks[0x5e58c] = function(S)
        -- 0x0005e58c BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e8b8 else S.pc = 0x5e590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e58c] = 1

EsoDoom.AotBlocks[0x5e590] = function(S)
        -- 0x0005e590 AUIPC
        S.R14 = 0x491590
        -- 0x0005e594 ADDI
        S.R14 = BitAnd((S.R14 + (-72)), 0xFFFFFFFF)
        -- 0x0005e598 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e59c LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e5a0 ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e5a4 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e5a8 ADDI
        S.R9 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e5ac ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e5b0 LUI
        S.R14 = 0x80000000
        -- 0x0005e5b4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5b8 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e5bc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5c0 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e5c4 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005e5c8 JAL
        S.pc = 0x5e63c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e590] = 15

EsoDoom.AotBlocks[0x5e5b0] = function(S)
        -- 0x0005e5b0 LUI
        S.R14 = 0x80000000
        -- 0x0005e5b4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5b8 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e5bc ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5c0 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e5c4 SW
        S.mem[(S.R2 + (16))] = S.R14
        -- 0x0005e5c8 JAL
        S.pc = 0x5e63c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5b0] = 7

EsoDoom.AotBlocks[0x5e5cc] = function(S)
        -- 0x0005e5cc LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e5d0 ADDI
        S.R22 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e5d4 BEQ
        if S.R9 == S.R0 then S.pc = 0x5e81c else S.pc = 0x5e5d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5cc] = 3

EsoDoom.AotBlocks[0x5e5d8] = function(S)
        -- 0x0005e5d8 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005e5dc LUI
        S.R11 = 0x80000000
        -- 0x0005e5e0 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e5e4 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e5e8 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5ec ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e5f0 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e5f4 JAL
        S.R1 = 0x5e5f8
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5d8] = 8

EsoDoom.AotBlocks[0x5e5f8] = function(S)
        -- 0x0005e5f8 LUI
        S.R11 = 0x80000000
        -- 0x0005e5fc ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e600 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e604 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e608 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e60c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e610 JAL
        S.R1 = 0x5e614
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x5e5f8] = 7

EsoDoom.AotBlocks[0x5e614] = function(S)
        -- 0x0005e614 LUI
        S.R14 = 0x80000000
        -- 0x0005e618 ADDI
        S.R15 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x0005e61c SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0005e620 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e624 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0005e628 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e62c ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e630 ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e634 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e638 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0005e63c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e640 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e644 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e648 ADDI
        S.R25 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e64c ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e650 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e654 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e670 else S.pc = 0x5e658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e614] = 17

EsoDoom.AotBlocks[0x5e63c] = function(S)
        -- 0x0005e63c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e640 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e644 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e648 ADDI
        S.R25 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005e64c ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005e650 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e654 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e670 else S.pc = 0x5e658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e63c] = 7

EsoDoom.AotBlocks[0x5e650] = function(S)
        -- 0x0005e650 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005e654 BGEU
        if S.R25 >= S.R8 then S.pc = 0x5e670 else S.pc = 0x5e658 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e650] = 2

EsoDoom.AotBlocks[0x5e658] = function(S)
        -- 0x0005e658 ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005e65c ADDI
        S.R8 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005e660 BGEU
        if S.R27 >= S.R13 then S.pc = 0x5e670 else S.pc = 0x5e664 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e658] = 3

EsoDoom.AotBlocks[0x5e664] = function(S)
        -- 0x0005e664 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005e668 BLTU
        if S.R27 < S.R13 then S.pc = 0x5e6dc else S.pc = 0x5e66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e664] = 2

EsoDoom.AotBlocks[0x5e66c] = function(S)
        -- 0x0005e66c ADDI
        S.R8 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005e670 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e6dc else S.pc = 0x5e674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e66c] = 2

EsoDoom.AotBlocks[0x5e670] = function(S)
        -- 0x0005e670 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e6dc else S.pc = 0x5e674 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e670] = 1

EsoDoom.AotBlocks[0x5e674] = function(S)
        -- 0x0005e674 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005e678 BEQ
        if S.R14 == S.R0 then S.pc = 0x5e6ac else S.pc = 0x5e67c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e674] = 2

EsoDoom.AotBlocks[0x5e67c] = function(S)
        -- 0x0005e67c BLTU
        if S.R23 < S.R11 then S.pc = 0x5e6ac else S.pc = 0x5e680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e67c] = 1

EsoDoom.AotBlocks[0x5e680] = function(S)
        -- 0x0005e680 BEQ
        if S.R11 == S.R23 then S.pc = 0x5e6a8 else S.pc = 0x5e684 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e680] = 1

EsoDoom.AotBlocks[0x5e684] = function(S)
        -- 0x0005e684 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R26), 0xFFFFFFFF)
        -- 0x0005e688 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R11, S.R23), 0xFFFFFFFF)
        -- 0x0005e68c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0005e690 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5e6b4 else S.pc = 0x5e694 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e684] = 4

EsoDoom.AotBlocks[0x5e694] = function(S)
        -- 0x0005e694 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e698 BGE
        do local a = S.R9; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5e6b4 else S.pc = 0x5e69c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e694] = 2

EsoDoom.AotBlocks[0x5e69c] = function(S)
        -- 0x0005e69c ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x0005e6a0 LBU
        do local a = S.R22 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e6a4 JAL
        S.pc = 0x5e650
        return
end
EsoDoom.AotBlockInsnCounts[0x5e69c] = 3

EsoDoom.AotBlocks[0x5e6a8] = function(S)
        -- 0x0005e6a8 BGEU
        if S.R26 >= S.R10 then S.pc = 0x5e684 else S.pc = 0x5e6ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6a8] = 1

EsoDoom.AotBlocks[0x5e6ac] = function(S)
        -- 0x0005e6ac ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6b0 JAL
        S.pc = 0x5e69c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6ac] = 2

EsoDoom.AotBlocks[0x5e6b4] = function(S)
        -- 0x0005e6b4 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e6b8 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e6bc JAL
        S.R1 = 0x5e6c0
        S.pc = 0x63300
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6b4] = 3

EsoDoom.AotBlocks[0x5e6c0] = function(S)
        -- 0x0005e6c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0005e6c4 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005e6c8 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005e6cc SLTU
        S.R8 = (S.R10 < S.R8) and 1 or 0
        -- 0x0005e6d0 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0005e6d4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e6d8 JAL
        S.pc = 0x5e69c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6c0] = 7

EsoDoom.AotBlocks[0x5e6dc] = function(S)
        -- 0x0005e6dc ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e6e0 BEQ
        if S.R14 == S.R15 then S.pc = 0x5e744 else S.pc = 0x5e6e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6dc] = 2

EsoDoom.AotBlocks[0x5e6e4] = function(S)
        -- 0x0005e6e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e6e8 BEQ
        if S.R15 == S.R0 then S.pc = 0x5e6fc else S.pc = 0x5e6ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6e4] = 2

EsoDoom.AotBlocks[0x5e6ec] = function(S)
        -- 0x0005e6ec SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x0005e6f0 SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005e6f4 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005e6f8 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005e6fc BEQ
        if S.R21 == S.R0 then S.pc = 0x5e708 else S.pc = 0x5e700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6ec] = 5

EsoDoom.AotBlocks[0x5e6fc] = function(S)
        -- 0x0005e6fc BEQ
        if S.R21 == S.R0 then S.pc = 0x5e708 else S.pc = 0x5e700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e6fc] = 1

EsoDoom.AotBlocks[0x5e700] = function(S)
        -- 0x0005e700 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e810 else S.pc = 0x5e704 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e700] = 1

EsoDoom.AotBlocks[0x5e704] = function(S)
        -- 0x0005e704 SW
        S.mem[(S.R21 + (0))] = S.R19
        -- 0x0005e708 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005e70c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005e710 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005e714 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005e718 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e71c LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e720 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e724 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e728 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e72c LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e730 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e734 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e738 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e73c ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005e740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e704] = 16

EsoDoom.AotBlocks[0x5e708] = function(S)
        -- 0x0005e708 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005e70c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005e710 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005e714 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005e718 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005e71c LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005e720 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005e724 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005e728 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005e72c LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005e730 LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005e734 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005e738 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005e73c ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005e740 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e708] = 15

EsoDoom.AotBlocks[0x5e744] = function(S)
        -- 0x0005e744 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0005e748 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005e74c SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0005e750 BEQ
        if S.R21 == S.R0 then S.pc = 0x5e8ec else S.pc = 0x5e754 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e744] = 4

EsoDoom.AotBlocks[0x5e754] = function(S)
        -- 0x0005e754 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005e758 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e75c ADDI
        S.R19 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x0005e760 JAL
        S.pc = 0x5e704
        return
end
EsoDoom.AotBlockInsnCounts[0x5e754] = 4

EsoDoom.AotBlocks[0x5e764] = function(S)
        -- 0x0005e764 LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e768 ADDI
        S.R22 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005e76c BNE
        if S.R9 ~= S.R0 then S.pc = 0x5e7b4 else S.pc = 0x5e770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e764] = 3

EsoDoom.AotBlocks[0x5e770] = function(S)
        -- 0x0005e770 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e774 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e8f8 else S.pc = 0x5e778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e770] = 2

EsoDoom.AotBlocks[0x5e778] = function(S)
        -- 0x0005e778 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e928 else S.pc = 0x5e77c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e778] = 1

EsoDoom.AotBlocks[0x5e77c] = function(S)
        -- 0x0005e77c AUIPC
        S.R14 = 0x49177c
        -- 0x0005e780 ADDI
        S.R14 = BitAnd((S.R14 + (-564)), 0xFFFFFFFF)
        -- 0x0005e784 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e788 LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e78c ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e790 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e794 ADDI
        S.R9 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e798 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e79c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005e7a0 LUI
        S.R14 = 0x80000000
        -- 0x0005e7a4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e7a8 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e7ac SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e7b0 JAL
        S.pc = 0x5e63c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e77c] = 14

EsoDoom.AotBlocks[0x5e798] = function(S)
        -- 0x0005e798 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e79c SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005e7a0 LUI
        S.R14 = 0x80000000
        -- 0x0005e7a4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e7a8 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e7ac SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0005e7b0 JAL
        S.pc = 0x5e63c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e798] = 7

EsoDoom.AotBlocks[0x5e7b4] = function(S)
        -- 0x0005e7b4 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005e7b8 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e7bc ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e7c0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e7c4 LUI
        S.R11 = 0x80000000
        -- 0x0005e7c8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e7cc JAL
        S.R1 = 0x5e7d0
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7b4] = 7

EsoDoom.AotBlocks[0x5e7d0] = function(S)
        -- 0x0005e7d0 ADDI
        S.R20 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e7d4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e7d8 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005e7dc ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005e7e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e7e4 LUI
        S.R11 = 0x80000000
        -- 0x0005e7e8 JAL
        S.R1 = 0x5e7ec
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7d0] = 7

EsoDoom.AotBlocks[0x5e7e0] = function(S)
        -- 0x0005e7e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e7e4 LUI
        S.R11 = 0x80000000
        -- 0x0005e7e8 JAL
        S.R1 = 0x5e7ec
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7e0] = 3

EsoDoom.AotBlocks[0x5e7ec] = function(S)
        -- 0x0005e7ec ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005e7f0 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e7f4 LUI
        S.R15 = 0x80000000
        -- 0x0005e7f8 SW
        S.mem[(S.R2 + (20))] = S.R15
        -- 0x0005e7fc ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e800 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005e804 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e808 SW
        S.mem[(S.R2 + (16))] = S.R0
        -- 0x0005e80c JAL
        S.pc = 0x5e63c
        return
end
EsoDoom.AotBlockInsnCounts[0x5e7ec] = 9

EsoDoom.AotBlocks[0x5e810] = function(S)
        -- 0x0005e810 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x0005e814 SW
        S.mem[(S.R2 + (20))] = S.R11
        -- 0x0005e818 JAL
        S.pc = 0x5e754
        return
end
EsoDoom.AotBlockInsnCounts[0x5e810] = 3

EsoDoom.AotBlocks[0x5e81c] = function(S)
        -- 0x0005e81c ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005e820 BEQ
        if S.R15 == S.R14 then S.pc = 0x5e964 else S.pc = 0x5e824 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e81c] = 2

EsoDoom.AotBlocks[0x5e824] = function(S)
        -- 0x0005e824 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e8b8 else S.pc = 0x5e828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e824] = 1

EsoDoom.AotBlocks[0x5e828] = function(S)
        -- 0x0005e828 AUIPC
        S.R14 = 0x491828
        -- 0x0005e82c ADDI
        S.R14 = BitAnd((S.R14 + (-736)), 0xFFFFFFFF)
        -- 0x0005e830 ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005e834 LW
        S.R26 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005e838 LW
        S.R23 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005e83c ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e840 ADDI
        S.R9 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005e844 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e848 JAL
        S.pc = 0x5e5b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e828] = 9

EsoDoom.AotBlocks[0x5e84c] = function(S)
        -- 0x0005e84c LBU
        do local a = S.R22 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e850 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e854 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e858 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e8d8 else S.pc = 0x5e85c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e84c] = 4

EsoDoom.AotBlocks[0x5e85c] = function(S)
        -- 0x0005e85c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e860 LBU
        do local a = S.R22 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e864 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e868 ADDI
        S.R22 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x0005e86c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e870 LUI
        S.R11 = 0x80000000
        -- 0x0005e874 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e878 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e87c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e880 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e884 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e888 JAL
        S.R1 = 0x5e88c
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e85c] = 12

EsoDoom.AotBlocks[0x5e870] = function(S)
        -- 0x0005e870 LUI
        S.R11 = 0x80000000
        -- 0x0005e874 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e878 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e87c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e880 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e884 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005e888 JAL
        S.R1 = 0x5e88c
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e870] = 7

EsoDoom.AotBlocks[0x5e88c] = function(S)
        -- 0x0005e88c LUI
        S.R11 = 0x80000000
        -- 0x0005e890 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e894 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e898 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e89c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e8a0 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x0005e8a4 JAL
        S.R1 = 0x5e8a8
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x5e88c] = 7

EsoDoom.AotBlocks[0x5e8a8] = function(S)
        -- 0x0005e8a8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005e8ac ADDI
        S.R26 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b0 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e8b4 JAL
        S.pc = 0x5e5b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8a8] = 4

EsoDoom.AotBlocks[0x5e8b8] = function(S)
        -- 0x0005e8b8 LUI
        S.R23 = 0x8000000
        -- 0x0005e8bc ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e8c0 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005e8c4 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e8c8 ADDI
        S.R26 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005e8cc ADDI
        S.R9 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005e8d0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e8d4 JAL
        S.pc = 0x5e5b0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8b8] = 8

EsoDoom.AotBlocks[0x5e8d8] = function(S)
        -- 0x0005e8d8 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5e954 else S.pc = 0x5e8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8d8] = 1

EsoDoom.AotBlocks[0x5e8dc] = function(S)
        -- 0x0005e8dc ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e8e0 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e8e4 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e8e8 JAL
        S.pc = 0x5e870
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8dc] = 4

EsoDoom.AotBlocks[0x5e8ec] = function(S)
        -- 0x0005e8ec LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0005e8f0 LW
        S.R11 = S.mem[(S.R2 + (20))] or 0
        -- 0x0005e8f4 JAL
        S.pc = 0x5e708
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8ec] = 3

EsoDoom.AotBlocks[0x5e8f8] = function(S)
        -- 0x0005e8f8 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e8fc ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e900 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e904 BEQ
        if S.R14 == S.R13 then S.pc = 0x5e93c else S.pc = 0x5e908 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e8f8] = 4

EsoDoom.AotBlocks[0x5e908] = function(S)
        -- 0x0005e908 BEQ
        if S.R24 == S.R0 then S.pc = 0x5e98c else S.pc = 0x5e90c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e908] = 1

EsoDoom.AotBlocks[0x5e90c] = function(S)
        -- 0x0005e90c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e910 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e914 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e918 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e91c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e920 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e924 JAL
        S.pc = 0x5e7e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e90c] = 7

EsoDoom.AotBlocks[0x5e918] = function(S)
        -- 0x0005e918 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x0005e91c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e920 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e924 JAL
        S.pc = 0x5e7e0
        return
end
EsoDoom.AotBlockInsnCounts[0x5e918] = 4

EsoDoom.AotBlocks[0x5e928] = function(S)
        -- 0x0005e928 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e92c ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e930 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e934 LUI
        S.R23 = 0x8000000
        -- 0x0005e938 JAL
        S.pc = 0x5e798
        return
end
EsoDoom.AotBlockInsnCounts[0x5e928] = 5

EsoDoom.AotBlocks[0x5e93c] = function(S)
        -- 0x0005e93c ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e940 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e944 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e948 ADDI
        S.R22 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005e94c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e950 JAL
        S.pc = 0x5e918
        return
end
EsoDoom.AotBlockInsnCounts[0x5e93c] = 6

EsoDoom.AotBlocks[0x5e954] = function(S)
        -- 0x0005e954 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e958 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e95c ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e960 JAL
        S.pc = 0x5e870
        return
end
EsoDoom.AotBlockInsnCounts[0x5e954] = 4

EsoDoom.AotBlocks[0x5e964] = function(S)
        -- 0x0005e964 LBU
        do local a = S.R12 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e968 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005e96c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005e970 BNE
        if S.R14 ~= S.R13 then S.pc = 0x5e8d8 else S.pc = 0x5e974 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e964] = 4

EsoDoom.AotBlocks[0x5e974] = function(S)
        -- 0x0005e974 ADDI
        S.R20 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005e978 LBU
        do local a = S.R12 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e97c ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e980 ADDI
        S.R22 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x0005e984 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e988 JAL
        S.pc = 0x5e870
        return
end
EsoDoom.AotBlockInsnCounts[0x5e974] = 6

EsoDoom.AotBlocks[0x5e98c] = function(S)
        -- 0x0005e98c ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005e990 ADDI
        S.R24 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0005e994 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005e998 JAL
        S.pc = 0x5e918
        return
end
EsoDoom.AotBlockInsnCounts[0x5e98c] = 4

EsoDoom.AotBlocks[0x5e99c] = function(S)
        -- 0x0005e99c JAL
        S.pc = 0x5e4fc
        return
end
EsoDoom.AotBlockInsnCounts[0x5e99c] = 1

EsoDoom.AotBlocks[0x5e9a0] = function(S)
        -- 0x0005e9a0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0005e9a4 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0005e9a8 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0005e9ac SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0005e9b0 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x0005e9b4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x0005e9b8 ADDI
        S.R24 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005e9bc SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x0005e9c0 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x0005e9c4 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x0005e9c8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x0005e9cc SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x0005e9d0 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0005e9d4 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x0005e9d8 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x0005e9dc ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e9e0 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0005e9e4 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005e9e8 ADDI
        S.R23 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005e9ec AUIPC
        S.R13 = 0x47c9ec
        -- 0x0005e9f0 ADDI
        S.R13 = BitAnd((S.R13 + (-1131)), 0xFFFFFFFF)
        -- 0x0005e9f4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e9fc ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005ea00 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005ea04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005ea0c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e9f4 else S.pc = 0x5ea10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9a0] = 28

EsoDoom.AotBlocks[0x5e9f4] = function(S)
        -- 0x0005e9f4 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0005e9f8 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005e9fc ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005ea00 ADD
        S.R14 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0005ea04 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ea08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x0005ea0c BNE
        if S.R14 ~= S.R0 then S.pc = 0x5e9f4 else S.pc = 0x5ea10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5e9f4] = 7

EsoDoom.AotBlocks[0x5ea10] = function(S)
        -- 0x0005ea10 ADDI
        S.R14 = BitAnd((S.R0 + (45)), 0xFFFFFFFF)
        -- 0x0005ea14 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ebfc else S.pc = 0x5ea18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea10] = 2

EsoDoom.AotBlocks[0x5ea18] = function(S)
        -- 0x0005ea18 ADDI
        S.R14 = BitAnd((S.R0 + (43)), 0xFFFFFFFF)
        -- 0x0005ea1c SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x0005ea20 BEQ
        if S.R15 == S.R14 then S.pc = 0x5ebac else S.pc = 0x5ea24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea18] = 3

EsoDoom.AotBlocks[0x5ea24] = function(S)
        -- 0x0005ea24 ANDI
        S.R14 = EsoDoom.BitAnd(S.R24, 0xffffffef)
        -- 0x0005ea28 BEQ
        if S.R14 == S.R0 then S.pc = 0x5eb68 else S.pc = 0x5ea2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea24] = 2

EsoDoom.AotBlocks[0x5ea2c] = function(S)
        -- 0x0005ea2c SRAI
        S.R19 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R24, 31), 0xFFFFFFFF)
        -- 0x0005ea30 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ea34 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ea38 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ea3c ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ea40 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0005ea44 JAL
        S.R1 = 0x5ea48
        S.pc = 0x61a30
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea2c] = 7

EsoDoom.AotBlocks[0x5ea48] = function(S)
        -- 0x0005ea48 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ea4c ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ea50 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ea54 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ea58 ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ea5c ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ea60 JAL
        S.R1 = 0x5ea64
        S.pc = 0x620dc
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea48] = 7

EsoDoom.AotBlocks[0x5ea64] = function(S)
        -- 0x0005ea64 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ea68 ADDI
        S.R21 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005ea6c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ea70 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea74 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea78 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea7c ADDI
        S.R26 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005ea80 ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005ea84 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005ea88 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eaa4 else S.pc = 0x5ea8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea64] = 10

EsoDoom.AotBlocks[0x5ea70] = function(S)
        -- 0x0005ea70 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea74 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea78 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ea7c ADDI
        S.R26 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0005ea80 ADDI
        S.R27 = BitAnd((S.R0 + (25)), 0xFFFFFFFF)
        -- 0x0005ea84 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005ea88 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eaa4 else S.pc = 0x5ea8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea70] = 7

EsoDoom.AotBlocks[0x5ea84] = function(S)
        -- 0x0005ea84 ADDI
        S.R8 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0005ea88 BGEU
        if S.R26 >= S.R8 then S.pc = 0x5eaa4 else S.pc = 0x5ea8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea84] = 2

EsoDoom.AotBlocks[0x5ea8c] = function(S)
        -- 0x0005ea8c ADDI
        S.R13 = BitAnd((S.R15 + (-65)), 0xFFFFFFFF)
        -- 0x0005ea90 ADDI
        S.R8 = BitAnd((S.R15 + (-55)), 0xFFFFFFFF)
        -- 0x0005ea94 BGEU
        if S.R27 >= S.R13 then S.pc = 0x5eaa4 else S.pc = 0x5ea98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea8c] = 3

EsoDoom.AotBlocks[0x5ea98] = function(S)
        -- 0x0005ea98 ADDI
        S.R13 = BitAnd((S.R15 + (-97)), 0xFFFFFFFF)
        -- 0x0005ea9c BLTU
        if S.R27 < S.R13 then S.pc = 0x5eb10 else S.pc = 0x5eaa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ea98] = 2

EsoDoom.AotBlocks[0x5eaa0] = function(S)
        -- 0x0005eaa0 ADDI
        S.R8 = BitAnd((S.R15 + (-87)), 0xFFFFFFFF)
        -- 0x0005eaa4 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5eb10 else S.pc = 0x5eaa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaa0] = 2

EsoDoom.AotBlocks[0x5eaa4] = function(S)
        -- 0x0005eaa4 BGE
        do local a = S.R8; local b = S.R24
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5eb10 else S.pc = 0x5eaa8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaa4] = 1

EsoDoom.AotBlocks[0x5eaa8] = function(S)
        -- 0x0005eaa8 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0005eaac BEQ
        if S.R14 == S.R0 then S.pc = 0x5eae0 else S.pc = 0x5eab0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaa8] = 2

EsoDoom.AotBlocks[0x5eab0] = function(S)
        -- 0x0005eab0 BLTU
        if S.R25 < S.R11 then S.pc = 0x5eae0 else S.pc = 0x5eab4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eab0] = 1

EsoDoom.AotBlocks[0x5eab4] = function(S)
        -- 0x0005eab4 BEQ
        if S.R11 == S.R25 then S.pc = 0x5eadc else S.pc = 0x5eab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eab4] = 1

EsoDoom.AotBlocks[0x5eab8] = function(S)
        -- 0x0005eab8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R9), 0xFFFFFFFF)
        -- 0x0005eabc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R11, S.R25), 0xFFFFFFFF)
        -- 0x0005eac0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0005eac4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x5eae8 else S.pc = 0x5eac8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eab8] = 4

EsoDoom.AotBlocks[0x5eac8] = function(S)
        -- 0x0005eac8 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eacc BGE
        do local a = S.R18; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x5eae8 else S.pc = 0x5ead0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eac8] = 2

EsoDoom.AotBlocks[0x5ead0] = function(S)
        -- 0x0005ead0 ADDI
        S.R23 = BitAnd((S.R23 + (1)), 0xFFFFFFFF)
        -- 0x0005ead4 LBU
        do local a = S.R23 + (-1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ead8 JAL
        S.pc = 0x5ea84
        return
end
EsoDoom.AotBlockInsnCounts[0x5ead0] = 3

EsoDoom.AotBlocks[0x5eadc] = function(S)
        -- 0x0005eadc BGEU
        if S.R9 >= S.R10 then S.pc = 0x5eab8 else S.pc = 0x5eae0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eadc] = 1

EsoDoom.AotBlocks[0x5eae0] = function(S)
        -- 0x0005eae0 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eae4 JAL
        S.pc = 0x5ead0
        return
end
EsoDoom.AotBlockInsnCounts[0x5eae0] = 2

EsoDoom.AotBlocks[0x5eae8] = function(S)
        -- 0x0005eae8 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005eaec ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005eaf0 JAL
        S.R1 = 0x5eaf4
        S.pc = 0x63300
        return
end
EsoDoom.AotBlockInsnCounts[0x5eae8] = 3

EsoDoom.AotBlocks[0x5eaf4] = function(S)
        -- 0x0005eaf4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x0005eaf8 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0005eafc ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0005eb00 SLTU
        S.R8 = (S.R10 < S.R8) and 1 or 0
        -- 0x0005eb04 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0005eb08 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005eb0c JAL
        S.pc = 0x5ead0
        return
end
EsoDoom.AotBlockInsnCounts[0x5eaf4] = 7

EsoDoom.AotBlocks[0x5eb10] = function(S)
        -- 0x0005eb10 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005eb14 BEQ
        if S.R14 == S.R15 then S.pc = 0x5ebb8 else S.pc = 0x5eb18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb10] = 2

EsoDoom.AotBlocks[0x5eb18] = function(S)
        -- 0x0005eb18 LW
        S.R15 = S.mem[(S.R2 + (4))] or 0
        -- 0x0005eb1c BNE
        if S.R15 ~= S.R0 then S.pc = 0x5eb98 else S.pc = 0x5eb20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb18] = 2

EsoDoom.AotBlocks[0x5eb20] = function(S)
        -- 0x0005eb20 BEQ
        if S.R22 == S.R0 then S.pc = 0x5eb2c else S.pc = 0x5eb24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb20] = 1

EsoDoom.AotBlocks[0x5eb24] = function(S)
        -- 0x0005eb24 BNE
        if S.R14 ~= S.R0 then S.pc = 0x5ebd0 else S.pc = 0x5eb28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb24] = 1

EsoDoom.AotBlocks[0x5eb28] = function(S)
        -- 0x0005eb28 SW
        S.mem[(S.R22 + (0))] = S.R20
        -- 0x0005eb2c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005eb30 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005eb34 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005eb38 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005eb3c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005eb40 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005eb44 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005eb48 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005eb4c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005eb50 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005eb54 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005eb58 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005eb5c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005eb60 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005eb64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb28] = 16

EsoDoom.AotBlocks[0x5eb2c] = function(S)
        -- 0x0005eb2c LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005eb30 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005eb34 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005eb38 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005eb3c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005eb40 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005eb44 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005eb48 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005eb4c LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005eb50 LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x0005eb54 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x0005eb58 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0005eb5c LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0005eb60 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x0005eb64 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb2c] = 15

EsoDoom.AotBlocks[0x5eb68] = function(S)
        -- 0x0005eb68 ADDI
        S.R14 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0005eb6c BEQ
        if S.R15 == S.R14 then S.pc = 0x5ec10 else S.pc = 0x5eb70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb68] = 2

EsoDoom.AotBlocks[0x5eb70] = function(S)
        -- 0x0005eb70 BNE
        if S.R24 ~= S.R0 then S.pc = 0x5ebdc else S.pc = 0x5eb74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb70] = 1

EsoDoom.AotBlocks[0x5eb74] = function(S)
        -- 0x0005eb74 AUIPC
        S.R14 = 0x491b74
        -- 0x0005eb78 ADDI
        S.R14 = BitAnd((S.R14 + (-1572)), 0xFFFFFFFF)
        -- 0x0005eb7c ADDI
        S.R21 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0005eb80 LW
        S.R9 = S.mem[(S.R14 + (0))] or 0
        -- 0x0005eb84 LW
        S.R25 = S.mem[(S.R14 + (4))] or 0
        -- 0x0005eb88 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005eb8c ADDI
        S.R18 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0005eb90 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005eb94 JAL
        S.pc = 0x5ea70
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb74] = 9

EsoDoom.AotBlocks[0x5eb98] = function(S)
        -- 0x0005eb98 SLTU
        S.R15 = (S.R0 < S.R10) and 1 or 0
        -- 0x0005eb9c SUB
        S.R11 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x0005eba0 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x0005eba4 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x0005eba8 JAL
        S.pc = 0x5eb20
        return
end
EsoDoom.AotBlockInsnCounts[0x5eb98] = 5

EsoDoom.AotBlocks[0x5ebac] = function(S)
        -- 0x0005ebac LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ebb0 ADDI
        S.R23 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005ebb4 JAL
        S.pc = 0x5ea24
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebac] = 3

EsoDoom.AotBlocks[0x5ebb8] = function(S)
        -- 0x0005ebb8 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005ebbc LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0005ebc0 ADDI
        S.R15 = BitAnd((S.R0 + (34)), 0xFFFFFFFF)
        -- 0x0005ebc4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ebc8 SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0005ebcc BEQ
        if S.R22 == S.R0 then S.pc = 0x5eb2c else S.pc = 0x5ebd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebb8] = 6

EsoDoom.AotBlocks[0x5ebd0] = function(S)
        -- 0x0005ebd0 ADDI
        S.R20 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x0005ebd4 JAL
        S.pc = 0x5eb28
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebd0] = 2

EsoDoom.AotBlocks[0x5ebd8] = function(S)
        -- 0x0005ebd8 BEQ
        if S.R24 == S.R0 then S.pc = 0x5ec48 else S.pc = 0x5ebdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebd8] = 1

EsoDoom.AotBlocks[0x5ebdc] = function(S)
        -- 0x0005ebdc LUI
        S.R25 = 0x10000000
        -- 0x0005ebe0 ADDI
        S.R21 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ebe4 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ebe8 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ebec ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005ebf0 ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ebf4 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ebf8 JAL
        S.pc = 0x5ea70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebdc] = 8

EsoDoom.AotBlocks[0x5ebfc] = function(S)
        -- 0x0005ebfc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005ec00 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ec04 SW
        S.mem[(S.R2 + (4))] = S.R14
        -- 0x0005ec08 ADDI
        S.R23 = BitAnd((S.R12 + (2)), 0xFFFFFFFF)
        -- 0x0005ec0c JAL
        S.pc = 0x5ea24
        return
end
EsoDoom.AotBlockInsnCounts[0x5ebfc] = 5

EsoDoom.AotBlocks[0x5ec10] = function(S)
        -- 0x0005ec10 LBU
        do local a = S.R23 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ec14 ADDI
        S.R13 = BitAnd((S.R0 + (88)), 0xFFFFFFFF)
        -- 0x0005ec18 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xdf)
        -- 0x0005ec1c BNE
        if S.R14 ~= S.R13 then S.pc = 0x5ebd8 else S.pc = 0x5ec20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec10] = 4

EsoDoom.AotBlocks[0x5ec20] = function(S)
        -- 0x0005ec20 LUI
        S.R25 = 0x10000000
        -- 0x0005ec24 ADDI
        S.R21 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0005ec28 LBU
        do local a = S.R23 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0005ec2c ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ec30 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ec34 ADDI
        S.R18 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0005ec38 ADDI
        S.R23 = BitAnd((S.R23 + (2)), 0xFFFFFFFF)
        -- 0x0005ec3c ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ec40 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ec44 JAL
        S.pc = 0x5ea70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec20] = 10

EsoDoom.AotBlocks[0x5ec48] = function(S)
        -- 0x0005ec48 LUI
        S.R25 = 0x20000000
        -- 0x0005ec4c ADDI
        S.R21 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0005ec50 ADDI
        S.R25 = BitAnd((S.R25 + (-1)), 0xFFFFFFFF)
        -- 0x0005ec54 ADDI
        S.R24 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0005ec58 ADDI
        S.R18 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0005ec5c ADDI
        S.R9 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ec60 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ec64 JAL
        S.pc = 0x5ea70
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec48] = 8

EsoDoom.AotBlocks[0x5ec68] = function(S)
        -- 0x0005ec68 JAL
        S.pc = 0x5e9a0
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec68] = 1

EsoDoom.AotBlocks[0x5ec6c] = function(S)
        -- 0x0005ec6c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0005ec70 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0005ec74 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0005ec78 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0005ec7c BEQ
        if S.R14 == S.R0 then S.pc = 0x5ecb4 else S.pc = 0x5ec80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec6c] = 5

EsoDoom.AotBlocks[0x5ec80] = function(S)
        -- 0x0005ec80 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005ec84 AUIPC
        S.R15 = 0x490c84
        -- 0x0005ec88 LW
        S.R15 = S.mem[(S.R15 + (1600))] or 0
        -- 0x0005ec8c BEQ
        if S.R12 == S.R0 then S.pc = 0x5ecc8 else S.pc = 0x5ec90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec80] = 4

EsoDoom.AotBlocks[0x5ec90] = function(S)
        -- 0x0005ec90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ec94 JALR
        do local t = S.R15 + (0); S.R1 = 0x5ec98; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ec90] = 2

EsoDoom.AotBlocks[0x5ecb4] = function(S)
        -- 0x0005ecb4 ADDI
        S.R14 = BitAnd((S.R10 + (244)), 0xFFFFFFFF)
        -- 0x0005ecb8 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0005ecbc AUIPC
        S.R15 = 0x490cbc
        -- 0x0005ecc0 LW
        S.R15 = S.mem[(S.R15 + (1544))] or 0
        -- 0x0005ecc4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x5ec90 else S.pc = 0x5ecc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecb4] = 5

EsoDoom.AotBlocks[0x5ecc8] = function(S)
        -- 0x0005ecc8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0005eccc AUIPC
        S.R12 = 0x65ccc
        -- 0x0005ecd0 ADDI
        S.R12 = BitAnd((S.R12 + (-640)), 0xFFFFFFFF)
        -- 0x0005ecd4 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ecd8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0005ecdc JALR
        do local t = S.R15 + (0); S.R1 = 0x5ece0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ecc8] = 6

EsoDoom.AotBlocks[0x5ed08] = function(S)
        -- 0x0005ed08 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x0005ed0c SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x0005ed10 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0005ed14 SW
        S.mem[(S.R2 + (72))] = S.R20
        -- 0x0005ed18 SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x0005ed1c SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x0005ed20 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0005ed24 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x0005ed28 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x0005ed2c SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0005ed30 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0005ed34 SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x0005ed38 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x0005ed3c SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x0005ed40 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0005ed44 ADDI
        S.R23 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0005ed48 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0005ed4c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0005ed50 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0005ed54 ADDI
        S.R20 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0005ed58 ADDI
        S.R18 = BitAnd((S.R10 + (268)), 0xFFFFFFFF)
        -- 0x0005ed5c BEQ
        if S.R15 == S.R0 then S.pc = 0x5ed64 else S.pc = 0x5ed60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed08] = 22

EsoDoom.AotBlocks[0x5ed60] = function(S)
        -- 0x0005ed60 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0005ed64 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ee5c else S.pc = 0x5ed68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed60] = 2

EsoDoom.AotBlocks[0x5ed64] = function(S)
        -- 0x0005ed64 BEQ
        if S.R19 == S.R0 then S.pc = 0x5ee5c else S.pc = 0x5ed68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed64] = 1

EsoDoom.AotBlocks[0x5ed68] = function(S)
        -- 0x0005ed68 ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0005ed6c LW
        S.R9 = S.mem[(S.R22 + (0))] or 0
        -- 0x0005ed70 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0005ed74 ADDI
        S.R21 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0005ed78 BGEU
        if S.R24 >= S.R27 then S.pc = 0x5edc8 else S.pc = 0x5ed7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed68] = 5

EsoDoom.AotBlocks[0x5ed7c] = function(S)
        -- 0x0005ed7c BEQ
        if S.R23 == S.R0 then S.pc = 0x5edc8 else S.pc = 0x5ed80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed7c] = 1

EsoDoom.AotBlocks[0x5ed80] = function(S)
        -- 0x0005ed80 LW
        S.R15 = S.mem[(S.R20 + (224))] or 0
        -- 0x0005ed84 LW
        S.R12 = S.mem[(S.R9 + (0))] or 0
        -- 0x0005ed88 LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0005ed8c ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0005ed90 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x0005ed94 LW
        S.R26 = S.mem[(S.R18 + (0))] or 0
        -- 0x0005ed98 LW
        S.R25 = S.mem[(S.R18 + (4))] or 0
        -- 0x0005ed9c JALR
        do local t = S.R15 + (0); S.R1 = 0x5eda0; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5ed80] = 8

EsoDoom.AotBlocks[0x5edc8] = function(S)
        -- 0x0005edc8 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0005edcc LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x0005edd0 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0005edd4 LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x0005edd8 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x0005eddc LW
        S.R20 = S.mem[(S.R2 + (72))] or 0
        -- 0x0005ede0 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x0005ede4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x0005ede8 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x0005edec LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x0005edf0 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x0005edf4 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x0005edf8 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x0005edfc LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0005ee00 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0005ee04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x5edc8] = 16

