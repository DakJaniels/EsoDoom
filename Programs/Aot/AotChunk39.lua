-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x482c8] = function(S)
        -- 0x000482c8 LW
        S.R11 = S.mem[(S.R17 + (32))] or 0
        -- 0x000482cc SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000482d0 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x482d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x482c8] = 3

EsoDoom.AotBlocks[0x482d4] = function(S)
        -- 0x000482d4 SW
        S.mem[(S.R10 + (12))] = S.R15
        -- 0x000482d8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x47ca0 else S.pc = 0x482dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x482d4] = 2

EsoDoom.AotBlocks[0x482dc] = function(S)
        -- 0x000482dc ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000482e0 JAL
        S.pc = 0x47ef0
        return
end
EsoDoom.AotBlockInsnCounts[0x482dc] = 2

EsoDoom.AotBlocks[0x482e4] = function(S)
        -- 0x000482e4 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000482e8 JAL
        S.pc = 0x481fc
        return
end
EsoDoom.AotBlockInsnCounts[0x482e4] = 2

EsoDoom.AotBlocks[0x482ec] = function(S)
        -- 0x000482ec SW
        S.mem[(S.R13 + (-1568))] = S.R12
        -- 0x000482f0 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000482f4 JAL
        S.pc = 0x47f44
        return
end
EsoDoom.AotBlockInsnCounts[0x482ec] = 3

EsoDoom.AotBlocks[0x482f0] = function(S)
        -- 0x000482f0 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000482f4 JAL
        S.pc = 0x47f44
        return
end
EsoDoom.AotBlockInsnCounts[0x482f0] = 2

EsoDoom.AotBlocks[0x482f8] = function(S)
        -- 0x000482f8 SW
        S.mem[(S.R11 + (-1584))] = S.R13
        -- 0x000482fc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048300 JAL
        S.pc = 0x47e38
        return
end
EsoDoom.AotBlockInsnCounts[0x482f8] = 3

EsoDoom.AotBlocks[0x482fc] = function(S)
        -- 0x000482fc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048300 JAL
        S.pc = 0x47e38
        return
end
EsoDoom.AotBlockInsnCounts[0x482fc] = 2

EsoDoom.AotBlocks[0x48304] = function(S)
        -- 0x00048304 SW
        S.mem[(S.R12 + (-1552))] = S.R13
        -- 0x00048308 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004830c JAL
        S.pc = 0x47d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x48304] = 3

EsoDoom.AotBlocks[0x48308] = function(S)
        -- 0x00048308 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004830c JAL
        S.pc = 0x47d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x48308] = 2

EsoDoom.AotBlocks[0x48310] = function(S)
        -- 0x00048310 LW
        S.R12 = S.mem[(S.R15 + (24))] or 0
        -- 0x00048314 BEQ
        if S.R16 == S.R0 then S.pc = 0x48320 else S.pc = 0x48318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48310] = 2

EsoDoom.AotBlocks[0x48318] = function(S)
        -- 0x00048318 LW
        S.R6 = S.mem[(S.R15 + (28))] or 0
        -- 0x0004831c ADD
        S.R12 = BitAnd((S.R12 + S.R6), 0xFFFFFFFF)
        -- 0x00048320 BEQ
        if S.R17 == S.R0 then S.pc = 0x4832c else S.pc = 0x48324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48318] = 3

EsoDoom.AotBlocks[0x48320] = function(S)
        -- 0x00048320 BEQ
        if S.R17 == S.R0 then S.pc = 0x4832c else S.pc = 0x48324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48320] = 1

EsoDoom.AotBlocks[0x48324] = function(S)
        -- 0x00048324 LW
        S.R6 = S.mem[(S.R15 + (32))] or 0
        -- 0x00048328 ADD
        S.R12 = BitAnd((S.R12 + S.R6), 0xFFFFFFFF)
        -- 0x0004832c LW
        S.R6 = S.mem[(S.R15 + (20))] or 0
        -- 0x00048330 SUB
        S.R12 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x00048334 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48264 else S.pc = 0x48338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48324] = 5

EsoDoom.AotBlocks[0x4832c] = function(S)
        -- 0x0004832c LW
        S.R6 = S.mem[(S.R15 + (20))] or 0
        -- 0x00048330 SUB
        S.R12 = BitAnd((S.R12 - S.R6), 0xFFFFFFFF)
        -- 0x00048334 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48264 else S.pc = 0x48338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4832c] = 3

EsoDoom.AotBlocks[0x48338] = function(S)
        -- 0x00048338 BEQ
        if S.R11 == S.R0 then S.pc = 0x486e8 else S.pc = 0x4833c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48338] = 1

EsoDoom.AotBlocks[0x4833c] = function(S)
        -- 0x0004833c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048340 JAL
        S.pc = 0x48270
        return
end
EsoDoom.AotBlockInsnCounts[0x4833c] = 2

EsoDoom.AotBlocks[0x48344] = function(S)
        -- 0x00048344 LUI
        S.R10 = 0x4cc000
        -- 0x00048348 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x0004834c LW
        S.R12 = S.mem[(S.R10 + (4))] or 0
        -- 0x00048350 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048354 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048358 BNE
        if S.R16 ~= S.R0 then S.pc = 0x48580 else S.pc = 0x4835c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48344] = 6

EsoDoom.AotBlocks[0x4835c] = function(S)
        -- 0x0004835c BNE
        if S.R17 ~= S.R0 then S.pc = 0x48788 else S.pc = 0x48360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4835c] = 1

EsoDoom.AotBlocks[0x48360] = function(S)
        -- 0x00048360 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048364 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00048368 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x4836c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48360] = 3

EsoDoom.AotBlocks[0x4836c] = function(S)
        -- 0x0004836c SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00048370 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00048374 JAL
        S.pc = 0x47ef0
        return
end
EsoDoom.AotBlockInsnCounts[0x4836c] = 3

EsoDoom.AotBlocks[0x48378] = function(S)
        -- 0x00048378 BNE
        if S.R31 ~= S.R0 then S.pc = 0x48780 else S.pc = 0x4837c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48378] = 1

EsoDoom.AotBlocks[0x4837c] = function(S)
        -- 0x0004837c LW
        S.R15 = S.mem[(S.R15 + (20))] or 0
        -- 0x00048380 LUI
        S.R13 = 0x4cc000
        -- 0x00048384 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048388 SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x0004838c SW
        S.mem[(S.R13 + (-1764))] = S.R15
        -- 0x00048390 JAL
        S.pc = 0x47c98
        return
end
EsoDoom.AotBlockInsnCounts[0x4837c] = 6

EsoDoom.AotBlocks[0x48394] = function(S)
        -- 0x00048394 LW
        S.R5 = S.mem[(S.R15 + (24))] or 0
        -- 0x00048398 BEQ
        if S.R30 == S.R0 then S.pc = 0x48470 else S.pc = 0x4839c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48394] = 2

EsoDoom.AotBlocks[0x4839c] = function(S)
        -- 0x0004839c LW
        S.R10 = S.mem[(S.R15 + (28))] or 0
        -- 0x000483a0 ADD
        S.R5 = BitAnd((S.R5 + S.R10), 0xFFFFFFFF)
        -- 0x000483a4 BNE
        if S.R31 ~= S.R0 then S.pc = 0x48474 else S.pc = 0x483a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4839c] = 3

EsoDoom.AotBlocks[0x483a8] = function(S)
        -- 0x000483a8 LW
        S.R7 = S.mem[(S.R15 + (20))] or 0
        -- 0x000483ac LUI
        S.R10 = 0x4cc000
        -- 0x000483b0 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x000483b4 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x000483b8 SW
        S.mem[(S.R10 + (0))] = S.R5
        -- 0x000483bc JAL
        S.pc = 0x480a0
        return
end
EsoDoom.AotBlockInsnCounts[0x483a8] = 6

EsoDoom.AotBlocks[0x483c0] = function(S)
        -- 0x000483c0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000483c4 BEQ
        if S.R15 == S.R0 then S.pc = 0x47ca0 else S.pc = 0x483c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x483c0] = 2

EsoDoom.AotBlocks[0x483c8] = function(S)
        -- 0x000483c8 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000483cc JAL
        S.pc = 0x47ebc
        return
end
EsoDoom.AotBlockInsnCounts[0x483c8] = 2

EsoDoom.AotBlocks[0x483d0] = function(S)
        -- 0x000483d0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000483d4 BEQ
        if S.R15 == S.R0 then S.pc = 0x47ca0 else S.pc = 0x483d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x483d0] = 2

EsoDoom.AotBlocks[0x483d8] = function(S)
        -- 0x000483d8 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000483dc JAL
        S.pc = 0x47dc0
        return
end
EsoDoom.AotBlockInsnCounts[0x483d8] = 2

EsoDoom.AotBlocks[0x483e0] = function(S)
        -- 0x000483e0 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x000483e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x47ca0 else S.pc = 0x483e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x483e0] = 2

EsoDoom.AotBlocks[0x483e8] = function(S)
        -- 0x000483e8 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000483ec JAL
        S.pc = 0x47fc8
        return
end
EsoDoom.AotBlockInsnCounts[0x483e8] = 2

EsoDoom.AotBlocks[0x483f0] = function(S)
        -- 0x000483f0 LW
        S.R7 = S.mem[(S.R15 + (68))] or 0
        -- 0x000483f4 ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x000483f8 BEQ
        if S.R31 == S.R0 then S.pc = 0x48510 else S.pc = 0x483fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x483f0] = 3

EsoDoom.AotBlocks[0x483fc] = function(S)
        -- 0x000483fc LW
        S.R8 = S.mem[(S.R15 + (72))] or 0
        -- 0x00048400 LW
        S.R7 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048404 ADD
        S.R5 = BitAnd((S.R5 + S.R8), 0xFFFFFFFF)
        -- 0x00048408 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x0004840c SW
        S.mem[(S.R10 + (4))] = S.R5
        -- 0x00048410 JAL
        S.pc = 0x4812c
        return
end
EsoDoom.AotBlockInsnCounts[0x483fc] = 6

EsoDoom.AotBlocks[0x48414] = function(S)
        -- 0x00048414 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x00048418 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x0004841c LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048420 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048424 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x00048428 SW
        S.mem[(S.R3 + (696))] = S.R10
        -- 0x0004842c SW
        S.mem[(S.R3 + (684))] = S.R12
        -- 0x00048430 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48434 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48414] = 8

EsoDoom.AotBlocks[0x48434] = function(S)
        -- 0x00048434 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048438 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004843c JAL
        S.pc = 0x44558
        return
end
EsoDoom.AotBlockInsnCounts[0x48434] = 3

EsoDoom.AotBlocks[0x48440] = function(S)
        -- 0x00048440 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00048444 BEQ
        if S.R11 == S.R0 then S.pc = 0x483d0 else S.pc = 0x48448 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48440] = 2

EsoDoom.AotBlocks[0x48448] = function(S)
        -- 0x00048448 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004844c JAL
        S.pc = 0x47d88
        return
end
EsoDoom.AotBlockInsnCounts[0x48448] = 2

EsoDoom.AotBlocks[0x48450] = function(S)
        -- 0x00048450 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00048454 BEQ
        if S.R12 == S.R0 then S.pc = 0x483c0 else S.pc = 0x48458 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48450] = 2

EsoDoom.AotBlocks[0x48458] = function(S)
        -- 0x00048458 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004845c JAL
        S.pc = 0x47e84
        return
end
EsoDoom.AotBlockInsnCounts[0x48458] = 2

EsoDoom.AotBlocks[0x48460] = function(S)
        -- 0x00048460 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x00048464 BEQ
        if S.R11 == S.R0 then S.pc = 0x483e0 else S.pc = 0x48468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48460] = 2

EsoDoom.AotBlocks[0x48468] = function(S)
        -- 0x00048468 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004846c JAL
        S.pc = 0x47f90
        return
end
EsoDoom.AotBlockInsnCounts[0x48468] = 2

EsoDoom.AotBlocks[0x48470] = function(S)
        -- 0x00048470 BEQ
        if S.R31 == S.R0 then S.pc = 0x483a8 else S.pc = 0x48474 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48470] = 1

EsoDoom.AotBlocks[0x48474] = function(S)
        -- 0x00048474 LW
        S.R7 = S.mem[(S.R15 + (32))] or 0
        -- 0x00048478 LW
        S.R10 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004847c ADD
        S.R5 = BitAnd((S.R5 + S.R7), 0xFFFFFFFF)
        -- 0x00048480 SUB
        S.R5 = BitAnd((S.R5 - S.R10), 0xFFFFFFFF)
        -- 0x00048484 LUI
        S.R10 = 0x4cc000
        -- 0x00048488 ADDI
        S.R10 = BitAnd((S.R10 + (-1764)), 0xFFFFFFFF)
        -- 0x0004848c SW
        S.mem[(S.R10 + (0))] = S.R5
        -- 0x00048490 BNE
        if S.R17 ~= S.R0 then S.pc = 0x480a0 else S.pc = 0x48494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48474] = 8

EsoDoom.AotBlocks[0x48494] = function(S)
        -- 0x00048494 BNE
        if S.R30 ~= S.R0 then S.pc = 0x4812c else S.pc = 0x48498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48494] = 1

EsoDoom.AotBlocks[0x48498] = function(S)
        -- 0x00048498 JAL
        S.pc = 0x481c0
        return
end
EsoDoom.AotBlockInsnCounts[0x48498] = 1

EsoDoom.AotBlocks[0x4849c] = function(S)
        -- 0x0004849c LW
        S.R28 = S.mem[(S.R15 + (68))] or 0
        -- 0x000484a0 ADD
        S.R12 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x000484a4 BEQ
        if S.R17 == S.R0 then S.pc = 0x4853c else S.pc = 0x484a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4849c] = 3

EsoDoom.AotBlocks[0x484a8] = function(S)
        -- 0x000484a8 LW
        S.R28 = S.mem[(S.R15 + (72))] or 0
        -- 0x000484ac LW
        S.R17 = S.mem[(S.R15 + (64))] or 0
        -- 0x000484b0 ADD
        S.R12 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x000484b4 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x000484b8 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48600 else S.pc = 0x484bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484a8] = 5

EsoDoom.AotBlocks[0x484bc] = function(S)
        -- 0x000484bc ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000484c0 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000484c4 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000484c8 LW
        S.R17 = S.mem[(S.R15 + (104))] or 0
        -- 0x000484cc ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000484d0 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000484d4 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x000484d8 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000484dc LW
        S.R29 = S.mem[(S.R28 + (32))] or 0
        -- 0x000484e0 LW
        S.R17 = S.mem[(S.R28 + (28))] or 0
        -- 0x000484e4 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x000484e8 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x000484ec BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x486a4 else S.pc = 0x484f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484bc] = 13

EsoDoom.AotBlocks[0x484c0] = function(S)
        -- 0x000484c0 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000484c4 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000484c8 LW
        S.R17 = S.mem[(S.R15 + (104))] or 0
        -- 0x000484cc ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000484d0 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000484d4 ADD
        S.R12 = BitAnd((S.R12 + S.R17), 0xFFFFFFFF)
        -- 0x000484d8 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000484dc LW
        S.R29 = S.mem[(S.R28 + (32))] or 0
        -- 0x000484e0 LW
        S.R17 = S.mem[(S.R28 + (28))] or 0
        -- 0x000484e4 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x000484e8 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x000484ec BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x486a4 else S.pc = 0x484f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484c0] = 12

EsoDoom.AotBlocks[0x484dc] = function(S)
        -- 0x000484dc LW
        S.R29 = S.mem[(S.R28 + (32))] or 0
        -- 0x000484e0 LW
        S.R17 = S.mem[(S.R28 + (28))] or 0
        -- 0x000484e4 ADD
        S.R12 = BitAnd((S.R12 + S.R29), 0xFFFFFFFF)
        -- 0x000484e8 SUB
        S.R12 = BitAnd((S.R12 - S.R17), 0xFFFFFFFF)
        -- 0x000484ec BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x486a4 else S.pc = 0x484f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x484dc] = 5

EsoDoom.AotBlocks[0x484f0] = function(S)
        -- 0x000484f0 SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x000484f4 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x000484f8 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000484fc LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x00048500 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048504 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048508 BEQ
        if S.R11 == S.R0 then S.pc = 0x482bc else S.pc = 0x4850c end
        return
end
EsoDoom.AotBlockInsnCounts[0x484f0] = 7

EsoDoom.AotBlocks[0x484f4] = function(S)
        -- 0x000484f4 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x000484f8 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000484fc LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x00048500 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048504 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048508 BEQ
        if S.R11 == S.R0 then S.pc = 0x482bc else S.pc = 0x4850c end
        return
end
EsoDoom.AotBlockInsnCounts[0x484f4] = 6

EsoDoom.AotBlocks[0x4850c] = function(S)
        -- 0x0004850c JAL
        S.pc = 0x482b4
        return
end
EsoDoom.AotBlockInsnCounts[0x4850c] = 1

EsoDoom.AotBlocks[0x48510] = function(S)
        -- 0x00048510 LW
        S.R7 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048514 SUB
        S.R5 = BitAnd((S.R5 - S.R7), 0xFFFFFFFF)
        -- 0x00048518 SW
        S.mem[(S.R10 + (4))] = S.R5
        -- 0x0004851c JAL
        S.pc = 0x4812c
        return
end
EsoDoom.AotBlockInsnCounts[0x48510] = 4

EsoDoom.AotBlocks[0x48520] = function(S)
        -- 0x00048520 LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x00048524 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048528 SUB
        S.R5 = BitAnd((S.R5 - S.R15), 0xFFFFFFFF)
        -- 0x0004852c SW
        S.mem[(S.R10 + (8))] = S.R5
        -- 0x00048530 JAL
        S.pc = 0x47c98
        return
end
EsoDoom.AotBlockInsnCounts[0x48520] = 5

EsoDoom.AotBlocks[0x48534] = function(S)
        -- 0x00048534 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048538 JAL
        S.pc = 0x47c98
        return
end
EsoDoom.AotBlockInsnCounts[0x48534] = 2

EsoDoom.AotBlocks[0x4853c] = function(S)
        -- 0x0004853c LW
        S.R11 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048540 SUB
        S.R12 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00048544 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48608 else S.pc = 0x48548 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4853c] = 3

EsoDoom.AotBlocks[0x48548] = function(S)
        -- 0x00048548 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x0004854c LW
        S.R13 = S.mem[(S.R15 + (100))] or 0
        -- 0x00048550 LW
        S.R12 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048554 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x00048558 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x0004855c ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00048560 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x00048564 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048568 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x0004856c SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048570 BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48548] = 11

EsoDoom.AotBlocks[0x48568] = function(S)
        -- 0x00048568 LW
        S.R15 = S.mem[(S.R28 + (28))] or 0
        -- 0x0004856c SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048570 BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48568] = 3

EsoDoom.AotBlocks[0x48574] = function(S)
        -- 0x00048574 SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x00048578 BEQ
        if S.R13 == S.R0 then S.pc = 0x482dc else S.pc = 0x4857c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48574] = 2

EsoDoom.AotBlocks[0x4857c] = function(S)
        -- 0x0004857c JAL
        S.pc = 0x47ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x4857c] = 1

EsoDoom.AotBlocks[0x48580] = function(S)
        -- 0x00048580 LW
        S.R11 = S.mem[(S.R15 + (68))] or 0
        -- 0x00048584 BNE
        if S.R17 ~= S.R0 then S.pc = 0x48688 else S.pc = 0x48588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48580] = 2

EsoDoom.AotBlocks[0x48588] = function(S)
        -- 0x00048588 LW
        S.R16 = S.mem[(S.R15 + (64))] or 0
        -- 0x0004858c SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x00048590 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4862c else S.pc = 0x48594 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48588] = 3

EsoDoom.AotBlocks[0x48594] = function(S)
        -- 0x00048594 LW
        S.R13 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048598 LW
        S.R14 = S.mem[(S.R15 + (104))] or 0
        -- 0x0004859c LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x000485a0 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000485a4 SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x000485a8 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x000485ac BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x485b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48594] = 7

EsoDoom.AotBlocks[0x485b0] = function(S)
        -- 0x000485b0 SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x000485b4 JAL
        S.pc = 0x47ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x485b0] = 2

EsoDoom.AotBlocks[0x485b8] = function(S)
        -- 0x000485b8 LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x000485bc SUB
        S.R15 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x000485c0 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x485c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x485b8] = 3

EsoDoom.AotBlocks[0x485c4] = function(S)
        -- 0x000485c4 SW
        S.mem[(S.R13 + (8))] = S.R15
        -- 0x000485c8 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000485cc JAL
        S.pc = 0x47ef0
        return
end
EsoDoom.AotBlockInsnCounts[0x485c4] = 3

EsoDoom.AotBlocks[0x485d0] = function(S)
        -- 0x000485d0 BEQ
        if S.R17 == S.R0 then S.pc = 0x482dc else S.pc = 0x485d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x485d0] = 1

EsoDoom.AotBlocks[0x485d4] = function(S)
        -- 0x000485d4 LUI
        S.R13 = 0x4cc000
        -- 0x000485d8 ADDI
        S.R13 = BitAnd((S.R13 + (-1764)), 0xFFFFFFFF)
        -- 0x000485dc LW
        S.R12 = S.mem[(S.R13 + (12))] or 0
        -- 0x000485e0 LW
        S.R11 = S.mem[(S.R15 + (152))] or 0
        -- 0x000485e4 ADDI
        S.R15 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000485e8 SW
        S.mem[(S.R13 + (12))] = S.R15
        -- 0x000485ec SUB
        S.R12 = BitAnd((S.R0 - S.R11), 0xFFFFFFFF)
        -- 0x000485f0 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x485f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x485d4] = 8

EsoDoom.AotBlocks[0x485f4] = function(S)
        -- 0x000485f4 SW
        S.mem[(S.R13 + (12))] = S.R12
        -- 0x000485f8 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000485fc JAL
        S.pc = 0x47ef0
        return
end
EsoDoom.AotBlockInsnCounts[0x485f4] = 3

EsoDoom.AotBlocks[0x48600] = function(S)
        -- 0x00048600 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048604 JAL
        S.pc = 0x484c0
        return
end
EsoDoom.AotBlockInsnCounts[0x48600] = 2

EsoDoom.AotBlocks[0x48608] = function(S)
        -- 0x00048608 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x0004860c LW
        S.R11 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048610 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048614 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x00048618 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x0004861c SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x00048620 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00048624 ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x00048628 JAL
        S.pc = 0x48568
        return
end
EsoDoom.AotBlockInsnCounts[0x48608] = 9

EsoDoom.AotBlocks[0x4862c] = function(S)
        -- 0x0004862c SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x00048630 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048634 LW
        S.R11 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048638 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004863c SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x00048640 BEQ
        if S.R17 == S.R0 then S.pc = 0x486d0 else S.pc = 0x48644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4862c] = 6

EsoDoom.AotBlocks[0x48630] = function(S)
        -- 0x00048630 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00048634 LW
        S.R11 = S.mem[(S.R15 + (104))] or 0
        -- 0x00048638 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x0004863c SW
        S.mem[(S.R10 + (8))] = S.R12
        -- 0x00048640 BEQ
        if S.R17 == S.R0 then S.pc = 0x486d0 else S.pc = 0x48644 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48630] = 5

EsoDoom.AotBlocks[0x48644] = function(S)
        -- 0x00048644 LW
        S.R17 = S.mem[(S.R15 + (112))] or 0
        -- 0x00048648 LW
        S.R16 = S.mem[(S.R15 + (108))] or 0
        -- 0x0004864c ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00048650 SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x00048654 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x486f4 else S.pc = 0x48658 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48644] = 5

EsoDoom.AotBlocks[0x48658] = function(S)
        -- 0x00048658 SW
        S.mem[(S.R10 + (8))] = S.R11
        -- 0x0004865c LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048660 LW
        S.R16 = S.mem[(S.R15 + (148))] or 0
        -- 0x00048664 LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x00048668 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004866c SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x00048670 ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00048674 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048678 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x0004867c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048680 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48658] = 11

EsoDoom.AotBlocks[0x4865c] = function(S)
        -- 0x0004865c LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048660 LW
        S.R16 = S.mem[(S.R15 + (148))] or 0
        -- 0x00048664 LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x00048668 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x0004866c SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x00048670 ADD
        S.R12 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x00048674 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x00048678 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x0004867c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048680 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4865c] = 10

EsoDoom.AotBlocks[0x48678] = function(S)
        -- 0x00048678 LW
        S.R15 = S.mem[(S.R16 + (32))] or 0
        -- 0x0004867c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048680 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48684 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48678] = 3

EsoDoom.AotBlocks[0x48684] = function(S)
        -- 0x00048684 JAL
        S.pc = 0x482d4
        return
end
EsoDoom.AotBlockInsnCounts[0x48684] = 1

EsoDoom.AotBlocks[0x48688] = function(S)
        -- 0x00048688 LW
        S.R6 = S.mem[(S.R15 + (72))] or 0
        -- 0x0004868c LW
        S.R16 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048690 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x00048694 SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x00048698 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4862c else S.pc = 0x4869c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48688] = 5

EsoDoom.AotBlocks[0x4869c] = function(S)
        -- 0x0004869c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000486a0 JAL
        S.pc = 0x48630
        return
end
EsoDoom.AotBlockInsnCounts[0x4869c] = 2

EsoDoom.AotBlocks[0x486a4] = function(S)
        -- 0x000486a4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000486a8 JAL
        S.pc = 0x484f4
        return
end
EsoDoom.AotBlockInsnCounts[0x486a4] = 2

EsoDoom.AotBlocks[0x486ac] = function(S)
        -- 0x000486ac BEQ
        if S.R16 == S.R0 then S.pc = 0x486fc else S.pc = 0x486b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x486ac] = 1

EsoDoom.AotBlocks[0x486b0] = function(S)
        -- 0x000486b0 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000486b4 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000486b8 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000486bc ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000486c0 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000486c4 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000486c8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x484dc else S.pc = 0x486cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x486b0] = 7

EsoDoom.AotBlocks[0x486b4] = function(S)
        -- 0x000486b4 LW
        S.R6 = S.mem[(S.R10 + (8))] or 0
        -- 0x000486b8 LW
        S.R12 = S.mem[(S.R15 + (100))] or 0
        -- 0x000486bc ADDI
        S.R28 = BitAnd((S.R15 + (80)), 0xFFFFFFFF)
        -- 0x000486c0 ADDI
        S.R6 = BitAnd((S.R6 + (1)), 0xFFFFFFFF)
        -- 0x000486c4 SW
        S.mem[(S.R10 + (8))] = S.R6
        -- 0x000486c8 BNE
        if S.R17 ~= S.R0 then S.pc = 0x484dc else S.pc = 0x486cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x486b4] = 6

EsoDoom.AotBlocks[0x486cc] = function(S)
        -- 0x000486cc JAL
        S.pc = 0x48568
        return
end
EsoDoom.AotBlockInsnCounts[0x486cc] = 1

EsoDoom.AotBlocks[0x486d0] = function(S)
        -- 0x000486d0 LW
        S.R15 = S.mem[(S.R15 + (108))] or 0
        -- 0x000486d4 SUB
        S.R11 = BitAnd((S.R11 - S.R15), 0xFFFFFFFF)
        -- 0x000486d8 BLT
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x486dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x486d0] = 3

EsoDoom.AotBlocks[0x486dc] = function(S)
        -- 0x000486dc SW
        S.mem[(S.R10 + (8))] = S.R11
        -- 0x000486e0 BEQ
        if S.R13 == S.R0 then S.pc = 0x482dc else S.pc = 0x486e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x486dc] = 2

EsoDoom.AotBlocks[0x486e4] = function(S)
        -- 0x000486e4 JAL
        S.pc = 0x47ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x486e4] = 1

EsoDoom.AotBlocks[0x486e8] = function(S)
        -- 0x000486e8 BEQ
        if S.R16 == S.R0 then S.pc = 0x4875c else S.pc = 0x486ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x486e8] = 1

EsoDoom.AotBlocks[0x486ec] = function(S)
        -- 0x000486ec ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000486f0 JAL
        S.pc = 0x486b4
        return
end
EsoDoom.AotBlockInsnCounts[0x486ec] = 2

EsoDoom.AotBlocks[0x486f4] = function(S)
        -- 0x000486f4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000486f8 JAL
        S.pc = 0x4865c
        return
end
EsoDoom.AotBlockInsnCounts[0x486f4] = 2

EsoDoom.AotBlocks[0x486fc] = function(S)
        -- 0x000486fc BEQ
        if S.R17 == S.R0 then S.pc = 0x482dc else S.pc = 0x48700 end
        return
end
EsoDoom.AotBlockInsnCounts[0x486fc] = 1

EsoDoom.AotBlocks[0x48700] = function(S)
        -- 0x00048700 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048704 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048708 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0004870c LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x00048710 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048714 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048718 JAL
        S.pc = 0x482c8
        return
end
EsoDoom.AotBlockInsnCounts[0x48700] = 7

EsoDoom.AotBlocks[0x48704] = function(S)
        -- 0x00048704 LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00048708 ADDI
        S.R17 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x0004870c LW
        S.R15 = S.mem[(S.R15 + (140))] or 0
        -- 0x00048710 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00048714 SW
        S.mem[(S.R10 + (12))] = S.R12
        -- 0x00048718 JAL
        S.pc = 0x482c8
        return
end
EsoDoom.AotBlockInsnCounts[0x48704] = 6

EsoDoom.AotBlocks[0x4871c] = function(S)
        -- 0x0004871c LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048720 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00048724 SUB
        S.R5 = BitAnd((S.R5 - S.R15), 0xFFFFFFFF)
        -- 0x00048728 SW
        S.mem[(S.R10 + (4))] = S.R5
        -- 0x0004872c JAL
        S.pc = 0x47c98
        return
end
EsoDoom.AotBlockInsnCounts[0x4871c] = 5

EsoDoom.AotBlocks[0x48730] = function(S)
        -- 0x00048730 SW
        S.mem[(S.R13 + (8))] = S.R11
        -- 0x00048734 LW
        S.R11 = S.mem[(S.R13 + (12))] or 0
        -- 0x00048738 LW
        S.R12 = S.mem[(S.R15 + (148))] or 0
        -- 0x0004873c LW
        S.R15 = S.mem[(S.R15 + (152))] or 0
        -- 0x00048740 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048744 SW
        S.mem[(S.R13 + (12))] = S.R11
        -- 0x00048748 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x0004874c BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48750 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48730] = 8

EsoDoom.AotBlocks[0x48750] = function(S)
        -- 0x00048750 SW
        S.mem[(S.R13 + (12))] = S.R15
        -- 0x00048754 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00048758 JAL
        S.pc = 0x47ef0
        return
end
EsoDoom.AotBlockInsnCounts[0x48750] = 3

EsoDoom.AotBlocks[0x4875c] = function(S)
        -- 0x0004875c BEQ
        if S.R17 == S.R0 then S.pc = 0x47ca0 else S.pc = 0x48760 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4875c] = 1

EsoDoom.AotBlocks[0x48760] = function(S)
        -- 0x00048760 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00048764 JAL
        S.pc = 0x48704
        return
end
EsoDoom.AotBlockInsnCounts[0x48760] = 2

EsoDoom.AotBlocks[0x48768] = function(S)
        -- 0x00048768 LW
        S.R15 = S.mem[(S.R15 + (64))] or 0
        -- 0x0004876c SUB
        S.R12 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00048770 BLT
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x47ca0 else S.pc = 0x48774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48768] = 3

EsoDoom.AotBlocks[0x48774] = function(S)
        -- 0x00048774 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00048778 BEQ
        if S.R13 == S.R0 then S.pc = 0x482dc else S.pc = 0x4877c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48774] = 2

EsoDoom.AotBlocks[0x4877c] = function(S)
        -- 0x0004877c JAL
        S.pc = 0x47ca0
        return
end
EsoDoom.AotBlockInsnCounts[0x4877c] = 1

EsoDoom.AotBlocks[0x48780] = function(S)
        -- 0x00048780 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048784 JAL
        S.pc = 0x48474
        return
end
EsoDoom.AotBlockInsnCounts[0x48780] = 2

EsoDoom.AotBlocks[0x48788] = function(S)
        -- 0x00048788 LW
        S.R11 = S.mem[(S.R15 + (72))] or 0
        -- 0x0004878c LW
        S.R16 = S.mem[(S.R15 + (64))] or 0
        -- 0x00048790 SUB
        S.R11 = BitAnd((S.R11 - S.R16), 0xFFFFFFFF)
        -- 0x00048794 BGE
        do local a = S.R12; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x487b4 else S.pc = 0x48798 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48788] = 4

EsoDoom.AotBlocks[0x48798] = function(S)
        -- 0x00048798 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004879c LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x000487a0 LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x000487a4 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000487a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000487ac SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x000487b0 JAL
        S.pc = 0x48678
        return
end
EsoDoom.AotBlockInsnCounts[0x48798] = 7

EsoDoom.AotBlocks[0x4879c] = function(S)
        -- 0x0004879c LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x000487a0 LW
        S.R12 = S.mem[(S.R15 + (144))] or 0
        -- 0x000487a4 ADDI
        S.R16 = BitAnd((S.R15 + (120)), 0xFFFFFFFF)
        -- 0x000487a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000487ac SW
        S.mem[(S.R10 + (12))] = S.R11
        -- 0x000487b0 JAL
        S.pc = 0x48678
        return
end
EsoDoom.AotBlockInsnCounts[0x4879c] = 6

EsoDoom.AotBlocks[0x487b4] = function(S)
        -- 0x000487b4 SW
        S.mem[(S.R10 + (4))] = S.R11
        -- 0x000487b8 JAL
        S.pc = 0x4879c
        return
end
EsoDoom.AotBlockInsnCounts[0x487b4] = 2

EsoDoom.AotBlocks[0x487bc] = function(S)
        -- 0x000487bc SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x000487c0 JAL
        S.pc = 0x482a0
        return
end
EsoDoom.AotBlockInsnCounts[0x487bc] = 2

EsoDoom.AotBlocks[0x487c4] = function(S)
        -- 0x000487c4 LW
        S.R14 = S.mem[(S.R3 + (652))] or 0
        -- 0x000487c8 LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x000487cc LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000487d0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000487d4 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x000487d8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000487dc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000487e0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000487e4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000487e8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000487ec ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000487f0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000487f4 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x000487f8 SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x000487fc SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x00048800 SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x00048804 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x00048808 SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x0004880c SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x00048810 SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x00048814 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x00048818 SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x0004881c SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x00048820 SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x00048824 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x00048828 JAL
        S.R1 = 0x4882c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x487c4] = 26

EsoDoom.AotBlocks[0x4882c] = function(S)
        -- 0x0004882c LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00048830 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00048834 BEQ
        if S.R14 == S.R15 then S.pc = 0x488e8 else S.pc = 0x48838 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4882c] = 3

EsoDoom.AotBlocks[0x48838] = function(S)
        -- 0x00048838 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004883c LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00048840 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x488e8 else S.pc = 0x48844 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48838] = 3

EsoDoom.AotBlocks[0x48844] = function(S)
        -- 0x00048844 LUI
        S.R9 = 0x7c000
        -- 0x00048848 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004884c ADDI
        S.R9 = BitAnd((S.R9 + (-1012)), 0xFFFFFFFF)
        -- 0x00048850 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00048854 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048858 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x488e8 else S.pc = 0x4885c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48844] = 6

EsoDoom.AotBlocks[0x4885c] = function(S)
        -- 0x0004885c LUI
        S.R19 = 0x7c000
        -- 0x00048860 ADDI
        S.R19 = BitAnd((S.R19 + (-1028)), 0xFFFFFFFF)
        -- 0x00048864 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048868 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004886c ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00048870 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048874 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00048878 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x0004887c ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00048880 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00048884 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048888 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x488b8 else S.pc = 0x4888c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4885c] = 12

EsoDoom.AotBlocks[0x4886c] = function(S)
        -- 0x0004886c ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00048870 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048874 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00048878 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x0004887c ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x00048880 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00048884 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048888 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x488b8 else S.pc = 0x4888c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4886c] = 8

EsoDoom.AotBlocks[0x4888c] = function(S)
        -- 0x0004888c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00048890 BGE
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x488e8 else S.pc = 0x48894 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4888c] = 2

EsoDoom.AotBlocks[0x48894] = function(S)
        -- 0x00048894 ADD
        S.R15 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x00048898 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004889c ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x000488a0 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x000488a4 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000488a8 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000488ac SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000488b0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000488b4 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4888c else S.pc = 0x488b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48894] = 9

EsoDoom.AotBlocks[0x488b8] = function(S)
        -- 0x000488b8 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x000488bc LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x000488c0 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x000488c4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000488c8 ADDI
        S.R18 = BitAnd((S.R18 + (56)), 0xFFFFFFFF)
        -- 0x000488cc JAL
        S.R1 = 0x488d0
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x488b8] = 6

EsoDoom.AotBlocks[0x488d0] = function(S)
        -- 0x000488d0 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000488d4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000488d8 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000488dc ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x000488e0 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000488e4 BLT
        do local a = S.R8; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4886c else S.pc = 0x488e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x488d0] = 6

EsoDoom.AotBlocks[0x488e8] = function(S)
        -- 0x000488e8 JAL
        S.R1 = 0x488ec
        S.pc = 0x4552c
        return
end
EsoDoom.AotBlockInsnCounts[0x488e8] = 1

EsoDoom.AotBlocks[0x488ec] = function(S)
        -- 0x000488ec LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x000488f0 LW
        S.R12 = S.mem[(S.R3 + (628))] or 0
        -- 0x000488f4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000488f8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000488fc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048900 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00048904 SLLI
        S.R14 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048908 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x0004890c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00048910 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048914 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048918 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x0004891c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048920 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00048924 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00048928 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004892c SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048930 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00048934 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00048938 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x0004893c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00048940 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048944 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048948 ADDI
        S.R15 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x0004894c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048950 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048954 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00048958 JAL
        S.R1 = 0x4895c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x488ec] = 28

EsoDoom.AotBlocks[0x4895c] = function(S)
        -- 0x0004895c LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x00048960 LW
        S.R12 = S.mem[(S.R3 + (620))] or 0
        -- 0x00048964 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048968 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004896c LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048970 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048974 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00048978 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004897c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00048980 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00048984 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048988 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004898c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00048990 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048994 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00048998 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004899c SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x000489a0 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x000489a4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000489a8 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000489ac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000489b0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000489b4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000489b8 ADDI
        S.R15 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x000489bc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000489c0 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000489c4 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000489c8 JAL
        S.R1 = 0x489cc
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4895c] = 28

EsoDoom.AotBlocks[0x489cc] = function(S)
        -- 0x000489cc LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x000489d0 LW
        S.R12 = S.mem[(S.R3 + (624))] or 0
        -- 0x000489d4 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000489d8 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000489dc LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000489e0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x000489e4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000489e8 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000489ec SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x000489f0 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x000489f4 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x000489f8 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000489fc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00048a00 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048a04 ADDI
        S.R15 = BitAnd((S.R15 + (32)), 0xFFFFFFFF)
        -- 0x00048a08 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048a0c SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048a10 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00048a14 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00048a18 SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00048a1c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00048a20 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00048a24 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048a28 ADDI
        S.R15 = BitAnd((S.R15 + (192)), 0xFFFFFFFF)
        -- 0x00048a2c SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048a30 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048a34 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00048a38 JAL
        S.R1 = 0x48a3c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x489cc] = 28

EsoDoom.AotBlocks[0x48a3c] = function(S)
        -- 0x00048a3c LW
        S.R15 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048a40 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49060 else S.pc = 0x48a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48a3c] = 2

EsoDoom.AotBlocks[0x48a44] = function(S)
        -- 0x00048a44 LW
        S.R15 = S.mem[(S.R3 + (628))] or 0
        -- 0x00048a48 LUI
        S.R12 = 0x4cc000
        -- 0x00048a4c LUI
        S.R13 = 0x4cc000
        -- 0x00048a50 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048a54 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048a58 LUI
        S.R14 = 0x4cc000
        -- 0x00048a5c SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x00048a60 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00048a64 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00048a68 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00048a6c LUI
        S.R15 = 0x4cc000
        -- 0x00048a70 LUI
        S.R23 = 0x498000
        -- 0x00048a74 LUI
        S.R24 = 0x4cc000
        -- 0x00048a78 ADDI
        S.R11 = BitAnd((S.R20 + (50)), 0xFFFFFFFF)
        -- 0x00048a7c ADDI
        S.R12 = BitAnd((S.R12 + (-1764)), 0xFFFFFFFF)
        -- 0x00048a80 ADDI
        S.R13 = BitAnd((S.R13 + (-1552)), 0xFFFFFFFF)
        -- 0x00048a84 ADDI
        S.R14 = BitAnd((S.R14 + (-1568)), 0xFFFFFFFF)
        -- 0x00048a88 ADDI
        S.R15 = BitAnd((S.R15 + (-1584)), 0xFFFFFFFF)
        -- 0x00048a8c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00048a90 ADDI
        S.R23 = BitAnd((S.R23 + (980)), 0xFFFFFFFF)
        -- 0x00048a94 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x00048a98 ADDI
        S.R24 = BitAnd((S.R24 + (-1652)), 0xFFFFFFFF)
        -- 0x00048a9c SW
        S.mem[(S.R2 + (28))] = S.R13
        -- 0x00048aa0 SW
        S.mem[(S.R2 + (32))] = S.R14
        -- 0x00048aa4 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x00048aa8 ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048aac ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048ab0 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x00048ab4 BEQ
        if S.R15 == S.R0 then S.pc = 0x48e88 else S.pc = 0x48ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48a44] = 29

EsoDoom.AotBlocks[0x48ab0] = function(S)
        -- 0x00048ab0 LW
        S.R15 = S.mem[(S.R23 + (0))] or 0
        -- 0x00048ab4 BEQ
        if S.R15 == S.R0 then S.pc = 0x48e88 else S.pc = 0x48ab8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ab0] = 2

EsoDoom.AotBlocks[0x48ab8] = function(S)
        -- 0x00048ab8 LW
        S.R13 = S.mem[(S.R3 + (588))] or 0
        -- 0x00048abc LW
        S.R12 = S.mem[(S.R24 + (0))] or 0
        -- 0x00048ac0 LW
        S.R14 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048ac4 LBU
        do local a = S.R13 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048ac8 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048acc LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048ad0 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048ad4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00048ad8 SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048adc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00048ae0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x00048ae4 ADD
        S.R8 = BitAnd((S.R8 + S.R13), 0xFFFFFFFF)
        -- 0x00048ae8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048aec SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 1), 0xFFFFFFFF)
        -- 0x00048af0 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x00048af4 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048af8 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00048afc SLLI
        S.R8 = BitAnd((S.R8 * 65536), 0xFFFFFFFF)
        -- 0x00048b00 SLTIU
        S.R15 = (S.R14 < 0x1) and 1 or 0
        -- 0x00048b04 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048b08 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 16), 0xFFFFFFFF)
        -- 0x00048b0c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048b10 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00048b14 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00048b18 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048b1c SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048b20 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00048b24 JAL
        S.R1 = 0x48b28
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48ab8] = 28

EsoDoom.AotBlocks[0x48b28] = function(S)
        -- 0x00048b28 LW
        S.R15 = S.mem[(S.R3 + (700))] or 0
        -- 0x00048b2c BEQ
        if S.R15 == S.R22 then S.pc = 0x48fb8 else S.pc = 0x48b30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b28] = 2

EsoDoom.AotBlocks[0x48b30] = function(S)
        -- 0x00048b30 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x00048b34 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048b38 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048b3c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048b40 ADDI
        S.R18 = BitAnd((S.R15 + (10)), 0xFFFFFFFF)
        -- 0x00048b44 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48c4c else S.pc = 0x48b48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b30] = 6

EsoDoom.AotBlocks[0x48b48] = function(S)
        -- 0x00048b48 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048b4c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048b50 LUI
        S.R9 = 0x4cc000
        -- 0x00048b54 ADDI
        S.R10 = BitAnd((S.R15 + (64)), 0xFFFFFFFF)
        -- 0x00048b58 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00048b5c LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00048b60 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048b64 SUB
        S.R20 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00048b68 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048b6c JAL
        S.R1 = 0x48b70
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48b48] = 10

EsoDoom.AotBlocks[0x48b70] = function(S)
        -- 0x00048b70 LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048b74 BEQ
        if S.R8 == S.R0 then S.pc = 0x48bdc else S.pc = 0x48b78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b70] = 2

EsoDoom.AotBlocks[0x48b78] = function(S)
        -- 0x00048b78 LUI
        S.R17 = 0x66666000
        -- 0x00048b7c ADDI
        S.R17 = BitAnd((S.R17 + (1639)), 0xFFFFFFFF)
        -- 0x00048b80 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048b84 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048b88 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048b8c SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048b90 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048b94 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048b98 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048b9c SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048ba0 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48b88 else S.pc = 0x48ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b78] = 11

EsoDoom.AotBlocks[0x48b88] = function(S)
        -- 0x00048b88 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048b8c SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048b90 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048b94 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048b98 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048b9c SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048ba0 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48b88 else S.pc = 0x48ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48b88] = 7

EsoDoom.AotBlocks[0x48ba4] = function(S)
        -- 0x00048ba4 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048ba8 BEQ
        if S.R8 == S.R15 then S.pc = 0x48c4c else S.pc = 0x48bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ba4] = 2

EsoDoom.AotBlocks[0x48bac] = function(S)
        -- 0x00048bac MULH
        do local a = S.R8; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048bb0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00048bb4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048bb8 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048bbc SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048bc0 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00048bc4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048bc8 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048bcc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048bd0 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048bd4 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048bd8 JAL
        S.pc = 0x48be4
        return
end
EsoDoom.AotBlockInsnCounts[0x48bac] = 12

EsoDoom.AotBlocks[0x48bdc] = function(S)
        -- 0x00048bdc ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00048be0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048be4 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048be8 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048bec LUI
        S.R19 = 0xccccd000
        -- 0x00048bf0 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048bf4 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048bf8 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048bfc SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048c00 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048c04 JAL
        S.pc = 0x48c38
        return
end
EsoDoom.AotBlockInsnCounts[0x48bdc] = 11

EsoDoom.AotBlocks[0x48be4] = function(S)
        -- 0x00048be4 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048be8 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048bec LUI
        S.R19 = 0xccccd000
        -- 0x00048bf0 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048bf4 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048bf8 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048bfc SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048c00 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048c04 JAL
        S.pc = 0x48c38
        return
end
EsoDoom.AotBlockInsnCounts[0x48be4] = 9

EsoDoom.AotBlocks[0x48c08] = function(S)
        -- 0x00048c08 MULHU
        S.R14 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048c0c ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00048c10 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048c14 MULHU
        S.R13 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048c18 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048c1c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048c20 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048c24 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048c28 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048c2c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048c30 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048c34 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048c38 SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048c3c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048c40 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048c44 JAL
        S.R1 = 0x48c48
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48c08] = 16

EsoDoom.AotBlocks[0x48c38] = function(S)
        -- 0x00048c38 SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048c3c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048c40 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048c44 JAL
        S.R1 = 0x48c48
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48c38] = 4

EsoDoom.AotBlocks[0x48c48] = function(S)
        -- 0x00048c48 BNE
        if S.R26 ~= S.R0 then S.pc = 0x48c08 else S.pc = 0x48c4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c48] = 1

EsoDoom.AotBlocks[0x48c4c] = function(S)
        -- 0x00048c4c LW
        S.R15 = S.mem[(S.R2 + (32))] or 0
        -- 0x00048c50 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048c54 LW
        S.R8 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048c58 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48d60 else S.pc = 0x48c5c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c4c] = 4

EsoDoom.AotBlocks[0x48c5c] = function(S)
        -- 0x00048c5c LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048c60 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048c64 LUI
        S.R9 = 0x4cc000
        -- 0x00048c68 ADDI
        S.R10 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x00048c6c LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00048c70 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00048c74 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048c78 SUB
        S.R20 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00048c7c ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048c80 JAL
        S.R1 = 0x48c84
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48c5c] = 10

EsoDoom.AotBlocks[0x48c84] = function(S)
        -- 0x00048c84 LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048c88 BEQ
        if S.R8 == S.R0 then S.pc = 0x48cf0 else S.pc = 0x48c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c84] = 2

EsoDoom.AotBlocks[0x48c8c] = function(S)
        -- 0x00048c8c LUI
        S.R17 = 0x66666000
        -- 0x00048c90 ADDI
        S.R17 = BitAnd((S.R17 + (1639)), 0xFFFFFFFF)
        -- 0x00048c94 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048c98 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048c9c MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048ca0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048ca4 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048ca8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048cac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048cb0 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048cb4 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48c9c else S.pc = 0x48cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c8c] = 11

EsoDoom.AotBlocks[0x48c9c] = function(S)
        -- 0x00048c9c MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048ca0 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048ca4 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048ca8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048cac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048cb0 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048cb4 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48c9c else S.pc = 0x48cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48c9c] = 7

EsoDoom.AotBlocks[0x48cb8] = function(S)
        -- 0x00048cb8 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048cbc BEQ
        if S.R8 == S.R15 then S.pc = 0x48d60 else S.pc = 0x48cc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48cb8] = 2

EsoDoom.AotBlocks[0x48cc0] = function(S)
        -- 0x00048cc0 MULH
        do local a = S.R8; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048cc4 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00048cc8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048ccc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048cd0 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048cd4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00048cd8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048cdc SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048ce0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048ce4 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048ce8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048cec JAL
        S.pc = 0x48cf8
        return
end
EsoDoom.AotBlockInsnCounts[0x48cc0] = 12

EsoDoom.AotBlocks[0x48cf0] = function(S)
        -- 0x00048cf0 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00048cf4 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048cf8 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048cfc LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048d00 LUI
        S.R19 = 0xccccd000
        -- 0x00048d04 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048d08 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048d0c SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048d10 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048d14 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048d18 JAL
        S.pc = 0x48d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x48cf0] = 11

EsoDoom.AotBlocks[0x48cf8] = function(S)
        -- 0x00048cf8 LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048cfc LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048d00 LUI
        S.R19 = 0xccccd000
        -- 0x00048d04 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048d08 OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048d0c SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048d10 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048d14 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048d18 JAL
        S.pc = 0x48d4c
        return
end
EsoDoom.AotBlockInsnCounts[0x48cf8] = 9

EsoDoom.AotBlocks[0x48d1c] = function(S)
        -- 0x00048d1c MULHU
        S.R14 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048d20 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00048d24 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048d28 MULHU
        S.R13 = math.floor((S.R8 * S.R19) / 0x100000000)
        -- 0x00048d2c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048d30 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048d34 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048d38 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048d3c SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00048d40 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048d44 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048d48 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048d4c SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048d50 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048d54 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048d58 JAL
        S.R1 = 0x48d5c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48d1c] = 16

EsoDoom.AotBlocks[0x48d4c] = function(S)
        -- 0x00048d4c SUB
        S.R20 = BitAnd((S.R20 - S.R27), 0xFFFFFFFF)
        -- 0x00048d50 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048d54 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048d58 JAL
        S.R1 = 0x48d5c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48d4c] = 4

EsoDoom.AotBlocks[0x48d5c] = function(S)
        -- 0x00048d5c BNE
        if S.R26 ~= S.R0 then S.pc = 0x48d1c else S.pc = 0x48d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48d5c] = 1

EsoDoom.AotBlocks[0x48d60] = function(S)
        -- 0x00048d60 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x00048d64 ADD
        S.R15 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048d68 LW
        S.R20 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048d6c BLT
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x48e74 else S.pc = 0x48d70 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48d60] = 4

EsoDoom.AotBlocks[0x48d70] = function(S)
        -- 0x00048d70 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048d74 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048d78 LUI
        S.R9 = 0x4cc000
        -- 0x00048d7c ADDI
        S.R10 = BitAnd((S.R15 + (192)), 0xFFFFFFFF)
        -- 0x00048d80 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00048d84 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00048d88 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048d8c SUB
        S.R8 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00048d90 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048d94 JAL
        S.R1 = 0x48d98
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48d70] = 10

EsoDoom.AotBlocks[0x48d98] = function(S)
        -- 0x00048d98 LW
        S.R6 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048d9c BEQ
        if S.R20 == S.R0 then S.pc = 0x48e04 else S.pc = 0x48da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48d98] = 2

EsoDoom.AotBlocks[0x48da0] = function(S)
        -- 0x00048da0 LUI
        S.R17 = 0x66666000
        -- 0x00048da4 ADDI
        S.R17 = BitAnd((S.R17 + (1639)), 0xFFFFFFFF)
        -- 0x00048da8 ADDI
        S.R13 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00048dac ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048db0 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048db4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048db8 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048dbc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048dc0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048dc4 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048dc8 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48db0 else S.pc = 0x48dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x48da0] = 11

EsoDoom.AotBlocks[0x48db0] = function(S)
        -- 0x00048db0 MULH
        do local a = S.R13; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048db4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00048db8 ADDI
        S.R26 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00048dbc ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x00048dc0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048dc4 SUB
        S.R13 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00048dc8 BNE
        if S.R15 ~= S.R12 then S.pc = 0x48db0 else S.pc = 0x48dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x48db0] = 7

EsoDoom.AotBlocks[0x48dcc] = function(S)
        -- 0x00048dcc ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00048dd0 BEQ
        if S.R20 == S.R15 then S.pc = 0x48e74 else S.pc = 0x48dd4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48dcc] = 2

EsoDoom.AotBlocks[0x48dd4] = function(S)
        -- 0x00048dd4 MULH
        do local a = S.R20; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048dd8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x00048ddc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00048de0 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00048de4 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048de8 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00048dec SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048df0 SUB
        S.R15 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00048df4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048df8 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048dfc LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048e00 JAL
        S.pc = 0x48e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x48dd4] = 12

EsoDoom.AotBlocks[0x48e04] = function(S)
        -- 0x00048e04 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00048e08 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048e0c LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e10 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e14 LUI
        S.R19 = 0xccccd000
        -- 0x00048e18 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048e1c OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048e20 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048e24 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048e28 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048e2c JAL
        S.pc = 0x48e60
        return
end
EsoDoom.AotBlockInsnCounts[0x48e04] = 11

EsoDoom.AotBlocks[0x48e0c] = function(S)
        -- 0x00048e0c LBU
        do local a = S.R6 + (1); local m = a % 4
          S.R27 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e10 LBU
        do local a = S.R6 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048e14 LUI
        S.R19 = 0xccccd000
        -- 0x00048e18 SLLI
        S.R27 = BitAnd((S.R27 * 256), 0xFFFFFFFF)
        -- 0x00048e1c OR
        S.R27 = BitAnd(EsoDoom.BitOr(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x00048e20 SLLI
        S.R27 = BitAnd((S.R27 * 65536), 0xFFFFFFFF)
        -- 0x00048e24 SRAI
        S.R27 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R27, 16), 0xFFFFFFFF)
        -- 0x00048e28 ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00048e2c JAL
        S.pc = 0x48e60
        return
end
EsoDoom.AotBlockInsnCounts[0x48e0c] = 9

EsoDoom.AotBlocks[0x48e30] = function(S)
        -- 0x00048e30 MULHU
        S.R14 = math.floor((S.R20 * S.R19) / 0x100000000)
        -- 0x00048e34 ADDI
        S.R26 = BitAnd((S.R26 + (-1)), 0xFFFFFFFF)
        -- 0x00048e38 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048e3c MULHU
        S.R13 = math.floor((S.R20 * S.R19) / 0x100000000)
        -- 0x00048e40 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048e44 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048e48 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048e4c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048e50 SUB
        S.R15 = BitAnd((S.R20 - S.R15), 0xFFFFFFFF)
        -- 0x00048e54 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048e58 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048e5c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048e60 SUB
        S.R8 = BitAnd((S.R8 - S.R27), 0xFFFFFFFF)
        -- 0x00048e64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048e68 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048e6c JAL
        S.R1 = 0x48e70
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48e30] = 16

EsoDoom.AotBlocks[0x48e60] = function(S)
        -- 0x00048e60 SUB
        S.R8 = BitAnd((S.R8 - S.R27), 0xFFFFFFFF)
        -- 0x00048e64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00048e68 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048e6c JAL
        S.R1 = 0x48e70
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48e60] = 4

EsoDoom.AotBlocks[0x48e70] = function(S)
        -- 0x00048e70 BNE
        if S.R26 ~= S.R0 then S.pc = 0x48e30 else S.pc = 0x48e74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48e70] = 1

EsoDoom.AotBlocks[0x48e74] = function(S)
        -- 0x00048e74 LW
        S.R15 = S.mem[(S.R3 + (564))] or 0
        -- 0x00048e78 BNE
        if S.R15 ~= S.R0 then S.pc = 0x48ee8 else S.pc = 0x48e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48e74] = 2

EsoDoom.AotBlocks[0x48e7c] = function(S)
        -- 0x00048e7c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048e80 ADDI
        S.R15 = BitAnd((S.R15 + (33)), 0xFFFFFFFF)
        -- 0x00048e84 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00048e88 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00048e8c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00048e90 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00048e94 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00048e98 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00048e9c ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00048ea0 ADD
        S.R24 = BitAnd((S.R24 + S.R15), 0xFFFFFFFF)
        -- 0x00048ea4 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048ea8 BNE
        if S.R22 ~= S.R15 then S.pc = 0x48ab0 else S.pc = 0x48eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x48e7c] = 12

EsoDoom.AotBlocks[0x48e88] = function(S)
        -- 0x00048e88 LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00048e8c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00048e90 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00048e94 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00048e98 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00048e9c ADD
        S.R23 = BitAnd((S.R23 + S.R15), 0xFFFFFFFF)
        -- 0x00048ea0 ADD
        S.R24 = BitAnd((S.R24 + S.R15), 0xFFFFFFFF)
        -- 0x00048ea4 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00048ea8 BNE
        if S.R22 ~= S.R15 then S.pc = 0x48ab0 else S.pc = 0x48eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x48e88] = 9

EsoDoom.AotBlocks[0x48eac] = function(S)
        -- 0x00048eac LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x00048eb0 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x00048eb4 LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x00048eb8 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x00048ebc LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x00048ec0 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x00048ec4 LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x00048ec8 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x00048ecc LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x00048ed0 LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x00048ed4 LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x00048ed8 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x00048edc LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x00048ee0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00048ee4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48eac] = 15

EsoDoom.AotBlocks[0x48ee8] = function(S)
        -- 0x00048ee8 LW
        S.R15 = S.mem[(S.R2 + (20))] or 0
        -- 0x00048eec LUI
        S.R9 = 0x4cc000
        -- 0x00048ef0 ADDI
        S.R9 = BitAnd((S.R9 + (-1636)), 0xFFFFFFFF)
        -- 0x00048ef4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048ef8 LW
        S.R10 = S.mem[(S.R9 + (0))] or 0
        -- 0x00048efc SW
        S.mem[(S.R2 + (40))] = S.R14
        -- 0x00048f00 BNE
        if S.R14 ~= S.R0 then S.pc = 0x48fec else S.pc = 0x48f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ee8] = 7

EsoDoom.AotBlocks[0x48f04] = function(S)
        -- 0x00048f04 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00048f08 ADDI
        S.R27 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048f0c ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048f10 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f14 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f18 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048f1c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048f20 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00048f24 ADDI
        S.R10 = BitAnd((S.R14 + (256)), 0xFFFFFFFF)
        -- 0x00048f28 SLLI
        S.R20 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048f2c LUI
        S.R8 = 0xccccd000
        -- 0x00048f30 SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00048f34 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00048f38 ADDI
        S.R8 = BitAnd((S.R8 + (-819)), 0xFFFFFFFF)
        -- 0x00048f3c ADDI
        S.R19 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00048f40 JAL
        S.pc = 0x48f78
        return
end
EsoDoom.AotBlockInsnCounts[0x48f04] = 16

EsoDoom.AotBlocks[0x48f10] = function(S)
        -- 0x00048f10 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f14 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048f18 LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048f1c SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00048f20 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00048f24 ADDI
        S.R10 = BitAnd((S.R14 + (256)), 0xFFFFFFFF)
        -- 0x00048f28 SLLI
        S.R20 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00048f2c LUI
        S.R8 = 0xccccd000
        -- 0x00048f30 SW
        S.mem[(S.R2 + (44))] = S.R10
        -- 0x00048f34 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x00048f38 ADDI
        S.R8 = BitAnd((S.R8 + (-819)), 0xFFFFFFFF)
        -- 0x00048f3c ADDI
        S.R19 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00048f40 JAL
        S.pc = 0x48f78
        return
end
EsoDoom.AotBlockInsnCounts[0x48f10] = 13

EsoDoom.AotBlocks[0x48f44] = function(S)
        -- 0x00048f44 MULHU
        S.R14 = math.floor((S.R27 * S.R8) / 0x100000000)
        -- 0x00048f48 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048f4c ADDI
        S.R19 = BitAnd((S.R19 + (-1)), 0xFFFFFFFF)
        -- 0x00048f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00048f54 MULHU
        S.R13 = math.floor((S.R27 * S.R8) / 0x100000000)
        -- 0x00048f58 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00048f5c SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00048f60 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00048f64 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00048f68 SUB
        S.R15 = BitAnd((S.R27 - S.R15), 0xFFFFFFFF)
        -- 0x00048f6c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00048f70 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00048f74 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00048f78 SUB
        S.R10 = BitAnd((S.R10 - S.R20), 0xFFFFFFFF)
        -- 0x00048f7c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048f80 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x00048f84 JAL
        S.R1 = 0x48f88
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48f44] = 17

EsoDoom.AotBlocks[0x48f78] = function(S)
        -- 0x00048f78 SUB
        S.R10 = BitAnd((S.R10 - S.R20), 0xFFFFFFFF)
        -- 0x00048f7c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048f80 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x00048f84 JAL
        S.R1 = 0x48f88
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48f78] = 4

EsoDoom.AotBlocks[0x48f88] = function(S)
        -- 0x00048f88 BNE
        if S.R19 ~= S.R0 then S.pc = 0x48f44 else S.pc = 0x48f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f88] = 1

EsoDoom.AotBlocks[0x48f8c] = function(S)
        -- 0x00048f8c LW
        S.R15 = S.mem[(S.R2 + (40))] or 0
        -- 0x00048f90 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x48e7c else S.pc = 0x48f94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x48f8c] = 2

EsoDoom.AotBlocks[0x48f94] = function(S)
        -- 0x00048f94 MUL
        do local a = S.R20; local b = S.R26
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R19 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00048f98 LW
        S.R15 = S.mem[(S.R2 + (44))] or 0
        -- 0x00048f9c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00048fa0 SUB
        S.R10 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x00048fa4 LW
        S.R12 = S.mem[(S.R3 + (644))] or 0
        -- 0x00048fa8 SUB
        S.R10 = BitAnd((S.R10 - S.R19), 0xFFFFFFFF)
        -- 0x00048fac ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x00048fb0 JAL
        S.R1 = 0x48fb4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48f94] = 8

EsoDoom.AotBlocks[0x48fb4] = function(S)
        -- 0x00048fb4 JAL
        S.pc = 0x48e7c
        return
end
EsoDoom.AotBlockInsnCounts[0x48fb4] = 1

EsoDoom.AotBlocks[0x48fb8] = function(S)
        -- 0x00048fb8 LW
        S.R15 = S.mem[(S.R24 + (0))] or 0
        -- 0x00048fbc LW
        S.R12 = S.mem[(S.R3 + (588))] or 0
        -- 0x00048fc0 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048fc4 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00048fc8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00048fcc SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00048fd0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00048fd4 LW
        S.R15 = S.mem[(S.R2 + (16))] or 0
        -- 0x00048fd8 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00048fdc SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00048fe0 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00048fe4 JAL
        S.R1 = 0x48fe8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x48fb8] = 12

EsoDoom.AotBlocks[0x48fe8] = function(S)
        -- 0x00048fe8 JAL
        S.pc = 0x48b30
        return
end
EsoDoom.AotBlockInsnCounts[0x48fe8] = 1

EsoDoom.AotBlocks[0x48fec] = function(S)
        -- 0x00048fec LUI
        S.R11 = 0x66666000
        -- 0x00048ff0 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x00048ff4 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00048ff8 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048ffc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049000 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049004 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00049008 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0004900c SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00049010 BNE
        if S.R15 ~= S.R13 then S.pc = 0x48ff8 else S.pc = 0x49014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48fec] = 10

EsoDoom.AotBlocks[0x48ff8] = function(S)
        -- 0x00048ff8 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00048ffc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049000 ADDI
        S.R26 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049004 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00049008 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x0004900c SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00049010 BNE
        if S.R15 ~= S.R13 then S.pc = 0x48ff8 else S.pc = 0x49014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x48ff8] = 7

EsoDoom.AotBlocks[0x49014] = function(S)
        -- 0x00049014 LW
        S.R15 = S.mem[(S.R2 + (40))] or 0
        -- 0x00049018 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004901c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49024 else S.pc = 0x49020 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49014] = 3

EsoDoom.AotBlocks[0x49020] = function(S)
        -- 0x00049020 SUB
        S.R14 = BitAnd((S.R0 - S.R15), 0xFFFFFFFF)
        -- 0x00049024 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00049028 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004902c BEQ
        if S.R14 == S.R15 then S.pc = 0x48e7c else S.pc = 0x49030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49020] = 4

EsoDoom.AotBlocks[0x49024] = function(S)
        -- 0x00049024 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00049028 ADDI
        S.R27 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004902c BEQ
        if S.R14 == S.R15 then S.pc = 0x48e7c else S.pc = 0x49030 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49024] = 3

EsoDoom.AotBlocks[0x49030] = function(S)
        -- 0x00049030 LUI
        S.R13 = 0xccccd000
        -- 0x00049034 ADDI
        S.R13 = BitAnd((S.R13 + (-819)), 0xFFFFFFFF)
        -- 0x00049038 MULHU
        S.R13 = math.floor((S.R14 * S.R13) / 0x100000000)
        -- 0x0004903c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x00049040 SLLI
        S.R15 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00049044 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00049048 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004904c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00049050 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049054 ADD
        S.R15 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00049058 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004905c JAL
        S.pc = 0x48f10
        return
end
EsoDoom.AotBlockInsnCounts[0x49030] = 12

EsoDoom.AotBlocks[0x49060] = function(S)
        -- 0x00049060 LW
        S.R14 = S.mem[(S.R3 + (588))] or 0
        -- 0x00049064 LW
        S.R12 = S.mem[(S.R3 + (616))] or 0
        -- 0x00049068 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004906c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049070 LBU
        do local a = S.R12 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049074 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00049078 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004907c SLLI
        S.R13 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00049080 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049084 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00049088 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 15), 0xFFFFFFFF)
        -- 0x0004908c ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00049090 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00049094 SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00049098 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x0004909c ADDI
        S.R15 = BitAnd((S.R15 + (288)), 0xFFFFFFFF)
        -- 0x000490a0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000490a4 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000490a8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000490ac SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000490b0 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000490b4 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000490b8 JAL
        S.R1 = 0x490bc
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49060] = 23

EsoDoom.AotBlocks[0x490bc] = function(S)
        -- 0x000490bc JAL
        S.pc = 0x48a44
        return
end
EsoDoom.AotBlockInsnCounts[0x490bc] = 1

EsoDoom.AotBlocks[0x490c0] = function(S)
        -- 0x000490c0 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x000490c4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000490c8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000490cc ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000490d0 BEQ
        if S.R14 == S.R15 then S.pc = 0x490e4 else S.pc = 0x490d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490c0] = 5

EsoDoom.AotBlocks[0x490d4] = function(S)
        -- 0x000490d4 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x000490d8 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x000490dc BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x490e4 else S.pc = 0x490e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x490d4] = 3

EsoDoom.AotBlocks[0x490e0] = function(S)
        -- 0x000490e0 JAL
        S.R1 = 0x490e4
        S.pc = 0x4468c
        return
end
EsoDoom.AotBlockInsnCounts[0x490e0] = 1

EsoDoom.AotBlocks[0x490e4] = function(S)
        -- 0x000490e4 LW
        S.R11 = S.mem[(S.R3 + (704))] or 0
        -- 0x000490e8 LW
        S.R15 = S.mem[(S.R3 + (556))] or 0
        -- 0x000490ec BEQ
        if S.R11 == S.R0 then S.pc = 0x491b4 else S.pc = 0x490f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490e4] = 3

EsoDoom.AotBlocks[0x490f0] = function(S)
        -- 0x000490f0 ADDI
        S.R11 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000490f4 BEQ
        if S.R15 == S.R11 then S.pc = 0x49200 else S.pc = 0x490f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490f0] = 2

EsoDoom.AotBlocks[0x490f8] = function(S)
        -- 0x000490f8 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x000490fc LW
        S.R13 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049100 SW
        S.mem[(S.R3 + (556))] = S.R11
        -- 0x00049104 LW
        S.R15 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049108 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0004910c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00049110 SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00049114 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049118 LW
        S.R14 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004911c ADDI
        S.R16 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00049120 MUL
        do local a = S.R14; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049124 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049128 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004912c LW
        S.R13 = S.mem[(S.R15 + (12))] or 0
        -- 0x00049130 LW
        S.R5 = S.mem[(S.R11 + (20))] or 0
        -- 0x00049134 LW
        S.R7 = S.mem[(S.R11 + (16))] or 0
        -- 0x00049138 LW
        S.R30 = S.mem[(S.R11 + (24))] or 0
        -- 0x0004913c LW
        S.R10 = S.mem[(S.R15 + (16))] or 0
        -- 0x00049140 LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x00049144 LUI
        S.R15 = 0xea0ea000
        -- 0x00049148 DIV
        do local a = S.R14; local b = S.R5; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x0004914c ADDI
        S.R15 = BitAnd((S.R15 + (235)), 0xFFFFFFFF)
        -- 0x00049150 LUI
        S.R29 = 0x4cc000
        -- 0x00049154 SRAI
        S.R28 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00049158 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004915c LUI
        S.R31 = 0x4cc000
        -- 0x00049160 MUL
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049164 SW
        S.mem[(S.R29 + (-1568))] = S.R14
        -- 0x00049168 MUL
        do local a = S.R13; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004916c LUI
        S.R16 = 0x4cc000
        -- 0x00049170 DIV
        do local a = S.R12; local b = S.R7; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R12 = r end
        -- 0x00049174 DIV
        do local a = S.R13; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00049178 SW
        S.mem[(S.R31 + (-1552))] = S.R12
        -- 0x0004917c MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00049180 SW
        S.mem[(S.R16 + (-1584))] = S.R13
        -- 0x00049184 MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049188 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004918c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x00049190 SUB
        S.R14 = BitAnd((S.R14 - S.R28), 0xFFFFFFFF)
        -- 0x00049194 SW
        S.mem[(S.R3 + (676))] = S.R14
        -- 0x00049198 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004919c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x000491a0 SUB
        S.R15 = BitAnd((S.R15 - S.R17), 0xFFFFFFFF)
        -- 0x000491a4 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x000491a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000491ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000491b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x490f8] = 47

EsoDoom.AotBlocks[0x491a4] = function(S)
        -- 0x000491a4 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x000491a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000491ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000491b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x491a4] = 4

EsoDoom.AotBlocks[0x491a8] = function(S)
        -- 0x000491a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000491ac ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000491b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x491a8] = 3

EsoDoom.AotBlocks[0x491b4] = function(S)
        -- 0x000491b4 ADDI
        S.R13 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000491b8 BLTU
        if S.R13 < S.R15 then S.pc = 0x491d4 else S.pc = 0x491bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x491b4] = 2

EsoDoom.AotBlocks[0x491bc] = function(S)
        -- 0x000491bc LUI
        S.R12 = 0x7c000
        -- 0x000491c0 ADDI
        S.R12 = BitAnd((S.R12 + (-1072)), 0xFFFFFFFF)
        -- 0x000491c4 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000491c8 ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000491cc LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x000491d0 JALR
        do local t = S.R13 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x491bc] = 6

EsoDoom.AotBlocks[0x491d4] = function(S)
        -- 0x000491d4 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000491d8 BEQ
        if S.R13 == S.R0 then S.pc = 0x491a8 else S.pc = 0x491dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x491d4] = 2

EsoDoom.AotBlocks[0x491dc] = function(S)
        -- 0x000491dc LW
        S.R13 = S.mem[(S.R3 + (668))] or 0
        -- 0x000491e0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000491e4 SW
        S.mem[(S.R3 + (668))] = S.R13
        -- 0x000491e8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x491a8 else S.pc = 0x491ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x491dc] = 4

EsoDoom.AotBlocks[0x491ec] = function(S)
        -- 0x000491ec ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000491f0 ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x000491f4 SW
        S.mem[(S.R3 + (556))] = S.R15
        -- 0x000491f8 SW
        S.mem[(S.R3 + (668))] = S.R13
        -- 0x000491fc JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x491ec] = 5

EsoDoom.AotBlocks[0x49200] = function(S)
        -- 0x00049200 LW
        S.R12 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049204 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049208 BNE
        if S.R12 ~= S.R14 then S.pc = 0x493d8 else S.pc = 0x4920c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49200] = 3

EsoDoom.AotBlocks[0x4920c] = function(S)
        -- 0x0004920c SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049210 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049214 SW
        S.mem[(S.R3 + (696))] = S.R12
        -- 0x00049218 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x0004921c JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4920c] = 5

EsoDoom.AotBlocks[0x49220] = function(S)
        -- 0x00049220 LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049224 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049228 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004922c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00049230 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00049234 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00049238 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004923c ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00049240 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049244 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049248 LUI
        S.R12 = 0x4cc000
        -- 0x0004924c LW
        S.R13 = S.mem[(S.R12 + (-1552))] or 0
        -- 0x00049250 LW
        S.R11 = S.mem[(S.R11 + (16))] or 0
        -- 0x00049254 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x00049258 SW
        S.mem[(S.R12 + (-1552))] = S.R13
        -- 0x0004925c DIV
        do local a = S.R15; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00049260 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x49264 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49220] = 17

EsoDoom.AotBlocks[0x49264] = function(S)
        -- 0x00049264 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00049268 SW
        S.mem[(S.R12 + (-1552))] = S.R15
        -- 0x0004926c SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x00049270 JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x49264] = 4

EsoDoom.AotBlocks[0x49274] = function(S)
        -- 0x00049274 LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049278 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x0004927c SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00049280 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00049284 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00049288 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004928c LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00049290 LUI
        S.R15 = 0xea0ea000
        -- 0x00049294 ADDI
        S.R15 = BitAnd((S.R15 + (235)), 0xFFFFFFFF)
        -- 0x00049298 MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R13 = math.floor(p / 0x100000000) end
        -- 0x0004929c LW
        S.R12 = S.mem[(S.R3 + (676))] or 0
        -- 0x000492a0 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000492a4 ADDI
        S.R12 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000492a8 SW
        S.mem[(S.R3 + (676))] = S.R12
        -- 0x000492ac ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x000492b0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 5), 0xFFFFFFFF)
        -- 0x000492b4 SUB
        S.R13 = BitAnd((S.R13 - S.R16), 0xFFFFFFFF)
        -- 0x000492b8 BLT
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x493a4 else S.pc = 0x492bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49274] = 18

EsoDoom.AotBlocks[0x492bc] = function(S)
        -- 0x000492bc LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x000492c0 LW
        S.R12 = S.mem[(S.R3 + (672))] or 0
        -- 0x000492c4 LW
        S.R11 = S.mem[(S.R11 + (32))] or 0
        -- 0x000492c8 SW
        S.mem[(S.R3 + (676))] = S.R13
        -- 0x000492cc ADDI
        S.R13 = BitAnd((S.R12 + (3)), 0xFFFFFFFF)
        -- 0x000492d0 MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000492d4 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000492d8 SW
        S.mem[(S.R3 + (672))] = S.R13
        -- 0x000492dc ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x000492e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x000492e4 SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x000492e8 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x492ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x492bc] = 12

EsoDoom.AotBlocks[0x492ec] = function(S)
        -- 0x000492ec ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000492f0 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x000492f4 SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x000492f8 JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x492ec] = 4

EsoDoom.AotBlocks[0x492fc] = function(S)
        -- 0x000492fc LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049300 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049304 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00049308 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004930c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00049310 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00049314 LW
        S.R15 = S.mem[(S.R15 + (8))] or 0
        -- 0x00049318 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x0004931c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049320 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049324 LUI
        S.R12 = 0x4cc000
        -- 0x00049328 LW
        S.R13 = S.mem[(S.R12 + (-1568))] or 0
        -- 0x0004932c LW
        S.R11 = S.mem[(S.R11 + (20))] or 0
        -- 0x00049330 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x00049334 SW
        S.mem[(S.R12 + (-1568))] = S.R13
        -- 0x00049338 DIV
        do local a = S.R15; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0004933c BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x49340 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x492fc] = 17

EsoDoom.AotBlocks[0x49340] = function(S)
        -- 0x00049340 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00049344 SW
        S.mem[(S.R12 + (-1568))] = S.R15
        -- 0x00049348 SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x0004934c JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x49340] = 4

EsoDoom.AotBlocks[0x49350] = function(S)
        -- 0x00049350 LW
        S.R12 = S.mem[(S.R3 + (700))] or 0
        -- 0x00049354 LW
        S.R13 = S.mem[(S.R3 + (688))] or 0
        -- 0x00049358 SLLI
        S.R15 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004935c ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00049360 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00049364 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00049368 LW
        S.R15 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004936c ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00049370 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00049374 LW
        S.R11 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049378 LUI
        S.R12 = 0x4cc000
        -- 0x0004937c LW
        S.R13 = S.mem[(S.R12 + (-1584))] or 0
        -- 0x00049380 LW
        S.R11 = S.mem[(S.R11 + (24))] or 0
        -- 0x00049384 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x00049388 SW
        S.mem[(S.R12 + (-1584))] = S.R13
        -- 0x0004938c DIV
        do local a = S.R15; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00049390 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x49394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49350] = 17

EsoDoom.AotBlocks[0x49380] = function(S)
        -- 0x00049380 LW
        S.R11 = S.mem[(S.R11 + (24))] or 0
        -- 0x00049384 ADDI
        S.R13 = BitAnd((S.R13 + (2)), 0xFFFFFFFF)
        -- 0x00049388 SW
        S.mem[(S.R12 + (-1584))] = S.R13
        -- 0x0004938c DIV
        do local a = S.R15; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00049390 BLT
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x49394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49380] = 5

EsoDoom.AotBlocks[0x49394] = function(S)
        -- 0x00049394 ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00049398 SW
        S.mem[(S.R12 + (-1584))] = S.R15
        -- 0x0004939c SW
        S.mem[(S.R3 + (556))] = S.R13
        -- 0x000493a0 JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x49394] = 4

EsoDoom.AotBlocks[0x493a4] = function(S)
        -- 0x000493a4 LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x000493a8 LW
        S.R14 = S.mem[(S.R3 + (672))] or 0
        -- 0x000493ac LW
        S.R13 = S.mem[(S.R13 + (32))] or 0
        -- 0x000493b0 ADDI
        S.R14 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x000493b4 MULH
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000493b8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000493bc SW
        S.mem[(S.R3 + (672))] = S.R14
        -- 0x000493c0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000493c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 5), 0xFFFFFFFF)
        -- 0x000493c8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x000493cc BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x493d0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493a4] = 11

EsoDoom.AotBlocks[0x493d0] = function(S)
        -- 0x000493d0 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x000493d4 JAL
        S.pc = 0x491a8
        return
end
EsoDoom.AotBlockInsnCounts[0x493d0] = 2

EsoDoom.AotBlocks[0x493d8] = function(S)
        -- 0x000493d8 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x000493dc SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x000493e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000493e4 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000493e8 ADDI
        S.R12 = BitAnd((S.R0 + (140)), 0xFFFFFFFF)
        -- 0x000493ec SW
        S.mem[(S.R3 + (696))] = S.R10
        -- 0x000493f0 SW
        S.mem[(S.R3 + (684))] = S.R12
        -- 0x000493f4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x491a8 else S.pc = 0x493f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x493d8] = 8

EsoDoom.AotBlocks[0x493f8] = function(S)
        -- 0x000493f8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000493fc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049400 JAL
        S.pc = 0x44558
        return
end
EsoDoom.AotBlockInsnCounts[0x493f8] = 3

EsoDoom.AotBlocks[0x49404] = function(S)
        -- 0x00049404 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00049408 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004940c LUI
        S.R8 = 0x4cc000
        -- 0x00049410 ADDI
        S.R8 = BitAnd((S.R8 + (-1636)), 0xFFFFFFFF)
        -- 0x00049414 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00049418 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004941c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00049420 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00049424 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00049428 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004942c SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00049430 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00049434 SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00049438 LW
        S.R12 = S.mem[(S.R3 + (576))] or 0
        -- 0x0004943c LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049440 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049444 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049448 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x0004944c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00049450 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00049454 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00049458 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004945c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00049460 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00049464 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049468 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004946c JAL
        S.R1 = 0x49470
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49404] = 27

EsoDoom.AotBlocks[0x49470] = function(S)
        -- 0x00049470 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049474 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049478 SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 1), 0xFFFFFFFF)
        -- 0x0004947c BEQ
        if S.R14 == S.R15 then S.pc = 0x49530 else S.pc = 0x49480 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49470] = 4

EsoDoom.AotBlocks[0x49480] = function(S)
        -- 0x00049480 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049484 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x00049488 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49530 else S.pc = 0x4948c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49480] = 3

EsoDoom.AotBlocks[0x4948c] = function(S)
        -- 0x0004948c LUI
        S.R20 = 0x7c000
        -- 0x00049490 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00049494 ADDI
        S.R20 = BitAnd((S.R20 + (-1012)), 0xFFFFFFFF)
        -- 0x00049498 ADD
        S.R15 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x0004949c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000494a0 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49530 else S.pc = 0x494a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4948c] = 6

EsoDoom.AotBlocks[0x494a4] = function(S)
        -- 0x000494a4 LUI
        S.R22 = 0x7c000
        -- 0x000494a8 ADDI
        S.R22 = BitAnd((S.R22 + (-1028)), 0xFFFFFFFF)
        -- 0x000494ac ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000494b0 ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000494b4 ADD
        S.R15 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000494b8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000494bc ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000494c0 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000494c4 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000494c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000494cc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000494d0 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49500 else S.pc = 0x494d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x494a4] = 12

EsoDoom.AotBlocks[0x494b4] = function(S)
        -- 0x000494b4 ADD
        S.R15 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000494b8 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000494bc ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000494c0 LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000494c4 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000494c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000494cc ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000494d0 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49500 else S.pc = 0x494d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x494b4] = 8

EsoDoom.AotBlocks[0x494d4] = function(S)
        -- 0x000494d4 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000494d8 BGE
        do local a = S.R19; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49530 else S.pc = 0x494dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x494d4] = 2

EsoDoom.AotBlocks[0x494dc] = function(S)
        -- 0x000494dc ADD
        S.R15 = BitAnd((S.R22 + S.R13), 0xFFFFFFFF)
        -- 0x000494e0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x000494e4 ADDI
        S.R21 = BitAnd((S.R21 + (56)), 0xFFFFFFFF)
        -- 0x000494e8 ADD
        S.R15 = BitAnd((S.R15 + S.R21), 0xFFFFFFFF)
        -- 0x000494ec LW
        S.R12 = S.mem[(S.R15 + (48))] or 0
        -- 0x000494f0 ADDI
        S.R14 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000494f4 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000494f8 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000494fc BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x494d4 else S.pc = 0x49500 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x494dc] = 9

EsoDoom.AotBlocks[0x49500] = function(S)
        -- 0x00049500 LW
        S.R11 = S.mem[(S.R15 + (16))] or 0
        -- 0x00049504 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00049508 LW
        S.R12 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004950c ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x00049510 ADDI
        S.R21 = BitAnd((S.R21 + (56)), 0xFFFFFFFF)
        -- 0x00049514 JAL
        S.R1 = 0x49518
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49500] = 6

EsoDoom.AotBlocks[0x49518] = function(S)
        -- 0x00049518 LW
        S.R15 = S.mem[(S.R3 + (692))] or 0
        -- 0x0004951c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049520 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00049524 ADD
        S.R15 = BitAnd((S.R20 + S.R13), 0xFFFFFFFF)
        -- 0x00049528 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004952c BLT
        do local a = S.R19; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x494b4 else S.pc = 0x49530 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49518] = 6

EsoDoom.AotBlocks[0x49530] = function(S)
        -- 0x00049530 JAL
        S.R1 = 0x49534
        S.pc = 0x4552c
        return
end
EsoDoom.AotBlockInsnCounts[0x49530] = 1

EsoDoom.AotBlocks[0x49534] = function(S)
        -- 0x00049534 LW
        S.R12 = S.mem[(S.R3 + (628))] or 0
        -- 0x00049538 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x0004953c ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00049540 JAL
        S.R1 = 0x49544
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49534] = 4

EsoDoom.AotBlocks[0x49544] = function(S)
        -- 0x00049544 LUI
        S.R15 = 0x4cc000
        -- 0x00049548 LW
        S.R19 = S.mem[(S.R15 + (-1552))] or 0
        -- 0x0004954c BLT
        do local a = S.R19; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x495dc else S.pc = 0x49550 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49544] = 3

EsoDoom.AotBlocks[0x49550] = function(S)
        -- 0x00049550 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00049554 ADDI
        S.R10 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049558 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x0004955c JAL
        S.R1 = 0x49560
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49550] = 4

EsoDoom.AotBlocks[0x49560] = function(S)
        -- 0x00049560 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00049564 BNE
        if S.R19 ~= S.R0 then S.pc = 0x49864 else S.pc = 0x49568 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49560] = 2

EsoDoom.AotBlocks[0x49568] = function(S)
        -- 0x00049568 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004956c ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049570 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049574 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049578 LUI
        S.R20 = 0xccccd000
        -- 0x0004957c SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x00049580 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x00049584 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00049588 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x0004958c ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x00049590 ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049594 JAL
        S.pc = 0x495c8
        return
end
EsoDoom.AotBlockInsnCounts[0x49568] = 12

EsoDoom.AotBlocks[0x49570] = function(S)
        -- 0x00049570 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049574 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049578 LUI
        S.R20 = 0xccccd000
        -- 0x0004957c SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x00049580 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x00049584 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x00049588 SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x0004958c ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x00049590 ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049594 JAL
        S.pc = 0x495c8
        return
end
EsoDoom.AotBlockInsnCounts[0x49570] = 10

EsoDoom.AotBlocks[0x49598] = function(S)
        -- 0x00049598 MULHU
        S.R19 = math.floor((S.R19 * S.R20) / 0x100000000)
        -- 0x0004959c ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x000495a0 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R19, 3), 0xFFFFFFFF)
        -- 0x000495a4 MULHU
        S.R14 = math.floor((S.R19 * S.R20) / 0x100000000)
        -- 0x000495a8 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x000495ac SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000495b0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000495b4 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000495b8 SUB
        S.R15 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x000495bc SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000495c0 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000495c4 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000495c8 SUB
        S.R23 = BitAnd((S.R23 - S.R21), 0xFFFFFFFF)
        -- 0x000495cc ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000495d0 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000495d4 JAL
        S.R1 = 0x495d8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49598] = 16

EsoDoom.AotBlocks[0x495c8] = function(S)
        -- 0x000495c8 SUB
        S.R23 = BitAnd((S.R23 - S.R21), 0xFFFFFFFF)
        -- 0x000495cc ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000495d0 ADDI
        S.R11 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000495d4 JAL
        S.R1 = 0x495d8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x495c8] = 4

EsoDoom.AotBlocks[0x495d8] = function(S)
        -- 0x000495d8 BNE
        if S.R22 ~= S.R0 then S.pc = 0x49598 else S.pc = 0x495dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x495d8] = 1

EsoDoom.AotBlocks[0x495dc] = function(S)
        -- 0x000495dc LW
        S.R12 = S.mem[(S.R3 + (620))] or 0
        -- 0x000495e0 ADDI
        S.R21 = BitAnd((S.R18 + (50)), 0xFFFFFFFF)
        -- 0x000495e4 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000495e8 ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000495ec JAL
        S.R1 = 0x495f0
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x495dc] = 5

EsoDoom.AotBlocks[0x495f0] = function(S)
        -- 0x000495f0 LUI
        S.R15 = 0x4cc000
        -- 0x000495f4 LW
        S.R22 = S.mem[(S.R15 + (-1568))] or 0
        -- 0x000495f8 BLT
        do local a = S.R22; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49690 else S.pc = 0x495fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x495f0] = 3

EsoDoom.AotBlocks[0x495fc] = function(S)
        -- 0x000495fc LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x00049600 ADDI
        S.R10 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049604 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00049608 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0004960c JAL
        S.R1 = 0x49610
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x495fc] = 5

EsoDoom.AotBlocks[0x49610] = function(S)
        -- 0x00049610 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x00049614 BNE
        if S.R22 ~= S.R0 then S.pc = 0x49800 else S.pc = 0x49618 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49610] = 2

EsoDoom.AotBlocks[0x49618] = function(S)
        -- 0x00049618 ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004961c ADDI
        S.R24 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049620 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049624 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049628 LUI
        S.R19 = 0xccccd000
        -- 0x0004962c SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x00049630 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00049634 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00049638 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0004963c ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00049640 ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049644 JAL
        S.pc = 0x49678
        return
end
EsoDoom.AotBlockInsnCounts[0x49618] = 12

EsoDoom.AotBlocks[0x49620] = function(S)
        -- 0x00049620 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R20 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049624 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049628 LUI
        S.R19 = 0xccccd000
        -- 0x0004962c SLLI
        S.R20 = BitAnd((S.R20 * 256), 0xFFFFFFFF)
        -- 0x00049630 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R15), 0xFFFFFFFF)
        -- 0x00049634 SLLI
        S.R20 = BitAnd((S.R20 * 65536), 0xFFFFFFFF)
        -- 0x00049638 SRAI
        S.R20 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R20, 16), 0xFFFFFFFF)
        -- 0x0004963c ADDI
        S.R19 = BitAnd((S.R19 + (-819)), 0xFFFFFFFF)
        -- 0x00049640 ADDI
        S.R23 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x00049644 JAL
        S.pc = 0x49678
        return
end
EsoDoom.AotBlockInsnCounts[0x49620] = 10

EsoDoom.AotBlocks[0x49648] = function(S)
        -- 0x00049648 MULHU
        S.R22 = math.floor((S.R22 * S.R19) / 0x100000000)
        -- 0x0004964c ADDI
        S.R24 = BitAnd((S.R24 + (-1)), 0xFFFFFFFF)
        -- 0x00049650 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R22, 3), 0xFFFFFFFF)
        -- 0x00049654 MULHU
        S.R14 = math.floor((S.R22 * S.R19) / 0x100000000)
        -- 0x00049658 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x0004965c SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00049660 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049664 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00049668 SUB
        S.R15 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x0004966c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049670 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00049674 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049678 SUB
        S.R23 = BitAnd((S.R23 - S.R20), 0xFFFFFFFF)
        -- 0x0004967c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00049680 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00049684 JAL
        S.R1 = 0x49688
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49648] = 16

EsoDoom.AotBlocks[0x49678] = function(S)
        -- 0x00049678 SUB
        S.R23 = BitAnd((S.R23 - S.R20), 0xFFFFFFFF)
        -- 0x0004967c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00049680 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00049684 JAL
        S.R1 = 0x49688
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49678] = 4

EsoDoom.AotBlocks[0x49688] = function(S)
        -- 0x00049688 BNE
        if S.R24 ~= S.R0 then S.pc = 0x49648 else S.pc = 0x4968c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49688] = 1

EsoDoom.AotBlocks[0x4968c] = function(S)
        -- 0x0004968c LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049690 LW
        S.R12 = S.mem[(S.R3 + (632))] or 0
        -- 0x00049694 ADDI
        S.R18 = BitAnd((S.R18 + (25)), 0xFFFFFFFF)
        -- 0x00049698 SLLI
        S.R19 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x0004969c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000496a0 ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000496a4 JAL
        S.R1 = 0x496a8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4968c] = 7

EsoDoom.AotBlocks[0x49690] = function(S)
        -- 0x00049690 LW
        S.R12 = S.mem[(S.R3 + (632))] or 0
        -- 0x00049694 ADDI
        S.R18 = BitAnd((S.R18 + (25)), 0xFFFFFFFF)
        -- 0x00049698 SLLI
        S.R19 = BitAnd((S.R18 * 2), 0xFFFFFFFF)
        -- 0x0004969c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000496a0 ADDI
        S.R10 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x000496a4 JAL
        S.R1 = 0x496a8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49690] = 6

EsoDoom.AotBlocks[0x496a8] = function(S)
        -- 0x000496a8 LUI
        S.R15 = 0x4cc000
        -- 0x000496ac LW
        S.R18 = S.mem[(S.R15 + (-1584))] or 0
        -- 0x000496b0 BLT
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49740 else S.pc = 0x496b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x496a8] = 3

EsoDoom.AotBlocks[0x496b4] = function(S)
        -- 0x000496b4 LW
        S.R12 = S.mem[(S.R3 + (652))] or 0
        -- 0x000496b8 ADDI
        S.R10 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x000496bc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000496c0 JAL
        S.R1 = 0x496c4
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x496b4] = 4

EsoDoom.AotBlocks[0x496c4] = function(S)
        -- 0x000496c4 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000496c8 BNE
        if S.R18 ~= S.R0 then S.pc = 0x4979c else S.pc = 0x496cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x496c4] = 2

EsoDoom.AotBlocks[0x496cc] = function(S)
        -- 0x000496cc ADDI
        S.R12 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000496d0 ADDI
        S.R23 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000496d4 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000496d8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000496dc LUI
        S.R20 = 0xccccd000
        -- 0x000496e0 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x000496e4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x000496e8 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000496ec SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000496f0 ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x000496f4 ADDI
        S.R22 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x000496f8 JAL
        S.pc = 0x4972c
        return
end
EsoDoom.AotBlockInsnCounts[0x496cc] = 12

EsoDoom.AotBlocks[0x496d4] = function(S)
        -- 0x000496d4 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R21 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000496d8 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000496dc LUI
        S.R20 = 0xccccd000
        -- 0x000496e0 SLLI
        S.R21 = BitAnd((S.R21 * 256), 0xFFFFFFFF)
        -- 0x000496e4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R15), 0xFFFFFFFF)
        -- 0x000496e8 SLLI
        S.R21 = BitAnd((S.R21 * 65536), 0xFFFFFFFF)
        -- 0x000496ec SRAI
        S.R21 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R21, 16), 0xFFFFFFFF)
        -- 0x000496f0 ADDI
        S.R20 = BitAnd((S.R20 + (-819)), 0xFFFFFFFF)
        -- 0x000496f4 ADDI
        S.R22 = BitAnd((S.R0 + (270)), 0xFFFFFFFF)
        -- 0x000496f8 JAL
        S.pc = 0x4972c
        return
end
EsoDoom.AotBlockInsnCounts[0x496d4] = 10

EsoDoom.AotBlocks[0x496fc] = function(S)
        -- 0x000496fc MULHU
        S.R18 = math.floor((S.R18 * S.R20) / 0x100000000)
        -- 0x00049700 ADDI
        S.R23 = BitAnd((S.R23 + (-1)), 0xFFFFFFFF)
        -- 0x00049704 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 3), 0xFFFFFFFF)
        -- 0x00049708 MULHU
        S.R14 = math.floor((S.R18 * S.R20) / 0x100000000)
        -- 0x0004970c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R14, 3), 0xFFFFFFFF)
        -- 0x00049710 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00049714 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00049718 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004971c SUB
        S.R15 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x00049720 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049724 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00049728 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004972c SUB
        S.R22 = BitAnd((S.R22 - S.R21), 0xFFFFFFFF)
        -- 0x00049730 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00049734 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00049738 JAL
        S.R1 = 0x4973c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x496fc] = 16

EsoDoom.AotBlocks[0x4972c] = function(S)
        -- 0x0004972c SUB
        S.R22 = BitAnd((S.R22 - S.R21), 0xFFFFFFFF)
        -- 0x00049730 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00049734 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00049738 JAL
        S.R1 = 0x4973c
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x4972c] = 4

EsoDoom.AotBlocks[0x4973c] = function(S)
        -- 0x0004973c BNE
        if S.R23 ~= S.R0 then S.pc = 0x496fc else S.pc = 0x49740 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4973c] = 1

EsoDoom.AotBlocks[0x49740] = function(S)
        -- 0x00049740 LW
        S.R12 = S.mem[(S.R3 + (612))] or 0
        -- 0x00049744 ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00049748 ADDI
        S.R10 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004974c JAL
        S.R1 = 0x49750
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x49740] = 4

EsoDoom.AotBlocks[0x49750] = function(S)
        -- 0x00049750 LW
        S.R12 = S.mem[(S.R3 + (676))] or 0
        -- 0x00049754 ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00049758 ADDI
        S.R10 = BitAnd((S.R0 + (144)), 0xFFFFFFFF)
        -- 0x0004975c JAL
        S.R1 = 0x49760
        S.pc = 0x45814
        return
end
EsoDoom.AotBlockInsnCounts[0x49750] = 4

EsoDoom.AotBlocks[0x49760] = function(S)
        -- 0x00049760 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049764 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049768 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004976c BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x498c8 else S.pc = 0x49770 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49760] = 4

EsoDoom.AotBlocks[0x49770] = function(S)
        -- 0x00049770 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00049774 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00049778 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004977c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00049780 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00049784 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00049788 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004978c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00049790 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049794 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00049798 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49770] = 11

EsoDoom.AotBlocks[0x4979c] = function(S)
        -- 0x0004979c LUI
        S.R11 = 0x66666000
        -- 0x000497a0 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x000497a4 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000497a8 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000497ac MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000497b0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000497b4 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000497b8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000497bc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000497c0 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000497c4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x497ac else S.pc = 0x497c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4979c] = 11

EsoDoom.AotBlocks[0x497ac] = function(S)
        -- 0x000497ac MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000497b0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000497b4 ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000497b8 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000497bc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000497c0 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000497c4 BNE
        if S.R15 ~= S.R13 then S.pc = 0x497ac else S.pc = 0x497c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x497ac] = 7

EsoDoom.AotBlocks[0x497c8] = function(S)
        -- 0x000497c8 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x000497cc BEQ
        if S.R18 == S.R15 then S.pc = 0x49740 else S.pc = 0x497d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x497c8] = 2

EsoDoom.AotBlocks[0x497d0] = function(S)
        -- 0x000497d0 MULH
        do local a = S.R18; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000497d4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 31), 0xFFFFFFFF)
        -- 0x000497d8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000497dc SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000497e0 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000497e4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000497e8 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000497ec SUB
        S.R15 = BitAnd((S.R18 - S.R15), 0xFFFFFFFF)
        -- 0x000497f0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000497f4 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000497f8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000497fc JAL
        S.pc = 0x496d4
        return
end
EsoDoom.AotBlockInsnCounts[0x497d0] = 12

EsoDoom.AotBlocks[0x49800] = function(S)
        -- 0x00049800 LUI
        S.R11 = 0x66666000
        -- 0x00049804 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x00049808 ADDI
        S.R14 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004980c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049810 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049814 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049818 ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004981c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00049820 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049824 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00049828 BNE
        if S.R15 ~= S.R13 then S.pc = 0x49810 else S.pc = 0x4982c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49800] = 11

EsoDoom.AotBlocks[0x49810] = function(S)
        -- 0x00049810 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049814 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00049818 ADDI
        S.R24 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004981c ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00049820 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049824 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00049828 BNE
        if S.R15 ~= S.R13 then S.pc = 0x49810 else S.pc = 0x4982c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49810] = 7

EsoDoom.AotBlocks[0x4982c] = function(S)
        -- 0x0004982c ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00049830 BEQ
        if S.R22 == S.R15 then S.pc = 0x4968c else S.pc = 0x49834 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4982c] = 2

EsoDoom.AotBlocks[0x49834] = function(S)
        -- 0x00049834 MULH
        do local a = S.R22; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049838 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R22, 31), 0xFFFFFFFF)
        -- 0x0004983c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049840 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00049844 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049848 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004984c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00049850 SUB
        S.R15 = BitAnd((S.R22 - S.R15), 0xFFFFFFFF)
        -- 0x00049854 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00049858 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0004985c LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049860 JAL
        S.pc = 0x49620
        return
end
EsoDoom.AotBlockInsnCounts[0x49834] = 12

EsoDoom.AotBlocks[0x49864] = function(S)
        -- 0x00049864 LUI
        S.R11 = 0x66666000
        -- 0x00049868 ADDI
        S.R11 = BitAnd((S.R11 + (1639)), 0xFFFFFFFF)
        -- 0x0004986c ADDI
        S.R14 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00049870 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049874 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049878 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004987c ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049880 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00049884 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049888 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0004988c BNE
        if S.R15 ~= S.R13 then S.pc = 0x49874 else S.pc = 0x49890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49864] = 11

EsoDoom.AotBlocks[0x49874] = function(S)
        -- 0x00049874 MULH
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00049878 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004987c ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049880 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00049884 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00049888 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x0004988c BNE
        if S.R15 ~= S.R13 then S.pc = 0x49874 else S.pc = 0x49890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49874] = 7

EsoDoom.AotBlocks[0x49890] = function(S)
        -- 0x00049890 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00049894 BEQ
        if S.R19 == S.R15 then S.pc = 0x495dc else S.pc = 0x49898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49890] = 2

EsoDoom.AotBlocks[0x49898] = function(S)
        -- 0x00049898 MULH
        do local a = S.R19; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0004989c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R19, 31), 0xFFFFFFFF)
        -- 0x000498a0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000498a4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000498a8 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000498ac ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000498b0 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000498b4 SUB
        S.R15 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x000498b8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000498bc ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000498c0 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000498c4 JAL
        S.pc = 0x49570
        return
end
EsoDoom.AotBlockInsnCounts[0x49898] = 12

EsoDoom.AotBlocks[0x498c8] = function(S)
        -- 0x000498c8 LW
        S.R12 = S.mem[(S.R3 + (608))] or 0
        -- 0x000498cc ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x000498d0 ADDI
        S.R10 = BitAnd((S.R0 + (176)), 0xFFFFFFFF)
        -- 0x000498d4 JAL
        S.R1 = 0x498d8
        S.pc = 0x43b98
        return
end
EsoDoom.AotBlockInsnCounts[0x498c8] = 4

EsoDoom.AotBlocks[0x498d8] = function(S)
        -- 0x000498d8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000498dc LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000498e0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000498e4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000498e8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000498ec LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000498f0 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x000498f4 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x000498f8 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x000498fc LW
        S.R12 = S.mem[(S.R3 + (672))] or 0
        -- 0x00049900 ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00049904 ADDI
        S.R10 = BitAnd((S.R0 + (304)), 0xFFFFFFFF)
        -- 0x00049908 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004990c JAL
        S.pc = 0x45814
        return
end
EsoDoom.AotBlockInsnCounts[0x498d8] = 14

EsoDoom.AotBlocks[0x49910] = function(S)
        -- 0x00049910 LW
        S.R15 = S.mem[(S.R3 + (680))] or 0
        -- 0x00049914 LUI
        S.R14 = 0x498000
        -- 0x00049918 ADDI
        S.R14 = BitAnd((S.R14 + (980)), 0xFFFFFFFF)
        -- 0x0004991c LW
        S.R12 = S.mem[(S.R14 + (0))] or 0
        -- 0x00049920 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00049924 SW
        S.mem[(S.R3 + (680))] = S.R15
        -- 0x00049928 BEQ
        if S.R12 == S.R0 then S.pc = 0x49978 else S.pc = 0x4992c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49910] = 7

EsoDoom.AotBlocks[0x4992c] = function(S)
        -- 0x0004992c LUI
        S.R15 = 0x498000
        -- 0x00049930 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00049934 LBU
        do local a = S.R15 + (13); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049938 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x0004993c BEQ
        if S.R13 == S.R0 then S.pc = 0x49954 else S.pc = 0x49940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4992c] = 5

EsoDoom.AotBlocks[0x49940] = function(S)
        -- 0x00049940 LW
        S.R13 = S.mem[(S.R15 + (196))] or 0
        -- 0x00049944 BNE
        if S.R13 ~= S.R0 then S.pc = 0x49950 else S.pc = 0x49948 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49940] = 2

EsoDoom.AotBlocks[0x49948] = function(S)
        -- 0x00049948 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004994c SW
        S.mem[(S.R3 + (704))] = S.R11
        -- 0x00049950 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049954 SW
        S.mem[(S.R15 + (196))] = S.R13
        -- 0x00049958 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0004995c BEQ
        if S.R12 == S.R0 then S.pc = 0x49b08 else S.pc = 0x49960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49948] = 6

EsoDoom.AotBlocks[0x49950] = function(S)
        -- 0x00049950 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049954 SW
        S.mem[(S.R15 + (196))] = S.R13
        -- 0x00049958 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0004995c BEQ
        if S.R12 == S.R0 then S.pc = 0x49b08 else S.pc = 0x49960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49950] = 4

EsoDoom.AotBlocks[0x49954] = function(S)
        -- 0x00049954 SW
        S.mem[(S.R15 + (196))] = S.R13
        -- 0x00049958 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x0004995c BEQ
        if S.R12 == S.R0 then S.pc = 0x49b08 else S.pc = 0x49960 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49954] = 3

EsoDoom.AotBlocks[0x49960] = function(S)
        -- 0x00049960 LW
        S.R13 = S.mem[(S.R15 + (200))] or 0
        -- 0x00049964 BNE
        if S.R13 ~= S.R0 then S.pc = 0x49970 else S.pc = 0x49968 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49960] = 2

EsoDoom.AotBlocks[0x49968] = function(S)
        -- 0x00049968 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004996c SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x00049970 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049974 SW
        S.mem[(S.R15 + (200))] = S.R13
        -- 0x00049978 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004997c BEQ
        if S.R15 == S.R0 then S.pc = 0x499cc else S.pc = 0x49980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49968] = 6

EsoDoom.AotBlocks[0x49970] = function(S)
        -- 0x00049970 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049974 SW
        S.mem[(S.R15 + (200))] = S.R13
        -- 0x00049978 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004997c BEQ
        if S.R15 == S.R0 then S.pc = 0x499cc else S.pc = 0x49980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49970] = 4

EsoDoom.AotBlocks[0x49978] = function(S)
        -- 0x00049978 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004997c BEQ
        if S.R15 == S.R0 then S.pc = 0x499cc else S.pc = 0x49980 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49978] = 2

EsoDoom.AotBlocks[0x49980] = function(S)
        -- 0x00049980 LUI
        S.R15 = 0x498000
        -- 0x00049984 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00049988 LBU
        do local a = S.R15 + (301); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004998c ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x00049990 BEQ
        if S.R13 == S.R0 then S.pc = 0x499a8 else S.pc = 0x49994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49980] = 5

EsoDoom.AotBlocks[0x49994] = function(S)
        -- 0x00049994 LW
        S.R13 = S.mem[(S.R15 + (484))] or 0
        -- 0x00049998 BNE
        if S.R13 ~= S.R0 then S.pc = 0x499a4 else S.pc = 0x4999c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49994] = 2

EsoDoom.AotBlocks[0x4999c] = function(S)
        -- 0x0004999c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499a0 SW
        S.mem[(S.R3 + (704))] = S.R11
        -- 0x000499a4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499a8 SW
        S.mem[(S.R15 + (484))] = S.R13
        -- 0x000499ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x000499b0 BEQ
        if S.R12 == S.R0 then S.pc = 0x49b00 else S.pc = 0x499b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4999c] = 6

EsoDoom.AotBlocks[0x499a4] = function(S)
        -- 0x000499a4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499a8 SW
        S.mem[(S.R15 + (484))] = S.R13
        -- 0x000499ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x000499b0 BEQ
        if S.R12 == S.R0 then S.pc = 0x49b00 else S.pc = 0x499b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499a4] = 4

EsoDoom.AotBlocks[0x499a8] = function(S)
        -- 0x000499a8 SW
        S.mem[(S.R15 + (484))] = S.R13
        -- 0x000499ac ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x000499b0 BEQ
        if S.R12 == S.R0 then S.pc = 0x49b00 else S.pc = 0x499b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499a8] = 3

EsoDoom.AotBlocks[0x499b4] = function(S)
        -- 0x000499b4 LW
        S.R13 = S.mem[(S.R15 + (488))] or 0
        -- 0x000499b8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x499c4 else S.pc = 0x499bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x499b4] = 2

EsoDoom.AotBlocks[0x499bc] = function(S)
        -- 0x000499bc ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499c0 SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x000499c4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499c8 SW
        S.mem[(S.R15 + (488))] = S.R13
        -- 0x000499cc LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000499d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a20 else S.pc = 0x499d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499bc] = 6

EsoDoom.AotBlocks[0x499c4] = function(S)
        -- 0x000499c4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499c8 SW
        S.mem[(S.R15 + (488))] = S.R13
        -- 0x000499cc LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000499d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a20 else S.pc = 0x499d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499c4] = 4

EsoDoom.AotBlocks[0x499cc] = function(S)
        -- 0x000499cc LW
        S.R15 = S.mem[(S.R14 + (8))] or 0
        -- 0x000499d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a20 else S.pc = 0x499d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499cc] = 2

EsoDoom.AotBlocks[0x499d4] = function(S)
        -- 0x000499d4 LUI
        S.R15 = 0x498000
        -- 0x000499d8 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x000499dc LBU
        do local a = S.R15 + (589); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000499e0 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0x1)
        -- 0x000499e4 BEQ
        if S.R13 == S.R0 then S.pc = 0x499fc else S.pc = 0x499e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499d4] = 5

EsoDoom.AotBlocks[0x499e8] = function(S)
        -- 0x000499e8 LW
        S.R13 = S.mem[(S.R15 + (772))] or 0
        -- 0x000499ec BNE
        if S.R13 ~= S.R0 then S.pc = 0x499f8 else S.pc = 0x499f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499e8] = 2

EsoDoom.AotBlocks[0x499f0] = function(S)
        -- 0x000499f0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499f4 SW
        S.mem[(S.R3 + (704))] = S.R11
        -- 0x000499f8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499fc SW
        S.mem[(S.R15 + (772))] = S.R13
        -- 0x00049a00 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049a04 BEQ
        if S.R12 == S.R0 then S.pc = 0x49af8 else S.pc = 0x49a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499f0] = 6

EsoDoom.AotBlocks[0x499f8] = function(S)
        -- 0x000499f8 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000499fc SW
        S.mem[(S.R15 + (772))] = S.R13
        -- 0x00049a00 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049a04 BEQ
        if S.R12 == S.R0 then S.pc = 0x49af8 else S.pc = 0x49a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499f8] = 4

EsoDoom.AotBlocks[0x499fc] = function(S)
        -- 0x000499fc SW
        S.mem[(S.R15 + (772))] = S.R13
        -- 0x00049a00 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x2)
        -- 0x00049a04 BEQ
        if S.R12 == S.R0 then S.pc = 0x49af8 else S.pc = 0x49a08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x499fc] = 3

EsoDoom.AotBlocks[0x49a08] = function(S)
        -- 0x00049a08 LW
        S.R13 = S.mem[(S.R15 + (776))] or 0
        -- 0x00049a0c BNE
        if S.R13 ~= S.R0 then S.pc = 0x49a18 else S.pc = 0x49a10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a08] = 2

EsoDoom.AotBlocks[0x49a10] = function(S)
        -- 0x00049a10 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a14 SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x00049a18 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a1c SW
        S.mem[(S.R15 + (776))] = S.R13
        -- 0x00049a20 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049a24 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a74 else S.pc = 0x49a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a10] = 6

EsoDoom.AotBlocks[0x49a18] = function(S)
        -- 0x00049a18 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a1c SW
        S.mem[(S.R15 + (776))] = S.R13
        -- 0x00049a20 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049a24 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a74 else S.pc = 0x49a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a18] = 4

EsoDoom.AotBlocks[0x49a20] = function(S)
        -- 0x00049a20 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x00049a24 BEQ
        if S.R15 == S.R0 then S.pc = 0x49a74 else S.pc = 0x49a28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a20] = 2

EsoDoom.AotBlocks[0x49a28] = function(S)
        -- 0x00049a28 LUI
        S.R15 = 0x498000
        -- 0x00049a2c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00049a30 LBU
        do local a = S.R15 + (877); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049a34 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x1)
        -- 0x00049a38 BEQ
        if S.R13 == S.R0 then S.pc = 0x49a50 else S.pc = 0x49a3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a28] = 5

EsoDoom.AotBlocks[0x49a3c] = function(S)
        -- 0x00049a3c LW
        S.R13 = S.mem[(S.R15 + (1060))] or 0
        -- 0x00049a40 BNE
        if S.R13 ~= S.R0 then S.pc = 0x49a4c else S.pc = 0x49a44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a3c] = 2

EsoDoom.AotBlocks[0x49a44] = function(S)
        -- 0x00049a44 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a48 SW
        S.mem[(S.R3 + (704))] = S.R12
        -- 0x00049a4c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a50 SW
        S.mem[(S.R15 + (1060))] = S.R13
        -- 0x00049a54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00049a58 BEQ
        if S.R14 == S.R0 then S.pc = 0x49ad8 else S.pc = 0x49a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a44] = 6

EsoDoom.AotBlocks[0x49a4c] = function(S)
        -- 0x00049a4c ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a50 SW
        S.mem[(S.R15 + (1060))] = S.R13
        -- 0x00049a54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00049a58 BEQ
        if S.R14 == S.R0 then S.pc = 0x49ad8 else S.pc = 0x49a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a4c] = 4

EsoDoom.AotBlocks[0x49a50] = function(S)
        -- 0x00049a50 SW
        S.mem[(S.R15 + (1060))] = S.R13
        -- 0x00049a54 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00049a58 BEQ
        if S.R14 == S.R0 then S.pc = 0x49ad8 else S.pc = 0x49a5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a50] = 3

EsoDoom.AotBlocks[0x49a5c] = function(S)
        -- 0x00049a5c LW
        S.R14 = S.mem[(S.R15 + (1064))] or 0
        -- 0x00049a60 BNE
        if S.R14 ~= S.R0 then S.pc = 0x49a6c else S.pc = 0x49a64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a5c] = 2

EsoDoom.AotBlocks[0x49a64] = function(S)
        -- 0x00049a64 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a68 SW
        S.mem[(S.R3 + (704))] = S.R14
        -- 0x00049a6c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a70 SW
        S.mem[(S.R15 + (1064))] = S.R14
        -- 0x00049a74 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049a78 BEQ
        if S.R15 == S.R0 then S.pc = 0x49ae4 else S.pc = 0x49a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a64] = 6

EsoDoom.AotBlocks[0x49a6c] = function(S)
        -- 0x00049a6c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a70 SW
        S.mem[(S.R15 + (1064))] = S.R14
        -- 0x00049a74 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049a78 BEQ
        if S.R15 == S.R0 then S.pc = 0x49ae4 else S.pc = 0x49a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a6c] = 4

EsoDoom.AotBlocks[0x49a74] = function(S)
        -- 0x00049a74 LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049a78 BEQ
        if S.R15 == S.R0 then S.pc = 0x49ae4 else S.pc = 0x49a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a74] = 2

EsoDoom.AotBlocks[0x49a7c] = function(S)
        -- 0x00049a7c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00049a80 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00049a84 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049a88 BEQ
        if S.R15 == S.R13 then S.pc = 0x49b10 else S.pc = 0x49a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a7c] = 4

EsoDoom.AotBlocks[0x49a8c] = function(S)
        -- 0x00049a8c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049a90 BEQ
        if S.R15 == S.R14 then S.pc = 0x49aa0 else S.pc = 0x49a94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a8c] = 2

EsoDoom.AotBlocks[0x49a94] = function(S)
        -- 0x00049a94 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049a98 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049a9c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49a94] = 3

EsoDoom.AotBlocks[0x49aa0] = function(S)
        -- 0x00049aa0 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049aa4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049aa8 BEQ
        if S.R14 == S.R15 then S.pc = 0x49abc else S.pc = 0x49aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x49aa0] = 3

EsoDoom.AotBlocks[0x49aac] = function(S)
        -- 0x00049aac LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049ab0 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00049ab4 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49abc else S.pc = 0x49ab8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49aac] = 3

EsoDoom.AotBlocks[0x49ab8] = function(S)
        -- 0x00049ab8 JAL
        S.R1 = 0x49abc
        S.pc = 0x4468c
        return
end
EsoDoom.AotBlockInsnCounts[0x49ab8] = 1

EsoDoom.AotBlocks[0x49abc] = function(S)
        -- 0x00049abc LW
        S.R15 = S.mem[(S.R3 + (684))] or 0
        -- 0x00049ac0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00049ac4 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00049ac8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49a94 else S.pc = 0x49acc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49abc] = 4

EsoDoom.AotBlocks[0x49acc] = function(S)
        -- 0x00049acc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049ad0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049ad4 JAL
        S.pc = 0x18714
        return
end
EsoDoom.AotBlockInsnCounts[0x49acc] = 3

EsoDoom.AotBlocks[0x49ad8] = function(S)
        -- 0x00049ad8 SW
        S.mem[(S.R15 + (1064))] = S.R0
        -- 0x00049adc LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049ae0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49a7c else S.pc = 0x49ae4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ad8] = 3

EsoDoom.AotBlocks[0x49ae4] = function(S)
        -- 0x00049ae4 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00049ae8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49b74 else S.pc = 0x49aec end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ae4] = 2

EsoDoom.AotBlocks[0x49aec] = function(S)
        -- 0x00049aec LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00049af0 BEQ
        if S.R15 == S.R0 then S.pc = 0x49b78 else S.pc = 0x49af4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49aec] = 2

EsoDoom.AotBlocks[0x49af4] = function(S)
        -- 0x00049af4 JAL
        S.pc = 0x47a4c
        return
end
EsoDoom.AotBlockInsnCounts[0x49af4] = 1

EsoDoom.AotBlocks[0x49af8] = function(S)
        -- 0x00049af8 SW
        S.mem[(S.R15 + (776))] = S.R0
        -- 0x00049afc JAL
        S.pc = 0x49a20
        return
end
EsoDoom.AotBlockInsnCounts[0x49af8] = 2

EsoDoom.AotBlocks[0x49b00] = function(S)
        -- 0x00049b00 SW
        S.mem[(S.R15 + (488))] = S.R0
        -- 0x00049b04 JAL
        S.pc = 0x499cc
        return
end
EsoDoom.AotBlockInsnCounts[0x49b00] = 2

EsoDoom.AotBlocks[0x49b08] = function(S)
        -- 0x00049b08 SW
        S.mem[(S.R15 + (200))] = S.R0
        -- 0x00049b0c JAL
        S.pc = 0x49978
        return
end
EsoDoom.AotBlockInsnCounts[0x49b08] = 2

EsoDoom.AotBlocks[0x49b10] = function(S)
        -- 0x00049b10 LW
        S.R13 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049b14 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049b18 BEQ
        if S.R13 == S.R15 then S.pc = 0x49b2c else S.pc = 0x49b1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b10] = 3

EsoDoom.AotBlocks[0x49b1c] = function(S)
        -- 0x00049b1c LW
        S.R13 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049b20 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00049b24 BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49b2c else S.pc = 0x49b28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b1c] = 3

EsoDoom.AotBlocks[0x49b28] = function(S)
        -- 0x00049b28 JAL
        S.R1 = 0x49b2c
        S.pc = 0x4468c
        return
end
EsoDoom.AotBlockInsnCounts[0x49b28] = 1

EsoDoom.AotBlocks[0x49b2c] = function(S)
        -- 0x00049b2c LW
        S.R15 = S.mem[(S.R3 + (684))] or 0
        -- 0x00049b30 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00049b34 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00049b38 BEQ
        if S.R15 == S.R0 then S.pc = 0x49b54 else S.pc = 0x49b3c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b2c] = 4

EsoDoom.AotBlocks[0x49b3c] = function(S)
        -- 0x00049b3c LW
        S.R11 = S.mem[(S.R3 + (704))] or 0
        -- 0x00049b40 BNE
        if S.R11 ~= S.R0 then S.pc = 0x49b54 else S.pc = 0x49b44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b3c] = 2

EsoDoom.AotBlocks[0x49b44] = function(S)
        -- 0x00049b44 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1f)
        -- 0x00049b48 SLTI
        do local a = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R15 = (a < (20)) and 1 or 0 end
        -- 0x00049b4c SW
        S.mem[(S.R3 + (572))] = S.R15
        -- 0x00049b50 JAL
        S.pc = 0x49a94
        return
end
EsoDoom.AotBlockInsnCounts[0x49b44] = 4

EsoDoom.AotBlocks[0x49b54] = function(S)
        -- 0x00049b54 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049b58 ADDI
        S.R11 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049b5c ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00049b60 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049b64 SW
        S.mem[(S.R3 + (696))] = S.R11
        -- 0x00049b68 SW
        S.mem[(S.R3 + (684))] = S.R15
        -- 0x00049b6c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049b70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b54] = 8

EsoDoom.AotBlocks[0x49b74] = function(S)
        -- 0x00049b74 JAL
        S.pc = 0x45f5c
        return
end
EsoDoom.AotBlockInsnCounts[0x49b74] = 1

EsoDoom.AotBlocks[0x49b78] = function(S)
        -- 0x00049b78 JAL
        S.pc = 0x490c0
        return
end
EsoDoom.AotBlockInsnCounts[0x49b78] = 1

EsoDoom.AotBlocks[0x49b7c] = function(S)
        -- 0x00049b7c LW
        S.R15 = S.mem[(S.R3 + (696))] or 0
        -- 0x00049b80 BEQ
        if S.R15 == S.R0 then S.pc = 0x49ba0 else S.pc = 0x49b84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b7c] = 2

EsoDoom.AotBlocks[0x49b84] = function(S)
        -- 0x00049b84 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049b88 BEQ
        if S.R15 == S.R14 then S.pc = 0x49b9c else S.pc = 0x49b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b84] = 2

EsoDoom.AotBlocks[0x49b8c] = function(S)
        -- 0x00049b8c ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049b90 BEQ
        if S.R15 == S.R13 then S.pc = 0x49b98 else S.pc = 0x49b94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b8c] = 2

EsoDoom.AotBlocks[0x49b94] = function(S)
        -- 0x00049b94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49b94] = 1

EsoDoom.AotBlocks[0x49b98] = function(S)
        -- 0x00049b98 SW
        S.mem[(S.R3 + (572))] = S.R14
        -- 0x00049b9c JAL
        S.pc = 0x45a50
        return
end
EsoDoom.AotBlockInsnCounts[0x49b98] = 2

EsoDoom.AotBlocks[0x49b9c] = function(S)
        -- 0x00049b9c JAL
        S.pc = 0x45a50
        return
end
EsoDoom.AotBlockInsnCounts[0x49b9c] = 1

EsoDoom.AotBlocks[0x49ba0] = function(S)
        -- 0x00049ba0 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00049ba4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49bb4 else S.pc = 0x49ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ba0] = 2

EsoDoom.AotBlocks[0x49ba8] = function(S)
        -- 0x00049ba8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00049bac BEQ
        if S.R15 == S.R0 then S.pc = 0x49bb8 else S.pc = 0x49bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ba8] = 2

EsoDoom.AotBlocks[0x49bb0] = function(S)
        -- 0x00049bb0 JAL
        S.pc = 0x487c4
        return
end
EsoDoom.AotBlockInsnCounts[0x49bb0] = 1

EsoDoom.AotBlocks[0x49bb4] = function(S)
        -- 0x00049bb4 JAL
        S.pc = 0x46ddc
        return
end
EsoDoom.AotBlockInsnCounts[0x49bb4] = 1

EsoDoom.AotBlocks[0x49bb8] = function(S)
        -- 0x00049bb8 JAL
        S.pc = 0x49404
        return
end
EsoDoom.AotBlockInsnCounts[0x49bb8] = 1

EsoDoom.AotBlocks[0x49bbc] = function(S)
        -- 0x00049bbc LW
        S.R13 = S.mem[(S.R10 + (36))] or 0
        -- 0x00049bc0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00049bc4 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00049bc8 SW
        S.mem[(S.R3 + (700))] = S.R13
        -- 0x00049bcc ADDI
        S.R13 = BitAnd((S.R10 + (40)), 0xFFFFFFFF)
        -- 0x00049bd0 SW
        S.mem[(S.R3 + (688))] = S.R13
        -- 0x00049bd4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00049bd8 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x00049bdc SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00049be0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00049be4 SW
        S.mem[(S.R3 + (692))] = S.R10
        -- 0x00049be8 SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049bec SW
        S.mem[(S.R3 + (680))] = S.R0
        -- 0x00049bf0 SW
        S.mem[(S.R3 + (684))] = S.R0
        -- 0x00049bf4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c00 else S.pc = 0x49bf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49bbc] = 15

EsoDoom.AotBlocks[0x49bf8] = function(S)
        -- 0x00049bf8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049bfc SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00049c00 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00049c04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c10 else S.pc = 0x49c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49bf8] = 4

EsoDoom.AotBlocks[0x49c00] = function(S)
        -- 0x00049c00 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00049c04 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c10 else S.pc = 0x49c08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c00] = 2

EsoDoom.AotBlocks[0x49c08] = function(S)
        -- 0x00049c08 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049c0c SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x00049c10 LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00049c14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c20 else S.pc = 0x49c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c08] = 4

EsoDoom.AotBlocks[0x49c10] = function(S)
        -- 0x00049c10 LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00049c14 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49c20 else S.pc = 0x49c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c10] = 2

EsoDoom.AotBlocks[0x49c18] = function(S)
        -- 0x00049c18 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049c1c SW
        S.mem[(S.R10 + (24))] = S.R15
        -- 0x00049c20 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049c24 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00049c28 BEQ
        if S.R15 == S.R14 then S.pc = 0x49c64 else S.pc = 0x49c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c18] = 5

EsoDoom.AotBlocks[0x49c20] = function(S)
        -- 0x00049c20 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049c24 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00049c28 BEQ
        if S.R15 == S.R14 then S.pc = 0x49c64 else S.pc = 0x49c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c20] = 3

EsoDoom.AotBlocks[0x49c2c] = function(S)
        -- 0x00049c2c LW
        S.R14 = S.mem[(S.R10 + (0))] or 0
        -- 0x00049c30 ADDI
        S.R13 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049c34 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49c40 else S.pc = 0x49c38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c2c] = 3

EsoDoom.AotBlocks[0x49c38] = function(S)
        -- 0x00049c38 ADDI
        S.R14 = BitAnd((S.R14 + (-3)), 0xFFFFFFFF)
        -- 0x00049c3c SW
        S.mem[(S.R10 + (0))] = S.R14
        -- 0x00049c40 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049c44 BNE
        if S.R15 ~= S.R14 then S.pc = 0x49c64 else S.pc = 0x49c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c38] = 4

EsoDoom.AotBlocks[0x49c40] = function(S)
        -- 0x00049c40 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049c44 BNE
        if S.R15 ~= S.R14 then S.pc = 0x49c64 else S.pc = 0x49c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49c40] = 2

EsoDoom.AotBlocks[0x49c48] = function(S)
        -- 0x00049c48 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x00049c4c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049c50 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049c54 ADDI
        S.R10 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00049c58 SW
        S.mem[(S.R3 + (664))] = S.R14
        -- 0x00049c5c JAL
        S.R1 = 0x49c60
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x49c48] = 6

EsoDoom.AotBlocks[0x49c60] = function(S)
        -- 0x00049c60 JAL
        S.pc = 0x49c74
        return
end
EsoDoom.AotBlockInsnCounts[0x49c60] = 1

EsoDoom.AotBlocks[0x49c64] = function(S)
        -- 0x00049c64 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049c68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049c6c ADDI
        S.R10 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x00049c70 JAL
        S.R1 = 0x49c74
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x49c64] = 4

EsoDoom.AotBlocks[0x49c74] = function(S)
        -- 0x00049c74 SW
        S.mem[(S.R3 + (580))] = S.R10
        -- 0x00049c78 JAL
        S.R1 = 0x49c7c
        S.pc = 0x44e7c
        return
end
EsoDoom.AotBlockInsnCounts[0x49c74] = 2

EsoDoom.AotBlocks[0x49c7c] = function(S)
        -- 0x00049c7c LUI
        S.R10 = 0x6a000
        -- 0x00049c80 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049c84 ADDI
        S.R10 = BitAnd((S.R10 + (700)), 0xFFFFFFFF)
        -- 0x00049c88 JAL
        S.R1 = 0x49c8c
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x49c7c] = 4

EsoDoom.AotBlocks[0x49c8c] = function(S)
        -- 0x00049c8c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049c90 LUI
        S.R10 = 0x6a000
        -- 0x00049c94 ADDI
        S.R10 = BitAnd((S.R10 + (-36)), 0xFFFFFFFF)
        -- 0x00049c98 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049c9c SW
        S.mem[(S.R3 + (588))] = S.R14
        -- 0x00049ca0 JAL
        S.R1 = 0x49ca4
        S.pc = 0x4a868
        return
end
EsoDoom.AotBlockInsnCounts[0x49c8c] = 6

EsoDoom.AotBlocks[0x49ca4] = function(S)
        -- 0x00049ca4 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00049ca8 SW
        S.mem[(S.R3 + (584))] = S.R10
        -- 0x00049cac BNE
        if S.R15 ~= S.R0 then S.pc = 0x49d3c else S.pc = 0x49cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ca4] = 3

EsoDoom.AotBlocks[0x49cb0] = function(S)
        -- 0x00049cb0 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00049cb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x49d24 else S.pc = 0x49cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49cb0] = 2

EsoDoom.AotBlocks[0x49cb8] = function(S)
        -- 0x00049cb8 LW
        S.R14 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00049cbc SW
        S.mem[(S.R3 + (696))] = S.R0
        -- 0x00049cc0 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00049cc4 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00049cc8 LUI
        S.R6 = 0x4cc000
        -- 0x00049ccc LUI
        S.R17 = 0x4cc000
        -- 0x00049cd0 LUI
        S.R16 = 0x4cc000
        -- 0x00049cd4 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00049cd8 SW
        S.mem[(S.R6 + (-1584))] = S.R15
        -- 0x00049cdc SW
        S.mem[(S.R17 + (-1568))] = S.R15
        -- 0x00049ce0 SW
        S.mem[(S.R16 + (-1552))] = S.R15
        -- 0x00049ce4 SW
        S.mem[(S.R3 + (672))] = S.R15
        -- 0x00049ce8 SW
        S.mem[(S.R3 + (676))] = S.R15
        -- 0x00049cec SW
        S.mem[(S.R3 + (704))] = S.R0
        -- 0x00049cf0 SW
        S.mem[(S.R3 + (556))] = S.R29
        -- 0x00049cf4 SW
        S.mem[(S.R3 + (668))] = S.R12
        -- 0x00049cf8 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049cfc BEQ
        if S.R14 == S.R15 then S.pc = 0x49d54 else S.pc = 0x49d00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49cb8] = 18

EsoDoom.AotBlocks[0x49d00] = function(S)
        -- 0x00049d00 LW
        S.R14 = S.mem[(S.R3 + (692))] or 0
        -- 0x00049d04 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00049d08 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x49d54 else S.pc = 0x49d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d00] = 3

EsoDoom.AotBlocks[0x49d0c] = function(S)
        -- 0x00049d0c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049d10 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049d14 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049d18 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049d1c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049d20 JAL
        S.pc = 0x44558
        return
end
EsoDoom.AotBlockInsnCounts[0x49d0c] = 6

EsoDoom.AotBlocks[0x49d24] = function(S)
        -- 0x00049d24 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049d28 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049d2c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049d30 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049d34 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049d38 JAL
        S.pc = 0x475d8
        return
end
EsoDoom.AotBlockInsnCounts[0x49d24] = 6

EsoDoom.AotBlocks[0x49d3c] = function(S)
        -- 0x00049d3c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049d40 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049d44 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049d48 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049d4c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049d50 JAL
        S.pc = 0x45cdc
        return
end
EsoDoom.AotBlockInsnCounts[0x49d3c] = 6

EsoDoom.AotBlocks[0x49d54] = function(S)
        -- 0x00049d54 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00049d58 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00049d5c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00049d60 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00049d64 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00049d68 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d54] = 6

EsoDoom.AotBlocks[0x49d6c] = function(S)
        -- 0x00049d6c ADDI
        S.R2 = BitAnd((S.R2 + (-176)), 0xFFFFFFFF)
        -- 0x00049d70 SW
        S.mem[(S.R2 + (124))] = S.R27
        -- 0x00049d74 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049d78 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049d7c SW
        S.mem[(S.R2 + (152))] = S.R20
        -- 0x00049d80 SW
        S.mem[(S.R2 + (144))] = S.R22
        -- 0x00049d84 SW
        S.mem[(S.R2 + (172))] = S.R1
        -- 0x00049d88 JAL
        S.R1 = 0x49d8c
        S.pc = 0x413f8
        return
end
EsoDoom.AotBlockInsnCounts[0x49d6c] = 8

EsoDoom.AotBlocks[0x49d8c] = function(S)
        -- 0x00049d8c LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x00049d90 SW
        S.mem[(S.R3 + (708))] = S.R0
        -- 0x00049d94 BEQ
        if S.R15 == S.R0 then S.pc = 0x49e70 else S.pc = 0x49d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49d8c] = 3

EsoDoom.AotBlocks[0x49d98] = function(S)
        -- 0x00049d98 SW
        S.mem[(S.R2 + (160))] = S.R18
        -- 0x00049d9c SW
        S.mem[(S.R2 + (156))] = S.R19
        -- 0x00049da0 SW
        S.mem[(S.R2 + (148))] = S.R21
        -- 0x00049da4 SW
        S.mem[(S.R2 + (140))] = S.R23
        -- 0x00049da8 SW
        S.mem[(S.R2 + (168))] = S.R8
        -- 0x00049dac SW
        S.mem[(S.R2 + (164))] = S.R9
        -- 0x00049db0 SW
        S.mem[(S.R2 + (136))] = S.R24
        -- 0x00049db4 SW
        S.mem[(S.R2 + (132))] = S.R25
        -- 0x00049db8 SW
        S.mem[(S.R2 + (128))] = S.R26
        -- 0x00049dbc ADDI
        S.R19 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049dc0 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049dc4 LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x00049dc8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00049dcc ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00049dd0 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00049dd4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00049dd8 JAL
        S.R1 = 0x49ddc
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x49d98] = 17

EsoDoom.AotBlocks[0x49dc4] = function(S)
        -- 0x00049dc4 LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x00049dc8 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00049dcc ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00049dd0 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00049dd4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00049dd8 JAL
        S.R1 = 0x49ddc
        S.pc = 0x1f388
        return
end
EsoDoom.AotBlockInsnCounts[0x49dc4] = 6

EsoDoom.AotBlocks[0x49ddc] = function(S)
        -- 0x00049ddc ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049de0 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x00049de4 JAL
        S.R1 = 0x49de8
        S.pc = 0x41a48
        return
end
EsoDoom.AotBlockInsnCounts[0x49ddc] = 3

EsoDoom.AotBlocks[0x49de8] = function(S)
        -- 0x00049de8 LW
        S.R8 = S.mem[(S.R3 + (708))] or 0
        -- 0x00049dec LW
        S.R24 = S.mem[(S.R9 + (8))] or 0
        -- 0x00049df0 LW
        S.R10 = S.mem[(S.R3 + (712))] or 0
        -- 0x00049df4 BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x49e94 else S.pc = 0x49df8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x49de8] = 4

EsoDoom.AotBlocks[0x49df8] = function(S)
        -- 0x00049df8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00049dfc ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00049e00 JAL
        S.pc = 0x49e0c
        return
end
EsoDoom.AotBlockInsnCounts[0x49df8] = 3

EsoDoom.AotBlocks[0x49e04] = function(S)
        -- 0x00049e04 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00049e08 BEQ
        if S.R14 == S.R8 then S.pc = 0x49e94 else S.pc = 0x49e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e04] = 2

EsoDoom.AotBlocks[0x49e0c] = function(S)
        -- 0x00049e0c LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00049e10 ADDI
        S.R15 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x00049e14 BNE
        if S.R24 ~= S.R13 then S.pc = 0x49e04 else S.pc = 0x49e18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e0c] = 3

EsoDoom.AotBlocks[0x49e18] = function(S)
        -- 0x00049e18 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00049e1c ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049e20 JAL
        S.R1 = 0x49e24
        S.pc = 0x41884
        return
end
EsoDoom.AotBlockInsnCounts[0x49e18] = 3

EsoDoom.AotBlocks[0x49e1c] = function(S)
        -- 0x00049e1c ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049e20 JAL
        S.R1 = 0x49e24
        S.pc = 0x41884
        return
end
EsoDoom.AotBlockInsnCounts[0x49e1c] = 2

EsoDoom.AotBlocks[0x49e24] = function(S)
        -- 0x00049e24 LW
        S.R11 = S.mem[(S.R9 + (12))] or 0
        -- 0x00049e28 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049e2c ADDI
        S.R18 = BitAnd((S.R18 + (1)), 0xFFFFFFFF)
        -- 0x00049e30 JAL
        S.R1 = 0x49e34
        S.pc = 0x41884
        return
end
EsoDoom.AotBlockInsnCounts[0x49e24] = 4

EsoDoom.AotBlocks[0x49e34] = function(S)
        -- 0x00049e34 LW
        S.R11 = S.mem[(S.R9 + (16))] or 0
        -- 0x00049e38 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049e3c ADDI
        S.R19 = BitAnd((S.R19 + (28)), 0xFFFFFFFF)
        -- 0x00049e40 JAL
        S.R1 = 0x49e44
        S.pc = 0x41884
        return
end
EsoDoom.AotBlockInsnCounts[0x49e34] = 4

EsoDoom.AotBlocks[0x49e44] = function(S)
        -- 0x00049e44 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x00049e48 BLTU
        if S.R18 < S.R15 then S.pc = 0x49dc4 else S.pc = 0x49e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e44] = 2

EsoDoom.AotBlocks[0x49e4c] = function(S)
        -- 0x00049e4c LW
        S.R8 = S.mem[(S.R2 + (168))] or 0
        -- 0x00049e50 LW
        S.R9 = S.mem[(S.R2 + (164))] or 0
        -- 0x00049e54 LW
        S.R18 = S.mem[(S.R2 + (160))] or 0
        -- 0x00049e58 LW
        S.R19 = S.mem[(S.R2 + (156))] or 0
        -- 0x00049e5c LW
        S.R21 = S.mem[(S.R2 + (148))] or 0
        -- 0x00049e60 LW
        S.R23 = S.mem[(S.R2 + (140))] or 0
        -- 0x00049e64 LW
        S.R24 = S.mem[(S.R2 + (136))] or 0
        -- 0x00049e68 LW
        S.R25 = S.mem[(S.R2 + (132))] or 0
        -- 0x00049e6c LW
        S.R26 = S.mem[(S.R2 + (128))] or 0
        -- 0x00049e70 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049e74 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00049e78 JAL
        S.R1 = 0x49e7c
        S.pc = 0x415e0
        return
end
EsoDoom.AotBlockInsnCounts[0x49e4c] = 12

EsoDoom.AotBlocks[0x49e70] = function(S)
        -- 0x00049e70 ADDI
        S.R11 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00049e74 ADDI
        S.R10 = BitAnd((S.R27 + (0)), 0xFFFFFFFF)
        -- 0x00049e78 JAL
        S.R1 = 0x49e7c
        S.pc = 0x415e0
        return
end
EsoDoom.AotBlockInsnCounts[0x49e70] = 3

EsoDoom.AotBlocks[0x49e7c] = function(S)
        -- 0x00049e7c LW
        S.R1 = S.mem[(S.R2 + (172))] or 0
        -- 0x00049e80 LW
        S.R20 = S.mem[(S.R2 + (152))] or 0
        -- 0x00049e84 LW
        S.R22 = S.mem[(S.R2 + (144))] or 0
        -- 0x00049e88 LW
        S.R27 = S.mem[(S.R2 + (124))] or 0
        -- 0x00049e8c ADDI
        S.R2 = BitAnd((S.R2 + (176)), 0xFFFFFFFF)
        -- 0x00049e90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49e7c] = 6

EsoDoom.AotBlocks[0x49e94] = function(S)
        -- 0x00049e94 ADDI
        S.R26 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00049e98 SLLI
        S.R25 = BitAnd((S.R26 * 4), 0xFFFFFFFF)
        -- 0x00049e9c ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00049ea0 JAL
        S.R1 = 0x49ea4
        S.pc = 0x4c578
        return
end
EsoDoom.AotBlockInsnCounts[0x49e94] = 4

EsoDoom.AotBlocks[0x49ea4] = function(S)
        -- 0x00049ea4 ADD
        S.R25 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x00049ea8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00049eac SW
        S.mem[(S.R3 + (708))] = S.R26
        -- 0x00049eb0 SW
        S.mem[(S.R25 + (-4))] = S.R24
        -- 0x00049eb4 SW
        S.mem[(S.R3 + (712))] = S.R10
        -- 0x00049eb8 JAL
        S.pc = 0x49e1c
        return
end
EsoDoom.AotBlockInsnCounts[0x49ea4] = 6

EsoDoom.AotBlocks[0x49ebc] = function(S)
        -- 0x00049ebc LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ec0 BEQ
        if S.R15 == S.R0 then S.pc = 0x4a054 else S.pc = 0x49ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ebc] = 2

EsoDoom.AotBlocks[0x49ec4] = function(S)
        -- 0x00049ec4 LUI
        S.R14 = 0x47c000
        -- 0x00049ec8 ADDI
        S.R14 = BitAnd((S.R14 + (1585)), 0xFFFFFFFF)
        -- 0x00049ecc ADD
        S.R13 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00049ed0 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ed4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049ed8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x00049edc BNE
        if S.R13 ~= S.R12 then S.pc = 0x49ee4 else S.pc = 0x49ee0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ec4] = 7

EsoDoom.AotBlocks[0x49ee0] = function(S)
        -- 0x00049ee0 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x00049ee4 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ee8 LUI
        S.R12 = 0x2b000
        -- 0x00049eec ADDI
        S.R12 = BitAnd((S.R12 + (1445)), 0xFFFFFFFF)
        -- 0x00049ef0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00049ef4 BEQ
        if S.R13 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ee0] = 6

EsoDoom.AotBlocks[0x49ee4] = function(S)
        -- 0x00049ee4 LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049ee8 LUI
        S.R12 = 0x2b000
        -- 0x00049eec ADDI
        S.R12 = BitAnd((S.R12 + (1445)), 0xFFFFFFFF)
        -- 0x00049ef0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00049ef4 BEQ
        if S.R13 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49ef8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ee4] = 5

EsoDoom.AotBlocks[0x49ef8] = function(S)
        -- 0x00049ef8 ADD
        S.R12 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00049efc LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f00 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049f04 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049f08 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049f0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049f10 BNE
        if S.R11 ~= S.R16 then S.pc = 0x49f18 else S.pc = 0x49f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ef8] = 7

EsoDoom.AotBlocks[0x49f14] = function(S)
        -- 0x00049f14 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f18 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f1c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f20 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f14] = 4

EsoDoom.AotBlocks[0x49f18] = function(S)
        -- 0x00049f18 LBU
        do local a = S.R10 + (2); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f1c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f20 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f18] = 3

EsoDoom.AotBlocks[0x49f24] = function(S)
        -- 0x00049f24 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049f28 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049f2c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f30 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049f34 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049f38 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049f3c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049f40 BNE
        if S.R11 ~= S.R16 then S.pc = 0x49f48 else S.pc = 0x49f44 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f24] = 8

EsoDoom.AotBlocks[0x49f44] = function(S)
        -- 0x00049f44 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f48 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f4c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f50 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f44] = 4

EsoDoom.AotBlocks[0x49f48] = function(S)
        -- 0x00049f48 LBU
        do local a = S.R10 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f4c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f50 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f48] = 3

EsoDoom.AotBlocks[0x49f54] = function(S)
        -- 0x00049f54 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049f58 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049f5c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f60 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049f64 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049f68 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049f6c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049f70 BNE
        if S.R11 ~= S.R16 then S.pc = 0x49f78 else S.pc = 0x49f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f54] = 8

EsoDoom.AotBlocks[0x49f74] = function(S)
        -- 0x00049f74 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x00049f78 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f7c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f80 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f74] = 4

EsoDoom.AotBlocks[0x49f78] = function(S)
        -- 0x00049f78 LBU
        do local a = S.R10 + (4); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f7c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049f80 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f78] = 3

EsoDoom.AotBlocks[0x49f84] = function(S)
        -- 0x00049f84 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049f88 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049f8c LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049f90 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049f94 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049f98 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049f9c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049fa0 BEQ
        if S.R11 == S.R16 then S.pc = 0x4a034 else S.pc = 0x49fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49f84] = 8

EsoDoom.AotBlocks[0x49fa4] = function(S)
        -- 0x00049fa4 LBU
        do local a = S.R10 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049fa8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049fac BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49fa4] = 3

EsoDoom.AotBlocks[0x49fb0] = function(S)
        -- 0x00049fb0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049fb4 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049fb8 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049fbc ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049fc0 SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049fc4 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049fc8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049fcc BEQ
        if S.R11 == S.R16 then S.pc = 0x4a03c else S.pc = 0x49fd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49fb0] = 8

EsoDoom.AotBlocks[0x49fd0] = function(S)
        -- 0x00049fd0 LBU
        do local a = S.R10 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049fd4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00049fd8 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x49fdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49fd0] = 3

EsoDoom.AotBlocks[0x49fdc] = function(S)
        -- 0x00049fdc ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00049fe0 ADD
        S.R12 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00049fe4 LBU
        do local a = S.R12 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00049fe8 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00049fec SLLI
        S.R12 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00049ff0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x00049ff4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R12, S.R15), 0xFFFFFFFF)
        -- 0x00049ff8 BEQ
        if S.R11 == S.R16 then S.pc = 0x4a044 else S.pc = 0x49ffc end
        return
end
EsoDoom.AotBlockInsnCounts[0x49fdc] = 8

EsoDoom.AotBlocks[0x49ffc] = function(S)
        -- 0x00049ffc LBU
        do local a = S.R10 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a000 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a004 BEQ
        if S.R12 == S.R0 then S.pc = 0x4a02c else S.pc = 0x4a008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x49ffc] = 3

EsoDoom.AotBlocks[0x4a008] = function(S)
        -- 0x0004a008 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004a00c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004a010 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a014 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a018 SLLI
        S.R14 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a01c ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0x3)
        -- 0x0004a020 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004a024 BEQ
        if S.R12 == S.R11 then S.pc = 0x4a04c else S.pc = 0x4a028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a008] = 8

EsoDoom.AotBlocks[0x4a028] = function(S)
        -- 0x0004a028 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a02c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a030 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a028] = 3

EsoDoom.AotBlocks[0x4a02c] = function(S)
        -- 0x0004a02c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a030 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a02c] = 2

EsoDoom.AotBlocks[0x4a034] = function(S)
        -- 0x0004a034 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a038 JAL
        S.pc = 0x49fa4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a034] = 2

EsoDoom.AotBlocks[0x4a03c] = function(S)
        -- 0x0004a03c ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a040 JAL
        S.pc = 0x49fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a03c] = 2

EsoDoom.AotBlocks[0x4a044] = function(S)
        -- 0x0004a044 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a048 JAL
        S.pc = 0x49ffc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a044] = 2

EsoDoom.AotBlocks[0x4a04c] = function(S)
        -- 0x0004a04c ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a050 JAL
        S.pc = 0x4a028
        return
end
EsoDoom.AotBlockInsnCounts[0x4a04c] = 2

EsoDoom.AotBlocks[0x4a054] = function(S)
        -- 0x0004a054 LUI
        S.R15 = 0x1000
        -- 0x0004a058 ADDI
        S.R15 = BitAnd((S.R15 + (1285)), 0xFFFFFFFF)
        -- 0x0004a05c JAL
        S.pc = 0x4a02c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a054] = 3

EsoDoom.AotBlocks[0x4a060] = function(S)
        -- 0x0004a060 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0004a064 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x0004a068 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0004a06c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a070 ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004a074 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a078 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004a07c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x0004a080 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0004a084 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0004a088 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x0004a08c SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x0004a090 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0004a094 LW
        S.R18 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a098 JAL
        S.R1 = 0x4a09c
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a060] = 15

EsoDoom.AotBlocks[0x4a090] = function(S)
        -- 0x0004a090 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x0004a094 LW
        S.R18 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a098 JAL
        S.R1 = 0x4a09c
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a090] = 3

EsoDoom.AotBlocks[0x4a09c] = function(S)
        -- 0x0004a09c LUI
        S.R11 = 0x6a000
        -- 0x0004a0a0 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004a0a4 ADDI
        S.R11 = BitAnd((S.R11 + (708)), 0xFFFFFFFF)
        -- 0x0004a0a8 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004a0ac JAL
        S.R1 = 0x4a0b0
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a09c] = 5

EsoDoom.AotBlocks[0x4a0b0] = function(S)
        -- 0x0004a0b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a0cc else S.pc = 0x4a0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0b0] = 1

EsoDoom.AotBlocks[0x4a0b4] = function(S)
        -- 0x0004a0b4 LUI
        S.R11 = 0x6a000
        -- 0x0004a0b8 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004a0bc ADDI
        S.R11 = BitAnd((S.R11 + (716)), 0xFFFFFFFF)
        -- 0x0004a0c0 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004a0c4 JAL
        S.R1 = 0x4a0c8
        S.pc = 0x541fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0b4] = 5

EsoDoom.AotBlocks[0x4a0c8] = function(S)
        -- 0x0004a0c8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a2b4 else S.pc = 0x4a0cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0c8] = 1

EsoDoom.AotBlocks[0x4a0cc] = function(S)
        -- 0x0004a0cc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a0d0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a0d4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004a0d8 SLLI
        S.R8 = BitAnd((S.R8 * 16), 0xFFFFFFFF)
        -- 0x0004a0dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a0e0 JAL
        S.R1 = 0x4a0e4
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0cc] = 6

EsoDoom.AotBlocks[0x4a0e4] = function(S)
        -- 0x0004a0e4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a0e8 ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a0ec ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a0f0 ADD
        S.R11 = BitAnd((S.R9 + S.R11), 0xFFFFFFFF)
        -- 0x0004a0f4 JAL
        S.R1 = 0x4a0f8
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0e4] = 5

EsoDoom.AotBlocks[0x4a0f8] = function(S)
        -- 0x0004a0f8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a0fc LW
        S.R9 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a100 ADDI
        S.R11 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a104 ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004a108 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a10c JAL
        S.R1 = 0x4a110
        S.pc = 0x4bb20
        return
end
EsoDoom.AotBlockInsnCounts[0x4a0f8] = 6

EsoDoom.AotBlocks[0x4a110] = function(S)
        -- 0x0004a110 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a114 ADDI
        S.R14 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a118 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a2cc else S.pc = 0x4a11c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a110] = 3

EsoDoom.AotBlocks[0x4a11c] = function(S)
        -- 0x0004a11c LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a120 BEQ
        if S.R14 == S.R0 then S.pc = 0x4a1b4 else S.pc = 0x4a124 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a11c] = 2

EsoDoom.AotBlocks[0x4a124] = function(S)
        -- 0x0004a124 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x0004a128 ADDI
        S.R24 = BitAnd((S.R0 + (-20)), 0xFFFFFFFF)
        -- 0x0004a12c SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x0004a130 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x0004a134 SUB
        S.R24 = BitAnd((S.R24 - S.R22), 0xFFFFFFFF)
        -- 0x0004a138 ADDI
        S.R8 = BitAnd((S.R22 + (20)), 0xFFFFFFFF)
        -- 0x0004a13c ADDI
        S.R21 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a140 ADD
        S.R20 = BitAnd((S.R24 + S.R8), 0xFFFFFFFF)
        -- 0x0004a144 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a148 ADD
        S.R11 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a14c ADDI
        S.R10 = BitAnd((S.R8 + (-20)), 0xFFFFFFFF)
        -- 0x0004a150 BEQ
        if S.R18 == S.R21 then S.pc = 0x4a1a8 else S.pc = 0x4a154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a124] = 12

EsoDoom.AotBlocks[0x4a140] = function(S)
        -- 0x0004a140 ADD
        S.R20 = BitAnd((S.R24 + S.R8), 0xFFFFFFFF)
        -- 0x0004a144 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a148 ADD
        S.R11 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a14c ADDI
        S.R10 = BitAnd((S.R8 + (-20)), 0xFFFFFFFF)
        -- 0x0004a150 BEQ
        if S.R18 == S.R21 then S.pc = 0x4a1a8 else S.pc = 0x4a154 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a140] = 5

EsoDoom.AotBlocks[0x4a154] = function(S)
        -- 0x0004a154 JAL
        S.R1 = 0x4a158
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a154] = 1

EsoDoom.AotBlocks[0x4a158] = function(S)
        -- 0x0004a158 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004a15c ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a160 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a168 else S.pc = 0x4a164 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a158] = 3

EsoDoom.AotBlocks[0x4a164] = function(S)
        -- 0x0004a164 JAL
        S.R1 = 0x4a168
        S.pc = 0x4b3bc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a164] = 1

EsoDoom.AotBlocks[0x4a168] = function(S)
        -- 0x0004a168 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a16c ADD
        S.R20 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a170 LW
        S.R13 = S.mem[(S.R20 + (24))] or 0
        -- 0x0004a174 SUB
        S.R14 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0004a178 ADD
        S.R14 = BitAnd((S.R22 + S.R14), 0xFFFFFFFF)
        -- 0x0004a17c BEQ
        if S.R13 == S.R0 then S.pc = 0x4a2a0 else S.pc = 0x4a180 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a168] = 6

EsoDoom.AotBlocks[0x4a180] = function(S)
        -- 0x0004a180 LW
        S.R13 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a184 SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x0004a188 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0004a18c BGEU
        if S.R21 >= S.R13 then S.pc = 0x4a1a8 else S.pc = 0x4a190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a180] = 4

EsoDoom.AotBlocks[0x4a190] = function(S)
        -- 0x0004a190 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004a194 ADD
        S.R20 = BitAnd((S.R24 + S.R8), 0xFFFFFFFF)
        -- 0x0004a198 ADDI
        S.R12 = BitAnd((S.R0 + (28)), 0xFFFFFFFF)
        -- 0x0004a19c ADD
        S.R11 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x0004a1a0 ADDI
        S.R10 = BitAnd((S.R8 + (-20)), 0xFFFFFFFF)
        -- 0x0004a1a4 BNE
        if S.R18 ~= S.R21 then S.pc = 0x4a154 else S.pc = 0x4a1a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a190] = 6

EsoDoom.AotBlocks[0x4a1a8] = function(S)
        -- 0x0004a1a8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a1ac LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a1b0 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a1b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a1b8 JAL
        S.R1 = 0x4a1bc
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1a8] = 5

EsoDoom.AotBlocks[0x4a1b4] = function(S)
        -- 0x0004a1b4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a1b8 JAL
        S.R1 = 0x4a1bc
        S.pc = 0x4bcd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1b4] = 2

EsoDoom.AotBlocks[0x4a1bc] = function(S)
        -- 0x0004a1bc SW
        S.mem[(S.R3 + (724))] = S.R22
        -- 0x0004a1c0 SW
        S.mem[(S.R3 + (720))] = S.R18
        -- 0x0004a1c4 BGEU
        if S.R9 >= S.R18 then S.pc = 0x4a25c else S.pc = 0x4a1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1bc] = 3

EsoDoom.AotBlocks[0x4a1c8] = function(S)
        -- 0x0004a1c8 SLLI
        S.R15 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0004a1cc SUB
        S.R15 = BitAnd((S.R15 - S.R9), 0xFFFFFFFF)
        -- 0x0004a1d0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a1d4 ADD
        S.R15 = BitAnd((S.R22 + S.R15), 0xFFFFFFFF)
        -- 0x0004a1d8 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004a1dc SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0004a1e0 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1e4 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1e8 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1ec LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1f0 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a1f4 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a1f8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a1fc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a200 SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a204 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a208 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004a20c LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a210 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a214 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a218 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a21c SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a220 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a224 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a228 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a22c SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a230 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a234 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a238 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x0004a23c SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x0004a240 ADD
        S.R11 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004a244 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a248 JAL
        S.R1 = 0x4a24c
        S.pc = 0x542a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1c8] = 33

EsoDoom.AotBlocks[0x4a1dc] = function(S)
        -- 0x0004a1dc SW
        S.mem[(S.R15 + (8))] = S.R0
        -- 0x0004a1e0 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1e4 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1e8 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1ec LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a1f0 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a1f4 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a1f8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a1fc OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a200 SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a204 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a208 SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004a20c LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a210 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a214 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a218 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a21c SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x0004a220 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004a224 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x0004a228 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x0004a22c SLLI
        S.R14 = BitAnd((S.R14 * 16777216), 0xFFFFFFFF)
        -- 0x0004a230 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x0004a234 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a238 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x0004a23c SW
        S.mem[(S.R15 + (20))] = S.R0
        -- 0x0004a240 ADD
        S.R11 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004a244 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a248 JAL
        S.R1 = 0x4a24c
        S.pc = 0x542a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a1dc] = 28

EsoDoom.AotBlocks[0x4a24c] = function(S)
        -- 0x0004a24c ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0004a250 ADDI
        S.R15 = BitAnd((S.R10 + (28)), 0xFFFFFFFF)
        -- 0x0004a254 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0004a258 BNE
        if S.R9 ~= S.R18 then S.pc = 0x4a1dc else S.pc = 0x4a25c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a24c] = 4

EsoDoom.AotBlocks[0x4a25c] = function(S)
        -- 0x0004a25c ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004a260 JAL
        S.R1 = 0x4a264
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a25c] = 2

EsoDoom.AotBlocks[0x4a264] = function(S)
        -- 0x0004a264 LW
        S.R10 = S.mem[(S.R3 + (716))] or 0
        -- 0x0004a268 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a274 else S.pc = 0x4a26c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a264] = 2

EsoDoom.AotBlocks[0x4a26c] = function(S)
        -- 0x0004a26c JAL
        S.R1 = 0x4a270
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x4a26c] = 1

EsoDoom.AotBlocks[0x4a270] = function(S)
        -- 0x0004a270 SW
        S.mem[(S.R3 + (716))] = S.R0
        -- 0x0004a274 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004a278 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004a27c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004a280 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004a284 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a288 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a28c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a290 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a294 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a298 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004a29c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a270] = 12

EsoDoom.AotBlocks[0x4a274] = function(S)
        -- 0x0004a274 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004a278 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004a27c LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0004a280 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x0004a284 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a288 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a28c LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a290 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a294 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004a298 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004a29c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a274] = 11

EsoDoom.AotBlocks[0x4a2a0] = function(S)
        -- 0x0004a2a0 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a2a4 ADDI
        S.R21 = BitAnd((S.R21 + (1)), 0xFFFFFFFF)
        -- 0x0004a2a8 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004a2ac BLTU
        if S.R21 < S.R14 then S.pc = 0x4a140 else S.pc = 0x4a2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2a0] = 4

EsoDoom.AotBlocks[0x4a2b0] = function(S)
        -- 0x0004a2b0 JAL
        S.pc = 0x4a1a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2b0] = 1

EsoDoom.AotBlocks[0x4a2b4] = function(S)
        -- 0x0004a2b4 LUI
        S.R11 = 0x64000
        -- 0x0004a2b8 LUI
        S.R10 = 0x6a000
        -- 0x0004a2bc ADDI
        S.R11 = BitAnd((S.R11 + (-424)), 0xFFFFFFFF)
        -- 0x0004a2c0 ADDI
        S.R10 = BitAnd((S.R10 + (724)), 0xFFFFFFFF)
        -- 0x0004a2c4 JAL
        S.R1 = 0x4a2c8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2b4] = 5

EsoDoom.AotBlocks[0x4a2c8] = function(S)
        -- 0x0004a2c8 JAL
        S.pc = 0x4a0cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2c8] = 1

EsoDoom.AotBlocks[0x4a2cc] = function(S)
        -- 0x0004a2cc LUI
        S.R10 = 0x6a000
        -- 0x0004a2d0 ADDI
        S.R10 = BitAnd((S.R10 + (768)), 0xFFFFFFFF)
        -- 0x0004a2d4 JAL
        S.R1 = 0x4a2d8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2cc] = 3

EsoDoom.AotBlocks[0x4a2d8] = function(S)
        -- 0x0004a2d8 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a2dc JAL
        S.pc = 0x4a11c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2d8] = 2

EsoDoom.AotBlocks[0x4a2e0] = function(S)
        -- 0x0004a2e0 LW
        S.R12 = S.mem[(S.R3 + (716))] or 0
        -- 0x0004a2e4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a2e8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004a2ec SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a2f0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a2f4 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a2f8 LW
        S.R10 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a2fc BEQ
        if S.R12 == S.R0 then S.pc = 0x4a500 else S.pc = 0x4a300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a2e0] = 8

EsoDoom.AotBlocks[0x4a300] = function(S)
        -- 0x0004a300 LBU
        do local a = S.R9 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a304 BEQ
        if S.R15 == S.R0 then S.pc = 0x4a598 else S.pc = 0x4a308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a300] = 2

EsoDoom.AotBlocks[0x4a308] = function(S)
        -- 0x0004a308 LUI
        S.R14 = 0x47c000
        -- 0x0004a30c ADDI
        S.R14 = BitAnd((S.R14 + (1585)), 0xFFFFFFFF)
        -- 0x0004a310 ADD
        S.R13 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a314 LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a318 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a31c ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x0004a320 BEQ
        if S.R13 == S.R11 then S.pc = 0x4a4cc else S.pc = 0x4a324 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a308] = 7

EsoDoom.AotBlocks[0x4a324] = function(S)
        -- 0x0004a324 LBU
        do local a = S.R9 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a328 LUI
        S.R11 = 0x2b000
        -- 0x0004a32c ADDI
        S.R11 = BitAnd((S.R11 + (1445)), 0xFFFFFFFF)
        -- 0x0004a330 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004a334 BEQ
        if S.R13 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a338 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a324] = 5

EsoDoom.AotBlocks[0x4a338] = function(S)
        -- 0x0004a338 ADD
        S.R11 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004a33c LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a340 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a344 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a348 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a34c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a350 BEQ
        if S.R16 == S.R17 then S.pc = 0x4a4d4 else S.pc = 0x4a354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a338] = 7

EsoDoom.AotBlocks[0x4a354] = function(S)
        -- 0x0004a354 LBU
        do local a = S.R9 + (2); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a358 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a35c BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a360 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a354] = 3

EsoDoom.AotBlocks[0x4a360] = function(S)
        -- 0x0004a360 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a364 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a368 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a36c ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a370 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a374 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a378 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a37c BEQ
        if S.R16 == S.R17 then S.pc = 0x4a4dc else S.pc = 0x4a380 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a360] = 8

EsoDoom.AotBlocks[0x4a380] = function(S)
        -- 0x0004a380 LBU
        do local a = S.R9 + (3); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a384 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a388 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a38c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a380] = 3

EsoDoom.AotBlocks[0x4a38c] = function(S)
        -- 0x0004a38c ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a390 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a394 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a398 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a39c SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a3a0 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a3a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a3a8 BEQ
        if S.R16 == S.R17 then S.pc = 0x4a570 else S.pc = 0x4a3ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a38c] = 8

EsoDoom.AotBlocks[0x4a3ac] = function(S)
        -- 0x0004a3ac LBU
        do local a = S.R9 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a3b0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a3b4 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a3b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3ac] = 3

EsoDoom.AotBlocks[0x4a3b8] = function(S)
        -- 0x0004a3b8 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a3bc ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a3c0 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a3c4 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a3c8 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a3cc ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a3d0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a3d4 BEQ
        if S.R16 == S.R17 then S.pc = 0x4a578 else S.pc = 0x4a3d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3b8] = 8

EsoDoom.AotBlocks[0x4a3d8] = function(S)
        -- 0x0004a3d8 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a3dc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a3e0 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a3e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3d8] = 3

EsoDoom.AotBlocks[0x4a3e4] = function(S)
        -- 0x0004a3e4 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a3e8 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a3ec LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a3f0 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a3f4 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a3f8 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a3fc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a400 BNE
        if S.R16 ~= S.R17 then S.pc = 0x4a408 else S.pc = 0x4a404 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a3e4] = 8

EsoDoom.AotBlocks[0x4a404] = function(S)
        -- 0x0004a404 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a408 LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a40c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a410 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a404] = 4

EsoDoom.AotBlocks[0x4a408] = function(S)
        -- 0x0004a408 LBU
        do local a = S.R9 + (6); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a40c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a410 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a408] = 3

EsoDoom.AotBlocks[0x4a414] = function(S)
        -- 0x0004a414 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a418 ADD
        S.R11 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a41c LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a420 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a424 SLLI
        S.R11 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a428 ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0x3)
        -- 0x0004a42c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004a430 BNE
        if S.R16 ~= S.R17 then S.pc = 0x4a438 else S.pc = 0x4a434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a414] = 8

EsoDoom.AotBlocks[0x4a434] = function(S)
        -- 0x0004a434 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a438 LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a43c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a440 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a434] = 4

EsoDoom.AotBlocks[0x4a438] = function(S)
        -- 0x0004a438 LBU
        do local a = S.R9 + (7); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a43c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a440 BEQ
        if S.R11 == S.R0 then S.pc = 0x4a468 else S.pc = 0x4a444 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a438] = 3

EsoDoom.AotBlocks[0x4a444] = function(S)
        -- 0x0004a444 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004a448 ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a44c LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a450 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004a454 SLLI
        S.R14 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004a458 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x0004a45c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x0004a460 BEQ
        if S.R11 == S.R16 then S.pc = 0x4a58c else S.pc = 0x4a464 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a444] = 8

EsoDoom.AotBlocks[0x4a464] = function(S)
        -- 0x0004a464 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a468 REMU
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004a46c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a470 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004a474 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004a478 BNE
        if S.R8 ~= S.R0 then S.pc = 0x4a488 else S.pc = 0x4a47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a464] = 6

EsoDoom.AotBlocks[0x4a468] = function(S)
        -- 0x0004a468 REMU
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004a46c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a470 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x0004a474 LW
        S.R8 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004a478 BNE
        if S.R8 ~= S.R0 then S.pc = 0x4a488 else S.pc = 0x4a47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a468] = 5

EsoDoom.AotBlocks[0x4a47c] = function(S)
        -- 0x0004a47c JAL
        S.pc = 0x4a4e4
        return
end
EsoDoom.AotBlockInsnCounts[0x4a47c] = 1

EsoDoom.AotBlocks[0x4a480] = function(S)
        -- 0x0004a480 LW
        S.R8 = S.mem[(S.R8 + (24))] or 0
        -- 0x0004a484 BEQ
        if S.R8 == S.R0 then S.pc = 0x4a4e4 else S.pc = 0x4a488 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a480] = 2

EsoDoom.AotBlocks[0x4a488] = function(S)
        -- 0x0004a488 ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a48c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a490 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a494 JAL
        S.R1 = 0x4a498
        S.pc = 0x54180
        return
end
EsoDoom.AotBlockInsnCounts[0x4a488] = 4

EsoDoom.AotBlocks[0x4a498] = function(S)
        -- 0x0004a498 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a480 else S.pc = 0x4a49c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a498] = 1

EsoDoom.AotBlocks[0x4a49c] = function(S)
        -- 0x0004a49c LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a4a0 LUI
        S.R15 = 0xb6db7000
        -- 0x0004a4a4 ADDI
        S.R15 = BitAnd((S.R15 + (-585)), 0xFFFFFFFF)
        -- 0x0004a4a8 SUB
        S.R8 = BitAnd((S.R8 - S.R14), 0xFFFFFFFF)
        -- 0x0004a4ac SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x0004a4b0 MUL
        do local a = S.R8; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004a4b4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a4b8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a4bc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a4c0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a4c4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a4c8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a49c] = 12

EsoDoom.AotBlocks[0x4a4cc] = function(S)
        -- 0x0004a4cc ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0004a4d0 JAL
        S.pc = 0x4a324
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4cc] = 2

EsoDoom.AotBlocks[0x4a4d4] = function(S)
        -- 0x0004a4d4 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a4d8 JAL
        S.pc = 0x4a354
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4d4] = 2

EsoDoom.AotBlocks[0x4a4dc] = function(S)
        -- 0x0004a4dc ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a4e0 JAL
        S.pc = 0x4a380
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4dc] = 2

EsoDoom.AotBlocks[0x4a4e4] = function(S)
        -- 0x0004a4e4 ADDI
        S.R8 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004a4e8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a4ec ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a4f0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a4f4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a4f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a4fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a4e4] = 7

EsoDoom.AotBlocks[0x4a500] = function(S)
        -- 0x0004a500 ADDI
        S.R8 = BitAnd((S.R10 + (-1)), 0xFFFFFFFF)
        -- 0x0004a504 BLT
        do local a = S.R8; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a4e4 else S.pc = 0x4a508 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a500] = 2

EsoDoom.AotBlocks[0x4a508] = function(S)
        -- 0x0004a508 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004a50c SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004a510 LW
        S.R18 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a514 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0004a518 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a51c ADD
        S.R18 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004a520 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0004a524 ADDI
        S.R18 = BitAnd((S.R18 + (-28)), 0xFFFFFFFF)
        -- 0x0004a528 ADDI
        S.R19 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004a52c JAL
        S.pc = 0x4a53c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a508] = 10

EsoDoom.AotBlocks[0x4a530] = function(S)
        -- 0x0004a530 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x0004a534 ADDI
        S.R18 = BitAnd((S.R18 + (-28)), 0xFFFFFFFF)
        -- 0x0004a538 BEQ
        if S.R8 == S.R19 then S.pc = 0x4a550 else S.pc = 0x4a53c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a530] = 3

EsoDoom.AotBlocks[0x4a53c] = function(S)
        -- 0x0004a53c ADDI
        S.R12 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004a540 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a544 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a548 JAL
        S.R1 = 0x4a54c
        S.pc = 0x54180
        return
end
EsoDoom.AotBlockInsnCounts[0x4a53c] = 4

EsoDoom.AotBlocks[0x4a54c] = function(S)
        -- 0x0004a54c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a530 else S.pc = 0x4a550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a54c] = 1

EsoDoom.AotBlocks[0x4a550] = function(S)
        -- 0x0004a550 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a554 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a558 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a55c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004a560 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a564 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a568 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a56c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a550] = 8

EsoDoom.AotBlocks[0x4a570] = function(S)
        -- 0x0004a570 ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a574 JAL
        S.pc = 0x4a3ac
        return
end
EsoDoom.AotBlockInsnCounts[0x4a570] = 2

EsoDoom.AotBlocks[0x4a578] = function(S)
        -- 0x0004a578 LBU
        do local a = S.R9 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004a57c ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a580 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a584 BNE
        if S.R11 ~= S.R0 then S.pc = 0x4a3e4 else S.pc = 0x4a588 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a578] = 4

EsoDoom.AotBlocks[0x4a588] = function(S)
        -- 0x0004a588 JAL
        S.pc = 0x4a468
        return
end
EsoDoom.AotBlockInsnCounts[0x4a588] = 1

EsoDoom.AotBlocks[0x4a58c] = function(S)
        -- 0x0004a58c ADDI
        S.R13 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004a590 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004a594 JAL
        S.pc = 0x4a468
        return
end
EsoDoom.AotBlockInsnCounts[0x4a58c] = 3

EsoDoom.AotBlocks[0x4a598] = function(S)
        -- 0x0004a598 LUI
        S.R15 = 0x1000
        -- 0x0004a59c ADDI
        S.R15 = BitAnd((S.R15 + (1285)), 0xFFFFFFFF)
        -- 0x0004a5a0 JAL
        S.pc = 0x4a468
        return
end
EsoDoom.AotBlockInsnCounts[0x4a598] = 3

EsoDoom.AotBlocks[0x4a5a4] = function(S)
        -- 0x0004a5a4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a5a8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a5ac SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a5b0 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a5b4 JAL
        S.R1 = 0x4a5b8
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5a4] = 5

EsoDoom.AotBlocks[0x4a5b8] = function(S)
        -- 0x0004a5b8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a5bc BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a5d4 else S.pc = 0x4a5c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5b8] = 2

EsoDoom.AotBlocks[0x4a5c0] = function(S)
        -- 0x0004a5c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a5c4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a5c8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a5cc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a5d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5c0] = 5

EsoDoom.AotBlocks[0x4a5d4] = function(S)
        -- 0x0004a5d4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004a5d8 LUI
        S.R10 = 0x6a000
        -- 0x0004a5dc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a5e0 ADDI
        S.R10 = BitAnd((S.R10 + (796)), 0xFFFFFFFF)
        -- 0x0004a5e4 JAL
        S.R1 = 0x4a5e8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5d4] = 5

EsoDoom.AotBlocks[0x4a5e8] = function(S)
        -- 0x0004a5e8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a5ec LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a5f0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a5f4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a5f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a5fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a5e8] = 6

EsoDoom.AotBlocks[0x4a600] = function(S)
        -- 0x0004a600 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a604 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a608 BGEU
        if S.R10 >= S.R15 then S.pc = 0x4a628 else S.pc = 0x4a60c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a600] = 3

EsoDoom.AotBlocks[0x4a60c] = function(S)
        -- 0x0004a60c LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a610 SLLI
        S.R15 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004a614 SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x0004a618 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a61c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a620 LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a624 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a60c] = 7

EsoDoom.AotBlocks[0x4a628] = function(S)
        -- 0x0004a628 LUI
        S.R10 = 0x6a000
        -- 0x0004a62c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a630 ADDI
        S.R10 = BitAnd((S.R10 + (828)), 0xFFFFFFFF)
        -- 0x0004a634 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a638 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004a63c JAL
        S.R1 = 0x4a640
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a628] = 6

EsoDoom.AotBlocks[0x4a640] = function(S)
        -- 0x0004a640 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a644 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a648 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004a64c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a650 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004a654 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004a658 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004a65c LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a660 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a664 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a640] = 10

EsoDoom.AotBlocks[0x4a668] = function(S)
        -- 0x0004a668 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a66c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a670 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004a674 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a678 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004a67c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a680 ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a684 BGEU
        if S.R10 >= S.R14 then S.pc = 0x4a6d0 else S.pc = 0x4a688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a668] = 8

EsoDoom.AotBlocks[0x4a688] = function(S)
        -- 0x0004a688 LW
        S.R8 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a68c SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004a690 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0004a694 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004a698 ADD
        S.R8 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x0004a69c JAL
        S.R1 = 0x4a6a0
        S.pc = 0x4b808
        return
end
EsoDoom.AotBlockInsnCounts[0x4a688] = 6

EsoDoom.AotBlocks[0x4a6a0] = function(S)
        -- 0x0004a6a0 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004a6a4 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004a6a8 LUI
        S.R15 = 0x7c000
        -- 0x0004a6ac ADDI
        S.R15 = BitAnd((S.R15 + (-420)), 0xFFFFFFFF)
        -- 0x0004a6b0 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a6b4 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004a6b8 JAL
        S.R1 = 0x4a6bc
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6a0] = 7

EsoDoom.AotBlocks[0x4a6bc] = function(S)
        -- 0x0004a6bc LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a6c0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a6c4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004a6c8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004a6cc JAL
        S.pc = 0x4b80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6bc] = 5

EsoDoom.AotBlocks[0x4a6d0] = function(S)
        -- 0x0004a6d0 LUI
        S.R10 = 0x6a000
        -- 0x0004a6d4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004a6d8 ADDI
        S.R10 = BitAnd((S.R10 + (860)), 0xFFFFFFFF)
        -- 0x0004a6dc SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a6e0 JAL
        S.R1 = 0x4a6e4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6d0] = 5

EsoDoom.AotBlocks[0x4a6e4] = function(S)
        -- 0x0004a6e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a6e8 JAL
        S.pc = 0x4a688
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6e4] = 2

EsoDoom.AotBlocks[0x4a6ec] = function(S)
        -- 0x0004a6ec ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004a6f0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004a6f4 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a6f8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004a6fc SLLI
        S.R8 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004a700 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004a704 SUB
        S.R8 = BitAnd((S.R8 - S.R10), 0xFFFFFFFF)
        -- 0x0004a708 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004a70c SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004a710 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a714 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a718 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0004a71c BGEU
        if S.R10 >= S.R15 then S.pc = 0x4a7e8 else S.pc = 0x4a720 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a6ec] = 13

EsoDoom.AotBlocks[0x4a720] = function(S)
        -- 0x0004a720 LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a724 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0004a728 LW
        S.R10 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004a72c BEQ
        if S.R10 == S.R0 then S.pc = 0x4a768 else S.pc = 0x4a730 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a720] = 4

EsoDoom.AotBlocks[0x4a730] = function(S)
        -- 0x0004a730 LUI
        S.R12 = 0x6a000
        -- 0x0004a734 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004a738 ADDI
        S.R12 = BitAnd((S.R12 + (920)), 0xFFFFFFFF)
        -- 0x0004a73c ADDI
        S.R13 = BitAnd((S.R0 + (374)), 0xFFFFFFFF)
        -- 0x0004a740 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004a744 JAL
        S.R1 = 0x4a748
        S.pc = 0x4b324
        return
end
EsoDoom.AotBlockInsnCounts[0x4a730] = 6

EsoDoom.AotBlocks[0x4a748] = function(S)
        -- 0x0004a748 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a74c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a750 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a754 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a758 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a75c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a760 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a764 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a748] = 8

EsoDoom.AotBlocks[0x4a768] = function(S)
        -- 0x0004a768 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004a76c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a770 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004a774 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004a778 ADDI
        S.R12 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x0004a77c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004a780 JAL
        S.R1 = 0x4a784
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4a768] = 7

EsoDoom.AotBlocks[0x4a770] = function(S)
        -- 0x0004a770 LW
        S.R10 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004a774 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004a778 ADDI
        S.R12 = BitAnd((S.R9 + (20)), 0xFFFFFFFF)
        -- 0x0004a77c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004a780 JAL
        S.R1 = 0x4a784
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4a770] = 5

EsoDoom.AotBlocks[0x4a784] = function(S)
        -- 0x0004a784 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a788 SW
        S.mem[(S.R9 + (20))] = S.R10
        -- 0x0004a78c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a790 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a794 BGEU
        if S.R18 >= S.R14 then S.pc = 0x4a848 else S.pc = 0x4a798 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a784] = 5

EsoDoom.AotBlocks[0x4a798] = function(S)
        -- 0x0004a798 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a79c ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0004a7a0 JAL
        S.R1 = 0x4a7a4
        S.pc = 0x4b808
        return
end
EsoDoom.AotBlockInsnCounts[0x4a798] = 3

EsoDoom.AotBlocks[0x4a7a4] = function(S)
        -- 0x0004a7a4 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004a7a8 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004a7ac LUI
        S.R15 = 0x7c000
        -- 0x0004a7b0 ADDI
        S.R15 = BitAnd((S.R15 + (-420)), 0xFFFFFFFF)
        -- 0x0004a7b4 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a7b8 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004a7bc JAL
        S.R1 = 0x4a7c0
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7a4] = 7

EsoDoom.AotBlocks[0x4a7c0] = function(S)
        -- 0x0004a7c0 JAL
        S.R1 = 0x4a7c4
        S.pc = 0x4b80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7c0] = 1

EsoDoom.AotBlocks[0x4a7c4] = function(S)
        -- 0x0004a7c4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a7c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a7cc LW
        S.R10 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004a7d0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a7d4 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a7d8 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a7dc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a7e0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a7e4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7c4] = 9

EsoDoom.AotBlocks[0x4a7e8] = function(S)
        -- 0x0004a7e8 LUI
        S.R10 = 0x6a000
        -- 0x0004a7ec SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x0004a7f0 ADDI
        S.R10 = BitAnd((S.R10 + (888)), 0xFFFFFFFF)
        -- 0x0004a7f4 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a7f8 JAL
        S.R1 = 0x4a7fc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7e8] = 5

EsoDoom.AotBlocks[0x4a7fc] = function(S)
        -- 0x0004a7fc LW
        S.R9 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a800 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a804 ADD
        S.R9 = BitAnd((S.R9 + S.R8), 0xFFFFFFFF)
        -- 0x0004a808 LW
        S.R10 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004a80c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a730 else S.pc = 0x4a810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a7fc] = 5

EsoDoom.AotBlocks[0x4a810] = function(S)
        -- 0x0004a810 LW
        S.R13 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a814 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004a818 BLTU
        if S.R18 < S.R13 then S.pc = 0x4a860 else S.pc = 0x4a81c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a810] = 3

EsoDoom.AotBlocks[0x4a81c] = function(S)
        -- 0x0004a81c LUI
        S.R10 = 0x6a000
        -- 0x0004a820 ADDI
        S.R10 = BitAnd((S.R10 + (828)), 0xFFFFFFFF)
        -- 0x0004a824 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a828 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004a82c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0004a830 JAL
        S.R1 = 0x4a834
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a81c] = 6

EsoDoom.AotBlocks[0x4a834] = function(S)
        -- 0x0004a834 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a838 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a83c LW
        S.R13 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a840 ADD
        S.R13 = BitAnd((S.R13 + S.R8), 0xFFFFFFFF)
        -- 0x0004a844 JAL
        S.pc = 0x4a770
        return
end
EsoDoom.AotBlockInsnCounts[0x4a834] = 5

EsoDoom.AotBlocks[0x4a848] = function(S)
        -- 0x0004a848 LUI
        S.R10 = 0x6a000
        -- 0x0004a84c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a850 ADDI
        S.R10 = BitAnd((S.R10 + (860)), 0xFFFFFFFF)
        -- 0x0004a854 JAL
        S.R1 = 0x4a858
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a848] = 4

EsoDoom.AotBlocks[0x4a858] = function(S)
        -- 0x0004a858 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004a85c JAL
        S.pc = 0x4a798
        return
end
EsoDoom.AotBlockInsnCounts[0x4a858] = 2

EsoDoom.AotBlocks[0x4a860] = function(S)
        -- 0x0004a860 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a864 JAL
        S.pc = 0x4a770
        return
end
EsoDoom.AotBlockInsnCounts[0x4a860] = 2

EsoDoom.AotBlocks[0x4a868] = function(S)
        -- 0x0004a868 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004a86c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004a870 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004a874 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004a878 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004a87c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004a880 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004a884 ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004a888 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a88c JAL
        S.R1 = 0x4a890
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4a868] = 10

EsoDoom.AotBlocks[0x4a890] = function(S)
        -- 0x0004a890 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a894 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4a9c0 else S.pc = 0x4a898 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a890] = 2

EsoDoom.AotBlocks[0x4a898] = function(S)
        -- 0x0004a898 LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a89c SLLI
        S.R8 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x0004a8a0 SUB
        S.R8 = BitAnd((S.R8 - S.R9), 0xFFFFFFFF)
        -- 0x0004a8a4 SLLI
        S.R8 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x0004a8a8 BGEU
        if S.R9 >= S.R15 then S.pc = 0x4a974 else S.pc = 0x4a8ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a898] = 5

EsoDoom.AotBlocks[0x4a8ac] = function(S)
        -- 0x0004a8ac LW
        S.R18 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a8b0 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0004a8b4 LW
        S.R10 = S.mem[(S.R18 + (20))] or 0
        -- 0x0004a8b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x4a8f8 else S.pc = 0x4a8bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8ac] = 4

EsoDoom.AotBlocks[0x4a8bc] = function(S)
        -- 0x0004a8bc LUI
        S.R12 = 0x6a000
        -- 0x0004a8c0 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a8c4 ADDI
        S.R12 = BitAnd((S.R12 + (920)), 0xFFFFFFFF)
        -- 0x0004a8c8 ADDI
        S.R13 = BitAnd((S.R0 + (374)), 0xFFFFFFFF)
        -- 0x0004a8cc SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004a8d0 JAL
        S.R1 = 0x4a8d4
        S.pc = 0x4b324
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8bc] = 6

EsoDoom.AotBlocks[0x4a8d4] = function(S)
        -- 0x0004a8d4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a8d8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a8dc LW
        S.R10 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a8e0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a8e4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a8e8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a8ec LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a8f0 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a8f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8d4] = 9

EsoDoom.AotBlocks[0x4a8f8] = function(S)
        -- 0x0004a8f8 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004a8fc LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a900 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a904 ADDI
        S.R12 = BitAnd((S.R18 + (20)), 0xFFFFFFFF)
        -- 0x0004a908 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a90c JAL
        S.R1 = 0x4a910
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8f8] = 6

EsoDoom.AotBlocks[0x4a8fc] = function(S)
        -- 0x0004a8fc LW
        S.R10 = S.mem[(S.R14 + (16))] or 0
        -- 0x0004a900 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a904 ADDI
        S.R12 = BitAnd((S.R18 + (20)), 0xFFFFFFFF)
        -- 0x0004a908 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a90c JAL
        S.R1 = 0x4a910
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4a8fc] = 5

EsoDoom.AotBlocks[0x4a910] = function(S)
        -- 0x0004a910 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a914 SW
        S.mem[(S.R18 + (20))] = S.R10
        -- 0x0004a918 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a91c ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a920 BGEU
        if S.R9 >= S.R14 then S.pc = 0x4a9d4 else S.pc = 0x4a924 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a910] = 5

EsoDoom.AotBlocks[0x4a924] = function(S)
        -- 0x0004a924 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a928 ADD
        S.R8 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0004a92c JAL
        S.R1 = 0x4a930
        S.pc = 0x4b808
        return
end
EsoDoom.AotBlockInsnCounts[0x4a924] = 3

EsoDoom.AotBlocks[0x4a930] = function(S)
        -- 0x0004a930 LW
        S.R11 = S.mem[(S.R8 + (12))] or 0
        -- 0x0004a934 LW
        S.R12 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004a938 LUI
        S.R15 = 0x7c000
        -- 0x0004a93c ADDI
        S.R15 = BitAnd((S.R15 + (-420)), 0xFFFFFFFF)
        -- 0x0004a940 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004a944 ADD
        S.R11 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x0004a948 JAL
        S.R1 = 0x4a94c
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4a930] = 7

EsoDoom.AotBlocks[0x4a94c] = function(S)
        -- 0x0004a94c JAL
        S.R1 = 0x4a950
        S.pc = 0x4b80c
        return
end
EsoDoom.AotBlockInsnCounts[0x4a94c] = 1

EsoDoom.AotBlocks[0x4a950] = function(S)
        -- 0x0004a950 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004a954 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004a958 LW
        S.R10 = S.mem[(S.R18 + (20))] or 0
        -- 0x0004a95c LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004a960 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004a964 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004a968 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004a96c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004a970 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a950] = 9

EsoDoom.AotBlocks[0x4a974] = function(S)
        -- 0x0004a974 LUI
        S.R10 = 0x6a000
        -- 0x0004a978 ADDI
        S.R10 = BitAnd((S.R10 + (888)), 0xFFFFFFFF)
        -- 0x0004a97c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a980 JAL
        S.R1 = 0x4a984
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a974] = 4

EsoDoom.AotBlocks[0x4a984] = function(S)
        -- 0x0004a984 LW
        S.R18 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a988 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x0004a98c LW
        S.R10 = S.mem[(S.R18 + (20))] or 0
        -- 0x0004a990 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4a8bc else S.pc = 0x4a994 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a984] = 4

EsoDoom.AotBlocks[0x4a994] = function(S)
        -- 0x0004a994 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a998 BLTU
        if S.R9 < S.R14 then S.pc = 0x4a8f8 else S.pc = 0x4a99c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a994] = 2

EsoDoom.AotBlocks[0x4a99c] = function(S)
        -- 0x0004a99c LUI
        S.R10 = 0x6a000
        -- 0x0004a9a0 ADDI
        S.R10 = BitAnd((S.R10 + (828)), 0xFFFFFFFF)
        -- 0x0004a9a4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a9a8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004a9ac JAL
        S.R1 = 0x4a9b0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a99c] = 5

EsoDoom.AotBlocks[0x4a9b0] = function(S)
        -- 0x0004a9b0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a9b4 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004a9b8 ADD
        S.R14 = BitAnd((S.R14 + S.R8), 0xFFFFFFFF)
        -- 0x0004a9bc JAL
        S.pc = 0x4a8fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9b0] = 4

EsoDoom.AotBlocks[0x4a9c0] = function(S)
        -- 0x0004a9c0 LUI
        S.R10 = 0x6a000
        -- 0x0004a9c4 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004a9c8 ADDI
        S.R10 = BitAnd((S.R10 + (796)), 0xFFFFFFFF)
        -- 0x0004a9cc JAL
        S.R1 = 0x4a9d0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9c0] = 4

EsoDoom.AotBlocks[0x4a9d0] = function(S)
        -- 0x0004a9d0 JAL
        S.pc = 0x4a898
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9d0] = 1

EsoDoom.AotBlocks[0x4a9d4] = function(S)
        -- 0x0004a9d4 LUI
        S.R10 = 0x6a000
        -- 0x0004a9d8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004a9dc ADDI
        S.R10 = BitAnd((S.R10 + (860)), 0xFFFFFFFF)
        -- 0x0004a9e0 JAL
        S.R1 = 0x4a9e4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9d4] = 4

EsoDoom.AotBlocks[0x4a9e4] = function(S)
        -- 0x0004a9e4 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004a9e8 JAL
        S.pc = 0x4a924
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9e4] = 2

EsoDoom.AotBlocks[0x4a9ec] = function(S)
        -- 0x0004a9ec LW
        S.R15 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004a9f0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004a9f4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004a9f8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004a9fc BGEU
        if S.R10 >= S.R15 then S.pc = 0x4aa34 else S.pc = 0x4aa00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4a9ec] = 5

EsoDoom.AotBlocks[0x4aa00] = function(S)
        -- 0x0004aa00 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004aa04 SLLI
        S.R15 = BitAnd((S.R11 * 8), 0xFFFFFFFF)
        -- 0x0004aa08 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x0004aa0c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004aa10 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x0004aa14 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004aa18 LW
        S.R10 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004aa1c LUI
        S.R12 = 0x6a000
        -- 0x0004aa20 ADDI
        S.R12 = BitAnd((S.R12 + (920)), 0xFFFFFFFF)
        -- 0x0004aa24 ADDI
        S.R13 = BitAnd((S.R0 + (420)), 0xFFFFFFFF)
        -- 0x0004aa28 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004aa2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004aa30 JAL
        S.pc = 0x4b324
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa00] = 13

EsoDoom.AotBlocks[0x4aa34] = function(S)
        -- 0x0004aa34 LUI
        S.R10 = 0x6a000
        -- 0x0004aa38 ADDI
        S.R10 = BitAnd((S.R10 + (996)), 0xFFFFFFFF)
        -- 0x0004aa3c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004aa40 JAL
        S.R1 = 0x4aa44
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa34] = 4

EsoDoom.AotBlocks[0x4aa44] = function(S)
        -- 0x0004aa44 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004aa48 JAL
        S.pc = 0x4aa00
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa44] = 2

EsoDoom.AotBlocks[0x4aa4c] = function(S)
        -- 0x0004aa4c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004aa50 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004aa54 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004aa58 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aa5c JAL
        S.R1 = 0x4aa60
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa4c] = 5

EsoDoom.AotBlocks[0x4aa60] = function(S)
        -- 0x0004aa60 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aa64 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4aac4 else S.pc = 0x4aa68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa60] = 2

EsoDoom.AotBlocks[0x4aa68] = function(S)
        -- 0x0004aa68 LW
        S.R14 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004aa6c BGEU
        if S.R15 >= S.R14 then S.pc = 0x4aaa8 else S.pc = 0x4aa70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa68] = 2

EsoDoom.AotBlocks[0x4aa70] = function(S)
        -- 0x0004aa70 SLLI
        S.R10 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x0004aa74 SUB
        S.R10 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x0004aa78 LW
        S.R15 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004aa7c SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004aa80 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004aa84 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0004aa88 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004aa8c LW
        S.R10 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004aa90 LUI
        S.R12 = 0x6a000
        -- 0x0004aa94 ADDI
        S.R12 = BitAnd((S.R12 + (920)), 0xFFFFFFFF)
        -- 0x0004aa98 ADDI
        S.R13 = BitAnd((S.R0 + (420)), 0xFFFFFFFF)
        -- 0x0004aa9c ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004aaa0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004aaa4 JAL
        S.pc = 0x4b324
        return
end
EsoDoom.AotBlockInsnCounts[0x4aa70] = 14

EsoDoom.AotBlocks[0x4aaa8] = function(S)
        -- 0x0004aaa8 LUI
        S.R10 = 0x6a000
        -- 0x0004aaac ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004aab0 ADDI
        S.R10 = BitAnd((S.R10 + (996)), 0xFFFFFFFF)
        -- 0x0004aab4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004aab8 JAL
        S.R1 = 0x4aabc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4aaa8] = 5

EsoDoom.AotBlocks[0x4aabc] = function(S)
        -- 0x0004aabc LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004aac0 JAL
        S.pc = 0x4aa70
        return
end
EsoDoom.AotBlockInsnCounts[0x4aabc] = 2

EsoDoom.AotBlocks[0x4aac4] = function(S)
        -- 0x0004aac4 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004aac8 LUI
        S.R10 = 0x6a000
        -- 0x0004aacc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004aad0 ADDI
        S.R10 = BitAnd((S.R10 + (796)), 0xFFFFFFFF)
        -- 0x0004aad4 JAL
        S.R1 = 0x4aad8
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4aac4] = 5

EsoDoom.AotBlocks[0x4aad8] = function(S)
        -- 0x0004aad8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004aadc JAL
        S.pc = 0x4aa68
        return
end
EsoDoom.AotBlockInsnCounts[0x4aad8] = 2

EsoDoom.AotBlocks[0x4aae0] = function(S)
        -- 0x0004aae0 LW
        S.R10 = S.mem[(S.R3 + (716))] or 0
        -- 0x0004aae4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004aae8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004aaec BEQ
        if S.R10 == S.R0 then S.pc = 0x4aaf4 else S.pc = 0x4aaf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aae0] = 4

EsoDoom.AotBlocks[0x4aaf0] = function(S)
        -- 0x0004aaf0 JAL
        S.R1 = 0x4aaf4
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x4aaf0] = 1

EsoDoom.AotBlocks[0x4aaf4] = function(S)
        -- 0x0004aaf4 LW
        S.R10 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004aaf8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4ab08 else S.pc = 0x4aafc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aaf4] = 2

EsoDoom.AotBlocks[0x4aafc] = function(S)
        -- 0x0004aafc LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ab00 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004ab04 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aafc] = 3

EsoDoom.AotBlocks[0x4ab08] = function(S)
        -- 0x0004ab08 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ab0c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004ab10 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004ab14 JAL
        S.R1 = 0x4ab18
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab08] = 4

EsoDoom.AotBlocks[0x4ab18] = function(S)
        -- 0x0004ab18 LW
        S.R12 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004ab1c ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ab20 SLLI
        S.R12 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x0004ab24 SW
        S.mem[(S.R3 + (716))] = S.R10
        -- 0x0004ab28 JAL
        S.R1 = 0x4ab2c
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab18] = 5

EsoDoom.AotBlocks[0x4ab2c] = function(S)
        -- 0x0004ab2c LW
        S.R28 = S.mem[(S.R3 + (720))] or 0
        -- 0x0004ab30 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ab34 BEQ
        if S.R28 == S.R0 then S.pc = 0x4aafc else S.pc = 0x4ab38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab2c] = 3

EsoDoom.AotBlocks[0x4ab38] = function(S)
        -- 0x0004ab38 LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004ab3c ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ab40 LUI
        S.R13 = 0x47c000
        -- 0x0004ab44 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0004ab48 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab4c LUI
        S.R29 = 0x2b000
        -- 0x0004ab50 ADDI
        S.R13 = BitAnd((S.R13 + (1585)), 0xFFFFFFFF)
        -- 0x0004ab54 ADDI
        S.R29 = BitAnd((S.R29 + (1445)), 0xFFFFFFFF)
        -- 0x0004ab58 ADDI
        S.R16 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ab5c ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004ab60 BEQ
        if S.R15 == S.R0 then S.pc = 0x4acdc else S.pc = 0x4ab64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab38] = 11

EsoDoom.AotBlocks[0x4ab64] = function(S)
        -- 0x0004ab64 ADD
        S.R11 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x0004ab68 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab6c ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x3)
        -- 0x0004ab70 BNE
        if S.R11 ~= S.R12 then S.pc = 0x4ab78 else S.pc = 0x4ab74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab64] = 4

EsoDoom.AotBlocks[0x4ab74] = function(S)
        -- 0x0004ab74 ADDI
        S.R15 = BitAnd((S.R15 + (-32)), 0xFFFFFFFF)
        -- 0x0004ab78 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab7c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R29), 0xFFFFFFFF)
        -- 0x0004ab80 BEQ
        if S.R11 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ab84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab74] = 4

EsoDoom.AotBlocks[0x4ab78] = function(S)
        -- 0x0004ab78 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab7c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R29), 0xFFFFFFFF)
        -- 0x0004ab80 BEQ
        if S.R11 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ab84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab78] = 3

EsoDoom.AotBlocks[0x4ab84] = function(S)
        -- 0x0004ab84 ADD
        S.R10 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004ab88 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ab8c SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ab90 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ab94 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ab98 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4aba0 else S.pc = 0x4ab9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab84] = 6

EsoDoom.AotBlocks[0x4ab9c] = function(S)
        -- 0x0004ab9c ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004aba0 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aba4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aba8 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4abac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ab9c] = 4

EsoDoom.AotBlocks[0x4aba0] = function(S)
        -- 0x0004aba0 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004aba4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aba8 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4abac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aba0] = 3

EsoDoom.AotBlocks[0x4abac] = function(S)
        -- 0x0004abac ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004abb0 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004abb4 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abb8 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004abbc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004abc0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004abc4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4abcc else S.pc = 0x4abc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abac] = 7

EsoDoom.AotBlocks[0x4abc8] = function(S)
        -- 0x0004abc8 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004abcc LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abd0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004abd4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4abd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abc8] = 4

EsoDoom.AotBlocks[0x4abcc] = function(S)
        -- 0x0004abcc LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abd0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004abd4 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4abd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abcc] = 3

EsoDoom.AotBlocks[0x4abd8] = function(S)
        -- 0x0004abd8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004abdc ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004abe0 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abe4 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004abe8 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004abec ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004abf0 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4abf8 else S.pc = 0x4abf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abd8] = 7

EsoDoom.AotBlocks[0x4abf4] = function(S)
        -- 0x0004abf4 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004abf8 LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abfc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac00 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abf4] = 4

EsoDoom.AotBlocks[0x4abf8] = function(S)
        -- 0x0004abf8 LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004abfc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac00 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4abf8] = 3

EsoDoom.AotBlocks[0x4ac04] = function(S)
        -- 0x0004ac04 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ac08 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ac0c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac10 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ac14 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ac18 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ac1c BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ac24 else S.pc = 0x4ac20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac04] = 7

EsoDoom.AotBlocks[0x4ac20] = function(S)
        -- 0x0004ac20 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ac24 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac28 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac2c BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac20] = 4

EsoDoom.AotBlocks[0x4ac24] = function(S)
        -- 0x0004ac24 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac28 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac2c BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac24] = 3

EsoDoom.AotBlocks[0x4ac30] = function(S)
        -- 0x0004ac30 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ac34 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ac38 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac3c SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ac40 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ac44 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ac48 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ac50 else S.pc = 0x4ac4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac30] = 7

EsoDoom.AotBlocks[0x4ac4c] = function(S)
        -- 0x0004ac4c ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ac50 LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac54 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac58 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac4c] = 4

EsoDoom.AotBlocks[0x4ac50] = function(S)
        -- 0x0004ac50 LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac54 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac58 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac50] = 3

EsoDoom.AotBlocks[0x4ac5c] = function(S)
        -- 0x0004ac5c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ac60 ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ac64 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac68 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ac6c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ac70 ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004ac74 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4ac7c else S.pc = 0x4ac78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac5c] = 7

EsoDoom.AotBlocks[0x4ac78] = function(S)
        -- 0x0004ac78 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004ac7c LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac80 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac84 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac78] = 4

EsoDoom.AotBlocks[0x4ac7c] = function(S)
        -- 0x0004ac7c LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac80 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004ac84 BEQ
        if S.R10 == S.R0 then S.pc = 0x4aca8 else S.pc = 0x4ac88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac7c] = 3

EsoDoom.AotBlocks[0x4ac88] = function(S)
        -- 0x0004ac88 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ac8c ADD
        S.R10 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004ac90 LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R31 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004ac94 SLLI
        S.R10 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x0004ac98 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x0004ac9c ANDI
        S.R10 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004aca0 BEQ
        if S.R10 == S.R12 then S.pc = 0x4ace8 else S.pc = 0x4aca4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ac88] = 7

EsoDoom.AotBlocks[0x4aca4] = function(S)
        -- 0x0004aca4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x0004aca8 REMU
        do local a = S.R15; local b = S.R28; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004acac ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004acb0 ADDI
        S.R17 = BitAnd((S.R17 + (28)), 0xFFFFFFFF)
        -- 0x0004acb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004acb8 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0004acbc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004acc0 SW
        S.mem[(S.R14 + (24))] = S.R11
        -- 0x0004acc4 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0004acc8 BEQ
        if S.R16 == S.R28 then S.pc = 0x4aafc else S.pc = 0x4accc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aca4] = 10

EsoDoom.AotBlocks[0x4aca8] = function(S)
        -- 0x0004aca8 REMU
        do local a = S.R15; local b = S.R28; local r
          if b == 0 then r = a else r = a % b end
          S.R15 = r end
        -- 0x0004acac ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x0004acb0 ADDI
        S.R17 = BitAnd((S.R17 + (28)), 0xFFFFFFFF)
        -- 0x0004acb4 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004acb8 ADD
        S.R15 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x0004acbc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004acc0 SW
        S.mem[(S.R14 + (24))] = S.R11
        -- 0x0004acc4 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x0004acc8 BEQ
        if S.R16 == S.R28 then S.pc = 0x4aafc else S.pc = 0x4accc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aca8] = 9

EsoDoom.AotBlocks[0x4accc] = function(S)
        -- 0x0004accc LW
        S.R14 = S.mem[(S.R3 + (724))] or 0
        -- 0x0004acd0 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x0004acd4 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004acd8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4ab64 else S.pc = 0x4acdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4accc] = 4

EsoDoom.AotBlocks[0x4acdc] = function(S)
        -- 0x0004acdc LUI
        S.R15 = 0x1000
        -- 0x0004ace0 ADDI
        S.R15 = BitAnd((S.R15 + (1285)), 0xFFFFFFFF)
        -- 0x0004ace4 JAL
        S.pc = 0x4aca8
        return
end
EsoDoom.AotBlockInsnCounts[0x4acdc] = 3

EsoDoom.AotBlocks[0x4ace8] = function(S)
        -- 0x0004ace8 ADDI
        S.R11 = BitAnd((S.R11 + (-32)), 0xFFFFFFFF)
        -- 0x0004acec JAL
        S.pc = 0x4aca4
        return
end
EsoDoom.AotBlockInsnCounts[0x4ace8] = 2

EsoDoom.AotBlocks[0x4acf0] = function(S)
        -- 0x0004acf0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004acf4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004acf8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004acfc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ad00 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4ad44 else S.pc = 0x4ad04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4acf0] = 5

EsoDoom.AotBlocks[0x4ad04] = function(S)
        -- 0x0004ad04 LUI
        S.R10 = 0x6a000
        -- 0x0004ad08 ADDI
        S.R10 = BitAnd((S.R10 + (1188)), 0xFFFFFFFF)
        -- 0x0004ad0c JAL
        S.R1 = 0x4ad10
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad04] = 3

EsoDoom.AotBlocks[0x4ad10] = function(S)
        -- 0x0004ad10 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4adb4 else S.pc = 0x4ad14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad10] = 1

EsoDoom.AotBlocks[0x4ad14] = function(S)
        -- 0x0004ad14 LUI
        S.R10 = 0x6a000
        -- 0x0004ad18 ADDI
        S.R10 = BitAnd((S.R10 + (1180)), 0xFFFFFFFF)
        -- 0x0004ad1c JAL
        S.R1 = 0x4ad20
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad14] = 3

EsoDoom.AotBlocks[0x4ad20] = function(S)
        -- 0x0004ad20 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ae14 else S.pc = 0x4ad24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad20] = 1

EsoDoom.AotBlocks[0x4ad24] = function(S)
        -- 0x0004ad24 LUI
        S.R10 = 0x6a000
        -- 0x0004ad28 ADDI
        S.R10 = BitAnd((S.R10 + (1196)), 0xFFFFFFFF)
        -- 0x0004ad2c JAL
        S.R1 = 0x4ad30
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad24] = 3

EsoDoom.AotBlocks[0x4ad30] = function(S)
        -- 0x0004ad30 BGE
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4ae74 else S.pc = 0x4ad34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad30] = 1

EsoDoom.AotBlocks[0x4ad34] = function(S)
        -- 0x0004ad34 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ad38 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004ad3c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004ad40 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad34] = 4

EsoDoom.AotBlocks[0x4ad44] = function(S)
        -- 0x0004ad44 LUI
        S.R10 = 0x6a000
        -- 0x0004ad48 ADDI
        S.R10 = BitAnd((S.R10 + (1032)), 0xFFFFFFFF)
        -- 0x0004ad4c JAL
        S.R1 = 0x4ad50
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad44] = 3

EsoDoom.AotBlocks[0x4ad50] = function(S)
        -- 0x0004ad50 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ad9c else S.pc = 0x4ad54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad50] = 1

EsoDoom.AotBlocks[0x4ad54] = function(S)
        -- 0x0004ad54 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ad58 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ad5c JAL
        S.R1 = 0x4ad60
        S.pc = 0x128dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad54] = 3

EsoDoom.AotBlocks[0x4ad60] = function(S)
        -- 0x0004ad60 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004ad64 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ad68 JAL
        S.R1 = 0x4ad6c
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad60] = 3

EsoDoom.AotBlocks[0x4ad6c] = function(S)
        -- 0x0004ad6c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004ad70 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004ad74 JAL
        S.R1 = 0x4ad78
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad6c] = 3

EsoDoom.AotBlocks[0x4ad78] = function(S)
        -- 0x0004ad78 LUI
        S.R14 = 0x6a000
        -- 0x0004ad7c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ad80 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ad84 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ad88 ADDI
        S.R14 = BitAnd((S.R14 + (1040)), 0xFFFFFFFF)
        -- 0x0004ad8c LUI
        S.R10 = 0x6a000
        -- 0x0004ad90 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ad94 ADDI
        S.R10 = BitAnd((S.R10 + (1052)), 0xFFFFFFFF)
        -- 0x0004ad98 JAL
        S.R1 = 0x4ad9c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad78] = 9

EsoDoom.AotBlocks[0x4ad9c] = function(S)
        -- 0x0004ad9c ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004ada0 BEQ
        if S.R8 == S.R15 then S.pc = 0x4ad14 else S.pc = 0x4ada4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ad9c] = 2

EsoDoom.AotBlocks[0x4ada4] = function(S)
        -- 0x0004ada4 LUI
        S.R10 = 0x6a000
        -- 0x0004ada8 ADDI
        S.R10 = BitAnd((S.R10 + (1188)), 0xFFFFFFFF)
        -- 0x0004adac JAL
        S.R1 = 0x4adb0
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ada4] = 3

EsoDoom.AotBlocks[0x4adb0] = function(S)
        -- 0x0004adb0 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4adfc else S.pc = 0x4adb4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4adb0] = 1

EsoDoom.AotBlocks[0x4adb4] = function(S)
        -- 0x0004adb4 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004adb8 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004adbc JAL
        S.R1 = 0x4adc0
        S.pc = 0x128dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4adb4] = 3

EsoDoom.AotBlocks[0x4adc0] = function(S)
        -- 0x0004adc0 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004adc4 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004adc8 JAL
        S.R1 = 0x4adcc
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4adc0] = 3

EsoDoom.AotBlocks[0x4adcc] = function(S)
        -- 0x0004adcc SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004add0 ADDI
        S.R10 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004add4 JAL
        S.R1 = 0x4add8
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4adcc] = 3

EsoDoom.AotBlocks[0x4add8] = function(S)
        -- 0x0004add8 LUI
        S.R14 = 0x6a000
        -- 0x0004addc LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ade0 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ade4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ade8 ADDI
        S.R14 = BitAnd((S.R14 + (1040)), 0xFFFFFFFF)
        -- 0x0004adec LUI
        S.R10 = 0x6a000
        -- 0x0004adf0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004adf4 ADDI
        S.R10 = BitAnd((S.R10 + (1052)), 0xFFFFFFFF)
        -- 0x0004adf8 JAL
        S.R1 = 0x4adfc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4add8] = 9

EsoDoom.AotBlocks[0x4ade8] = function(S)
        -- 0x0004ade8 ADDI
        S.R14 = BitAnd((S.R14 + (1040)), 0xFFFFFFFF)
        -- 0x0004adec LUI
        S.R10 = 0x6a000
        -- 0x0004adf0 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004adf4 ADDI
        S.R10 = BitAnd((S.R10 + (1052)), 0xFFFFFFFF)
        -- 0x0004adf8 JAL
        S.R1 = 0x4adfc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ade8] = 5

EsoDoom.AotBlocks[0x4adfc] = function(S)
        -- 0x0004adfc ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ae00 BEQ
        if S.R8 == S.R15 then S.pc = 0x4ad24 else S.pc = 0x4ae04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4adfc] = 2

EsoDoom.AotBlocks[0x4ae04] = function(S)
        -- 0x0004ae04 LUI
        S.R10 = 0x6a000
        -- 0x0004ae08 ADDI
        S.R10 = BitAnd((S.R10 + (1180)), 0xFFFFFFFF)
        -- 0x0004ae0c JAL
        S.R1 = 0x4ae10
        S.pc = 0x4a2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae04] = 3

EsoDoom.AotBlocks[0x4ae10] = function(S)
        -- 0x0004ae10 BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4ae5c else S.pc = 0x4ae14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae10] = 1

EsoDoom.AotBlocks[0x4ae14] = function(S)
        -- 0x0004ae14 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ae18 ADDI
        S.R10 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ae1c JAL
        S.R1 = 0x4ae20
        S.pc = 0x128dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae14] = 3

EsoDoom.AotBlocks[0x4ae20] = function(S)
        -- 0x0004ae20 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004ae24 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ae28 JAL
        S.R1 = 0x4ae2c
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae20] = 3

EsoDoom.AotBlocks[0x4ae2c] = function(S)
        -- 0x0004ae2c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004ae30 ADDI
        S.R10 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x0004ae34 JAL
        S.R1 = 0x4ae38
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae2c] = 3

EsoDoom.AotBlocks[0x4ae38] = function(S)
        -- 0x0004ae38 LUI
        S.R14 = 0x6a000
        -- 0x0004ae3c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004ae40 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ae44 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ae48 ADDI
        S.R14 = BitAnd((S.R14 + (1040)), 0xFFFFFFFF)
        -- 0x0004ae4c LUI
        S.R10 = 0x6a000
        -- 0x0004ae50 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ae54 ADDI
        S.R10 = BitAnd((S.R10 + (1052)), 0xFFFFFFFF)
        -- 0x0004ae58 JAL
        S.R1 = 0x4ae5c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae38] = 9

EsoDoom.AotBlocks[0x4ae5c] = function(S)
        -- 0x0004ae5c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004ae60 BNE
        if S.R8 ~= S.R15 then S.pc = 0x4ad24 else S.pc = 0x4ae64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae5c] = 2

EsoDoom.AotBlocks[0x4ae64] = function(S)
        -- 0x0004ae64 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004ae68 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004ae6c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004ae70 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae64] = 4

EsoDoom.AotBlocks[0x4ae74] = function(S)
        -- 0x0004ae74 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004ae78 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004ae7c JAL
        S.R1 = 0x4ae80
        S.pc = 0x128dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae74] = 3

EsoDoom.AotBlocks[0x4ae80] = function(S)
        -- 0x0004ae80 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004ae84 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ae88 JAL
        S.R1 = 0x4ae8c
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae80] = 3

EsoDoom.AotBlocks[0x4ae8c] = function(S)
        -- 0x0004ae8c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ae90 ADDI
        S.R10 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004ae94 JAL
        S.R1 = 0x4ae98
        S.pc = 0x14b58
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae8c] = 3

EsoDoom.AotBlocks[0x4ae98] = function(S)
        -- 0x0004ae98 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ae9c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004aea0 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004aea4 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004aea8 LUI
        S.R14 = 0x6a000
        -- 0x0004aeac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004aeb0 ADDI
        S.R14 = BitAnd((S.R14 + (1040)), 0xFFFFFFFF)
        -- 0x0004aeb4 LUI
        S.R10 = 0x6a000
        -- 0x0004aeb8 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004aebc ADDI
        S.R10 = BitAnd((S.R10 + (1052)), 0xFFFFFFFF)
        -- 0x0004aec0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004aec4 JAL
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4ae98] = 12

EsoDoom.AotBlocks[0x4aec8] = function(S)
        -- 0x0004aec8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004aecc ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004aed0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004aed4 JAL
        S.R1 = 0x4aed8
        S.pc = 0x1bd80
        return
end
EsoDoom.AotBlockInsnCounts[0x4aec8] = 4

EsoDoom.AotBlocks[0x4aed8] = function(S)
        -- 0x0004aed8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004aedc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004aee0 ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004aee4 SW
        S.mem[(S.R3 + (728))] = S.R10
        -- 0x0004aee8 ADD
        S.R14 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x0004aeec ADDI
        S.R15 = BitAnd((S.R10 + (32)), 0xFFFFFFFF)
        -- 0x0004aef0 ADDI
        S.R16 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004aef4 ADDI
        S.R12 = BitAnd((S.R13 + (-32)), 0xFFFFFFFF)
        -- 0x0004aef8 SW
        S.mem[(S.R10 + (8))] = S.R10
        -- 0x0004aefc SW
        S.mem[(S.R10 + (12))] = S.R16
        -- 0x0004af00 SW
        S.mem[(S.R10 + (40))] = S.R11
        -- 0x0004af04 SW
        S.mem[(S.R10 + (0))] = S.R13
        -- 0x0004af08 SW
        S.mem[(S.R10 + (32))] = S.R12
        -- 0x0004af0c SW
        S.mem[(S.R10 + (24))] = S.R15
        -- 0x0004af10 SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x0004af14 SW
        S.mem[(S.R10 + (28))] = S.R15
        -- 0x0004af18 SW
        S.mem[(S.R10 + (48))] = S.R14
        -- 0x0004af1c SW
        S.mem[(S.R10 + (52))] = S.R14
        -- 0x0004af20 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004af24 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4aed8] = 20

EsoDoom.AotBlocks[0x4af28] = function(S)
        -- 0x0004af28 LW
        S.R13 = S.mem[(S.R10 + (-12))] or 0
        -- 0x0004af2c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004af30 LUI
        S.R14 = 0x1d5000
        -- 0x0004af34 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004af38 ADDI
        S.R14 = BitAnd((S.R14 + (-1519)), 0xFFFFFFFF)
        -- 0x0004af3c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004af40 ADDI
        S.R12 = BitAnd((S.R10 + (-24)), 0xFFFFFFFF)
        -- 0x0004af44 BEQ
        if S.R13 == S.R14 then S.pc = 0x4af64 else S.pc = 0x4af48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af28] = 8

EsoDoom.AotBlocks[0x4af48] = function(S)
        -- 0x0004af48 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004af4c LUI
        S.R10 = 0x6a000
        -- 0x0004af50 ADDI
        S.R10 = BitAnd((S.R10 + (1204)), 0xFFFFFFFF)
        -- 0x0004af54 SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004af58 JAL
        S.R1 = 0x4af5c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4af48] = 5

EsoDoom.AotBlocks[0x4af5c] = function(S)
        -- 0x0004af5c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004af60 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004af64 LW
        S.R13 = S.mem[(S.R15 + (-16))] or 0
        -- 0x0004af68 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004af6c BEQ
        if S.R13 == S.R14 then S.pc = 0x4af7c else S.pc = 0x4af70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af5c] = 5

EsoDoom.AotBlocks[0x4af64] = function(S)
        -- 0x0004af64 LW
        S.R13 = S.mem[(S.R15 + (-16))] or 0
        -- 0x0004af68 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004af6c BEQ
        if S.R13 == S.R14 then S.pc = 0x4af7c else S.pc = 0x4af70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af64] = 3

EsoDoom.AotBlocks[0x4af70] = function(S)
        -- 0x0004af70 LW
        S.R14 = S.mem[(S.R15 + (-20))] or 0
        -- 0x0004af74 BEQ
        if S.R14 == S.R0 then S.pc = 0x4af7c else S.pc = 0x4af78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af70] = 2

EsoDoom.AotBlocks[0x4af78] = function(S)
        -- 0x0004af78 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004af7c LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0004af80 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004af84 SW
        S.mem[(S.R15 + (-16))] = S.R13
        -- 0x0004af88 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004af8c SW
        S.mem[(S.R15 + (-20))] = S.R0
        -- 0x0004af90 SW
        S.mem[(S.R15 + (-12))] = S.R0
        -- 0x0004af94 BEQ
        if S.R11 == S.R13 then S.pc = 0x4afec else S.pc = 0x4af98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af78] = 8

EsoDoom.AotBlocks[0x4af7c] = function(S)
        -- 0x0004af7c LW
        S.R14 = S.mem[(S.R15 + (-4))] or 0
        -- 0x0004af80 ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004af84 SW
        S.mem[(S.R15 + (-16))] = S.R13
        -- 0x0004af88 LW
        S.R11 = S.mem[(S.R14 + (8))] or 0
        -- 0x0004af8c SW
        S.mem[(S.R15 + (-20))] = S.R0
        -- 0x0004af90 SW
        S.mem[(S.R15 + (-12))] = S.R0
        -- 0x0004af94 BEQ
        if S.R11 == S.R13 then S.pc = 0x4afec else S.pc = 0x4af98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af7c] = 7

EsoDoom.AotBlocks[0x4af98] = function(S)
        -- 0x0004af98 LW
        S.R15 = S.mem[(S.R15 + (-8))] or 0
        -- 0x0004af9c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004afa0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004afa4 BEQ
        if S.R13 == S.R14 then S.pc = 0x4afb4 else S.pc = 0x4afa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af98] = 4

EsoDoom.AotBlocks[0x4af9c] = function(S)
        -- 0x0004af9c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004afa0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004afa4 BEQ
        if S.R13 == S.R14 then S.pc = 0x4afb4 else S.pc = 0x4afa8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4af9c] = 3

EsoDoom.AotBlocks[0x4afa8] = function(S)
        -- 0x0004afa8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004afac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004afb0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afa8] = 3

EsoDoom.AotBlocks[0x4afb4] = function(S)
        -- 0x0004afb4 LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004afb8 LW
        S.R14 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004afbc LW
        S.R11 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004afc0 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x0004afc4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x0004afc8 LW
        S.R10 = S.mem[(S.R11 + (28))] or 0
        -- 0x0004afcc SW
        S.mem[(S.R12 + (0))] = S.R14
        -- 0x0004afd0 SW
        S.mem[(S.R12 + (16))] = S.R13
        -- 0x0004afd4 SW
        S.mem[(S.R13 + (20))] = S.R12
        -- 0x0004afd8 BNE
        if S.R10 ~= S.R15 then S.pc = 0x4afa8 else S.pc = 0x4afdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afb4] = 10

EsoDoom.AotBlocks[0x4afdc] = function(S)
        -- 0x0004afdc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004afe0 SW
        S.mem[(S.R11 + (28))] = S.R12
        -- 0x0004afe4 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004afe8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afdc] = 4

EsoDoom.AotBlocks[0x4afec] = function(S)
        -- 0x0004afec LW
        S.R10 = S.mem[(S.R15 + (-24))] or 0
        -- 0x0004aff0 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x0004aff4 LW
        S.R11 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004aff8 LW
        S.R15 = S.mem[(S.R15 + (-8))] or 0
        -- 0x0004affc ADD
        S.R13 = BitAnd((S.R13 + S.R10), 0xFFFFFFFF)
        -- 0x0004b000 LW
        S.R10 = S.mem[(S.R11 + (28))] or 0
        -- 0x0004b004 SW
        S.mem[(S.R14 + (0))] = S.R13
        -- 0x0004b008 SW
        S.mem[(S.R14 + (16))] = S.R15
        -- 0x0004b00c SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0004b010 BEQ
        if S.R10 == S.R12 then S.pc = 0x4b01c else S.pc = 0x4b014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4afec] = 10

EsoDoom.AotBlocks[0x4b014] = function(S)
        -- 0x0004b014 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b018 JAL
        S.pc = 0x4af9c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b014] = 2

EsoDoom.AotBlocks[0x4b01c] = function(S)
        -- 0x0004b01c SW
        S.mem[(S.R11 + (28))] = S.R14
        -- 0x0004b020 ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b024 JAL
        S.pc = 0x4af9c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b01c] = 3

EsoDoom.AotBlocks[0x4b028] = function(S)
        -- 0x0004b028 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b02c SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x0004b030 LW
        S.R15 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b034 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004b038 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004b03c LW
        S.R8 = S.mem[(S.R15 + (28))] or 0
        -- 0x0004b040 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004b044 ADDI
        S.R20 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b048 LW
        S.R19 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004b04c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x0004b050 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0004b054 LW
        S.R14 = S.mem[(S.R19 + (8))] or 0
        -- 0x0004b058 ANDI
        S.R20 = EsoDoom.BitAnd(S.R20, 0xfffffffc)
        -- 0x0004b05c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b060 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004b064 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004b068 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x0004b06c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0004b070 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b074 ADDI
        S.R20 = BitAnd((S.R20 + (24)), 0xFFFFFFFF)
        -- 0x0004b078 ADDI
        S.R25 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b07c ADDI
        S.R23 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b080 BNE
        if S.R14 ~= S.R15 then S.pc = 0x4b08c else S.pc = 0x4b084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b028] = 23

EsoDoom.AotBlocks[0x4b084] = function(S)
        -- 0x0004b084 ADDI
        S.R8 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004b088 LW
        S.R19 = S.mem[(S.R19 + (20))] or 0
        -- 0x0004b08c LUI
        S.R22 = 0x6a000
        -- 0x0004b090 ADDI
        S.R22 = BitAnd((S.R22 + (1244)), 0xFFFFFFFF)
        -- 0x0004b094 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b098 ADDI
        S.R18 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b09c ADDI
        S.R21 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b0a0 BEQ
        if S.R8 == S.R19 then S.pc = 0x4b180 else S.pc = 0x4b0a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b084] = 8

EsoDoom.AotBlocks[0x4b08c] = function(S)
        -- 0x0004b08c LUI
        S.R22 = 0x6a000
        -- 0x0004b090 ADDI
        S.R22 = BitAnd((S.R22 + (1244)), 0xFFFFFFFF)
        -- 0x0004b094 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b098 ADDI
        S.R18 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b09c ADDI
        S.R21 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b0a0 BEQ
        if S.R8 == S.R19 then S.pc = 0x4b180 else S.pc = 0x4b0a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b08c] = 6

EsoDoom.AotBlocks[0x4b0a0] = function(S)
        -- 0x0004b0a0 BEQ
        if S.R8 == S.R19 then S.pc = 0x4b180 else S.pc = 0x4b0a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0a0] = 1

EsoDoom.AotBlocks[0x4b0a4] = function(S)
        -- 0x0004b0a4 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b0a8 BEQ
        if S.R15 == S.R18 then S.pc = 0x4b160 else S.pc = 0x4b0ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0a4] = 2

EsoDoom.AotBlocks[0x4b0ac] = function(S)
        -- 0x0004b0ac BLT
        do local a = S.R21; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b168 else S.pc = 0x4b0b0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0ac] = 1

EsoDoom.AotBlocks[0x4b0b0] = function(S)
        -- 0x0004b0b0 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b0b4 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b0b8 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0004b0bc BNE
        if S.R15 ~= S.R18 then S.pc = 0x4b0a0 else S.pc = 0x4b0c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0b0] = 4

EsoDoom.AotBlocks[0x4b0b8] = function(S)
        -- 0x0004b0b8 LW
        S.R15 = S.mem[(S.R9 + (8))] or 0
        -- 0x0004b0bc BNE
        if S.R15 ~= S.R18 then S.pc = 0x4b0a0 else S.pc = 0x4b0c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0b8] = 2

EsoDoom.AotBlocks[0x4b0c0] = function(S)
        -- 0x0004b0c0 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x0004b0c4 BLT
        do local a = S.R15; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b0a0 else S.pc = 0x4b0c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0c0] = 2

EsoDoom.AotBlocks[0x4b0c8] = function(S)
        -- 0x0004b0c8 SUB
        S.R15 = BitAnd((S.R15 - S.R20), 0xFFFFFFFF)
        -- 0x0004b0cc ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004b0d0 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b0fc else S.pc = 0x4b0d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0c8] = 3

EsoDoom.AotBlocks[0x4b0d4] = function(S)
        -- 0x0004b0d4 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b0d8 ADD
        S.R14 = BitAnd((S.R9 + S.R20), 0xFFFFFFFF)
        -- 0x0004b0dc SW
        S.mem[(S.R14 + (0))] = S.R15
        -- 0x0004b0e0 SW
        S.mem[(S.R14 + (16))] = S.R13
        -- 0x0004b0e4 SW
        S.mem[(S.R14 + (8))] = S.R18
        -- 0x0004b0e8 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004b0ec SW
        S.mem[(S.R14 + (20))] = S.R9
        -- 0x0004b0f0 SW
        S.mem[(S.R13 + (20))] = S.R14
        -- 0x0004b0f4 SW
        S.mem[(S.R9 + (16))] = S.R14
        -- 0x0004b0f8 SW
        S.mem[(S.R9 + (0))] = S.R20
        -- 0x0004b0fc ADDI
        S.R8 = BitAnd((S.R9 + (24)), 0xFFFFFFFF)
        -- 0x0004b100 BEQ
        if S.R23 == S.R0 then S.pc = 0x4b190 else S.pc = 0x4b104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0d4] = 12

EsoDoom.AotBlocks[0x4b0fc] = function(S)
        -- 0x0004b0fc ADDI
        S.R8 = BitAnd((S.R9 + (24)), 0xFFFFFFFF)
        -- 0x0004b100 BEQ
        if S.R23 == S.R0 then S.pc = 0x4b190 else S.pc = 0x4b104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b0fc] = 2

EsoDoom.AotBlocks[0x4b104] = function(S)
        -- 0x0004b104 SW
        S.mem[(S.R9 + (4))] = S.R23
        -- 0x0004b108 SW
        S.mem[(S.R9 + (8))] = S.R25
        -- 0x0004b10c SW
        S.mem[(S.R23 + (0))] = S.R8
        -- 0x0004b110 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b114 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b118 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b11c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b120 LUI
        S.R15 = 0x1d5000
        -- 0x0004b124 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b128 SW
        S.mem[(S.R14 + (28))] = S.R13
        -- 0x0004b12c ADDI
        S.R15 = BitAnd((S.R15 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b130 SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0004b134 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b138 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b13c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b140 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b144 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b148 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b14c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b150 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b154 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b158 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b15c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b104] = 23

EsoDoom.AotBlocks[0x4b110] = function(S)
        -- 0x0004b110 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b114 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b118 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b11c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b120 LUI
        S.R15 = 0x1d5000
        -- 0x0004b124 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b128 SW
        S.mem[(S.R14 + (28))] = S.R13
        -- 0x0004b12c ADDI
        S.R15 = BitAnd((S.R15 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b130 SW
        S.mem[(S.R9 + (12))] = S.R15
        -- 0x0004b134 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b138 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b13c LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b140 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b144 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b148 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b14c LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b150 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b154 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b158 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b15c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b110] = 20

EsoDoom.AotBlocks[0x4b160] = function(S)
        -- 0x0004b160 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b164 JAL
        S.pc = 0x4b0b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b160] = 2

EsoDoom.AotBlocks[0x4b168] = function(S)
        -- 0x0004b168 ADDI
        S.R10 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x0004b16c LW
        S.R8 = S.mem[(S.R9 + (20))] or 0
        -- 0x0004b170 JAL
        S.R1 = 0x4b174
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x4b168] = 3

EsoDoom.AotBlocks[0x4b174] = function(S)
        -- 0x0004b174 LW
        S.R9 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b178 LW
        S.R8 = S.mem[(S.R9 + (16))] or 0
        -- 0x0004b17c JAL
        S.pc = 0x4b0b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b174] = 3

EsoDoom.AotBlocks[0x4b180] = function(S)
        -- 0x0004b180 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x0004b184 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004b188 JAL
        S.R1 = 0x4b18c
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b180] = 3

EsoDoom.AotBlocks[0x4b18c] = function(S)
        -- 0x0004b18c JAL
        S.pc = 0x4b0a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4b18c] = 1

EsoDoom.AotBlocks[0x4b190] = function(S)
        -- 0x0004b190 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b194 BLT
        do local a = S.R15; local b = S.R25
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b1a4 else S.pc = 0x4b198 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b190] = 2

EsoDoom.AotBlocks[0x4b198] = function(S)
        -- 0x0004b198 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0004b19c SW
        S.mem[(S.R9 + (8))] = S.R25
        -- 0x0004b1a0 JAL
        S.pc = 0x4b110
        return
end
EsoDoom.AotBlockInsnCounts[0x4b198] = 3

EsoDoom.AotBlocks[0x4b1a4] = function(S)
        -- 0x0004b1a4 LUI
        S.R10 = 0x6a000
        -- 0x0004b1a8 ADDI
        S.R10 = BitAnd((S.R10 + (1288)), 0xFFFFFFFF)
        -- 0x0004b1ac JAL
        S.R1 = 0x4b1b0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1a4] = 3

EsoDoom.AotBlocks[0x4b1b0] = function(S)
        -- 0x0004b1b0 SW
        S.mem[(S.R9 + (4))] = S.R0
        -- 0x0004b1b4 SW
        S.mem[(S.R9 + (8))] = S.R25
        -- 0x0004b1b8 JAL
        S.pc = 0x4b110
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1b0] = 3

EsoDoom.AotBlocks[0x4b1bc] = function(S)
        -- 0x0004b1bc ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b1c0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004b1c4 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b1c8 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004b1cc SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b1d0 LW
        S.R8 = S.mem[(S.R14 + (20))] or 0
        -- 0x0004b1d4 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b1d8 BEQ
        if S.R8 == S.R14 then S.pc = 0x4b210 else S.pc = 0x4b1dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1bc] = 8

EsoDoom.AotBlocks[0x4b1dc] = function(S)
        -- 0x0004b1dc SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004b1e0 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004b1e4 ADDI
        S.R9 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b1e8 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b1ec LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b1f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b1f4 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b1f8 BEQ
        if S.R15 == S.R9 then S.pc = 0x4b204 else S.pc = 0x4b1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1dc] = 8

EsoDoom.AotBlocks[0x4b1ec] = function(S)
        -- 0x0004b1ec LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b1f0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004b1f4 LW
        S.R8 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b1f8 BEQ
        if S.R15 == S.R9 then S.pc = 0x4b204 else S.pc = 0x4b1fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1ec] = 4

EsoDoom.AotBlocks[0x4b1fc] = function(S)
        -- 0x0004b1fc BLT
        do local a = S.R15; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b204 else S.pc = 0x4b200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b1fc] = 1

EsoDoom.AotBlocks[0x4b200] = function(S)
        -- 0x0004b200 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b224 else S.pc = 0x4b204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b200] = 1

EsoDoom.AotBlocks[0x4b204] = function(S)
        -- 0x0004b204 BNE
        if S.R8 ~= S.R14 then S.pc = 0x4b1ec else S.pc = 0x4b208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b204] = 1

EsoDoom.AotBlocks[0x4b208] = function(S)
        -- 0x0004b208 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b20c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b210 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b214 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b218 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b21c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b220 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b208] = 7

EsoDoom.AotBlocks[0x4b210] = function(S)
        -- 0x0004b210 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b214 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b218 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b21c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b220 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b210] = 5

EsoDoom.AotBlocks[0x4b224] = function(S)
        -- 0x0004b224 ADDI
        S.R10 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004b228 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b22c JAL
        S.R1 = 0x4b230
        S.pc = 0x4af28
        return
end
EsoDoom.AotBlockInsnCounts[0x4b224] = 3

EsoDoom.AotBlocks[0x4b230] = function(S)
        -- 0x0004b230 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b234 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b238 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b23c BNE
        if S.R8 ~= S.R14 then S.pc = 0x4b1ec else S.pc = 0x4b240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b230] = 4

EsoDoom.AotBlocks[0x4b240] = function(S)
        -- 0x0004b240 JAL
        S.pc = 0x4b208
        return
end
EsoDoom.AotBlockInsnCounts[0x4b240] = 1

EsoDoom.AotBlocks[0x4b244] = function(S)
        -- 0x0004b244 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b248 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0004b24c LW
        S.R15 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b250 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b254 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b258 LW
        S.R8 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004b25c ADDI
        S.R14 = BitAnd((S.R15 + (4)), 0xFFFFFFFF)
        -- 0x0004b260 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b264 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b310 else S.pc = 0x4b268 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b244] = 9

EsoDoom.AotBlocks[0x4b268] = function(S)
        -- 0x0004b268 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004b26c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x0004b270 LUI
        S.R18 = 0x6a000
        -- 0x0004b274 LUI
        S.R19 = 0x6a000
        -- 0x0004b278 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004b27c ADDI
        S.R19 = BitAnd((S.R19 + (1340)), 0xFFFFFFFF)
        -- 0x0004b280 ADDI
        S.R18 = BitAnd((S.R18 + (1396)), 0xFFFFFFFF)
        -- 0x0004b284 ADDI
        S.R9 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004b288 JAL
        S.pc = 0x4b2a0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b268] = 9

EsoDoom.AotBlocks[0x4b28c] = function(S)
        -- 0x0004b28c LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b290 LW
        S.R15 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004b294 ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b298 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b29c BEQ
        if S.R15 == S.R14 then S.pc = 0x4b304 else S.pc = 0x4b2a0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b28c] = 5

EsoDoom.AotBlocks[0x4b2a0] = function(S)
        -- 0x0004b2a0 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004b2a4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004b2a8 ADD
        S.R14 = BitAnd((S.R8 + S.R14), 0xFFFFFFFF)
        -- 0x0004b2ac BEQ
        if S.R15 == S.R14 then S.pc = 0x4b2b8 else S.pc = 0x4b2b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2a0] = 4

EsoDoom.AotBlocks[0x4b2b0] = function(S)
        -- 0x0004b2b0 JAL
        S.R1 = 0x4b2b4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2b0] = 1

EsoDoom.AotBlocks[0x4b2b4] = function(S)
        -- 0x0004b2b4 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b2b8 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004b2bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b2c0 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b2c4 BEQ
        if S.R14 == S.R8 then S.pc = 0x4b2d0 else S.pc = 0x4b2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2b4] = 5

EsoDoom.AotBlocks[0x4b2b8] = function(S)
        -- 0x0004b2b8 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x0004b2bc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b2c0 ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b2c4 BEQ
        if S.R14 == S.R8 then S.pc = 0x4b2d0 else S.pc = 0x4b2c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2b8] = 4

EsoDoom.AotBlocks[0x4b2c8] = function(S)
        -- 0x0004b2c8 JAL
        S.R1 = 0x4b2cc
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2c8] = 1

EsoDoom.AotBlocks[0x4b2cc] = function(S)
        -- 0x0004b2cc LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b2d0 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b2d4 BNE
        if S.R15 ~= S.R9 then S.pc = 0x4b28c else S.pc = 0x4b2d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2cc] = 3

EsoDoom.AotBlocks[0x4b2d0] = function(S)
        -- 0x0004b2d0 LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x0004b2d4 BNE
        if S.R15 ~= S.R9 then S.pc = 0x4b28c else S.pc = 0x4b2d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2d0] = 2

EsoDoom.AotBlocks[0x4b2d8] = function(S)
        -- 0x0004b2d8 LW
        S.R15 = S.mem[(S.R13 + (8))] or 0
        -- 0x0004b2dc BNE
        if S.R15 ~= S.R9 then S.pc = 0x4b28c else S.pc = 0x4b2e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2d8] = 2

EsoDoom.AotBlocks[0x4b2e0] = function(S)
        -- 0x0004b2e0 LUI
        S.R10 = 0x6a000
        -- 0x0004b2e4 ADDI
        S.R10 = BitAnd((S.R10 + (1452)), 0xFFFFFFFF)
        -- 0x0004b2e8 JAL
        S.R1 = 0x4b2ec
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2e0] = 3

EsoDoom.AotBlocks[0x4b2ec] = function(S)
        -- 0x0004b2ec LW
        S.R13 = S.mem[(S.R8 + (16))] or 0
        -- 0x0004b2f0 LW
        S.R14 = S.mem[(S.R3 + (728))] or 0
        -- 0x0004b2f4 LW
        S.R15 = S.mem[(S.R13 + (16))] or 0
        -- 0x0004b2f8 ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x0004b2fc ADDI
        S.R8 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b300 BNE
        if S.R15 ~= S.R14 then S.pc = 0x4b2a0 else S.pc = 0x4b304 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b2ec] = 6

EsoDoom.AotBlocks[0x4b304] = function(S)
        -- 0x0004b304 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b308 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b30c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b310 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b314 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b318 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b31c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b320 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b304] = 8

EsoDoom.AotBlocks[0x4b310] = function(S)
        -- 0x0004b310 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b314 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b318 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b31c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b320 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b310] = 5

EsoDoom.AotBlocks[0x4b324] = function(S)
        -- 0x0004b324 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b328 LW
        S.R10 = S.mem[(S.R10 + (-12))] or 0
        -- 0x0004b32c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b330 LUI
        S.R15 = 0x1d5000
        -- 0x0004b334 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b338 ADDI
        S.R15 = BitAnd((S.R15 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b33c ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b340 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b344 BEQ
        if S.R10 == S.R15 then S.pc = 0x4b378 else S.pc = 0x4b348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b324] = 9

EsoDoom.AotBlocks[0x4b348] = function(S)
        -- 0x0004b348 LUI
        S.R10 = 0x6a000
        -- 0x0004b34c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b350 ADDI
        S.R10 = BitAnd((S.R10 + (1496)), 0xFFFFFFFF)
        -- 0x0004b354 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x0004b358 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004b35c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x0004b360 SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x0004b364 JAL
        S.R1 = 0x4b368
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b348] = 8

EsoDoom.AotBlocks[0x4b368] = function(S)
        -- 0x0004b368 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b36c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b370 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b374 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004b378 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b37c BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b388 else S.pc = 0x4b380 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b368] = 6

EsoDoom.AotBlocks[0x4b378] = function(S)
        -- 0x0004b378 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0004b37c BGE
        do local a = S.R15; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b388 else S.pc = 0x4b380 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b378] = 2

EsoDoom.AotBlocks[0x4b380] = function(S)
        -- 0x0004b380 LW
        S.R15 = S.mem[(S.R14 + (-20))] or 0
        -- 0x0004b384 BEQ
        if S.R15 == S.R0 then S.pc = 0x4b398 else S.pc = 0x4b388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b380] = 2

EsoDoom.AotBlocks[0x4b388] = function(S)
        -- 0x0004b388 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b38c SW
        S.mem[(S.R14 + (-16))] = S.R16
        -- 0x0004b390 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b394 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b388] = 4

EsoDoom.AotBlocks[0x4b398] = function(S)
        -- 0x0004b398 LUI
        S.R10 = 0x6a000
        -- 0x0004b39c ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b3a0 ADDI
        S.R10 = BitAnd((S.R10 + (1540)), 0xFFFFFFFF)
        -- 0x0004b3a4 SW
        S.mem[(S.R2 + (4))] = S.R16
        -- 0x0004b3a8 SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x0004b3ac JAL
        S.R1 = 0x4b3b0
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b398] = 6

EsoDoom.AotBlocks[0x4b3b0] = function(S)
        -- 0x0004b3b0 LW
        S.R16 = S.mem[(S.R2 + (4))] or 0
        -- 0x0004b3b4 LW
        S.R14 = S.mem[(S.R2 + (0))] or 0
        -- 0x0004b3b8 JAL
        S.pc = 0x4b388
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3b0] = 3

EsoDoom.AotBlocks[0x4b3bc] = function(S)
        -- 0x0004b3bc LW
        S.R13 = S.mem[(S.R10 + (-12))] or 0
        -- 0x0004b3c0 LUI
        S.R14 = 0x1d5000
        -- 0x0004b3c4 ADDI
        S.R14 = BitAnd((S.R14 + (-1519)), 0xFFFFFFFF)
        -- 0x0004b3c8 BNE
        if S.R13 ~= S.R14 then S.pc = 0x4b3d8 else S.pc = 0x4b3cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3bc] = 4

EsoDoom.AotBlocks[0x4b3cc] = function(S)
        -- 0x0004b3cc SW
        S.mem[(S.R10 + (-20))] = S.R11
        -- 0x0004b3d0 SW
        S.mem[(S.R11 + (0))] = S.R10
        -- 0x0004b3d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3cc] = 3

EsoDoom.AotBlocks[0x4b3d8] = function(S)
        -- 0x0004b3d8 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b3dc SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004b3e0 LUI
        S.R10 = 0x6a000
        -- 0x0004b3e4 ADDI
        S.R10 = BitAnd((S.R10 + (1604)), 0xFFFFFFFF)
        -- 0x0004b3e8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b3ec SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b3f0 JAL
        S.R1 = 0x4b3f4
        S.pc = 0x1bb74
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3d8] = 7

EsoDoom.AotBlocks[0x4b3f4] = function(S)
        -- 0x0004b3f4 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b3f8 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b3fc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b400 SW
        S.mem[(S.R15 + (-20))] = S.R11
        -- 0x0004b404 SW
        S.mem[(S.R11 + (0))] = S.R15
        -- 0x0004b408 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b40c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b3f4] = 7

EsoDoom.AotBlocks[0x4b410] = function(S)
        -- 0x0004b410 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b414 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0004b418 LUI
        S.R18 = 0x7c000
        -- 0x0004b41c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004b420 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x0004b424 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b428 ADDI
        S.R18 = BitAnd((S.R18 + (-668)), 0xFFFFFFFF)
        -- 0x0004b42c ADDI
        S.R8 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0004b430 ADDI
        S.R11 = BitAnd((S.R2 + (7)), 0xFFFFFFFF)
        -- 0x0004b434 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b438 JAL
        S.R1 = 0x4b43c
        S.pc = 0x4b8d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b410] = 11

EsoDoom.AotBlocks[0x4b430] = function(S)
        -- 0x0004b430 ADDI
        S.R11 = BitAnd((S.R2 + (7)), 0xFFFFFFFF)
        -- 0x0004b434 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b438 JAL
        S.R1 = 0x4b43c
        S.pc = 0x4b8d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b430] = 3

EsoDoom.AotBlocks[0x4b43c] = function(S)
        -- 0x0004b43c BEQ
        if S.R10 == S.R0 then S.pc = 0x4b48c else S.pc = 0x4b440 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b43c] = 1

EsoDoom.AotBlocks[0x4b440] = function(S)
        -- 0x0004b440 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b444 LBU
        do local a = S.R2 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b448 BEQ
        if S.R14 == S.R0 then S.pc = 0x4b4dc else S.pc = 0x4b44c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b440] = 3

EsoDoom.AotBlocks[0x4b44c] = function(S)
        -- 0x0004b44c LW
        S.R14 = S.mem[(S.R3 + (736))] or 0
        -- 0x0004b450 BEQ
        if S.R15 == S.R8 then S.pc = 0x4b4fc else S.pc = 0x4b454 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b44c] = 2

EsoDoom.AotBlocks[0x4b454] = function(S)
        -- 0x0004b454 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004b458 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004b45c BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b520 else S.pc = 0x4b460 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b454] = 3

EsoDoom.AotBlocks[0x4b460] = function(S)
        -- 0x0004b460 SLLI
        S.R14 = BitAnd((S.R15 * 16777216), 0xFFFFFFFF)
        -- 0x0004b464 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x0004b468 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b558 else S.pc = 0x4b46c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b460] = 3

EsoDoom.AotBlocks[0x4b46c] = function(S)
        -- 0x0004b46c ADD
        S.R14 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x0004b470 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b474 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0004b478 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4b514 else S.pc = 0x4b47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b46c] = 4

EsoDoom.AotBlocks[0x4b474] = function(S)
        -- 0x0004b474 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x0004b478 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4b514 else S.pc = 0x4b47c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b474] = 2

EsoDoom.AotBlocks[0x4b47c] = function(S)
        -- 0x0004b47c ADDI
        S.R11 = BitAnd((S.R2 + (7)), 0xFFFFFFFF)
        -- 0x0004b480 ADDI
        S.R10 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b484 JAL
        S.R1 = 0x4b488
        S.pc = 0x4b8d0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b47c] = 3

EsoDoom.AotBlocks[0x4b488] = function(S)
        -- 0x0004b488 BNE
        if S.R10 ~= S.R0 then S.pc = 0x4b440 else S.pc = 0x4b48c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b488] = 1

EsoDoom.AotBlocks[0x4b48c] = function(S)
        -- 0x0004b48c JAL
        S.R1 = 0x4b490
        S.pc = 0x4b918
        return
end
EsoDoom.AotBlockInsnCounts[0x4b48c] = 1

EsoDoom.AotBlocks[0x4b490] = function(S)
        -- 0x0004b490 JAL
        S.R1 = 0x4b494
        S.pc = 0x4b92c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b490] = 1

EsoDoom.AotBlocks[0x4b494] = function(S)
        -- 0x0004b494 JAL
        S.R1 = 0x4b498
        S.pc = 0x4b940
        return
end
EsoDoom.AotBlockInsnCounts[0x4b494] = 1

EsoDoom.AotBlocks[0x4b498] = function(S)
        -- 0x0004b498 LW
        S.R15 = S.mem[(S.R3 + (732))] or 0
        -- 0x0004b49c ANDI
        S.R8 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x0004b4a0 BEQ
        if S.R15 == S.R8 then S.pc = 0x4b4c4 else S.pc = 0x4b4a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b498] = 3

EsoDoom.AotBlocks[0x4b4a4] = function(S)
        -- 0x0004b4a4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004b4a8 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b4ac SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x0004b4b0 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b4b4 SW
        S.mem[(S.R2 + (24))] = S.R0
        -- 0x0004b4b8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004b4bc JAL
        S.R1 = 0x4b4c0
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4a4] = 7

EsoDoom.AotBlocks[0x4b4c0] = function(S)
        -- 0x0004b4c0 SW
        S.mem[(S.R3 + (732))] = S.R8
        -- 0x0004b4c4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b4c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b4cc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b4d0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b4d4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b4d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4c0] = 7

EsoDoom.AotBlocks[0x4b4c4] = function(S)
        -- 0x0004b4c4 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b4c8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004b4cc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004b4d0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004b4d4 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b4d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4c4] = 6

EsoDoom.AotBlocks[0x4b4dc] = function(S)
        -- 0x0004b4dc ADDI
        S.R14 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x0004b4e0 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b528 else S.pc = 0x4b4e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4dc] = 2

EsoDoom.AotBlocks[0x4b4e4] = function(S)
        -- 0x0004b4e4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b4e8 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004b4ec SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b4f0 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x0004b4f4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4b48c else S.pc = 0x4b4f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4e4] = 5

EsoDoom.AotBlocks[0x4b4f8] = function(S)
        -- 0x0004b4f8 JAL
        S.pc = 0x4b544
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4f8] = 1

EsoDoom.AotBlocks[0x4b4fc] = function(S)
        -- 0x0004b4fc ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b500 SW
        S.mem[(S.R3 + (736))] = S.R14
        -- 0x0004b504 SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x0004b508 SW
        S.mem[(S.R2 + (16))] = S.R8
        -- 0x0004b50c BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b550 else S.pc = 0x4b510 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b4fc] = 5

EsoDoom.AotBlocks[0x4b510] = function(S)
        -- 0x0004b510 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b514 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b518 JAL
        S.R1 = 0x4b51c
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b510] = 3

EsoDoom.AotBlocks[0x4b514] = function(S)
        -- 0x0004b514 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b518 JAL
        S.R1 = 0x4b51c
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b514] = 2

EsoDoom.AotBlocks[0x4b51c] = function(S)
        -- 0x0004b51c JAL
        S.pc = 0x4b430
        return
end
EsoDoom.AotBlockInsnCounts[0x4b51c] = 1

EsoDoom.AotBlocks[0x4b520] = function(S)
        -- 0x0004b520 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b524 JAL
        S.pc = 0x4b474
        return
end
EsoDoom.AotBlockInsnCounts[0x4b520] = 2

EsoDoom.AotBlocks[0x4b528] = function(S)
        -- 0x0004b528 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x0004b52c LW
        S.R15 = S.mem[(S.R3 + (736))] or 0
        -- 0x0004b530 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b534 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x0004b538 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0004b53c SW
        S.mem[(S.R3 + (736))] = S.R15
        -- 0x0004b540 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004b544 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b548 JAL
        S.R1 = 0x4b54c
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b528] = 9

EsoDoom.AotBlocks[0x4b544] = function(S)
        -- 0x0004b544 ADDI
        S.R10 = BitAnd((S.R2 + (12)), 0xFFFFFFFF)
        -- 0x0004b548 JAL
        S.R1 = 0x4b54c
        S.pc = 0x1281c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b544] = 2

EsoDoom.AotBlocks[0x4b54c] = function(S)
        -- 0x0004b54c JAL
        S.pc = 0x4b48c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b54c] = 1

EsoDoom.AotBlocks[0x4b550] = function(S)
        -- 0x0004b550 SW
        S.mem[(S.R2 + (20))] = S.R8
        -- 0x0004b554 JAL
        S.pc = 0x4b514
        return
end
EsoDoom.AotBlockInsnCounts[0x4b550] = 2

EsoDoom.AotBlocks[0x4b558] = function(S)
        -- 0x0004b558 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b55c JAL
        S.pc = 0x4b474
        return
end
EsoDoom.AotBlockInsnCounts[0x4b558] = 2

EsoDoom.AotBlocks[0x4b560] = function(S)
        -- 0x0004b560 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b560] = 1

EsoDoom.AotBlocks[0x4b564] = function(S)
        -- 0x0004b564 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b568 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b56c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004b570 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0004b574 ADDI
        S.R9 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0004b578 ADDI
        S.R18 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x0004b57c LUI
        S.R16 = 0x4cc000
        -- 0x0004b580 LUI
        S.R8 = 0x4cc000
        -- 0x0004b584 LUI
        S.R10 = 0x6a000
        -- 0x0004b588 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b58c ADDI
        S.R8 = BitAnd((S.R8 + (-512)), 0xFFFFFFFF)
        -- 0x0004b590 ADDI
        S.R16 = BitAnd((S.R16 + (-492)), 0xFFFFFFFF)
        -- 0x0004b594 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004b598 ADDI
        S.R14 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b59c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b5a0 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b5a4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b5a8 ADDI
        S.R10 = BitAnd((S.R10 + (1660)), 0xFFFFFFFF)
        -- 0x0004b5ac SW
        S.mem[(S.R8 + (16))] = S.R15
        -- 0x0004b5b0 SW
        S.mem[(S.R16 + (0))] = S.R0
        -- 0x0004b5b4 SW
        S.mem[(S.R16 + (4))] = S.R0
        -- 0x0004b5b8 SW
        S.mem[(S.R16 + (8))] = S.R0
        -- 0x0004b5bc SW
        S.mem[(S.R16 + (12))] = S.R0
        -- 0x0004b5c0 SW
        S.mem[(S.R16 + (16))] = S.R0
        -- 0x0004b5c4 SW
        S.mem[(S.R16 + (20))] = S.R0
        -- 0x0004b5c8 SW
        S.mem[(S.R16 + (24))] = S.R0
        -- 0x0004b5cc SW
        S.mem[(S.R16 + (28))] = S.R0
        -- 0x0004b5d0 SW
        S.mem[(S.R8 + (0))] = S.R9
        -- 0x0004b5d4 SW
        S.mem[(S.R8 + (8))] = S.R9
        -- 0x0004b5d8 SW
        S.mem[(S.R8 + (4))] = S.R18
        -- 0x0004b5dc SW
        S.mem[(S.R8 + (12))] = S.R18
        -- 0x0004b5e0 JAL
        S.R1 = 0x4b5e4
        S.pc = 0x52fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b564] = 32

EsoDoom.AotBlocks[0x4b5e4] = function(S)
        -- 0x0004b5e4 LW
        S.R15 = S.mem[(S.R8 + (44))] or 0
        -- 0x0004b5e8 LW
        S.R17 = S.mem[(S.R8 + (36))] or 0
        -- 0x0004b5ec LW
        S.R16 = S.mem[(S.R8 + (28))] or 0
        -- 0x0004b5f0 SW
        S.mem[(S.R2 + (0))] = S.R15
        -- 0x0004b5f4 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x0004b5f8 LW
        S.R14 = S.mem[(S.R8 + (48))] or 0
        -- 0x0004b5fc LW
        S.R13 = S.mem[(S.R8 + (40))] or 0
        -- 0x0004b600 LW
        S.R12 = S.mem[(S.R8 + (32))] or 0
        -- 0x0004b604 LW
        S.R11 = S.mem[(S.R8 + (24))] or 0
        -- 0x0004b608 LUI
        S.R10 = 0x6a000
        -- 0x0004b60c ADDI
        S.R10 = BitAnd((S.R10 + (1752)), 0xFFFFFFFF)
        -- 0x0004b610 JAL
        S.R1 = 0x4b614
        S.pc = 0x52fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b5e4] = 12

EsoDoom.AotBlocks[0x4b614] = function(S)
        -- 0x0004b614 LUI
        S.R10 = 0x6a000
        -- 0x0004b618 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004b61c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x0004b620 ADDI
        S.R10 = BitAnd((S.R10 + (1856)), 0xFFFFFFFF)
        -- 0x0004b624 JAL
        S.R1 = 0x4b628
        S.pc = 0x52fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b614] = 5

EsoDoom.AotBlocks[0x4b628] = function(S)
        -- 0x0004b628 LUI
        S.R10 = 0x6a000
        -- 0x0004b62c ADDI
        S.R10 = BitAnd((S.R10 + (1908)), 0xFFFFFFFF)
        -- 0x0004b630 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b634 JAL
        S.R1 = 0x4b638
        S.pc = 0x1c10c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b628] = 4

EsoDoom.AotBlocks[0x4b638] = function(S)
        -- 0x0004b638 BLT
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4b6c0 else S.pc = 0x4b63c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b638] = 1

EsoDoom.AotBlocks[0x4b63c] = function(S)
        -- 0x0004b63c LW
        S.R11 = S.mem[(S.R8 + (0))] or 0
        -- 0x0004b640 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004b644 LUI
        S.R13 = 0xccccd000
        -- 0x0004b648 ADDI
        S.R13 = BitAnd((S.R13 + (-819)), 0xFFFFFFFF)
        -- 0x0004b64c LUI
        S.R14 = 0x51eb8000
        -- 0x0004b650 MULHU
        S.R11 = math.floor((S.R11 * S.R13) / 0x100000000)
        -- 0x0004b654 ADDI
        S.R14 = BitAnd((S.R14 + (1311)), 0xFFFFFFFF)
        -- 0x0004b658 MULHU
        S.R15 = math.floor((S.R15 * S.R14) / 0x100000000)
        -- 0x0004b65c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x0004b660 SW
        S.mem[(S.R3 + (-1344))] = S.R11
        -- 0x0004b664 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0004b668 BLTU
        if S.R15 < S.R11 then S.pc = 0x4b6b4 else S.pc = 0x4b66c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b63c] = 12

EsoDoom.AotBlocks[0x4b66c] = function(S)
        -- 0x0004b66c LUI
        S.R10 = 0x6a000
        -- 0x0004b670 ADDI
        S.R10 = BitAnd((S.R10 + (1956)), 0xFFFFFFFF)
        -- 0x0004b674 JAL
        S.R1 = 0x4b678
        S.pc = 0x52fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b66c] = 3

EsoDoom.AotBlocks[0x4b678] = function(S)
        -- 0x0004b678 LUI
        S.R10 = 0x10000
        -- 0x0004b67c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b680 ADDI
        S.R10 = BitAnd((S.R10 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b684 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b688 JAL
        S.R1 = 0x4b68c
        S.pc = 0x4b028
        return
end
EsoDoom.AotBlockInsnCounts[0x4b678] = 5

EsoDoom.AotBlocks[0x4b68c] = function(S)
        -- 0x0004b68c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b690 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b694 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004b698 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b69c ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b6a0 SW
        S.mem[(S.R3 + (752))] = S.R10
        -- 0x0004b6a4 SW
        S.mem[(S.R3 + (764))] = S.R10
        -- 0x0004b6a8 SW
        S.mem[(S.R3 + (744))] = S.R14
        -- 0x0004b6ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b6b0 JAL
        S.pc = 0x4b560
        return
end
EsoDoom.AotBlockInsnCounts[0x4b68c] = 10

EsoDoom.AotBlocks[0x4b6b4] = function(S)
        -- 0x0004b6b4 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b6b8 SW
        S.mem[(S.R3 + (-1344))] = S.R15
        -- 0x0004b6bc JAL
        S.pc = 0x4b66c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6b4] = 3

EsoDoom.AotBlocks[0x4b6c0] = function(S)
        -- 0x0004b6c0 LW
        S.R15 = S.mem[(S.R3 + (-616))] or 0
        -- 0x0004b6c4 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x0004b6c8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x0004b6cc LW
        S.R10 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004b6d0 JAL
        S.R1 = 0x4b6d4
        S.pc = 0x4bb14
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6c0] = 5

EsoDoom.AotBlocks[0x4b6d4] = function(S)
        -- 0x0004b6d4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b6d8 LUI
        S.R10 = 0x6a000
        -- 0x0004b6dc ADDI
        S.R10 = BitAnd((S.R10 + (1920)), 0xFFFFFFFF)
        -- 0x0004b6e0 SW
        S.mem[(S.R3 + (-1344))] = S.R11
        -- 0x0004b6e4 JAL
        S.R1 = 0x4b6e8
        S.pc = 0x52fd0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6d4] = 5

EsoDoom.AotBlocks[0x4b6e8] = function(S)
        -- 0x0004b6e8 JAL
        S.pc = 0x4b678
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6e8] = 1

EsoDoom.AotBlocks[0x4b6ec] = function(S)
        -- 0x0004b6ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6ec] = 1

EsoDoom.AotBlocks[0x4b6f0] = function(S)
        -- 0x0004b6f0 JAL
        S.pc = 0x4b410
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6f0] = 1

EsoDoom.AotBlocks[0x4b6f4] = function(S)
        -- 0x0004b6f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6f4] = 1

EsoDoom.AotBlocks[0x4b6f8] = function(S)
        -- 0x0004b6f8 JAL
        S.pc = 0x4b85c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6f8] = 1

EsoDoom.AotBlocks[0x4b6fc] = function(S)
        -- 0x0004b6fc LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x0004b700 LUI
        S.R12 = 0x10000
        -- 0x0004b704 ADDI
        S.R12 = BitAnd((S.R12 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b708 JAL
        S.pc = 0x4bad8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b6fc] = 4

EsoDoom.AotBlocks[0x4b70c] = function(S)
        -- 0x0004b70c LW
        S.R14 = S.mem[(S.R3 + (740))] or 0
        -- 0x0004b710 LUI
        S.R15 = 0x6b000
        -- 0x0004b714 ADDI
        S.R15 = BitAnd((S.R15 + (1696)), 0xFFFFFFFF)
        -- 0x0004b718 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x0004b71c LUI
        S.R11 = 0x4cc000
        -- 0x0004b720 ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004b724 ADDI
        S.R11 = BitAnd((S.R11 + (-1536)), 0xFFFFFFFF)
        -- 0x0004b728 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b72c ADDI
        S.R16 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0004b730 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004b734 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004b738 SB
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
        -- 0x0004b73c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b740 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b744 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b748 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b74c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b750 SB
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
        -- 0x0004b754 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b758 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b75c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b760 SB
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
        -- 0x0004b764 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b768 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b76c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b770 SB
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
        -- 0x0004b774 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4b730 else S.pc = 0x4b778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b70c] = 27

EsoDoom.AotBlocks[0x4b730] = function(S)
        -- 0x0004b730 SLLI
        S.R15 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x0004b734 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004b738 SB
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
        -- 0x0004b73c LBU
        do local a = S.R10 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b740 ADDI
        S.R10 = BitAnd((S.R10 + (3)), 0xFFFFFFFF)
        -- 0x0004b744 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004b748 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b74c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b750 SB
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
        -- 0x0004b754 LBU
        do local a = S.R10 + (-2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b758 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b75c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b760 SB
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
        -- 0x0004b764 LBU
        do local a = S.R10 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b768 ADD
        S.R13 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x0004b76c LBU
        do local a = S.R13 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004b770 SB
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
        -- 0x0004b774 BNE
        if S.R14 ~= S.R16 then S.pc = 0x4b730 else S.pc = 0x4b778 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b730] = 18

EsoDoom.AotBlocks[0x4b778] = function(S)
        -- 0x0004b778 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b77c SW
        S.mem[(S.R3 + (756))] = S.R14
        -- 0x0004b780 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b778] = 3

EsoDoom.AotBlocks[0x4b784] = function(S)
        -- 0x0004b784 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004b788 LUI
        S.R15 = 0x6a000
        -- 0x0004b78c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004b790 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b794 ADDI
        S.R10 = BitAnd((S.R15 + (2000)), 0xFFFFFFFF)
        -- 0x0004b798 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004b79c SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x0004b7a0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004b7a4 JAL
        S.R1 = 0x4b7a8
        S.pc = 0x53198
        return
end
EsoDoom.AotBlockInsnCounts[0x4b784] = 9

EsoDoom.AotBlocks[0x4b7a8] = function(S)
        -- 0x0004b7a8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b7ac LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004b7b0 MUL
        do local a = S.R8; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R8 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7b4 MUL
        do local a = S.R11; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R11 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7b8 MUL
        do local a = S.R12; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b7bc ADD
        S.R8 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x0004b7c0 ADD
        S.R14 = BitAnd((S.R8 + S.R12), 0xFFFFFFFF)
        -- 0x0004b7c4 BEQ
        if S.R14 == S.R0 then S.pc = 0x4b800 else S.pc = 0x4b7c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7a8] = 8

EsoDoom.AotBlocks[0x4b7c8] = function(S)
        -- 0x0004b7c8 LUI
        S.R13 = 0x80000000
        -- 0x0004b7cc ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0004b7d0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b7d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b7d8 ADDI
        S.R12 = BitAnd((S.R0 + (256)), 0xFFFFFFFF)
        -- 0x0004b7dc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b7e8 else S.pc = 0x4b7e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7c8] = 6

EsoDoom.AotBlocks[0x4b7dc] = function(S)
        -- 0x0004b7dc BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4b7e8 else S.pc = 0x4b7e0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7dc] = 1

EsoDoom.AotBlocks[0x4b7e0] = function(S)
        -- 0x0004b7e0 ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b7e4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b7e8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b7ec BNE
        if S.R15 ~= S.R12 then S.pc = 0x4b7dc else S.pc = 0x4b7f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7e0] = 4

EsoDoom.AotBlocks[0x4b7e8] = function(S)
        -- 0x0004b7e8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b7ec BNE
        if S.R15 ~= S.R12 then S.pc = 0x4b7dc else S.pc = 0x4b7f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7e8] = 2

EsoDoom.AotBlocks[0x4b7f0] = function(S)
        -- 0x0004b7f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004b7f4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b7f8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004b7fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b7f0] = 4

EsoDoom.AotBlocks[0x4b800] = function(S)
        -- 0x0004b800 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b804 JAL
        S.pc = 0x4b7f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b800] = 2

EsoDoom.AotBlocks[0x4b808] = function(S)
        -- 0x0004b808 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b808] = 1

EsoDoom.AotBlocks[0x4b80c] = function(S)
        -- 0x0004b80c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b80c] = 1

EsoDoom.AotBlocks[0x4b810] = function(S)
        -- 0x0004b810 JAL
        S.pc = 0x4b954
        return
end
EsoDoom.AotBlockInsnCounts[0x4b810] = 1

EsoDoom.AotBlocks[0x4b814] = function(S)
        -- 0x0004b814 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b814] = 1

EsoDoom.AotBlocks[0x4b818] = function(S)
        -- 0x0004b818 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b818] = 1

EsoDoom.AotBlocks[0x4b81c] = function(S)
        -- 0x0004b81c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b81c] = 1

EsoDoom.AotBlocks[0x4b820] = function(S)
        -- 0x0004b820 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b820] = 1

EsoDoom.AotBlocks[0x4b824] = function(S)
        -- 0x0004b824 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b824] = 1

EsoDoom.AotBlocks[0x4b828] = function(S)
        -- 0x0004b828 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b828] = 1

EsoDoom.AotBlocks[0x4b82c] = function(S)
        -- 0x0004b82c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004b830 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004b834 SW
        S.mem[(S.R3 + (-612))] = S.R10
        -- 0x0004b838 SW
        S.mem[(S.R3 + (-616))] = S.R11
        -- 0x0004b83c JAL
        S.R1 = 0x4b840
        S.pc = 0x1c2e0
        return
end
EsoDoom.AotBlockInsnCounts[0x4b82c] = 5

EsoDoom.AotBlocks[0x4b840] = function(S)
        -- 0x0004b840 JAL
        S.R1 = 0x4b844
        S.pc = 0x4b850
        return
end
EsoDoom.AotBlockInsnCounts[0x4b840] = 1

EsoDoom.AotBlocks[0x4b844] = function(S)
        -- 0x0004b844 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004b848 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b84c JAL
        S.pc = 0x140d8
        return
end
EsoDoom.AotBlockInsnCounts[0x4b844] = 3

EsoDoom.AotBlocks[0x4b850] = function(S)
        -- 0x0004b850 ADDI
        S.R17 = BitAnd((S.R0 + (101)), 0xFFFFFFFF)
        -- 0x0004b854 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b858
        return
end
EsoDoom.AotBlockInsnCounts[0x4b850] = 2

EsoDoom.AotBlocks[0x4b858] = function(S)
        -- 0x0004b858 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b858] = 1

EsoDoom.AotBlocks[0x4b85c] = function(S)
        -- 0x0004b85c LW
        S.R15 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b860 ADDI
        S.R17 = BitAnd((S.R0 + (102)), 0xFFFFFFFF)
        -- 0x0004b864 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b868 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b86c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b85c] = 4

EsoDoom.AotBlocks[0x4b86c] = function(S)
        -- 0x0004b86c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b86c] = 1

EsoDoom.AotBlocks[0x4b870] = function(S)
        -- 0x0004b870 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b874 ADDI
        S.R17 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x0004b878 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b87c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b880
        return
end
EsoDoom.AotBlockInsnCounts[0x4b870] = 4

EsoDoom.AotBlocks[0x4b880] = function(S)
        -- 0x0004b880 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b880] = 1

EsoDoom.AotBlocks[0x4b884] = function(S)
        -- 0x0004b884 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0004b888 ADDI
        S.R11 = BitAnd((S.R2 + (8)), 0xFFFFFFFF)
        -- 0x0004b88c ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004b890 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004b894 JAL
        S.R1 = 0x4b898
        S.pc = 0x5476c
        return
end
EsoDoom.AotBlockInsnCounts[0x4b884] = 5

EsoDoom.AotBlocks[0x4b898] = function(S)
        -- 0x0004b898 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004b89c LUI
        S.R15 = 0x10625000
        -- 0x0004b8a0 LW
        S.R10 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004b8a4 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x0004b8a8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x0004b8ac ADDI
        S.R13 = BitAnd((S.R0 + (1000)), 0xFFFFFFFF)
        -- 0x0004b8b0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004b8b4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x0004b8b8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004b8bc MUL
        do local a = S.R10; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004b8c0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x0004b8c4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0004b8c8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0004b8cc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b898] = 14

EsoDoom.AotBlocks[0x4b8d0] = function(S)
        -- 0x0004b8d0 LW
        S.R15 = S.mem[(S.R3 + (768))] or 0
        -- 0x0004b8d4 LW
        S.R14 = S.mem[(S.R3 + (772))] or 0
        -- 0x0004b8d8 BEQ
        if S.R15 == S.R14 then S.pc = 0x4b910 else S.pc = 0x4b8dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8d0] = 3

EsoDoom.AotBlocks[0x4b8dc] = function(S)
        -- 0x0004b8dc LUI
        S.R14 = 0x4cc000
        -- 0x0004b8e0 SLLI
        S.R12 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x0004b8e4 ADDI
        S.R14 = BitAnd((S.R14 + (-428)), 0xFFFFFFFF)
        -- 0x0004b8e8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004b8ec LHU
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
        -- 0x0004b8f0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004b8f4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xf)
        -- 0x0004b8f8 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x0004b8fc SW
        S.mem[(S.R10 + (0))] = S.R12
        -- 0x0004b900 SW
        S.mem[(S.R3 + (768))] = S.R15
        -- 0x0004b904 SB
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
        -- 0x0004b908 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004b90c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b8dc] = 13

EsoDoom.AotBlocks[0x4b910] = function(S)
        -- 0x0004b910 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004b914 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b910] = 2

EsoDoom.AotBlocks[0x4b918] = function(S)
        -- 0x0004b918 ADDI
        S.R17 = BitAnd((S.R0 + (112)), 0xFFFFFFFF)
        -- 0x0004b91c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b920
        return
end
EsoDoom.AotBlockInsnCounts[0x4b918] = 2

EsoDoom.AotBlocks[0x4b920] = function(S)
        -- 0x0004b920 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b924 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b928 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b920] = 3

EsoDoom.AotBlocks[0x4b92c] = function(S)
        -- 0x0004b92c ADDI
        S.R17 = BitAnd((S.R0 + (113)), 0xFFFFFFFF)
        -- 0x0004b930 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b934
        return
end
EsoDoom.AotBlockInsnCounts[0x4b92c] = 2

EsoDoom.AotBlocks[0x4b934] = function(S)
        -- 0x0004b934 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b938 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b93c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b934] = 3

EsoDoom.AotBlocks[0x4b940] = function(S)
        -- 0x0004b940 ADDI
        S.R17 = BitAnd((S.R0 + (114)), 0xFFFFFFFF)
        -- 0x0004b944 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b948
        return
end
EsoDoom.AotBlockInsnCounts[0x4b940] = 2

EsoDoom.AotBlocks[0x4b948] = function(S)
        -- 0x0004b948 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b94c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b950 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b948] = 3

EsoDoom.AotBlocks[0x4b954] = function(S)
        -- 0x0004b954 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b954] = 1

EsoDoom.AotBlocks[0x4b958] = function(S)
        -- 0x0004b958 LW
        S.R7 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b95c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b960 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b964 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b968 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b96c ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b970 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b974 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b978 ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b97c ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b980 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b984 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b988 ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b98c ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b990 ADDI
        S.R17 = BitAnd((S.R0 + (105)), 0xFFFFFFFF)
        -- 0x0004b994 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b998
        return
end
EsoDoom.AotBlockInsnCounts[0x4b958] = 16

EsoDoom.AotBlocks[0x4b998] = function(S)
        -- 0x0004b998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b998] = 1

EsoDoom.AotBlocks[0x4b99c] = function(S)
        -- 0x0004b99c LW
        S.R7 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b9a0 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a4 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b9a8 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b9ac ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b9b0 ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004b9b4 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004b9b8 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004b9bc ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c0 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c4 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004b9c8 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004b9cc ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d0 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004b9d4 ADDI
        S.R17 = BitAnd((S.R0 + (106)), 0xFFFFFFFF)
        -- 0x0004b9d8 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4b9dc
        return
end
EsoDoom.AotBlockInsnCounts[0x4b99c] = 16

EsoDoom.AotBlocks[0x4b9dc] = function(S)
        -- 0x0004b9dc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9dc] = 1

EsoDoom.AotBlocks[0x4b9e0] = function(S)
        -- 0x0004b9e0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0004b9e4 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x0004b9e8 ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004b9ec LW
        S.R8 = S.mem[(S.R3 + (764))] or 0
        -- 0x0004b9f0 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004b9f4 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004b9f8 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004b9fc ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba00 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba04 ADDI
        S.R7 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ba08 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ba0c ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ba10 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ba14 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004ba18 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004ba1c ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004ba20 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004ba24 ADDI
        S.R31 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004ba28 ADDI
        S.R17 = BitAnd((S.R0 + (107)), 0xFFFFFFFF)
        -- 0x0004ba2c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4ba30
        return
end
EsoDoom.AotBlockInsnCounts[0x4b9e0] = 20

EsoDoom.AotBlocks[0x4ba30] = function(S)
        -- 0x0004ba30 LW
        S.R8 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004ba34 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004ba38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba30] = 3

EsoDoom.AotBlocks[0x4ba3c] = function(S)
        -- 0x0004ba3c ADDI
        S.R6 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba40 ADDI
        S.R28 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba44 ADDI
        S.R29 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ba48 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ba4c ADDI
        S.R31 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba50 ADDI
        S.R5 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba54 ADDI
        S.R7 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004ba58 ADDI
        S.R10 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004ba5c ADDI
        S.R11 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004ba60 ADDI
        S.R12 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004ba64 ADDI
        S.R13 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004ba68 ADDI
        S.R14 = BitAnd((S.R31 + (0)), 0xFFFFFFFF)
        -- 0x0004ba6c ADDI
        S.R15 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x0004ba70 ADDI
        S.R16 = BitAnd((S.R7 + (0)), 0xFFFFFFFF)
        -- 0x0004ba74 ADDI
        S.R17 = BitAnd((S.R0 + (108)), 0xFFFFFFFF)
        -- 0x0004ba78 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4ba7c
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba3c] = 16

EsoDoom.AotBlocks[0x4ba7c] = function(S)
        -- 0x0004ba7c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba7c] = 1

EsoDoom.AotBlocks[0x4ba80] = function(S)
        -- 0x0004ba80 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004ba84 ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004ba88 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004ba8c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004ba90 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004ba94 ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004ba98 ADDI
        S.R17 = BitAnd((S.R0 + (109)), 0xFFFFFFFF)
        -- 0x0004ba9c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4baa0
        return
end
EsoDoom.AotBlockInsnCounts[0x4ba80] = 8

EsoDoom.AotBlocks[0x4baa0] = function(S)
        -- 0x0004baa0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4baa0] = 1

EsoDoom.AotBlocks[0x4baa4] = function(S)
        -- 0x0004baa4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004baa8 ADDI
        S.R16 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004baac ADDI
        S.R6 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bab0 ADDI
        S.R28 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bab4 ADDI
        S.R29 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004bab8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004babc ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x0004bac0 ADDI
        S.R12 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0004bac4 ADDI
        S.R13 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004bac8 ADDI
        S.R14 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x0004bacc ADDI
        S.R17 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x0004bad0 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4bad4
        return
end
EsoDoom.AotBlockInsnCounts[0x4baa4] = 12

EsoDoom.AotBlocks[0x4bad4] = function(S)
        -- 0x0004bad4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bad4] = 1

EsoDoom.AotBlocks[0x4bad8] = function(S)
        -- 0x0004bad8 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004badc ADDI
        S.R14 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bae0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bae4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bae8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004baec ADDI
        S.R12 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004baf0 ADDI
        S.R17 = BitAnd((S.R0 + (111)), 0xFFFFFFFF)
        -- 0x0004baf4 ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x4baf8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bad8] = 8

EsoDoom.AotBlocks[0x4baf8] = function(S)
        -- 0x0004baf8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bafc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4baf8] = 2

EsoDoom.AotBlocks[0x4bb00] = function(S)
        -- 0x0004bb00 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb04 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb08 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb0c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb10 JAL
        S.pc = 0x54d6c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb00] = 5

EsoDoom.AotBlocks[0x4bb14] = function(S)
        -- 0x0004bb14 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004bb18 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bb1c JAL
        S.pc = 0x4e568
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb14] = 3

EsoDoom.AotBlocks[0x4bb20] = function(S)
        -- 0x0004bb20 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb24 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bb28 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bb2c ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bb30 JAL
        S.pc = 0x4bb34
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb20] = 5

EsoDoom.AotBlocks[0x4bb34] = function(S)
        -- 0x0004bb34 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x0004bb38 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004bb3c SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004bb40 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bb44 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bb48 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb4c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x0004bb50 BNE
        if S.R14 ~= S.R0 then S.pc = 0x4bc18 else S.pc = 0x4bb54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb34] = 8

EsoDoom.AotBlocks[0x4bb54] = function(S)
        -- 0x0004bb54 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4bc98 else S.pc = 0x4bb58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb54] = 1

EsoDoom.AotBlocks[0x4bb58] = function(S)
        -- 0x0004bb58 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bb5c SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bb60 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bb64 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bb68 JAL
        S.R1 = 0x4bb6c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb58] = 5

EsoDoom.AotBlocks[0x4bb6c] = function(S)
        -- 0x0004bb6c ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bb74 JAL
        S.R1 = 0x4bb78
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb6c] = 3

EsoDoom.AotBlocks[0x4bb78] = function(S)
        -- 0x0004bb78 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb7c BEQ
        if S.R10 == S.R0 then S.pc = 0x4bc80 else S.pc = 0x4bb80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb78] = 2

EsoDoom.AotBlocks[0x4bb80] = function(S)
        -- 0x0004bb80 LW
        S.R12 = S.mem[(S.R10 + (-4))] or 0
        -- 0x0004bb84 ADDI
        S.R13 = BitAnd((S.R0 + (36)), 0xFFFFFFFF)
        -- 0x0004bb88 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004bb8c ADDI
        S.R12 = BitAnd((S.R12 + (-4)), 0xFFFFFFFF)
        -- 0x0004bb90 BLTU
        if S.R13 < S.R12 then S.pc = 0x4bbe0 else S.pc = 0x4bb94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb80] = 5

EsoDoom.AotBlocks[0x4bb94] = function(S)
        -- 0x0004bb94 ADDI
        S.R11 = BitAnd((S.R0 + (19)), 0xFFFFFFFF)
        -- 0x0004bb98 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bb9c BGEU
        if S.R11 >= S.R12 then S.pc = 0x4bbc0 else S.pc = 0x4bba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bb94] = 3

EsoDoom.AotBlocks[0x4bba0] = function(S)
        -- 0x0004bba0 SW
        S.mem[(S.R10 + (0))] = S.R0
        -- 0x0004bba4 SW
        S.mem[(S.R10 + (4))] = S.R0
        -- 0x0004bba8 ADDI
        S.R14 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x0004bbac BGEU
        if S.R14 >= S.R12 then S.pc = 0x4bc04 else S.pc = 0x4bbb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bba0] = 4

EsoDoom.AotBlocks[0x4bbb0] = function(S)
        -- 0x0004bbb0 SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x0004bbb4 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x0004bbb8 ADDI
        S.R14 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x0004bbbc BEQ
        if S.R12 == S.R13 then S.pc = 0x4bca4 else S.pc = 0x4bbc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbb0] = 4

EsoDoom.AotBlocks[0x4bbc0] = function(S)
        -- 0x0004bbc0 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004bbc4 SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004bbc8 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004bbcc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbd0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbd4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbd8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bbdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbc0] = 8

EsoDoom.AotBlocks[0x4bbcc] = function(S)
        -- 0x0004bbcc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbd0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbd4 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbd8 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bbdc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbcc] = 5

EsoDoom.AotBlocks[0x4bbe0] = function(S)
        -- 0x0004bbe0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bbe4 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004bbe8 JAL
        S.R1 = 0x4bbec
        S.pc = 0x548a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbe0] = 3

EsoDoom.AotBlocks[0x4bbec] = function(S)
        -- 0x0004bbec LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004bbf0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bbf4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bbf8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bbfc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bc00 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bbec] = 6

EsoDoom.AotBlocks[0x4bc04] = function(S)
        -- 0x0004bc04 ADDI
        S.R14 = BitAnd((S.R10 + (8)), 0xFFFFFFFF)
        -- 0x0004bc08 SW
        S.mem[(S.R14 + (0))] = S.R0
        -- 0x0004bc0c SW
        S.mem[(S.R14 + (4))] = S.R0
        -- 0x0004bc10 SW
        S.mem[(S.R14 + (8))] = S.R0
        -- 0x0004bc14 JAL
        S.pc = 0x4bbcc
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc04] = 5

EsoDoom.AotBlocks[0x4bc18] = function(S)
        -- 0x0004bc18 BNE
        if S.R13 ~= S.R0 then S.pc = 0x4bcb4 else S.pc = 0x4bc1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc18] = 1

EsoDoom.AotBlocks[0x4bc1c] = function(S)
        -- 0x0004bc1c ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x0004bc20 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bc24 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bc28 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bc2c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bc30 SH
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
        -- 0x0004bc34 SH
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
        -- 0x0004bc38 JAL
        S.R1 = 0x4bc3c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc1c] = 8

EsoDoom.AotBlocks[0x4bc20] = function(S)
        -- 0x0004bc20 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bc24 SLLI
        S.R11 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x0004bc28 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x0004bc2c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bc30 SH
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
        -- 0x0004bc34 SH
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
        -- 0x0004bc38 JAL
        S.R1 = 0x4bc3c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc20] = 7

EsoDoom.AotBlocks[0x4bc3c] = function(S)
        -- 0x0004bc3c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x0004bc40 LHU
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
        -- 0x0004bc44 LHU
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
        -- 0x0004bc48 JAL
        S.R1 = 0x4bc4c
        S.pc = 0x6338c
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc3c] = 4

EsoDoom.AotBlocks[0x4bc4c] = function(S)
        -- 0x0004bc4c LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004bc50 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004bc54 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x0004bc58 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0004bc5c BNE
        if S.R14 ~= S.R0 then S.pc = 0x4bcb4 else S.pc = 0x4bc60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc4c] = 5

EsoDoom.AotBlocks[0x4bc60] = function(S)
        -- 0x0004bc60 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x0004bc64 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004bc68 SLLI
        S.R11 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0004bc6c OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x0004bc70 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bc74 JAL
        S.R1 = 0x4bc78
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc60] = 6

EsoDoom.AotBlocks[0x4bc78] = function(S)
        -- 0x0004bc78 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bc7c BNE
        if S.R10 ~= S.R0 then S.pc = 0x4bb80 else S.pc = 0x4bc80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc78] = 2

EsoDoom.AotBlocks[0x4bc80] = function(S)
        -- 0x0004bc80 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bc84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bc88 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bc8c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bc90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bc94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc80] = 6

EsoDoom.AotBlocks[0x4bc84] = function(S)
        -- 0x0004bc84 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bc88 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bc8c ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004bc90 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x0004bc94 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc84] = 5

EsoDoom.AotBlocks[0x4bc98] = function(S)
        -- 0x0004bc98 ADDI
        S.R14 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004bc9c ADDI
        S.R13 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004bca0 JAL
        S.pc = 0x4bc20
        return
end
EsoDoom.AotBlockInsnCounts[0x4bc98] = 3

EsoDoom.AotBlocks[0x4bca4] = function(S)
        -- 0x0004bca4 SW
        S.mem[(S.R10 + (16))] = S.R0
        -- 0x0004bca8 SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x0004bcac ADDI
        S.R14 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x0004bcb0 JAL
        S.pc = 0x4bbc0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bca4] = 4

EsoDoom.AotBlocks[0x4bcb4] = function(S)
        -- 0x0004bcb4 JAL
        S.R1 = 0x4bcb8
        S.pc = 0x54660
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcb4] = 1

EsoDoom.AotBlocks[0x4bcb8] = function(S)
        -- 0x0004bcb8 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004bcbc SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x0004bcc0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bcc4 JAL
        S.pc = 0x4bc84
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcb8] = 4

EsoDoom.AotBlocks[0x4bcc8] = function(S)
        -- 0x0004bcc8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bccc LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bcd0 JAL
        S.pc = 0x4bce0
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcc8] = 3

EsoDoom.AotBlocks[0x4bcd4] = function(S)
        -- 0x0004bcd4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bcd8 LW
        S.R10 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x0004bcdc JAL
        S.pc = 0x56658
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcd4] = 3

EsoDoom.AotBlocks[0x4bce0] = function(S)
        -- 0x0004bce0 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x0004bce4 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x0004bce8 SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x0004bcec ADDI
        S.R15 = BitAnd((S.R11 + (11)), 0xFFFFFFFF)
        -- 0x0004bcf0 ADDI
        S.R14 = BitAnd((S.R0 + (22)), 0xFFFFFFFF)
        -- 0x0004bcf4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bcf8 BLTU
        if S.R14 < S.R15 then S.pc = 0x4bd94 else S.pc = 0x4bcfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bce0] = 7

EsoDoom.AotBlocks[0x4bcfc] = function(S)
        -- 0x0004bcfc ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004bd00 BLTU
        if S.R13 < S.R11 then S.pc = 0x4bd78 else S.pc = 0x4bd04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bcfc] = 2

EsoDoom.AotBlocks[0x4bd04] = function(S)
        -- 0x0004bd04 JAL
        S.R1 = 0x4bd08
        S.pc = 0x4c568
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd04] = 1

EsoDoom.AotBlocks[0x4bd08] = function(S)
        -- 0x0004bd08 ADDI
        S.R13 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0004bd0c ADDI
        S.R14 = BitAnd((S.R0 + (24)), 0xFFFFFFFF)
        -- 0x0004bd10 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004bd14 AUIPC
        S.R16 = 0x490d14
        -- 0x0004bd18 ADDI
        S.R16 = BitAnd((S.R16 + (184)), 0xFFFFFFFF)
        -- 0x0004bd1c ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004bd20 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bd24 ADDI
        S.R12 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x0004bd28 BEQ
        if S.R15 == S.R12 then S.pc = 0x4c188 else S.pc = 0x4bd2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd08] = 9

EsoDoom.AotBlocks[0x4bd14] = function(S)
        -- 0x0004bd14 AUIPC
        S.R16 = 0x490d14
        -- 0x0004bd18 ADDI
        S.R16 = BitAnd((S.R16 + (184)), 0xFFFFFFFF)
        -- 0x0004bd1c ADD
        S.R14 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x0004bd20 LW
        S.R15 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bd24 ADDI
        S.R12 = BitAnd((S.R14 + (-8)), 0xFFFFFFFF)
        -- 0x0004bd28 BEQ
        if S.R15 == S.R12 then S.pc = 0x4c188 else S.pc = 0x4bd2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd14] = 6

EsoDoom.AotBlocks[0x4bd2c] = function(S)
        -- 0x0004bd2c LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bd30 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004bd34 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004bd38 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bd3c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004bd40 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bd44 SW
        S.mem[(S.R11 + (12))] = S.R12
        -- 0x0004bd48 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004bd4c SW
        S.mem[(S.R12 + (8))] = S.R11
        -- 0x0004bd50 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004bd54 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bd58 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004bd5c JAL
        S.R1 = 0x4bd60
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd2c] = 13

EsoDoom.AotBlocks[0x4bd60] = function(S)
        -- 0x0004bd60 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bd64 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bd68 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bd6c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004bd70 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bd74 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd60] = 6

EsoDoom.AotBlocks[0x4bd78] = function(S)
        -- 0x0004bd78 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x0004bd7c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x0004bd80 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bd84 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bd88 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bd8c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bd90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd78] = 7

EsoDoom.AotBlocks[0x4bd80] = function(S)
        -- 0x0004bd80 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004bd84 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bd88 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bd8c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bd90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd80] = 5

EsoDoom.AotBlocks[0x4bd84] = function(S)
        -- 0x0004bd84 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004bd88 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004bd8c ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004bd90 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd84] = 4

EsoDoom.AotBlocks[0x4bd94] = function(S)
        -- 0x0004bd94 ANDI
        S.R13 = EsoDoom.BitAnd(S.R15, 0xfffffff8)
        -- 0x0004bd98 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4bd78 else S.pc = 0x4bd9c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd94] = 2

EsoDoom.AotBlocks[0x4bd9c] = function(S)
        -- 0x0004bd9c BLTU
        if S.R13 < S.R11 then S.pc = 0x4bd78 else S.pc = 0x4bda0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bd9c] = 1

EsoDoom.AotBlocks[0x4bda0] = function(S)
        -- 0x0004bda0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x0004bda4 JAL
        S.R1 = 0x4bda8
        S.pc = 0x4c568
        return
end
EsoDoom.AotBlockInsnCounts[0x4bda0] = 2

EsoDoom.AotBlocks[0x4bda8] = function(S)
        -- 0x0004bda8 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bdac ADDI
        S.R15 = BitAnd((S.R0 + (503)), 0xFFFFFFFF)
        -- 0x0004bdb0 BGEU
        if S.R15 >= S.R13 then S.pc = 0x4c284 else S.pc = 0x4bdb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bda8] = 3

EsoDoom.AotBlocks[0x4bdb4] = function(S)
        -- 0x0004bdb4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 9), 0xFFFFFFFF)
        -- 0x0004bdb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x4bf34 else S.pc = 0x4bdbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdb4] = 2

EsoDoom.AotBlocks[0x4bdbc] = function(S)
        -- 0x0004bdbc ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004bdc0 BLTU
        if S.R14 < S.R15 then S.pc = 0x4c1f8 else S.pc = 0x4bdc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdbc] = 2

EsoDoom.AotBlocks[0x4bdc4] = function(S)
        -- 0x0004bdc4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 6), 0xFFFFFFFF)
        -- 0x0004bdc8 ADDI
        S.R17 = BitAnd((S.R15 + (57)), 0xFFFFFFFF)
        -- 0x0004bdcc ADDI
        S.R28 = BitAnd((S.R15 + (56)), 0xFFFFFFFF)
        -- 0x0004bdd0 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bdd4 AUIPC
        S.R16 = 0x490dd4
        -- 0x0004bdd8 ADDI
        S.R16 = BitAnd((S.R16 + (-8)), 0xFFFFFFFF)
        -- 0x0004bddc ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004bde0 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004bde4 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004bde8 BEQ
        if S.R10 == S.R15 then S.pc = 0x4be18 else S.pc = 0x4bdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdc4] = 10

EsoDoom.AotBlocks[0x4bdd4] = function(S)
        -- 0x0004bdd4 AUIPC
        S.R16 = 0x490dd4
        -- 0x0004bdd8 ADDI
        S.R16 = BitAnd((S.R16 + (-8)), 0xFFFFFFFF)
        -- 0x0004bddc ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004bde0 LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x0004bde4 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004bde8 BEQ
        if S.R10 == S.R15 then S.pc = 0x4be18 else S.pc = 0x4bdec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdd4] = 6

EsoDoom.AotBlocks[0x4bdec] = function(S)
        -- 0x0004bdec ADDI
        S.R6 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004bdf0 JAL
        S.pc = 0x4be04
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdec] = 2

EsoDoom.AotBlocks[0x4bdf4] = function(S)
        -- 0x0004bdf4 LW
        S.R11 = S.mem[(S.R15 + (12))] or 0
        -- 0x0004bdf8 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c148 else S.pc = 0x4bdfc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdf4] = 2

EsoDoom.AotBlocks[0x4bdfc] = function(S)
        -- 0x0004bdfc BEQ
        if S.R10 == S.R11 then S.pc = 0x4be18 else S.pc = 0x4be00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bdfc] = 1

EsoDoom.AotBlocks[0x4be00] = function(S)
        -- 0x0004be00 ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x0004be04 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004be0c SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004be10 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4bdf4 else S.pc = 0x4be14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be00] = 5

EsoDoom.AotBlocks[0x4be04] = function(S)
        -- 0x0004be04 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004be0c SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004be10 BGE
        do local a = S.R6; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4bdf4 else S.pc = 0x4be14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be04] = 4

EsoDoom.AotBlocks[0x4be14] = function(S)
        -- 0x0004be14 ADDI
        S.R17 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004be18 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0004be1c AUIPC
        S.R29 = 0x490e1c
        -- 0x0004be20 ADDI
        S.R29 = BitAnd((S.R29 + (-72)), 0xFFFFFFFF)
        -- 0x0004be24 BEQ
        if S.R15 == S.R29 then S.pc = 0x4c104 else S.pc = 0x4be28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be14] = 5

EsoDoom.AotBlocks[0x4be18] = function(S)
        -- 0x0004be18 LW
        S.R15 = S.mem[(S.R16 + (16))] or 0
        -- 0x0004be1c AUIPC
        S.R29 = 0x490e1c
        -- 0x0004be20 ADDI
        S.R29 = BitAnd((S.R29 + (-72)), 0xFFFFFFFF)
        -- 0x0004be24 BEQ
        if S.R15 == S.R29 then S.pc = 0x4c104 else S.pc = 0x4be28 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be18] = 4

EsoDoom.AotBlocks[0x4be28] = function(S)
        -- 0x0004be28 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004be2c ADDI
        S.R11 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004be30 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004be34 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004be38 BLT
        do local a = S.R11; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c2b8 else S.pc = 0x4be3c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be28] = 5

EsoDoom.AotBlocks[0x4be3c] = function(S)
        -- 0x0004be3c SW
        S.mem[(S.R16 + (20))] = S.R29
        -- 0x0004be40 SW
        S.mem[(S.R16 + (16))] = S.R29
        -- 0x0004be44 BGE
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4c290 else S.pc = 0x4be48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be3c] = 3

EsoDoom.AotBlocks[0x4be48] = function(S)
        -- 0x0004be48 ADDI
        S.R12 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x0004be4c LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004be50 BLTU
        if S.R12 < S.R14 then S.pc = 0x4c198 else S.pc = 0x4be54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be48] = 3

EsoDoom.AotBlocks[0x4be54] = function(S)
        -- 0x0004be54 ANDI
        S.R12 = EsoDoom.BitAnd(S.R14, 0xfffffff8)
        -- 0x0004be58 ADDI
        S.R12 = BitAnd((S.R12 + (8)), 0xFFFFFFFF)
        -- 0x0004be5c ADD
        S.R12 = BitAnd((S.R16 + S.R12), 0xFFFFFFFF)
        -- 0x0004be60 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x0004be64 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 5), 0xFFFFFFFF)
        -- 0x0004be68 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004be6c SLL
        S.R14 = BitAnd((S.R14 * 2^(S.R10 % 0x20)), 0xFFFFFFFF)
        -- 0x0004be70 OR
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, S.R14), 0xFFFFFFFF)
        -- 0x0004be74 ADDI
        S.R14 = BitAnd((S.R12 + (-8)), 0xFFFFFFFF)
        -- 0x0004be78 SW
        S.mem[(S.R15 + (8))] = S.R11
        -- 0x0004be7c SW
        S.mem[(S.R15 + (12))] = S.R14
        -- 0x0004be80 SW
        S.mem[(S.R16 + (4))] = S.R6
        -- 0x0004be84 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x0004be88 SW
        S.mem[(S.R11 + (12))] = S.R15
        -- 0x0004be8c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0004be90 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004be94 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004be98 BLTU
        if S.R6 < S.R10 then S.pc = 0x4bf44 else S.pc = 0x4be9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be54] = 18

EsoDoom.AotBlocks[0x4be8c] = function(S)
        -- 0x0004be8c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x0004be90 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004be94 SLL
        S.R10 = BitAnd((S.R10 * 2^(S.R15 % 0x20)), 0xFFFFFFFF)
        -- 0x0004be98 BLTU
        if S.R6 < S.R10 then S.pc = 0x4bf44 else S.pc = 0x4be9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be8c] = 4

EsoDoom.AotBlocks[0x4be9c] = function(S)
        -- 0x0004be9c AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004bea0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4bec8 else S.pc = 0x4bea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4be9c] = 2

EsoDoom.AotBlocks[0x4bea4] = function(S)
        -- 0x0004bea4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004bea8 ANDI
        S.R17 = EsoDoom.BitAnd(S.R17, 0xfffffffc)
        -- 0x0004beac AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004beb0 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x0004beb4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4bec8 else S.pc = 0x4beb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bea4] = 5

EsoDoom.AotBlocks[0x4beb8] = function(S)
        -- 0x0004beb8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004bebc AND
        S.R15 = EsoDoom.BitAnd(S.R10, S.R6)
        -- 0x0004bec0 ADDI
        S.R17 = BitAnd((S.R17 + (4)), 0xFFFFFFFF)
        -- 0x0004bec4 BEQ
        if S.R15 == S.R0 then S.pc = 0x4beb8 else S.pc = 0x4bec8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4beb8] = 4

EsoDoom.AotBlocks[0x4bec8] = function(S)
        -- 0x0004bec8 ADDI
        S.R28 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004becc SLLI
        S.R30 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bed0 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0004bed4 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004bed8 LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004bedc ADDI
        S.R31 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004bee0 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c21c else S.pc = 0x4bee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bec8] = 7

EsoDoom.AotBlocks[0x4becc] = function(S)
        -- 0x0004becc SLLI
        S.R30 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004bed0 ADD
        S.R30 = BitAnd((S.R16 + S.R30), 0xFFFFFFFF)
        -- 0x0004bed4 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x0004bed8 LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004bedc ADDI
        S.R31 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x0004bee0 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c21c else S.pc = 0x4bee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4becc] = 6

EsoDoom.AotBlocks[0x4bee0] = function(S)
        -- 0x0004bee0 BEQ
        if S.R6 == S.R14 then S.pc = 0x4c21c else S.pc = 0x4bee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bee0] = 1

EsoDoom.AotBlocks[0x4bee4] = function(S)
        -- 0x0004bee4 LW
        S.R12 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004bee8 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004beec LW
        S.R14 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004bef0 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xfffffffc)
        -- 0x0004bef4 SUB
        S.R11 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0004bef8 BLT
        do local a = S.R28; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4c234 else S.pc = 0x4befc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bee4] = 6

EsoDoom.AotBlocks[0x4befc] = function(S)
        -- 0x0004befc BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4bee0 else S.pc = 0x4bf00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4befc] = 1

EsoDoom.AotBlocks[0x4bf00] = function(S)
        -- 0x0004bf00 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004bf04 LW
        S.R13 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004bf08 LW
        S.R11 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004bf0c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bf10 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004bf14 SW
        S.mem[(S.R12 + (4))] = S.R13
        -- 0x0004bf18 SW
        S.mem[(S.R11 + (12))] = S.R14
        -- 0x0004bf1c SW
        S.mem[(S.R14 + (8))] = S.R11
        -- 0x0004bf20 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004bf24 JAL
        S.R1 = 0x4bf28
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf00] = 10

EsoDoom.AotBlocks[0x4bf28] = function(S)
        -- 0x0004bf28 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bf2c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004bf30 JAL
        S.pc = 0x4bd84
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf28] = 3

EsoDoom.AotBlocks[0x4bf34] = function(S)
        -- 0x0004bf34 ADDI
        S.R10 = BitAnd((S.R0 + (512)), 0xFFFFFFFF)
        -- 0x0004bf38 ADDI
        S.R17 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004bf3c ADDI
        S.R28 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x0004bf40 JAL
        S.pc = 0x4bdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf34] = 4

EsoDoom.AotBlocks[0x4bf44] = function(S)
        -- 0x0004bf44 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004bf48 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004bf4c ANDI
        S.R6 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004bf50 SUB
        S.R12 = BitAnd((S.R6 - S.R13), 0xFFFFFFFF)
        -- 0x0004bf54 BLTU
        if S.R6 < S.R13 then S.pc = 0x4bf60 else S.pc = 0x4bf58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf44] = 5

EsoDoom.AotBlocks[0x4bf58] = function(S)
        -- 0x0004bf58 SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (16)) and 1 or 0 end
        -- 0x0004bf5c BEQ
        if S.R14 == S.R0 then S.pc = 0x4c10c else S.pc = 0x4bf60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf58] = 2

EsoDoom.AotBlocks[0x4bf60] = function(S)
        -- 0x0004bf60 LW
        S.R11 = S.mem[(S.R3 + (784))] or 0
        -- 0x0004bf64 LW
        S.R12 = S.mem[(S.R3 + (-1340))] or 0
        -- 0x0004bf68 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bf6c ADD
        S.R11 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x0004bf70 BEQ
        if S.R12 == S.R14 then S.pc = 0x4c3a0 else S.pc = 0x4bf74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf60] = 5

EsoDoom.AotBlocks[0x4bf74] = function(S)
        -- 0x0004bf74 LUI
        S.R14 = 0x1000
        -- 0x0004bf78 ADDI
        S.R14 = BitAnd((S.R14 + (15)), 0xFFFFFFFF)
        -- 0x0004bf7c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x0004bf80 LUI
        S.R14 = 0xfffff000
        -- 0x0004bf84 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x0004bf88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bf8c SW
        S.mem[(S.R2 + (28))] = S.R16
        -- 0x0004bf90 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004bf94 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0004bf98 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0004bf9c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bfa0 JAL
        S.R1 = 0x4bfa4
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf74] = 12

EsoDoom.AotBlocks[0x4bf88] = function(S)
        -- 0x0004bf88 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004bf8c SW
        S.mem[(S.R2 + (28))] = S.R16
        -- 0x0004bf90 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x0004bf94 SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x0004bf98 SW
        S.mem[(S.R2 + (16))] = S.R6
        -- 0x0004bf9c SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004bfa0 JAL
        S.R1 = 0x4bfa4
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x4bf88] = 7

EsoDoom.AotBlocks[0x4bfa4] = function(S)
        -- 0x0004bfa4 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bfa8 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004bfac LW
        S.R6 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004bfb0 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004bfb4 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004bfb8 LW
        S.R16 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004bfbc ADDI
        S.R28 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004bfc0 ADDI
        S.R30 = BitAnd((S.R3 + (-1340)), 0xFFFFFFFF)
        -- 0x0004bfc4 BEQ
        if S.R10 == S.R14 then S.pc = 0x4c314 else S.pc = 0x4bfc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfa4] = 9

EsoDoom.AotBlocks[0x4bfc8] = function(S)
        -- 0x0004bfc8 ADD
        S.R14 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x0004bfcc BLTU
        if S.R10 < S.R14 then S.pc = 0x4c310 else S.pc = 0x4bfd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfc8] = 2

EsoDoom.AotBlocks[0x4bfd0] = function(S)
        -- 0x0004bfd0 AUIPC
        S.R29 = 0x4cbfd0
        -- 0x0004bfd4 ADDI
        S.R29 = BitAnd((S.R29 + (-348)), 0xFFFFFFFF)
        -- 0x0004bfd8 LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004bfdc ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004bfe0 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004bfe4 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c47c else S.pc = 0x4bfe8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfd0] = 6

EsoDoom.AotBlocks[0x4bfe8] = function(S)
        -- 0x0004bfe8 LW
        S.R17 = S.mem[(S.R30 + (0))] or 0
        -- 0x0004bfec ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004bff0 BEQ
        if S.R17 == S.R10 then S.pc = 0x4c498 else S.pc = 0x4bff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bfe8] = 3

EsoDoom.AotBlocks[0x4bff4] = function(S)
        -- 0x0004bff4 SUB
        S.R14 = BitAnd((S.R28 - S.R14), 0xFFFFFFFF)
        -- 0x0004bff8 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004bffc SW
        S.mem[(S.R29 + (0))] = S.R14
        -- 0x0004c000 ANDI
        S.R30 = EsoDoom.BitAnd(S.R28, 0x7)
        -- 0x0004c004 BEQ
        if S.R30 == S.R0 then S.pc = 0x4c3c0 else S.pc = 0x4c008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4bff4] = 5

EsoDoom.AotBlocks[0x4c000] = function(S)
        -- 0x0004c000 ANDI
        S.R30 = EsoDoom.BitAnd(S.R28, 0x7)
        -- 0x0004c004 BEQ
        if S.R30 == S.R0 then S.pc = 0x4c3c0 else S.pc = 0x4c008 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c000] = 2

EsoDoom.AotBlocks[0x4c008] = function(S)
        -- 0x0004c008 ANDI
        S.R28 = EsoDoom.BitAnd(S.R28, 0xfffffff8)
        -- 0x0004c00c LUI
        S.R17 = 0x1000
        -- 0x0004c010 ADDI
        S.R28 = BitAnd((S.R28 + (8)), 0xFFFFFFFF)
        -- 0x0004c014 ADDI
        S.R17 = BitAnd((S.R17 + (8)), 0xFFFFFFFF)
        -- 0x0004c018 ADD
        S.R12 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x0004c01c SUB
        S.R11 = BitAnd((S.R17 - S.R30), 0xFFFFFFFF)
        -- 0x0004c020 SUB
        S.R11 = BitAnd((S.R11 - S.R12), 0xFFFFFFFF)
        -- 0x0004c024 SLLI
        S.R11 = BitAnd((S.R11 * 1048576), 0xFFFFFFFF)
        -- 0x0004c028 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 20), 0xFFFFFFFF)
        -- 0x0004c02c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c030 SW
        S.mem[(S.R2 + (44))] = S.R29
        -- 0x0004c034 SW
        S.mem[(S.R2 + (40))] = S.R16
        -- 0x0004c038 SW
        S.mem[(S.R2 + (36))] = S.R15
        -- 0x0004c03c SW
        S.mem[(S.R2 + (32))] = S.R13
        -- 0x0004c040 SW
        S.mem[(S.R2 + (28))] = S.R6
        -- 0x0004c044 SW
        S.mem[(S.R2 + (24))] = S.R28
        -- 0x0004c048 SW
        S.mem[(S.R2 + (20))] = S.R30
        -- 0x0004c04c SW
        S.mem[(S.R2 + (16))] = S.R12
        -- 0x0004c050 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004c054 JAL
        S.R1 = 0x4c058
        S.pc = 0x54564
        return
end
EsoDoom.AotBlockInsnCounts[0x4c008] = 20

EsoDoom.AotBlocks[0x4c058] = function(S)
        -- 0x0004c058 ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004c05c ADDI
        S.R10 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004c060 LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c064 LW
        S.R12 = S.mem[(S.R2 + (16))] or 0
        -- 0x0004c068 LW
        S.R30 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004c06c LW
        S.R28 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004c070 LW
        S.R6 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004c074 LW
        S.R13 = S.mem[(S.R2 + (32))] or 0
        -- 0x0004c078 LW
        S.R15 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004c07c LW
        S.R16 = S.mem[(S.R2 + (40))] or 0
        -- 0x0004c080 LW
        S.R29 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004c084 BEQ
        if S.R14 == S.R10 then S.pc = 0x4c4e4 else S.pc = 0x4c088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c058] = 12

EsoDoom.AotBlocks[0x4c088] = function(S)
        -- 0x0004c088 LW
        S.R12 = S.mem[(S.R29 + (0))] or 0
        -- 0x0004c08c SUB
        S.R14 = BitAnd((S.R14 - S.R28), 0xFFFFFFFF)
        -- 0x0004c090 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x0004c094 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x0004c098 SW
        S.mem[(S.R16 + (8))] = S.R28
        -- 0x0004c09c ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x0004c0a0 SW
        S.mem[(S.R28 + (4))] = S.R14
        -- 0x0004c0a4 SW
        S.mem[(S.R29 + (0))] = S.R12
        -- 0x0004c0a8 BEQ
        if S.R15 == S.R16 then S.pc = 0x4c0e4 else S.pc = 0x4c0ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c088] = 9

EsoDoom.AotBlocks[0x4c0ac] = function(S)
        -- 0x0004c0ac ADDI
        S.R10 = BitAnd((S.R0 + (15)), 0xFFFFFFFF)
        -- 0x0004c0b0 BGEU
        if S.R10 >= S.R6 then S.pc = 0x4c4a0 else S.pc = 0x4c0b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0ac] = 2

EsoDoom.AotBlocks[0x4c0b4] = function(S)
        -- 0x0004c0b4 LW
        S.R11 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004c0b8 ADDI
        S.R14 = BitAnd((S.R6 + (-12)), 0xFFFFFFFF)
        -- 0x0004c0bc ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffff8)
        -- 0x0004c0c0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0x1)
        -- 0x0004c0c4 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004c0c8 SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0004c0cc ADDI
        S.R17 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004c0d0 ADD
        S.R11 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c0d4 SW
        S.mem[(S.R11 + (4))] = S.R17
        -- 0x0004c0d8 SW
        S.mem[(S.R11 + (8))] = S.R17
        -- 0x0004c0dc BLTU
        if S.R10 < S.R14 then S.pc = 0x4c4f4 else S.pc = 0x4c0e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0b4] = 11

EsoDoom.AotBlocks[0x4c0e0] = function(S)
        -- 0x0004c0e0 LW
        S.R14 = S.mem[(S.R28 + (4))] or 0
        -- 0x0004c0e4 LW
        S.R15 = S.mem[(S.R3 + (780))] or 0
        -- 0x0004c0e8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c0f0 else S.pc = 0x4c0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0e0] = 3

EsoDoom.AotBlocks[0x4c0e4] = function(S)
        -- 0x0004c0e4 LW
        S.R15 = S.mem[(S.R3 + (780))] or 0
        -- 0x0004c0e8 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c0f0 else S.pc = 0x4c0ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0e4] = 2

EsoDoom.AotBlocks[0x4c0ec] = function(S)
        -- 0x0004c0ec SW
        S.mem[(S.R3 + (780))] = S.R12
        -- 0x0004c0f0 LW
        S.R15 = S.mem[(S.R3 + (776))] or 0
        -- 0x0004c0f4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c0fc else S.pc = 0x4c0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0ec] = 3

EsoDoom.AotBlocks[0x4c0f0] = function(S)
        -- 0x0004c0f0 LW
        S.R15 = S.mem[(S.R3 + (776))] or 0
        -- 0x0004c0f4 BGEU
        if S.R15 >= S.R12 then S.pc = 0x4c0fc else S.pc = 0x4c0f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0f0] = 2

EsoDoom.AotBlocks[0x4c0f8] = function(S)
        -- 0x0004c0f8 SW
        S.mem[(S.R3 + (776))] = S.R12
        -- 0x0004c0fc ADDI
        S.R15 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c100 JAL
        S.pc = 0x4c31c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0f8] = 3

EsoDoom.AotBlocks[0x4c0fc] = function(S)
        -- 0x0004c0fc ADDI
        S.R15 = BitAnd((S.R28 + (0)), 0xFFFFFFFF)
        -- 0x0004c100 JAL
        S.pc = 0x4c31c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c0fc] = 2

EsoDoom.AotBlocks[0x4c104] = function(S)
        -- 0x0004c104 LW
        S.R6 = S.mem[(S.R16 + (4))] or 0
        -- 0x0004c108 JAL
        S.pc = 0x4be8c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c104] = 2

EsoDoom.AotBlocks[0x4c10c] = function(S)
        -- 0x0004c10c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c110 SW
        S.mem[(S.R15 + (4))] = S.R14
        -- 0x0004c114 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c118 ORI
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, 0x1), 0xFFFFFFFF)
        -- 0x0004c11c SW
        S.mem[(S.R16 + (8))] = S.R13
        -- 0x0004c120 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c124 SW
        S.mem[(S.R13 + (4))] = S.R12
        -- 0x0004c128 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c12c JAL
        S.R1 = 0x4c130
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c10c] = 9

EsoDoom.AotBlocks[0x4c130] = function(S)
        -- 0x0004c130 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c134 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004c138 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004c13c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c140 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004c144 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c130] = 6

EsoDoom.AotBlocks[0x4c148] = function(S)
        -- 0x0004c148 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004c14c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c150 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c154 SW
        S.mem[(S.R12 + (12))] = S.R11
        -- 0x0004c158 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c15c ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c160 SW
        S.mem[(S.R11 + (8))] = S.R12
        -- 0x0004c164 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c168 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c16c JAL
        S.R1 = 0x4c170
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c148] = 10

EsoDoom.AotBlocks[0x4c170] = function(S)
        -- 0x0004c170 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c174 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004c178 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004c17c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c180 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x0004c184 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c170] = 6

EsoDoom.AotBlocks[0x4c188] = function(S)
        -- 0x0004c188 LW
        S.R15 = S.mem[(S.R14 + (12))] or 0
        -- 0x0004c18c ADDI
        S.R17 = BitAnd((S.R17 + (2)), 0xFFFFFFFF)
        -- 0x0004c190 BEQ
        if S.R14 == S.R15 then S.pc = 0x4be18 else S.pc = 0x4c194 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c188] = 3

EsoDoom.AotBlocks[0x4c194] = function(S)
        -- 0x0004c194 JAL
        S.pc = 0x4bd2c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c194] = 1

EsoDoom.AotBlocks[0x4c198] = function(S)
        -- 0x0004c198 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 9), 0xFFFFFFFF)
        -- 0x0004c19c ADDI
        S.R11 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0004c1a0 BGEU
        if S.R11 >= S.R12 then S.pc = 0x4c2fc else S.pc = 0x4c1a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c198] = 3

EsoDoom.AotBlocks[0x4c1a4] = function(S)
        -- 0x0004c1a4 ADDI
        S.R11 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0004c1a8 BLTU
        if S.R11 < S.R12 then S.pc = 0x4c42c else S.pc = 0x4c1ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1a4] = 2

EsoDoom.AotBlocks[0x4c1ac] = function(S)
        -- 0x0004c1ac ADDI
        S.R10 = BitAnd((S.R12 + (92)), 0xFFFFFFFF)
        -- 0x0004c1b0 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c1b4 ADDI
        S.R11 = BitAnd((S.R12 + (91)), 0xFFFFFFFF)
        -- 0x0004c1b8 ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004c1bc LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004c1c0 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c1c4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4c1d4 else S.pc = 0x4c1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1ac] = 7

EsoDoom.AotBlocks[0x4c1b8] = function(S)
        -- 0x0004c1b8 ADD
        S.R10 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004c1bc LW
        S.R12 = S.mem[(S.R10 + (0))] or 0
        -- 0x0004c1c0 ADDI
        S.R10 = BitAnd((S.R10 + (-8)), 0xFFFFFFFF)
        -- 0x0004c1c4 BNE
        if S.R10 ~= S.R12 then S.pc = 0x4c1d4 else S.pc = 0x4c1c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1b8] = 4

EsoDoom.AotBlocks[0x4c1c8] = function(S)
        -- 0x0004c1c8 JAL
        S.pc = 0x4c3a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1c8] = 1

EsoDoom.AotBlocks[0x4c1cc] = function(S)
        -- 0x0004c1cc LW
        S.R12 = S.mem[(S.R12 + (8))] or 0
        -- 0x0004c1d0 BEQ
        if S.R10 == S.R12 then S.pc = 0x4c1e0 else S.pc = 0x4c1d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1cc] = 2

EsoDoom.AotBlocks[0x4c1d4] = function(S)
        -- 0x0004c1d4 LW
        S.R11 = S.mem[(S.R12 + (4))] or 0
        -- 0x0004c1d8 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffc)
        -- 0x0004c1dc BLTU
        if S.R14 < S.R11 then S.pc = 0x4c1cc else S.pc = 0x4c1e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1d4] = 3

EsoDoom.AotBlocks[0x4c1e0] = function(S)
        -- 0x0004c1e0 LW
        S.R10 = S.mem[(S.R12 + (12))] or 0
        -- 0x0004c1e4 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0004c1e8 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0004c1ec SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0004c1f0 SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x0004c1f4 JAL
        S.pc = 0x4be8c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1e0] = 6

EsoDoom.AotBlocks[0x4c1e4] = function(S)
        -- 0x0004c1e4 SW
        S.mem[(S.R15 + (12))] = S.R10
        -- 0x0004c1e8 SW
        S.mem[(S.R15 + (8))] = S.R12
        -- 0x0004c1ec SW
        S.mem[(S.R10 + (8))] = S.R15
        -- 0x0004c1f0 SW
        S.mem[(S.R12 + (12))] = S.R15
        -- 0x0004c1f4 JAL
        S.pc = 0x4be8c
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1e4] = 5

EsoDoom.AotBlocks[0x4c1f8] = function(S)
        -- 0x0004c1f8 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x0004c1fc BGEU
        if S.R14 >= S.R15 then S.pc = 0x4c33c else S.pc = 0x4c200 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c1f8] = 2

EsoDoom.AotBlocks[0x4c200] = function(S)
        -- 0x0004c200 ADDI
        S.R14 = BitAnd((S.R0 + (84)), 0xFFFFFFFF)
        -- 0x0004c204 BLTU
        if S.R14 < S.R15 then S.pc = 0x4c448 else S.pc = 0x4c208 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c200] = 2

EsoDoom.AotBlocks[0x4c208] = function(S)
        -- 0x0004c208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 12), 0xFFFFFFFF)
        -- 0x0004c20c ADDI
        S.R17 = BitAnd((S.R15 + (111)), 0xFFFFFFFF)
        -- 0x0004c210 ADDI
        S.R28 = BitAnd((S.R15 + (110)), 0xFFFFFFFF)
        -- 0x0004c214 SLLI
        S.R10 = BitAnd((S.R17 * 8), 0xFFFFFFFF)
        -- 0x0004c218 JAL
        S.pc = 0x4bdd4
        return
end
EsoDoom.AotBlockInsnCounts[0x4c208] = 5

EsoDoom.AotBlocks[0x4c21c] = function(S)
        -- 0x0004c21c ADDI
        S.R31 = BitAnd((S.R31 + (1)), 0xFFFFFFFF)
        -- 0x0004c220 ANDI
        S.R15 = EsoDoom.BitAnd(S.R31, 0x3)
        -- 0x0004c224 ADDI
        S.R6 = BitAnd((S.R6 + (8)), 0xFFFFFFFF)
        -- 0x0004c228 BEQ
        if S.R15 == S.R0 then S.pc = 0x4c358 else S.pc = 0x4c22c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c21c] = 4

EsoDoom.AotBlocks[0x4c22c] = function(S)
        -- 0x0004c22c LW
        S.R14 = S.mem[(S.R6 + (12))] or 0
        -- 0x0004c230 JAL
        S.pc = 0x4bee0
        return
end
EsoDoom.AotBlockInsnCounts[0x4c22c] = 2

EsoDoom.AotBlocks[0x4c234] = function(S)
        -- 0x0004c234 LW
        S.R10 = S.mem[(S.R15 + (8))] or 0
        -- 0x0004c238 ORI
        S.R17 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c23c SW
        S.mem[(S.R15 + (4))] = S.R17
        -- 0x0004c240 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x0004c244 SW
        S.mem[(S.R14 + (8))] = S.R10
        -- 0x0004c248 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c24c SW
        S.mem[(S.R16 + (20))] = S.R13
        -- 0x0004c250 SW
        S.mem[(S.R16 + (16))] = S.R13
        -- 0x0004c254 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R11, 0x1), 0xFFFFFFFF)
        -- 0x0004c258 ADD
        S.R12 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004c25c SW
        S.mem[(S.R13 + (12))] = S.R29
        -- 0x0004c260 SW
        S.mem[(S.R13 + (8))] = S.R29
        -- 0x0004c264 SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x0004c268 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c26c SW
        S.mem[(S.R12 + (0))] = S.R11
        -- 0x0004c270 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c274 JAL
        S.R1 = 0x4c278
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c234] = 17

EsoDoom.AotBlocks[0x4c278] = function(S)
        -- 0x0004c278 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c27c ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c280 JAL
        S.pc = 0x4bd84
        return
end
EsoDoom.AotBlockInsnCounts[0x4c278] = 3

EsoDoom.AotBlocks[0x4c284] = function(S)
        -- 0x0004c284 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R13, 3), 0xFFFFFFFF)
        -- 0x0004c288 ADDI
        S.R14 = BitAnd((S.R13 + (8)), 0xFFFFFFFF)
        -- 0x0004c28c JAL
        S.pc = 0x4bd14
        return
end
EsoDoom.AotBlockInsnCounts[0x4c284] = 3

EsoDoom.AotBlocks[0x4c290] = function(S)
        -- 0x0004c290 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c294 LW
        S.R13 = S.mem[(S.R14 + (4))] or 0
        -- 0x0004c298 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c29c ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c2a0 ORI
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c2a4 SW
        S.mem[(S.R14 + (4))] = S.R13
        -- 0x0004c2a8 JAL
        S.R1 = 0x4c2ac
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c290] = 7

EsoDoom.AotBlocks[0x4c2ac] = function(S)
        -- 0x0004c2ac LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c2b0 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c2b4 JAL
        S.pc = 0x4bd84
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2ac] = 3

EsoDoom.AotBlocks[0x4c2b8] = function(S)
        -- 0x0004c2b8 ORI
        S.R11 = BitAnd(EsoDoom.BitOr(S.R13, 0x1), 0xFFFFFFFF)
        -- 0x0004c2bc SW
        S.mem[(S.R15 + (4))] = S.R11
        -- 0x0004c2c0 ADD
        S.R13 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004c2c4 SW
        S.mem[(S.R16 + (20))] = S.R13
        -- 0x0004c2c8 SW
        S.mem[(S.R16 + (16))] = S.R13
        -- 0x0004c2cc ORI
        S.R11 = BitAnd(EsoDoom.BitOr(S.R12, 0x1), 0xFFFFFFFF)
        -- 0x0004c2d0 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004c2d4 SW
        S.mem[(S.R13 + (12))] = S.R29
        -- 0x0004c2d8 SW
        S.mem[(S.R13 + (8))] = S.R29
        -- 0x0004c2dc SW
        S.mem[(S.R13 + (4))] = S.R11
        -- 0x0004c2e0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c2e4 SW
        S.mem[(S.R14 + (0))] = S.R12
        -- 0x0004c2e8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x0004c2ec JAL
        S.R1 = 0x4c2f0
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2b8] = 14

EsoDoom.AotBlocks[0x4c2f0] = function(S)
        -- 0x0004c2f0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0004c2f4 ADDI
        S.R10 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x0004c2f8 JAL
        S.pc = 0x4bd84
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2f0] = 3

EsoDoom.AotBlocks[0x4c2fc] = function(S)
        -- 0x0004c2fc SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R14, 6), 0xFFFFFFFF)
        -- 0x0004c300 ADDI
        S.R10 = BitAnd((S.R12 + (57)), 0xFFFFFFFF)
        -- 0x0004c304 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x0004c308 ADDI
        S.R11 = BitAnd((S.R12 + (56)), 0xFFFFFFFF)
        -- 0x0004c30c JAL
        S.pc = 0x4c1b8
        return
end
EsoDoom.AotBlockInsnCounts[0x4c2fc] = 5

EsoDoom.AotBlocks[0x4c310] = function(S)
        -- 0x0004c310 BEQ
        if S.R15 == S.R16 then S.pc = 0x4c464 else S.pc = 0x4c314 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c310] = 1

EsoDoom.AotBlocks[0x4c314] = function(S)
        -- 0x0004c314 LW
        S.R15 = S.mem[(S.R16 + (8))] or 0
        -- 0x0004c318 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x0004c31c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004c320 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004c324 BLTU
        if S.R14 < S.R13 then S.pc = 0x4c330 else S.pc = 0x4c328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c314] = 5

EsoDoom.AotBlocks[0x4c31c] = function(S)
        -- 0x0004c31c ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0xfffffffc)
        -- 0x0004c320 SUB
        S.R12 = BitAnd((S.R14 - S.R13), 0xFFFFFFFF)
        -- 0x0004c324 BLTU
        if S.R14 < S.R13 then S.pc = 0x4c330 else S.pc = 0x4c328 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c31c] = 3

EsoDoom.AotBlocks[0x4c328] = function(S)
        -- 0x0004c328 SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (16)) and 1 or 0 end
        -- 0x0004c32c BEQ
        if S.R14 == S.R0 then S.pc = 0x4c10c else S.pc = 0x4c330 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4c328] = 2

EsoDoom.AotBlocks[0x4c330] = function(S)
        -- 0x0004c330 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004c334 JAL
        S.R1 = 0x4c338
        S.pc = 0x4c570
        return
end
EsoDoom.AotBlockInsnCounts[0x4c330] = 2

EsoDoom.AotBlocks[0x4c338] = function(S)
        -- 0x0004c338 JAL
        S.pc = 0x4bd80
        return
end
EsoDoom.AotBlockInsnCounts[0x4c338] = 1

